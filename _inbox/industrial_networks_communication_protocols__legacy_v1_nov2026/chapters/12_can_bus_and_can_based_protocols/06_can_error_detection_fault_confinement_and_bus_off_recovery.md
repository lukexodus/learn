## CAN Error Detection, Fault Confinement, and Bus Off Recovery

### Overview

CAN (Controller Area Network) is a multi-master broadcast bus designed for noisy environments. Its reliability comes from three cooperating mechanisms defined at the data-link layer:

1. **Error detection:** five independent checks (bit, stuff, CRC, form, and acknowledgment) run on every frame by every node.
2. **Error signaling:** a node that detects an error destroys the frame on purpose with an **error frame**, so all nodes discard it and the transmitter retransmits automatically.
3. **Fault confinement:** two counters in each node, the **Transmit Error Counter (TEC)** and **Receive Error Counter (REC)**, move the node through three states (*error active*, *error passive*, *bus off*). This removes a persistently faulty node from the bus before it can disturb healthy traffic indefinitely.

**Key Points**

- Every node monitors the bus, so errors are usually detected by several nodes at the same time.
- An error frame is a deliberate protocol violation. It forces every node to reject the corrupted frame.
- Only the TEC drives a node into bus off. REC growth can only push a node to error passive.
- Counter weights are asymmetric: +8 for a transmit error and −1 for a successful transmission. A node therefore becomes error passive after 16 consecutive transmit errors and goes bus off after 32.
- Bus off recovery requires observing 128 occurrences of 11 consecutive recessive bits (1408 bit times minimum), after which both counters reset to 0.
- Many controllers can recover automatically, but immediate automatic restart can hide a persistent fault. Backoff policies are recommended.
- The ACK check only proves that at least one receiver got a valid frame. It does not prove that the intended receiver got it.

### Prerequisite Refresher

#### Dominant and Recessive Levels

A CAN transceiver drives the bus to one of two states. **Dominant** (logical 0) is actively driven, and **recessive** (logical 1) is the idle state with no driver active. The bus behaves as a wired-AND, so one dominant driver overrides any number of recessive drivers. Every node reads the bus back at the sample point of each bit it sends, and this read-back is the basis of bit-error detection.

#### Bit Stuffing

To guarantee enough signal edges for resynchronization, a transmitter inserts one **stuff bit** of opposite polarity after five consecutive identical bits. Receivers remove it. Stuffing applies from Start of Frame (SOF) through the end of the CRC sequence. For $n$ stuffable bits the worst-case number of stuff bits is:

$$N_{stuff,max} = \left\lfloor \frac{n - 1}{4} \right\rfloor$$

#### Classical CAN Data Frame Fields

| Field | Length | Level / content | Stuffed | Error-check relevance |
| --- | --- | --- | --- | --- |
| SOF | 1 | Dominant | Yes | Start of bit-stuffing and CRC span |
| Arbitration | 12 (base) or 32 (extended) | Identifier + RTR (+ SRR/IDE) | Yes | Bit error exception (arbitration loss) |
| Control | 6 | IDE, r0, DLC (4) | Yes | CRC-protected |
| Data | 0–64 | Payload | Yes | CRC-protected |
| CRC sequence | 15 | CRC-15 value | Yes | Compared by receivers |
| CRC delimiter | 1 | Recessive | No | Form check |
| ACK slot | 1 | Transmitter sends recessive, receivers overwrite with dominant | No | ACK error check |
| ACK delimiter | 1 | Recessive | No | Form check |
| EOF | 7 | Recessive | No | Form check |
| Intermission (IFS) | 3 | Recessive | No | Separates frames |

The CRC delimiter, ACK delimiter, and EOF are **fixed-form** fields: their value is defined by the protocol and does not depend on the data.

### Error Detection Mechanisms

#### Summary

| Error type | Detected by | Where | Condition |
| --- | --- | --- | --- |
| Bit error | Any node that is sending | Any bit it transmits | Monitored level differs from sent level (with exceptions) |
| Stuff error | All nodes | SOF through CRC sequence | Six consecutive bits of the same polarity |
| CRC error | Receivers | CRC sequence | Locally computed CRC differs from received CRC |
| Form error | All nodes | CRC delimiter, ACK delimiter, EOF (and error/overload delimiters) | A fixed-form bit has the wrong level |
| ACK error | Transmitter | ACK slot | No dominant bit observed in ACK slot |

#### Bit Error

A node that transmits a bit also monitors the bus. If the monitored value differs from the transmitted value, a **bit error** is signaled. The following cases are **not** bit errors:

- A recessive bit sent in the arbitration field and read as dominant means arbitration was lost.
- A recessive bit sent in the ACK slot and read as dominant is the normal acknowledgment.
- A passive error flag (recessive) sent by an error-passive node and read as dominant is not an error. Another node is driving the bus.

Bit errors expose local faults at the transmitter, such as a failing driver or a bus short. They also expose errors caused by external drivers, such as a disturbed bus.

#### Stuff Error

A **stuff error** occurs when a node sees six consecutive bits of equal polarity in the stuffed part of a frame. The cause may be noise flipping a bit (including a stuff bit), a bit-rate mismatch, or another node's active error flag, which is deliberately six dominant bits. Since six identical bits are illegal in valid stuffed data, the active error flag itself is detected as a stuff error by every other node.

#### CRC Error

The transmitter computes a 15-bit CRC over the destuffed bit stream from SOF through the end of the data field, and sends it in the CRC sequence. Each receiver recomputes the CRC over the same span and compares. The generator polynomial is:

$$G(x) = x^{15} + x^{14} + x^{10} + x^{8} + x^{7} + x^{4} + x^{3} + 1 \quad (\texttt{0x4599})$$



$$C(x) = \big(M(x) \cdot x^{15}\big) \bmod G(x)$$

Here $M(x)$ is the message polynomial. A receiver that finds a mismatch does not acknowledge the frame and signals an error after the ACK delimiter, so the ACK slot is not disturbed for receivers that did receive the frame correctly.

Detection properties:

- The code has a Hamming distance of 6 for protected content up to 112 bits, which covers all classical CAN frames. It therefore detects any combination of up to 5 randomly distributed bit errors.
- It detects burst errors of up to 15 bits and any odd number of bit errors.
- Published analyses indicate that bit stuffing can reduce the effective guarantee for specific error patterns, because a corrupted stuff bit shifts the destuffed stream. Treat the Hamming-distance figure as applying to the unstuffed content [Inference].
- The Bosch CAN 2.0 specification states a residual probability of an undetected corrupted message below $4.7 \times 10^{-11}$ times the message error rate. This is a design-level figure with stated assumptions and is not a guarantee for any specific installation.

#### Form Error

A **form error** is detected when a fixed-form bit field contains an illegal level: a dominant bit in the CRC delimiter, the ACK delimiter, or the first six bits of EOF. A dominant level in the last bit of EOF is treated differently for each role:

- A **receiver** does not treat it as a form error. It accepts the frame and responds with an overload frame.
- The **transmitter** treats a dominant bit in the last EOF bit as an error and retransmits.

This asymmetry is intentional and has a consequence for message consistency (see *Frame Validity*).

#### ACK Error

The transmitter sends a recessive ACK slot. Any receiver that has received the frame without error up to the CRC delimiter overwrites it with a dominant bit. If the transmitter reads recessive, it signals an **ACK error**.

The ACK confirms only that **at least one** node received a valid frame. It says nothing about whether the intended consumer received it. Application-level confirmation (for example, a response frame or a heartbeat) is required where delivery guarantees matter.

Typical causes of ACK errors:

- The node is alone on the bus.
- Bit rates are mismatched, so no peer decodes the frame.
- CANH or CANL is open.
- All peers are powered off or in listen-only mode.

#### CAN FD and CAN XL Differences

- CAN FD uses a **CRC-17** for payloads up to 16 bytes and a **CRC-21** for larger payloads, with CRC polynomials chosen for the longer frames.
- CAN FD inserts **fixed stuff bits** in the CRC field and adds a stuff count (a 3-bit Gray-coded count of dynamic stuff bits modulo 8 plus a parity bit) before the CRC. This addresses the stuffing weakness mentioned above.
- The TEC/REC counter rules and state machine are the same as in classical CAN. Handling at the bit-rate switch boundaries and the use of transmitter delay compensation in the data phase are controller-specific, so consult ISO 11898-1 and the controller reference manual.
- CAN XL (CiA 610-1) protects the frame with a header CRC and a frame CRC (13-bit and 32-bit), because of its much larger payload.

### Error Signaling

#### Error Frame Structure

When a node detects an error, it transmits an **error frame** consisting of an error flag followed by an error delimiter.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" font-family="monospace" font-size="11">
<title>Active Error Frame Structure (svg_diagram)</title>
<text x="10" y="22" font-size="14" font-weight="bold" fill="currentColor">Active Error Frame Structure (svg_diagram)</text>
<rect x="20" y="45" width="200" height="40" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="120" y="62" text-anchor="middle" fill="currentColor">Frame in progress</text>
<text x="120" y="77" text-anchor="middle" fill="currentColor">(aborted at error)</text>
<rect x="220" y="45" width="168" height="40" fill="currentColor" fill-opacity="0.35" stroke="currentColor" />
<text x="304" y="62" text-anchor="middle" fill="currentColor">Error flag</text>
<text x="304" y="77" text-anchor="middle" fill="currentColor">6-12 dominant bits</text>
<rect x="388" y="45" width="112" height="40" fill="none" stroke="currentColor" />
<text x="444" y="62" text-anchor="middle" fill="currentColor">Error delimiter</text>
<text x="444" y="77" text-anchor="middle" fill="currentColor">8 recessive</text>
<rect x="500" y="45" width="42" height="40" fill="none" stroke="currentColor" />
<text x="521" y="62" text-anchor="middle" fill="currentColor">IFS</text>
<text x="521" y="77" text-anchor="middle" fill="currentColor">3</text>
<rect x="542" y="45" width="150" height="40" fill="none" stroke="currentColor" stroke-dasharray="5 3" />
<text x="617" y="62" text-anchor="middle" fill="currentColor">Idle or SOF</text>
<text x="617" y="77" text-anchor="middle" fill="currentColor">(retransmission)</text>
<text x="20" y="126" fill="currentColor">Node A</text>
<rect x="220" y="110" width="84" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" />
<text x="398" y="126" fill="currentColor">Node A flag (first detector): 6 bits</text>
<text x="20" y="161" fill="currentColor">Node B</text>
<rect x="304" y="145" width="84" height="22" fill="currentColor" fill-opacity="0.35" stroke="currentColor" />
<text x="398" y="161" fill="currentColor">Node B flag (reacts later): 6 bits</text>
<text x="20" y="196" fill="currentColor">Bus</text>
<rect x="220" y="180" width="168" height="22" fill="currentColor" fill-opacity="0.6" stroke="currentColor" />
<text x="398" y="196" fill="currentColor">Superposition: 12 dominant bits here</text>
<text x="20" y="226" fill="currentColor">Error frame length = flag (6 to 12) + delimiter (8) = 14 to 20 bits, followed by 3-bit intermission.</text>
<text x="20" y="241" fill="currentColor">Every bit slot above is 14 px wide. Superposition length depends on when other nodes react.</text>
</svg>

**Error flag.** The sending node places six bits of the same polarity on the bus. Other nodes that detect the resulting violation (or the original error) start their own flags, so the visible flag on the bus is the superposition of all flags and is between 6 and 12 bits long.

**Error delimiter.** After its flag, each node sends recessive bits and monitors the bus until it sees a recessive bit. It then sends seven more recessive bits, giving an 8-bit recessive delimiter. The 3-bit intermission follows.

$$L_{error\ frame} = N_{flag} + 8, \qquad 6 \le N_{flag} \le 12 \Rightarrow 14 \le L_{error\ frame} \le 20 \text{ bits}$$

#### Active and Passive Error Flags

| Property | Active error flag | Passive error flag |
| --- | --- | --- |
| Sent by | Error-active nodes | Error-passive nodes |
| Level | 6 dominant bits | 6 recessive bits |
| Effect on bus | Destroys the frame for all nodes (stuff-rule violation) | Invisible unless another node drives dominant |
| Global error signaling | Yes | **No** |

An error-passive node cannot force others to discard a frame. If only that node sees the error, the other nodes and the transmitter may consider the frame valid. This is a deliberate trade-off to keep suspect nodes from disrupting the bus.

#### Start of the Error Flag

| Error type | Error flag starts |
| --- | --- |
| Bit, stuff, form, ACK error | At the bit following the detected error |
| CRC error | At the bit following the ACK delimiter (unless another error was detected earlier) |

Delaying the flag for CRC errors allows other nodes that received the frame correctly to acknowledge it first.

#### Overload Frame (Distinct from Error Frame)

An **overload frame** has the same shape as an error frame (6 dominant bits plus 8 recessive bits) but signals that a node needs extra delay before the next frame. It is triggered by a dominant bit during intermission or by a receiver seeing a dominant bit in the last EOF bit. It does not cause a frame to be retransmitted and does not itself change error counters, except where a node detects a bit error while sending the overload flag.

#### Frame Validity and Inconsistent Delivery

| Role | Frame is valid if no error until |
| --- | --- |
| Transmitter | The end of EOF (last bit) |
| Receiver | The **last-but-one** bit of EOF |

If a disturbance flips the last EOF bit only at some receivers, those receivers have already accepted the frame while the transmitter retransmits it. This produces **inconsistent message duplicates** at the receivers that accepted it twice. A disturbance in the last-but-one bit can cause an **inconsistent message omission**. These cases are rare but are the reason that safety-critical networks add application-level sequence counters and end-to-end protection.

```mermaid
flowchart TD
    A["Frame bits on bus"] --> B{"Error detected?"}
    B -- No --> C["Frame valid at end of EOF, counters decrement"]
    B -- Yes --> D{"Node state"}
    D -- "Error active" --> E["Send active error flag: 6 dominant bits"]
    D -- "Error passive" --> F["Send passive error flag: 6 recessive bits"]
    E --> G["Send recessive bits, then 7 more: error delimiter"]
    F --> G
    G --> H["3-bit intermission"]
    H --> I["Update TEC / REC"]
    I --> J{"TEC at least 256?"}
    J -- Yes --> K["Bus off: stop all bus activity"]
    J -- No --> L{"Was this node the transmitter?"}
    L -- Yes --> M["Retransmit after intermission, plus suspend time if error passive"]
    L -- No --> N["Discard frame, return to receiving"]
    K --> O["Recover after 128 x 11 recessive bits or software restart"]
    O --> P["Error active, TEC = REC = 0"]
```

#### Bit Stuffing and CRC Check in Python

**Example**

```python
def stuff(bits):
    """Insert a complement bit after five consecutive equal bits."""
    out, run, last = [], 0, None
    for b in bits:
        out.append(b)
        run = run + 1 if b == last else 1
        last = b
        if run == 5:
            s = 1 - b
            out.append(s)
            last, run = s, 1
    return out


def has_stuff_error(bits):
    """True if six consecutive equal bits appear."""
    run, last = 0, None
    for b in bits:
        run = run + 1 if b == last else 1
        last = b
        if run == 6:
            return True
    return False


def crc15_can(bits):
    """CAN CRC-15: polynomial 0x4599, initial value 0, no final XOR."""
    crc = 0
    for bit in bits:
        crcnxt = bit ^ ((crc >> 14) & 1)
        crc = (crc \<\< 1) & 0x7FFF
        if crcnxt:
            crc ^= 0x4599
    return crc


tx = stuff([0, 0, 0, 0, 0, 0, 0, 1])
print("stuffed                :", "".join(map(str, tx)))
print("stuff error (intact)   :", has_stuff_error(tx))
bad = tx.copy()
bad[5] = 0                      # noise flips the stuff bit
print("stuff error (corrupted):", has_stuff_error(bad))

# Illustrative frame: SOF, 11-bit ID, RTR/IDE/r0, DLC=2, two data bytes
msg = ([0] + [int(c) for c in format(0x123, "011b")] + [0, 0, 0]
       + [int(c) for c in format(2, "04b")]
       + [1, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1])
crc = crc15_can(msg)
frame = msg + [(crc \>\> i) & 1 for i in range(14, -1, -1)]
print("residue of intact frame :", crc15_can(frame))
corrupt = frame.copy()
corrupt[10] ^= 1                # single bit error
print("residue after 1-bit flip:", "nonzero" if crc15_can(corrupt) else "zero")
```

**Output**

```text
stuffed                : 000001001
stuff error (intact)   : False
stuff error (corrupted): True
residue of intact frame : 0
residue after 1-bit flip: nonzero
```

A receiver can check a frame either by recomputing the CRC and comparing, or by feeding the received CRC bits through the same register and checking for a zero residue, as shown.

### Fault Confinement

#### Error Counters

Every node keeps two counters:

- **TEC:** Transmit Error Counter, incremented when the node, acting as transmitter, has problems.
- **REC:** Receive Error Counter, incremented when the node, acting as receiver, has problems.

Both increase quickly on errors (by 1 or 8) and decrease slowly (by 1) on success. This weighting lets a node with an error rate above a threshold accumulate counts, while occasional errors in a healthy node are forgiven.

#### Node States

| State | Condition | Behavior |
| --- | --- | --- |
| Error active | TEC ≤ 127 and REC ≤ 127 | Normal participation. Sends **active** error flags. |
| Error passive | TEC ≥ 128 or REC ≥ 128 | Still transmits and receives, but sends **passive** error flags and must wait an extra 8 bit times (suspend transmission) after its own transmissions. |
| Bus off | TEC ≥ 256 | Does not transmit, acknowledge, or signal errors. Waits for recovery. |

An optional **error warning** status is raised by most controllers when either counter reaches a limit below the passive threshold (commonly 96, implementation-specific). It is an early indicator and does not change protocol behavior.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 260" width="780" height="260" font-family="monospace" font-size="11">
<title>CAN Fault Confinement States (svg_diagram)</title>
<text x="10" y="18" font-size="14" font-weight="bold" fill="currentColor">CAN Fault Confinement States (svg_diagram)</text>
<rect x="10" y="80" width="170" height="80" fill="none" stroke="currentColor" stroke-width="2" />
<text x="95" y="105" text-anchor="middle" font-weight="bold" fill="currentColor">ERROR ACTIVE</text>
<text x="95" y="123" text-anchor="middle" fill="currentColor">active error flags</text>
<text x="95" y="141" text-anchor="middle" fill="currentColor">TEC, REC ≤ 127</text>
<rect x="330" y="80" width="170" height="80" fill="currentColor" fill-opacity="0.1" stroke="currentColor" stroke-width="2" />
<text x="415" y="105" text-anchor="middle" font-weight="bold" fill="currentColor">ERROR PASSIVE</text>
<text x="415" y="123" text-anchor="middle" fill="currentColor">passive flags, suspend</text>
<text x="415" y="141" text-anchor="middle" fill="currentColor">TEC or REC ≥ 128</text>
<rect x="610" y="80" width="160" height="80" fill="currentColor" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<text x="690" y="105" text-anchor="middle" font-weight="bold" fill="currentColor">BUS OFF</text>
<text x="690" y="123" text-anchor="middle" fill="currentColor">silent on the bus</text>
<text x="690" y="141" text-anchor="middle" fill="currentColor">TEC ≥ 256</text>
<line x1="180" y1="112" x2="330" y2="112" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="255" y="90" text-anchor="middle" fill="currentColor">TEC ≥ 128</text>
<text x="255" y="102" text-anchor="middle" fill="currentColor">or REC ≥ 128</text>
<line x1="330" y1="140" x2="180" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="255" y="156" text-anchor="middle" fill="currentColor">TEC ≤ 127</text>
<text x="255" y="168" text-anchor="middle" fill="currentColor">and REC ≤ 127</text>
<line x1="500" y1="120" x2="610" y2="120" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="555" y="108" text-anchor="middle" fill="currentColor">TEC ≥ 256</text>
<path d="M690 80 V52 H95 V80" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="392" y="44" text-anchor="middle" fill="currentColor">Recovery: 128 occurrences of 11 consecutive recessive bits, then TEC = REC = 0</text>
<text x="10" y="205" fill="currentColor">Error warning (implementation-defined, commonly at 96) precedes the passive threshold of 128.</text>
<text x="10" y="221" fill="currentColor">Only TEC can drive a node to bus off. REC alone can only cause error passive.</text>
<text x="10" y="237" fill="currentColor">A node never moves directly from error active to bus off, because counter steps are at most 8.</text>
</svg>

#### Counter Update Rules

The rules below summarize the fault confinement rules in the Bosch CAN 2.0 specification and ISO 11898-1. A single error event can trigger more than one rule.

| # | Condition | Effect |
| --- | --- | --- |
| 1 | A receiver detects an error (except a bit error while sending an active error flag or overload flag) | REC +1 |
| 2 | A receiver detects a dominant bit as the first bit after sending an error flag | REC +8 |
| 3 | A transmitter sends an error flag | TEC +8 |
| 3a | Exception: error-passive transmitter detects an ACK error and sees no dominant bit while sending its passive flag | TEC unchanged |
| 3b | Exception: stuff error during arbitration where the stuff bit was sent recessive and monitored dominant | TEC unchanged |
| 4 | A transmitter detects a bit error while sending an active error flag or overload flag | TEC +8 |
| 5 | A receiver detects a bit error while sending an active error flag or overload flag | REC +8 |
| 6 | Any node tolerates up to 7 consecutive dominant bits after its flag. At the 14th consecutive dominant bit after an active error or overload flag (or the 8th after a passive error flag), and after each further 8 consecutive dominant bits | TEC +8 (transmitter) or REC +8 (receiver) |
| 7 | Successful transmission (ACKed, no error until end of EOF) | TEC −1 (not below 0) |
| 8 | Successful reception (no error until ACK slot, ACK sent) | REC −1 if 1 ≤ REC ≤ 127. If REC > 127, REC is set to a value between 119 and 127. |
| 9 | TEC ≥ 128 or REC ≥ 128 | Node becomes error passive. The error that causes this still produces an active flag. |
| 10 | TEC ≥ 256 | Node becomes bus off |
| 11 | Error passive node with TEC ≤ 127 and REC ≤ 127 | Node returns to error active |
| 12 | Bus-off node observes 128 occurrences of 11 consecutive recessive bits | Node may become error active, with TEC = REC = 0 |

Rule 6 is the protection against a bus stuck dominant. It keeps raising counters for as long as the stuck condition lasts, so a node eventually goes passive or bus off rather than waiting forever.

#### Worked Scenario

Three error-active nodes start at TEC = REC = 0. Node A transmits a data frame. Noise causes Node B to detect a stuff error, while Node C is unaffected.

| Step | Node A (transmitter) | Node B (first detector) | Node C (other receiver) |
| --- | --- | --- | --- |
| B detects stuff error |  | REC +1 = 1, starts active flag |  |
| B's dominant flag corrupts the frame as seen by A and C | A sees a bit or stuff error, sends its flag: TEC +8 = 8 | After its flag, sees dominant as first bit (rule 2): REC +8 = 9 | C detects stuff error: REC +1 = 1 |
| Frame is retransmitted successfully | TEC −1 = 7 | REC −1 = 8 | REC −1 = 0 |

This is an idealized sequence. The exact increments depend on how the flags overlap in time, so real controllers may differ by a few counts depending on timing [Inference].

#### Counter Dynamics

Each failed transmission attempt adds 8 to the TEC and each successful frame subtracts 1.

$$N_{passive} = \frac{128}{8} = 16 \text{ errors}, \qquad N_{bus\ off} = \frac{256}{8} = 32 \text{ errors}$$

If a fraction $p$ of a node's transmission attempts fail, the average TEC change per attempt is:

$$\Delta TEC \approx 8p - (1 - p) = 9p - 1$$

The TEC drifts upward, eventually toward bus off, whenever $p > 1/9 \approx 11.1\%$. This is a simplified model that ignores the frame-length differences between failed and successful attempts and assumes independent errors. It shows why the counters tolerate rare disturbances yet quickly isolate a node with a persistent fault.

The return path is slow. A node at TEC = 136 needs 9 successful transmissions to reach 127 and become error active again.

#### Error-Passive Behavior

- Sends passive error flags (6 recessive bits), which cannot destroy a frame.
- Can still transmit data frames and acknowledge received frames.
- After transmitting, it must wait an additional 8 recessive bits (**suspend transmission**) after the intermission. It then needs 11 recessive bits in total before starting the next frame, which lowers its effective priority against nodes waiting to transmit.
- An error-passive receiver that detects an error cannot force other nodes to discard the frame.

#### Single Node on the Bus

A node alone on a bus gets an ACK error for every frame. Its TEC rises until it reaches 128 (error passive). Exception 3a then stops any further increase, so it **never reaches bus off from ACK errors alone** and keeps retransmitting indefinitely. This is a common sight in bench setups with a single device.

#### Fault Confinement Simulation in Python

**Example**

```python
class CanNode:
    ACTIVE, PASSIVE, BUS_OFF = "ERROR_ACTIVE", "ERROR_PASSIVE", "BUS_OFF"

    def __init__(self, name):
        self.name, self.tec, self.rec = name, 0, 0

    @property
    def state(self):
        if self.tec >= 256:
            return self.BUS_OFF
        if self.tec >= 128 or self.rec >= 128:
            return self.PASSIVE
        return self.ACTIVE

    def tx_error(self):                 # transmitter sends an error flag
        self.tec += 8

    def tx_success(self):               # frame ACKed, no error through EOF
        self.tec = max(0, self.tec - 1)

    def rx_error(self, extra=False):    # receiver error (+8 in severe cases)
        self.rec = min(255, self.rec + (8 if extra else 1))

    def rx_success(self):
        if self.rec > 127:
            self.rec = 127              # spec allows any value 119..127
        elif self.rec > 0:
            self.rec -= 1


# S1: persistent transmit fault
a = CanNode("ECU_A")
last, attempt = a.state, 0
while a.state != CanNode.BUS_OFF:
    attempt += 1
    a.tx_error()
    if a.state != last:
        print(f"S1 attempt {attempt:>2}: TEC={a.tec:>3} -> {a.state}")
        last = a.state

# S2: recovery from error passive through successful frames
b = CanNode("ECU_B")
b.tec = 136
frames = 0
while b.state != CanNode.ACTIVE:
    b.tx_success()
    frames += 1
print(f"S2 {frames} good frames: TEC={b.tec} -> {b.state}")

# S3: receiver above 127 after one good frame
c = CanNode("ECU_C")
c.rec = 130
c.rx_success()
print(f"S3 REC={c.rec} -> {c.state}")

# S4: minimum bus-off recovery time = 128 x 11 bit times
for bps in (1_000_000, 500_000, 250_000, 125_000):
    t_ms = 128 * 11 / bps * 1000
    print(f"S4 {bps // 1000:>4} kbit/s: min bus-off recovery = {t_ms:.3f} ms")
```

**Output**

```text
S1 attempt 16: TEC=128 -> ERROR_PASSIVE
S1 attempt 32: TEC=256 -> BUS_OFF
S2 9 good frames: TEC=127 -> ERROR_ACTIVE
S3 REC=127 -> ERROR_ACTIVE
S4 1000 kbit/s: min bus-off recovery = 1.408 ms
S4  500 kbit/s: min bus-off recovery = 2.816 ms
S4  250 kbit/s: min bus-off recovery = 5.632 ms
S4  125 kbit/s: min bus-off recovery = 11.264 ms
```

### Bus Off and Recovery

#### Bus-Off Behavior

A node that reaches TEC ≥ 256 disconnects itself logically from the bus. A bus-off node:

- Does not transmit frames, acknowledge frames, or send error or overload frames.
- Keeps monitoring the bus to count recessive sequences for recovery.
- Typically does not deliver received frames to the application, although this depends on the controller.
- Has its transmit queue held or flushed, depending on the driver and controller.

Bus off does not clear the fault. It only isolates the node. The application must treat it as a diagnostic event.

#### Recovery Condition

The protocol allows a bus-off node to return to error active after it has observed **128 occurrences of 11 consecutive recessive bits**. Both counters are then reset to 0.

$$t_{rec,min} = \frac{128 \times 11}{f_{bit}} = 1408\,\tau_{bit}$$

| Bit rate | Minimum recovery time (idle bus) |
| --- | --- |
| 1 Mbit/s | 1.408 ms |
| 500 kbit/s | 2.816 ms |
| 250 kbit/s | 5.632 ms |
| 125 kbit/s | 11.264 ms |

On a busy bus, the ACK delimiter, EOF, and intermission of every completed frame together supply 11 recessive bits, so about 128 frames must pass. The recovery time then depends on bus load. Counting details differ between implementations, so consult the controller reference manual [Inference].

#### Recovery Modes

| Mode | Description | Typical use |
| --- | --- | --- |
| Automatic | Controller recovers on its own once the recessive-bit condition is met (for example, the ABOM bit in the STM32 bxCAN `CAN_MCR` register, or `restart-ms` in Linux SocketCAN) | Simple nodes, prototypes |
| Manual (software-initiated) | Software requests the restart, then the controller still waits for 128 × 11 recessive bits before going active | Safety and diagnostic-aware designs |
| Managed with backoff | Software restarts quickly a few times, then slows down | Production ECUs (for example, AUTOSAR CanSM) |

Automatic restart has drawbacks:

- A node with a persistent fault re-enters the bus and corrupts traffic again, which creates repeated error bursts.
- It hides the underlying fault from diagnostics unless every bus-off event is logged.
- If several nodes restart in lockstep after a bus disturbance, they may all fail together.

AUTOSAR CanSM implements a two-level strategy with configurable parameters named `CanSMBorTimeL1`, `CanSMBorCounterL1ToL2`, and `CanSMBorTimeL2`: a number of fast attempts at a short interval, then a slow interval. Typical values are application-specific.

#### Recovery with Linux SocketCAN

**Example**

```bash
# Automatic restart 100 ms after bus-off, with bus-error reporting enabled
sudo ip link set can0 up type can bitrate 500000 restart-ms 100 berr-reporting on

# Manual restart after bus-off (generally requires restart-ms 0)
sudo ip link set can0 type can restart

# Show controller state, error counters, and restart statistics
ip -details -statistics link show can0

# Dump traffic including error frames in human-readable form
candump -e can0
```

The `ip -details` output includes the current state (for example `ERROR-ACTIVE`, `ERROR-PASSIVE`, `BUS-OFF`) and, where the driver provides them, the TEC and REC values. Driver support varies.

#### Handling Error Frames in a SocketCAN Application

**Example**

```c
#include <linux/can.h>
#include <linux/can/error.h>
#include <linux/can/raw.h>
#include <stdio.h>
#include <sys/socket.h>
#include <unistd.h>

void enable_error_frames(int sock)
{
    can_err_mask_t mask = CAN_ERR_MASK;   /* receive all error classes */
    setsockopt(sock, SOL_CAN_RAW, CAN_RAW_ERR_FILTER, &mask, sizeof(mask));
}

void report_error(const struct can_frame *f)
{
    if (!(f->can_id & CAN_ERR_FLAG))
        return;

    if (f->can_id & CAN_ERR_BUSOFF)    puts("bus-off");
    if (f->can_id & CAN_ERR_RESTARTED) puts("controller restarted");

    if (f->can_id & CAN_ERR_CRTL) {
        if (f->data[1] & CAN_ERR_CRTL_TX_PASSIVE) puts("TX error passive");
        if (f->data[1] & CAN_ERR_CRTL_RX_PASSIVE) puts("RX error passive");
    }
    if (f->can_id & CAN_ERR_PROT) {
        if (f->data[2] & CAN_ERR_PROT_STUFF) puts("stuff error");
        if (f->data[2] & CAN_ERR_PROT_FORM)  puts("form error");
        if (f->data[2] & CAN_ERR_PROT_BIT)   puts("bit error");
        /* CRC errors are identified through the location byte data[3]
           where the driver supports it. */
    }
    if (f->can_id & CAN_ERR_ACK) puts("no ACK received");

    /* Counters are present only if the driver sets CAN_ERR_CNT
       (kernel and driver dependent). */
    if (f->can_id & CAN_ERR_CNT)
        printf("TEC=%u REC=%u\n", f->data[6], f->data[7]);
}
```

#### Reading Status on an STM32 bxCAN Controller

The bxCAN peripheral exposes the counters, the last error code, and state flags in its Error Status Register (`CAN_ESR`).

| `CAN_ESR` field | Meaning |
| --- | --- |
| EWGF (bit 0) | Error warning flag (a counter reached 96) |
| EPVF (bit 1) | Error passive flag |
| BOFF (bit 2) | Bus-off flag |
| LEC[2:0] (bits 6:4) | Last error code |
| TEC[7:0] (bits 23:16) | Transmit error counter |
| REC[7:0] (bits 31:24) | Receive error counter |

| LEC value | Meaning |
| --- | --- |
| 000 | No error |
| 001 | Stuff error |
| 010 | Form error |
| 011 | Acknowledgment error |
| 100 | Bit recessive error |
| 101 | Bit dominant error |
| 110 | CRC error |
| 111 | Set by software |

**Example**

```c
uint32_t esr = CAN1->ESR;
uint8_t  tec = (esr >> 16) & 0xFF;
uint8_t  rec = (esr >> 24) & 0xFF;
uint8_t  lec = (esr >> 4)  & 0x07;
int bus_off  = (esr & CAN_ESR_BOFF) != 0;
```

With `ABOM` set in `CAN_MCR`, the peripheral leaves bus off on its own once the recovery condition is met. With `ABOM` cleared, software must request initialization mode and then leave it to start recovery. Verify the exact sequence in the reference manual for the specific device.

#### Recovery with Backoff (Design Pattern)

**Example**

```c
#define FAST_ATTEMPTS   5u
#define FAST_DELAY_MS   10u
#define SLOW_DELAY_MS   1000u

static uint8_t busoff_count;

void on_bus_off(void)                 /* called by the CAN driver event */
{
    log_diagnostic_event(DTC_CAN_BUS_OFF, busoff_count);
    uint32_t delay = (busoff_count < FAST_ATTEMPTS) ? FAST_DELAY_MS
                                                    : SLOW_DELAY_MS;
    busoff_count++;
    schedule_once(can_controller_restart, delay);   /* placeholder API */
}

void on_stable_communication(void)    /* for example after N seconds error-free */
{
    busoff_count = 0;
}
```

`log_diagnostic_event`, `schedule_once`, and `can_controller_restart` are placeholders for the application's diagnostics, timer, and driver functions.

#### Higher-Layer Notifications

CANopen (CiA 301) defines emergency (EMCY) error codes that report fault confinement events:

| EMCY code | Meaning |
| --- | --- |
| `0x8110` | CAN overrun (objects lost) |
| `0x8120` | CAN in error passive mode |
| `0x8140` | Recovered from bus off |
| `0x8150` | CAN-ID collision |

### Diagnostics and Troubleshooting

#### Symptoms and Likely Causes

| Symptom | Likely causes |
| --- | --- |
| TEC stuck at 128 with constant retransmissions | Node is alone on the bus, all peers use a different bit rate, open CANH/CANL, or missing termination |
| Many stuff and form errors on every node | Bit-rate mismatch, wrong sample point or SJW, heavy noise, reflections |
| Sporadic CRC errors | EMI, weak shielding, ground offset, long stubs |
| Bit errors at a single node | Failing transceiver, short of CANH/CANL to supply or ground, TXD stuck, driver overload |
| Repeated bus-off after each restart | Persistent physical fault, timing mismatch, firmware defect, damaged transceiver |
| A newly connected node disrupts the whole bus | Wrong bit rate on the new node, which sends active error flags against valid traffic until its REC pushes it to error passive |

A node whose **REC** rises because of a wrong bit rate goes error passive and stops disturbing the bus, but it never goes bus off, because only the TEC leads to bus off. Use **listen-only (silent) mode** during bit-rate detection so the node cannot send ACKs or error frames.

#### Physical Layer Checklist

- Terminate both ends with 120 Ω. With power off, about 60 Ω should be measured between CANH and CANL.
- Typical dominant differential voltage is about 2 V (CANH about 3.5 V, CANL about 1.5 V). Recessive is about 0 V differential, with both lines at about 2.5 V.
- Keep stubs short, particularly at high bit rates.
- Check that all nodes share a compatible bit timing. A sample point in the range of roughly 75% to 87.5% is common.
- Many transceivers include a **TXD dominant timeout** that releases the bus if the transmit pin is stuck dominant. Timeout values vary by part [Inference].
- Capture traffic with an oscilloscope or logic analyzer with CAN decoding, and correlate error frames with their position in the frame.

### Failure Modes and Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the ACK as delivery confirmation | Frame may be lost to the intended consumer | Add application-level acknowledgment or sequence counters |
| Immediate automatic restart in every node | Error bursts repeat, faults hidden | Backoff, diagnostic logging, restart limits |
| Disabling retransmission without understanding the effect | Lost frames on arbitration loss or errors | Use single-shot mode only where an application timeout handles it |
| Ignoring error-passive state | Node's errors no longer disturb the bus and go unnoticed, but its frames can be delayed by suspend transmission | Monitor error status flags and counters, raise diagnostics |
| Assuming REC overflow leads to bus off | Wrong fault model | Only TEC leads to bus off |
| Relying on CRC alone for safety data | Residual undetected errors, inconsistent duplicates or omissions | End-to-end protection (counter, CRC, timeout) such as AUTOSAR E2E |
| Lone node testing | TEC stuck at 128, misleading results | Test with at least one acknowledging peer or a loopback setup |
| Overly aggressive bus-off recovery in all ECUs | Synchronized restarts and bus storms | Randomized or staggered backoff [Inference] |

### Best Practices

- Log every transition into error passive and bus off with a timestamp and the counter values.
- Use the error warning level as an early signal for preventive maintenance.
- Keep the restart policy explicit: a few fast attempts, then slower ones, with a limit on retries before the fault is escalated.
- Use listen-only mode for bit-rate detection and for passive monitoring tools.
- Protect safety-relevant signals end to end, because the CAN link layer alone cannot rule out inconsistent duplicates or omissions.
- Verify bit timing, termination, and cable topology during design, since many "protocol errors" are physical-layer problems.
- Validate counters and recovery behavior with fault-injection tests, for example by shorting the bus lines or forcing a mismatched bit rate.
- Consult the controller reference manual for implementation-specific behavior such as warning limits, restart sequences, and queue handling during bus off.

**Conclusion**

CAN's reliability rests on layered, mostly redundant mechanisms. Five checks catch the great majority of corruptions at the bit and frame level. Error frames force every node to drop a bad frame, and automatic retransmission recovers it. The TEC and REC counters then separate transient disturbances from persistent faults by moving a node from error active to error passive and, if its transmit errors continue, to bus off. Recovery from bus off needs 128 occurrences of 11 recessive bits at minimum, and robust systems add a software policy with logging and backoff on top. The mechanisms have limits: the ACK confirms only that some node received the frame, error-passive nodes cannot signal errors globally, and rare inconsistent duplicates or omissions can occur around the end of a frame, so critical data still needs application-level protection.

**Related Topics**

- CAN frame types: data, remote, error, and overload frames in detail
- Identifiers, arbitration, and message priority
- CAN bit timing, synchronization, sample point, and SJW configuration
- CAN physical layer (ISO 11898-2): transceivers, termination, and topology
- CAN FD error handling: CRC-17/21, stuff count, and transmitter delay compensation
- CAN XL error detection (header CRC and frame CRC)
- AUTOSAR CanSM, bus-off recovery strategies, and DEM integration
- End-to-end protection (AUTOSAR E2E profiles) for safety-critical signals
- CANopen emergency objects, heartbeat, and node guarding
- Fault injection and conformance testing (ISO 16845-1)
- Time-Triggered CAN and error handling in time-triggered communication