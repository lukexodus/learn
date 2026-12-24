## Baud Rate Selection and Cable Length Tradeoffs


### Overview

Choosing a baud rate for a serial link is an engineering tradeoff between **throughput**, **reach** (cable length), **noise immunity**, **timing accuracy** and **protocol requirements**. A faster baud rate shortens each bit, so the signal has less time to settle, reflections and cable losses consume a larger fraction of the bit, clock errors matter more, and electromagnetic interference can corrupt more data per unit time. A slower baud rate gives more margin on all of these fronts at the cost of throughput and latency.

**Baud rate** is the number of signal symbols per second. For binary signaling on a UART link, one symbol carries one bit, so baud rate equals the raw bit rate in bits per second. The effective payload rate is lower, because each character includes start, stop and optional parity bits (see the frame-format definitions below).

The physical layer sets the ceiling. TTL/CMOS UART links, RS-232 (single-ended, bipolar voltage), RS-422 and RS-485 (balanced differential) and 20 mA current loops each have different relationships between distance and speed. This section explains how to pick a rate for a given cable, transceiver and application, and how to reason about the limits quantitatively.

**Key Points**

- Maximum reliable baud rate falls as cable length grows. Differential links (RS-422, RS-485) hold speed over far greater distances than single-ended RS-232.
- Three mechanisms limit a long cable: **DC resistance** (voltage drop), **capacitance and attenuation** (edge rounding, inter-symbol interference) and **reflections** (impedance mismatch, requiring termination).
- A common rule of thumb for RS-422 and RS-485 is $\text{rate} \times \text{length} \lesssim 10^{8}\ \text{bps}\cdot\text{m}$, which gives about 10 Mbps at 10 m, 1 Mbps at 100 m and 100 kbps at 1000 m. Treat it as an upper bound that depends on cable quality, transceiver and noise.
- RS-232 is capacitance-limited. The standard specifies a 2500 pF load limit and 20 kbps, though practical links run 115.2 kbps and above over a few meters.
- Baud-rate error between the two ends should stay within roughly ±2% to ±3% combined. Standard rates need a crystal frequency that divides cleanly.
- Protocol timing (for example inter-frame gaps, token rotation, polling cycle) scales with baud rate, so a higher rate can improve responsiveness more than it improves bulk throughput.
- Figures in this section are guidelines. Verify them against the transceiver datasheet, the cable specification and field measurements.

### Relationship Between Baud Rate, Bit Time and Throughput

$$T_{\text{bit}} = \frac{1}{\text{baud}}$$



$$\text{Characters per second} = \frac{\text{baud}}{N_{\text{frame}}}, \qquad N_{\text{frame}} = 1 + D + P + S$$

where $D$ is the number of data bits, $P$ is 0 or 1 for parity and $S$ is the number of stop bits. For an 8N1 frame, $N_{\text{frame}} = 10$, so the payload efficiency is 80%.

| Baud rate | Bit time | Character time (8N1) | Payload throughput (8N1) |
| --- | --- | --- | --- |
| 1 200 | 833.3 µs | 8.33 ms | 120 bytes/s |
| 9 600 | 104.2 µs | 1.04 ms | 960 bytes/s |
| 19 200 | 52.1 µs | 520.8 µs | 1 920 bytes/s |
| 38 400 | 26.0 µs | 260.4 µs | 3 840 bytes/s |
| 115 200 | 8.68 µs | 86.8 µs | 11 520 bytes/s |
| 921 600 | 1.085 µs | 10.85 µs | 92 160 bytes/s |
| 3 000 000 | 333 ns | 3.33 µs | 300 000 bytes/s |

**Example: transfer time**

Sending a 4 KiB (4096-byte) block at 19 200 baud with 8N1 framing takes

$$t = \frac{4096 \times 10}{19\,200} \approx 2.13\ \text{s}$$

At 115 200 baud the same transfer takes about 0.36 s. Protocol overhead (addressing, CRC, turnaround gaps) adds to both figures.

### Why Cable Length Limits Baud Rate

#### Mechanism 1: Cable Capacitance and RC Filtering

A cable behaves like a distributed RC (and LC) network. Its capacitance, together with the driver's output impedance or the line termination, forms a low-pass filter that rounds the signal edges.

$$f_{-3\text{dB}} = \frac{1}{2\pi R C_{\text{total}}}, \qquad C_{\text{total}} = c \cdot L$$

where $c$ is the capacitance per unit length and $L$ is the length. A common design guideline is that the filter bandwidth should be at least a few times the signaling fundamental frequency (for NRZ data, $f_{\text{fund}} \approx \text{baud}/2$), so that edges settle within the bit.

**Example: RC limit for a driven line**

Take an RS-232 driver with an effective source resistance of about 300 Ω and a cable with 100 pF/m:

| Length | $C_{\text{total}}$ | $f_{-3\text{dB}}$ | Rough maximum baud (using $f_{-3\text{dB}} \approx \text{baud}$) |
| --- | --- | --- | --- |
| 10 m | 1000 pF | 531 kHz | About 500 kbaud |
| 25 m | 2500 pF | 212 kHz | About 200 kbaud |
| 50 m | 5000 pF | 106 kHz | About 100 kbaud |

For a 25 m cable the total capacitance reaches the 2500 pF limit of RS-232. The simple first-order model is optimistic, because it omits receiver loading, driver slew-rate limiting and noise margin, so field limits are usually lower [Unverified for any given installation].

#### Mechanism 2: DC Resistance and Voltage Drop

Conductor resistance reduces the signal amplitude at the receiver. For differential links terminated with $R_T$ the received differential voltage follows a divider:

$$V_{\text{rx}} \approx V_{\text{drv}} \times \frac{R_T}{R_T + R_{\text{loop}} + R_{\text{src}}}, \qquad R_{\text{loop}} = 2 \times L \times r$$

where $r$ is the resistance per unit length of one conductor.

**Example**

For 1000 m of 24 AWG twisted pair ($r \approx 0.084\ \Omega/\text{m}$, so $R_{\text{loop}} \approx 168\ \Omega$), $R_T = 120\ \Omega$, $R_{\text{src}} \approx 20\ \Omega$ and $V_{\text{drv}} = 4\ \text{V}$ open-circuit:

$$V_{\text{rx}} \approx 4 \times \frac{120}{120 + 168 + 20} \approx 1.56\ \text{V}$$

This exceeds the ±200 mV receiver threshold with a wide margin, so DC loss is not the limiting factor at 1 km for RS-485. At low baud rates this is the reason lengths of up to about 1200 m are quoted. Thinner wire (26 AWG or higher gauge) raises the loss.

#### Mechanism 3: Frequency-Dependent Attenuation and Inter-Symbol Interference

At higher frequencies, skin effect and dielectric loss attenuate the signal and disperse the edges, so a bit's energy spreads into neighboring bits. This is **inter-symbol interference (ISI)** and it closes the "eye" at the receiver. The loss in decibels scales roughly with the square root of frequency for skin-effect loss and linearly with frequency for dielectric loss, and it increases linearly with length. Cable datasheets give attenuation in dB per 100 m at specified frequencies.

**Example**

A cable with 1.5 dB per 100 m at 1 MHz gives, over 300 m, an attenuation of about 4.5 dB, which is a voltage ratio of $10^{-4.5/20} \approx 0.60$. A 2 V transmitted swing then arrives at about 1.2 V (before termination effects). The same cable at 10 MHz may lose well above this figure.

#### Mechanism 4: Reflections and Termination

When the one-way propagation delay is a significant fraction of the signal's rise time, the cable must be treated as a transmission line. Without correct termination, reflections arrive during later bit intervals and distort them.

$$\Gamma = \frac{R_L - Z_0}{R_L + Z_0}, \qquad t_{pd} = L\,\tau$$

With $\tau \approx 5\ \text{ns/m}$ for typical twisted pair, the one-way delay of 100 m is 500 ns. A conservative guideline calls for termination when twice the one-way delay exceeds roughly the rise time of the driver edge, or when the cable length exceeds approximately one-sixth of the signal's rise-time distance [Inference: exact criteria vary with noise tolerance].

**Example**

For 100 m ($t_{pd} = 500\ \text{ns}$, round trip 1 µs) at 115 200 baud ($T_{\text{bit}} = 8.68\ \mu\text{s}$), the reflection returns within about 12% of a bit. The distortion is small and sampling at mid-bit is tolerant. At 1 Mbps ($T_{\text{bit}} = 1\ \mu\text{s}$), the same reflection overlaps a full bit, so termination becomes essential.

#### Mechanism 5: Propagation Delay and Timing Budget

Propagation delay does not degrade asynchronous (UART) data directly, since the receiver resamples on every start bit. It does matter for synchronous links and for half-duplex protocols with tight turnaround timing. A request and reply across 1200 m spend $2 \times 6\ \mu\text{s} = 12\ \mu\text{s}$ in flight, which is small compared with a typical response timeout.

### Rate-Versus-Distance by Physical Layer

| Interface | Signaling | Typical short-run maximum | Typical long-run maximum | Dominant limit |
| --- | --- | --- | --- | --- |
| TTL/CMOS UART | Single-ended, unipolar | 1 to 3 Mbaud or more on a PCB | Well under 1 m for cables at high speed | Noise margin, capacitance, no protection |
| RS-232 | Single-ended, bipolar | 115.2 kbaud to 1 Mbaud on short cables with fast transceivers | About 15 m nominal at 19.2 kbaud, up to 30 to 60 m at 9.6 kbaud on low-capacitance cable | Capacitance limit (2500 pF), ground offset, noise |
| 20 mA current loop | Current, series loop | 19.2 kbaud | About 1 km at 9.6 kbaud or lower | Optocoupler speed, inductance |
| RS-422 | Differential, one driver | 10 Mbps at about 12 m | 100 kbps at about 1200 m | Attenuation, ISI, DC resistance |
| RS-485 | Differential, multipoint | 10 Mbps and above at about 12 m (device dependent) | 100 kbps at about 1200 m | Same as RS-422, plus loading, stubs and termination |

All figures are typical and depend on cable, transceiver and environment [Unverified for specific installations].

```mermaid
flowchart TD
    A[Need a serial link] --> B{Distance and environment}
    B -- Under 3 m, clean --> C[TTL or short RS-232: choose rate for throughput]
    B -- Up to about 15 m, point-to-point --> D[RS-232: keep capacitance under 2500 pF, moderate baud]
    B -- Up to 1200 m or noisy --> E[RS-422 or RS-485 differential]
    B -- Legacy 20 mA equipment --> F[Current loop: low to moderate baud, optocoupler-limited]
    E --> G{Needed rate at this length?}
    G -- Rate x length within 1e8 --> H[Select rate, terminate, verify margin]
    G -- Exceeds limit --> I[Lower rate, better cable, repeater or fiber]
```

### Visualizing the Tradeoff

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Approximate Rate vs Cable Length, Differential and Single-Ended Links (svg_diagram)</text>
<g stroke="#888888" stroke-width="1">
<line x1="90" y1="50" x2="90" y2="290" />
<line x1="90" y1="290" x2="710" y2="290" />
</g>
<g stroke="#cccccc" stroke-width="1" stroke-dasharray="3 4">
<line x1="90" y1="90" x2="710" y2="90" />
<line x1="90" y1="150" x2="710" y2="150" />
<line x1="90" y1="210" x2="710" y2="210" />
<line x1="90" y1="270" x2="710" y2="270" />
<line x1="200" y1="50" x2="200" y2="290" />
<line x1="340" y1="50" x2="340" y2="290" />
<line x1="480" y1="50" x2="480" y2="290" />
<line x1="620" y1="50" x2="620" y2="290" />
</g>
<g fill="currentColor" font-size="11" text-anchor="end">
<text x="84" y="94">10 Mbps</text>
<text x="84" y="154">1 Mbps</text>
<text x="84" y="214">100 kbps</text>
<text x="84" y="274">10 kbps</text>
</g>
<g fill="currentColor" font-size="11" text-anchor="middle">
<text x="200" y="308">10 m</text>
<text x="340" y="308">100 m</text>
<text x="480" y="308">1000 m</text>
<text x="620" y="308">10 000 m</text>
<text x="400" y="330">Cable length (log scale)</text>
</g>
<path d="M130,70 L200,90 L340,150 L480,210 L560,250" fill="none" stroke="#2b6cb0" stroke-width="2.5" />
<path d="M130,170 L170,200 L200,225 L260,255 L300,280" fill="none" stroke="#c05621" stroke-width="2.5" />
<text x="440" y="165" fill="#2b6cb0" font-size="12">RS-422 / RS-485 (rate x length approx 1e8)</text>
<text x="270" y="248" fill="#c05621" font-size="12">RS-232 (capacitance-limited)</text>
<text x="380" y="350" text-anchor="middle" fill="currentColor" font-size="11">Schematic only: real limits depend on cable, transceiver, termination and noise.</text>
</svg>

### Selecting a Baud Rate: Step-by-Step Method

1. **Define the data requirement.** Determine the payload bytes per cycle and the required update time. Add protocol overhead (addresses, CRC, headers).
2. **Compute the minimum baud rate.** Include the character frame overhead and turnaround gaps.
3. **Identify the physical layer and cable.** Establish the length, cable type (capacitance, impedance, gauge), number of nodes and topology.
4. **Find the maximum rate the link can support.** Use datasheet limits, the rate-length relationship and a safety margin.
5. **Pick a standard rate** between the minimum and the maximum, preferably well below the maximum.
6. **Check clock accuracy.** Verify the baud divisor error at both ends, and the transceiver's maximum data rate.
7. **Validate with measurement.** Observe eye quality, error counters and behavior under noise and worst-case conditions.

**Example: Modbus RTU polling cycle**

A master polls 16 meters over a 400 m RS-485 line. Each poll reads 10 registers: an 8-byte request and a 25-byte reply. The target scan time is under 1 s.

Frame bits (8E1): 11 bits per character. At 9 600 baud $T_{\text{char}} = 11/9600 \approx 1.146\ \text{ms}$.

$$T_{\text{wire}} = (8 + 25) \times 1.146\ \text{ms} \approx 37.8\ \text{ms}$$

Add a 3.5-character silent interval after each frame (2 × 4.0 ms ≈ 8.0 ms), a 10 ms slave processing time and a few milliseconds of turnaround, giving about 58 ms per device:

$$T_{\text{scan}} \approx 16 \times 58\ \text{ms} \approx 0.93\ \text{s}$$

This barely meets the 1 s target with no room for retries. At 19 200 baud the wire time halves to about 18.9 ms and the silent intervals shrink to about 4.0 ms, giving roughly 36 ms per device and a 0.58 s scan. 19 200 baud is a safe choice for 400 m of shielded twisted pair with proper termination. A move to 115 200 baud would reduce the scan only to about 0.3 s, because slave processing time dominates, so the extra rate buys little and costs noise margin. (Modbus RTU fixes the inter-frame gap at 1.75 ms for rates above 19 200 baud.)

### Baud Rate Generation and Clock Error

A UART derives its baud rate by dividing a reference clock, so the achievable rates are discrete. The resulting baud rate error must stay small.

$$\text{divisor} = \text{round}\!\left(\frac{f_{\text{clk}}}{k \times \text{baud}}\right), \qquad \text{error} = \frac{\text{baud}_{\text{actual}} - \text{baud}_{\text{target}}}{\text{baud}_{\text{target}}}$$

where $k$ is the oversampling factor (commonly 16).

**Example: 8 MHz clock, 16× oversampling**

| Target baud | Ideal divisor | Integer divisor | Actual baud | Error |
| --- | --- | --- | --- | --- |
| 9 600 | 52.08 | 52 | 9 615 | +0.16% |
| 19 200 | 26.04 | 26 | 19 231 | +0.16% |
| 57 600 | 8.68 | 9 | 55 556 | −3.55% |
| 115 200 | 4.34 | 4 | 125 000 | +8.5% |

The 57 600 and 115 200 rates carry unacceptable error with this clock. A 7.3728 MHz or 14.7456 MHz crystal, which is $2^{n} \times 115\,200 \times 16$-friendly, gives exact divisors for all standard rates. Fractional baud generators (available on many modern microcontrollers) and 8× oversampling modes also reduce the error.

**Tolerance reminder.** For a 10-bit frame, the theoretical limit on the total frequency mismatch is $0.5/9.5 \approx 5.3\%$, and a practical combined budget is about 2% to 3% [Unverified: depends on the UART's sampling scheme].

Long cables and high baud rates add edge distortion (jitter) that consumes part of this budget, so a link that works with a 2% clock error at 9 600 baud on a short cable may fail at 115 200 baud on a long cable. Keeping clock error below 1% leaves room for cable effects.

### Practical Cable Selection

| Cable type | Typical characteristics | Suitable for |
| --- | --- | --- |
| Unshielded multi-conductor (ribbon, flat cable) | Higher capacitance per conductor, crosstalk, no shielding | Short TTL or RS-232 links in clean environments |
| Shielded multi-conductor (RS-232 grade) | 50 to 100 pF/m, shield reduces noise | RS-232 up to about 15 m at moderate rates |
| Low-capacitance shielded cable | 30 to 50 pF/m | RS-232 beyond 15 m at low rates |
| Shielded twisted pair, 120 Ω (RS-485 grade) | About 40 to 50 pF/m, controlled impedance | RS-422 and RS-485, long runs, high rates |
| CAT5e/CAT6 UTP (100 Ω) | Controlled impedance, tight twists, widely available | Short to medium RS-485 or RS-422 runs, with termination adjusted to about 100 to 120 Ω |
| Fiber | No electrical limits, immune to EMI | Very long, noisy or isolated links, via media converters |

Check that cable capacitance, gauge and impedance match the transceiver and termination. A 24 AWG cable is a good compromise for RS-485 runs of up to 1 km.

### Tradeoffs Beyond Distance

#### Noise Immunity

The noise energy captured per bit changes with bit time. At the same signal level and noise spectrum, a shorter bit allows less filtering. Industrial installations near drives, motors or switching supplies usually run lower baud rates (9 600 to 57 600) to preserve margin, and they use shielded twisted pair, isolation and proper grounding.

#### Edge Rate and EMC

Fast edges radiate. Drivers with slew-rate limiting (for example 250 kbps RS-485 or "low-EMI" RS-232 transceivers) reduce emissions and ringing, but they set a hard upper bound on usable baud rate. Choosing a 250 kbps slew-limited transceiver for a 1 Mbps design would distort the bits.

#### Transceiver Selection

| Transceiver class | Typical maximum rate | Notes |
| --- | --- | --- |
| Slew-rate limited RS-485 (for example MAX485 family) | 250 kbps | Low EMI, tolerant of imperfect stubs and termination |
| Standard RS-485 | 2.5 to 10 Mbps | Needs tighter termination and layout |
| High-speed RS-485 | 20 to 50 Mbps | Short distances, careful topology |
| Standard RS-232 (MAX232 family) | 120 to 250 kbps | Fast variants reach about 1 Mbps |

Confirm each part's maximum rate, propagation delay and skew in the datasheet [Unverified for specific parts].

#### Power, Latency and Interrupt Load

Higher baud rates increase the interrupt frequency (one interrupt per character without FIFO). At 921 600 baud, 8N1, a character arrives every 10.85 µs, which can overload a small microcontroller without FIFO or DMA support. Lower rates reduce CPU load and power consumption. Low baud rates raise latency, since the time to send a message grows in proportion.

#### Interoperability

Both ends must support the chosen rate. Non-standard rates (for example 250 000, 500 000, 1 000 000) work between microcontrollers but may not exist in standard PC drivers or legacy equipment, so choose a standard rate unless both ends are controlled.

### Quantitative Link Margin Check

A basic checklist combines several effects into a margin estimate for a differential link.

$$V_{\text{margin}} = V_{\text{rx,eye}} - V_{\text{threshold}} - V_{\text{noise}}$$

where $V_{\text{rx,eye}}$ is the received eye opening after attenuation and ISI, $V_{\text{threshold}}$ is the receiver sensitivity (about 0.2 V for RS-485) and $V_{\text{noise}}$ is the expected induced noise and offset allowance.

**Example**

A driver delivers 2.0 V differential. Cable attenuation at the signal frequency is 3 dB (a ratio of 0.71), leaving 1.41 V. ISI closes the eye by 25%, leaving about 1.06 V. With a 0.2 V threshold and 0.3 V allowance for noise and offset:

$$V_{\text{margin}} \approx 1.06 - 0.2 - 0.3 = 0.56\ \text{V}$$

A positive margin suggests the rate is workable. A margin near zero means reducing the baud rate or improving the cable. Many designers target at least a 2:1 margin on the eye opening above the threshold, and many apply a further derating to the "textbook" distance figures [Inference: no universal margin target exists].

### Python Sketch: Baud Rate Feasibility Calculator

The sketch estimates baud-rate error for a clock, then checks a rate against a simple rate-length rule and a capacitance-limited RC model. It is a planning aid only, not a replacement for a signal-integrity analysis.

```python
import math

STD_RATES = [1200, 2400, 4800, 9600, 19200, 38400, 57600, 115200, 230400, 460800, 921600]

def baud_error(f_clk, baud, oversample=16):
    div = max(1, round(f_clk / (oversample * baud)))
    actual = f_clk / (oversample * div)
    return actual, 100.0 * (actual - baud) / baud

def rs485_max_rate(length_m, k=1e8, cap=10e6):
    return min(cap, k / max(length_m, 1e-9))

def rs232_rc_max_rate(length_m, c_per_m=100e-12, r_src=300.0):
    c_total = c_per_m * length_m
    f3db = 1.0 / (2 * math.pi * r_src * c_total)
    return f3db, c_total

def report(length_m, f_clk=14_745_600):
    print(f"--- {length_m} m ---")
    limit485 = rs485_max_rate(length_m)
    f3, c_tot = rs232_rc_max_rate(length_m)
    print(f"RS-485 rule-of-thumb limit : {limit485/1e3:,.0f} kbps")
    print(f"RS-232 RC limit            : {f3/1e3:,.0f} kbaud ({c_tot*1e12:,.0f} pF, "
          f"{'exceeds' if c_tot > 2500e-12 else 'within'} 2500 pF)")
    ok = [b for b in STD_RATES if b <= limit485 / 2]          # keep a 2x margin
    best = max(ok) if ok else None
    if best:
        actual, err = baud_error(f_clk, best)
        print(f"Suggested standard rate (2x margin): {best} baud, "
              f"divisor error {err:+.2f}%")

for L in (10, 100, 400, 1200):
    report(L)
```

**Output**

```plaintext
--- 10 m ---
RS-485 rule-of-thumb limit : 10,000 kbps
RS-232 RC limit            : 531 kbaud (1,000 pF, within 2500 pF)
Suggested standard rate (2x margin): 921600 baud, divisor error +0.00%
--- 100 m ---
RS-485 rule-of-thumb limit : 1,000 kbps
RS-232 RC limit            : 53 kbaud (10,000 pF, exceeds 2500 pF)
Suggested standard rate (2x margin): 460800 baud, divisor error +0.00%
--- 400 m ---
RS-485 rule-of-thumb limit : 250 kbps
RS-232 RC limit            : 13 kbaud (40,000 pF, exceeds 2500 pF)
Suggested standard rate (2x margin): 115200 baud, divisor error +0.00%
--- 1200 m ---
RS-485 rule-of-thumb limit : 83 kbps
RS-232 RC limit            : 4 kbaud (120,000 pF, exceeds 2500 pF)
Suggested standard rate (2x margin): 38400 baud, divisor error +0.00%
```

The suggested rates are upper-bound planning values. Cable quality, node count, stub lengths, termination and noise commonly force a lower choice, and the transceiver's maximum rate must be checked as well (a slew-limited 250 kbps part could not run 460 800 baud). The 10 m case also exceeds what a typical slew-limited transceiver supports.

### Strategies for Extending Reach or Speed

| Strategy | Effect | Cost or caveat |
| --- | --- | --- |
| Lower the baud rate | Gives more margin for attenuation, reflections and noise | Reduces throughput and raises latency |
| Move from RS-232 to RS-422 or RS-485 | Differential signaling reaches about 1200 m | Needs different transceivers and wiring |
| Use better cable (lower capacitance, controlled impedance) | Reduces attenuation and ISI | Higher cost |
| Terminate properly (both ends on RS-485) | Removes reflections | Adds DC load, needs correct resistor placement |
| Keep stubs short, use a linear bus | Prevents reflection and ringing | Constrains topology |
| Add repeaters or hubs | Regenerates the signal and extends segment count | Adds delay and cost, so check protocol timing |
| Use fiber converters | Eliminates electrical limits, adds isolation | Needs converters, higher cost |
| Use isolated transceivers | Prevents ground-offset errors | Isolation adds propagation delay and may limit the top rate |
| Use Ethernet or a serial-to-IP gateway | Offloads distance to the network | Different latency, more infrastructure |
| Use stronger framing and a CRC | Allows operation closer to the limit with detected errors | Adds overhead, needs retries |

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Reliable at short length, errors at long length | Baud rate too high for the cable's attenuation or capacitance | Lower the baud rate, check the cable type and total capacitance |
| Errors increase when baud rate is raised | Edge rounding, ISI, reflections or clock error | Check the eye on a scope, add termination, verify divisor error |
| RS-485 link fails above a certain rate but works below | Missing termination or long stubs causing reflections | Terminate both ends, shorten stubs, use a linear bus |
| Corrupted last character on half-duplex RS-485 | Driver released early at high rates | Wait for the transmit-complete flag before disabling the driver |
| Random errors when machinery starts | Noise coupling, ground offset | Shielded cable, isolation, signal common, lower baud rate |
| RS-232 link errors beyond about 15 m | Capacitance above 2500 pF | Use low-capacitance cable, lower the baud rate, or switch to RS-422 or RS-485 |
| Standard rate not available on the microcontroller | Divisor error too large for the clock | Change the crystal, use a fractional divider or oversampling option |
| Receiver drops characters at a high rate | CPU or buffer overrun | Use FIFO, DMA or flow control, or lower the baud rate |
| Works on bench, fails in the field | Longer cable, different noise or ground conditions | Test with the real cable length and equipment, apply margin |
| One node fails while others work on a multidrop bus | Loading, a weak driver or a stub fault at that node | Check unit-load count, stub length and termination |

### Design Guidelines

- Start with the **required throughput**, then choose the **lowest standard baud rate** that satisfies it with margin. Do not select the maximum the link can barely sustain.
- Use differential signaling (RS-422 or RS-485) for runs beyond roughly 10 to 15 m or in noisy environments.
- Apply the $10^{8}$ bps·m rule only as an upper bound, and derate for cable quality, node count and noise.
- Terminate, bias and ground the link according to the physical-layer rules, and keep stubs short.
- Check that the **transceiver's maximum rate and slew limit** match the chosen baud rate.
- Verify the **baud divisor error** at both ends, and keep the total mismatch comfortably under 2%.
- Account for protocol timing (inter-frame gaps, token timers, response timeouts) when changing the baud rate, since they may be specified in character times or in fixed milliseconds.
- Prototype with the **actual cable length** and measure error rates under worst-case noise and temperature.
- Leave headroom: a link operating at half its calculated limit tolerates aging, added nodes and installation variation.
- Document the baud rate, cable type, length, termination and transceiver for every segment.

### Conclusion

Baud rate selection is a balance between the speed the application needs and the speed the cable can carry. Distance reduces the usable rate through resistance, capacitance, frequency-dependent attenuation and reflections. Differential links such as RS-422 and RS-485 preserve rates of roughly 10 Mbps at about 12 m and 100 kbps at about 1200 m, while single-ended RS-232 runs out of margin within tens of meters because of its capacitance limit. A well-chosen rate sits comfortably below the calculated limit, uses a standard value with small divisor error, matches the transceiver's capability and leaves room for protocol timing and noise. Calculations give a starting point, and measurement on the real cable with the real equipment confirms it.

**Related Topics**

- UART frame format: start, data, parity and stop bits
- RS-232, RS-422 and RS-485 electrical specifications
- Transmission-line theory: characteristic impedance, reflections and termination
- Eye diagrams, jitter and inter-symbol interference
- Cable selection, shielding and grounding for serial networks
- Baud rate generators, fractional dividers and oversampling
- Modbus RTU timing and polling-cycle design
- RS-485 repeaters, fiber converters and isolation
- Serial-to-Ethernet gateways and virtual COM ports
- Oscilloscope and logic analyzer techniques for serial links