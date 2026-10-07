## Encoding and Modulation Techniques


Digital data must be converted into physical signals before it can travel across a medium such as copper, fiber, or radio. **Encoding** (line coding) maps bits to voltage, current, or light levels for **baseband** transmission, where the signal occupies frequencies starting near zero. **Modulation** varies the properties of a high-frequency **carrier** wave (amplitude, frequency, or phase) to carry information in **passband** transmission, as used in radio, cable, and long-distance links. Industrial networks use both: line codes on RS-485, CAN, and Ethernet, and modulation in HART, WirelessHART, Wi-Fi, and cellular links.

### Foundational Concepts

**Key Points**

- **Bit rate** ($R_b$) is the number of bits transmitted per second (bit/s).
- **Baud rate** (symbol rate, $R_s$) is the number of signal changes (symbols) per second. Bit rate and baud rate are related by the number of bits carried per symbol:

$$R_b = R_s \log_2 M$$

where $M$ is the number of distinct symbol levels (or states).

- **Bandwidth** is the range of frequencies a signal occupies or a channel passes.
- **Spectral efficiency** is the bit rate achieved per unit of bandwidth, measured in bit/s/Hz.
- **DC component**: a non-zero average signal level. Transformer-coupled and AC-coupled links cannot pass DC, so codes with a DC bias suffer baseline wander.
- **Synchronization (clock recovery)**: receivers must know where each bit begins and ends. Long runs of identical bits give no transitions, so self-clocking codes embed timing in the signal.
- **Error detection capability**: some codes include rules whose violation reveals a corrupted signal.
- **Nyquist limit**: a noiseless channel of bandwidth $B$ can carry at most $2B$ symbols per second:

$$R_s \le 2B$$

- **Shannon capacity**: a noisy channel with bandwidth $B$ and signal-to-noise ratio $SNR$ (linear, not dB) has a maximum error-free rate:

$$C = B \log_2(1 + SNR)$$

**Example**

A channel of 3 kHz bandwidth with an SNR of 30 dB has $SNR = 10^{30/10} = 1000$:

$$C = 3000 \times \log_2(1001) \approx 3000 \times 9.97 \approx 29{,}900\ \text{bit/s}$$

### Signal Types and the Encoding/Modulation Taxonomy

Data and signals can each be analog or digital, giving four conversion categories.

| Data | Signal | Technique | Example |
| --- | --- | --- | --- |
| Digital | Digital | Line coding (encoding) | NRZ, Manchester, 4B/5B, MLT-3 |
| Digital | Analog | Digital modulation (keying) | ASK, FSK, PSK, QAM |
| Analog | Analog | Analog modulation | AM, FM, PM |
| Analog | Digital | Sampling and quantization | PCM, ADC |

```mermaid
flowchart TD
    A[Information Source] --> B{Data Type}
    B -->|Digital bits| C{Medium Type}
    B -->|Analog signal| D[ADC / PCM sampling]
    D --> C
    C -->|Baseband: wire, fiber| E[Line Coding<br/>NRZ, Manchester, 4B/5B, MLT-3]
    C -->|Passband: radio, carrier| F[Digital Modulation<br/>ASK, FSK, PSK, QAM, OFDM]
    E --> G[Physical Channel]
    F --> G
```

### Line Coding (Baseband Digital Encoding)

#### Unipolar and Polar NRZ

- **Unipolar NRZ**: a 1 is a positive level, a 0 is zero volts. It has a large DC component and no self-clocking.
- **Polar NRZ-L (Non-Return-to-Zero Level)**: a 1 is one polarity, a 0 is the opposite polarity. It has a smaller DC component but suffers from long runs of identical bits.
- **NRZ-I (Non-Return-to-Zero Inverted)**: a 1 causes a transition at the start of the bit, a 0 causes none. Detection of transitions is more robust than detection of absolute levels, but long runs of 0s still lose timing.

NRZ is used in RS-232, RS-485 UART framing, and many serial links, where start/stop bits or bit-stuffing restore synchronization.

#### Return-to-Zero (RZ)

The signal returns to zero mid-bit, providing a transition per bit but requiring twice the bandwidth of NRZ for the same bit rate.

#### Manchester and Differential Manchester

- **Manchester (IEEE 802.3 convention)**: every bit has a mid-bit transition. A **0 is a high-to-low transition** and a **1 is a low-to-high transition** in the IEEE 802.3 convention (the opposite convention, G.E. Thomas, exists; the two are inverses).
- **Differential Manchester**: the mid-bit transition is always present for clocking; the *presence or absence of a transition at the start of the bit* encodes the data (a transition at the start commonly represents 0 in the IEEE 802.5 Token Ring convention).

Manchester is self-clocking with zero DC component, but the signaling rate is twice the bit rate, so it needs twice the bandwidth of NRZ. It was used in 10BASE-T and 10BASE5/10BASE2 Ethernet and appears in some fieldbus physical layers (for example, PROFIBUS PA and FOUNDATION Fieldbus H1 use Manchester-biphase-L at 31.25 kbit/s per IEC 61158-2).

**Example**

Encode the bit sequence `1 0 1 1 0` using IEEE 802.3 Manchester (1 = low-to-high, 0 = high-to-low):



```
Bit:        1     0     1     1     0
Level:     _|‾   ‾|_   _|‾   _|‾   ‾|_
```

Each bit period contains a mid-bit transition, giving the receiver a clock edge every bit.

#### Bipolar Codes (AMI, B8ZS, HDB3)

- **AMI (Alternate Mark Inversion)**: 0 is zero volts; 1s alternate between positive and negative pulses. This eliminates the DC component, and a violation of the alternation rule signals an error. Long runs of zeros still lose timing.
- **B8ZS (Bipolar with 8-Zero Substitution)**: replaces eight consecutive zeros with a defined pattern containing deliberate bipolar violations (North American T1).
- **HDB3 (High-Density Bipolar 3-zeros)**: replaces four consecutive zeros with a substitution pattern (European E1).

#### Block Codes (mB/nB) and Multi-Level Codes

Block codes map groups of $m$ bits to $n$ bits ($n > m$) chosen to guarantee sufficient transitions and DC balance.

| Code | Mapping | Overhead | Used In |
| --- | --- | --- | --- |
| **4B/5B** | 4 data bits to 5-bit code | 25% | 100BASE-TX, 100BASE-FX (followed by NRZI or MLT-3) |
| **8B/10B** | 8 data bits to 10-bit code | 25% | 1000BASE-X (fiber), PCIe 1.x/2.x, SATA |
| **64B/66B** | 64 data bits to 66-bit block | about 3% | 10GBASE-R and faster |

**MLT-3 (Multi-Level Transmit, 3 levels)** cycles through the levels $+1, 0, -1, 0$ and advances to the next level on each 1 bit (no change on a 0). This lowers the fundamental frequency compared with NRZI, reducing electromagnetic emissions on copper. **100BASE-TX** applies 4B/5B, then scrambling is not used in the same form as in 1000BASE-T, followed by MLT-3.

**PAM-5 (5-level Pulse Amplitude Modulation)** is used by **1000BASE-T**, which transmits simultaneously in both directions on all four pairs using echo cancellation, carrying 2 data bits per symbol plus a redundancy level for forward error correction at 125 Mbaud per pair.

**Key Points**

- The 100BASE-TX line rate is 125 Mbaud after 4B/5B expansion of the 100 Mbit/s data rate: $100 \times \frac{5}{4} = 125$ Mbaud.
- 1000BASE-T carries $125\ \text{Mbaud} \times 4\ \text{pairs} \times 2\ \text{bits/symbol} = 1000$ Mbit/s.

#### Line Coding Comparison

| Code | Self-Clocking | DC Component | Bandwidth Need | Error Detection | Typical Industrial Use |
| --- | --- | --- | --- | --- | --- |
| NRZ-L | No | Yes | Low | No | RS-232, RS-485 UART |
| NRZ-I | Partial | Reduced | Low | No | USB, FDDI (with 4B/5B) |
| Manchester | Yes | None | High (2x) | Limited (missing transition) | 10BASE-T, FOUNDATION Fieldbus H1, PROFIBUS PA |
| AMI | Partial | None | Low | Yes (violations) | T1/E1 telephony links |
| 4B/5B + MLT-3 | Yes | Low | Moderate | Yes (invalid code words) | 100BASE-TX |
| 8B/10B | Yes | Balanced | Moderate | Yes | Gigabit fiber, PCIe |

### Digital Modulation (Passband Keying)

Digital modulation alters a carrier $A\cos(2\pi f_c t + \phi)$ by changing amplitude $A$, frequency $f_c$, or phase $\phi$ according to the data.

#### Amplitude Shift Keying (ASK)

$$s(t) = \begin{cases} A\cos(2\pi f_c t) & \text{bit } 1 \\ 0 & \text{bit } 0 \end{cases}$$

The simplest form is **On-Off Keying (OOK)**. ASK is susceptible to noise since noise directly affects amplitude. It is used in simple RFID, remote-control links, and optical links (light on/off).

#### Frequency Shift Keying (FSK)

$$s(t) = \begin{cases} A\cos(2\pi f_1 t) & \text{bit } 1 \\ A\cos(2\pi f_0 t) & \text{bit } 0 \end{cases}$$

FSK is more noise-tolerant than ASK because information is in frequency, not amplitude. **Bell 202 FSK** is used by the **HART protocol**, superimposing a digital signal on the 4-20 mA analog loop: 1200 Hz represents a 1 and 2200 Hz represents a 0 at 1200 bit/s. The signal is phase-continuous and averages to zero, so it does not disturb the analog current measurement. Other FSK users include many sub-GHz radio modules and Modbus-over-radio modems.

#### Phase Shift Keying (PSK)

- **BPSK**: 2 phases (0° and 180°), 1 bit per symbol, robust at low SNR.
- **QPSK**: 4 phases (45°, 135°, 225°, 315°), 2 bits per symbol, twice the spectral efficiency of BPSK.
- **8-PSK and higher**: more bits per symbol at the cost of tighter noise margins.
- **DPSK**: encodes data in the phase *change*, removing the need for an absolute phase reference at the receiver.

**O-QPSK** (Offset QPSK) is used in **IEEE 802.15.4** at 2.4 GHz, the physical layer for ZigBee, WirelessHART, and ISA100.11a, combined with direct-sequence spread spectrum at 250 kbit/s.

#### Quadrature Amplitude Modulation (QAM)

QAM varies both amplitude and phase, placing symbols on a two-dimensional **constellation** diagram.

| Scheme | Symbols ($M$) | Bits/Symbol | Notes |
| --- | --- | --- | --- |
| 16-QAM | 16 | 4 | Moderate SNR needed |
| 64-QAM | 64 | 6 | Common in Wi-Fi, cable |
| 256-QAM | 256 | 8 | High SNR required |
| 1024-QAM | 1024 | 10 | Wi-Fi 6 and later, very high SNR |

Higher-order QAM increases spectral efficiency but requires a higher SNR because constellation points are closer together, making decision errors more likely.

**Example**

A 16-QAM link operating at 1 Msymbol/s carries:

$$R_b = R_s \log_2 M = 1{,}000{,}000 \times \log_2 16 = 4\ \text{Mbit/s}$$

```mermaid
flowchart LR
    A[Digital Bits] --> B[Bit-to-Symbol Mapper]
    B --> C[I and Q Baseband Signals]
    C --> D[Pulse Shaping Filter]
    D --> E[IQ Mixer with Carrier fc]
    E --> F[Power Amplifier]
    F --> G[Antenna / Channel]
    H[Local Oscillator] --> E
```

#### Modulation Comparison

| Scheme | Varies | Noise Robustness | Spectral Efficiency | Industrial Example |
| --- | --- | --- | --- | --- |
| ASK / OOK | Amplitude | Low | Low | Simple RFID, IR remotes |
| FSK | Frequency | Good | Low | HART (Bell 202), sub-GHz radios |
| BPSK | Phase | Very good | Low | Low-rate robust links |
| QPSK / O-QPSK | Phase | Good | Moderate | IEEE 802.15.4 (WirelessHART) |
| QAM (16 to 1024) | Amplitude and phase | Decreases with order | High | Wi-Fi, cable modems, LTE/5G |

### Spread Spectrum and Multicarrier Techniques

**Direct Sequence Spread Spectrum (DSSS)** multiplies the data by a faster pseudo-random chip sequence, spreading the signal over a wider bandwidth. This improves resistance to narrowband interference and lowers the power spectral density. IEEE 802.15.4 uses DSSS at 2.4 GHz.

**Frequency Hopping Spread Spectrum (FHSS)** rapidly changes the carrier frequency according to a pseudo-random sequence known to both ends. It resists interference and multipath fading. **Bluetooth** uses adaptive frequency hopping, and **WirelessHART** uses channel hopping across the 2.4 GHz band on a time-slotted basis (TDMA with channel hopping) with a channel blacklisting capability.

**OFDM (Orthogonal Frequency Division Multiplexing)** divides a high-rate stream across many closely spaced orthogonal subcarriers, each modulated at a low symbol rate (for example, with QPSK or QAM). This is robust against multipath delay spread. OFDM is used by Wi-Fi (IEEE 802.11a/g/n/ac/ax), LTE, 5G NR, and DSL.

### Analog-to-Digital Conversion (PCM)

Analog process variables (temperature, pressure, flow) must be digitized before digital transmission.

1. **Sampling**: measure the signal at regular intervals. The **Nyquist sampling theorem** requires a sampling frequency:

$$f_s \ge 2 f_{max}$$

where $f_{max}$ is the highest frequency component. Sampling below this rate causes **aliasing**, so an anti-aliasing low-pass filter is normally placed before the sampler.

2. **Quantization**: map each sample to one of $2^n$ discrete levels for an $n$-bit converter. The ideal quantization SNR for a full-scale sine wave is approximately:

$$SNR_{dB} \approx 6.02n + 1.76$$

3. **Encoding**: represent each quantized level as a binary word.

**Example**

Digitizing a 4 kHz-bandwidth voice signal with 8-bit samples (standard telephony PCM):

$$f_s = 2 \times 4000 = 8000\ \text{samples/s}, \quad R_b = 8000 \times 8 = 64\ \text{kbit/s}$$

### Analog Modulation

- **AM (Amplitude Modulation)**: message varies carrier amplitude. Simple but noise-sensitive.
- **FM (Frequency Modulation)**: message varies carrier frequency. Better noise immunity at the cost of bandwidth (Carson's rule approximates bandwidth as $B \approx 2(\Delta f + f_m)$).
- **PM (Phase Modulation)**: message varies carrier phase.

Analog modulation is largely superseded by digital techniques in industrial data networks but remains relevant in legacy telemetry and radio systems.

### Application in Industrial Networks

| Network / Standard | Encoding / Modulation | Notes |
| --- | --- | --- |
| RS-232 / RS-485 (UART) | NRZ-L with start/stop bits | Differential signaling on RS-485 |
| CAN | NRZ with bit stuffing | Stuff bit inserted after five identical consecutive bits to guarantee edges |
| PROFIBUS DP (RS-485) | NRZ, UART framing | Up to 12 Mbit/s |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | Manchester-biphase-L, 31.25 kbit/s | Powers devices over the bus (IEC 61158-2) |
| HART | Bell 202 FSK over 4-20 mA | 1200/2200 Hz, 1200 bit/s |
| 10BASE-T Ethernet | Manchester | 10 Mbit/s |
| 100BASE-TX Ethernet | 4B/5B + MLT-3 | 125 Mbaud line rate |
| 1000BASE-T Ethernet | PAM-5, 4 pairs, echo cancellation | 125 Mbaud per pair |
| 1000BASE-X (fiber) | 8B/10B | Gigabit fiber |
| 10GBASE-R | 64B/66B | Scrambled block code |
| WirelessHART / ZigBee (802.15.4) | O-QPSK with DSSS, channel hopping | 250 kbit/s at 2.4 GHz |
| Wi-Fi (802.11a/g/n/ac/ax) | OFDM with BPSK to 1024-QAM | Adaptive modulation and coding |
| LTE / 5G NR | OFDM with QPSK to 256-QAM (and higher) | Adaptive modulation and coding |

### Practical Example: Bit Stuffing on a CAN Bus

CAN uses NRZ, which has no inherent clock. To guarantee edges for resynchronization, the transmitter inserts a complementary bit after five consecutive identical bits.

```python
def can_bit_stuff(bits):
    """Insert a complementary stuff bit after five identical consecutive bits."""
    out = []
    run_bit = None
    run_len = 0
    for b in bits:
        out.append(b)
        if b == run_bit:
            run_len += 1
        else:
            run_bit = b
            run_len = 1
        if run_len == 5:
            stuff = 1 - b
            out.append(stuff)
            run_bit = stuff   # stuff bit starts a new run
            run_len = 1
    return out

data = [1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0]
print(can_bit_stuff(data))
```

**Output**



```
[1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0]
```

The stuffed bits (a `0` after the first five 1s, and a `1` after the five 0s) guarantee periodic transitions. The receiver removes them (destuffing), and a sixth identical consecutive bit signals a stuff error.

### Practical Example: Simple FSK Generation

```python
import numpy as np

def fsk_modulate(bits, f0=1200, f1=2200, baud=1200, fs=48000):
    """Generate a phase-continuous binary FSK waveform (Bell 202 style)."""
    samples_per_bit = int(fs / baud)
    phase = 0.0
    signal = []
    for b in bits:
        freq = f1 if b == 0 else f0   # Bell 202: 1 = 1200 Hz (mark), 0 = 2200 Hz (space)
        for _ in range(samples_per_bit):
            phase += 2 * np.pi * freq / fs
            signal.append(np.sin(phase))
    return np.array(signal)

wave = fsk_modulate([1, 0, 1, 1, 0])
print(len(wave), wave[:5])
```

**Output** (illustrative; exact floating-point values depend on the platform)



```
200 [0.1564 0.3090 0.4540 0.5878 0.7071]
```

**Key Points**

- Phase is accumulated across bit boundaries so the waveform is phase-continuous, avoiding spectral splatter from abrupt phase jumps.
- Real HART modems add filtering and level control to meet the specified signal amplitude and spectral limits.

### Selection Considerations

**Key Points**

- **Bandwidth-limited channel**: prefer higher-order modulation (QAM) or multi-level line codes (PAM-5) when SNR permits.
- **Noisy or interference-prone environment**: prefer robust schemes (FSK, BPSK, spread spectrum, Manchester with differential signaling).
- **Transformer-coupled or AC-coupled links**: use DC-balanced codes (Manchester, 8B/10B, 64B/66B with scrambling).
- **Powered field devices on the bus**: Manchester-biphase-L in fieldbus H1 permits the signal to ride on a DC supply.
- **Low emissions on copper**: MLT-3 reduces the fundamental frequency compared to NRZI.
- **Low power, long range**: low-rate, high-sensitivity modulation with spreading (DSSS, chirp-based schemes) trades data rate for link budget.

**Behavioral Note**: Achievable rates, error performance, and sensitivity depend on the channel, implementation quality, coding gain, and regulatory limits; the values given are nominal specification figures and vary by device and environment.

### Conclusion

Encoding and modulation bridge the gap between abstract bits and physical signals. Line codes (NRZ, Manchester, 4B/5B, 8B/10B, MLT-3, PAM-5) shape baseband signals to provide clock recovery, DC balance, bandwidth efficiency, and error detection on wire and fiber. Digital modulation (ASK, FSK, PSK, QAM) with spread-spectrum and OFDM extensions carries data over passband and wireless channels, trading spectral efficiency against noise robustness. Industrial networks apply this range of techniques, from simple UART/NRZ on RS-485, through Manchester on fieldbus, FSK on HART, and MLT-3/PAM-5 on Ethernet, to O-QPSK/DSSS on WirelessHART and OFDM/QAM on Wi-Fi and cellular links.

**Related Topics**

- Signal-to-noise ratio, bit error rate (BER), and Eb/N0 relationships
- Error detection and correction: parity, CRC, checksums, and forward error correction
- Synchronous versus asynchronous transmission and framing
- Multiplexing techniques: TDM, FDM, WDM, and CDMA
- Differential signaling and noise immunity (RS-422, RS-485, CAN)
- Scrambling and 64B/66B block coding in high-speed Ethernet
- Constellation diagrams and eye diagrams for signal quality analysis
- Adaptive modulation and coding in Wi-Fi and cellular systems
- WirelessHART and ISA100.11a physical and MAC layer design
- Fieldbus physical layers: IEC 61158-2 (H1, PROFIBUS PA)