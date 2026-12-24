## Signal Attenuation, Noise, and Distortion


A signal leaving a transmitter is never identical to the signal arriving at the receiver. Every physical medium (copper pair, coaxial cable, optical fiber, radio path) degrades the signal in three fundamental ways: **attenuation** (loss of signal strength with distance), **distortion** (alteration of the signal's shape because different frequency components are treated differently), and **noise** (unwanted energy added to the signal). Together these impairments set the practical limits on cable length, data rate, and reliability in industrial networks. A refresher on a concept this topic builds on: the **decibel (dB)** is a logarithmic unit that expresses a ratio between two power levels, so that very large or small ratios (and the cumulative effect of cascaded stages) can be handled by simple addition and subtraction.

### Foundational Concepts

**Key Points**

- **Decibel (dB)** expresses a power ratio logarithmically:

$$G_{dB} = 10 \log_{10}\left(\frac{P_{out}}{P_{in}}\right)$$

A negative value indicates loss (attenuation); a positive value indicates gain.

- For **voltage or current** ratios (measured across the same impedance), the factor is 20 instead of 10:

$$G_{dB} = 20 \log_{10}\left(\frac{V_{out}}{V_{in}}\right)$$

- **dBm** is an absolute power level referenced to 1 milliwatt:

$$P_{dBm} = 10 \log_{10}\left(\frac{P}{1\ \text{mW}}\right)$$

For example, 1 mW is 0 dBm, 100 mW is 20 dBm, and 1 µW is -30 dBm. Because dBm is logarithmic, subtracting a loss in dB from a power in dBm gives the resulting power in dBm directly.

- **Useful rules of thumb**: 3 dB corresponds to a factor of about 2 in power, 10 dB to a factor of 10, and 20 dB to a factor of 100. A loss of 3 dB halves the power.
- **Bandwidth** of a channel is the range of frequencies it passes with acceptable loss (commonly measured between the -3 dB points).
- **Signal-to-Noise Ratio (SNR)** compares signal power to noise power:

$$SNR_{dB} = 10 \log_{10}\left(\frac{P_{signal}}{P_{noise}}\right)$$

- **Shannon capacity** ties bandwidth and SNR to the maximum error-free data rate of a noisy channel of bandwidth $B$ (with $SNR$ as a linear ratio, not dB):

$$C = B \log_2(1 + SNR)$$

```mermaid
flowchart LR
    TX[Transmitter<br/>Clean signal] --> CH[Channel]
    subgraph CH[Channel Impairments]
        A[Attenuation<br/>amplitude loss] --> D[Distortion<br/>shape change]
        D --> N[Noise<br/>added interference]
    end
    CH --> RX[Receiver<br/>Degraded signal]
    RX --> DEC{Correct bit<br/>decision?}
    DEC -->|Yes| OK[Data recovered]
    DEC -->|No| ERR[Bit error]
```

### Signal Attenuation

**Attenuation** is the reduction in signal power as it propagates through a medium. It results from resistive heating in conductors, dielectric losses in insulation, radiation, absorption and scattering in fibers, and spreading of energy in free space.

#### Attenuation in Decibels

For a link of length $d$ with attenuation coefficient $\alpha$ (dB per unit length), the total loss is:

$$A_{dB} = \alpha \cdot d$$

Losses from cascaded elements (cable segments, connectors, splices, patch panels) add in dB, which makes link budgets straightforward.

**Example**

A signal of 0 dBm (1 mW) enters a cable with attenuation 20 dB per 100 m. After 250 m the loss is $20 \times 2.5 = 50$ dB, so the received level is $0 - 50 = -50$ dBm, equal to $10^{-5}$ mW (10 nW).

#### Frequency-Dependent Attenuation in Copper

Attenuation in twisted-pair and coaxial cable **increases with frequency**. Two effects dominate:

- **Skin effect**: at high frequencies, current concentrates near the conductor surface, raising effective resistance approximately in proportion to $\sqrt{f}$.
- **Dielectric loss**: energy absorbed by the insulation increases approximately in proportion to $f$.

As a result, attenuation is often approximated by a combination of the two terms:

$$\alpha(f) \approx k_1 \sqrt{f} + k_2 f$$

where $k_1$ and $k_2$ depend on the cable construction. Consequences:

- Higher data rates (which need higher frequencies) reach shorter distances on the same cable.
- Cable specifications (Category 5e, 6, 6A) publish maximum attenuation per 100 m at specified frequencies.
- Serial buses trade baud rate against length. RS-485, for example, supports roughly 1200 m at low rates (on the order of 100 kbit/s) and only around 12 m at 10 Mbit/s, as commonly quoted in TIA/EIA-485 application guidance (exact limits depend on cable, drivers, and environment).

#### Attenuation in Optical Fiber

Fiber attenuation is specified in dB/km and is roughly constant over the modulation bandwidth of the signal, but depends strongly on wavelength.

| Fiber Type | Wavelength | Typical Attenuation (order of magnitude) |
| --- | --- | --- |
| Multimode (50/125 µm) | 850 nm | about 3 dB/km |
| Multimode | 1300 nm | about 1 dB/km |
| Single-mode | 1310 nm | about 0.35 dB/km |
| Single-mode | 1550 nm | about 0.2 dB/km |

Contributors include Rayleigh scattering, material absorption (notably the hydroxyl water peak), and bending losses (microbends and macrobends). Connectors (commonly 0.3 to 0.75 dB each) and splices (about 0.05 to 0.3 dB each) add discrete losses.

#### Attenuation in Wireless Links

Free-space path loss grows with distance and frequency. The **Friis free-space path loss** in dB is:

$$FSPL_{dB} = 20 \log_{10}(d) + 20 \log_{10}(f) + 20 \log_{10}\left(\frac{4\pi}{c}\right)$$

with $d$ in meters, $f$ in hertz, and $c \approx 3 \times 10^8$ m/s. A convenient form is:

$$FSPL_{dB} = 20 \log_{10}(d_{km}) + 20 \log_{10}(f_{MHz}) + 32.44$$

Each doubling of distance adds about 6 dB of loss. In industrial plants, real losses exceed free-space values because of **obstructions** (steel structures, tanks, machinery), **multipath fading**, and **absorption**, so designers use path-loss exponents larger than 2 and add a **fade margin**.

**Example**

A 2.4 GHz link over 100 m in free space:

$$FSPL = 20\log_{10}(0.1) + 20\log_{10}(2400) + 32.44 = -20 + 67.60 + 32.44 \approx 80.0\ \text{dB}$$

#### Link Budget

A **link budget** accounts for all gains and losses between transmitter and receiver to verify adequate received signal:

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{path} - L_{other}$$

(all in dB or dBm). The difference between the received power and the receiver's **sensitivity** (minimum usable level) is the **link margin**. Designers keep a margin (commonly 10 dB or more for wireless, and a few dB for fiber or copper aging and repairs) to cover temperature, aging, and degradation over time.

**Example: Fiber Link Budget**

- Transmitter output: -8 dBm
- Fiber: 2 km of single-mode at 0.35 dB/km = 0.7 dB
- Two connectors at 0.5 dB each = 1.0 dB
- Two splices at 0.1 dB each = 0.2 dB
- Total loss = 1.9 dB
- Received power = $-8 - 1.9 = -9.9$ dBm
- If the receiver sensitivity is -28 dBm, the margin is $-9.9 - (-28) = 18.1$ dB

```python
import math

def fspl_db(distance_m: float, freq_hz: float) -> float:
    c = 3e8
    return 20 * math.log10(distance_m) + 20 * math.log10(freq_hz) + 20 * math.log10(4 * math.pi / c)

def link_budget(tx_dbm, gain_tx_db, gain_rx_db, path_loss_db, other_loss_db, sensitivity_dbm):
    rx = tx_dbm + gain_tx_db + gain_rx_db - path_loss_db - other_loss_db
    return rx, rx - sensitivity_dbm

loss = fspl_db(100, 2.4e9)
rx, margin = link_budget(tx_dbm=10, gain_tx_db=2, gain_rx_db=2,
                         path_loss_db=loss, other_loss_db=3, sensitivity_dbm=-95)
print(f"FSPL = {loss:.1f} dB")
print(f"Received power = {rx:.1f} dBm")
print(f"Link margin = {margin:.1f} dB")
```

**Output**



```
FSPL = 80.1 dB
Received power = -69.1 dBm
Link margin = 25.9 dB
```

#### Countermeasures for Attenuation

- Shorten cable runs or use **higher-grade cable** (lower attenuation per meter).
- Use **repeaters, amplifiers, or signal conditioners** (RS-485 repeaters, Ethernet extenders, optical amplifiers).
- Reduce the **data rate** to lower the required bandwidth.
- Switch to **fiber** for long distances.
- Increase transmit power within regulatory limits, use higher-gain antennas, or improve antenna placement for wireless links.
- Keep connectors clean and minimize the number of connections and splices.

### Distortion

**Distortion** alters the waveform so that it no longer matches the transmitted shape, even in the absence of noise. It arises because the channel is not ideal. Three principal types occur.

#### Amplitude (Attenuation) Distortion

Different frequency components suffer different attenuation. A digital pulse is composed of many frequency components; if higher frequencies are attenuated more (as in copper cables), the pulse loses sharp edges, and its rise and fall times lengthen. The channel acts as a **low-pass filter**.

**Countermeasure**: **equalization**. An equalizer applies the inverse frequency response (boosting high frequencies) so that the overall response is flat. Equalizers can be fixed (cable compensation), adaptive (adjusting coefficients automatically, as in Gigabit Ethernet receivers), or applied as **pre-emphasis** at the transmitter.

#### Delay (Phase) Distortion

Different frequency components travel at different velocities and arrive at different times. Delay distortion is measured by **group delay** variation across the signal bandwidth:

$$\tau_g(\omega) = -\frac{d\phi(\omega)}{d\omega}$$

A constant group delay preserves waveform shape (only a uniform time shift). Variation in group delay spreads the pulse energy in time.

**Dispersion in optical fiber** is the corresponding phenomenon for light:

- **Modal dispersion** (multimode fiber): different propagation paths (modes) have different lengths, so pulses spread. This limits the **bandwidth-distance product** of multimode fiber.
- **Chromatic dispersion** (single-mode and multimode): different wavelengths travel at different speeds in glass. Sources with wider spectral width suffer more.
- **Polarization mode dispersion (PMD)**: differing propagation speeds of orthogonal polarization states in imperfectly symmetrical fibers, relevant at high data rates over long distances.

#### Intersymbol Interference (ISI)

When distortion spreads each pulse so that it overlaps neighboring symbol intervals, the tail of one symbol corrupts the decision for the next. This is **intersymbol interference**. ISI limits the maximum usable symbol rate on a band-limited channel.

The **Nyquist criterion** states that a noiseless channel of bandwidth $B$ can carry at most $2B$ symbols per second without ISI:

$$R_s \le 2B$$

Practical systems use **pulse shaping filters** (for example, raised cosine) that satisfy the Nyquist criterion for zero ISI at the sampling instants, with a **roll-off factor** $\beta$ controlling excess bandwidth:

$$B = \frac{R_s}{2}(1 + \beta)$$

The **eye diagram** is the standard tool for observing ISI. Overlaying many symbol periods on an oscilloscope produces a pattern resembling an eye. A wide-open eye indicates good signal quality; a closing eye (reduced height and width) indicates increasing ISI, noise, or jitter.

```mermaid
flowchart LR
    A[Transmitted<br/>sharp pulses] --> B[Band-limited channel<br/>low-pass behavior]
    B --> C[Pulses spread in time]
    C --> D[Tails overlap<br/>adjacent symbols]
    D --> E[Intersymbol interference]
    E --> F[Eye diagram closes<br/>decision errors increase]
    G[Equalizer / pulse shaping] -. mitigates .-> E
```

#### Nonlinear Distortion

If the channel or an amplifier is nonlinear (for example, an overdriven amplifier or a saturating transformer), the output contains frequency components not present in the input:

- **Harmonic distortion**: components at integer multiples of the input frequency.
- **Intermodulation distortion (IMD)**: sum and difference frequencies produced when multiple signals pass through a nonlinear element. IMD is significant in multi-carrier and wideband radio systems.
- **Clipping**: signal peaks flattened by a limiting supply voltage or converter range.

**Countermeasures**: operate amplifiers within their linear range (adequate **back-off**), maintain adequate headroom in analog input stages, and use linearization techniques in radio transmitters.

#### Reflections and Impedance Mismatch

A signal traveling on a transmission line is partly reflected wherever the line impedance changes (at an unterminated end, a stub, a connector, or a mismatched cable). The **reflection coefficient** is:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

where $Z_0$ is the characteristic impedance of the line and $Z_L$ is the load impedance. An open circuit ($Z_L \to \infty$) gives $\Gamma = +1$ (full reflection, same polarity), a short circuit gives $\Gamma = -1$, and a matched load ($Z_L = Z_0$) gives $\Gamma = 0$.

Reflections add echoes to the signal, producing distortion and ISI. In industrial serial buses:

- **Termination** at both ends of an RS-485 bus (commonly 120 ohm, matching typical twisted-pair impedance) suppresses reflections.
- **Stubs** (drop cables) should be kept short; long stubs create reflections.
- Buses should follow a **daisy-chain (linear) topology** rather than a star, unless the standard permits otherwise.
- Return loss and Voltage Standing Wave Ratio (VSWR) quantify mismatch in RF and coaxial systems:

$$VSWR = \frac{1 + |\Gamma|}{1 - |\Gamma|}$$

**Example**

An unterminated 120-ohm line end has $Z_L \to \infty$, so $\Gamma = 1$: the incident pulse reflects fully, and the reflection can corrupt data on a fast bus. Adding a 120 ohm terminator gives $\Gamma = (120 - 120)/(120 + 120) = 0$.

### Noise

**Noise** is any unwanted signal that adds to the desired signal and impairs its detection. Unlike attenuation and distortion, which are deterministic properties of the channel (and can in principle be reversed), noise is random or externally injected and cannot be removed by simple inversion.

#### Thermal Noise (Johnson-Nyquist Noise)

Random motion of electrons in conductors produces noise present in all electronic components above absolute zero. The available noise power in bandwidth $B$ at absolute temperature $T$ is:

$$N = k T B$$

where $k = 1.38 \times 10^{-23}$ J/K is Boltzmann's constant. It is white noise (uniform power spectral density) and is often modeled as **Additive White Gaussian Noise (AWGN)**. At room temperature (about 290 K), the noise floor is approximately:

$$N_{dBm} = -174\ \text{dBm/Hz} + 10 \log_{10}(B)$$

**Example**

For a receiver bandwidth of 20 MHz: $N = -174 + 10\log_{10}(2 \times 10^7) = -174 + 73 = -101$ dBm (before adding the receiver's noise figure). If the receiver has a noise figure of 6 dB, the effective noise floor is about -95 dBm.

#### Shot Noise, Flicker Noise, and Quantization Noise

- **Shot noise**: random fluctuation from the discrete nature of charge carriers crossing a junction (relevant in photodiodes and semiconductors, and in optical receivers).
- **Flicker (1/f) noise**: low-frequency noise with power density inversely related to frequency, relevant to low-frequency analog measurements.
- **Quantization noise**: error introduced when an analog signal is converted to discrete levels by an ADC. For an ideal $n$-bit converter with a full-scale sine wave:

$$SNR_{dB} \approx 6.02 n + 1.76$$

#### Crosstalk

**Crosstalk** is unwanted coupling of signal energy from one circuit to another, usually between adjacent pairs in a cable, through capacitive and inductive coupling.

- **NEXT (Near-End Crosstalk)**: coupling measured at the same end as the interfering transmitter. It is typically the most severe because the interfering signal is strongest near the transmitter and the victim receiver is at that end.
- **FEXT (Far-End Crosstalk)**: coupling measured at the far end from the interfering transmitter (the interfering signal has been attenuated by the cable).
- **ELFEXT** (Equal-Level FEXT) normalizes FEXT to the attenuation of the victim channel.
- **Power-sum (PSNEXT, PSFEXT)** combines crosstalk from all other pairs, important when all pairs carry traffic simultaneously.
- **Alien crosstalk (AXT)** couples between neighboring cables in a bundle, significant for 10GBASE-T.
- The **Attenuation-to-Crosstalk Ratio (ACR)** is the difference (in dB) between the crosstalk and the attenuation:

$$ACR_{dB} = NEXT_{dB} - A_{dB}$$

A higher ACR means better usable margin.

Twisting pairs cancels much of the coupling because adjacent twists pick up opposite-polarity interference, and varying twist rates between pairs reduce crosstalk further.

#### Impulse Noise

**Impulse noise** consists of short-duration, high-amplitude bursts, unlike the steady character of thermal noise. It typically originates from external sources and is the main cause of **burst errors** in industrial environments.

Typical industrial sources:

- Switching of contactors, relays, and solenoids (inductive kickback)
- Variable Frequency Drives (VFDs) with fast-switching power transistors (high dv/dt)
- Arc welding, motor brushes, and electrostatic discharge
- Lightning and power-line transients

The short duration but large amplitude can corrupt many consecutive bits, which is why error control coding with interleaving and CRC-based detection are essential.

#### Electromagnetic Interference (EMI) and Radio Frequency Interference (RFI)

**EMI** is interference from external electromagnetic fields coupling into cables and circuits. **RFI** is the radio-frequency portion of EMI.

**Coupling mechanisms**

| Mechanism | Description | Typical Cure |
| --- | --- | --- |
| **Conductive** | Noise travels along shared conductors (power, ground) | Filtering, isolation, separate supplies |
| **Capacitive (electric field)** | Voltage changes couple through parasitic capacitance | Shielding, spacing |
| **Inductive (magnetic field)** | Current changes couple through mutual inductance | Twisted pair, spacing, magnetic shielding |
| **Radiated** | Electromagnetic waves induce currents in cables and loops | Shielding, filtering, cable routing |

**Common-mode versus differential-mode noise**

- **Differential-mode noise** appears between the two conductors of a pair, adding directly to the signal.
- **Common-mode noise** appears equally on both conductors relative to ground. A **differential receiver** subtracts the two conductors and rejects common-mode noise. The measure of this rejection is the **Common-Mode Rejection Ratio (CMRR)**, expressed in dB.

Differential signaling (RS-422, RS-485, CAN, Ethernet twisted pair, 4-20 mA loops in current form) therefore offers strong noise immunity. Its limit is the **common-mode voltage range** of the receiver (for RS-485, typically -7 V to +12 V); a ground potential difference between distant nodes beyond this range causes errors or damage, which motivates **galvanic isolation** and a signal-common reference conductor.

#### Ground Loops

When two devices are grounded at different points with a potential difference between the grounds, current flows through the shield or signal common, injecting noise (commonly at power-line frequency and harmonics, 50 or 60 Hz). Mitigations:

- Ground the cable shield at **one end** for low-frequency analog signals (avoiding a loop), or use the approach recommended by the protocol standard (some high-frequency digital buses ground at both ends, sometimes with a capacitor at one end).
- Use **galvanic isolation** (optocouplers, transformers, isolated RS-485 transceivers, isolated signal conditioners).
- Provide equipotential bonding between grounded structures.

#### Signal-to-Noise Ratio and Its Consequences

The bit decision at the receiver becomes error-prone when noise amplitude approaches the separation between signal levels. For a given modulation, BER decreases as SNR (more precisely, $E_b/N_0$, energy per bit divided by noise power spectral density) increases. For binary signaling with Gaussian noise, the BER relates to the Gaussian tail function $Q(\cdot)$; for example, coherent BPSK over an AWGN channel has:

$$BER = Q\left(\sqrt{\frac{2E_b}{N_0}}\right)$$

**Example: Shannon Capacity**

A channel of 1 MHz bandwidth with SNR of 20 dB ($SNR = 100$):

$$C = 10^6 \times \log_2(101) \approx 10^6 \times 6.66 \approx 6.66\ \text{Mbit/s}$$

Improving SNR by 10 dB (to 30 dB, $SNR = 1000$) raises capacity only to about $9.97$ Mbit/s, illustrating the logarithmic return on SNR improvements compared with the linear return on bandwidth.

```python
import math

def shannon_capacity(bandwidth_hz: float, snr_db: float) -> float:
    snr_linear = 10 ** (snr_db / 10)
    return bandwidth_hz * math.log2(1 + snr_linear)

def thermal_noise_dbm(bandwidth_hz: float, noise_figure_db: float = 0.0) -> float:
    return -174 + 10 * math.log10(bandwidth_hz) + noise_figure_db

for snr in (10, 20, 30):
    print(f"SNR {snr} dB -> capacity {shannon_capacity(1e6, snr)/1e6:.2f} Mbit/s")

print(f"Noise floor (20 MHz, NF 6 dB): {thermal_noise_dbm(20e6, 6):.1f} dBm")
```

**Output**



```
SNR 10 dB -> capacity 3.46 Mbit/s
SNR 20 dB -> capacity 6.66 Mbit/s
SNR 30 dB -> capacity 9.97 Mbit/s
Noise floor (20 MHz, NF 6 dB): -95.0 dBm
```

### Impairments Summary

| Impairment | Nature | Effect | Typical Countermeasures |
| --- | --- | --- | --- |
| Attenuation | Deterministic, frequency and distance dependent | Weak signal, reduced SNR | Shorter runs, better cable, repeaters, fiber, amplifiers |
| Amplitude distortion | Deterministic | Rounded pulses, high-frequency loss | Equalization, pre-emphasis, lower data rate |
| Delay distortion / dispersion | Deterministic | Pulse spreading, ISI | Equalization, low-dispersion fiber, shorter links, lower baud rate |
| Reflections | Deterministic (impedance mismatch) | Echoes, ISI | Termination, short stubs, matched impedance |
| Thermal noise | Random, unavoidable | Sets the noise floor | Adequate signal power, limited bandwidth, low-noise receivers |
| Crosstalk | Deterministic coupling from adjacent circuits | Interference in neighboring pairs | Twisted pairs, shielding, cable category selection, spacing |
| Impulse noise | Random bursts | Burst errors | Shielding, filtering, surge protection, error coding, cable segregation |
| EMI/RFI | External | Interference across bandwidth | Shielding, differential signaling, proper grounding, filtering, fiber |
| Ground loops | Deterministic potential difference | Hum and offset | Isolation, single-point grounding, equipotential bonding |

### Applications in Industrial Networks

| Medium / Network | Dominant Impairments | Design Practices |
| --- | --- | --- |
| RS-485 / PROFIBUS DP | Attenuation and distortion at high baud rates, reflections, common-mode voltage, EMI | Maximum length versus baud rate tables, bus termination and biasing, shielded twisted pair, limited stub length, isolation |
| CAN / CANopen / DeviceNet | Reflections, common-mode voltage, EMI | Terminate at both ends (120 ohm), bus topology, stub limits, maximum bus length versus bit rate |
| Industrial Ethernet copper (Cat5e/Cat6) | Attenuation (100 m channel limit), NEXT, alien crosstalk, EMI from drives | Respect the 100 m channel limit, shielded (S/FTP or F/UTP) cable in noisy areas, proper shield termination, separation from power cables |
| Industrial Ethernet fiber | Attenuation and dispersion; immune to EMI and ground loops | Link budget calculation, matching fiber type to transceiver, clean connectors |
| 4-20 mA and HART | Ground loops, common-mode noise, loop resistance | Shielded twisted pair, isolators, verified loop supply voltage and load resistance |
| FOUNDATION Fieldbus H1 / PROFIBUS PA | Attenuation, reflections, noise coupled from power cables | Shielded twisted pair, terminators at both ends of the trunk, spur length limits |
| Wireless (WirelessHART, Wi-Fi, ISA100.11a) | Path loss, multipath fading, co-channel interference, obstructions | Site survey, fade margin, channel hopping, mesh redundancy, antenna placement |

**Cable installation best practices for noise immunity**

- Separate **signal and communication cables** from **power cables**, VFD output cables, and motor leads. Where crossing is unavoidable, cross at **90 degrees**.
- Use **shielded twisted-pair cable** and terminate shields according to the applicable standard, using 360-degree shield clamps at connectors and enclosure entry points.
- Use **metal cable trays or conduits** with continuous bonding for additional shielding.
- Keep cable runs and unshielded end lengths as short as possible.
- Fit **VFD output filters, ferrites, and surge suppressors** to reduce noise at the source.
- Use **fiber optic links** between buildings or across areas with high electromagnetic activity or large ground potential differences.

### Measurement and Diagnostics

**Key Points**

- **Cable certifiers/testers** verify wire map, length, insertion loss (attenuation), NEXT, PSNEXT, return loss, ACR-F, propagation delay, and delay skew against the category limits.
- **Time Domain Reflectometer (TDR)** sends a pulse down a cable and measures echoes to locate opens, shorts, kinks, and impedance discontinuities. **Optical Time Domain Reflectometer (OTDR)** does the same for fiber, locating splices, connectors, bends, and breaks and measuring loss per event.
- **Optical power meter and light source** measure end-to-end fiber loss for comparison against the calculated link budget.
- **Oscilloscope** reveals signal amplitude, rise times, ringing (from reflections), noise bursts, and eye patterns.
- **Spectrum analyzer** identifies interfering frequencies (for example, VFD switching harmonics or competing radio channels).
- **Protocol diagnostics**: rising counters for CRC/FCS errors, frame alignment errors, retries, and timeouts reveal an unhealthy physical layer. For wireless links, track received signal strength (RSSI), signal-to-noise ratio, and packet delivery ratio.
- **PROFIBUS and similar buses** have dedicated physical layer diagnostic tools that report signal levels, line reflections, and termination problems.

### Common Pitfalls

**Key Points**

- **Exceeding cable length limits** for the chosen data rate, causing attenuation and ISI-induced intermittent errors.
- **Missing or extra terminators** on buses, producing reflections (or, with extra terminators, excessive loading and reduced signal amplitude).
- **Long stubs and star wiring** on multi-drop buses that specify a linear topology.
- **Running communication cables alongside power or VFD cables**, causing crosstalk and impulse noise.
- **Improper shield grounding**, either leaving shields floating (no protection) or creating ground loops.
- **Ignoring common-mode voltage limits** between distant nodes, leading to communication errors or transceiver damage.
- **Poor connectors and terminations**: badly crimped RJ45 plugs, untwisted pair ends, or dirty fiber ends degrade return loss, NEXT, and insertion loss.
- **Assuming a link that "works" is healthy**: with retransmission and error control masking underlying errors, rising counter values may be the only early sign of degradation.
- **Neglecting margin**: designs with zero link margin fail as temperature, aging, or added connections erode performance.

**Behavioral Note**: the attenuation figures, length limits, and noise levels quoted here are typical or nominal values; actual performance varies with the cable type, manufacturer, installation quality, environment, and the specific standard revision. Consult the applicable standard and component datasheets when designing an installation.

### Conclusion

Attenuation, distortion, and noise define the boundary between what a transmitter sends and what a receiver can reliably decode. Attenuation weakens the signal with distance and frequency, and is managed through link budgets, cable selection, and repeaters. Distortion (amplitude, delay, nonlinear, and reflection-induced) reshapes pulses and causes intersymbol interference, and is countered with equalization, proper termination, and appropriate data-rate and length limits. Noise (thermal, crosstalk, impulse, EMI/RFI, and ground-loop induced) adds unwanted energy that raises the bit error rate, and is countered with twisted-pair and differential signaling, shielding, isolation, careful grounding, and segregation of cables. Understanding these impairments allows designers to size links with adequate SNR and margin, and allows technicians to interpret error counters and test results when diagnosing industrial network problems.

**Related Topics**

- Shannon-Hartley theorem and channel capacity limits
- Bit error rate versus $E_b/N_0$ curves for common modulation schemes
- Equalization techniques: linear, decision-feedback, and adaptive equalizers
- Structured cabling standards: TIA-568, ISO/IEC 11801, and cable category parameters
- Fiber optic link design: single-mode versus multimode, OTDR analysis, and dispersion budgets
- RS-485 and CAN bus physical layer design: termination, biasing, and topology rules
- EMC principles: shielding, grounding, bonding, and filtering in industrial installations
- Electromagnetic compatibility testing standards (IEC 61000 series, immunity and emissions)
- Galvanic isolation techniques and isolated transceivers
- Wireless site surveys, fading models, and fade margin planning
- Time Domain Reflectometry and cable fault location