## RS-422 Differential Signaling


### Overview

RS-422 (formally **TIA/EIA-422-B**, with the electrical characteristics of ITU-T **V.11** and the earlier X.27) is a serial interface standard that uses **balanced differential signaling**. Each signal travels on a **twisted pair** and is measured as the voltage *difference* between the two wires, not against a common ground. This rejects noise that couples equally onto both conductors (common-mode noise), which gives RS-422 much better distance and noise immunity than the single-ended RS-232 interface.

RS-422 is defined for **one driver and up to ten receivers** on a line (a multidrop, simplex-per-pair topology). Full-duplex communication between two nodes requires **two pairs**, one in each direction. It specifies only the electrical layer: it defines no connector, no framing, and no data-link protocol. A UART provides asynchronous framing, and higher-level protocols such as Modbus RTU, DMX512 (physical layer is RS-485), Pelco-D or proprietary protocols run above it.

**Key Points**

- Balanced differential voltage drive over twisted pair
- One driver, up to 10 receivers per line (unidirectional pair)
- Maximum data rate about 10 Mbps at short distances (up to roughly 12 m), and about 100 kbps at 1200 m (4000 ft)
- Driver differential output at least 2 V (loaded with 100 Ω), and no more than 6 V open-circuit
- Receiver sensitivity of ±200 mV differential, with a common-mode input range of ±7 V
- Typical full-duplex 4-wire link plus signal ground, with 100–120 Ω termination at the far end of each pair
- Distance and speed figures are guidelines that depend on cable, driver, termination and noise. Verify against TIA-422-B and the transceiver datasheet

### Single-Ended versus Differential Signaling

In a single-ended link (RS-232, TTL UART) the receiver compares one wire against a shared ground. Any noise or ground offset adds directly to the signal. In a differential link the transmitter drives two complementary lines, A and B, and the receiver responds to $V_A - V_B$.

$$V_{\text{diff}} = V_A - V_B$$



$$V_{\text{cm}} = \frac{V_A + V_B}{2}$$

Noise induced equally on both wires (hum, ground offset, coupled interference) appears in $V_{\text{cm}}$ and cancels in $V_{\text{diff}}$. The ability of the receiver to suppress it is the **common-mode rejection ratio (CMRR)**.

**Example**

A driver sends $V_A = +2.5\ \text{V}$ and $V_B = +0.5\ \text{V}$ relative to its local ground. Then $V_{\text{diff}} = 2.0\ \text{V}$ and $V_{\text{cm}} = 1.5\ \text{V}$. If a ground offset and interference add $+4\ \text{V}$ to both wires at the receiver, the receiver sees $V_A = 6.5\ \text{V}$ and $V_B = 4.5\ \text{V}$. The difference is still $2.0\ \text{V}$, and the common-mode voltage is $5.5\ \text{V}$, which is inside the $\pm 7\ \text{V}$ receiver range, so the data is received correctly.

### Electrical Specification

#### Logic Levels

RS-422 defines polarity by the sign of the differential voltage. Naming conventions are a frequent source of confusion, because manufacturers label the two lines A/B or Y/Z (driver) and A/B (receiver) differently. The TIA convention is:

| Condition | Differential voltage $V_A - V_B$ | Logic state |
| --- | --- | --- |
| Binary 1 (OFF, Mark) | $V_B > V_A$, so $V_{AB}$ negative | Mark / idle for async data |
| Binary 0 (ON, Space) | $V_A > V_B$, so $V_{AB}$ positive | Space |

Some datasheets define the opposite polarity for their A and B pins, so check the specific part and verify with a scope or multimeter before wiring.

#### Driver and Receiver Parameters

| Parameter | Value |
| --- | --- |
| Driver differential output (loaded, 100 Ω) | ≥ 2 V |
| Driver differential output (open circuit) | ≤ 6 V |
| Driver common-mode output | Within about ±3 V |
| Driver short-circuit current | ≤ 150 mA (typical limit) |
| Receiver input sensitivity | ±200 mV differential |
| Receiver common-mode range | −7 V to +7 V |
| Receiver input resistance | ≥ 4 kΩ (a unit load is 12 kΩ in RS-485) |
| Maximum receivers per driver | 10 |
| Recommended termination | 100 Ω to 120 Ω across the pair at the far end |
| Maximum cable length | About 1200 m (4000 ft) at low data rates |

The 2 V driver output into 100 Ω versus ±0.2 V receiver sensitivity leaves a margin of about 1.8 V for attenuation and noise on the line.

#### Rate versus Distance

The standard provides a graph rather than a table, and the curve is commonly summarized as follows. Real limits depend on cable, loss, termination and jitter tolerance, so treat the numbers as rules of thumb [Unverified for any specific installation].

| Data rate | Approximate maximum distance |
| --- | --- |
| 10 Mbps | About 12 m (40 ft) |
| 1 Mbps | About 120 m (400 ft) |
| 100 kbps | About 1200 m (4000 ft) |
| Below 100 kbps | Limited at about 1200 m by cable DC resistance rather than rate |

A common approximation is the product limit

$$\text{Rate} \times \text{Length} \lesssim 10^{8}\ \text{bps}\cdot\text{m}$$

For example, 1 Mbps would give $10^{8}/10^{6} = 100$ m, which is consistent with the table's order of magnitude. At long lengths the limit is the voltage drop across the cable resistance and the signal still needing to exceed 200 mV at the receiver.

**Example: DC loss over a long cable**

A 1000 m run of 24 AWG twisted pair has a loop resistance of about $2 \times 84\ \Omega = 168\ \Omega$ per pair [Unverified typical value, check the cable datasheet]. With a 120 Ω termination at the far end and a driver sourcing a few volts, the receiver voltage divider is

$$V_{\text{rx}} = V_{\text{drv}} \times \frac{R_{\text{term}}}{R_{\text{term}} + R_{\text{loop}} + R_{\text{src}}}$$

Taking $V_{\text{drv}} = 4\ \text{V}$ open-circuit, $R_{\text{src}} \approx 20\ \Omega$, $R_{\text{loop}} = 168\ \Omega$ and $R_{\text{term}} = 120\ \Omega$:

$$V_{\text{rx}} \approx 4 \times \frac{120}{120 + 168 + 20} \approx 1.56\ \text{V}$$

This is well above the 200 mV threshold, so DC attenuation is acceptable at 1000 m. At higher rates the dominant degradation becomes cable capacitance, skin-effect loss and jitter, which is why the maximum rate falls with length.

### Topology and Wiring

#### Point-to-Point Full Duplex

The most common RS-422 link uses two pairs, one per direction, plus a signal common.

```mermaid
flowchart LR
    subgraph N1[Node 1]
        D1[Driver TX]
        R1[Receiver RX]
    end
    subgraph N2[Node 2]
        R2[Receiver RX]
        D2[Driver TX]
    end
    D1 -->|Pair 1: TX+ and TX-| R2
    D2 -->|Pair 2: TX+ and TX-| R1
    R2 --- T1[120 ohm termination]
    R1 --- T2[120 ohm termination]
```

Each pair is terminated at its receiving end. A signal common (ground reference) wire or a high-value resistor path to ground is usually provided so that the common-mode voltage stays within the receiver range.

#### Multidrop (One Driver, Many Receivers)

An RS-422 driver can feed up to ten receivers on a shared pair. This is used for broadcast links such as a controller sending commands to several displays or remote units.

```mermaid
flowchart LR
    DRV[Driver, master TX] --- BUS[Twisted pair bus]
    BUS --- RX1[Receiver 1]
    BUS --- RX2[Receiver 2]
    BUS --- RX3[Receiver 3]
    BUS --- RXN[Receiver N, up to 10]
    BUS --- TERM[120 ohm termination at far end]
```

Several slaves that must *reply* need their own drivers, which RS-422 does not allow on the same pair. Replies need a separate return pair for each responder (impractical for many nodes) or a move to RS-485, which allows multiple drivers on one pair by using tri-state drivers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">RS-422 Differential Pair Waveforms (svg_diagram)</text>
<g stroke="#888888" stroke-width="1">
<line x1="80" y1="90" x2="700" y2="90" />
<line x1="80" y1="210" x2="700" y2="210" />
</g>
<text x="74" y="94" text-anchor="end" fill="currentColor">Line A</text>
<text x="74" y="214" text-anchor="end" fill="currentColor">Line B</text>
<path d="M80,110 L180,110 L186,70 L300,70 L306,110 L420,110 L426,70 L520,70 L526,110 L700,110" fill="none" stroke="#2b6cb0" stroke-width="2.5" />
<path d="M80,190 L180,190 L186,230 L300,230 L306,190 L420,190 L426,230 L520,230 L526,190 L700,190" fill="none" stroke="#c05621" stroke-width="2.5" />
<text x="240" y="62" text-anchor="middle" fill="currentColor" font-size="11">A high</text>
<text x="240" y="248" text-anchor="middle" fill="currentColor" font-size="11">B low</text>
<text x="380" y="150" text-anchor="middle" fill="currentColor" font-size="11">V(A) - V(B) positive while A is high and B is low, negative while the lines are swapped</text>
<text x="380" y="285" text-anchor="middle" fill="currentColor" font-size="11">Schematic: complementary drive; a common-mode offset shifts both traces equally and cancels in the difference</text>
</svg>

### Termination

On long lines or at high data rates, the cable behaves as a **transmission line** with characteristic impedance $Z_0$ (typically 100–120 Ω for twisted pair). An unterminated end reflects energy, producing ringing and false edges. Termination absorbs the wave.

$$\Gamma = \frac{R_L - Z_0}{R_L + Z_0}$$

With $R_L = Z_0$, the reflection coefficient is $\Gamma = 0$. With an open end ($R_L \to \infty$) it is $\Gamma = +1$, which is full reflection.

**When to terminate.** A common rule is to terminate when the signal's rise time is shorter than about twice the one-way propagation delay of the cable. The one-way delay is

$$t_{pd} = L \times \tau$$

where $\tau$ is the propagation delay per unit length, about 5 ns/m for typical twisted pair.

**Example**

For $L = 100$ m, $t_{pd} = 100 \times 5\ \text{ns} = 500\ \text{ns}$, so termination is advisable when the driver's rise time is below about $2 \times 500 = 1000\ \text{ns}$, or at bit rates above roughly 200 kbps in a conservative design [Inference: the exact crossover depends on edge rate, jitter budget and noise].

**Termination methods**

| Method | Description | Notes |
| --- | --- | --- |
| **Single resistor** | A resistor equal to $Z_0$ across the pair at the receiving end | Simplest. Draws DC current: with $V_{\text{diff}} = 2\ \text{V}$ and 120 Ω, about 17 mA |
| **AC (RC) termination** | A resistor in series with a capacitor (often 1 nF to 10 nF) | Blocks DC and cuts power. Suitable for lower rate links, with the capacitor charging time affecting the idle state |
| **Split termination** | Two resistors of $Z_0/2$ with a capacitor to ground at their midpoint | Filters common-mode noise, uses more parts |

Only the **far end** of each pair is terminated on a point-to-point or single-driver multidrop bus. Adding stubs and extra terminators distorts the signal.

### Bias, Fail-Safe and Idle States

When no driver is active (a floating line, a disconnected cable or a powered-down transmitter), a receiver sees a differential voltage near 0 V, which lies inside its ±200 mV uncertainty band, and the output may chatter on noise. Several remedies exist.

- **Fail-safe receivers.** Modern transceivers shift the receiver thresholds, typically to −200 mV and −50 mV, so an input with no differential voltage is guaranteed to read as a defined logic level (usually Mark). Check the datasheet.
- **External bias resistors.** A pull-up on line A (to +V) and a pull-down on line B (to ground), with the termination, create a small idle differential voltage of at least 200 mV. This is more relevant in RS-485 multidrop than in simple RS-422.
- **Protocol-level handling.** Idle detection in the UART (the stop-bit idle level) plus framing and checksum checks reject spurious data.

### Common-Mode Range and Grounding

The receiver tolerates common-mode voltages within ±7 V. Ground potential differences between distant nodes can exceed this in industrial environments, and the receiver may mis-detect or be damaged.

- **Signal common wire.** Many installations run a third conductor (or use the cable shield) to tie the node grounds together through a resistor, for example 100 Ω, which limits ground-loop currents while holding the common-mode voltage within range.
- **Shield.** A shielded twisted pair reduces coupled noise. Ground the shield at **one end** (typically at the driver) for low-frequency installations, to avoid ground loop currents. At high frequencies, bonding at both ends (or using a capacitive connection at one end) is sometimes preferred [Inference: practices vary by industry standard and EMC requirements].
- **Isolation.** Use isolated RS-422 transceivers or external digital isolators when ground potential differences can be large, when surge exposure is high or where safety standards require it.

### Hardware: Line Drivers and Receivers

Commonly used RS-422 parts include the AM26LS31 (quad driver) and AM26LS32 (quad receiver), the MAX488, MAX490 and MAX491 full-duplex transceivers, and many integrated 3.3 V or 5 V devices with ESD protection [Unverified current availability]. Typical interface to a microcontroller UART:

```mermaid
flowchart LR
    UART[MCU UART] -->|TX, TTL| DRV[RS-422 driver]
    DRV -->|Y and Z outputs| TP1[Twisted pair out]
    TP2[Twisted pair in] -->|A and B inputs| RCV[RS-422 receiver]
    RCV -->|RO, TTL| UART
    TP1 --- T1[120 ohm termination at remote end]
```

Design notes:

- Place the termination resistor at the **receiver end** of each pair and keep stubs as short as possible.
- Add **TVS diodes or transceivers with ±15 kV ESD ratings** on exposed lines.
- Use **common-mode chokes** or ferrites in noisy environments.
- Many transceivers expose a **driver enable (DE)** input. In a fixed RS-422 driver it is tied active. If the part is used as a multi-driver bus it becomes RS-485 operation.

### Standard Comparison: RS-232, RS-422 and RS-485

| Attribute | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- |
| Signaling | Single-ended | Differential | Differential |
| Topology | Point-to-point | 1 driver, up to 10 receivers | Multipoint, up to 32 unit loads (more with modern low-load parts) |
| Drivers per line | 1 | 1 | Up to 32 (multi-driver, tri-state) |
| Duplex | Full (separate lines) | Full with 2 pairs | Half with 1 pair, full with 2 pairs |
| Max cable length | About 15 m (nominal) | About 1200 m | About 1200 m |
| Max data rate | 20 kbps (standard) | 10 Mbps | 10 Mbps and higher (device dependent) |
| Driver output | ±5 V to ±15 V | ≥ 2 V differential | ≥ 1.5 V differential |
| Receiver sensitivity | ±3 V | ±200 mV | ±200 mV |
| Common-mode range | Not specified, ground reference required | ±7 V | −7 V to +12 V |
| Termination | Not used | 100–120 Ω at the far end | 120 Ω at both ends of the bus |

### Asynchronous Framing and Throughput

RS-422 carries whatever the UART produces. For 8N1 framing, a character occupies 10 bit times.

$$\text{Byte rate} = \frac{\text{baud}}{10}$$

**Example**

At 921 600 baud with 8N1:

$$\frac{921\,600}{10} = 92\,160\ \text{bytes/s}, \qquad t_{\text{bit}} \approx 1.085\ \mu\text{s}$$

For a 100 m cable with $t_{pd} = 500\ \text{ns}$, the propagation delay is about 0.46 of a bit time, which is acceptable for asynchronous operation because the receiver samples near the middle of each bit. For **synchronous** links, such as a clock plus data over RS-422 pairs, the same delay matters more, since the clock and data must arrive aligned, and designers often route the clock back from the receiving end or reclock the data.

**Timing budget for a synchronous link**

$$t_{\text{skew}} + t_{\text{jitter}} + t_{\text{setup}} < t_{\text{bit}}$$

Each of those terms must fit inside one bit time, with margin.

### Python Sketch: Differential Receiver and Common-Mode Rejection

The following teaching model shows how a differential receiver with ±200 mV sensitivity and hysteresis recovers data in the presence of a large common-mode offset and noise that couples equally onto both wires. It is a behavioral model only, not a transceiver simulation.

```python
import numpy as np

rng = np.random.default_rng(1)

BITS = 40
SAMPLES_PER_BIT = 20
V_DIFF = 2.0           # driver differential swing (V)
CM_OFFSET = 4.5        # ground-offset common-mode voltage (V)
CM_NOISE = 1.0         # noise common to both wires (V rms)
DIFF_NOISE = 0.15      # noise that differs between the wires (V rms)
THRESH = 0.2           # receiver sensitivity (V)

bits = rng.integers(0, 2, BITS)
levels = np.where(bits == 1, -V_DIFF / 2, +V_DIFF / 2)   # logic 1 -> V(A)-V(B) negative
sym = np.repeat(levels, SAMPLES_PER_BIT)

common = CM_OFFSET + rng.normal(0, CM_NOISE, sym.size)    # hits both wires equally
va = common + sym / 2 + rng.normal(0, DIFF_NOISE, sym.size)
vb = common - sym / 2 + rng.normal(0, DIFF_NOISE, sym.size)

vdiff = va - vb
vcm = (va + vb) / 2

# Receiver with hysteresis: switches only when |Vdiff| exceeds the threshold
state, out = 1, []
for v in vdiff:
    if v > THRESH:
        state = 0
    elif v < -THRESH:
        state = 1
    out.append(state)
out = np.array(out)

decoded = out.reshape(BITS, SAMPLES_PER_BIT)[:, SAMPLES_PER_BIT // 2]
errors = int(np.sum(decoded != bits))

print(f"common-mode range seen: {vcm.min():.1f} V to {vcm.max():.1f} V")
print(f"bit errors: {errors} of {BITS}")
```

**Output**

The exact common-mode range depends on the random seed, but a typical result has this form:

```plaintext
common-mode range seen: 0.9 V to 8.1 V
bit errors: 0 of 40
```

The model also shows the limit of the standard. When the common-mode excursion exceeds the receiver's ±7 V range, a real device stops rejecting it correctly, even though this behavioral model does not capture that limit. Observed values vary with the random seed.

### Practical Example: Connecting Two Devices over 300 m

Suppose a motion controller must talk to a remote drive over 300 m at 115 200 baud using full duplex.

1. **Check the interface.** Confirm both devices expose RS-422 (TX+, TX−, RX+, RX−), and note the polarity labels in each manual.
2. **Choose the cable.** Use two shielded twisted pairs (for example a 4-conductor shielded cable) with about 100–120 Ω characteristic impedance, and a third wire or shield for the signal common if the devices do not share a ground.
3. **Cross the pairs.** Controller TX+/TX− go to drive RX+/RX−, and drive TX+/TX− go to controller RX+/RX−. Never connect TX to TX.
4. **Terminate.** Place a 120 Ω resistor across each receiving pair at its receiving end. Many devices include a switchable internal terminator.
5. **Ground the shield** at one end, and consider a 100 Ω resistor in the common-return wire.
6. **Check the budget.** At 115 200 baud, the bit time is about 8.7 µs and the cable delay is about 1.5 µs (300 m × 5 ns/m), so reflections are a small fraction of a bit. The signal attenuation is small at this rate. The link is well within the standard's limits.
7. **Verify.** Measure the differential voltage at the receiver with a scope. It should swing at least a few hundred millivolts, and more typically 1.5 V to 2 V, with clean edges.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No data, or inverted data | A and B (or TX+ and TX−) swapped, or differing polarity labels between vendors | Swap one pair and retest. Compare datasheet polarity |
| No data in either direction | TX wired to TX instead of crossed to RX | Confirm the pair crossover |
| Garbage characters | Baud, parity or data-bit mismatch | Set both ends identically |
| Errors that increase with cable length | Missing termination, reflections or excessive attenuation | Add 120 Ω at the receiving end. Reduce baud rate |
| Errors when machinery starts | Common-mode noise or ground surges beyond ±7 V | Add signal common with series resistor, use isolation, use shielded cable |
| Receiver output toggles on an idle line | No fail-safe bias, so the floating input is in the uncertainty band | Use a fail-safe receiver or add bias resistors |
| Excessive ringing visible on scope | Termination missing or wrong value, long stubs | Terminate at the end and shorten stubs |
| Transceiver overheating or failing | Short circuit, multiple drivers on one pair, or over-voltage | Verify that only one driver is active and check the supply and wiring |
| Receivers beyond the tenth fail to work | Load exceeds the 10-receiver limit, or termination current too heavy | Reduce receivers or use a buffer or repeater |

### Design Guidelines

- Use **twisted pair** cable, with 100–120 Ω impedance, and keep pair twist intact right up to the connector.
- Terminate the **far end** of each pair only, with a resistor that matches the cable impedance.
- Keep the number of receivers on one driver to **ten or fewer**, and keep stubs minimal.
- Provide a **common-mode path** (signal common or shield) and keep the common-mode voltage inside ±7 V.
- Use **isolated transceivers** where ground differences, surges or safety rules require it.
- Select **fail-safe** receivers for lines that may float.
- Protect exposed ports with **ESD and surge devices** rated for the environment.
- Use **RS-485** when several nodes must transmit on the same pair.
- Verify polarity labelling on both devices before the first power-up.

### Conclusion

RS-422 improves on RS-232 by transmitting each signal as a voltage difference on a twisted pair, which rejects common-mode noise and tolerates ground offsets of several volts. This allows data rates up to about 10 Mbps over short runs and cable lengths up to about 1200 m at lower rates, with one driver feeding up to ten receivers. Reliable operation depends on correct pair crossover and polarity, proper termination at the receiving end, a controlled common-mode voltage, fail-safe handling of idle lines and suitable cable. Where multiple nodes must transmit on one pair, the closely related RS-485 standard, which adds tri-state multi-driver operation, is the standard choice.

**Related Topics**

- RS-485 multipoint networks: bus biasing, termination and addressing
- RS-232 electrical and mechanical specification
- Transmission-line theory: characteristic impedance, reflections and termination
- LVDS, M-LVDS and other differential signaling families
- Serial transceiver selection: isolation, ESD, fail-safe and slew-rate-limited devices
- Cable selection and shielding practices for industrial serial links
- Common-mode filtering, chokes and surge protection
- Synchronous serial links over RS-422 (clock and data skew)
- Modbus RTU, Profibus DP and other protocols using RS-422 or RS-485 physical layers