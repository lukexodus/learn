## Decibels, Gain, and Attenuation


### Overview

Industrial communication links span enormous ranges of signal strength. A transmitter may launch a signal of several volts, while a receiver must recover it after it has been reduced to millivolts or even microvolts by cable loss, connectors, splices, and noise. Expressing such ratios on a linear scale is awkward. The **decibel (dB)** is a logarithmic unit that compresses these ranges, turns multiplicative effects into additive ones, and is the standard language for describing gain, loss, signal-to-noise ratio, link budgets, and cable and fiber specifications.

This reference covers:

- The definition of the bel and decibel for power and for field quantities (voltage, current)
- Absolute dB references (dBm, dBW, dBV, dBµV, dBmV, dBc, dBi)
- Gain, attenuation, insertion loss, return loss, and cascaded systems
- Cable attenuation, frequency dependence, and conversion between units
- Optical fiber loss and optical link budgets
- Noise, SNR, NEXT, ACR, and other cabling parameters expressed in dB
- Worked examples, a calculation script, measurement practice, and common pitfalls

### Quantity Summary

| Term | Symbol / Unit | Meaning |
| --- | --- | --- |
| Gain | $G$ (linear ratio or dB) | Ratio of output to input; $G > 1$ (positive dB) means amplification |
| Attenuation / loss | $A$ or $L$ (dB, positive number) | Reduction of signal level; equals the negative of gain in dB |
| Decibel | dB | Ten times the base-10 logarithm of a power ratio |
| Neper | Np | Natural-log unit for field-quantity ratios; $1\ \text{Np} \approx 8.686\ \text{dB}$ |
| Absolute level | dBm, dBV, etc. | A decibel value referenced to a fixed, stated quantity |

### Definition of the Decibel

#### Power Ratio

The bel is the base-10 logarithm of a power ratio. The decibel is one tenth of a bel:

$$G_{dB} = 10\log_{10}\!\left(\frac{P_{out}}{P_{in}}\right)$$

Inverting gives the linear power ratio:

$$\frac{P_{out}}{P_{in}} = 10^{\,G_{dB}/10}$$

#### Voltage and Current Ratio

Power in a resistance is proportional to the square of voltage or current ($P = V^2/R = I^2R$). For a **field quantity** measured across the **same impedance** at input and output:

$$G_{dB} = 20\log_{10}\!\left(\frac{V_{out}}{V_{in}}\right) = 20\log_{10}\!\left(\frac{I_{out}}{I_{in}}\right)$$



$$\frac{V_{out}}{V_{in}} = 10^{\,G_{dB}/20}$$

If the input and output impedances differ, the general expression for the power ratio is:

$$G_{dB} = 10\log_{10}\!\left(\frac{V_{out}^2/R_{out}}{V_{in}^2/R_{in}}\right) = 20\log_{10}\!\left(\frac{V_{out}}{V_{in}}\right) + 10\log_{10}\!\left(\frac{R_{in}}{R_{out}}\right)$$

The simple $20\log_{10}$ formula applies strictly when $R_{in} = R_{out}$. In many instrumentation contexts the term "voltage gain in dB" is defined as $20\log_{10}(V_{out}/V_{in})$ regardless of impedance, which is a convention for voltage ratios and not a true power ratio. State which interpretation is used.

#### Neper Conversion

$$1\ \text{Np} = 20\log_{10}(e)\ \text{dB} \approx 8.686\ \text{dB} \qquad 1\ \text{dB} \approx 0.1151\ \text{Np}$$

### Why Use Decibels

1. **Compression of dynamic range:** a ratio of $10^{12}$ in power becomes 120 dB.
2. **Multiplication becomes addition:** the gains and losses of cascaded stages simply add.
3. **Human and industry convention:** cable, fiber, RF, and audio specifications are universally published in dB.
4. **Relative comparisons:** two signals can be compared without stating absolute units.

### Reference Table of Common Values

| dB | Power ratio ($10^{dB/10}$) | Voltage/current ratio ($10^{dB/20}$) |
| --- | --- | --- |
| −40 | 0.0001 | 0.01 |
| −30 | 0.001 | 0.0316 |
| −20 | 0.01 | 0.1 |
| −10 | 0.1 | 0.316 |
| −6 | 0.251 | 0.501 |
| −3 | 0.501 | 0.708 |
| −1 | 0.794 | 0.891 |
| 0 | 1 | 1 |
| +1 | 1.259 | 1.122 |
| +3 | 1.995 | 1.413 |
| +6 | 3.981 | 1.995 |
| +10 | 10 | 3.162 |
| +20 | 100 | 10 |
| +30 | 1000 | 31.62 |
| +40 | 10000 | 100 |

#### Mental-Math Rules of Thumb

- **+3 dB ≈ ×2 in power** (precisely 1.995), and **−3 dB ≈ ×0.5 in power**.
- **+6 dB ≈ ×2 in voltage or current** (precisely 1.995), and **−6 dB ≈ ×0.5 in voltage**.
- **+10 dB = ×10 in power**, and **+20 dB = ×10 in voltage**.
- Decompose awkward values: $+13\ \text{dB} = +10 + 3 \Rightarrow \times 10 \times 2 = \times 20$ in power.
- Decompose another: $+26\ \text{dB} = +20 + 6 \Rightarrow \times 10 \times 2 = \times 20$ in voltage.

### Gain and Attenuation

#### Sign Conventions

- **Gain:** $G_{dB} = 10\log_{10}(P_{out}/P_{in})$ is positive for amplification and negative for loss.
- **Attenuation (loss):** conventionally quoted as a **positive** number of dB, $A_{dB} = 10\log_{10}(P_{in}/P_{out}) = -G_{dB}$.

A cable with "20 dB attenuation" and a stage with "−20 dB gain" describe the same effect. Datasheets are not always consistent about sign, so confirm the convention being used.

#### The 3 dB Point

The **half-power** or **−3 dB point** is the frequency at which the output power falls to about 50% of its passband value, corresponding to a voltage ratio of $1/\sqrt{2} \approx 0.707$. It defines the bandwidth of filters, amplifiers, and cables.

For a first-order low-pass response:

$$|H(f)| = \frac{1}{\sqrt{1 + (f/f_c)^2}} \qquad f_c = \frac{1}{2\pi RC}$$

At $f = f_c$, $|H| = 0.707$, so the gain is $-3.01\ \text{dB}$. The roll-off beyond $f_c$ is $-20\ \text{dB/decade}$ ($\approx -6\ \text{dB/octave}$).

#### Cascaded Stages

For a chain of stages with gains $G_1, G_2, \dots, G_n$ (linear), the total gain is the product. In dB, the total is the sum:

$$G_{total,dB} = G_{1,dB} + G_{2,dB} + \dots + G_{n,dB}$$

Losses are negative contributions, so a chain of amplifiers, cables, connectors, and splitters is evaluated by simple addition and subtraction. This holds when each stage is properly matched to its neighbors. Mismatches introduce additional reflection effects.

### Diagram: Cascaded Gain and Loss Budget

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>Cascaded Gain and Loss Chain (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Cascaded Gain and Loss Chain (svg_diagram)</text>
<rect x="20" y="70" width="90" height="60" rx="5" fill="none" stroke="currentColor" stroke-width="2" />
<text x="65" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Tx output</text>
<text x="65" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">0 dBm</text>
<line x1="110" y1="100" x2="170" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#arrC)" />
<rect x="170" y="70" width="100" height="60" rx="5" fill="none" stroke="currentColor" stroke-width="2" />
<text x="220" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Cable A</text>
<text x="220" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">−12 dB</text>
<line x1="270" y1="100" x2="330" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#arrC)" />
<rect x="330" y="70" width="100" height="60" rx="5" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Amplifier</text>
<text x="380" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">+20 dB</text>
<line x1="430" y1="100" x2="490" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#arrC)" />
<rect x="490" y="70" width="100" height="60" rx="5" fill="none" stroke="currentColor" stroke-width="2" />
<text x="540" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Cable B</text>
<text x="540" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">−18 dB</text>
<line x1="590" y1="100" x2="650" y2="100" stroke="currentColor" stroke-width="2" marker-end="url(#arrC)" />
<rect x="650" y="70" width="90" height="60" rx="5" fill="none" stroke="currentColor" stroke-width="2" />
<text x="695" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Rx input</text>
<text x="695" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">−10 dBm</text>

<text x="65" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Level: 0 dBm</text>

<text x="220" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">−12 dBm</text>

<text x="380" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">+8 dBm</text>

<text x="540" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">−10 dBm</text>

<text x="695" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">−10 dBm</text>

<text x="380" y="215" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Net gain = −12 + 20 − 18 = −10 dB</text>

<text x="380" y="240" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Rx level = Tx level + net gain = 0 dBm + (−10 dB) = −10 dBm</text>

<text x="380" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Levels in dBm along the chain: the amplifier lifts the signal, and cable B brings it down</text>

</svg>

### Absolute Decibel Units

A bare dB value is a **ratio**. An **absolute** level is a ratio against a stated reference, and the unit suffix names that reference. Adding a gain (dB) to an absolute level (dBm) yields another absolute level (dBm). Subtracting two absolute levels yields a ratio (dB).

| Unit | Reference | Formula | Typical use |
| --- | --- | --- | --- |
| dBW | 1 W | $10\log_{10}(P/1\ \text{W})$ | High-power transmitters |
| dBm | 1 mW | $10\log_{10}(P/1\ \text{mW})$ | RF, fiber optic power, telecom |
| dBV | 1 V (rms) | $20\log_{10}(V/1\ \text{V})$ | Audio, instrumentation |
| dBu | 0.7746 V (rms), the voltage giving 1 mW in 600 $\Omega$ | $20\log_{10}(V/0.7746\ \text{V})$ | Professional audio |
| dBmV | 1 mV (rms) | $20\log_{10}(V/1\ \text{mV})$ | Cable television, broadband |
| dB$\mu$V | 1 $\mu$V (rms) | $20\log_{10}(V/1\ \mu\text{V})$ | EMC and receiver sensitivity |
| dB$\mu$A | 1 $\mu$A | $20\log_{10}(I/1\ \mu\text{A})$ | EMC current measurements |
| dBc | Carrier level | Level relative to the carrier | Spurious and harmonic emissions |
| dBi | Isotropic antenna | Antenna gain relative to an isotropic radiator | Wireless antennas |
| dBd | Half-wave dipole | $\text{dBi} = \text{dBd} + 2.15$ | Antenna gain |

#### dBm and Milliwatts

$$P_{dBm} = 10\log_{10}\!\left(\frac{P}{1\ \text{mW}}\right) \qquad P_{mW} = 10^{\,P_{dBm}/10}$$

| dBm | Power |
| --- | --- |
| +30 | 1 W |
| +20 | 100 mW |
| +10 | 10 mW |
| 0 | 1 mW |
| −10 | 100 $\mu$W |
| −20 | 10 $\mu$W |
| −30 | 1 $\mu$W |
| −40 | 100 nW |
| −60 | 1 nW |
| −90 | 1 pW |

#### Conversions Between Absolute Units

$$P_{dBW} = P_{dBm} - 30$$

For a 50 $\Omega$ system:

$$P_{dBm} = 10\log_{10}\!\left(\frac{V_{rms}^2}{50\ \Omega \times 1\ \text{mW}}\right) \qquad V_{dB\mu V} = P_{dBm} + 107$$

The offset of 107 dB applies specifically to 50 $\Omega$. For 75 $\Omega$ systems, $V_{dB\mu V} = P_{dBm} + 108.75$. Other conversions that follow:

$$V_{dB\mu V} = V_{dBmV} + 60 \qquad V_{dBmV} = V_{dBV} + 60$$

#### Arithmetic Rules for Absolute Levels

| Operation | Result | Example |
| --- | --- | --- |
| dBm + dB | dBm | $10\ \text{dBm} + 6\ \text{dB} = 16\ \text{dBm}$ |
| dBm − dB | dBm | $10\ \text{dBm} - 3\ \text{dB} = 7\ \text{dBm}$ |
| dBm − dBm | dB (a ratio) | $10\ \text{dBm} - (-20\ \text{dBm}) = 30\ \text{dB}$ |
| dBm + dBm | Not meaningful by direct addition | Convert to mW, add, convert back |

Combining two **incoherent** power levels requires conversion to linear units. Two equal 0 dBm sources combined incoherently give $1 + 1 = 2\ \text{mW} \approx +3\ \text{dBm}$. Coherent (phase-related) signals add as voltages, and the result depends on their relative phase.

### Insertion Loss, Return Loss, and Related Measures

#### Insertion Loss

Insertion loss quantifies the signal power lost when a component or segment is inserted into a transmission path:

$$IL_{dB} = 10\log_{10}\!\left(\frac{P_{before}}{P_{after}}\right)$$

Cable, connectors, splices, patch panels, filters, and splitters all contribute insertion loss, and their values add in dB.

#### Return Loss and Reflection

**Refresher: reflection coefficient.** When a wave traveling on a line with characteristic impedance $Z_0$ meets a load $Z_L$, part of it reflects with coefficient $\Gamma = (Z_L - Z_0)/(Z_L + Z_0)$. Return loss states how far below the incident level the reflected wave sits.

$$RL_{dB} = -20\log_{10}|\Gamma| \qquad VSWR = \frac{1 + |\Gamma|}{1 - |\Gamma|}$$

A **high** return loss value (many dB) means a good match, because little power is reflected.

| Return loss | $\|\Gamma\|$ | VSWR | Reflected power |
| --- | --- | --- | --- |
| 6 dB | 0.501 | 3.01 | 25.1% |
| 10 dB | 0.316 | 1.92 | 10% |
| 14 dB | 0.200 | 1.50 | 4% |
| 20 dB | 0.100 | 1.22 | 1% |
| 30 dB | 0.0316 | 1.07 | 0.1% |

#### Mismatch Loss

The power lost to reflection at an interface:

$$ML_{dB} = -10\log_{10}\!\left(1 - |\Gamma|^2\right)$$

For $|\Gamma| = 0.1$, $ML = -10\log_{10}(0.99) \approx 0.044\ \text{dB}$. This is small, which shows that reflections matter far more for signal integrity (ringing, intersymbol interference) than for lost power.

### Cable Attenuation

#### Frequency Dependence

Attenuation in copper cable rises with frequency because of two mechanisms:

- **Conductor loss:** skin effect confines current near the conductor surface at high frequency, which raises effective resistance in proportion to $\sqrt{f}$.
- **Dielectric loss:** energy lost in the insulation, rising approximately in proportion to $f$.

A commonly used empirical model for twisted-pair cable attenuation is:

$$A(f) \approx k_1\sqrt{f} + k_2 f$$

where $k_1$ and $k_2$ are constants for the cable construction and $f$ is the frequency. This model is an approximation, and the standards specify limits explicitly at stated frequencies. Attenuation also scales linearly with length and increases with temperature.

$$A_{total,dB} = A_{dB/100\,m} \times \frac{L}{100\ \text{m}}$$

#### Representative Copper Cable Attenuation

The following figures are illustrative maxima for a 100 m channel or link and **must be verified against the current edition of the applicable standard** (for example, ISO/IEC 11801 and ANSI/TIA-568).

| Category | Frequency | Approximate maximum insertion loss per 100 m |
| --- | --- | --- |
| Cat5e | 100 MHz | About 22 dB |
| Cat6 | 250 MHz | About 32 dB (approximate) |
| Cat6A | 500 MHz | About 45 dB (approximate) |

[Inference] These values are rounded from typical published limits and may differ by link versus channel definition, edition, and temperature.

#### Industrial Fieldbus Cable Attenuation

| Medium | Typical attenuation spec | Notes |
| --- | --- | --- |
| PROFIBUS DP cable type A | About 22 dB/km at 4 MHz (at the 12 Mbit/s data rate) | Characteristic impedance 135-165 $\Omega$ [verify against the PROFIBUS cable specification] |
| PROFIBUS PA / FOUNDATION Fieldbus H1 (IEC 61158-2) | About 3 dB/km at 39 kHz (type A reference cable) | Characteristic impedance about 100 $\Omega$ at 31.25 kHz |
| RS-485 / CAN cable | Depends on the cable and bit rate | Low-capacitance 120 $\Omega$ twisted pair is preferred |

Check the manufacturer datasheet because attenuation varies strongly with construction, shield type, and temperature.

#### Signal Bandwidth and Bit Rate

Higher data rates occupy more bandwidth, so they suffer higher attenuation at the Nyquist frequency. As a first-order rule, the **Nyquist frequency of a binary NRZ signal** is half the bit rate:

$$f_{Nyquist} = \frac{R_b}{2}$$

This is why a cable that carries 100 kbit/s over a kilometer may support only a few meters at hundreds of Mbit/s. Industrial Ethernet standards use multi-level coding and equalization to manage this trade-off.

### Optical Fiber Attenuation and Link Budgets

#### Fiber Attenuation Coefficient

Optical fiber attenuation is expressed in dB/km at a specified wavelength:

$$A_{fiber,dB} = \alpha\,L$$

where $\alpha$ is the attenuation coefficient (dB/km) and $L$ is length (km).

| Fiber / wavelength | Typical attenuation (dB/km) |
| --- | --- |
| Multimode OM1-OM4, 850 nm | About 3.0 to 3.5 |
| Multimode, 1300 nm | About 1.0 to 1.5 |
| Single-mode OS2, 1310 nm | About 0.35 to 1.0 |
| Single-mode OS2, 1550 nm | About 0.2 to 0.4 |

Exact maxima vary by standard and fiber grade. Consult the fiber datasheet and applicable standard.

#### Component Losses

| Component | Typical loss |
| --- | --- |
| Fusion splice | About 0.05 to 0.1 dB (typical) |
| Mechanical splice | About 0.1 to 0.5 dB |
| Connector pair (mated) | About 0.3 to 0.75 dB (standards permit up to 0.75 dB for multimode connections) |
| 1:2 splitter | About 3.5 dB (3 dB split plus excess loss) |
| 1:4 splitter | About 6.5 to 7 dB |
| 1:8 splitter | About 10 to 10.5 dB |

These are typical planning values. Always use the figures from the relevant datasheets and standards.

#### Optical Link Budget

The power budget determines whether a link has enough margin to operate reliably:

$$P_{rx} = P_{tx} - A_{fiber} - N_{conn}A_{conn} - N_{splice}A_{splice} - A_{other}$$



$$M = P_{rx} - S_{rx}$$

where $P_{tx}$ is transmit power (dBm), $P_{rx}$ is the received power (dBm), $S_{rx}$ is the receiver sensitivity (dBm), and $M$ is the **link margin** (dB). Designers typically reserve additional margin for aging, repairs, and temperature (commonly about 3 dB, although requirements vary).

The receiver also has a **maximum input power** (overload level). If $P_{rx}$ is above it, an optical attenuator is needed.

#### Diagram: Link Budget Flow

```mermaid
flowchart LR
    TX["Transmitter power Ptx (dBm)"] --> F["Fiber loss: alpha x L"]
    F --> C["Connector losses: N x Aconn"]
    C --> S["Splice losses: N x Asplice"]
    S --> RX["Received power Prx (dBm)"]
    RX --> M{"Prx - Sensitivity >= required margin?"}
    M -->|Yes| OK["Link OK"]
    M -->|No| FIX["Shorten link, reduce connectors, raise Ptx, or use more sensitive receiver"]
    RX --> OV{"Prx above max input power?"}
    OV -->|Yes| ATT["Add optical attenuator"]
```

### Signal-to-Noise Ratio and Related Quantities

#### Signal-to-Noise Ratio

$$SNR_{dB} = 10\log_{10}\!\left(\frac{P_{signal}}{P_{noise}}\right) = 20\log_{10}\!\left(\frac{V_{signal,rms}}{V_{noise,rms}}\right)$$

The second form assumes the same impedance for signal and noise. When both levels are expressed in dBm, $SNR_{dB} = P_{signal,dBm} - P_{noise,dBm}$.

#### Thermal Noise Floor

The available thermal noise power in bandwidth $B$ at absolute temperature $T$ is:

$$P_n = k_B T B \qquad k_B = 1.380649\times10^{-23}\ \text{J/K}$$

At $T = 290\ \text{K}$, this gives the widely used figure:

$$P_{n,dBm} = -174 + 10\log_{10}(B_{Hz})$$

For a 1 MHz bandwidth, $P_n = -174 + 60 = -114\ \text{dBm}$. A receiver's **noise figure** (NF, in dB) adds to this floor:

$$P_{n,rx,dBm} = -174 + 10\log_{10}(B_{Hz}) + NF_{dB}$$

#### Channel Capacity and SNR

The Shannon-Hartley theorem relates the maximum error-free bit rate to bandwidth and SNR (linear):

$$C = B\log_2\!\left(1 + SNR\right)$$

Each additional 3 dB of SNR at high SNR adds roughly 1 bit per second per hertz of bandwidth to the theoretical capacity. This is a theoretical upper limit, and practical systems operate below it.

#### Cabling Crosstalk Parameters

Twisted-pair cabling standards specify several parameters in dB. In these crosstalk measures, **larger dB values are better** because they indicate more isolation.

| Parameter | Meaning | Better value |
| --- | --- | --- |
| NEXT (near-end crosstalk) | Coupling from a transmitting pair into a neighboring pair, measured at the same end as the transmitter | Higher dB |
| PSNEXT | Power sum of NEXT from all other pairs | Higher dB |
| FEXT / ELFEXT | Far-end crosstalk, with ELFEXT normalized by attenuation | Higher dB |
| ACR (attenuation-to-crosstalk ratio) | $ACR = NEXT - A$, the margin by which the wanted signal exceeds crosstalk noise at the receiver | Higher dB |
| ACR-F | Equal-level far-end crosstalk, in current standards the replacement term for ELFEXT | Higher dB |
| Alien crosstalk (AXT) | Crosstalk from neighboring cables | Higher dB |
| Return loss | Reflection due to impedance mismatch | Higher dB |

The attenuation-to-crosstalk ratio is computed as:

$$ACR_{dB} = NEXT_{dB} - A_{dB}$$

This follows from $SNR$-style subtraction of two levels. As frequency rises, attenuation grows while NEXT worsens, so ACR shrinks, which limits the usable bandwidth of the cable.

### Additional Contexts for Decibels in Industrial Work

#### Amplifier and Operational-Amplifier Gain

An operational amplifier with open-loop gain of $10^5$ has:

$$20\log_{10}(10^5) = 100\ \text{dB}$$

A noninverting amplifier with $R_f = 9\ \text{k}\Omega$ and $R_g = 1\ \text{k}\Omega$ has voltage gain:

$$A_v = 1 + \frac{R_f}{R_g} = 10 \quad \Rightarrow \quad 20\ \text{dB}$$

#### Common-Mode Rejection and Isolation

CMRR is a decibel ratio of differential gain to common-mode gain:

$$CMRR_{dB} = 20\log_{10}\!\left(\frac{A_d}{A_{cm}}\right)$$

Isolation, shielding effectiveness, and transfer impedance of cable shields are likewise stated using decibels, with larger values indicating greater suppression. Shielding effectiveness is defined as:

$$SE_{dB} = 20\log_{10}\!\left(\frac{E_{without}}{E_{with}}\right)$$

#### Wireless Industrial Links (Wi-Fi, WirelessHART, IO-Link Wireless, Private 5G)

Radio links use a link budget with antenna gain in dBi and transmit power in dBm.

**Free-space path loss:**

$$FSPL_{dB} = 20\log_{10}(d) + 20\log_{10}(f) + 20\log_{10}\!\left(\frac{4\pi}{c}\right)$$

With $d$ in meters and $f$ in hertz, the last term equals $-147.55\ \text{dB}$. A practical form with $d$ in kilometers and $f$ in megahertz is:

$$FSPL_{dB} = 20\log_{10}(d_{km}) + 20\log_{10}(f_{MHz}) + 32.44$$

The received power is:

$$P_{rx,dBm} = P_{tx,dBm} + G_{tx,dBi} + G_{rx,dBi} - FSPL_{dB} - L_{other,dB}$$

Free-space loss is a minimum. Industrial environments with metal structures, machinery, and moving objects introduce additional losses and multipath fading, often requiring a substantial fade margin [Inference].

**Equivalent isotropically radiated power:**

$$EIRP_{dBm} = P_{tx,dBm} + G_{tx,dBi} - L_{cable,dB}$$

Regulatory limits on EIRP vary by region and band.

### Worked Examples

**Example 1: Basic Power Gain**

An amplifier delivers 5 W from a 50 mW input.

$$G = 10\log_{10}\!\left(\frac{5}{0.05}\right) = 10\log_{10}(100) = 20\ \text{dB}$$

**Example 2: Voltage Gain**

A sensor output of 10 mV is amplified to 2 V into the same impedance.

$$G = 20\log_{10}\!\left(\frac{2}{0.010}\right) = 20\log_{10}(200) \approx 46.02\ \text{dB}$$

**Example 3: Converting dB to a Linear Ratio**

An attenuator is rated at 26 dB. The voltage ratio is:

$$\frac{V_{out}}{V_{in}} = 10^{-26/20} \approx 0.0501$$

The power ratio is $10^{-26/10} \approx 0.00251$, so about 0.25% of the input power passes through.

**Example 4: dBm and Power**

A transmitter outputs 20 mW.

$$P_{dBm} = 10\log_{10}(20) \approx 13.01\ \text{dBm}$$

A received signal of −47 dBm corresponds to $10^{-4.7}\ \text{mW} \approx 20\ \text{nW}$.

**Example 5: Cascade Calculation**

A source delivers +10 dBm. It passes through a cable with 6 dB loss, a 15 dB amplifier, and a second cable with 9 dB loss.

$$P_{out} = 10 - 6 + 15 - 9 = +10\ \text{dBm}$$

The net gain is 0 dB, so the output level equals the input level.

**Example 6: Cable Attenuation Over a Run**

A cable has 22 dB attenuation per 100 m at 100 MHz. A 60 m run has:

$$A = 22 \times \frac{60}{100} = 13.2\ \text{dB}$$

The output voltage ratio is $10^{-13.2/20} \approx 0.219$. This simple scaling applies at the stated frequency only.

**Example 7: Fiber Link Budget**

A multimode link uses a transmitter of −15 dBm, 500 m of fiber at 3.5 dB/km at 850 nm, two connector pairs at 0.5 dB each, and a receiver sensitivity of −30 dBm.

- Fiber loss: $3.5 \times 0.5 = 1.75\ \text{dB}$
- Connector loss: $2 \times 0.5 = 1.0\ \text{dB}$
- Total loss: $2.75\ \text{dB}$
- $P_{rx} = -15 - 2.75 = -17.75\ \text{dBm}$
- Margin: $M = -17.75 - (-30) = 12.25\ \text{dB}$

This leaves a comfortable margin. Check the receiver's maximum input power to ensure there is no overload.

**Example 8: Combining Two Incoherent Signals**

Two incoherent signals, +3 dBm and +6 dBm, are combined.

$$P_1 = 10^{0.3} \approx 1.995\ \text{mW} \qquad P_2 = 10^{0.6} \approx 3.981\ \text{mW}$$



$$P_{total} \approx 5.976\ \text{mW} \Rightarrow 10\log_{10}(5.976) \approx 7.76\ \text{dBm}$$

Adding the dBm values directly (+9 dBm) would be wrong.

**Example 9: SNR and Thermal Noise Floor**

A receiver has a 10 MHz bandwidth and a 6 dB noise figure.

$$P_n = -174 + 10\log_{10}(10^7) + 6 = -174 + 70 + 6 = -98\ \text{dBm}$$

If the received signal is −70 dBm, then $SNR = -70 - (-98) = 28\ \text{dB}$.

**Example 10: Return Loss and Reflected Voltage**

A 120 $\Omega$ line is terminated with 60 $\Omega$.

$$\Gamma = \frac{60 - 120}{60 + 120} = -0.333 \qquad RL = -20\log_{10}(0.333) \approx 9.54\ \text{dB}$$

The reflected power is $\Gamma^2 \approx 11.1\%$ of the incident power.

**Example 11: ACR Calculation**

At 100 MHz, a cable has NEXT of 35 dB and attenuation of 20 dB.

$$ACR = 35 - 20 = 15\ \text{dB}$$

**Example 12: Free-Space Wireless Link**

A 2.4 GHz link has $P_{tx} = 20\ \text{dBm}$, antenna gains of 5 dBi at each end, a distance of 200 m, and 2 dB of cable and connector loss in total.

$$FSPL = 20\log_{10}(0.2) + 20\log_{10}(2400) + 32.44 = -13.98 + 67.60 + 32.44 \approx 86.06\ \text{dB}$$



$$P_{rx} = 20 + 5 + 5 - 86.06 - 2 \approx -58.06\ \text{dBm}$$

If the receiver sensitivity is −85 dBm, the free-space margin is about 27 dB, which can be reduced by obstructions and fading in an industrial plant.

### Code Example: dB Utilities and Link Budgets

```python
import math

def ratio_to_db_power(ratio):
    return 10 * math.log10(ratio)

def ratio_to_db_voltage(ratio):
    return 20 * math.log10(ratio)

def db_to_ratio_power(db):
    return 10 ** (db / 10)

def db_to_ratio_voltage(db):
    return 10 ** (db / 20)

def mw_to_dbm(mw):
    return 10 * math.log10(mw)

def dbm_to_mw(dbm):
    return 10 ** (dbm / 10)

def combine_incoherent_dbm(*levels_dbm):
    total_mw = sum(dbm_to_mw(l) for l in levels_dbm)
    return mw_to_dbm(total_mw)

def return_loss_db(z_load, z0):
    gamma = abs((z_load - z0) / (z_load + z0))
    return float("inf") if gamma == 0 else -20 * math.log10(gamma)

def fspl_db(d_km, f_mhz):
    return 20 * math.log10(d_km) + 20 * math.log10(f_mhz) + 32.44

def thermal_noise_dbm(bandwidth_hz, nf_db=0.0):
    return -174 + 10 * math.log10(bandwidth_hz) + nf_db

# 1. Basic gains
print(f"Power gain (50 mW -> 5 W): {ratio_to_db_power(5 / 0.05):.2f} dB")
print(f"Voltage gain (10 mV -> 2 V): {ratio_to_db_voltage(2 / 0.010):.2f} dB")

# 2. 26 dB attenuator
print(f"26 dB -> voltage ratio {db_to_ratio_voltage(-26):.4f}, power ratio {db_to_ratio_power(-26):.5f}")

# 3. dBm conversions and incoherent combining
print(f"20 mW = {mw_to_dbm(20):.2f} dBm")
print(f"+3 dBm and +6 dBm combined = {combine_incoherent_dbm(3, 6):.2f} dBm")

# 4. Fiber link budget
ptx, alpha, length_km = -15.0, 3.5, 0.5
conn_loss, n_conn, sens = 0.5, 2, -30.0
prx = ptx - alpha * length_km - n_conn * conn_loss
print(f"Fiber link: Prx = {prx:.2f} dBm, margin = {prx - sens:.2f} dB")

# 5. Return loss and noise floor
print(f"Return loss (60 ohm on 120 ohm line) = {return_loss_db(60, 120):.2f} dB")
print(f"Noise floor, 10 MHz, NF 6 dB = {thermal_noise_dbm(10e6, 6):.1f} dBm")

# 6. Wireless link
loss = fspl_db(0.2, 2400)
prx_w = 20 + 5 + 5 - loss - 2
print(f"FSPL (200 m, 2.4 GHz) = {loss:.2f} dB, Prx = {prx_w:.2f} dBm")
```

**Output**

```text
Power gain (50 mW -> 5 W): 20.00 dB
Voltage gain (10 mV -> 2 V): 46.02 dB
26 dB -> voltage ratio 0.0501, power ratio 0.00251
20 mW = 13.01 dBm
+3 dBm and +6 dBm combined = 7.76 dBm
Fiber link: Prx = -17.75 dBm, margin = 12.25 dB
Return loss (60 ohm on 120 ohm line) = 9.54 dB
Noise floor, 10 MHz, NF 6 dB = -98.0 dBm
FSPL (200 m, 2.4 GHz) = 86.06 dB, Prx = -58.06 dBm
```

### Measurement Practice

| Measurement | Instrument | Notes |
| --- | --- | --- |
| Optical power (dBm) | Optical power meter with calibrated wavelength setting | Set the meter to the same wavelength as the source |
| Fiber end-to-end loss | Light source and power meter (OLTS) | Take a reference measurement first, then measure the link |
| Fiber event location and loss | OTDR | Locates splices, connectors, and breaks, and can misreport loss at short events because of dead zones |
| Copper cable attenuation, NEXT, return loss | Cable certifier or vector network analyzer | Tests are performed against a defined standard limit line |
| RF power and spectrum | Spectrum analyzer, power meter | Verify attenuator settings and input overload limits |
| Signal level and gain | Oscilloscope, RMS voltmeter, signal analyzer | Verify the instrument bandwidth, input impedance, and probe attenuation |
| Wireless link quality | RSSI and SNR readings from radios, site survey tools | RSSI units and scale vary by vendor |

Results vary with calibration, connector cleanliness, bandwidth settings, and temperature.

### Common Pitfalls

- **Confusing 10 log and 20 log:** use $10\log_{10}$ for power ratios and $20\log_{10}$ for voltage or current ratios across equal impedances.
- **Adding absolute levels:** two dBm values cannot simply be added. Convert to mW first, unless the quantity is a gain or loss in dB.
- **Sign confusion:** attenuation of 10 dB equals a gain of −10 dB. Datasheets differ on convention, especially for return loss and crosstalk.
- **Ignoring impedance in voltage dB:** a voltage ratio equals a power ratio in dB only for equal source and load impedances.
- **Mixing wavelengths or reference units:** fiber loss at 850 nm differs from loss at 1300 nm, and dBm references to 1 mW, not 1 W.
- **Treating cable attenuation as flat:** copper attenuation grows with frequency, so loss at the Nyquist frequency governs high-speed performance.
- **Neglecting receiver overload:** an excessively strong optical or RF signal can saturate a receiver just as a weak one can starve it.
- **Forgetting margin:** link budgets without margin for aging, temperature, contamination, and repairs risk early failure.
- **Confusing dBi and dBd:** the two differ by about 2.15 dB.
- **Mixing "better" directions:** for insertion loss, lower dB is better, and for return loss and NEXT, higher dB is better.

Actual behavior varies by component, standard edition, and installation. Consult the relevant standard and device datasheet.

**Key Points**

- The decibel is a logarithmic ratio: $10\log_{10}(P_2/P_1)$ for power and $20\log_{10}(V_2/V_1)$ for voltage or current at equal impedance.
- +3 dB is approximately double the power, +6 dB is approximately double the voltage, and +10 dB is ten times the power.
- Gains and losses of cascaded stages add in dB, which simplifies link and system budgets.
- Suffixes such as dBm, dBV, dB$\mu$V, dBc, and dBi identify absolute references. Add a dB gain to an absolute level to get an absolute level, and subtract two absolute levels to get a ratio.
- Copper cable attenuation rises with frequency, approximately as $k_1\sqrt{f} + k_2f$, and scales linearly with length. Fiber attenuation is quoted in dB/km at a specific wavelength.
- Return loss $RL = -20\log_{10}|\Gamma|$ is better when higher, and mismatch affects signal integrity more than power delivery.
- SNR, thermal noise floor ($-174\ \text{dBm/Hz}$ at 290 K), ACR, and link margin determine whether a receiver can recover the signal.
- Optical and radio link budgets are sums of dB terms. The result must exceed the receiver sensitivity by the required margin and remain below its overload level.

**Conclusion**

Decibels give industrial network engineers a single compact language for amplification, attenuation, noise, crosstalk, reflections, and link budgets, across copper, fiber, and wireless media. Mastery of the power-versus-field distinction, absolute reference units, and cascaded-budget arithmetic enables accurate design, specification review, and troubleshooting, from verifying a fieldbus segment to qualifying a fiber backbone or surveying a wireless cell. Always confirm exact limits against the applicable standard, cable or fiber datasheet, and device specification.

**Related Topics**

- Bandwidth, rise time, and maximum data rate versus cable length
- Noise sources, coupling mechanisms, and filtering techniques
- Signal-to-noise ratio, Shannon capacity, and modulation fundamentals
- Transmission line theory, reflections, and TDR measurement
- Industrial Ethernet cabling standards and certification testing
- Optical fiber types, connectors, splicing, and OTDR testing
- Wireless industrial networks: link budget, fading, and site survey
- Shielding effectiveness, grounding, and EMC practices
- Differential signaling and common-mode rejection ratio
- Amplifiers, repeaters, and signal regeneration in industrial networks