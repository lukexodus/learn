## HART FSK Physical Layer

### Overview

The HART (Highway Addressable Remote Transducer) physical layer defines how digital information is carried on a conventional 4–20 mA analog current loop. It uses **Frequency Shift Keying (FSK)** based on the **Bell 202** standard. A low-level, high-frequency AC signal is superimposed on the DC loop current. The DC level still carries the process variable (PV), so the analog signal and the digital communication share the same pair of wires at the same time.

HART maps to three OSI layers: Layer 1 (physical, FSK), Layer 2 (data link: framing, parity, checksum, master/slave arbitration) and Layer 7 (application: universal, common-practice and device-specific commands). This section covers Layer 1 only.

**Key Points**

- Modulation: continuous-phase FSK (Bell 202 tone pair)
- Bit rate: 1200 bps, half-duplex, asynchronous
- Logic 1 (Mark) = 1200 Hz; Logic 0 (Space) = 2200 Hz
- The FSK signal has zero average value, so the 4–20 mA DC level is not disturbed
- Nominal transmit amplitude is 0.5 mA peak-to-peak (±0.25 mA)
- Digital communication is possible without interrupting the analog process signal

### Why FSK on a 4–20 mA Loop

A 4–20 mA loop carries its information in the DC (or very slow-moving) current. Process instruments and loop-powered indicators typically have an input bandwidth of only a few hertz (commonly cited as about 25 Hz or less for the analog path), so any AC component at 1200–2200 Hz is filtered out. Two properties make FSK a good fit:

1. **Spectral separation.** The FSK tones (1200 and 2200 Hz) are far above the analog signal band.
2. **Zero DC offset.** A sinusoid of either tone averages to zero over a bit period. Because the phase is continuous, there are no abrupt discontinuities that would produce low-frequency energy.

The average current error caused by the digital signal is therefore ideally zero. In practice small errors can appear from non-symmetric implementations, and the behavior varies by device.

The peak-to-peak digital swing relative to the 16 mA span is

$$\frac{0.5\ \text{mA}}{16\ \text{mA}} = 3.125\%$$

but it is invisible to the analog measurement after filtering.

### Bell 202 Modulation Parameters

| Parameter | Value |
| --- | --- |
| Modulation | Continuous-phase FSK (CPFSK), Bell 202 compatible |
| Data rate | 1200 bps (asynchronous, UART-style framing) |
| Mark (logic 1) | 1200 Hz |
| Space (logic 0) | 2200 Hz |
| Nominal signal amplitude (device, current mode) | 0.5 mA peak-to-peak |
| Minimum receive level | About 120 mV peak-to-peak across the loop load [Unverified exact figure; consult the HCF physical layer specification] |
| Receiver passband | Roughly 500 Hz to 10 kHz |
| Duplex | Half-duplex (one transmitter at a time) |
| Typical loop load resistance | 230–1100 Ω (250 Ω common) |
| Signal polarity | Not significant for decoding in practice; frequency, not phase, carries the data |

Note that HART uses only the Bell 202 *tone pair and modulation scheme*. It does not use the Bell 202 modem protocol, handshaking or its framing.

### Bit-Level Timing and Signal Mathematics

**Bit period**

$$T_b = \frac{1}{1200\ \text{bps}} \approx 833.3\ \mu\text{s}$$

**Cycles per bit**

$$N_{\text{mark}} = \frac{1200}{1200} = 1\ \text{cycle}, \qquad N_{\text{space}} = \frac{2200}{1200} \approx 1.83\ \text{cycles}$$

**Center frequency and deviation**

$$f_c = \frac{1200 + 2200}{2} = 1700\ \text{Hz}, \qquad \Delta f = 500\ \text{Hz}$$

**Modulation index** (for binary CPFSK)

$$h = \frac{f_{\text{space}} - f_{\text{mark}}}{R_b} = \frac{1000}{1200} \approx 0.833$$

**Approximate occupied bandwidth** (Carson's rule with $f_m \approx R_b/2$)

$$B \approx 2(\Delta f + f_m) = 2(500 + 600) = 2200\ \text{Hz}$$

The energy is concentrated roughly around 600–2800 Hz, well above the analog loop band.

**Phase-continuous waveform.** With instantaneous frequency $f(t) \in \{1200, 2200\}$ Hz selected by the data, the transmitted current is

$$i(t) = I_p \sin\left(2\pi \int_0^t f(\tau)\, d\tau\right), \qquad I_p = 0.25\ \text{mA}$$

Integrating the frequency (rather than switching between two independent oscillators) enforces phase continuity at bit boundaries.

### FSK Waveform

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 230" width="700" height="230" font-family="sans-serif" font-size="13">
<text x="350" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Phase-Continuous FSK Waveform: bits 1 0 1 1 0 (svg_diagram)</text>
<text x="100" y="52" text-anchor="middle" fill="currentColor">1 (1200 Hz)</text>
<text x="220" y="52" text-anchor="middle" fill="currentColor">0 (2200 Hz)</text>
<text x="340" y="52" text-anchor="middle" fill="currentColor">1 (1200 Hz)</text>
<text x="460" y="52" text-anchor="middle" fill="currentColor">1 (1200 Hz)</text>
<text x="580" y="52" text-anchor="middle" fill="currentColor">0 (2200 Hz)</text>
<g stroke="#888888" stroke-dasharray="4 4" stroke-width="1">
<line x1="40" y1="60" x2="40" y2="180" />
<line x1="160" y1="60" x2="160" y2="180" />
<line x1="280" y1="60" x2="280" y2="180" />
<line x1="400" y1="60" x2="400" y2="180" />
<line x1="520" y1="60" x2="520" y2="180" />
<line x1="640" y1="60" x2="640" y2="180" />
</g>
<line x1="40" y1="120" x2="640" y2="120" stroke="#888888" stroke-width="1" />
<path d="M40,120 Q70,40 100,120 Q130,200 160,120 Q175,40 190,120 Q205,200 220,120 Q235,40 250,120 Q265,200 280,120 Q310,40 340,120 Q370,200 400,120 Q430,40 460,120 Q490,200 520,120 Q535,40 550,120 Q565,200 580,120 Q595,40 610,120 Q625,200 640,120" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="30" y="124" text-anchor="end" fill="currentColor">0 mA</text>
<text x="350" y="210" text-anchor="middle" fill="currentColor" font-size="11">Schematic: Space drawn as 2 cycles/bit; actual ratio is 1 cycle (Mark) vs about 1.83 cycles (Space) per 833 µs bit</text>
</svg>

### Superposition on the 4–20 mA Loop

```mermaid
flowchart LR
    PS[24 V DC Power Supply] --> R[250 ohm Loop Resistor]
    R --> FD[HART Field Device with current-mode FSK Tx and Rx]
    FD --> PS
    M[HART Master or Modem with voltage-mode FSK Tx and Rx] -.- R
    HH[Handheld Communicator] -.- FD
```

The field device acts as a **current-mode transmitter** that modulates its loop current. The master acts as a **voltage-mode transmitter** that injects a small AC voltage across the loop resistance. Both sense the same AC signal from the loop.

### Transmit and Receive Mechanisms

#### Field device (slave) transmit

- The device modulates the loop current by about ±0.25 mA around the present DC value, which is set by the analog output.
- The output stage must present a **high AC impedance** to the loop in the HART band while not transmitting, so that it does not shunt the master's signal.
- The signal is generated as a sine-like or smoothly filtered waveform, because sharp edges would add harmonic energy and radiated noise.
- Loop-powered devices must keep the signal inside their total loop current budget, including the low-alarm level (3.6–3.8 mA).

#### Master transmit

- The master injects a voltage signal across the loop resistance (or the loop impedance) while the device remains a high-impedance receiver.
- The master transmit source impedance is low in the HART band relative to the device's receiver impedance [Inference: this is the usual implementation pattern; verify against the physical layer specification for the product in use].

#### Receive

- Both sides use a band-pass filter (roughly 500 Hz–10 kHz) to isolate the FSK from the DC loop current, 50/60 Hz mains pickup and high-frequency noise.
- A demodulator (zero-crossing counting, quadrature, or tone correlation) recovers Mark and Space.
- A **carrier detect (CD)** output indicates that sufficient signal amplitude is present, which gates data reception.

### Signal Amplitude and Loop Impedance

The receiver sees a voltage

$$V_{pp} = I_{pp} \times R_{\text{loop}}$$

**Example**

For a 0.5 mA peak-to-peak device signal across a 250 Ω resistor:

$$V_{pp} = 0.5\ \text{mA} \times 250\ \Omega = 125\ \text{mV}_{pp}$$

This is slightly above a 120 mV$_{pp}$ receive threshold, so there is little margin for attenuation. At 230 Ω, the same current gives 115 mV$_{pp}$, which is why real devices specify amplitude and receiver sensitivity with tolerances and why you must check the datasheet.

A loop resistance that is **too low** gives too little signal voltage. A loop resistance that is **too high** consumes available supply voltage:

$$V_{\text{supply,min}} = V_{\text{device,min}} + I_{\text{max}} \cdot R_{\text{loop}}$$

For 250 Ω at 20.5 mA, the drop across the resistor alone is about 5.1 V.

The power supply must also have **low AC impedance** across the HART band. A supply or barrier with high output impedance at 1–2 kHz will shunt or attenuate the signal. Some barriers and isolators are explicitly "HART transparent", while others block the FSK entirely.

### Cable Capacitance and Attenuation

Long cables and parallel devices add capacitance, forming a low-pass filter with the loop resistance:

$$f_c = \frac{1}{2\pi R C}$$

**Example**

A 1500 m shielded twisted pair at about 100 pF/m gives about 150 nF. With 250 Ω:

$$f_c = \frac{1}{2\pi \cdot 250 \cdot 150 \times 10^{-9}} \approx 4.24\ \text{kHz}$$

The first-order attenuation at the Space tone (2200 Hz) is

$$|H(2200)| = \frac{1}{\sqrt{1 + (2200/4244)^2}} \approx 0.89$$

So roughly 11% of the amplitude is lost at the higher tone, and less at 1200 Hz. With 200 nF total, $f_c \approx 3.18$ kHz and $|H(2200)| \approx 0.82$.

The signal also experiences series resistance and inductance effects, so this is a first-order approximation only.

**Key Points**

- Each device adds its own capacitance (HART specifies a per-device limit on the order of a few nanofarads [Unverified exact value]).
- Multi-drop networks accumulate capacitance from every device and the full cable length.
- Maximum cable length depends on cable type, device count and loop resistance. Typical guidelines give shorter limits for multi-drop than for point-to-point, and the exact values vary by cable and vendor.
- Use shielded twisted pair, with the shield grounded at one point, to limit noise pickup.

### Character-Level Framing at the Physical Layer

HART transmits each byte with standard UART-style asynchronous framing:

| Bit position | Content |
| --- | --- |
| 1 | Start bit (0 = Space) |
| 2–9 | 8 data bits, LSB first |
| 10 | Parity bit (odd parity) |
| 11 | Stop bit (1 = Mark) |

- **Character time:** 11 bits × 833.3 µs ≈ 9.17 ms, so about 109 characters per second.
- **Odd parity** means the total count of 1s in the data bits plus the parity bit is odd. Vertical parity here is complemented by a longitudinal parity (checksum) byte at the data-link layer.
- **Idle line** is Mark (1200 Hz) during an uninterrupted carrier, but between messages the transmitter turns its carrier **off**, and the line is silent.

**Message timing considerations**

- The transmitter turns on its carrier slightly before the first character. The receiver's carrier detect asserts after enough signal is present.
- A **preamble** of multiple 0xFF characters (a minimum of 5 in requests from a master, per the standard HART frame definition) provides time for carrier detect to settle and for the receiver to synchronize on character boundaries. 0xFF has data bits all 1s with a 1 parity bit, giving a dense run of Mark between the start bits.
- A typical request/response transaction takes on the order of several hundred milliseconds, so a HART loop usually supports roughly 2–3 transactions per second. Burst mode raises the update rate for specific data.

**Example**

Bits for the byte 0xFF (preamble), transmitted left to right:

`0 1 1 1 1 1 1 1 1 1 1`

Start bit 0, eight data 1s, parity 1 (because eight 1s is an even count, the parity bit must be 1 to make the total odd), stop bit 1.

### Transmission Sequence

```mermaid
flowchart TD
    A[Idle: no carrier on loop] --> B[Assert RTS: transmitter enables carrier]
    B --> C[Send preamble 0xFF characters]
    C --> D[Send start delimiter, address, command, byte count, data, checksum]
    D --> E[Release RTS: carrier turned off]
    E --> F[Switch to receive: wait for carrier detect]
    F --> G{Carrier detected within timeout?}
    G -- Yes --> H[Demodulate response characters]
    G -- No --> I[Retry or report communication failure]
    H --> A
    I --> A
```

### Modem Interface

Most designs use a dedicated HART modem IC or a microcontroller with an on-chip FSK implementation. Commonly used parts include the Analog Devices AD5700 / AD5700-1 and Silicon Labs/other vendor HART modems [Unverified part availability; check current catalogs]. A typical modem interfaces to a UART as follows:

| Signal | Direction | Function |
| --- | --- | --- |
| TXD | MCU → modem | Serial data to be modulated |
| RXD | Modem → MCU | Demodulated serial data |
| RTS (/RTS) | MCU → modem | Enables transmit carrier; low to transmit |
| CD (/CD, OCD) | Modem → MCU | Carrier detect, valid signal present |
| Analog TX out | Modem → analog front end | FSK signal (typically a filtered signal driving a DAC or current summing node) |
| Analog RX in | Analog front end → modem | Band-pass filtered signal from the loop |

The 1200 bps UART runs with 8 data bits, odd parity, 1 stop bit. Firmware must ensure that RTS is released promptly after the last stop bit has actually left the UART shift register, not merely after the last byte was written to the transmit buffer. Releasing RTS early truncates the final character, while releasing it late delays the turnaround.

### Demodulation Approaches

- **Zero-crossing detector:** counts zero crossings per bit period. About 2 crossings per bit indicates Mark, about 3.7 indicates Space.
- **Quadrature / delay-line detector:** a classic analog demodulator that is simple to implement in a modem IC.
- **Tone correlation (digital):** correlates each bit period against the two reference tones and picks the larger energy.

**Example**

The following Python sketch generates phase-continuous FSK for a HART frame and demodulates it by tone energy comparison. It is a teaching model, not a certified HART implementation.

```python
import numpy as np

FS = 48_000                 # sample rate (Hz)
BAUD = 1200
SPB = FS // BAUD            # samples per bit = 40
F_MARK, F_SPACE = 1200.0, 2200.0

def frame_byte(b):
    """11-bit UART frame: start(0), 8 data bits LSB first, odd parity, stop(1)."""
    data = [(b >> i) & 1 for i in range(8)]
    parity = 1 - (sum(data) % 2)      # makes total count of 1s odd
    return [0] + data + [parity] + [1]

def cpfsk(bits, i_peak_ma=0.25):
    """Phase-continuous FSK: integrate instantaneous frequency."""
    freqs = np.where(np.array(bits) == 1, F_MARK, F_SPACE)
    inst_f = np.repeat(freqs, SPB)
    phase = 2 * np.pi * np.cumsum(inst_f) / FS
    return i_peak_ma * np.sin(phase)  # +/-0.25 mA = 0.5 mA peak-to-peak

def tone_energy(x, f):
    n = np.arange(len(x))
    c = np.cos(2 * np.pi * f * n / FS)
    s = np.sin(2 * np.pi * f * n / FS)
    return (x @ c) ** 2 + (x @ s) ** 2

def demod(sig):
    bits = []
    for k in range(len(sig) // SPB):
        seg = sig[k * SPB:(k + 1) * SPB]
        bits.append(1 if tone_energy(seg, F_MARK) > tone_energy(seg, F_SPACE) else 0)
    return bits

tx_bits = frame_byte(0xFF)
rx_bits = demod(cpfsk(tx_bits))
print(tx_bits)
print(rx_bits)
```

**Output**

The expected result for a clean, noise-free signal is that both lists are identical:

```plaintext
[0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
[0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
```

Over one bit, the two tones are not perfectly orthogonal (1200 Hz fits one cycle, 2200 Hz fits about 1.83 cycles), so this simple correlator can degrade at low SNR or with phase artifacts. Real modems use more refined filtering and timing recovery. Behavior varies with the signal chain and noise.

### Half-Duplex Operation, Multi-Drop and Collisions

- Only one device may drive the loop at a time. The protocol uses **master/slave** arbitration: a primary master and a secondary master (such as a handheld) take turns, and a field device only responds when addressed (apart from burst mode).
- In **point-to-point** mode, the loop carries 4–20 mA analog plus HART digital. In **multi-drop** mode, up to 63 devices (HART 5 and later addressing) share the pair at a fixed low current (typically 4 mA each), and only digital communication carries the data.
- Because the physical layer is not collision-detecting, the data-link layer's **timing rules** (turnaround, token passing between masters, retry timers) prevent overlapping transmissions. If two transmitters collide, the framing, parity and checksum errors cause the message to be rejected, and the master retries.

### Noise, Grounding and Interference

The HART band (about 500 Hz–10 kHz) is exposed to several noise sources:

- Harmonics from variable frequency drives (VFDs) and switching power supplies
- 50/60 Hz mains and its low-order harmonics (partially removed by the receive band-pass)
- Ground loops and shield currents injected into the signal pair
- Poorly terminated or unshielded cable runs near power cabling

**Mitigation practices**

- Use shielded twisted pair, and ground the shield at one end only (typically at the safe area)
- Separate signal cabling from power and VFD cables
- Use HART-compatible isolators and barriers; verify they pass the 1–2 kHz band
- Keep loop resistance and total capacitance within spec
- Use analog input filters (for example in a DCS card) that are specified to block or ignore HART, so FSK does not appear as noise on the analog reading

**Conclusion**

The HART FSK physical layer succeeds because it adds digital communication to existing 4–20 mA wiring without changing the DC measurement. Bell 202 tones at 1200/2200 Hz and 1200 bps provide a signal that can be isolated from the analog band by simple filtering, while the low-amplitude current modulation fits within loop power budgets. The key design constraints are loop resistance (signal voltage), loop capacitance (high-tone attenuation), power-supply AC impedance, noise immunity, and correct half-duplex carrier control.

**Related Topics**

- HART data link layer: frame structure, preamble, delimiter, address, command, byte count, checksum
- HART master/slave arbitration, primary and secondary masters, burst mode
- HART multi-drop networks and address polling
- HART application layer: universal, common-practice and device-specific commands
- HART loop design: resistor selection, supply voltage budgeting, barrier and isolator compatibility
- HART modems and analog front-end design (for example AD5700-class devices)
- HART-over-IP and WirelessHART as complementary transports
- 4–20 mA loop fundamentals: live zero, alarm levels (NAMUR NE43)
- Troubleshooting HART loops with a scope, resistor-based test setups and communicators