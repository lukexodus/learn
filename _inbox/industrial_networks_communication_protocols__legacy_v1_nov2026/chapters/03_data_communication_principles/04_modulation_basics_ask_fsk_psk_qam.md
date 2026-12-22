## Modulation Basics: ASK, FSK, PSK, QAM


### Overview

**Modulation** imprints digital information onto a high-frequency **carrier** by varying one or more of its parameters: amplitude, frequency, or phase. The result is a **passband** signal that can travel over radio, powerline, telephone-grade wire, or the 4–20 mA loop wiring of a process plant.

The four families covered here are:

- **ASK** (Amplitude Shift Keying), including **OOK** (On-Off Keying)
- **FSK** (Frequency Shift Keying), including MSK and GFSK
- **PSK** (Phase Shift Keying), including BPSK, QPSK, OQPSK, and DPSK
- **QAM** (Quadrature Amplitude Modulation), which varies amplitude and phase jointly

Wired fieldbuses such as Modbus RTU, PROFIBUS DP, CAN, and Ethernet are **baseband** systems that use line codes and no carrier. Modulation appears in industrial networks wherever a carrier is needed: HART on 4–20 mA loops, RFID, WirelessHART and ISA100.11a, Bluetooth, Wi-Fi, private cellular, and powerline communication.

This reference covers:

- Carrier, I/Q representation, symbols, constellations, and the bit-rate/symbol-rate relationship
- Energy-per-bit, Eb/N0, bandwidth, spectral efficiency, and the Shannon limit
- Detailed treatment of ASK/OOK, FSK/MSK/GFSK, PSK/DPSK/OQPSK, and QAM
- Bit-error-rate formulas and approximate required signal-to-noise ratios
- Impairments, error vector magnitude (EVM), and troubleshooting
- Industrial technologies mapped to their modulation schemes
- Python examples for constellation metrics, symbol slicing, EVM, FSK parameters, and BER

---

### Why Modulation Is Used

| Reason | Explanation |
| --- | --- |
| **Bandpass channels** | Radio links, transformer-coupled lines, and loop wiring pass only a band of frequencies, not DC or arbitrary baseband pulses. |
| **Coexistence with other signals** | HART places 1200 Hz and 2200 Hz tones on a 4–20 mA loop without disturbing the slowly varying analog current. |
| **Frequency-division multiplexing** | Different carriers let many links share one medium (ISM channels, powerline bands, cable TV). |
| **Antenna and propagation** | Efficient radiation requires antenna dimensions comparable to the wavelength, which favors high carrier frequencies. |
| **Regulation** | Spectrum rules (ETSI, FCC) define allowed bands, power, and emission masks, so signals must be placed at specific frequencies. |
| **Performance trade-offs** | The choice among amplitude, frequency, and phase sets power efficiency, noise robustness, and bandwidth use. |

---

### Core Concepts

#### Carrier and Its Degrees of Freedom

A sinusoidal carrier has three parameters that can carry information:

$$s(t)=A\cos\left(2\pi f_c t+\phi\right)$$

| Modulation | Parameter varied | Information carried by |
| --- | --- | --- |
| ASK | Amplitude $A$ | Envelope level |
| FSK | Frequency $f$ | Tone selected |
| PSK | Phase $\phi$ | Phase angle |
| QAM | $A$ and $\phi$ together | Position in the I/Q plane |

#### I/Q Representation

Any narrowband modulated signal can be written as a sum of two carriers in quadrature (90° apart):

$$s(t)=I(t)\cos\left(2\pi f_c t\right)-Q(t)\sin\left(2\pi f_c t\right)$$

where $I=A\cos\phi$ is the **in-phase** component and $Q=A\sin\phi$ is the **quadrature** component. The **complex envelope** is $x(t)=I(t)+jQ(t)$, so $s(t)=\mathrm{Re}\left\{x(t)e^{j2\pi f_c t}\right\}$. This view turns modulation into the choice of a point $(I,Q)$ per symbol, and it is how modern radios are built.

#### Symbols, Bit Rate, and Constellations

A **symbol** is one distinct state of the signal held for a **symbol period** $T_s$. The **symbol rate** is $R_s=1/T_s$ (unit: baud). If the modulator has $M$ distinct symbols, each carries $\log_2 M$ bits:

$$R_b=R_s\log_2 M$$

A **constellation diagram** plots each allowed symbol as a point in the I/Q plane. Distance from the origin is amplitude, and angle is phase. The closer two points are, the easier noise can push one into the other's decision region.

**Gray coding** assigns bit patterns so that neighboring constellation points differ in exactly one bit. A symbol error to a neighbor then causes only one bit error, so $P_b\approx P_s/\log_2 M$ at high SNR.

#### Energy, Noise, and Eb/N0

- $E_s$ is the average energy per symbol and $E_b=E_s/\log_2 M$ is the average energy per bit.
- $N_0$ is the one-sided noise power spectral density in W/Hz. For thermal noise, $N_0=kT$, about $-174$ dBm/Hz at 290 K.
- $E_b/N_0$ is the standard, bandwidth-independent figure of merit for comparing modulations at equal power per bit.

If the receiver noise bandwidth equals the symbol rate (ideal Nyquist filtering), then $E_s/N_0=\mathrm{SNR}$ and:

$$\frac{E_b}{N_0}=\frac{\mathrm{SNR}}{\log_2 M}$$

The **Q-function** gives the tail probability of a unit Gaussian and appears in nearly all BER formulas:

$$Q(x)=\frac{1}{\sqrt{2\pi}}\int_x^{\infty}e^{-u^2/2}\,du=\tfrac12\,\mathrm{erfc}\!\left(\frac{x}{\sqrt2}\right)$$

#### Bandwidth and Spectral Efficiency

With rectangular symbol pulses, ASK and PSK spectra follow $\mathrm{sinc}^2$ envelopes centered on the carrier. For BPSK with amplitude $A$ the two-sided power spectral density is:

$$S(f)=\frac{A^2T_b}{4}\left[\mathrm{sinc}^2\!\left((f-f_c)T_b\right)+\mathrm{sinc}^2\!\left((f+f_c)T_b\right)\right]$$

The main lobe is $2R_s$ wide (null to null). Practical systems use a **raised-cosine** (Nyquist) pulse with **roll-off factor** $\alpha$ between 0 and 1, which removes intersymbol interference at the sampling instants. A matched pair of root-raised-cosine filters at transmitter and receiver implements this. Occupied passband bandwidth and **spectral efficiency** become:

$$B=R_s(1+\alpha),\qquad \eta=\frac{R_b}{B}=\frac{\log_2 M}{1+\alpha}\ \text{bit/s/Hz}$$

The **Shannon capacity** bounds any scheme on an additive white Gaussian noise (AWGN) channel:

$$C=B\log_2\left(1+\mathrm{SNR}\right),\qquad \frac{E_b}{N_0}\ge\frac{2^{\eta}-1}{\eta}$$

**Example**

A 16-QAM link with $\alpha=0.25$ has $\eta=4/1.25=3.2$ bit/s/Hz. The Shannon minimum is $(2^{3.2}-1)/3.2\approx2.56$, or about 4.1 dB. Uncoded 16-QAM at a bit error rate of $10^{-5}$ needs about 13.4 dB, so roughly 9 dB of gap remains for error-correcting codes to close.

#### The Modulation Chain

```mermaid
flowchart LR
    A["Bits"] --> B["Symbol mapper: Gray code"]
    B --> C["I and Q symbol streams"]
    C --> D["Pulse-shaping filter: root raised cosine"]
    D --> E["I/Q modulator: I cos, minus Q sin"]
    E --> F["Upconversion and power amplifier"]
    F --> G["Channel: noise, fading, interference"]
    G --> H["LNA, filter, AGC"]
    H --> I["I/Q demodulator: downconversion"]
    I --> J["Matched filter"]
    J --> K["Timing recovery, carrier recovery, equalizer"]
    K --> L["Slicer: decision regions"]
    L --> M["Demapper"]
    M --> N["Bits"]
```

---

### Waveform Comparison

The diagram shows binary ASK (OOK), binary FSK, and BPSK for the data `10110`. The carrier frequencies are drawn low for legibility.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 345" width="760" height="345" role="img" font-family="monospace" font-size="12">
<title>Binary ASK, FSK, and PSK Waveforms for Data 10110 (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Binary ASK, FSK, and PSK Waveforms for Data 10110 (svg_diagram)</text>
<text x="10" y="52" fill="currentColor">Data</text>
<g text-anchor="middle" fill="currentColor" font-size="14">
<text x="140" y="52">1</text>
<text x="260" y="52">0</text>
<text x="380" y="52">1</text>
<text x="500" y="52">1</text>
<text x="620" y="52">0</text>
</g>
<g stroke="currentColor" stroke-opacity="0.25" stroke-dasharray="4 4" stroke-width="1">
<line x1="80" y1="62" x2="80" y2="322" />
<line x1="200" y1="62" x2="200" y2="322" />
<line x1="320" y1="62" x2="320" y2="322" />
<line x1="440" y1="62" x2="440" y2="322" />
<line x1="560" y1="62" x2="560" y2="322" />
<line x1="680" y1="62" x2="680" y2="322" />
</g>
<g stroke="currentColor" stroke-opacity="0.2" stroke-width="1">
<line x1="80" y1="110" x2="680" y2="110" />
<line x1="80" y1="200" x2="680" y2="200" />
<line x1="80" y1="290" x2="680" y2="290" />
</g>
<g fill="currentColor">
<text x="84" y="78">ASK (OOK): carrier ON for 1, OFF for 0</text>
<text x="84" y="168">FSK: high tone for 1, low tone for 0 (phase-continuous)</text>
<text x="84" y="258">BPSK: phase 0 deg for 1, 180 deg for 0</text>
</g>
<g fill="none" stroke="currentColor" stroke-width="2">
<path d="M80 110 Q90 66 100 110 T120 110 T140 110 T160 110 T180 110 T200 110 H320 Q330 66 340 110 T360 110 T380 110 T400 110 T420 110 T440 110 T460 110 T480 110 T500 110 T520 110 T540 110 T560 110 H680" />
<path d="M80 200 Q87.5 156 95 200 T110 200 T125 200 T140 200 T155 200 T170 200 T185 200 T200 200 Q215 156 230 200 T260 200 T290 200 T320 200 Q327.5 156 335 200 T350 200 T365 200 T380 200 T395 200 T410 200 T425 200 T440 200 Q447.5 156 455 200 T470 200 T485 200 T500 200 T515 200 T530 200 T545 200 T560 200 Q575 156 590 200 T620 200 T650 200 T680 200" />
<path d="M80 290 Q90 246 100 290 T120 290 T140 290 T160 290 T180 290 T200 290 Q210 334 220 290 T240 290 T260 290 T280 290 T300 290 T320 290 Q330 246 340 290 T360 290 T380 290 T400 290 T420 290 T440 290 Q450 246 460 290 T480 290 T500 290 T520 290 T540 290 T560 290 Q570 334 580 290 T600 290 T620 290 T640 290 T660 290 T680 290" />
</g>
<text x="10" y="338" font-size="11" fill="currentColor">FSK: 1 = 4 cycles/bit, 0 = 2 cycles/bit. The mapping of bits to phase or tone is a convention.</text>
</svg>

---

### ASK and OOK

#### Principle

In **ASK** the carrier amplitude takes one of $M$ values, selected by the data:

$$s_m(t)=A_m\cos\left(2\pi f_c t\right),\quad 0\le t<T_s$$

**OOK** is binary ASK with $A_0=0$ and $A_1=A$: the carrier is on for a 1 and off for a 0. The **modulation index** of partial ASK is:

$$m_a=\frac{A_{max}-A_{min}}{A_{max}+A_{min}}$$

so OOK is 100% modulation. Values such as 10% keep a carrier present at all times, which matters when the carrier also powers a passive tag.

Unipolar ASK retains a carrier component. **Bipolar M-PAM** (levels $\pm d,\pm3d,\dots$ with suppressed carrier) is the one-dimensional building block of QAM.

#### Performance

For $M$-level bipolar ASK/PAM with average symbol energy $E_s$:

$$P_s=\frac{2(M-1)}{M}\,Q\!\left(\sqrt{\frac{6E_s}{(M^2-1)N_0}}\right)$$

For equiprobable OOK with coherent detection and average energy $E_b$ per bit:

$$P_b=Q\!\left(\sqrt{\frac{E_b}{N_0}}\right)$$

This is 3 dB worse than BPSK because OOK's two symbols are closer together at equal average energy. Noncoherent envelope detection avoids carrier recovery at the cost of additional SNR, and its decision threshold must track signal level.

#### Characteristics

| Aspect | ASK/OOK |
| --- | --- |
| Receiver | Envelope detector (diode and low-pass filter) or coherent mixer |
| Complexity | Lowest of all four families |
| Noise and fading sensitivity | High, because information sits in amplitude |
| Power efficiency | Poor. The transmitter idles during 0s, but amplitude noise reaches the decision directly. |
| Bandwidth | $2R_s$ null to null with rectangular pulses |
| Envelope | Not constant, so a linear power amplifier is needed for multi-level ASK |

#### Industrial Use

- **HF RFID/NFC** (ISO/IEC 14443): the reader sends 100% ASK (Type A, 106 kbit/s with modified Miller coding) or about 10% ASK (Type B). The tag answers by **load modulation**, varying the load on the reader's field.
- **LF RFID (125 kHz)**: tag families use ASK, FSK, or PSK backscatter depending on the product.
- **Sub-GHz OOK sensors and remotes**: very low cost, narrowband, short range.
- **Optical links**: on-off intensity modulation is baseband OOK applied to a light source.

---

### FSK, MSK, and GFSK

#### Principle

**FSK** conveys data in the instantaneous frequency. In binary FSK the **mark** frequency $f_1$ represents a 1 and the **space** frequency $f_0$ a 0. The **peak deviation** is $\Delta f=|f_1-f_0|/2$ around the center frequency, and the **modulation index** is:

$$h=\frac{|f_1-f_0|}{R_b}=2\Delta f\,T_b$$

**Continuous-phase FSK (CPFSK)** keeps the phase continuous at symbol boundaries:

$$s(t)=A\cos\left(2\pi f_c t+\theta(t)\right),\qquad \theta(t)=2\pi\Delta f\int_{-\infty}^{t}a(\tau)\,d\tau,\quad a(t)\in\{\pm1\}$$

The phase moves $\pm\pi h$ over each bit. Continuous phase avoids abrupt jumps that would splatter energy into adjacent channels.

| Index $h$ | Name or property |
| --- | --- |
| 0.5 | **MSK** (minimum shift keying): the smallest spacing that gives orthogonal tones under coherent detection |
| 1 | Minimum spacing for orthogonal tones under noncoherent detection |
| 0.28 to 0.35 | Classic Bluetooth basic-rate GFSK (nominal 0.32) |
| About 0.5 | Bluetooth LE GFSK (specification allows a range around 0.5) |

**GFSK/GMSK** passes the data through a **Gaussian filter** of bandwidth-time product $BT$ before frequency modulation, narrowing the spectrum at the cost of controlled intersymbol interference. Typical values are $BT=0.5$ (Bluetooth) and $BT=0.3$ (GSM GMSK).

#### Demodulation

- **Frequency discriminator** or delay-line detector: converts frequency to voltage. It is simple and widely used in low-cost chips.
- **Noncoherent matched filters**: two bandpass filters, one per tone, followed by envelope detectors and a comparator. Carrier phase is not needed.
- **Coherent detection**: uses carrier phase and gives a 3 dB advantage over noncoherent orthogonal detection at moderate to high SNR.

#### Performance

$$P_b^{\text{coherent, orthogonal}}=Q\!\left(\sqrt{\frac{E_b}{N_0}}\right),\qquad P_b^{\text{noncoherent}}=\frac12e^{-E_b/(2N_0)}$$

The coherent form assumes per-bit detection of orthogonal tones. The noncoherent form assumes tone spacing $h\ge1$.

#### Bandwidth

Carson's rule gives a rough estimate. With the highest baseband frequency taken as $f_m\approx R_b/2$:

$$B\approx 2\left(\Delta f+f_m\right)=2\Delta f+R_b$$

MSK's main lobe is about $1.5R_b$ wide (null to null), narrower than BPSK's $2R_b$. FSK's bandwidth depends on $h$, so it can be traded against noise performance.

#### Worked Case: HART

HART superimposes a **Bell 202**-style FSK signal on the 4–20 mA loop current:

| Parameter | Value |
| --- | --- |
| Logic 1 (mark) | 1200 Hz |
| Logic 0 (space) | 2200 Hz |
| Data rate | 1200 bit/s |
| Phase | Continuous |
| Signal amplitude | Nominally about ±0.5 mA on the loop current |
| Index | $h=(2200-1200)/1200\approx0.83$ |

Because the FSK waveform averages to zero, the 4–20 mA DC value that encodes the process variable is unaffected. The analog receiver's filtering rejects the 1.2–2.2 kHz tones. Nominal amplitudes and timing come from the HART physical-layer specification, so confirm them against the current Field Communication Group documents.

#### Characteristics and Use

| Aspect | FSK |
| --- | --- |
| Envelope | Constant (CPFSK, MSK, GFSK), so efficient nonlinear power amplifiers can be used |
| Receiver | Simple, tolerant of carrier phase and amplitude errors |
| Robustness | Good against amplitude fading and impulsive amplitude noise |
| Spectral efficiency | Low to moderate. Binary FSK usually offers well under 1 bit/s/Hz. |
| Typical uses | HART, Bluetooth, wireless M-Bus and other sub-GHz sensor networks, IEEE 802.15.4g FSK PHY, spread-FSK powerline metering |

---

### PSK, DPSK, and Offset Variants

#### Principle

In **PSK** the carrier phase takes one of $M$ equally spaced values:

$$s_m(t)=A\cos\left(2\pi f_c t+\phi_m\right),\qquad \phi_m=\frac{2\pi(m-1)}{M}+\phi_0$$

The envelope is nominally constant (before pulse shaping). All symbols have equal energy, and the minimum distance between neighbors is $d_{min}=2\sqrt{E_s}\sin(\pi/M)$.

#### BPSK

BPSK uses two phases 180° apart: $s(t)=\pm A\cos(2\pi f_c t)$. It is the most noise-robust of the common schemes and is the baseline for comparisons.

$$P_b=Q\!\left(\sqrt{\frac{2E_b}{N_0}}\right)$$

#### QPSK

QPSK uses four phases and carries 2 bits per symbol. It is two independent BPSK signals on the I and Q carriers:

$$s(t)=\frac{A}{\sqrt2}\left[a_I\cos\left(2\pi f_c t\right)-a_Q\sin\left(2\pi f_c t\right)\right],\quad a_I,a_Q\in\{\pm1\}$$

With Gray mapping, bit error rate equals BPSK's $Q(\sqrt{2E_b/N_0})$ at half the bandwidth for the same bit rate. A common Gray assignment (first bit selects I sign, second bit selects Q sign):

| Bits | $(a_I,a_Q)$ | Phase |
| --- | --- | --- |
| 11 | (+1, +1) | 45° |
| 01 | (−1, +1) | 135° |
| 00 | (−1, −1) | 225° |
| 10 | (+1, −1) | 315° |

#### Higher-Order PSK

For $M\ge4$ with Gray coding, at high SNR:

$$P_s\approx 2Q\!\left(\sqrt{\frac{2E_s}{N_0}}\sin\frac{\pi}{M}\right),\qquad P_b\approx\frac{P_s}{\log_2 M}$$

Decision regions are wedges with half-angle $\pi/M$, so 8-PSK tolerates only ±22.5° of phase error and 16-PSK only ±11.25°. Beyond 8-PSK, QAM is more power-efficient because it spreads points over an area, not a ring.

#### Offset and Differential Variants

| Variant | Idea | Benefit |
| --- | --- | --- |
| **OQPSK** | The Q stream is delayed by half a symbol ($T_s/2$), so only one of I or Q changes at a time | Phase jumps are limited to ±90°, and the envelope never passes through zero, which reduces spectral regrowth in nonlinear amplifiers |
| **π/4-QPSK** | Alternates between two QPSK constellations rotated by 45° | Maximum phase jump is 135° and the path never crosses the origin |
| **DPSK (DBPSK, DQPSK)** | Data is encoded in the phase change between consecutive symbols | No absolute carrier phase reference is needed |
| **MSK** | Can be viewed as OQPSK with half-sine pulses | Constant envelope and compact spectrum |

#### Carrier Recovery and Phase Ambiguity

Coherent PSK needs a local carrier locked to the received carrier. Typical loops are the **Costas loop** (BPSK, QPSK) or an $M$th-power loop for $M$-PSK. All such loops settle with an $M$-fold phase ambiguity (180° for BPSK, 90° steps for QPSK). Receivers resolve it using a known preamble or **unique word**, or by using differential encoding.

**Differential encoding** sets $d_k=d_{k-1}\oplus b_k$ and maps $d_k=0$ to 0° and $d_k=1$ to 180°. The decoder computes $\hat b_k=d'_k\oplus d'_{k-1}$, so a constant 180° inversion cancels. The reference symbol $d_0$ must also be received:

| $k$ | $b_k$ | $d_k$ | Transmitted phase | Received $d'_k$ after 180° inversion | Decoded $\hat b_k$ |
| --- | --- | --- | --- | --- | --- |
| 0 | none | 0 | 0° | 1 | none |
| 1 | 1 | 1 | 180° | 0 | 1 |
| 2 | 0 | 1 | 180° | 0 | 0 |
| 3 | 1 | 0 | 0° | 1 | 1 |
| 4 | 1 | 1 | 180° | 0 | 1 |
| 5 | 0 | 1 | 180° | 0 | 0 |
| 6 | 0 | 1 | 180° | 0 | 0 |
| 7 | 1 | 0 | 0° | 1 | 1 |

The decoded bits match the input despite the inversion. The price is a small penalty: differential detection of binary PSK is about 0.7 dB worse than coherent BPSK at $10^{-5}$ bit error rate, and DQPSK is roughly 2.3 dB worse than coherent QPSK [Inference: standard approximate figures that vary with the detector].

$$P_b^{\text{DBPSK}}=\frac12 e^{-E_b/N_0}$$

#### Industrial Use

| System | PSK form |
| --- | --- |
| IEEE 802.15.4 at 2.4 GHz (Zigbee, Thread, WirelessHART, ISA100.11a) | O-QPSK with half-sine pulses and direct-sequence spreading. Each 4-bit symbol maps to a 32-chip sequence at 2 Mchip/s, giving 62.5 ksymbol/s and 250 kbit/s. |
| IEEE 802.15.4 original sub-GHz PHYs | BPSK with 15-chip spreading, 20 kbit/s (868 MHz) and 40 kbit/s (915 MHz) |
| Bluetooth EDR | π/4-DQPSK (2 Mbit/s) and 8DPSK (3 Mbit/s) at 1 Msymbol/s |
| Narrowband powerline (PRIME, G3-PLC) | Differential PSK variants on OFDM subcarriers |
| Satellite and GNSS links | BPSK and QPSK |

---

### QAM

#### Principle

**QAM** varies amplitude on both quadrature carriers, so each symbol is a point $(A_I,A_Q)$ on a grid:

$$s(t)=A_I\,g(t)\cos\left(2\pi f_c t\right)-A_Q\,g(t)\sin\left(2\pi f_c t\right)$$

where $g(t)$ is the pulse shape. For **square** $M$-QAM ($M=4,16,64,256,\dots$), each axis uses $\sqrt M$ evenly spaced levels $\pm d,\pm3d,\dots,\pm(\sqrt M-1)d$. Odd numbers of bits per symbol (32-QAM, 128-QAM) use **cross** constellations with the corners removed. QPSK is 4-QAM, and ASK is QAM on one axis only.

For square $M$-QAM:

$$E_s=\frac{2(M-1)}{3}d^2,\qquad d_{min}=2d,\qquad d_{min}^2=\frac{6E_s}{M-1}$$

At fixed average power, adding levels shrinks $d_{min}$. Each doubling of levels per axis (adding 2 bits per symbol) costs about 6 dB in required SNR, roughly 3 dB per extra bit/s/Hz.

#### Performance

With Gray coding and high SNR:

$$P_s\approx4\left(1-\frac{1}{\sqrt M}\right)Q\!\left(\sqrt{\frac{3E_s}{(M-1)N_0}}\right),\qquad P_b\approx\frac{P_s}{\log_2 M}$$

#### Peak-to-Average Power

QAM points have different amplitudes, so the envelope varies. The **peak-to-average power ratio (PAPR)** of the ideal constellation points is:

| $M$ | Bits per symbol | $E_s$ in units of $d^2$ | Peak power | PAPR |
| --- | --- | --- | --- | --- |
| 4 | 2 | 2 | 2 | 0.00 dB |
| 16 | 4 | 10 | 18 | 2.55 dB |
| 64 | 6 | 42 | 98 | 3.68 dB |
| 256 | 8 | 170 | 450 | 4.23 dB |
| 1024 | 10 | 682 | 1922 | 4.50 dB |

Pulse shaping adds further envelope variation, and OFDM waveforms built from many QAM subcarriers have much higher PAPR. Power amplifiers must therefore be backed off or linearized, which reduces efficiency.

#### Sensitivity to Impairments

Higher-order QAM needs:

- High SNR, since points are close together
- Accurate carrier phase and frequency (small phase noise)
- Good I/Q balance and low DC offset
- Linear amplification
- Equalization when multipath causes intersymbol interference

#### QAM in Practice

Modern systems rarely use single-carrier QAM on wide channels. They use **OFDM** (orthogonal frequency-division multiplexing), which splits the channel into many narrow subcarriers, each carrying its own QAM or PSK symbols. **Adaptive modulation and coding** then selects a constellation and code rate per link condition.

| Technology | Constellations used |
| --- | --- |
| Wi-Fi (IEEE 802.11a/g/n) | BPSK, QPSK, 16-QAM, 64-QAM on OFDM subcarriers |
| Wi-Fi 5 (802.11ac) | Adds 256-QAM |
| Wi-Fi 6 (802.11ax) | Adds 1024-QAM |
| Wi-Fi 7 (802.11be) | Adds 4096-QAM |
| Private 4G/5G cellular | QPSK through 256-QAM, with higher orders in later releases [Unverified: depends on release and device category] |
| Cable broadband (DOCSIS) | QAM up to 4096 |
| Broadband powerline (HomePlug, G.hn) | OFDM with high-order QAM [Unverified: maximum order depends on standard and profile] |

---

### Constellation Diagrams

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" font-family="monospace" font-size="11">
<title>Constellation Diagrams: BPSK, QPSK, 8-PSK, and 16-QAM (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Constellation Diagrams: BPSK, QPSK, 8-PSK, and 16-QAM (svg_diagram)</text>
<g fill="currentColor" font-size="13" font-weight="bold" text-anchor="middle">
<text x="95" y="46">BPSK (1 bit/symbol)</text>
<text x="285" y="46">QPSK (2 bits/symbol)</text>
<text x="475" y="46">8-PSK (3 bits/symbol)</text>
<text x="665" y="46">16-QAM (4 bits/symbol)</text>
</g>
<g stroke="currentColor" stroke-opacity="0.4" stroke-width="1">
<line x1="15" y1="140" x2="175" y2="140" />
<line x1="95" y1="62" x2="95" y2="220" />
<line x1="205" y1="140" x2="365" y2="140" />
<line x1="285" y1="62" x2="285" y2="220" />
<line x1="395" y1="140" x2="555" y2="140" />
<line x1="475" y1="62" x2="475" y2="220" />
<line x1="585" y1="140" x2="745" y2="140" />
<line x1="665" y1="62" x2="665" y2="220" />
</g>
<g fill="currentColor" font-size="10" fill-opacity="0.7">
<text x="179" y="144">I</text>
<text x="101" y="66">Q</text>
<text x="369" y="144">I</text>
<text x="291" y="66">Q</text>
<text x="559" y="144">I</text>
<text x="481" y="66">Q</text>
<text x="749" y="144">I</text>
<text x="671" y="66">Q</text>
</g>
<g fill="currentColor">
<circle cx="45" cy="140" r="5" />
<circle cx="145" cy="140" r="5" />
<circle cx="250" cy="105" r="5" />
<circle cx="320" cy="105" r="5" />
<circle cx="250" cy="175" r="5" />
<circle cx="320" cy="175" r="5" />
<circle cx="523" cy="140" r="4" />
<circle cx="508.9" cy="106.1" r="4" />
<circle cx="475" cy="92" r="4" />
<circle cx="441.1" cy="106.1" r="4" />
<circle cx="427" cy="140" r="4" />
<circle cx="441.1" cy="173.9" r="4" />
<circle cx="475" cy="188" r="4" />
<circle cx="508.9" cy="173.9" r="4" />
<circle cx="614" cy="89" r="3" />
<circle cx="614" cy="123" r="3" />
<circle cx="614" cy="157" r="3" />
<circle cx="614" cy="191" r="3" />
<circle cx="648" cy="89" r="3" />
<circle cx="648" cy="123" r="3" />
<circle cx="648" cy="157" r="3" />
<circle cx="648" cy="191" r="3" />
<circle cx="682" cy="89" r="3" />
<circle cx="682" cy="123" r="3" />
<circle cx="682" cy="157" r="3" />
<circle cx="682" cy="191" r="3" />
<circle cx="716" cy="89" r="3" />
<circle cx="716" cy="123" r="3" />
<circle cx="716" cy="157" r="3" />
<circle cx="716" cy="191" r="3" />
</g>
<g fill="currentColor" text-anchor="middle">
<text x="45" y="128">0</text>
<text x="145" y="128">1</text>
<text x="250" y="95">01</text>
<text x="320" y="95">11</text>
<text x="250" y="193">00</text>
<text x="320" y="193">10</text>
<text x="539" y="135">000</text>
<text x="523" y="94">001</text>
<text x="475" y="78">011</text>
<text x="427" y="94">010</text>
<text x="411" y="135">110</text>
<text x="427" y="192">111</text>
<text x="475" y="204">101</text>
<text x="523" y="192">100</text>
</g>
<g fill="currentColor" text-anchor="middle" font-size="8">
<text x="614" y="78">0010</text>
<text x="614" y="112">0011</text>
<text x="614" y="146">0001</text>
<text x="614" y="180">0000</text>
<text x="648" y="78">0110</text>
<text x="648" y="112">0111</text>
<text x="648" y="146">0101</text>
<text x="648" y="180">0100</text>
<text x="682" y="78">1110</text>
<text x="682" y="112">1111</text>
<text x="682" y="146">1101</text>
<text x="682" y="180">1100</text>
<text x="716" y="78">1010</text>
<text x="716" y="112">1011</text>
<text x="716" y="146">1001</text>
<text x="716" y="180">1000</text>
</g>
<text x="10" y="254" font-size="11" fill="currentColor">Gray mapping: neighboring points differ by one bit. Bit-to-point assignments are illustrative; each standard defines its own.</text>
</svg>

---

### Comparison of Modulation Schemes

| Scheme | Bits/symbol | Information carried in | Envelope | Typical detection | Spectral efficiency ($\alpha=0.25$) |
| --- | --- | --- | --- | --- | --- |
| OOK/ASK | 1 | Amplitude | Varies (on/off) | Envelope or coherent | 0.8 bit/s/Hz (null-to-null definition differs for rectangular pulses) |
| BFSK | 1 | Frequency | Constant | Discriminator or noncoherent | Depends on $h$, below 1 |
| BPSK | 1 | Phase | Constant (before shaping) | Coherent or differential | 0.8 |
| QPSK | 2 | Phase | Constant (before shaping) | Coherent or differential | 1.6 |
| 8-PSK | 3 | Phase | Constant (before shaping) | Coherent | 2.4 |
| 16-QAM | 4 | Amplitude and phase | Varies | Coherent | 3.2 |
| 64-QAM | 6 | Amplitude and phase | Varies | Coherent with equalizer | 4.8 |
| 256-QAM | 8 | Amplitude and phase | Varies | Coherent with equalizer | 6.4 |
| 1024-QAM | 10 | Amplitude and phase | Varies | Coherent with strong equalizer | 8.0 |

Spectral efficiency here is $\log_2 M/(1+\alpha)$ with $\alpha=0.25$. Pulse shaping raises envelope variation even for PSK, except for constant-envelope schemes such as MSK, GMSK, and GFSK.

#### Approximate Required Signal-to-Noise Ratio

Values below are for a bit error rate of $10^{-5}$ on an AWGN channel with ideal detection and no error-correcting code. They come from the standard high-SNR expressions given above with Gray coding, so treat them as approximate. The $E_s/N_0$ column equals the SNR for ideal Nyquist filtering.

| Scheme | $E_b/N_0$ (dB) | $E_s/N_0$ (dB) |
| --- | --- | --- |
| Coherent BPSK | 9.6 | 9.6 |
| Coherent QPSK | 9.6 | 12.6 |
| DBPSK | 10.3 | 10.3 |
| Coherent BFSK (orthogonal) | 12.6 | 12.6 |
| Noncoherent BFSK | 13.4 | 13.4 |
| Coherent OOK (average power) | 12.6 | 12.6 |
| 8-PSK | 13.0 | 17.7 |
| 16-QAM | 13.4 | 19.5 |
| 16-PSK | 17.4 | 23.4 |
| 64-QAM | 17.8 | 25.6 |
| 256-QAM | 22.5 | 31.5 |

For comparison, BPSK's bit error rate at $E_b/N_0$ of 0, 2, 4, 6, 8, and 10 dB is approximately $7.9\times10^{-2}$, $3.8\times10^{-2}$, $1.25\times10^{-2}$, $2.4\times10^{-3}$, $1.9\times10^{-4}$, and $3.9\times10^{-6}$.

Two observations follow:

- 16-QAM needs about 4 dB less $E_b/N_0$ than 16-PSK at the same bit rate and bandwidth.
- QPSK is as power-efficient per bit as BPSK but sends twice the bits per symbol.

#### Worked Sensitivity Estimate

Receiver sensitivity is:

$$P_{sens}=-174\ \text{dBm/Hz}+10\log_{10}B+NF+\mathrm{SNR}_{min}$$

**Example**

Take $B=1$ MHz (1 Msymbol/s with ideal filtering), noise figure $NF=8$ dB, and the uncoded $E_s/N_0$ requirements from the table:

| Modulation | Bit rate | $\mathrm{SNR}_{min}$ | Sensitivity |
| --- | --- | --- | --- |
| QPSK | 2 Mbit/s | 12.6 dB | $-114+8+12.6=-93.4$ dBm |
| 16-QAM | 4 Mbit/s | 19.5 dB | $-114+8+19.5=-86.5$ dBm |

Doubling the bit rate costs about 7 dB of sensitivity. With free-space propagation (inverse-square power law) that is roughly a 2.2× reduction in range. This is the central rate-versus-range trade-off behind adaptive modulation and coding. The calculation ignores error-correcting codes, fading margin, and implementation loss, all of which shift real numbers.

---

### Impairments and Error Vector Magnitude

| Impairment | Effect on constellation | Typical mitigation |
| --- | --- | --- |
| **Thermal noise (AWGN)** | Symbols scatter in a circular cloud | More signal power, narrower bandwidth, coding |
| **Fading and multipath** | Amplitude and phase vary, and intersymbol interference appears | Equalization, OFDM, diversity, channel hopping |
| **Carrier frequency offset** | Constellation rotates continuously | Frequency estimation, carrier-recovery loop |
| **Phase noise** | Points smear along arcs | Low-noise oscillator, pilot tracking |
| **I/Q imbalance** | Constellation distorts into a parallelogram or ellipse | Calibration, digital compensation |
| **DC offset (LO leakage)** | Whole constellation shifts | DC-offset cancellation |
| **Amplifier compression (AM/AM, AM/PM)** | Outer points compress and rotate | Back-off, digital predistortion, constant-envelope schemes |
| **Timing error** | Eye closes and intersymbol interference increases | Timing recovery (e.g., Gardner, early-late) |
| **Interference** | Added structured noise | Filtering, channel selection, spread spectrum |

The **error vector magnitude** quantifies total distortion relative to the ideal constellation:

$$\mathrm{EVM_{rms}}=\sqrt{\frac{\frac1N\sum_{k=1}^{N}\left|r_k-s_k\right|^2}{\frac1N\sum_{k=1}^{N}\left|s_k\right|^2}}$$

where $s_k$ are ideal symbols and $r_k$ are received values. When errors are Gaussian and EVM is normalized to average constellation power, $\mathrm{SNR}\approx1/\mathrm{EVM}^2$. Higher-order constellations demand lower EVM: standards such as IEEE 802.11 specify transmit constellation error limits on the order of −25 dB for 64-QAM and better than −30 dB for 256-QAM and 1024-QAM [Unverified: confirm against the specific amendment and rate].

---

### Industrial Technology Map

| Technology | Modulation | Notes |
| --- | --- | --- |
| HART | Phase-continuous binary FSK (1200/2200 Hz) | 1200 bit/s on 4–20 mA loops |
| LF RFID (125 kHz) | ASK, FSK, or PSK depending on tag family | Passive tag backscatter |
| HF RFID/NFC (ISO 14443, ISO 15693) | ASK reader-to-tag, load modulation tag-to-reader | 13.56 MHz |
| WirelessHART, ISA100.11a, Zigbee (IEEE 802.15.4, 2.4 GHz) | O-QPSK with DSSS | 250 kbit/s, channel hopping |
| IEEE 802.15.4g, Wi-SUN, wireless M-Bus | FSK/GFSK (and OFDM or O-QPSK options in 802.15.4g) | Sub-GHz utility and metering |
| Bluetooth LE and BR | GFSK | 1 or 2 Msymbol/s (LE) |
| Bluetooth EDR | π/4-DQPSK, 8DPSK | 2 and 3 Mbit/s |
| Wi-Fi in plants and warehouses | OFDM with BPSK to 1024-QAM (4096-QAM in 802.11be) | Rate adapts to link quality |
| Private 4G/5G | OFDM with QPSK upward | Scheduled, low-latency options |
| Narrowband powerline (PRIME, G3-PLC) | OFDM with differential PSK variants | Smart metering, grid |
| Fiber optics | On-off keying, PAM4 | Baseband intensity modulation |

---

### Python Examples

#### Square QAM Constellation Metrics

**Example**

```python
import math

def qam_stats(M):
    k = math.isqrt(M)
    levels = [2 * i - (k - 1) for i in range(k)]      # ..., -3, -1, +1, +3, ...
    pts = [(i, q) for i in levels for q in levels]
    es = sum(i * i + q * q for i, q in pts) / M
    peak = max(i * i + q * q for i, q in pts)
    papr_db = 10 * math.log10(peak / es)
    extra_es_db = 10 * math.log10(es / 2.0)           # versus QPSK (Es = 2) at equal d_min
    return es, papr_db, extra_es_db

for M in (4, 16, 64, 256, 1024):
    es, papr, extra = qam_stats(M)
    print(f"M={M}, bits={int(math.log2(M))}, Es={es:.1f}, "
          f"PAPR={papr:.2f} dB, extra Es vs QPSK={extra:.2f} dB")
```

**Output**



```
M=4, bits=2, Es=2.0, PAPR=0.00 dB, extra Es vs QPSK=0.00 dB
M=16, bits=4, Es=10.0, PAPR=2.55 dB, extra Es vs QPSK=6.99 dB
M=64, bits=6, Es=42.0, PAPR=3.68 dB, extra Es vs QPSK=13.22 dB
M=256, bits=8, Es=170.0, PAPR=4.23 dB, extra Es vs QPSK=19.29 dB
M=1024, bits=10, Es=682.0, PAPR=4.50 dB, extra Es vs QPSK=25.33 dB
```

The last column is how much more average symbol energy is needed to keep the same minimum distance between points as QPSK. It matches the earlier formula $E_s=2(M-1)d^2/3$ with $d=1$.

#### 16-QAM Slicing and EVM

**Example**

```python
import math

GRAY = {"00": -3, "01": -1, "11": +1, "10": +3}
INV = {v: k for k, v in GRAY.items()}
LEVELS = sorted(INV)

def nearest(x):
    return min(LEVELS, key=lambda lv: abs(x - lv))

def slice_16qam(i, q):
    li, lq = nearest(i), nearest(q)
    return INV[li] + INV[lq], (li, lq)

received = [(2.6, -3.3), (-0.8, 1.2), (0.4, -1.6)]
err_power, bits_out = 0.0, ""
for i, q in received:
    bits, (li, lq) = slice_16qam(i, q)
    e2 = (i - li) ** 2 + (q - lq) ** 2
    err_power += e2
    bits_out += bits
    print(f"rx=({i:+.1f},{q:+.1f})  ideal=({li:+d},{lq:+d})  bits={bits}  |e|^2={e2:.2f}")

es = 10.0   # average symbol energy of 16-QAM with levels +-1, +-3
evm = math.sqrt(err_power / len(received) / es)
print(f"decoded bits: {bits_out}")
print(f"EVM = {evm * 100:.2f} %  ({20 * math.log10(evm):.2f} dB)")
```

**Output**



```
rx=(+2.6,-3.3)  ideal=(+3,-3)  bits=1000  |e|^2=0.25
rx=(-0.8,+1.2)  ideal=(-1,+1)  bits=0111  |e|^2=0.08
rx=(+0.4,-1.6)  ideal=(+1,-1)  bits=1101  |e|^2=0.72
decoded bits: 100001111101
EVM = 18.71 %  (-14.56 dB)
```

The slicer picks the nearest level on each axis independently, which is optimal for square QAM under equal-variance Gaussian noise. An EVM of −14.56 dB implies an SNR near 14.6 dB, which is too low for reliable uncoded 16-QAM at low error rates.

#### FSK Parameters

**Example**

```python
def fsk_params(f_mark, f_space, bit_rate):
    tone_sep = abs(f_space - f_mark)
    h = tone_sep / bit_rate                 # h = (f1 - f0) * Tb
    f_center = (f_mark + f_space) / 2
    peak_dev = tone_sep / 2
    carson = 2 * peak_dev + bit_rate        # 2 * (peak deviation + Rb/2)
    return h, f_center, peak_dev, carson

cases = [
    ("HART Bell 202", 1200.0, 2200.0, 1200.0),
    ("MSK-like, 100 kbit/s", 125000.0, 75000.0, 100000.0),
]
for name, fm, fs, rb in cases:
    h, fc, dev, bw = fsk_params(fm, fs, rb)
    print(f"{name}: h={h:.3f}, center={fc:.1f} Hz, "
          f"peak deviation={dev:.1f} Hz, Carson B={bw:.1f} Hz")
```

**Output**



```
HART Bell 202: h=0.833, center=1700.0 Hz, peak deviation=500.0 Hz, Carson B=2200.0 Hz
MSK-like, 100 kbit/s: h=0.500, center=100000.0 Hz, peak deviation=25000.0 Hz, Carson B=150000.0 Hz
```

Carson's rule is an estimate. Actual occupied bandwidth depends on pulse shaping and the occupied-bandwidth definition used.

#### Spectral Efficiency Under Raised-Cosine Filtering

**Example**

```python
cases = [
    ("BPSK, 1 Msym/s, alpha=0.25", 1, 1e6, 0.25),
    ("QPSK, 1 Msym/s, alpha=0.25", 2, 1e6, 0.25),
    ("16-QAM, 1 Msym/s, alpha=0.25", 4, 1e6, 0.25),
    ("64-QAM, 1 Msym/s, alpha=0.25", 6, 1e6, 0.25),
]
for name, bits, rs, alpha in cases:
    rb = bits * rs
    bw = rs * (1 + alpha)
    print(f"{name}: Rb={rb / 1e6:.2f} Mbit/s, B={bw / 1e6:.2f} MHz, eta={rb / bw:.2f} bit/s/Hz")
```

**Output**



```
BPSK, 1 Msym/s, alpha=0.25: Rb=1.00 Mbit/s, B=1.25 MHz, eta=0.80 bit/s/Hz
QPSK, 1 Msym/s, alpha=0.25: Rb=2.00 Mbit/s, B=1.25 MHz, eta=1.60 bit/s/Hz
16-QAM, 1 Msym/s, alpha=0.25: Rb=4.00 Mbit/s, B=1.25 MHz, eta=3.20 bit/s/Hz
64-QAM, 1 Msym/s, alpha=0.25: Rb=6.00 Mbit/s, B=1.25 MHz, eta=4.80 bit/s/Hz
```

The bandwidth is fixed by the symbol rate and roll-off, so raising bits per symbol multiplies throughput without widening the channel, at the price of required SNR.

#### Theoretical BER at 10 dB

**Example**

```python
import math

def Q(x):
    return 0.5 * math.erfc(x / math.sqrt(2))

ebn0_db = 10
g = 10 ** (ebn0_db / 10)                 # Eb/N0 as a linear ratio

results = [
    ("BPSK / QPSK (coherent)", Q(math.sqrt(2 * g))),
    ("DBPSK", 0.5 * math.exp(-g)),
    ("BFSK (noncoherent)", 0.5 * math.exp(-g / 2)),
]
for label, ber in results:
    print(f"{label:<22}: {ber:.2e}")
```

**Output**



```
BPSK / QPSK (coherent): 3.87e-06
DBPSK                 : 2.27e-05
BFSK (noncoherent)    : 3.37e-03
```

These are ideal AWGN values. Real receivers add implementation loss from filtering, synchronization, quantization, and oscillator noise.

---

### Selecting a Modulation

```mermaid
flowchart TD
    S["Select a modulation"] --> Q1{"Passive tag or very low-cost transmitter?"}
    Q1 -- Yes --> A1["ASK / OOK"]
    Q1 -- No --> Q2{"Constant envelope or simple nonlinear PA needed?"}
    Q2 -- Yes --> A2["FSK / GFSK / MSK"]
    Q2 -- No --> Q3{"Robustness at low SNR more important than data rate?"}
    Q3 -- Yes --> A3["BPSK / QPSK, often with spreading"]
    Q3 -- No --> Q4{"High SNR available and receiver can track and equalize?"}
    Q4 -- Yes --> A4["QAM, often as OFDM with adaptive modulation"]
    Q4 -- No --> A3
```

**Practical guidance**

1. Start from the channel: available bandwidth, expected SNR range, multipath, and interference.
2. If the standard already fixes the PHY (HART, 802.15.4, Wi-Fi), the job is configuration and verification, not selection.
3. Prefer constant-envelope schemes (FSK, GFSK, MSK, OQPSK) when transmitter power or cost is tight.
4. Use QPSK or BPSK, with spreading or error-correcting codes, for long range or noisy environments.
5. Choose higher-order QAM only when the link has margin and the receiver can handle phase noise, I/Q error, and equalization.
6. Use adaptive modulation and coding so that rate follows link quality, and monitor rate selection as a diagnostic.
7. Check regulatory limits on bandwidth, power, duty cycle, and out-of-band emissions before settling on symbol rate and filter roll-off.

---

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Decoded data fully inverted | PSK carrier-phase ambiguity (180°) or swapped I/Q or polarity | Preamble or unique word, differential encoding, mapping and I/Q conventions |
| Constellation spins continuously | Carrier frequency offset between transmitter and receiver | Frequency correction loop, oscillator accuracy (ppm) |
| Constellation smeared in arcs | Phase noise or timing jitter | Oscillator quality, loop bandwidth |
| Outer QAM points compressed | Power-amplifier saturation or receiver AGC clipping | Reduce drive, increase back-off, check AGC |
| Constellation skewed or elliptical | I/Q gain or phase imbalance | Calibrate, digitally correct |
| Constellation shifted from center | DC offset or local-oscillator leakage | DC removal, calibration |
| HART signal corrupted or missing | Loop resistance outside the allowed range, noise on loop, missing filtering in the analog path | Loop resistance, cable shielding, modem receive level |
| Good link at short range, fails at distance | Higher-order modulation needs more SNR than the link provides | Force a lower MCS, check link budget and noise floor |
| Errors rise with RFID tag distance | Weak reader field or load modulation depth too small | Field strength, antenna tuning, tag orientation |
| High-order QAM works in lab but not in plant | Multipath from metal, interference in the ISM band | Equalizer state, channel scan, switch to lower order or another channel |

**Common mistakes**

- Calling modulation order "baud" or mixing symbol rate and bit rate. $R_b=R_s\log_2 M$ only without added coding redundancy.
- Comparing modulations at equal SNR instead of equal $E_b/N_0$ when the bit rates differ.
- Assuming noncoherent FSK and coherent PSK need the same signal level for the same BER.
- Ignoring amplifier linearity when moving from PSK or FSK to QAM.
- Forgetting that bandwidth depends on pulse shaping, not just on modulation type.
- Treating the BER formulas as achievable in practice: they assume ideal synchronization and AWGN.

Behavior varies by implementation, standard revision, and channel conditions. Verify parameters against the relevant PHY specification and device datasheets.

---

**Key Points**

- Modulation maps bits onto a carrier's amplitude (ASK), frequency (FSK), phase (PSK), or amplitude and phase jointly (QAM). The I/Q representation unifies them as points $(I,Q)$.
- $R_b=R_s\log_2 M$. Symbol rate sets bandwidth ($B=R_s(1+\alpha)$ with raised-cosine filtering), and bits per symbol set spectral efficiency.
- $E_b/N_0$ is the fair comparison metric. Coherent BPSK and QPSK need about 9.6 dB for $10^{-5}$ BER, and each added bit per symbol costs roughly 3 dB.
- ASK/OOK is the simplest and the most noise-sensitive. It dominates passive RFID and low-cost links.
- FSK has a constant envelope and tolerates simple receivers. HART uses phase-continuous 1200/2200 Hz FSK at 1200 bit/s, and Bluetooth uses GFSK. Index $h=0.5$ is MSK.
- PSK carries data in phase. QPSK doubles BPSK's rate at the same $E_b/N_0$, and 8-PSK and above are power-inefficient compared with QAM. Differential encoding removes the carrier-phase ambiguity at a small SNR cost.
- IEEE 802.15.4 at 2.4 GHz (WirelessHART, ISA100.11a, Zigbee) uses O-QPSK with spreading for 250 kbit/s.
- QAM packs more bits per symbol by using a grid of points. Square $M$-QAM has $E_s=2(M-1)d^2/3$, PAPR growing to about 4.5 dB at 1024-QAM, and a strong dependence on SNR, linearity, and phase noise.
- Real systems combine OFDM, adaptive modulation and coding, equalization, and error-correcting codes, and verify link health with EVM and constellation inspection.

**Conclusion**

ASK, FSK, PSK, and QAM are points on a single design trade-off between simplicity, power efficiency, bandwidth efficiency, and sensitivity to channel impairments. ASK and FSK suit cheap, robust, narrowband links such as RFID tags and HART loops. PSK offers the best noise performance per bit at low orders, and QAM raises throughput when the channel provides enough SNR and the receiver can handle tighter tolerances. Industrial engineers rarely design these modulators from scratch. The practical skills are recognizing which scheme a standard specifies, understanding why it was chosen, estimating link margin from $E_b/N_0$ and bandwidth, and reading constellations and EVM when links misbehave.

**Related Topics**

- Pulse shaping, Nyquist criterion, raised-cosine and Gaussian filters, and eye diagrams
- Orthogonal frequency-division multiplexing (OFDM) and subcarrier allocation
- Spread-spectrum techniques: DSSS, FHSS, chirp spread spectrum (LoRa)
- Error-correcting codes: convolutional, LDPC, turbo, Reed-Solomon, and coding gain
- Adaptive modulation and coding, link adaptation, and rate-selection algorithms
- Carrier and timing recovery loops: PLLs, Costas loop, Gardner detector
- Channel models: AWGN, Rayleigh and Rician fading, delay spread, Doppler
- Radio link budgets, noise figure, receiver sensitivity, and interference margins
- HART physical layer: loop requirements, modem design, and multidrop operation
- IEEE 802.15.4 PHY options and WirelessHART TSCH channel hopping
- Industrial Wi-Fi and private 5G: coverage, roaming, and coexistence
- Powerline communication standards: PRIME, G3-PLC, HomePlug, G.hn
- RFID and NFC air-interface standards: ISO 14443, ISO 15693, EPC Gen2
- Test equipment: vector signal analyzers, spectrum analyzers, and constellation and EVM measurement