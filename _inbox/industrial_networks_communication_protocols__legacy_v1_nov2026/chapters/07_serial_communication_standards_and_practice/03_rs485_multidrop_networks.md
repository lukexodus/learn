## RS-485 Multidrop Networks


### Overview

RS-485 (formally **TIA/EIA-485-A**, with the electrical layer also described in ITU-T V.11 and ISO/IEC 8482 for the multipoint case) is a balanced differential serial interface designed for **multipoint** communication. Many drivers and receivers share one twisted pair, which lets a single bus serve a master and dozens of slaves, or a set of peers. This is the physical layer under Modbus RTU, PROFIBUS DP, BACnet MS/TP, DMX512, DH-485, many building automation and metering buses, and countless proprietary protocols.

RS-485 uses the same differential signaling principle as RS-422 (the receiver responds to the voltage difference between lines A and B, so common-mode noise cancels). Its distinguishing feature is **tri-state drivers**. Only one driver is active at a time, and every other driver releases the bus into a high-impedance state. The standard defines only the electrical layer. It does not define connectors, framing, addressing or media access, which the upper-layer protocol must provide.

**Key Points**

- Balanced differential signaling over twisted pair, with multiple drivers and receivers on one bus
- Up to 32 **unit loads** on a classic bus. Modern 1/4-, 1/8- and 1/10-unit-load transceivers allow up to 128, 256 or 320 nodes [Unverified for any specific part, check the datasheet]
- Driver output at least 1.5 V differential into a 54 Ω load (two 120 Ω terminators in parallel, with the bus loaded)
- Receiver sensitivity of ±200 mV, with a common-mode range of −7 V to +12 V
- Maximum data rate of about 10 Mbps at short distances (roughly 12 m), and a cable length of up to about 1200 m (4000 ft) at lower rates
- **Half-duplex** on one pair (2-wire), **full-duplex** on two pairs (4-wire)
- 120 Ω termination at **both ends** of the bus, with fail-safe biasing so that idle lines are not ambiguous
- Distance and speed figures depend on cable, loading, termination and noise. Verify against TIA-485-A and the transceiver datasheets

### Bus Topologies

#### 2-Wire Half-Duplex Bus

All nodes connect their A and B pins to a single twisted pair. Each node's driver output and receiver input are tied together on the same two lines, and a direction control signal selects transmit or receive.

```mermaid
flowchart LR
    T1[120 ohm termination] --- BUS[Twisted pair backbone: A and B]
    BUS --- N1[Node 1: master]
    BUS --- N2[Node 2: slave]
    BUS --- N3[Node 3: slave]
    BUS --- NN[Node N: slave]
    BUS --- T2[120 ohm termination]
```

This is the dominant industrial topology because it needs only one pair, ground reference and shield. The same pair carries requests and replies, so the protocol must **time-share** the bus (usually master/slave polling).

#### 4-Wire Full-Duplex Bus

A 4-wire network uses two pairs. One pair carries master-to-slave traffic (the master drives it, and all slaves receive). The other carries slave-to-master traffic (all slaves drive it in turn, and the master receives). The master's driver can stay enabled continuously, while the slaves' drivers are tri-stated except when they reply.

| Aspect | 2-wire | 4-wire |
| --- | --- | --- |
| Pairs | 1 | 2 |
| Duplex | Half | Full for the master (slaves still take turns replying) |
| Direction control | Needed in every node | Needed in slaves only (the master can keep its driver on) |
| Typical use | Modbus RTU, PROFIBUS, BACnet MS/TP | Older protocols that want simultaneous master transmit and receive |

#### Daisy Chain versus Star and Stub Rules

RS-485 expects a **linear bus** (daisy chain). Each node taps the line with the shortest possible stub, and both physical ends carry terminators.

```mermaid
flowchart LR
    subgraph good[Recommended: linear bus with short stubs]
        direction LR
        gT1[Term] --- gA[Node A] --- gB[Node B] --- gC[Node C] --- gT2[Term]
    end
    subgraph bad[Avoid: long stubs and star layouts]
        direction TB
        hub[Hub point] --- s1[Node 1, long stub]
        hub --- s2[Node 2, long stub]
        hub --- s3[Node 3, long stub]
        hub --- s4[Node 4, long stub]
    end
```

- Keep stubs as short as practical. A common rule is to keep a stub shorter than about 1/10 of the rise-time distance, or a few centimeters at multi-megabit rates and up to roughly 1 m at low rates [Inference: the limit depends on edge rate and noise margin].
- Star and ring layouts create multiple reflections, because a signal reaching a junction splits into several branches with mismatched impedance. If a star is unavoidable, use RS-485 hubs or repeaters that regenerate each branch as its own segment.
- Do not terminate a node in the **middle** of the bus. Only the two extreme ends take terminators.

### Electrical Specification

| Parameter | Value |
| --- | --- |
| Driver differential output (54 Ω load) | ≥ 1.5 V, ≤ 5 V |
| Driver common-mode output | −1 V to +3 V |
| Driver short-circuit current | ≤ 250 mA (some parts limit lower) |
| Receiver sensitivity | ±200 mV differential |
| Receiver common-mode range | −7 V to +12 V |
| Receiver input resistance (1 unit load) | ≥ 12 kΩ |
| Driver output in tri-state | High impedance, leakage within the unit load budget |
| Bus termination | 120 Ω at each end (about 54–60 Ω effective differential load) |
| Max unit loads | 32 (classic), more with fractional-load receivers |

**Logic polarity (TIA convention).** A voltage with $V_A - V_B$ **negative** is logic 1 (Mark, idle), and $V_A - V_B$ **positive** is logic 0 (Space). Manufacturers vary in how they label the A and B pins, and several data sheets use the opposite meaning. Verify with a meter and a scope before wiring [Unverified for a particular vendor].

#### Unit Loads and Node Count

One **unit load (UL)** is a receiver input resistance of 12 kΩ. The classic 32-UL limit follows from the driver's ability to drive its 54 Ω load plus the parallel receivers.

$$R_{\text{loads}} = \frac{12\ \text{k}\Omega}{N_{\text{UL}}}$$

**Example**

With 32 unit loads, the receivers present about $12\,\text{k}\Omega / 32 = 375\ \Omega$ in parallel, in addition to the two 120 Ω terminators (60 Ω combined). The total load is

$$R_{\text{total}} = \frac{60 \times 375}{60 + 375} \approx 51.7\ \Omega$$

This is close to the 54 Ω test load, which is why 32 UL is the traditional bound.

A modern 1/8-UL transceiver has a 96 kΩ input resistance. 256 such nodes present $96\,\text{k}\Omega / 256 = 375\ \Omega$, which is the same load as 32 full unit loads. That is the origin of the "256 nodes" figure. Mixing transceiver types on one bus requires adding the fractional loads:

$$\sum_i \text{UL}_i \le 32$$

### Tri-State Driver Operation and Direction Control

On a 2-wire bus, every node's transceiver has a **driver enable (DE)** and a **receiver enable (/RE)** input. Setting DE high turns the driver on, and setting /RE low turns the receiver on. Most designs tie DE and /RE together and drive them from one microcontroller GPIO, so the node is either transmitting (driver on, receiver off) or receiving (driver off, receiver on).

| DE | /RE | Mode |
| --- | --- | --- |
| 1 | 1 | Transmit only (receiver off) |
| 1 | 0 | Transmit with local echo (receiver sees own data) |
| 0 | 0 | Receive |
| 0 | 1 | Shutdown or idle, driver and receiver both off |

**Bus turnaround timing.** The software must raise DE before the first start bit and lower it only **after the last stop bit has completely left the UART shift register**. Dropping DE as soon as the last byte is written to the transmit buffer truncates the final character. Releasing it too late wastes time, and can cause the node to collide with the next transmitter.

**Automatic direction control.** Some designs avoid a dedicated GPIO by using the UART's hardware RS-485 mode (a DE signal output with programmable assert and de-assert times), or by using transceivers with automatic direction detection. These features vary by microcontroller and part.

```mermaid
sequenceDiagram
    participant M as Master firmware
    participant U as UART
    participant X as RS-485 transceiver
    M->>X: Set DE high (enable driver)
    M->>U: Write request bytes
    U->>X: TX bits on the line
    U-->>M: Transmit complete (shift register empty)
    M->>X: Set DE low (release bus)
    X-->>M: Receiver now listening for the response
```

### Termination

An RS-485 bus is a transmission line with a characteristic impedance $Z_0$ of about 120 Ω for typical RS-485 twisted pair. A terminator that matches $Z_0$ absorbs the wave and prevents reflections.

$$\Gamma = \frac{R_L - Z_0}{R_L + Z_0}$$

- With $R_L = Z_0 = 120\ \Omega$, $\Gamma = 0$ (no reflection).
- With an open end, $\Gamma = +1$ (full reflection).

**Rules**

- Terminate **both ends** of the bus with 120 Ω across A and B. Because RS-485 drivers can sit anywhere on the line, the signal travels in both directions, so both ends need a terminator.
- Do **not** terminate intermediate nodes. Extra terminators overload the driver and distort levels.
- Terminate when the signal's rise time is comparable to or shorter than the round-trip propagation delay. A conservative rule applies termination whenever the cable delay is greater than about one-quarter of the driver rise time [Inference: exact criteria depend on tolerance for ringing].
- At low baud rates (for example 9 600 baud) and short cables (tens of meters), termination is often optional, but it is cheap and rarely harmful apart from added loading.

**Example**

For a 500 m bus with a propagation delay of 5 ns/m, the one-way delay is 2.5 µs and the round trip is 5 µs. At 115 200 baud a bit lasts 8.68 µs, so a reflection can arrive inside the same bit interval and distort the sampling window. Terminating both ends keeps the signal clean.

**Termination variants**

| Type | Description | Notes |
| --- | --- | --- |
| Single 120 Ω resistor | Across A and B at each end | Simplest, draws DC current, so it loads the driver more |
| RC termination | 120 Ω in series with 1 nF to 10 nF | Blocks DC and saves power, but the idle bias level can drift between messages. Reduces common-mode DC load |
| Split termination | Two 60 Ω resistors with a capacitor to ground | Improves common-mode noise filtering at the cost of more parts |

### Fail-Safe Biasing

When no driver is active, the bus floats. The receiver's differential input is then near 0 V, inside the ±200 mV uncertainty band, and the receiver output may flip randomly. UARTs may then see false start bits, framing errors and garbage characters.

#### Bias Network

A **bias network** forces a defined idle state: a **pull-up** resistor from A to +V and a **pull-down** resistor from B to ground. These form a voltage divider with the terminators, producing at least +200 mV (typically 250–300 mV including margin) of idle differential voltage with the polarity of Mark.

$$V_{\text{idle}} = V_{CC} \times \frac{R_{\text{term,eq}}}{R_{\text{bias,up}} + R_{\text{term,eq}} + R_{\text{bias,down}}}$$

**Example**

Take $V_{CC} = 5\ \text{V}$, two 120 Ω terminators in parallel giving $R_{\text{term,eq}} = 60\ \Omega$ differentially, and equal 680 Ω bias resistors on each line:

$$V_{\text{idle}} = 5 \times \frac{60}{680 + 60 + 680} = 5 \times \frac{60}{1420} \approx 0.211\ \text{V}$$

This is barely above 200 mV and leaves little noise margin. Smaller bias resistors increase it (470 Ω each gives $5 \times 60/1000 = 0.30\ \text{V}$), at the price of extra DC current ($5/1000 = 5\ \text{mA}$). The designer must also account for the receivers' own 12 kΩ loads in parallel, which slightly lower the figure. Standards bodies and vendors publish biasing recommendations for typical protocols such as PROFIBUS and Modbus [Unverified for specific values].

#### Placement Rules

- Apply bias at **one point** on the bus only (typically at the master or at one terminated end). Multiple bias networks in parallel reduce the resistance and raise the DC load excessively.
- Alternatively, use **fail-safe transceivers**, whose receiver thresholds are shifted (for example −200 mV and −50 mV) so a 0 V differential reads as logic 1 and no external bias is needed.
- Bias resistors should be matched in value for symmetrical common-mode behavior.

### Cable, Shield and Grounding

- Use **shielded twisted pair** with a characteristic impedance near 120 Ω (specified RS-485 or Belden 9841-type cable is common). Keep the twist intact up to the connector.
- Use a **third conductor or shield** as the signal common to tie node grounds together. Insert a **100 Ω resistor** in series at each node's ground connection, or keep the shield grounded at one point [Inference: practices vary by standard and installation].
- Ground the shield at **one end** in low-frequency industrial installations to avoid ground loops, or use capacitive coupling at the other end for EMC. High-frequency links may require bonding at both ends.
- The receiver's **common-mode range of −7 V to +12 V** tolerates moderate ground potential differences. Ground offsets that exceed it cause errors and can damage devices. Use **isolated transceivers** or digital isolators when nodes are powered from separate supplies or are far apart.
- Keep RS-485 cables away from power conductors, variable-frequency drives and motor leads. Cross power cables at right angles.

### Distance versus Data Rate

| Data rate | Approximate maximum length |
| --- | --- |
| 10 Mbps | About 12 m (40 ft) |
| 1 Mbps | About 120 m (400 ft) |
| 100 kbps | About 1200 m (4000 ft) |
| 9 600 to 19 200 bps | About 1200 m, limited by cable resistance and noise |

A rule of thumb is that rate × length is approximately $10^{8}\ \text{bps}\cdot\text{m}$. The long-distance limit arises from the cable's DC resistance and signal attenuation, and from the receiver's requirement of at least 200 mV. Many practical networks run 19 200 to 115 200 baud over hundreds of meters. Actual limits vary by cable, node count, termination and noise [Unverified for specific installations].

### Media Access in Multidrop Networks

RS-485 defines no arbitration, so the protocol must ensure that **only one driver is active at a time**. Common schemes:

| Scheme | Mechanism | Examples |
| --- | --- | --- |
| **Master/slave polling** | One master sends a request. The addressed slave replies after a defined delay. Other slaves stay silent | Modbus RTU, many sensor buses |
| **Token passing** | A token message grants the right to transmit, and it passes around a logical ring | PROFIBUS DP (multi-master), BACnet MS/TP |
| **Time-slotted** | Each node transmits in an assigned time slot | Some proprietary and real-time buses |
| **Contention (CSMA-style)** | Nodes listen before sending, and back off after collisions | Rare, software-implemented |

If two drivers are enabled at once, a **bus contention** (collision) occurs. The signals fight, the waveform is corrupted, and the frames are discarded at the data-link layer by checksum or CRC. Modern transceivers include **thermal shutdown** and **current limiting** so that a long contention does not destroy them, but a node stuck with its driver enabled can hold the bus down indefinitely.

#### Addressing

Slave addresses are assigned by the protocol (for example 1–247 in Modbus RTU, with 0 reserved for broadcast). Address uniqueness is a configuration responsibility. **Duplicate addresses** cause two slaves to reply simultaneously, producing contention and corrupted replies.

### Timing Considerations

**Turnaround and inter-frame gaps.** After a master sends a request, it releases the bus and waits for a slave reply. A slave must hold off long enough that the master's driver is off, and the master must wait for a response timeout before declaring a failure. Modbus RTU also requires a silent interval of about 3.5 character times between frames to delimit messages.

$$T_{\text{char}} = \frac{11\ \text{bits}}{\text{baud}}, \qquad T_{3.5} = 3.5 \times T_{\text{char}}$$

**Example**

At 19 200 baud, with 11 bits per character (start + 8 data + parity + stop), $T_{\text{char}} = 11/19\,200 \approx 573\ \mu\text{s}$, so $T_{3.5} \approx 2.0\ \text{ms}$. Above 19 200 baud, Modbus RTU fixes the interval at 1.75 ms.

**Polling throughput.** For a master polling $N$ slaves in turn, one full scan takes

$$T_{\text{scan}} \approx N \times (T_{\text{request}} + T_{\text{turnaround}} + T_{\text{response}} + T_{\text{gap}})$$

**Example**

A Modbus RTU "read holding registers" request is 8 bytes. A reply with 10 registers is 25 bytes. At 19 200 baud with 11-bit characters, the request takes about $8 \times 573\ \mu\text{s} \approx 4.6\ \text{ms}$, and the reply about $25 \times 573\ \mu\text{s} \approx 14.3\ \text{ms}$. Adding 2 ms gaps and a 5 ms slave processing time, one transaction takes about 26 ms. For 20 slaves, a full scan takes about 0.52 s. At 115 200 baud the wire times shrink six-fold, but the slave processing time stays the same, so the improvement is smaller than the baud rate ratio.

### Repeaters, Hubs and Extending the Network

When a bus exceeds 32 UL, 1200 m or needs a non-linear layout, **repeaters** regenerate the signal and divide the network into **segments**. Each segment is terminated and loaded separately.

```mermaid
flowchart LR
    subgraph S1[Segment 1: up to 32 UL, 1200 m]
        direction LR
        A1[Master] --- A2[Slave 1] --- A3[Slave 2]
    end
    R[RS-485 repeater] 
    subgraph S2[Segment 2: up to 32 UL, 1200 m]
        direction LR
        B1[Slave 3] --- B2[Slave 4] --- B3[Slave 5]
    end
    A3 --- R --- B1
```

- A repeater adds a small propagation delay (typically some tens to hundreds of nanoseconds, plus direction switching logic in automatic types) that the protocol timing must tolerate.
- **Auto-direction repeaters** sense activity on one side and enable the driver on the other. They need to know the baud rate or have fast detection logic. Behavior varies, and protocols with long idle times or unusual bit patterns can confuse them.
- **Hubs** provide star-like wiring by presenting several segments from one node, each with its own driver and termination.
- **Fiber media converters** extend distance and provide isolation, which is useful between buildings.

### Protection and Isolation

Industrial RS-485 buses face lightning-induced surges, ground potential rise, ESD and wiring errors.

| Measure | Purpose |
| --- | --- |
| **TVS diodes** (bidirectional, from A and B to ground) | Clamp transients |
| **Series resistors or PTC fuses** (a few ohms to tens of ohms) | Limit surge and fault current |
| **Gas discharge tubes** | Divert large surges |
| **Digital isolators and isolated DC/DC** (or integrated isolated transceivers) | Break ground loops, withstand common-mode surges |
| **Transceivers with high ESD ratings** (±15 kV) and extended common-mode range | First-line protection |
| **Fault-tolerant transceivers** (tolerant of up to ±40 V or more on the bus pins) | Survive miswiring to power lines |

Protection components add capacitance and series resistance to the line, which reduces the maximum data rate, so the choice involves a trade-off.

### Hardware Example and Firmware Sketch

Typical transceivers include the MAX485 and SN65HVD72 family (basic), the MAX13487E (automatic direction), the ISO1500-class (isolated), and many fault-protected industrial parts [Unverified current availability]. The following diagram shows a typical 2-wire node.

```mermaid
flowchart LR
    MCU[MCU UART TX/RX and GPIO] -->|TX to DI| XC[RS-485 transceiver]
    XC -->|RO to RX| MCU
    MCU -->|GPIO to DE and /RE tied| XC
    XC ---|A| LA[Bus line A]
    XC ---|B| LB[Bus line B]
    LA --- TERM[120 ohm termination, only at bus ends]
    LB --- TERM
    LA --- BIAS[Bias resistors, one location on the bus]
    LB --- BIAS
```

The following Python-style pseudocode (written for a generic serial library with a GPIO-controlled direction pin) shows the correct turnaround sequence. It is a teaching model rather than production firmware, and the exact API depends on the platform.

```python
import time

DE_PIN = 17                       # drives DE and /RE tied together
BAUD = 19200
BITS_PER_CHAR = 11                # 8 data + parity + start + stop
T_CHAR = BITS_PER_CHAR / BAUD

def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def build_read_holding(slave, start, count):
    pdu = bytes([slave, 0x03]) + start.to_bytes(2, "big") + count.to_bytes(2, "big")
    crc = crc16_modbus(pdu)
    return pdu + crc.to_bytes(2, "little")          # Modbus CRC is little-endian

def transact(port, gpio, frame, response_len, timeout=0.2):
    gpio.write(DE_PIN, 1)                           # enable driver
    port.write(frame)
    port.flush()                                    # wait until the OS buffer is drained
    time.sleep(T_CHAR)                              # allow the UART shift register to empty
    gpio.write(DE_PIN, 0)                           # release bus and enable receiver
    port.timeout = timeout
    return port.read(response_len)

req = build_read_holding(slave=5, start=0x0000, count=2)
print(" ".join(f"{b:02X}" for b in req))
```

**Output**

```plaintext
05 03 00 00 00 02 C4 4F
```

Note that `port.flush()` on many operating systems only waits for the data to be handed to the UART hardware. The extra delay of one character time covers the final shifting. On embedded targets, use the UART's "transmission complete" flag instead of a fixed delay.

### Practical Example: Designing a 20-Node Modbus RTU Bus

A plant needs a master to poll 20 energy meters over a 600 m cable run at 19 200 baud.

1. **Check loading.** Each meter uses a transceiver of 1/2 UL (as stated in its datasheet, assumed here). $20 \times 0.5 = 10$ UL, which is well within the 32 UL budget.
2. **Select cable.** Shielded twisted pair, 120 Ω nominal impedance, 24 AWG or heavier.
3. **Layout.** Run a single linear bus. Each meter taps the bus through a short stub (under 0.5 m). Avoid branching.
4. **Terminate.** Place 120 Ω resistors at the master end and at the last meter only.
5. **Bias.** Install one bias network (for example 560 Ω pull-up and pull-down) at the master, or confirm the master's transceiver is fail-safe.
6. **Grounding.** Connect the shield to ground at the master end. Use isolated transceivers at the meters if they are powered from different circuits.
7. **Addressing and timing.** Assign unique addresses 1–20. Set the master's response timeout above the slowest meter's worst-case response time (for example 200 ms).
8. **Commission.** Poll each address individually, confirm the replies, then run a full scan and measure error counters.

Expected scan time at about 26 ms per transaction is $20 \times 26\ \text{ms} \approx 0.52\ \text{s}$.

### Comparison with RS-232 and RS-422

| Attribute | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- |
| Signaling | Single-ended | Differential | Differential |
| Drivers per line | 1 | 1 | Up to 32 UL (more with low-load parts) |
| Receivers per line | 1 | Up to 10 | Up to 32 UL (more with low-load parts) |
| Topology | Point-to-point | Simplex multidrop (one driver) | True multipoint (many drivers) |
| Wires for half-duplex | Not applicable | Not applicable | 1 pair |
| Wires for full-duplex | 3 minimum | 2 pairs | 2 pairs |
| Driver output | ±5 to ±15 V | ≥ 2 V differential | ≥ 1.5 V differential |
| Common-mode range | Ground reference required | ±7 V | −7 V to +12 V |
| Termination | None | Far end of each pair | Both bus ends |

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No communication at all | A and B swapped, DE never asserted, or wrong baud and framing | Swap the pair, check DE with a scope, compare settings |
| Garbage or random characters when idle | No fail-safe bias, so the floating bus chatters | Add one bias network, or use fail-safe transceivers |
| Last character of a message is corrupted | DE released before the last stop bit left the UART | Wait for the transmit-complete flag before dropping DE |
| Replies corrupted or doubled | Duplicate slave addresses, or a driver stuck enabled | Check address uniqueness, check that all DE pins default low at power-up |
| Errors that increase with cable length or baud | Missing termination, reflections, or too much attenuation | Add 120 Ω at both ends, lower the baud rate, check cable type |
| Errors when motors or drives start | Common-mode noise or ground surges | Use shielded cable, signal ground, isolated transceivers, keep away from power wiring |
| Works with few nodes, fails when more are added | Excessive loading, extra terminators, or long stubs | Sum the unit loads, remove middle terminators, shorten stubs |
| Bus held low or stuck after a fault | A node's driver is stuck enabled, or the transceiver is damaged | Disconnect nodes one at a time to isolate it |
| Idle differential voltage below 200 mV | Bias too weak, or too many terminators and loads | Measure with a meter, adjust bias resistors |
| Transceiver failure after a storm or switching event | Surge or ground potential rise | Add TVS and isolation, review the grounding scheme |

### Design Guidelines

- Use a **linear bus** with 120 Ω termination at **both ends only**, and keep stubs short.
- Provide **fail-safe biasing at one point**, or select fail-safe transceivers.
- Calculate the **unit load total**, and use repeaters beyond the limit.
- Use **120 Ω shielded twisted pair**, a signal common, and a defined shield-grounding strategy.
- Use **isolated transceivers and surge protection** in industrial and outdoor installations.
- Control the DE pin carefully: default low at reset, assert before transmit and release after the last bit has left the shift register.
- Make sure the upper-layer protocol enforces a **single transmitter at a time**, with unique addresses and sensible timeouts and retries.
- Label A and B polarity consistently across devices, and verify it with a meter during commissioning.
- Document the baud rate, framing, addressing, termination and bias locations for each segment.

### Conclusion

RS-485 extends differential signaling to true multipoint networks by allowing multiple tri-state drivers on one twisted pair. This makes it the standard physical layer for many industrial and building automation fieldbuses. Its robustness comes from balanced signaling, a wide common-mode range and long cable runs. Its limits come from the bus itself: only one driver may be active at a time, so a protocol must arbitrate access, and the bus must be wired as a terminated linear segment with short stubs, a controlled idle state and managed loading. Careful attention to termination, biasing, grounding, direction control timing and protection is what separates a reliable installation from one plagued by intermittent faults.

**Related Topics**

- RS-422 differential signaling and one-driver multidrop links
- Modbus RTU framing, CRC, timing and addressing
- PROFIBUS DP physical layer and token passing
- BACnet MS/TP and building automation networks
- Transmission-line theory: characteristic impedance, reflections and termination
- RS-485 isolation, surge protection and EMC design
- RS-485 repeaters, hubs and fiber converters
- Fail-safe biasing calculations and transceiver selection
- Protocol analyzers and oscilloscope decoding of RS-485 traffic
- Serial-to-Ethernet gateways for RS-485 networks