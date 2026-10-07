## CAN Error Handling and Fault Confinement


### Overview

Controller Area Network (CAN, ISO 11898-1) has one of the most thorough built-in error management schemes of any fieldbus. Every node participates in error detection, and the protocol defines how errors are signaled, how frames are retransmitted, and how a persistently faulty node is progressively restricted so it cannot disrupt the rest of the network.

The scheme has three cooperating parts:

- **Error detection**: five mechanisms (bit monitoring, stuff check, CRC check, form check, ACK check) run in every node on every frame.
- **Error signaling and recovery**: a node that detects an error transmits an error frame that destroys the current frame on the bus, and the original transmitter automatically retransmits.
- **Fault confinement**: each node keeps a Transmit Error Counter (TEC) and a Receive Error Counter (REC) and moves between three states (error-active, error-passive, bus-off) so that a defective node is eventually isolated.

**Key Points**

- Errors are detected by all nodes, not just the transmitter, and are globally signaled.
- A corrupted frame is destroyed on the bus and automatically retransmitted (unless the controller is configured for one-shot mode).
- TEC and REC increase faster on errors than they decrease on successes (a +8 vs −1 asymmetry for transmit errors), so a faulty node degrades quickly.
- A node with TEC > 255 enters **bus-off** and disconnects itself from the bus.
- CAN's detection capability is strong (Hamming distance 6 for classical CAN frames) but not absolute.

---

### Refresher: Dominant/Recessive Bits and Bit Stuffing

Two concepts underpin the error mechanisms:

- **Dominant (0) and recessive (1) bits**: the bus behaves as a wired-AND, so a dominant bit driven by any node overrides recessive bits driven by others.
- **Bit stuffing**: within the stuffed region (SOF through the CRC sequence), the transmitter inserts one complementary bit after five consecutive identical bits. Six identical consecutive bits in that region therefore indicate a violation.

---

### Error Detection Mechanisms

Five mechanisms operate concurrently. Three work at the bit/frame level (bit, stuff, form) and two at the message level (CRC, ACK).

| Mechanism | Detected by | What is checked |
| --- | --- | --- |
| Bit monitoring | Transmitter | Each transmitted bit is compared with the bus level read back |
| Stuff check | Any node | Six consecutive identical bits in the stuffed region |
| CRC check | Receivers | Received CRC sequence versus locally computed CRC |
| Form check | Any node | Fixed-form fields contain the expected recessive values |
| ACK check | Transmitter | At least one receiver overwrote the ACK slot with dominant |

#### Bit Monitoring (Bit Error)

The transmitter reads back the bus while transmitting. If the value read differs from the value sent, a **bit error** is raised, with these exceptions where a mismatch is legitimate:

1. During the **arbitration field**, sending recessive and reading dominant means arbitration was lost, not an error.
2. In the **ACK slot**, the transmitter sends recessive and expects to read dominant (acknowledgment).
3. A node sending a **passive error flag** (recessive bits) and reading dominant is not a bit error.

A transmitter that sends dominant but reads recessive is always a bit error, indicating a physical fault or noise.

#### Stuff Check (Stuff Error)

Any node detecting six consecutive identical bits between SOF and the end of the CRC sequence signals a **stuff error**. This catches baud-rate mismatch, noise-induced bit flips, and corrupted transmissions.

#### CRC Check (CRC Error)

The transmitter computes a 15-bit CRC over the unstuffed stream from SOF through the data field, using the generator polynomial:

$$G(x) = x^{15} + x^{14} + x^{10} + x^{8} + x^{7} + x^{4} + x^{3} + 1$$

Each receiver recomputes the CRC and compares it with the received CRC sequence. A mismatch causes a **CRC error**. Note that the CRC error is signaled only after the ACK delimiter (the error flag starts after the ACK delimiter, not immediately), which lets the ACK slot complete normally.

The code has a Hamming distance of 6 for the classical CAN frame length: up to 5 randomly distributed bit errors in a frame are guaranteed to be detected (by the combined effect of CRC and other checks, per the protocol design).

#### Form Check (Form Error)

Certain fields must be recessive by definition: the **CRC delimiter**, **ACK delimiter**, and **EOF**. If a node observes a dominant bit in one of these fields, it raises a **form error**. Exceptions apply:

- A dominant bit in the **last bit of EOF** is treated by receivers as an overload condition, not a form error, and the frame is considered valid.
- A dominant bit in the **last bit of EOF** as seen by the transmitter is a form error and triggers retransmission (behavior around the last EOF bit is defined precisely in ISO 11898-1).

#### ACK Check (ACK Error)

The transmitter sends a recessive ACK slot. If no receiver drives it dominant, the transmitter raises an **ACK error**. It means no node correctly received the frame. Note that the ACK does not prove that *all* receivers got the frame, only that at least one did.

**Example: Which mechanism catches which fault?**

| Fault scenario | Likely detecting mechanism |
| --- | --- |
| A single bit flipped by EMI in the data field | Stuff or CRC error at receivers; bit error at the transmitter if the flip is on its own driven bit |
| Node configured with wrong bit rate | Stuff error / form error |
| Transceiver stuck recessive on a transmitting node | Bit error at that node |
| Node alone on the bus (no other receivers) | ACK error at the transmitter |
| Dominant glitch in CRC delimiter | Form error |

---

### Error Frames

When any node detects an error, it transmits an **error frame** at the next opportunity:

- For stuff, bit, form, and ACK errors, the error flag begins at the **next bit** after detection.
- For CRC errors, the flag begins **after the ACK delimiter**.

An error frame has two fields:

1. **Error flag** (6 bits)
   - **Active error flag**: 6 consecutive dominant bits (sent by error-active nodes).
   - **Passive error flag**: 6 consecutive recessive bits (sent by error-passive nodes).
2. **Error delimiter**: 8 recessive bits.

Because an active error flag consists of six dominant bits, it violates the stuffing rule, so every node on the bus detects a stuff error and also transmits its own error flag. The superposition of these flags on the bus can extend the total **error flag superposition** to between 6 and 12 dominant bits.

After the flags, nodes send recessive bits until the bus becomes recessive, then count 8 recessive bits to complete the error delimiter. Then a 3-bit intermission follows before nodes may start a new transmission.

**Error frame timing diagram (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" font-family="monospace" font-size="12">
<title>CAN Error Frame Structure (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">CAN Error Frame Structure (svg_diagram)</text>

<text x="10" y="80" fill="#000">Dominant</text>
<text x="10" y="180" fill="#000">Recessive</text>

<polyline fill="none" stroke="#1f4e9c" stroke-width="2" points="90,180 130,180 130,80 160,80 160,180 200,180 200,80 220,80 220,180 260,180 260,80 320,80 320,180 380,180 380,180 380,180 380,80" />

<rect x="320" y="60" width="0" height="0" fill="none" />
<polyline fill="none" stroke="#c0392b" stroke-width="2" points="380,80 500,80 500,180 660,180 720,180" />

<text x="150" y="215" text-anchor="middle">Frame in progress</text>
<text x="290" y="100" text-anchor="middle" fill="#1f4e9c">Error detected</text>
<line x1="380" y1="50" x2="380" y2="200" stroke="#888" stroke-dasharray="4,3" />
<line x1="500" y1="50" x2="500" y2="200" stroke="#888" stroke-dasharray="4,3" />
<line x1="660" y1="50" x2="660" y2="200" stroke="#888" stroke-dasharray="4,3" />
<text x="440" y="50" text-anchor="middle" fill="#c0392b">Error flag (6 dominant)</text>
<text x="580" y="50" text-anchor="middle" fill="#2c3e50">Error delimiter (8 recessive)</text>
<text x="710" y="50" text-anchor="middle" fill="#2c3e50">IFS</text>
</svg>

**Sequence of events after an error**

```mermaid
sequenceDiagram
    participant TX as Transmitter
    participant RX1 as Receiver 1
    participant RX2 as Receiver 2
    participant Bus
    TX->>Bus: Data frame
    Note over RX1,Bus: RX1 detects error (e.g., CRC/stuff)
    RX1->>Bus: Active error flag (6 dominant)
    Bus-->>TX: Stuff error seen
    Bus-->>RX2: Stuff error seen
    TX->>Bus: Own error flag (superposition)
    RX2->>Bus: Own error flag (superposition)
    Note over TX,RX2: Bus returns recessive
    TX->>Bus: Error delimiter (8 recessive)
    RX1->>Bus: Error delimiter (8 recessive)
    RX2->>Bus: Error delimiter (8 recessive)
    Note over TX,RX2: Intermission (3 bits)
    TX->>Bus: Automatic retransmission of original frame
```

---

### Overload Frames (Related Mechanism)

An **overload frame** has the same format as an active error frame (6 dominant bits plus 8 recessive delimiter bits) but is triggered differently. It is not an error. Overload frames are generated when:

1. A receiver needs extra time before it can accept the next frame (internal conditions).
2. A dominant bit is detected during the **intermission** (first two bits), or in the last bit of EOF for receivers.

At most two overload frames may be generated consecutively to delay the next data or remote frame. Overload frames do not affect the error counters.

---

### Fault Confinement

#### Error Counters

Each CAN node maintains two counters:

- **TEC**: Transmit Error Counter.
- **REC**: Receive Error Counter.

#### Counter Update Rules

The exact rule set in ISO 11898-1 has several numbered cases and exceptions; the principal rules are:

**Receive Error Counter (REC)**

| Condition | REC change |
| --- | --- |
| Receiver detects an error (except a bit error during an active error flag or overload flag) | +1 |
| Receiver detects a dominant bit as the first bit after sending its own error flag | +8 |
| Receiver detects a bit error while sending an active error flag or overload flag | +8 |
| Successful reception of a frame (REC between 1 and 127) | −1 |
| Successful reception when REC > 127 | REC set to a value between 119 and 127 |
| After detecting 14 consecutive dominant bits following an active error/overload flag (or 8 after a passive error flag), plus each additional 8 consecutive dominant bits | +8 |

**Transmit Error Counter (TEC)**

| Condition | TEC change |
| --- | --- |
| Transmitter sends an error flag (general case) | +8 |
| Successful transmission (TEC > 0) | −1 |
| Bit error while sending an active error flag or overload flag | +8 |
| After 14 consecutive dominant bits following an active error/overload flag (or 8 after a passive error flag), plus each additional 8 | +8 |

**Documented exceptions where TEC is not incremented**

1. A transmitter that is error-passive detects an **ACK error** and does not detect a dominant bit while sending its passive error flag.
2. A transmitter sends an error flag because of a **stuff error during arbitration**, where the stuff bit should have been recessive and was sent recessive but was read dominant.

These exceptions prevent a node that is alone (or whose peers are absent) from driving itself to bus-off just because nobody acknowledges it.

Because a transmit error adds 8 and a successful transmission subtracts only 1, a node whose transmissions fail more than roughly 1 in 9 attempts will see its TEC climb steadily. [Inference] This asymmetry is chosen so that intermittent faults tolerate occasional errors but persistent faults escalate quickly. Exact counter behavior varies with controller implementation details, so consult the controller datasheet.

#### The Three Error States

| State | Condition | Behavior |
| --- | --- | --- |
| **Error-active** | TEC ≤ 127 and REC ≤ 127 | Normal participation; sends **active** error flags (6 dominant bits) |
| **Error-passive** | TEC > 127 or REC > 127 (and TEC ≤ 255) | Sends **passive** error flags (6 recessive bits); must wait an additional **suspend transmission** period of 8 recessive bits after a transmission before starting another |
| **Bus-off** | TEC > 255 | Node cannot send or receive; disconnected from the bus |

**State-transition diagram**

```mermaid
stateDiagram-v2
    [*] --> ErrorActive: Power-up / reset
    ErrorActive --> ErrorPassive: TEC > 127 or REC > 127
    ErrorPassive --> ErrorActive: TEC <= 127 and REC <= 127
    ErrorPassive --> BusOff: TEC > 255
    ErrorActive --> BusOff: TEC > 255
    BusOff --> ErrorActive: Recovery: 128 occurrences of 11 consecutive recessive bits
```

#### Why the Distinction Matters

- **Error-active nodes** can destroy any frame they find faulty. This is appropriate for a healthy node.
- **Error-passive nodes** can no longer destroy frames with dominant flags. A node whose own reception is suspect (perhaps it is the faulty one) must not be able to corrupt good traffic on the network. Its passive flag is only visible if the node is the transmitter.
- **Bus-off nodes** are fully removed from the bus, so a stuck-dominant or babbling controller cannot monopolize arbitration.

#### Suspend Transmission

An error-passive node that has just transmitted must wait **8 additional recessive bit times** after the intermission (11 total idle bits, 3 intermission + 8 suspend) before starting its next transmission. This lets other nodes with pending frames win arbitration ahead of a suspect node.

#### Bus-Off Recovery

A bus-off node may return to error-active state (with TEC and REC reset to 0) after observing **128 occurrences of 11 consecutive recessive bits** on the bus. Depending on the controller, recovery is either:

- **Automatic**, after the 128 × 11 recessive bit-time condition is met; or
- **Manual/software-controlled**, requiring the application to request recovery, letting the software apply a back-off policy.

At 500 kbit/s, the minimum bus-off recovery time is:

$$t_{recover} = \frac{128 \times 11}{500{,}000\ \text{bit/s}} = 2.816\ \text{ms}$$

This is a lower bound on an otherwise idle bus; busier buses take longer because the recessive sequences must occur during actual idle periods.

**Example: Simulating counter behavior**

A node is transmitting, and every frame fails with a bit error until it reaches bus-off. Starting from TEC = 0:

| Attempt | Event | TEC | State |
| --- | --- | --- | --- |
| 1 | Error, +8 | 8 | Error-active |
| 2 | Error, +8 | 16 | Error-active |
| ... | ... | ... | ... |
| 16 | Error, +8 | 128 | **Error-passive** (TEC > 127) |
| 17 | Error, +8 | 136 | Error-passive |
| ... | ... | ... | ... |
| 32 | Error, +8 | 256 | **Bus-off** (TEC > 255) |

**Output**: 32 consecutive failed transmissions drive a node from error-active to bus-off; the node is silent after that.

The count of failures needed is derived from:

$$n_{bus\text{-}off} = \left\lfloor \frac{255}{8} \right\rfloor + 1 = 32$$



---

### Frame Retransmission and Latency Impact

When a frame is destroyed by an error, the transmitter automatically resubmits it and re-enters arbitration. Consequences:

- The frame competes again with any newly pending frames and retains priority by identifier.
- Each error costs bus time: the error frame (up to 20 bits with superposition, plus 8-bit delimiter and 3-bit intermission) plus the retransmitted frame.
- In schedulability analysis, the per-error overhead is often bounded as:

$$E(t) = \left(31\,\tau_{bit} + \max_{k \in hp(m)} C_k\right) \cdot n_{err}(t)$$

where $n_{err}(t)$ is the maximum number of errors assumed within interval $t$, $\tau_{bit}$ is the bit time, $C_k$ is the transmission time of message $k$, and $hp(m)$ is the set of messages with priority at least that of message $m$. The constant 31 bit times is the commonly cited maximum error-frame overhead (roughly 17–31 bits depending on the analysis; verify against your chosen reference). [Inference] Real fault models (for example, bursts versus sporadic errors) change $n_{err}(t)$ considerably.

Many controllers offer a **single-shot** (no automatic retransmission) mode, used for time-triggered communication (for example, TTCAN) where retransmission would violate the schedule.

---

### Error Detection Capability

| Property | Value / Behavior |
| --- | --- |
| Hamming distance (classical CAN) | 6 for frames up to the maximum length |
| Guaranteed detection | Up to 5 randomly distributed bit errors in a message |
| Burst error detection | Bursts up to 15 bits (the CRC length) |
| Residual undetected error probability | Commonly stated as extremely low (on the order of $4.7 \times 10^{-11}$ times the message error rate under the original design assumptions) |

The residual probability figure comes from the original design analysis and depends on the assumed bit error rate and error model. [Unverified] Real-world values in installed systems differ, and dependent errors at the physical layer (for example, a transceiver corrupting the same bit at every node) can defeat the assumptions. There is also a known weakness: an error confined to the local view of one node (for example, a disturbance on the last EOF bit) can lead to **inconsistent message omission or duplication** across nodes in specific edge cases.

---

### Common Error Scenarios

**Scenario 1: Missing termination or bad wiring**

- Symptoms: sporadic stuff/CRC/form errors, rising REC/TEC on multiple nodes.
- Cause: signal reflections corrupt bit levels.
- Fix: verify 120 Ω termination at both bus ends (about 60 Ω measured between CAN_H and CAN_L with power off) and check stub lengths.

**Scenario 2: Baud-rate or bit-timing mismatch**

- Symptoms: the mismatched node produces error frames continuously and quickly reaches error-passive or bus-off; other nodes see repeated stuff errors.
- Fix: align bit rate, sampling point, and SJW configuration across all nodes.

**Scenario 3: Single node powered on an otherwise empty bus**

- Symptoms: ACK errors at the transmitter.
- Behavior: the transmitter retries indefinitely; because of the ACK-error exception above, TEC stops growing at the error-passive boundary (TEC does not exceed 127 from ACK errors alone), so the node does not go bus-off.

**Scenario 4: Stuck-dominant node (for example, a shorted transceiver)**

- Symptoms: bus permanently dominant; all communication halts.
- Note: CAN fault confinement cannot help if the fault is in the physical layer and holds the bus dominant. Transceivers with a TXD dominant timeout, or a bus guardian, are used to detect and release the bus.

**Scenario 5: Babbling node**

- Symptoms: a node floods the bus with high-priority frames, starving lower-priority traffic.
- Note: error confinement does not detect this, since the frames are valid. Application-layer monitoring or bus guardians are required.

---

### Practical Implementation

#### Reading Error State on Linux (SocketCAN)

SocketCAN exposes error frames and controller state. Enable error reporting and read the state using `ip` and `candump`:

```bash
# Bring up interface with automatic bus-off recovery after 100 ms
sudo ip link set can0 type can bitrate 500000 restart-ms 100
sudo ip link set can0 up

# Show detailed state (includes TEC/REC and error-state counters)
ip -details -statistics link show can0

# Dump error frames along with normal traffic
candump -e can0
```

**Output** (abbreviated, illustrative):



```
can0  20000004  [8]  00 00 00 00 00 00 00 00   ERRORFRAME
        controller-problem{rx-error-warning}
```

The exact output and field names vary with kernel version and driver.

#### Reading Error Frames in C (SocketCAN)

```c
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <net/if.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <linux/can.h>
#include <linux/can/raw.h>
#include <linux/can/error.h>

int main(void) {
    int s = socket(PF_CAN, SOCK_RAW, CAN_RAW);
    struct ifreq ifr;
    strcpy(ifr.ifr_name, "can0");
    ioctl(s, SIOCGIFINDEX, &ifr);

    struct sockaddr_can addr = {0};
    addr.can_family  = AF_CAN;
    addr.can_ifindex = ifr.ifr_ifindex;
    bind(s, (struct sockaddr *)&addr, sizeof(addr));

    /* Request all error classes */
    can_err_mask_t mask = CAN_ERR_MASK;
    setsockopt(s, SOL_CAN_RAW, CAN_RAW_ERR_FILTER, &mask, sizeof(mask));

    struct can_frame f;
    while (read(s, &f, sizeof(f)) > 0) {
        if (f.can_id & CAN_ERR_FLAG) {
            if (f.can_id & CAN_ERR_BUSOFF)
                puts("Bus-off");
            if (f.can_id & CAN_ERR_CRTL) {
                if (f.data[1] & CAN_ERR_CRTL_TX_PASSIVE)
                    puts("TX error-passive");
                if (f.data[1] & CAN_ERR_CRTL_RX_PASSIVE)
                    puts("RX error-passive");
            }
            if (f.can_id & CAN_ERR_PROT) {
                if (f.data[2] & CAN_ERR_PROT_STUFF) puts("Stuff error");
                if (f.data[2] & CAN_ERR_PROT_FORM)  puts("Form error");
                if (f.data[2] & CAN_ERR_PROT_BIT)   puts("Bit error");
            }
            if (f.can_id & CAN_ERR_ACK)
                puts("ACK error");
        }
    }
    close(s);
    return 0;
}
```

**Output** (example when a mismatched-rate node transmits)



```
Stuff error
Stuff error
TX error-passive
Bus-off
```

#### Bus-Off Recovery Policy

A robust application policy typically:

1. Detects the bus-off event via interrupt or status flag.
2. Logs the event and increments a diagnostic counter.
3. Waits a back-off delay (fixed or exponential) before requesting recovery.
4. Limits the number of recovery attempts, then declares a persistent fault and enters a safe state.

Some safety standards and OEM specifications (for example, automotive network management requirements) define specific bus-off recovery timing; follow the applicable document.

---

### Error Handling in CAN FD

CAN FD keeps the same five detection mechanisms and error-state model, with these differences:

- **CRC**: longer polynomials (17-bit for payloads up to 16 bytes, 21-bit above) improve detection for the longer data frames.
- **Stuff count and fixed stuff bits**: in the CRC field, stuffing is fixed-position rather than dynamic, and a stuff-bit counter with parity protects against stuffing-related errors.
- **Bit-rate switching**: the transmitter switches to the data-phase bit rate after BRS and returns to nominal after the CRC delimiter, so transceiver delay compensation (TDC) is used to measure the bit correctly at high data rates. Errors arising from an incorrect secondary sample point appear as bit errors.
- **Error signaling** occurs at the nominal bit rate (error flags are sent using the arbitration-phase timing in most implementations; verify per the controller and ISO 11898-1 revision).
- **Protocol exception handling**: some controllers can ignore CAN FD frames rather than raising errors when connected to a mixed classical/FD network (ISO 11898-1:2015 defines protocol exception event behavior).

---

### Diagnostic and Monitoring Techniques

| Technique | Purpose |
| --- | --- |
| Read TEC/REC periodically | Detect a node drifting toward error-passive before failure |
| Log error frames (`candump -e`) | Correlate error types with events (ignition, motors switching) |
| Oscilloscope with CAN decode | Inspect signal quality, sample point, ringing, and dominant levels |
| Bus load analysis | Ensure retransmissions do not push load beyond limits |
| Disconnect/isolate nodes one at a time | Find the faulty node when many are on the bus |
| Measure bus resistance | Confirm ~60 Ω between CAN_H and CAN_L with power off |
| Check for reflections | Identify excessive stubs or missing termination |

**Interpreting counter patterns**

- **TEC rising on one node, REC stable elsewhere**: the fault is likely local to that node's transmitter, transceiver, or wiring.
- **REC rising on several nodes**: a bus-wide problem (noise, termination) or a single node sending malformed frames.
- **Node repeatedly enters bus-off**: persistent bit-timing mismatch, transceiver fault, or physical layer damage.

---

### Design Recommendations

1. **Terminate and route correctly**: 120 Ω at both ends, short stubs, twisted pair cabling, and proper grounding and shielding.
2. **Match bit timing everywhere**: agree on bit rate, sample point, and SJW; verify with tolerance on oscillators (crystal rather than RC oscillators for high rates).
3. **Monitor error state in the application**: expose TEC/REC or state through diagnostics, and treat error-passive as a warning condition.
4. **Implement a controlled bus-off recovery policy** rather than instant restart loops that can repeatedly disturb the bus.
5. **Use transceivers with protective features** (TXD timeout, undervoltage detection, thermal shutdown) to stop physical faults from bringing down the bus.
6. **Account for error overhead in timing analysis** for hard real-time messages.
7. **Add application-level safeguards** (message counters, timeouts, checksums such as those defined in E2E protection profiles) since CAN's protocol-level guarantees do not cover every fault type.

---

**Conclusion**

CAN's error handling combines distributed detection, immediate global signaling, automatic retransmission, and progressive fault confinement. The five detection mechanisms catch errors at the bit, frame, and message levels; error frames ensure that all nodes discard a corrupted frame consistently; and the TEC/REC counters together with the error-active, error-passive, and bus-off states isolate persistently faulty nodes so that they cannot degrade the network. Its limits, notably physical-layer stuck faults, babbling nodes, and rare inconsistent-omission cases, are addressed by transceiver features, bus guardians, and higher-layer protection mechanisms.

**Related Topics**

- CAN arbitration and bit stuffing
- CAN bit timing: segments, sample point, and synchronization jump width
- CAN frame formats (data, remote, error, overload)
- CAN FD frame format, transceiver delay compensation, and protocol exception
- CAN physical layer: transceivers, termination, and topology
- Worst-case response-time analysis with error overhead
- Time-triggered CAN (TTCAN) and single-shot transmission
- End-to-End (E2E) protection profiles and safety mechanisms
- Bus guardians and babbling-idiot protection
- CANopen error control: emergency messages, heartbeat, and node guarding
- SocketCAN diagnostics and CAN analyzer tooling