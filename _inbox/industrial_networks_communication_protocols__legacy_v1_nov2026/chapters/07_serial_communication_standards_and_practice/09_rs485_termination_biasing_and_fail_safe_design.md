## RS-485 Termination, Biasing, and Fail Safe Design

RS-485 (TIA/EIA-485-A) is a balanced, differential, multi-point physical layer used by Modbus RTU, PROFIBUS DP, BACnet MS/TP, DMX512, and many proprietary fieldbuses. The transceiver chip defines only voltage levels, so the bus behaves correctly only if the installer also manages three things:

- **Termination** absorbs signal energy at the cable ends so reflections do not corrupt bits.
- **Biasing** forces a defined differential voltage while no driver is active.
- **Fail-safe design** keeps receivers, drivers, and the system in a known safe state during idle, open, shorted, unpowered, or faulted conditions.

**Key Points**

- Exactly two terminators belong on a bus trunk, one at each physical end, each matching the cable characteristic impedance (typically 120 Ω).
- An idle RS-485 bus has no driver active, so without bias or a fail-safe receiver the receiver input is undefined and noise becomes spurious characters.
- Bias resistors belong at one location (commonly the master) unless the design intentionally uses per-end biased terminators such as PROFIBUS.
- Bias and termination interact: bias resistors load the driver, and they alter the effective termination impedance.
- "True fail-safe" receivers shift thresholds so 0 V differential reads as idle. External bias is still valuable for noise margin.
- Always verify component values against the transceiver datasheet. Behavior varies by device, supply voltage, node count, and cable.

---

### RS-485 Electrical Background

**Differential signaling** transmits a bit as the voltage difference between two conductors. Common-mode noise appears equally on both conductors and cancels at the receiver. A **unit load (UL)** is the standard measure of receiver input loading. One UL corresponds to about 12 kΩ input resistance, and the original standard permits 32 UL on a segment.

| Parameter | Typical TIA/EIA-485-A value |
| --- | --- |
| Signaling | Balanced differential, multi-point |
| Receiver sensitivity | ±200 mV differential |
| Driver output into a 54 Ω test load | ≥ 1.5 V differential |
| Common-mode voltage range | −7 V to +12 V |
| Receiver input resistance | ≥ 12 kΩ per unit load |
| Maximum nodes (classic) | 32 unit loads |
| Typical cable | 120 Ω shielded twisted pair |
| Rule of thumb for rate and length | about 10 Mbps at 12 m, about 100 kbps at 1200 m |

The 54 Ω driver test load is commonly explained as two 120 Ω terminators (60 Ω) in parallel with 32 unit loads (about 375 Ω), which gives about 51.7 Ω. That is the worst-case load a compliant driver must handle, and it is the baseline for bias calculations.

The rate-and-length relationship is a guideline, not a guarantee. It is commonly approximated as:

$$L \cdot f_{bit} \lesssim 1.2 \times 10^{8}\ \text{m·bit/s}$$

Cable quality, transceiver slew rate, and error tolerance shift the result.

#### Terminal Naming and Idle Polarity

UART-style protocols idle at logic 1 (mark). The mark state must therefore be the bus idle state. Terminal naming is inconsistent across documents, which is the most common source of biasing errors.

| Naming convention | Terminal that is positive in mark/idle | Pull-up (to VCC) goes to | Pull-down (to GND) goes to |
| --- | --- | --- | --- |
| TIA/EIA-485-A formal naming | B | B | A |
| Modbus serial line (D1/D0) | D1 (B/B') | D1 | D0 |
| PROFIBUS (RxD/TxD-P and -N) | B (RxD/TxD-P) | B | A |
| Many IC datasheets (non-inverting pin called A) | A | A | B |

The convention-independent rule is to pull up the line that is more positive when a logic 1 is transmitted, and pull down the other. When in doubt, drive a known byte from a master and check on a scope which line is high during idle and during the stop bit.

---

### Termination

#### Why Termination Is Needed

A signal edge travelling on a cable sees the cable's **characteristic impedance** $Z_0$. At any impedance discontinuity (an open end, a mismatched load, a stub tap), part of the wave reflects. The reflection coefficient is:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

| Load at cable end | $Z_L$ | $\Gamma$ (for $Z_0 = 120\ \Omega$) | Result |
| --- | --- | --- | --- |
| Open circuit | ∞ | +1.00 | Full positive reflection, voltage doubles at the end |
| Short circuit | 0 | −1.00 | Full inverted reflection |
| Matched terminator | 120 Ω | 0.00 | No reflection |
| Slightly low terminator | 100 Ω | −0.09 | Minor reflection, usually harmless |
| Two terminators at one end | 60 Ω | −0.33 | Significant reflection |
| Over-high terminator | 240 Ω | +0.33 | Significant reflection |

Because the driver output impedance is much lower than $Z_0$, an unterminated far end produces a wave that bounces between the two ends until it decays. At the receiver this appears as ringing, which can cross the ±200 mV threshold several times per edge and cause extra edges, framing errors, or corrupted bytes.

#### When Termination Is Required

Propagation delay per unit length depends on the cable velocity factor $k$ (fraction of the speed of light $c$):

$$t_{pd} = \frac{1}{k\,c}$$

For a cable with $k = 0.66$, $t_{pd} \approx 5.05$ ns/m.

A common rule of thumb treats the line as electrically long, so termination is required, when the round-trip delay is comparable to the driver edge time $t_r$:

$$L_{crit} \approx \frac{t_r}{2\,t_{pd}}$$

Sources vary on the exact threshold. Some use one-half of a rise time and some use a full rise time.

**Example**

| Transceiver type | Edge time $t_r$ | $L_{crit}$ at 5.05 ns/m |
| --- | --- | --- |
| Fast (10 Mbps class) | about 10 ns | about 1 m |
| Moderate | about 100 ns | about 10 m |
| Slew-limited (250 kbps class) | about 1 µs | about 99 m |

Slew-limited transceivers on short, slow buses can sometimes run unterminated. In industrial practice, terminating both ends of any multi-drop trunk is the safe default. It costs almost nothing, and edge rates, cable lengths, and noise conditions are rarely fully known.

#### Loaded Cable Impedance

Every node adds capacitance (transceiver, ESD protection, connector, PCB trace). Distributed over the cable length, this lowers the effective impedance and increases delay:

$$Z_0' = \frac{Z_0}{\sqrt{1 + C_d/C_0}}, \qquad t_{pd}' = t_{pd}\sqrt{1 + C_d/C_0}$$

Here $C_d$ is the added node capacitance and $C_0$ is the cable's intrinsic capacitance over the same length.

**Example**

A 100 m run of 120 Ω cable at about 42 pF/m has $C_0 \approx 4.2$ nF. With 32 nodes at 15 pF each, $C_d = 480$ pF:

$$\frac{C_d}{C_0} \approx 0.114 \;\Rightarrow\; Z_0' = \frac{120}{\sqrt{1.114}} \approx 113.7\ \Omega$$

The loaded impedance is slightly below nominal, so a 120 Ω terminator still gives a small reflection ($\Gamma \approx +0.03$), which is acceptable. Densely populated short buses can drop $Z_0'$ much further.

#### Terminator Placement Rules

1. Place exactly one terminator at each of the two **physical ends** of the trunk, not at the end of a stub and not at an arbitrary node.
2. Choose the terminator value to match the cable: 120 Ω for typical RS-485 cable, about 100 Ω for Cat5e UTP, and about 150 Ω for PROFIBUS Type A cable.
3. Use a **daisy-chain (linear) topology**. Keep stubs as short as practical. A conservative guideline is a stub delay below about one-tenth of the edge time:

$$L_{stub} \lesssim \frac{t_r}{10\,t_{pd}}$$

For $t_r = 20$ ns, this gives about 0.4 m. Use it as a starting guideline and verify on the real network.

4. Avoid star and ring topologies. A star has three or more ends and cannot be terminated correctly with passive resistors. Use repeaters or hubs to create separate terminated segments.
5. Make terminators switchable or jumper-selectable on nodes that may be end-of-line, and document which nodes carry them.
6. In 4-wire full-duplex, each differential pair is terminated at its receiver end (and at the far end if the pair is multi-drop). The pair a slave transmits on is multi-drop toward the master, so apply the same two-ends rule to each pair independently.

#### Terminator Types

| Type | Components | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Parallel (DC) | One resistor equal to $Z_0$ | Simple, best matching, predictable | Static DC load on the driver and bias network |
| AC (RC) | Resistor equal to $Z_0$ in series with a capacitor | No DC loading, so bias dominates the idle level | Capacitor droop on long same-state runs, capacitor value is design-dependent |
| Split | Two resistors of $Z_0/2$ with a capacitor from the midpoint to ground | Shunts common-mode noise | Extra part, ground-referenced capacitor can couple ground noise |
| Biased/active (PROFIBUS-style) | Pull-up, terminating resistor, pull-down | Integrates bias and termination at each segment end | Needs a power supply at each end, complicates analysis |

**AC termination guidance.** The capacitor must look like a short at signal edge frequencies and block DC. Values from 1 nF to 100 nF are common with 120 Ω. The RC time constant $\tau = R_T C$ should be long compared with the longest run of identical bit levels the protocol produces, or the line level droops. [Inference] A good starting point is $\tau$ on the order of several bit times, then validate with a scope at the lowest baud rate in use.

**Split termination guidance.** Two 60 Ω resistors in series give 120 Ω differentially. The midpoint connects to ground (or the local reference) through a capacitor, typically in the low-nF range such as 4.7 nF.

**PROFIBUS-style example.** The segment-end terminator uses 390 Ω from the positive line to the 5 V supply, 220 Ω between the lines, and 390 Ω from the negative line to ground. The differential impedance of the network at each end is:

$$220\ \Omega \parallel (390 + 390)\ \Omega \approx 172\ \Omega$$

This is sized for 150 Ω cable and shows that bias resistors are part of the effective termination.

---

### Biasing

#### The Idle Bus Problem

When all drivers are disabled, nothing sets the bus voltage. Cable capacitance holds a stored charge, and noise couples in. A legacy receiver whose input differential lies between −200 mV and +200 mV has an undefined output. It may output random edges, which the UART interprets as start bits. Typical symptoms include garbage bytes after idle, framing errors on the first character, and sporadic corrupted frames.

Biasing adds a resistive network that creates a small defined differential voltage during idle, above the receiver's +200 mV mark threshold (for a legacy receiver), with margin.

#### Bias Network Analysis

The bias network forms a divider: pull-up $R_b$ to $V_{CC}$, then the differential bus load $R_{eq}$, then pull-down $R_b$ to ground.

$$V_{idle} = V_{CC}\,\frac{R_{eq}}{2R_b + R_{eq}}$$



$$I_{bias} = \frac{V_{CC}}{2R_b + R_{eq}}$$

$R_{eq}$ is the parallel combination of all differential loads: terminators and receiver inputs.

$$R_{eq} = R_{T,total} \parallel \frac{R_{unit}}{N}$$

With two 120 Ω terminators ($R_{T,total} = 60\ \Omega$), 32 nodes at 12 kΩ ($375\ \Omega$ in parallel), $R_{eq} \approx 51.7\ \Omega$.

**Upper bound on $R_b$** for a minimum idle voltage $V_{idle,min}$:

$$R_b \le \frac{R_{eq}}{2}\left(\frac{V_{CC}}{V_{idle,min}} - 1\right)$$

**Lower bound on $R_b$** from driver loading: while a driver transmits, the bias network appears across the bus as $2R_b$. The driver then sees $R_{eq} \parallel 2R_b$, which must not fall below the load the driver can support while meeting its output specification:

$$2R_b \ge \frac{R_{eq}\,R_{drv,min}}{R_{eq} - R_{drv,min}}$$

For example, with $R_{eq} = 54\ \Omega$ and $R_{drv,min} = 45\ \Omega$, this gives $R_b \ge 135\ \Omega$.

**Design margin.** Practice commonly targets an idle differential of about 250 mV to 400 mV with a legacy receiver. This allows for resistor tolerance, supply tolerance, and noise. The idle voltage must also stay at or below the driver and receiver ratings and within the common-mode range, which it does because the idle common-mode sits near $V_{CC}/2$.

#### Worked Design Table

Assumptions: two 120 Ω terminators, 32 unit loads ($R_{eq} \approx 51.7\ \Omega$), bias at a single point.

| $R_b$ each | Idle $V_{diff}$ at 5 V | Idle $V_{diff}$ at 3.3 V | Driver load while transmitting |
| --- | --- | --- | --- |
| 150 Ω | 735 mV | 485 mV | 44.1 Ω |
| 220 Ω | 526 mV | 347 mV | 46.3 Ω |
| 330 Ω | 363 mV | 240 mV | 48.0 Ω |
| 390 Ω | 311 mV | 205 mV | 48.5 Ω |
| 470 Ω | 261 mV | 172 mV | 49.0 Ω |
| 560 Ω | 221 mV | 146 mV | 49.4 Ω |
| 680 Ω | 183 mV | 121 mV | 49.8 Ω |

At 3.3 V, resistors above roughly 390 Ω fail to deliver 200 mV with a fully loaded bus, so lower values are needed at lower supply voltages. At 5 V with 680 Ω, the legacy +200 mV threshold is not met.

The Modbus serial line specification recommends bias resistors of roughly 450 Ω to 650 Ω at a single point (typically the master). That range assumes lighter loading than the 32-node worst case. For heavily loaded buses, the table shows lower values are required. Verify the figure against the current Modbus over Serial Line specification and the transceiver datasheet.

#### Bias Location and Multiple Bias Networks

Place bias in one location only unless the design intentionally uses per-end biased terminators. Multiple networks add in parallel and reduce the effective $R_b$.

**Example**

Four devices each carry a 390 Ω bias network. In parallel, $R_b$ becomes 97.5 Ω per side. The bias network then looks like 195 Ω across the bus, and the driver load falls to:

$$51.7\ \Omega \parallel 195\ \Omega \approx 40.9\ \Omega$$

This is below the 54 Ω load the standard specifies and may violate the driver output specification. Many USB-to-RS-485 adapters, gateways, and PLC ports include built-in bias or terminators, so check each device before adding external networks.

#### Bias and Termination Interaction

The bias network appears across the terminator and lowers the effective termination:

$$R_{T,eff} = R_T \parallel 2R_b$$

With $R_T = 120\ \Omega$ and $R_b = 330\ \Omega$, $R_{T,eff} \approx 101.5\ \Omega$ and $\Gamma \approx -0.083$, which is acceptable. When the bias is on the same node as one terminator, only that end is affected.

With AC termination, the capacitor blocks DC, so the bias network is not loaded by the terminator. The idle voltage is then set by $R_b$ and the receiver loads alone, which can be higher than with a DC terminator.

#### Cable Resistance on Long Runs

Bias current flows through the cable loop resistance. On long runs of thin cable, the idle differential at remote nodes can be smaller than at the bias point. Check the idle voltage at the farthest node, not only at the bias point. For example, 24 AWG conductors are on the order of 80 to 90 Ω/km each, so a 1200 m run has a loop resistance in the low hundreds of ohms.

#### Bias Calculator

```python
def bias_network(vcc, rb, n_nodes=32, rt=120.0, r_unit=12_000.0, n_terms=2, z0=120.0):
    r_term = rt / n_terms                   # 120 || 120 = 60 ohm
    r_rx = r_unit / n_nodes                 # unit loads in parallel
    r_eq = (r_term * r_rx) / (r_term + r_rx)
    r_bias = 2 * rb                         # differential path through VCC and GND
    v_idle = vcc * r_eq / (r_bias + r_eq)
    i_bias = vcc / (r_bias + r_eq)
    r_drv = (r_eq * r_bias) / (r_eq + r_bias)   # load seen by an active driver
    r_term_eff = (rt * r_bias) / (rt + r_bias)  # terminator || bias
    gamma = (r_term_eff - z0) / (r_term_eff + z0)
    return v_idle, i_bias, r_drv, r_term_eff, gamma

for rb in (220, 330, 470):
    v, i, rd, rte, g = bias_network(5.0, rb)
    print(f"Rb={rb:4d} ohm | V_idle={v*1e3:7.1f} mV | I_bias={i*1e3:5.2f} mA | "
          f"R_drv_load={rd:5.1f} ohm | R_term_eff={rte:6.1f} ohm | Gamma={g:+.3f}")
```

**Output**

```text
Rb= 220 ohm | V_idle=  526.0 mV | I_bias=10.17 mA | R_drv_load= 46.3 ohm | R_term_eff=  94.3 ohm | Gamma=-0.120
Rb= 330 ohm | V_idle=  363.4 mV | I_bias= 7.03 mA | R_drv_load= 48.0 ohm | R_term_eff= 101.5 ohm | Gamma=-0.083
Rb= 470 ohm | V_idle=  260.8 mV | I_bias= 5.04 mA | R_drv_load= 49.0 ohm | R_term_eff= 106.4 ohm | Gamma=-0.060
```

At $R_b = 330\ \Omega$ the continuous bias dissipation is about 35 mW ($5\ \text{V} \times 7.03\ \text{mA}$). Battery-powered nodes may choose higher resistance values or switchable bias.

---

### Fail Safe Design

#### Bus Conditions That Need a Defined Result

| Condition | Description | Differential voltage at the receiver |
| --- | --- | --- |
| Idle, no bias, terminated | All drivers off, terminators only | About 0 V |
| Idle, no bias, unterminated | Drivers off, no termination | Floating, picks up noise |
| Open circuit | Cable disconnected or broken at the receiver | Floating or about 0 V depending on remaining terminators |
| Short circuit | Both conductors shorted | 0 V |
| Idle, biased | All drivers off with bias | Positive in the mark direction, typically 250 mV to 500 mV |
| Contention | Two drivers enabled with opposite data | Undefined, high current, possible driver damage |

#### Receiver Fail-Safe Types

Classic TIA/EIA-485-A receivers define output only when the input differential is beyond ±200 mV. Between those thresholds the output state is undefined.

| Receiver type | Typical threshold behavior | Idle/open/short output | External bias needed? |
| --- | --- | --- | --- |
| Legacy (no fail-safe) | −200 mV and +200 mV | Undefined | Yes |
| Open-circuit fail-safe (weak internal pull-up/pull-down) | Legacy thresholds plus a weak internal bias | High on an open input, not guaranteed on short or terminated idle | Yes, if terminated or shorted conditions matter |
| True fail-safe (shifted thresholds) | Approximately −200 mV (low) and between about −10 mV and −50 mV (high) | High for 0 V differential (open, shorted, or terminated idle) | Optional, but recommended in noisy environments |

Exact threshold values are device-specific. Verify them in the datasheet.

With a true fail-safe receiver, a 0 V differential is above the high threshold, so the output reads logic 1 (mark). The cost is that the thresholds are asymmetric and the noise margin around 0 V is small, only tens of millivolts. A terminated, unbiased bus therefore reads as idle in the absence of noise, but a small noise burst during idle can still pass the high threshold downward and produce a false start bit. Industrial environments often combine a true fail-safe receiver with light external bias for margin.

The noise margin during idle, for a receiver with positive-going threshold $V_{IT+}$ (a negative number for a true fail-safe device), is:

$$NM_{idle} = V_{idle} - V_{IT+}$$

For a legacy receiver, $V_{IT+} = +200$ mV, so a 363 mV idle bias gives a 163 mV margin. For a true fail-safe receiver with $V_{IT+} = -50$ mV, the same bias gives 413 mV.

Asymmetric thresholds also shift the crossing point of data edges away from 0 V, which can add pulse-width distortion at high data rates. [Inference] The effect is usually negligible at typical industrial baud rates (9600 to 115200).

#### Driver-Side Fail-Safe Measures

- **Safe enable defaults.** Drive-enable (DE) must default to disabled at reset and power-up. Add a pull-down on DE (and a pull-up on the active-low RE if tied separately) so the driver stays off while the microcontroller pin is high-impedance.
- **Thermal shutdown and short-circuit limiting.** Most transceivers limit output current and shut down on overtemperature, which protects against contention. Behavior varies, so check the datasheet.
- **Unpowered high impedance.** A powered-off node must not load the bus. Transceivers specified for this have very low leakage when $V_{CC} = 0$, which is essential when nodes are switched off or hot-plugged.
- **Glitch-free power-up and hot-swap.** Some devices hold outputs in high-impedance during supply ramp to avoid disturbing an active bus.

#### Protection and Common-Mode Control

- **Overvoltage and miswiring.** Fault-protected transceivers tolerate sustained voltages such as ±40 V or ±70 V on the bus pins (device-dependent). This protects against accidental connection to 24 V supply lines.
- **Transients and ESD.** Use TVS diodes and, in harsh environments, gas discharge tubes or series resistors/PTCs. Choose components with low capacitance so they do not distort the line.
- **Common-mode range.** Voltage differences between node grounds can exceed the −7 V to +12 V range. Use a signal-ground conductor (often through a roughly 100 Ω resistor to limit ground loop current) or, preferably, isolated transceivers.
- **Isolated nodes.** Place the bias on the isolated side of the barrier, referenced to the isolated ground, so the idle voltage is defined relative to the transceiver that sees it.

#### System-Level Fail-Safe

Physical-layer fail-safe prevents spurious data. Application-level fail-safe covers loss of communication.

- Apply protocol timeouts (for example, Modbus response timeouts) and retries.
- Use frame CRCs and discard frames with framing or parity errors.
- Implement a **communication watchdog** on outputs. If valid messages stop arriving within a configured time, drive outputs to a safe state.
- Add bus diagnostics: periodically measure the idle differential voltage with an ADC or comparator to detect an open (floating or collapsed bias) or a short (near 0 V).
- For high availability, use redundant buses with independent transceivers and wiring.
- After a cable break, the surviving segments may lose a terminator or the bias point. Design the system to degrade safely, and note that a true fail-safe receiver still reads idle on a terminated stub.

---

### Reference Design

The diagram shows a daisy-chained trunk with two terminators and a single bias point at the master.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="sans-serif" font-size="13">
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">RS-485 Multi-Drop Bus: Termination and Bias Placement (svg_diagram)</text>
<line x1="150" y1="50" x2="190" y2="50" stroke="currentColor" stroke-width="2" />
<text x="198" y="54" fill="currentColor">VCC (+5 V)</text>
<line x1="170" y1="50" x2="170" y2="80" stroke="currentColor" stroke-width="2" />
<rect x="160" y="80" width="20" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="170" y1="110" x2="170" y2="140" stroke="currentColor" stroke-width="2" />
<text x="188" y="100" fill="currentColor">Rb (pull-up)</text>
<line x1="90" y1="140" x2="690" y2="140" stroke="currentColor" stroke-width="2" />
<line x1="90" y1="260" x2="690" y2="260" stroke="currentColor" stroke-width="2" />
<text x="400" y="128" text-anchor="middle" fill="currentColor">Mark-positive line (idle: pulled toward VCC)</text>
<text x="400" y="282" text-anchor="middle" fill="currentColor">Mark-negative line (idle: pulled toward GND)</text>
<line x1="90" y1="140" x2="90" y2="170" stroke="currentColor" stroke-width="2" />
<rect x="80" y="170" width="20" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="90" y1="230" x2="90" y2="260" stroke="currentColor" stroke-width="2" />
<text x="72" y="205" text-anchor="end" fill="currentColor">120 Ω</text>
<text x="90" y="300" text-anchor="middle" fill="currentColor">Terminator</text>
<line x1="690" y1="140" x2="690" y2="170" stroke="currentColor" stroke-width="2" />
<rect x="680" y="170" width="20" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="690" y1="230" x2="690" y2="260" stroke="currentColor" stroke-width="2" />
<text x="708" y="205" fill="currentColor">120 Ω</text>
<text x="690" y="300" text-anchor="middle" fill="currentColor">Terminator</text>
<line x1="270" y1="140" x2="270" y2="170" stroke="currentColor" stroke-width="2" />
<rect x="230" y="170" width="80" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="270" y1="230" x2="270" y2="260" stroke="currentColor" stroke-width="2" />
<text x="270" y="196" text-anchor="middle" fill="currentColor">Node 1</text>
<text x="270" y="214" text-anchor="middle" fill="currentColor">(master)</text>
<line x1="420" y1="140" x2="420" y2="170" stroke="currentColor" stroke-width="2" />
<rect x="380" y="170" width="80" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="420" y1="230" x2="420" y2="260" stroke="currentColor" stroke-width="2" />
<text x="420" y="196" text-anchor="middle" fill="currentColor">Node 2</text>
<text x="420" y="214" text-anchor="middle" fill="currentColor">(slave)</text>
<line x1="570" y1="140" x2="570" y2="170" stroke="currentColor" stroke-width="2" />
<rect x="530" y="170" width="80" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="570" y1="230" x2="570" y2="260" stroke="currentColor" stroke-width="2" />
<text x="570" y="196" text-anchor="middle" fill="currentColor">Node 3</text>
<text x="570" y="214" text-anchor="middle" fill="currentColor">(slave)</text>
<line x1="170" y1="260" x2="170" y2="290" stroke="currentColor" stroke-width="2" />
<rect x="160" y="290" width="20" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="170" y1="320" x2="170" y2="340" stroke="currentColor" stroke-width="2" />
<line x1="155" y1="340" x2="185" y2="340" stroke="currentColor" stroke-width="2" />
<line x1="161" y1="346" x2="179" y2="346" stroke="currentColor" stroke-width="2" />
<line x1="167" y1="352" x2="173" y2="352" stroke="currentColor" stroke-width="2" />
<text x="188" y="310" fill="currentColor">Rb (pull-down)</text>
<text x="196" y="346" fill="currentColor">GND</text>
<circle cx="90" cy="140" r="3" fill="currentColor" />
<circle cx="90" cy="260" r="3" fill="currentColor" />
<circle cx="170" cy="140" r="3" fill="currentColor" />
<circle cx="170" cy="260" r="3" fill="currentColor" />
<circle cx="270" cy="140" r="3" fill="currentColor" />
<circle cx="270" cy="260" r="3" fill="currentColor" />
<circle cx="420" cy="140" r="3" fill="currentColor" />
<circle cx="420" cy="260" r="3" fill="currentColor" />
<circle cx="570" cy="140" r="3" fill="currentColor" />
<circle cx="570" cy="260" r="3" fill="currentColor" />
<circle cx="690" cy="140" r="3" fill="currentColor" />
<circle cx="690" cy="260" r="3" fill="currentColor" />
<text x="470" y="330" text-anchor="middle" fill="currentColor">Daisy-chain trunk, Z0 about 120 Ω, short stubs</text>
<text x="470" y="350" text-anchor="middle" fill="currentColor">Exactly two terminators at the physical ends, one bias point</text>
</svg>

#### Design Workflow

```mermaid
flowchart TD
    S["Define segment: length, baud rate, node count, cable Z0"] --> T{"Round-trip delay comparable to edge rise time?"}
    T -- "Yes" --> T1["Fit one terminator at each physical end, matched to Z0"]
    T -- "No (short, slow, slew-limited)" --> T2["Optional, but terminate anyway if edge rates or noise are uncertain"]
    T1 --> B{"Receivers true fail-safe?"}
    T2 --> B
    B -- "No or legacy" --> B1["Add bias at ONE point: pull-up to mark-positive line, pull-down to the other"]
    B -- "Yes" --> B2["Bias optional, add for noise margin in harsh environments"]
    B1 --> C["Compute V_idle, bias current, driver load, effective terminator"]
    B2 --> C
    C --> D{"V_idle at least 250-300 mV and driver load within VOD spec?"}
    D -- "No" --> E["Adjust Rb, supply voltage, or node count"]
    E --> C
    D -- "Yes" --> F["Verify DE/RE defaults, power-off high impedance, fault protection"]
    F --> G["Test: idle A-B voltage, terminator resistance, scope for reflections"]
```

#### Bus State Model

```mermaid
stateDiagram-v2
    [*] --> IdleBiased : All drivers disabled
    IdleBiased --> Driving : One DE asserted
    Driving --> IdleBiased : DE released after transmit complete
    IdleBiased --> Floating : Bias missing or cable open
    Floating --> IdleBiased : Bias restored
    Driving --> Contention : Second DE asserted
    Contention --> IdleBiased : Drivers disabled or thermal shutdown
    IdleBiased --> Shorted : A-B short
    Shorted --> IdleBiased : Fault cleared
```

---

### Direction Control in Firmware and Software

Half-duplex transceivers need DE (and RE) controlled correctly. Releasing DE too early truncates the last byte. Releasing it too late delays the reply and can cause collisions.

**Example (microcontroller, STM32 HAL style, illustrative)**

```c
/* An external pull-down on DE keeps the driver off while the MCU pin is
 * high-impedance during reset. */
#define RS485_DE_PORT  GPIOA
#define RS485_DE_PIN   GPIO_PIN_1

static inline void rs485_driver_enable(void)
{ HAL_GPIO_WritePin(RS485_DE_PORT, RS485_DE_PIN, GPIO_PIN_SET); }

static inline void rs485_driver_disable(void)
{ HAL_GPIO_WritePin(RS485_DE_PORT, RS485_DE_PIN, GPIO_PIN_RESET); }

void rs485_send(const uint8_t *buf, uint16_t len)
{
    rs485_driver_enable();
    /* The blocking HAL transmit waits for the transmission-complete (TC) flag.
     * With interrupt or DMA transmit, call rs485_driver_disable() from the
     * TX-complete callback, not when the data register becomes empty. */
    HAL_UART_Transmit(&huart2, (uint8_t *)buf, len, HAL_MAX_DELAY);
    rs485_driver_disable();
}
```

**Example (Linux, pyserial)**

```python
import serial
import serial.rs485

ser = serial.Serial("/dev/ttyUSB0", baudrate=19200, timeout=1)
ser.rs485_mode = serial.rs485.RS485Settings(
    rts_level_for_tx=True,
    rts_level_for_rx=False,
    loopback=False,
    delay_before_tx=0.0,
    delay_before_rx=0.0,
)
ser.write(b"\x01\x03\x00\x00\x00\x02\xC4\x0B")  # Modbus RTU read request
```

RS-485 mode in pyserial depends on kernel and driver support for the adapter. Many USB adapters use automatic direction control in hardware, and some do not support the ioctl. Behavior may vary.

---

### Verification and Troubleshooting

**Measurements with the bus powered down**

- Resistance between the two lines should be about 60 Ω with only two 120 Ω terminators (lower, about 50 Ω, with receivers connected and powered nodes isolated). A reading near 120 Ω indicates one terminator is missing. A reading near 40 Ω indicates three terminators.

**Measurements with the bus powered and idle**

- Measure the differential voltage with all drivers disabled. The mark-positive line should be above the mark-negative line by the designed idle voltage (typically 250 mV to 500 mV for a legacy receiver design). Check at the farthest node on long runs.

**Scope checks during traffic**

- Probe at the far end and at the driver end. Ringing and overshoot indicate missing or mismatched termination, or stubs that are too long.
- Confirm that the idle level returns cleanly after the driver disables.

**Symptom guide**

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Garbage character after each idle period | Missing or inverted bias | Idle voltage and its polarity |
| Errors rise with baud rate or cable length | Missing, extra, or misplaced terminators | Power-off resistance, topology, stub lengths |
| First byte of the reply lost or corrupted | DE turned off too early or on too late, slow turnaround | DE timing against the TX-complete flag |
| Occasional errors near an electrically noisy machine | Weak bias, no shield or ground control | Idle margin, shield bonding, isolation |
| Whole bus dead after one node powers up | Contention, a node enabling DE at reset | DE default state, pull-down on DE |
| Idle differential collapses | Multiple bias networks overloading, or bias missing | Count bias sources, remove extras |
| Driver overheating or distorted output | Too many terminators or excessive bias load | Total load, aim for at least 54 Ω |

---

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Terminating every node | Load falls far below 54 Ω, driver cannot reach the minimum output | Terminate only the two trunk ends |
| Terminator at the end of a long stub | Reflection at the trunk tap | Terminate the trunk ends only, shorten stubs |
| Bias on every node | Bias resistance drops, driver overloaded | Bias at one location |
| Bias polarity reversed | Idle looks like a continuous start condition | Pull up the mark-positive line |
| Using 120 Ω termination on 100 Ω cable without checking | Usually harmless ($\Gamma \approx +0.09$) | Match to cable when practical, tolerance is generous |
| Ignoring supply voltage in bias math | Idle too low at 3.3 V | Recompute with the real $V_{CC}$ |
| Star topology with passive terminators | Unavoidable reflections | Use repeaters or hubs |
| Relying on a fail-safe receiver alone in a noisy plant | Small idle margin, false starts | Add light external bias and use shielding |

---

**Conclusion**

Reliable RS-485 networks come from three coordinated decisions: matched terminators at exactly the two trunk ends, a single deliberately sized bias network that sets idle polarity and margin without overloading drivers, and a fail-safe strategy covering receivers, drivers, protection, and application-level timeouts. The calculations are simple resistor-network math, but the values depend on supply voltage, node count, and transceiver specifications, so confirm them against datasheets and by measuring the installed network.

**Related Topics**

- Transmission line theory and reflection (lattice) diagrams for bus design
- RS-485 transceiver selection: slew rate limiting, 1/8 unit load, isolation, and fault protection
- Cable selection, shielding, and grounding for RS-485
- RS-485 topology limits, repeaters, and segment design
- Modbus RTU framing, timing, and turnaround
- PROFIBUS DP physical layer and active terminators
- BACnet MS/TP physical layer
- RS-422 and RS-232 comparison with RS-485
- Surge, ESD, and EMC protection for serial buses
- Automatic direction control circuits and half-duplex timing
- Bus diagnostics and line-fault monitoring