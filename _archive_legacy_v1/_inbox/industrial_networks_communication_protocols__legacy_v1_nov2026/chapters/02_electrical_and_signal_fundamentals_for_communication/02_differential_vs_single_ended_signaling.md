## Differential vs Single Ended Signaling


### Overview

Every communication link must encode information as an electrical quantity and deliver it to a receiver that can interpret it correctly. There are two basic ways to do this. **Single-ended signaling** sends one signal conductor whose voltage is measured relative to a shared reference (ground). **Differential signaling** sends two complementary conductors, and the receiver responds only to the *difference* between them.

This choice largely determines a link's noise immunity, reachable distance, achievable data rate, electromagnetic emissions, cabling cost, and tolerance to ground potential differences. This reference covers:

- Definitions, equations, and the physical mechanisms behind each approach
- Noise coupling, common-mode rejection ratio (CMRR), and balanced lines
- Signal swing, SNR, EMI, ground potential difference, and isolation
- Termination, impedance, and layout considerations
- Industrial standards (RS-232, RS-422, RS-485, CAN, Ethernet, LVDS, 4-20 mA, and others)
- Worked calculations, a simulation script, troubleshooting, and selection guidance

### Fundamental Definitions

**Refresher: common-mode and differential-mode voltage.** For two conductors with voltages $V_+$ and $V_-$ measured relative to a reference, the *differential-mode* voltage is their difference, and the *common-mode* voltage is their average. A differential receiver is designed to amplify the first and reject the second.

$$V_{diff} = V_+ - V_-$$



$$V_{cm} = \frac{V_+ + V_-}{2}$$



$$V_+ = V_{cm} + \frac{V_{diff}}{2} \qquad V_- = V_{cm} - \frac{V_{diff}}{2}$$

| Term | Definition |
| --- | --- |
| Single-ended (unbalanced) signaling | One conductor carries the signal, and its voltage is referenced to a common ground that also serves as the current return path |
| Differential signaling | Two conductors carry equal and opposite signal components, and information is the voltage difference between them |
| Balanced line | A line whose two conductors have identical impedance to ground and to external noise sources, so interference appears equally on both |
| Common-mode noise | Interference that appears with the same amplitude and polarity on both conductors |
| CMRR | Ratio of a receiver's differential gain to its common-mode gain, usually in dB |

**Balanced and differential are related but not identical.** *Differential* describes how the signal is encoded and received. *Balanced* describes the symmetry of the line and drivers. The full noise-rejection benefit requires both a differential receiver and a balanced transmission path.

### Single-Ended Signaling

#### Mechanism

The driver applies a voltage to one wire, and the receiver compares that wire's voltage to its own ground. The signal current flows out on the signal wire and returns through the ground conductor. The receiver cannot distinguish the transmitted signal from any other voltage that appears on the signal wire or on its own ground reference:

$$V_{rx} = V_s + V_n + \Delta V_g$$

where $V_s$ is the transmitted signal, $V_n$ is noise coupled onto the signal wire, and $\Delta V_g$ is the voltage difference between the transmitter and receiver ground references.

#### Advantages

- Minimum conductor count: $N$ signals need $N+1$ conductors with one shared return
- Simple, low-cost drivers and receivers
- Direct compatibility with logic-level devices (TTL, CMOS)
- Adequate for short links inside an enclosure or between nearby devices

#### Limitations

- **No inherent common-mode rejection:** noise on the signal wire or ground shift adds directly to the signal.
- **Shared return impedance:** return current from one signal flows through the same ground impedance that other signals use, producing crosstalk $V_{err} = I_{other} \times Z_{gnd}$.
- **Ground loops:** multiple ground connections between separated equipment create loops that pick up magnetic interference and conduct power-frequency currents.
- **Susceptibility to ground potential difference (GPD):** a few volts of ground offset can corrupt or damage a link.
- **Limited distance and speed:** mismatched return paths and higher radiated emissions restrict reach.

#### Typical Single-Ended Industrial Interfaces

| Interface | Notes |
| --- | --- |
| RS-232 (TIA-232) | Bipolar voltage swing, point-to-point, short cables |
| TTL/CMOS UART, SPI, I2C | Board-level or short inter-board links |
| 0-10 V and 0-5 V analog | Voltage-mode process signals, sensitive to wire resistance and ground drop |
| 1-Wire, open-collector/NPN-PNP discrete I/O | Low-speed, often with 24 V levels for noise margin |

### Differential Signaling

#### Mechanism

The driver produces complementary signals on a conductor pair. The receiver's input stage (a difference amplifier or comparator) outputs a signal proportional to $V_+ - V_-$. External noise that couples nearly identically onto both conductors is largely subtracted away:

$$V_d = (V_+ + n_1) - (V_- + n_2) = (V_+ - V_-) + (n_1 - n_2)$$

If the line is balanced, $n_1 \approx n_2$, so the residual error $n_1 - n_2$ is small compared to the noise a single-ended link would absorb.

#### Common-Mode Rejection Ratio

$$CMRR_{dB} = 20\log_{10}\!\left(\frac{A_d}{A_{cm}}\right)$$

The equivalent differential error produced by a common-mode disturbance $V_{cm}$ is:

$$V_{err} = \frac{V_{cm}}{10^{\,CMRR_{dB}/20}}$$

CMRR decreases with frequency, and it depends on the matching of the receiver's input resistors and on the balance of the line. The CMRR figure in a datasheet applies only at the stated test frequency and conditions.

#### Why Differential Signaling Works Well in Industrial Plants

1. **Common-mode noise rejection:** motor drives, relays, welders, and switching supplies inject noise that couples roughly equally onto a closely spaced pair.
2. **Tolerance to ground potential difference:** a shift of both wires by the same amount does not change $V_{diff}$, within the receiver's specified common-mode input range.
3. **Reduced emissions:** the two conductors carry equal and opposite currents, so their radiated fields largely cancel.
4. **Doubled signal swing:** for the same supply and per-wire swing, the differential signal is twice as large (a 6 dB advantage).
5. **Lower susceptibility to return-path effects:** the return current flows on the partner wire rather than through a shared ground.

#### Costs and Limitations

- Two conductors per signal and more complex transceivers
- Common-mode input range limits still apply. Excessive GPD or transient voltages can exceed them.
- Rejection depends on balance. Unequal wire impedance, termination, or timing converts common-mode noise into differential noise.
- Long runs still require correct termination and cable selection to preserve signal integrity.

### Noise Coupling Mechanisms

| Mechanism | Description | Single-ended effect | Differential effect |
| --- | --- | --- | --- |
| Capacitive (electric field) coupling | Noise voltage couples via stray capacitance, with current proportional to $C\,dV/dt$ | Appears fully on the signal wire | Appears on both wires nearly equally and is rejected |
| Inductive (magnetic field) coupling | Time-varying magnetic flux through the loop induces an EMF | Induced into the loop formed by signal and return conductors | Twisting reverses the induced EMF polarity in successive half-twists, largely cancelling it |
| Conductive (shared impedance) coupling | Currents from other circuits flow through shared ground or supply impedance | Adds directly as ground shift | Appears as common-mode voltage and is rejected within the common-mode range |
| Radiated (RF) coupling | The cable acts as an antenna | Rectified or demodulated by the receiver | Rejected if balanced, though out-of-band RF can still overload input stages |

#### Diagram: Noise on Single-Ended and Differential Links

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" role="img">
<title>Single-Ended vs Differential Link with Noise Injection (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Single-Ended vs Differential Link (svg_diagram)</text>
<line x1="380" y1="40" x2="380" y2="335" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />

<text x="185" y="52" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Single-ended</text>

<rect x="20" y="90" width="70" height="60" rx="5" fill="none" stroke="currentColor" stroke-width="2" />

<text x="55" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Tx</text>

<rect x="280" y="90" width="70" height="60" rx="5" fill="none" stroke="currentColor" stroke-width="2" />

<text x="315" y="125" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Rx</text>

<line x1="90" y1="110" x2="280" y2="110" stroke="currentColor" stroke-width="2" />

<text x="140" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Signal Vs</text>

<line x1="55" y1="150" x2="55" y2="200" stroke="currentColor" stroke-width="2" />

<line x1="55" y1="200" x2="315" y2="200" stroke="currentColor" stroke-width="2" />

<line x1="315" y1="150" x2="315" y2="200" stroke="currentColor" stroke-width="2" />

<text x="185" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Shared ground return (ground shift ΔVg)</text>

<line x1="215" y1="72" x2="215" y2="106" stroke="currentColor" stroke-width="2" marker-end="url(#arrN)" />

<text x="225" y="86" font-family="sans-serif" font-size="12" fill="currentColor">noise n</text>

<text x="185" y="260" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Rx sees: Vs + n + ΔVg</text>

<text x="185" y="282" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Noise adds directly to the signal</text>

<text x="570" y="52" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Differential</text>

<rect x="400" y="90" width="70" height="80" rx="5" fill="none" stroke="currentColor" stroke-width="2" />

<text x="435" y="135" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Tx</text>

<line x1="470" y1="110" x2="650" y2="110" stroke="currentColor" stroke-width="2" />

<line x1="470" y1="150" x2="650" y2="150" stroke="currentColor" stroke-width="2" />

<text x="520" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">V+</text>

<text x="520" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">V−</text>

<polygon points="650,90 650,170 725,130" fill="none" stroke="currentColor" stroke-width="2" />

<text x="657" y="109" font-family="sans-serif" font-size="13" fill="currentColor">+</text>

<text x="657" y="160" font-family="sans-serif" font-size="13" fill="currentColor">−</text>

<line x1="580" y1="72" x2="580" y2="106" stroke="currentColor" stroke-width="2" marker-end="url(#arrN)" />

<text x="590" y="86" font-family="sans-serif" font-size="12" fill="currentColor">n</text>

<line x1="580" y1="200" x2="580" y2="154" stroke="currentColor" stroke-width="2" marker-end="url(#arrN)" />

<text x="590" y="196" font-family="sans-serif" font-size="12" fill="currentColor">n</text>

<text x="570" y="260" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Output: Vd = (V+ + n) − (V− + n) = V+ − V−</text>

<text x="570" y="282" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Common-mode noise cancels</text>

<text x="380" y="328" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Rejection is limited by receiver CMRR, line balance, and common-mode input range</text>

</svg>

### Twisted Pair, Balance, and Mode Conversion

#### Why Twisting Helps

A twisted pair keeps the two conductors close together so they experience nearly the same electric field. It also makes the loop area between them very small, and each half-twist reverses the polarity of magnetically induced EMF so successive contributions cancel. Shielding adds protection against capacitive and radiated coupling.

#### Mode Conversion

A real link is never perfectly balanced. Imbalance converts energy between modes:

- **Common-mode to differential conversion** turns common noise into an error the receiver cannot reject. Causes include unequal termination, unequal connector contact resistance, unequal wire length, and asymmetric stubs.
- **Differential to common-mode conversion** turns part of the signal into common-mode current that radiates and increases emissions.

Balance is characterized by figures such as longitudinal conversion loss (LCL) and transverse conversion loss in cable and component specifications. Higher dB values mean better balance. Specific limits depend on the cable category and standard.

#### Intra-Pair Skew

If the two edges of a differential pair are not time-aligned, the mismatch creates a transient common-mode component. As a first-order linear-ramp approximation [Inference], the peak common-mode excursion is:

$$V_{cm,pk} \approx \frac{V_{swing}}{2}\cdot\frac{\Delta t}{t_r} \qquad (\Delta t \le t_r)$$

where $V_{swing}$ is the single-line swing, $\Delta t$ is the skew between the two lines, and $t_r$ is the rise time.

### Signal Swing, SNR, and EMI

#### Doubling of Signal Amplitude

If each line of a pair swings by $V_{swing}$ in opposite directions, the differential signal swing is:

$$V_{diff,swing} = 2V_{swing}$$

Relative to a single-ended signal of the same per-line swing, the signal amplitude doubles, which improves signal-to-noise ratio by:

$$20\log_{10}(2) \approx 6.02\ \text{dB}$$

The benefit holds when noise is common-mode or when noise sources are independent of the signal amplitude.

#### Lower Radiated Emissions

Equal and opposite currents in closely spaced conductors produce magnetic fields that largely cancel at a distance, so the pair radiates less than a single wire plus a distant return path. Residual emissions depend on balance, skew, cable shielding, and common-mode current on the cable.

#### Constant Supply Current

Many differential drivers (for example, current-steering drivers such as LVDS) draw nearly constant supply current regardless of the transmitted bit, which reduces simultaneous-switching noise on supply rails compared with single-ended CMOS outputs.

### Common-Mode Range, Ground Potential Difference, and Isolation

**Ground potential difference (GPD)** is the voltage between the local ground references of two separated devices. It arises from load currents flowing through ground impedance, from different supply entry points, and from fault or lightning events. It appears as common-mode voltage on the signal link.

A differential transceiver specifies a **common-mode input range**. Examples:

| Standard | Typical common-mode range |
| --- | --- |
| RS-485 (TIA/EIA-485-A) | −7 V to +12 V |
| RS-422 | Approximately ±7 V |
| CAN (ISO 11898-2) | Approximately −2 V to +7 V (original high-speed CAN; verify for transceiver and edition) |
| LVDS (TIA/EIA-644) | Approximately 0.05 V to 2.35 V (verify against the device datasheet) |

If $V_{cm}$ at the receiver exceeds this range, the receiver may fail to decode correctly, and higher voltages can damage the transceiver.

**Mitigation options:**

- **Signal ground (reference) conductor:** a third wire, connected through a resistor in many RS-485 designs, helps keep $V_{cm}$ within range by providing a common reference. It must be applied carefully because it can create ground loops.
- **Galvanic isolation** using optocouplers, capacitive or magnetic digital isolators, or transformers breaks the ground path completely, so the GPD is dropped across the isolation barrier.
- **Equipotential bonding** reduces GPD at its source.
- **Transient protection** (TVS diodes, gas discharge tubes) limits surges on the pair.

Isolation can be applied to either single-ended or differential links. Differential signaling tolerates moderate GPD, while isolation is used when GPD is large, unknown, or a safety concern.

### Termination and Impedance

**Refresher: characteristic impedance.** A cable acts as a transmission line once the signal's edge length is comparable to its physical length. Its characteristic impedance $Z_0$ is the ratio of voltage to current for a single wave traveling along it. A load that does not equal $Z_0$ reflects part of the wave, with reflection coefficient $\Gamma = (Z_L - Z_0)/(Z_L + Z_0)$.

#### Differential Pair Impedance

For a coupled pair, the odd-mode impedance $Z_{odd}$ applies to differential signals and the even-mode impedance $Z_{even}$ applies to common-mode signals:

$$Z_{diff} = 2Z_{odd} \qquad Z_{cm} = \frac{Z_{even}}{2}$$

For a loosely coupled pair, $Z_{diff} \approx 2Z_0$ of each conductor. Typical differential impedance targets are 100 $\Omega$ for Ethernet and LVDS, and 120 $\Omega$ for RS-485, CAN, and similar fieldbuses.

#### Termination Practice

| Scheme | Single-ended | Differential |
| --- | --- | --- |
| End termination | Resistor to a reference or to ground, matched to $Z_0$ | One resistor across the pair, equal to $Z_{diff}$ (for example, 120 $\Omega$ for RS-485/CAN) |
| Source (series) termination | A series resistor near the driver, so that $R_{driver} + R_s \approx Z_0$ | Less common in industrial fieldbuses |
| Multidrop buses | Reflections are hard to control. Point-to-point is preferred. | Terminate only at the two physical ends of a linear bus, and keep stubs short |
| Common-mode termination | Not applicable | A single resistor does not terminate common-mode. Split termination (two resistors with a capacitor to ground) can absorb common-mode energy at high speed. |

A termination resistor across a differential pair terminates only the differential mode. The common-mode path sees an open circuit, so common-mode reflections and ringing can persist in demanding high-speed designs.

### Differential Pair Implementation Guidelines

These guidelines apply to PCB traces and cables alike:

- **Length-match** the two conductors to minimize intra-pair skew.
- **Keep symmetry** by routing both conductors through the same layers, vias, connectors, and protection components.
- **Maintain consistent spacing** to preserve $Z_{diff}$ along the path.
- **Avoid stubs and asymmetrical branches**, which create impedance discontinuities.
- **Place protection and termination components symmetrically** across the pair.
- **Maintain a continuous reference plane** under PCB traces to control impedance and return current.
- **Route away from noise sources** such as power converters and motor cables.
- **Use shielded twisted pair** (STP) in harsh environments, and bond the shield according to the fieldbus installation guidelines (often at one end or through a capacitor at the other end to avoid ground loops, depending on the standard) [verify against the applicable fieldbus installation guide].

### Comparison Summary

| Attribute | Single-ended | Differential |
| --- | --- | --- |
| Signal reference | Common ground | The partner conductor |
| Conductors for $N$ signals | $N+1$ | $2N$ (plus an optional signal ground) |
| Common-mode noise rejection | None inherent | High, limited by CMRR and balance |
| Tolerance to ground shift | Low (volts can corrupt data) | High within the common-mode range |
| Signal swing for same supply | $V$ | $2V$ (6 dB advantage) |
| Emissions | Higher | Lower with good balance |
| Typical reach | Meters (mostly under a few tens of meters) | Tens of meters to kilometers |
| Driver/receiver complexity | Low | Moderate |
| Termination | Often not required at low speed | Required at high speed or long distance |
| Cost and cable count | Lower | Higher |

### Standards and Protocols

| Interface | Type | Key electrical characteristics |
| --- | --- | --- |
| RS-232 (TIA-232-F) | Single-ended | Driver about ±5 V to ±15 V, receiver thresholds ±3 V, receiver input roughly 3-7 k$\Omega$, point-to-point, typically about 15 m at standard rates (limited mainly by cable capacitance) |
| RS-422 (TIA/EIA-422) | Differential | One driver to up to 10 receivers, receiver sensitivity ±200 mV, unidirectional, up to about 1200 m at low rates |
| RS-485 (TIA/EIA-485-A) | Differential | Multipoint, up to 32 unit loads, driver at least 1.5 V into 54 $\Omega$, receiver ±200 mV, common-mode −7 V to +12 V |
| CAN (ISO 11898-2) | Differential | Dominant differential about 2 V (CAN_H about 3.5 V, CAN_L about 1.5 V), recessive about 0 V, 120 $\Omega$ terminations |
| PROFIBUS DP | Differential (RS-485 physical layer) | Cable type A, active bus terminations at both ends |
| Ethernet over twisted pair | Differential, transformer-coupled | 100 $\Omega$ pairs, magnetics provide galvanic isolation |
| USB 2.0 | Differential data pair with single-ended states | D+/D− differential signaling, with single-ended-zero (SE0) used for signaling reset and EOP |
| LVDS (TIA/EIA-644) | Differential | Approximately 350 mV nominal swing into 100 $\Omega$, offset about 1.2 V (verify with device datasheet) |
| 0-10 V analog | Single-ended | Sensitive to wire resistance and ground drop |
| 4-20 mA loop | Current signaling over a series loop | Current is the same at every point, so cable voltage drop and moderate ground offsets do not change the value |

**Rules of thumb** for RS-422/RS-485 reach are about 10 Mbit/s at 12 m and about 100 kbit/s at 1200 m. These values depend on the cable, termination, and transceivers [Inference].

**Note on 4-20 mA loops:** this is current-mode signaling, not strictly "differential." The two-wire loop is a series circuit. Its immunity to voltage drop comes from sensing current rather than voltage. The sense resistor input of the receiver may still be a single-ended or isolated input.

### Logic States and Polarity

Differential receivers decide logic state from the sign of $V_{diff}$ rather than from absolute voltage levels.

**RS-485 / RS-422:** receivers interpret $V_A - V_B$ as follows.

| Condition | Interpretation |
| --- | --- |
| $V_A - V_B < -200$ mV | Binary 1 (mark, OFF), also the idle state |
| $V_A - V_B > +200$ mV | Binary 0 (space, ON) |
| Between −200 mV and +200 mV | Undefined input region |

Manufacturers often label the A and B pins inversely to the standard. Many installation faults come from swapped A/B labeling across products, so always verify polarity against datasheets and measure the idle state.

**CAN:** the bus has two states.

| State | Typical CAN_H | Typical CAN_L | Differential |
| --- | --- | --- | --- |
| Recessive | About 2.5 V | About 2.5 V | About 0 V (receiver treats below roughly 0.5 V as recessive) |
| Dominant | About 3.5 V | About 1.5 V | About 2 V (receiver treats above roughly 0.9 V as dominant) |

A dominant bit overrides a recessive bit when two nodes transmit simultaneously, which is the basis of CAN arbitration. Thresholds can vary by transceiver and standard edition.

### Fail-Safe Biasing on Differential Buses

When no driver is active, a multidrop RS-485 bus can float into the undefined region, and receivers may output random data. A bias network holds the idle state at a valid differential level.

**Example: Idle bias calculation**

A 5 V supply feeds a series string of a pull resistor $R_b$ on one line, the bus termination equivalent $R_t$ (two 120 $\Omega$ terminators in parallel give 60 $\Omega$), and a pull resistor $R_b$ on the other line. With $R_b = 560\ \Omega$:

$$R_{total} = 560 + 60 + 560 = 1180\ \Omega \qquad I = \frac{5}{1180} \approx 4.24\ \text{mA}$$



$$|V_{diff}| = I \times 60 \approx 0.254\ \text{V}$$

This exceeds the 200 mV threshold, but with limited margin. Node input loading and supply tolerance reduce it, so confirm with measurement. The polarity must match the idle (mark) state defined for the receiver. Many modern transceivers include built-in fail-safe thresholds (for example, thresholds shifted to roughly −50 mV to −200 mV), which can eliminate external bias resistors. This feature is device-dependent.

### Analog Measurement Context

The same trade-off appears in analog front ends:

- **Single-ended input:** measures the voltage of one input relative to the analog ground, which is simple and uses fewer channels but picks up ground noise and offset.
- **Fully differential input:** measures $V_+ - V_-$. This is used for strain gauges, thermocouples, and other low-level or long-cable sensors, usually with an instrumentation amplifier providing high CMRR.
- **Pseudo-differential input:** the negative input is tied to a remote ground sense point instead of the local ground. It rejects ground offset between the sensor and the converter but does not provide the full benefits of a truly differential driven pair.

### Selection Flow

```mermaid
flowchart TD
    A["Define link: distance, data rate, environment"] --> B{"Same board or enclosure, short, low noise?"}
    B -->|Yes| C["Single-ended acceptable: SPI, I2C, TTL UART"]
    B -->|No| D{"Large or unknown ground potential difference, or severe noise?"}
    D -->|Yes| E["Differential plus galvanic isolation"]
    D -->|No| F{"Distance beyond a few meters, multidrop, or high speed?"}
    F -->|Yes| G["Differential: RS-485, CAN, Ethernet, LVDS"]
    F -->|No| H["Single-ended with care: shielded cable, RS-232 point-to-point"]
    E --> I["Terminate, bias, bond shield, verify common-mode range"]
    G --> I
    H --> J["Keep return path short, verify noise margin"]
```

### Worked Examples

**Example 1: Differential and Common-Mode Voltage from Measured Values**

A CAN dominant bit measures $V_{CAN\_H} = 3.5\ \text{V}$ and $V_{CAN\_L} = 1.5\ \text{V}$ against ground.

$$V_{diff} = 3.5 - 1.5 = 2.0\ \text{V} \qquad V_{cm} = \frac{3.5 + 1.5}{2} = 2.5\ \text{V}$$

In the recessive state, both lines sit near 2.5 V, giving $V_{diff} \approx 0\ \text{V}$ and $V_{cm} \approx 2.5\ \text{V}$.

**Example 2: Ground Shift on a Single-Ended Link**

A 0 V/5 V single-ended logic signal is received by a device whose ground sits 3 V higher than the transmitter's ground, so the receiver sees each voltage shifted up by 3 V. The receiver threshold is 2.5 V.

- Transmitted logic 0 (0 V) is seen as 3 V, which is above the threshold and is decoded as logic 1. This is an error.
- Transmitted logic 1 (5 V) is seen as 8 V, which exceeds the supply and can damage an unprotected input.

An RS-485 link subject to the same 3 V ground shift keeps $V_{diff}$ unchanged, and the common-mode voltage shifts by 3 V. This stays within the −7 V to +12 V range, so data remains valid.

**Example 3: Shared Ground Drop on a 0-10 V Signal**

A 0-10 V analog signal shares a ground conductor with a 1 A load. The ground path has 0.5 $\Omega$ resistance.

$$V_{err} = I \times R_{gnd} = 1 \times 0.5 = 0.5\ \text{V}$$



$$\text{Error} = \frac{0.5}{10} \times 100\% = 5\%\ \text{of span}$$

A current loop or a differential analog input would avoid this error.

**Example 4: CMRR and Residual Error**

A differential receiver has $CMRR = 80\ \text{dB}$ at 50 Hz. A 2 V common-mode hum is present.

$$V_{err} = \frac{2}{10^{80/20}} = \frac{2}{10000} = 200\ \mu\text{V}$$

A single-ended receiver would see up to the full 2 V as noise.

**Example 5: SNR Gain from Doubled Swing**

A 3.3 V single-ended signal is replaced by a differential pair where each line swings across the same 3.3 V range in opposite directions. The differential swing becomes ±3.3 V (6.6 V peak-to-peak, from −3.3 V to +3.3 V), compared with 3.3 V peak-to-peak.

$$20\log_{10}\!\left(\frac{6.6}{3.3}\right) = 6.02\ \text{dB}$$

**Example 6: RS-485 Driver Margin**

A driver produces at least 1.5 V across the bus's 54 $\Omega$ test load, and the receiver threshold is 200 mV.

$$\text{Margin} = 1.5 - 0.2 = 1.3\ \text{V}$$

Cable attenuation, extra loading, and noise reduce this margin in practice.

**Example 7: Skew-Induced Common-Mode Spike**

A differential line has a per-line swing of 2 V, a rise time of 1 ns, and 100 ps of intra-pair skew.

$$V_{cm,pk} \approx \frac{2}{2}\cdot\frac{0.1}{1} = 0.1\ \text{V}$$

This is a first-order estimate under a linear-ramp assumption. Such a common-mode transient contributes to emissions and, through imbalance, to differential error.

### Code Example: Single-Ended vs Differential Decoding Under Ground Shift

The script models a 0/5 V single-ended link and a differential link (±2 V differential, receiver threshold ±200 mV, common-mode range −7 V to +12 V, assumed 60 dB CMRR) under increasing ground shift.

```python
import math

SHIFTS = [0.0, 1.0, 3.0, 6.0, 10.0]   # ground potential difference in volts
CMRR_DB = 60.0                         # assumed receiver CMRR at the disturbance frequency

def single_ended(bit, shift, vcc=5.0, thr=2.5):
    v = (vcc if bit else 0.0) + shift
    return 1 if v > thr else 0

def differential(bit, shift, vdiff=2.0, vcm0=2.5, cmrr_db=CMRR_DB):
    half = vdiff / 2 if bit else -vdiff / 2
    vp = vcm0 + shift + half
    vn = vcm0 + shift - half
    vcm = (vp + vn) / 2
    if not (-7.0 <= vcm <= 12.0):      # outside common-mode input range
        return None
    err = shift / (10 ** (cmrr_db / 20))
    vd = (vp - vn) + err
    if vd > 0.2:
        return 1
    if vd < -0.2:
        return 0
    return None                        # undefined region

print(f"{'shift(V)':>8} | {'SE bit0':>7} {'SE bit1':>7} | {'DIFF bit0':>9} {'DIFF bit1':>9}")
for s in SHIFTS:
    row = [single_ended(0, s), single_ended(1, s),
           differential(0, s), differential(1, s)]
    print(f"{s:8.1f} | {row[0]!s:>7} {row[1]!s:>7} | {row[2]!s:>9} {row[3]!s:>9}")
```

**Output**

```text
shift(V) | SE bit0 SE bit1 | DIFF bit0 DIFF bit1
     0.0 |       0       1 |         0         1
     1.0 |       0       1 |         0         1
     3.0 |       1       1 |         0         1
     6.0 |       1       1 |         0         1
    10.0 |       1       1 |      None      None
```

The single-ended link decodes logic 0 incorrectly once the shift exceeds the 2.5 V threshold. The differential link keeps correct decoding up to a 6 V shift and then returns `None` at 10 V, where the common-mode voltage of 12.5 V exceeds the +12 V limit.

### Troubleshooting and Common Pitfalls

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Intermittent errors correlated with motors or drives | Excess common-mode noise, poor shield bonding, or inadequate CMRR | Measure each line to ground with a scope, check common-mode amplitude, review shield grounding |
| Garbled data after adding a device | Extra termination, long stub, or an unbalanced branch | Measure power-off resistance across the pair (about 60 $\Omega$ for a two-terminator 120 $\Omega$ bus), review topology |
| Total silence or constant errors | A/B or H/L polarity swap | Verify idle differential polarity and datasheet labeling |
| Errors at high speed on long cable | Missing or mismatched termination, wrong cable impedance | Confirm termination at both ends only, check cable $Z_0$, use a TDR |
| Random data when the bus is idle | No fail-safe bias | Measure $V_{diff}$ at idle and add bias or use a fail-safe transceiver |
| Transceiver failures after surges | Common-mode range exceeded or inadequate protection | Measure ground potential difference, add isolation or TVS protection |
| Single-ended signal offset or drift | Shared ground drop | Measure ground voltage between endpoints under load, use a separate return or a differential or current interface |

Additional pitfalls:

- Assuming "differential" automatically means "immune." Balance, common-mode range, and termination all matter.
- Routing a differential pair as two independent single-ended wires with different lengths, vias, or connector paths.
- Connecting shields at multiple points without considering ground loops and low-frequency currents.
- Mixing cable impedances, such as using 100 $\Omega$ cable on a 120 $\Omega$ bus. This is often tolerable at low rates but reduces margin.
- Treating the CMRR datasheet figure as valid at all frequencies.
- Ignoring that differential receivers can still be overloaded or rectify strong RF interference outside the intended band.

Actual behavior varies by transceiver, cable, topology, and installation. Consult the relevant standard and device datasheet.

**Key Points**

- Single-ended signaling references one wire to a shared ground. Differential signaling transmits information as $V_+ - V_-$.
- Single-ended receivers see $V_s + V_n + \Delta V_g$, so noise and ground shift add directly to the signal.
- Differential receivers reject common-mode noise, with rejection quantified by $CMRR_{dB} = 20\log_{10}(A_d/A_{cm})$.
- Differential signaling doubles the signal swing for the same per-line swing (6 dB SNR gain) and reduces radiated emissions through field cancellation.
- Rejection depends on line balance. Imbalance and skew convert common-mode energy to differential energy and vice versa.
- Every differential receiver has a common-mode input range (for example, −7 V to +12 V for RS-485). Exceeding it causes errors or damage, and isolation is the remedy for large ground potential differences.
- Differential pairs are terminated across the pair with $Z_{diff}$ (for example, 120 $\Omega$ for RS-485/CAN, 100 $\Omega$ for Ethernet and LVDS), and multidrop buses are terminated only at the two physical ends.
- Current-loop signaling such as 4-20 mA is a separate approach that makes the signal independent of cable voltage drop.
- Single-ended links remain suitable for short, low-speed, low-noise connections inside or between nearby devices.

**Conclusion**

Single-ended signaling is simple and economical but depends entirely on a clean, shared ground reference, which limits it to short and benign environments. Differential signaling trades extra conductors and transceiver complexity for rejection of common-mode noise, tolerance to ground potential differences, higher effective signal swing, and lower emissions. This is why it dominates industrial fieldbuses and high-speed links. Realizing these benefits requires balanced twisted-pair cabling, correct termination, bias, symmetric layout, adherence to common-mode limits, and isolation where ground differences are large. Always confirm exact electrical limits against the applicable standard and device datasheet.

**Related Topics**

- Common-mode rejection ratio, balun, and instrumentation amplifier fundamentals
- Galvanic isolation techniques (optocouplers, digital isolators, transformers)
- Shielding, grounding, and shield termination practices for fieldbus cabling
- RS-485 and CAN physical layer design, including bus topology and stub limits
- Transmission line theory, reflections, and TDR measurement
- Industrial Ethernet physical layer, magnetics, and PoE
- LVDS and high-speed differential layout (coupling, skew, via design)
- EMC, noise coupling mechanisms, and filtering for signal lines
- Surge and transient protection for communication ports
- Current-loop signaling (4-20 mA, HART) and analog signal conditioning