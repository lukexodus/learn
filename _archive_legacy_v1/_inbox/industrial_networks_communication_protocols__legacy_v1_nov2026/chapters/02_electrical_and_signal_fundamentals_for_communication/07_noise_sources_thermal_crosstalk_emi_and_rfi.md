## Noise Sources: Thermal, Crosstalk, EMI, and RFI


Noise is any unwanted electrical disturbance that adds to, distorts, or corrupts a desired signal. In industrial networks, communication links run alongside motor drives, contactors, welders, switching power supplies, and wireless transmitters, so noise is the main cause of intermittent errors, retransmissions, and lost connections. This reference covers four noise families: **thermal noise** (intrinsic to every conductor), **crosstalk** (coupling between neighboring circuits), **EMI** (electromagnetic interference from plant equipment and the environment), and **RFI** (interference in the radio-frequency band).

### 1. Foundations of Noise in Communication Channels

#### 1.1 Signal-to-Noise Ratio and Channel Capacity

The **signal-to-noise ratio (SNR)** compares signal power with noise power at the receiver input:

$$SNR_{dB} = 10\log_{10}\left(\frac{P_{signal}}{P_{noise}}\right) = 20\log_{10}\left(\frac{V_{signal,rms}}{V_{noise,rms}}\right)$$

The **Shannon–Hartley theorem** gives the theoretical maximum error-free data rate of a channel with bandwidth $B$ in Hz and linear (not dB) SNR:

$$C = B\log_2(1 + SNR)$$

Practical receivers need a minimum SNR (or, for digital links, an eye opening wide enough) to hold a target **bit error rate (BER)**. Every noise source that raises the noise floor reduces SNR and so raises BER.

#### 1.2 Differential-Mode vs Common-Mode Noise

Most industrial buses (RS-485, CAN, Ethernet, PROFIBUS) use **differential signaling**, where information is carried as the voltage difference between two conductors.

- **Differential-mode (DM) noise** appears as a voltage difference between the two conductors. It adds directly to the signal and is the most damaging.
- **Common-mode (CM) noise** appears equally on both conductors relative to a reference such as ground. A balanced receiver rejects it, but only to the extent of its **common-mode rejection ratio (CMRR)**:

$$CMRR_{dB} = 20\log_{10}\left(\frac{A_{d}}{A_{cm}}\right)$$

- **Mode conversion** occurs when any imbalance (unequal conductor capacitance, mismatched termination, connector asymmetry, unbalanced stubs) converts CM noise into DM noise. Most EMI and RFI problems on differential buses are common-mode problems that mode conversion turns into differential errors.

#### 1.3 Internal vs External Noise

| Category | Origin | Examples |
| --- | --- | --- |
| Internal (intrinsic) | Physics of components | Thermal, shot, flicker (1/f) noise |
| External, system-generated | Adjacent circuits and cables | Crosstalk, ground bounce, switching noise |
| External, environmental | Plant equipment and radio emitters | EMI from VFDs and relays, RFI from radios, ESD, surges |

**Key Points**

- Intrinsic noise sets the theoretical floor. External noise sets the practical limit in industrial plants.
- Differential signaling plus a balanced, well-terminated channel is the primary defense against external noise.
- Noise is described by its **spectrum** (narrowband or broadband), **time behavior** (continuous or transient), and **coupling path** (conducted or radiated).

#### 1.4 Noise Coupling Model

Every external noise problem has three parts: a **source**, a **coupling path**, and a **victim**. Mitigation works on one or more of these.

(svg_diagram) Noise coupling model:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" role="img">
<title>Noise Coupling Model (svg_diagram)</title>
<rect width="780" height="300" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Noise Coupling Model (svg_diagram)</text>
<rect x="20" y="105" width="170" height="110" rx="8" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="105" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Noise Source</text>
<text x="105" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">VFD, relay, welder,</text>
<text x="105" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">radio TX, adjacent cable</text>
<rect x="275" y="40" width="250" height="44" rx="6" fill="#fef5e7" stroke="#d68910" stroke-width="1.5" />
<text x="400" y="59" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Conductive coupling</text>
<text x="400" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">shared impedance, ground loop</text>
<rect x="275" y="100" width="250" height="44" rx="6" fill="#fef5e7" stroke="#d68910" stroke-width="1.5" />
<text x="400" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Capacitive (E-field) coupling</text>
<text x="400" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vn = Rv · Cm · dV/dt</text>
<rect x="275" y="160" width="250" height="44" rx="6" fill="#fef5e7" stroke="#d68910" stroke-width="1.5" />
<text x="400" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Inductive (H-field) coupling</text>
<text x="400" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vn = M · dI/dt</text>
<rect x="275" y="220" width="250" height="44" rx="6" fill="#fef5e7" stroke="#d68910" stroke-width="1.5" />
<text x="400" y="239" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Radiated coupling</text>
<text x="400" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">far-field wave (EMI / RFI)</text>
<rect x="610" y="105" width="150" height="110" rx="8" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="685" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Victim Receiver</text>
<text x="685" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RS-485, Ethernet,</text>
<text x="685" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4-20 mA input</text>
<text x="685" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">+ internal thermal noise</text>
<line x1="190" y1="160" x2="273" y2="62" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="190" y1="160" x2="273" y2="122" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="190" y1="160" x2="273" y2="182" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="190" y1="160" x2="273" y2="242" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="525" y1="62" x2="608" y2="160" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="525" y1="122" x2="608" y2="160" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="525" y1="182" x2="608" y2="160" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="525" y1="242" x2="608" y2="160" stroke="#444444" stroke-width="1.5" marker-end="url(#arrowhead)" />
</svg>

The same chain as a flow diagram:

```mermaid
flowchart LR
    S["Noise Source<br/>VFD, relay, radio, adjacent cable"] --> P{"Coupling Path"}
    P --> C1["Conductive<br/>shared impedance, ground loop"]
    P --> C2["Capacitive<br/>E-field, dV/dt"]
    P --> C3["Inductive<br/>H-field, dI/dt"]
    P --> C4["Radiated<br/>far-field EM wave"]
    C1 --> V["Victim Receiver<br/>SNR reduced, BER increased"]
    C2 --> V
    C3 --> V
    C4 --> V
    V --> E["Symptoms: CRC errors, retries,<br/>link drops, wrong analog values"]
```

### 2. Thermal Noise

#### 2.1 Physical Origin

**Thermal noise** (also called **Johnson–Nyquist noise**) comes from the random thermal motion of charge carriers in any resistive material above absolute zero. It is present in every resistor, cable, and semiconductor channel and cannot be eliminated, only reduced by lowering temperature, resistance, or bandwidth.

It is **white noise** (flat power spectral density over the frequencies of interest) with a **Gaussian** amplitude distribution.

#### 2.2 Governing Equations

The open-circuit RMS noise voltage of a resistance $R$ at absolute temperature $T$ over bandwidth $\Delta f$ is:

$$v_{n,rms} = \sqrt{4 k_B T R \Delta f}$$

where $k_B = 1.380649\times10^{-23}\ \text{J/K}$.

The maximum available noise power, independent of $R$, is:

$$P_n = k_B T \Delta f$$

At the conventional reference temperature $T_0 = 290\ \text{K}$, the noise power density is about $-174\ \text{dBm/Hz}$. The noise floor for bandwidth $B$ is:

$$P_{floor,dBm} = -174 + 10\log_{10}(B_{Hz})$$

#### 2.3 Related Intrinsic Noise Types

| Type | Cause | Spectrum | Formula |
| --- | --- | --- | --- |
| Thermal (Johnson) | Carrier thermal agitation | White | $v_n=\sqrt{4k_BTR\Delta f}$ |
| Shot | Discrete charge crossing a junction | White | $i_n=\sqrt{2qI\Delta f}$ |
| Flicker (1/f) | Surface and trap effects in semiconductors | Falls with frequency | Device-specific |
| Burst (popcorn) | Defects in semiconductor junctions | Low-frequency steps | Device-specific |

Here $q = 1.602\times10^{-19}\ \text{C}$. Shot noise matters mainly in photodiode receivers for fiber links. A 1 µA photocurrent over 10 MHz gives $i_n = \sqrt{2(1.602\times10^{-19})(10^{-6})(10^{7})} \approx 1.79\ \text{nA}$.

#### 2.4 Receiver Sensitivity Estimate

For a wireless or RF receiver with noise figure $NF$ and required demodulation SNR:

$$P_{min,dBm} = -174 + 10\log_{10}(B_{Hz}) + NF_{dB} + SNR_{req,dB}$$

**Example**: a 20 MHz channel, 6 dB noise figure, and 10 dB required SNR give $-174 + 73.0 + 6 + 10 \approx -85\ \text{dBm}$ (about $-85$ dBm using the rounded $-174$ dBm/Hz figure).

#### 2.5 Relevance in Industrial Networks

- On wired fieldbuses at typical signal levels (hundreds of millivolts to volts), thermal noise is orders of magnitude below the receiver threshold.
- It matters for low-level sensor front ends (thermocouples, RTDs, strain gauges), high-resolution ADCs, long fiber spans, and wireless links near sensitivity limits.
- Thermal noise scales with $\sqrt{T}$. Between 20 °C (293 K) and 85 °C (358 K) in a hot enclosure, noise voltage increases by about 10.5%.

**Example**

- A 1 kΩ source over 1 MHz at 290 K gives $v_n \approx 4.0\ \mu V_{rms}$.
- A 120 Ω RS-485 termination over 10 MHz gives about $4.4\ \mu V_{rms}$. This is negligible against the ±200 mV receiver threshold defined for RS-485, so thermal noise is never the limiting factor on such a link.
- A 250 Ω current-loop shunt over a 1 kHz bandwidth gives $v_n \approx 63\ \text{nV}_{rms}$. This is negligible against a 1–5 V signal.

**Key Points**

- Thermal noise is unavoidable, white, Gaussian, and proportional to $\sqrt{R\,\Delta f\,T}$.
- Narrowing receiver bandwidth to what the signal needs is the most effective way to reduce it.
- On wired industrial links, thermal noise is rarely the dominant problem. The other three noise sources are.

### 3. Crosstalk

#### 3.1 Definition and Mechanisms

**Crosstalk** is unwanted coupling of signal energy from one circuit (the **aggressor**) into a neighboring circuit (the **victim**) through shared electric or magnetic fields. It occurs between conductor pairs in a cable, adjacent PCB traces, connector pins, and parallel cables in a tray.

**Capacitive (electric-field) coupling.** A mutual capacitance $C_m$ between aggressor and victim injects a current proportional to the aggressor's voltage slew rate. For a victim with impedance $R_v$ to ground and self-capacitance $C_v$:

$$\frac{V_n}{V_a} = \frac{j\omega R_v C_m}{1 + j\omega R_v (C_m + C_v)}$$

For a fast edge and low victim impedance, this simplifies to:

$$V_n \approx R_v C_m \frac{dV_a}{dt}$$

This approximation holds while $R_v \ll 1/(\omega C_m)$. Capacitive crosstalk is worst for **high-impedance** victims and **fast edges**.

**Inductive (magnetic-field) coupling.** A mutual inductance $M$ between aggressor and victim loops induces a series voltage proportional to the aggressor's current slew rate:

$$V_n = M\frac{dI_a}{dt} \quad\text{or}\quad V_n = j\omega M I_a$$

Inductive crosstalk is worst for **large loop areas**, **high current changes** (motor and solenoid circuits), and long parallel runs.

**Example (capacitive)**: a 24 V aggressor edge with 1 µs rise time gives $dV/dt = 24\times10^{6}\ \text{V/s}$. Mutual capacitance $C_m = 10\ \text{pF}$ injects $I = 10^{-11}\times 24\times10^{6} = 240\ \mu\text{A}$.

- Into a 10 kΩ victim, this produces about 2.4 V of noise.
- Into a 100 Ω victim, it produces about 24 mV.

Low-impedance circuits are far less susceptible to capacitive crosstalk.

**Example (inductive)**: $M = 0.5\ \mu\text{H}$ and a 10 A step in 10 µs ($dI/dt = 10^{6}\ \text{A/s}$) gives $V_n = 0.5\ \text{V}$ in the victim loop.

#### 3.2 Twisted-Pair Cabling Crosstalk Metrics

Twisting a pair makes successive loops alternate in orientation, so induced voltages from an external magnetic field cancel. A balanced pair also makes electric-field coupling appear as common-mode, which the receiver rejects. Residual crosstalk comes from unequal twist geometry, loop-area differences, and connector asymmetry.

Cable certification uses these metrics, expressed in dB attenuation (higher means better isolation):

| Metric | Meaning |
| --- | --- |
| **NEXT** | Near-end crosstalk: coupling measured at the same end as the aggressor transmitter. Usually the dominant term. |
| **PSNEXT** | Power-sum NEXT: combined NEXT onto one pair from all other pairs transmitting simultaneously. |
| **FEXT / ACR-F** | Far-end crosstalk, and its level relative to the attenuated signal. |
| **ACR-N** | Attenuation-to-crosstalk ratio: $ACR_N = NEXT - \text{Attenuation}$, a measure of SNR at the receiver. |
| **PSACR** | Power-sum ACR, using PSNEXT. |
| **AXT / PSANEXT** | Alien crosstalk: coupling between neighboring cables rather than pairs in the same cable. Important in dense, bundled runs. |
| **TCL / ELTCTL** | Transverse conversion loss: how much differential signal converts to common-mode (cable balance). |

Power-sum combination of $N$ crosstalk contributors:

$$PSNEXT_{dB} = -10\log_{10}\left(\sum_{i=1}^{N}10^{-NEXT_i/10}\right)$$

**Example**: three adjacent pairs with NEXT of 45, 47, and 50 dB give $PSNEXT = -10\log_{10}(3.162\times10^{-5} + 1.995\times10^{-5} + 1.000\times10^{-5}) \approx 42.1\ \text{dB}$. The power sum is always worse than the worst single pair.

#### 2.3 Cabling Categories

| Category | Rated frequency | Typical industrial use |
| --- | --- | --- |
| Cat5e | 100 MHz | 100BASE-TX industrial Ethernet, many M12 D-coded links |
| Cat6 | 250 MHz | Gigabit links, 4-pair M12 X-coded |
| Cat6A | 500 MHz | 10GBASE-T, high-density backbones |
| Cat7 / Class F | 600 MHz | Fully shielded (S/FTP) installations |
| Cat8 | 2000 MHz | Data-center class; rarely needed in the field |

Exact channel limits for NEXT, PSNEXT, and ACR at each frequency are defined by TIA-568.2 and ISO/IEC 11801. Consult the current edition for numeric limits.

#### 2.4 Crosstalk in Industrial Installations

- **Cable level**: parallel runs of unshielded sensor, analog, and fieldbus cables with 24 V switching or motor cables in one tray.
- **Connector level**: unshielded or poorly shielded pin fields in M12, RJ45, and screw-terminal blocks. Crosstalk concentrates where twist is lost.
- **PCB level**: closely spaced parallel traces on I/O modules, backplanes, and PHY interfaces.

PCB crosstalk falls rapidly with trace spacing $D$ relative to height $h$ above the reference plane. A common approximation (microstrip) is proportional to $1/(1+(D/h)^2)$. The "3W rule" (center-to-center spacing of at least three trace widths) is a widely used rule of thumb [Inference: it reduces crosstalk substantially but does not guarantee a specific dB level].

#### 3.5 Mitigation

- Use twisted, balanced pairs and keep twist right up to the termination point.
- Segregate cable classes (power, control, analog, communication) and cross them at 90° when crossing is unavoidable.
- Use shielded cable (F/UTP, S/FTP, shielded fieldbus cable) and metallic tray separators.
- Reduce aggressor edge rates where possible (slew-rate limiting on drivers, lower VFD carrier or dv/dt filtering).
- Lower victim impedance where the interface allows (for example, current-loop signaling rather than high-impedance voltage inputs).
- On PCBs, widen spacing, add guard traces tied to ground at intervals, route on separate layers orthogonally, and keep return paths continuous.

**Key Points**

- Capacitive coupling scales with $dV/dt$ and victim impedance. Inductive coupling scales with $dI/dt$ and loop area.
- NEXT and PSNEXT characterize crosstalk in certified cabling. ACR-N approximates the resulting SNR at the receiver.
- Alien crosstalk between bundled cables cannot be fixed by the cable's own twist. It requires shielding, spacing, or higher-category cabling.

### 4. Electromagnetic Interference (EMI)

#### 4.1 Definition and Industrial Sources

**Electromagnetic interference (EMI)** is any electromagnetic disturbance that degrades the performance of a device, system, or communication link. It covers the entire spectrum from power-frequency fields to microwave frequencies, and can be continuous or transient.

| Source | Typical character |
| --- | --- |
| Variable-frequency drives (PWM inverters) | Broadband, high dv/dt edges (kV/µs range), strong common-mode currents through motor cable and ground |
| Switching power supplies | Harmonics of the switching frequency, conducted onto the supply and radiated |
| Contactors, relays, solenoids | Burst transients from arcing and inductive kickback |
| Welding equipment | High-energy broadband bursts, intense low-frequency magnetic fields |
| Electrostatic discharge (ESD) | Very fast transient, kV-level, nanosecond rise time |
| Lightning and switching surges | High-energy, microsecond-scale transients on long cables |
| Ground potential differences | Low-frequency common-mode voltage between separated equipment |

#### 4.2 Coupling Mechanisms

1. **Conductive (common-impedance) coupling.** Noise currents flowing through shared impedance (a ground conductor, power supply wiring) create voltage drops that appear in other circuits.
2. **Capacitive coupling.** Electric field coupling between conductors, as in crosstalk but from a plant source.
3. **Inductive coupling.** Magnetic field coupling into loops formed by cables and grounds.
4. **Radiated coupling.** Electromagnetic waves induce voltages and currents on cables, which act as antennas.

The distinction between near field and far field depends on the wavelength $\lambda = c/f$. The boundary is approximately:

$$r \approx \frac{\lambda}{2\pi}$$

At 30 MHz, $\lambda = 10\ \text{m}$ and the boundary is about 1.6 m. Inside this distance, field behavior depends on the source type (high-current sources are magnetic-dominant, high-voltage sources electric-dominant). Beyond it, the field is a plane wave with fixed $E/H$ ratio of about 377 Ω in free space.

#### 4.3 Common-Mode Currents and Cable Radiation

Cables rarely radiate or pick up noise through their differential signal. They do so through **common-mode current** flowing along both conductors and the shield in the same direction. A common-mode current of only a few microamperes on a cable can fail radiated-emission limits, and conversely an ambient field drives common-mode current onto the cable.

Common-mode current on shield and conductors is the quantity to measure and suppress. Typical suppression methods are **common-mode chokes** (ferrite or nanocrystalline), **ferrite clamps** on cables, **Y-capacitors** to the chassis, and **galvanic isolation**.

#### 4.4 Shielding

Shielding effectiveness (SE) of a barrier is the sum of absorption loss $A$, reflection loss $R$, and a correction term $B$ for multiple reflections:

$$SE_{dB} = A + R + B$$

For cables, the more useful figure is the **transfer impedance** $Z_T$, the ratio of the voltage induced on the inner conductors per unit length to the current flowing on the shield surface. **Lower $Z_T$ means better shielding.**

- **Braid shields** give lower $Z_T$ at low and mid frequencies and good flexibility.
- **Foil shields** give complete coverage at high frequencies but are thin and rely on a drain wire.
- **Combined foil plus braid** gives the best broadband performance.
- Magnetic shielding at low frequency requires shield current flow (shield grounded at both ends) or high-permeability materials. Above the shield's cutoff frequency $f_c = R_s/(2\pi L_s)$, a shield grounded at both ends carries return current that cancels the interfering magnetic flux.

**Shield termination matters more than shield construction.** A shield connected through a long "pigtail" wire loses its effectiveness at high frequency, because the pigtail's inductance (roughly 10 nH/cm as a rule of thumb) forms an impedance $Z = j\omega L$:

- A 5 cm pigtail is about 50 nH.
- At 100 MHz, that impedance is $2\pi(10^{8})(50\times10^{-9}) \approx 31\ \Omega$, which defeats the shield.

Use a **360° bonding clamp or EMC-style gland** at the entry to the enclosure or at the connector shell.

#### 4.5 Grounding and Ground Loops

When shielded cable connects equipment at different ground potentials and the shield is bonded at both ends, the **ground potential difference** $V_g$ drives a current $I = V_g/R_{loop}$ through the shield. At power frequency this induces hum into the signal conductors through the shield's finite transfer impedance.

Common approaches:

- **Equipotential bonding**: a meshed, low-impedance bonding network (cable trays, structure, ground grid) so $V_g$ stays small. This is preferred in industrial installations.
- **Shield grounded at both ends** for high-frequency protection when the bonding network is good.
- **Hybrid grounding**: one end bonded directly, the other end bonded through a capacitor. This blocks low-frequency ground-loop current but gives high-frequency shield continuity.
- **Galvanic isolation** (transformers, optocouplers, digital isolators, isolated RS-485 transceivers, fiber) breaks the ground loop entirely.

#### 4.6 Standards and Immunity Tests

Industrial equipment is qualified against emission and immunity standards. Representative ones:

| Standard | Purpose |
| --- | --- |
| IEC 61000-6-2 | Generic immunity requirements for industrial environments |
| IEC 61000-6-4 | Generic emission requirements for industrial environments |
| CISPR 11 / EN 55011 | Emission limits for industrial, scientific, and medical (ISM) equipment |
| IEC 61000-4-2 | ESD immunity |
| IEC 61000-4-3 | Radiated RF electromagnetic field immunity |
| IEC 61000-4-4 | Electrical fast transient (EFT/burst) immunity |
| IEC 61000-4-5 | Surge immunity |
| IEC 61000-4-6 | Conducted RF immunity (induced on cables) |
| IEC 61000-4-8 | Power-frequency magnetic field immunity |
| EN 50174-2, IEC 61918, ISO/IEC 11801-3 | Installation practices and industrial-premises cabling |

Test severity levels (for example, kV for ESD and EFT, V/m for radiated fields) vary by standard edition, port type, and product standard. Verify against the edition applicable to the product.

**Key Points**

- EMI reaches a link by conduction, capacitive and inductive coupling, and radiation. Identify the dominant path before choosing a fix.
- Common-mode current on cables is the central quantity. Chokes, shielding with 360° termination, isolation, and equipotential bonding all target it.
- Shield termination quality usually matters more than shield material.

### 5. Radio-Frequency Interference (RFI)

#### 5.1 Definition and Sources

**Radio-frequency interference (RFI)** is EMI whose energy lies in the radio-frequency portion of the spectrum (roughly tens of kHz to several GHz) and is typically **narrowband** (concentrated at one or a few carrier frequencies) rather than broadband.

| Source | Frequency region |
| --- | --- |
| AM / FM / TV broadcast | kHz to hundreds of MHz |
| Handheld two-way radios | VHF/UHF (tens to hundreds of MHz) |
| Cellular base stations and handsets | Hundreds of MHz to several GHz |
| Wi-Fi, Bluetooth, other 2.4 GHz and 5 GHz devices | GHz range |
| Industrial wireless (for example WirelessHART, ISA100) | 2.4 GHz ISM |
| RF heating, induction heating, RF welding | kHz to tens of MHz, plus harmonics |

#### 5.2 How RFI Corrupts Wired Signals

A cable is an efficient antenna when its length approaches a significant fraction of the wavelength. A quarter-wave resonance occurs at:

$$\ell_{res} \approx \frac{\lambda}{4} = \frac{c}{4f}$$

in free space. The velocity factor in cable insulation shortens the electrical length for the same physical length.

| Frequency | Free-space $\lambda$ | $\lambda/4$ |
| --- | --- | --- |
| 30 MHz | 10 m | 2.5 m |
| 150 MHz | 2 m | 0.5 m |
| 450 MHz | 0.67 m | 0.17 m |
| 2.4 GHz | 12.5 cm | 3.1 cm |

An order-of-magnitude estimate of open-circuit induced voltage on an electrically short cable is $V_{oc} \approx E\,h_{eff}$, where $h_{eff}$ is the effective antenna height, at most the cable length. A 10 V/m field acting over an effective height of 1 m suggests volts of open-circuit common-mode voltage [Inference: an upper-bound estimate; actual voltage at receiver terminals is much lower because of loading, shielding, and filtering].

**The rectification problem.** Even when the RF frequency is far above the signal bandwidth, semiconductor junctions (op-amp inputs, ESD diodes, transistor base-emitter junctions) can **rectify** (demodulate) the RF, producing a DC offset or an audio-frequency envelope inside the passband. A 4–20 mA transmitter or analog input module near a handheld radio can show a steady reading error that appears and disappears with the radio keying, even though the radio frequency is hundreds of MHz.

#### 5.3 Enclosure Leakage

Apertures in an enclosure (seams, vents, cable entries) leak RF. For a slot of maximum dimension $l$, a first-order estimate of shielding effectiveness is:

$$SE_{dB} \approx 20\log_{10}\left(\frac{\lambda}{2l}\right)$$

At 1 GHz ($\lambda = 30\ \text{cm}$), a 1 cm slot gives about 23.5 dB. A slot longer than $\lambda/2$ gives essentially no shielding. A common design target keeps the maximum aperture dimension below $\lambda/20$ at the highest frequency of concern.

#### 5.4 Filtering at the Interface

A balanced input filter attenuates RFI before it reaches the receiver. A common topology uses two series resistors $R$, a differential capacitor $C_d$ between the conductors, and two common-mode capacitors $C_{cm}$ to ground:

$$f_{c,diff} = \frac{1}{2\pi (2R)\left(C_d + \frac{C_{cm}}{2}\right)}, \qquad f_{c,cm} = \frac{1}{2\pi R C_{cm}}$$

**Example**: $R = 1\ \text{k}\Omega$, $C_d = 10\ \text{nF}$, $C_{cm} = 1\ \text{nF}$ gives $f_{c,diff} \approx 7.6\ \text{kHz}$ and $f_{c,cm} \approx 159\ \text{kHz}$.

The differential corner must stay well above the signal bandwidth of the link, and component tolerances should be matched (for example, 1% or better for the common-mode capacitors) to avoid creating mode conversion. This design suits low-speed analog inputs. It is far too slow for a fieldbus, where ferrites, common-mode chokes, and small-value capacitors are used instead.

#### 5.5 Mitigation Summary

- Shielded cable with 360° termination at connectors and enclosure entries.
- Feed-through capacitors or filtered connectors at enclosure boundaries.
- Ferrite beads and clamps on cables, selected for impedance at the interfering frequency.
- Keep transmitters (handheld radios, antennas) away from sensitive equipment and cable runs.
- Shorten cable runs and avoid stubs that create resonances.
- Use fiber-optic links in high-RF environments.
- For wireless networks, perform a spectrum survey and use frequency-hopping or channel-planning to coexist with other 2.4 GHz and 5 GHz users.

**Key Points**

- RFI is narrowband EMI in the radio band. Its coupling is dominated by cables acting as antennas.
- Semiconductor rectification converts out-of-band RF into in-band errors, which explains why a radio can disturb a slow analog loop.
- Resonant cable lengths, enclosure apertures, and unfiltered interfaces are the usual weak points.

### 6. Comparison of the Four Noise Sources

| Aspect | Thermal | Crosstalk | EMI | RFI |
| --- | --- | --- | --- | --- |
| Origin | Carrier agitation in resistances | Neighboring signals in the same system | Plant equipment, transients, ground differences | Radio emitters, wireless devices, RF equipment |
| Spectrum | Flat (white) | Follows aggressor spectrum, rises with frequency | Broadband and/or transient | Narrowband carriers |
| Controllable at source? | No (only T, R, B) | Yes, through layout and cabling | Partly (filters, slew-rate control) | Rarely (external transmitters) |
| Dominant coupling | Internal | Capacitive and inductive | Conducted, near-field, radiated | Radiated onto cables |
| Typical victims | Low-level sensors, receivers near sensitivity | Parallel cables, connectors, adjacent PCB traces | All interfaces, especially high-impedance and unshielded | Analog inputs, long cables, wireless links |
| Key defenses | Limit bandwidth, low-noise design | Twisted pairs, spacing, shielding, balance | Shielding, grounding, filtering, isolation | Shielding, ferrites, filtering, distance, fiber |

### 7. Effects on Industrial Communication Technologies

| Technology | Noise-related behavior | Typical defenses |
| --- | --- | --- |
| 4–20 mA and HART | Current signaling tolerates series voltage drops, but RFI rectification can shift readings. HART's 1200/2200 Hz FSK band overlaps drive and switching harmonics. | Twisted shielded pair, input RC filters, loop isolators |
| RS-485 (Modbus RTU, PROFIBUS DP) | Receiver threshold of ±200 mV and common-mode range of −7 V to +12 V. Noise causes CRC errors, framing errors, and retries. | Shielded twisted pair, correct termination and biasing, isolated transceivers, common-mode chokes |
| CAN / CANopen / DeviceNet | Differential signaling with 120 Ω termination. Error frames and fault confinement react to noise bursts, which can drive a node bus-off. | Shielded twisted pair, correct termination, proper grounding |
| Industrial Ethernet (PROFINET, EtherNet/IP, EtherCAT) | Pulse transformers provide galvanic isolation and common-mode rejection. Noise appears as FCS/CRC errors, alignment errors, link flaps. | Shielded cable (S/FTP, F/UTP), M12 or shielded RJ45 with 360° termination, segregation, fiber for long or noisy runs |
| Fiber optic | Immune to EMI and RFI in the medium. Receiver electronics still have thermal and shot noise limits. | Use for noisy routes and between buildings |
| Industrial wireless | Subject to thermal noise floor, co-channel interference, and RFI from other 2.4/5 GHz users | Channel planning, hopping, spectrum survey |

Behavior details (retry policy, error counters, bus-off recovery) differ between protocol stacks and vendor implementations.

### 8. Measurement and Diagnostics

**Tools**

- **Oscilloscope** with a differential probe or properly bandwidth-matched probes, using FFT to view noise spectrum and trigger on bursts.
- **Spectrum analyzer** with near-field probes to locate emitting sources and cable leakage.
- **Line impedance stabilization network (LISN)** for conducted-emission measurements.
- **Current probe (clamp)** around the whole cable to measure common-mode current.
- **Cable certifier** for NEXT, PSNEXT, ACR, return loss, and alien crosstalk.
- **Protocol diagnostics**: Ethernet FCS error counters, PROFIBUS diagnostic repeaters and bus analyzers, CAN error counters, Modbus CRC error rates.
- **BER testers** and eye-diagram analysis for high-speed links.

**Systematic troubleshooting**

```mermaid
flowchart TD
    A["Intermittent communication errors"] --> B{"Errors correlate with a machine event?"}
    B -- "Yes" --> C["Suspect EMI: VFD, contactor, welder, ESD<br/>Check shield termination, grounding, segregation"]
    B -- "No" --> D{"Errors depend on cable length or data rate?"}
    D -- "Yes" --> E["Suspect attenuation and crosstalk<br/>Certify cable: NEXT, ACR, alien crosstalk"]
    D -- "No" --> F{"Errors correlate with radio use or time of day?"}
    F -- "Yes" --> G["Suspect RFI<br/>Survey spectrum, add filtering, shielded connectors"]
    F -- "No" --> H["Check thermal and marginal SNR<br/>Termination, connectors, temperature, receiver margin"]
```

### 9. Practical Example: Noise Calculators

The following Python script computes thermal noise, power-sum crosstalk, capacitive and inductive crosstalk voltages, and Shannon capacity.

```python
import math

K_B = 1.380649e-23  # Boltzmann constant, J/K


def thermal_noise_vrms(r_ohm, bw_hz, temp_k=290.0):
    """Open-circuit Johnson-Nyquist noise voltage (V rms)."""
    return math.sqrt(4 * K_B * temp_k * r_ohm * bw_hz)


def thermal_noise_dbm(bw_hz, temp_k=290.0):
    """Available thermal noise power in dBm over bandwidth bw_hz."""
    p_watts = K_B * temp_k * bw_hz
    return 10 * math.log10(p_watts / 1e-3)


def receiver_sensitivity_dbm(bw_hz, nf_db, snr_req_db, temp_k=290.0):
    return thermal_noise_dbm(bw_hz, temp_k) + nf_db + snr_req_db


def psnext_db(next_values_db):
    """Power-sum NEXT from individual NEXT values (dB, positive)."""
    total = sum(10 ** (-n / 10) for n in next_values_db)
    return -10 * math.log10(total)


def capacitive_crosstalk_v(c_m_f, r_victim_ohm, dv_dt):
    """Low-impedance approximation: Vn = Rv * Cm * dV/dt."""
    return r_victim_ohm * c_m_f * dv_dt


def inductive_crosstalk_v(m_h, di_dt):
    """Vn = M * dI/dt."""
    return m_h * di_dt


def shannon_capacity_bps(bw_hz, snr_db):
    snr_lin = 10 ** (snr_db / 10)
    return bw_hz * math.log2(1 + snr_lin)


v = thermal_noise_vrms(1_000, 1e6)
print(f"1 kOhm, 1 MHz thermal noise: {v * 1e6:.3f} uV rms")
print(f"Thermal floor, 100 MHz BW: {thermal_noise_dbm(100e6):.2f} dBm")
print(f"Receiver sensitivity (20 MHz, NF 6 dB, SNR 10 dB): "
      f"{receiver_sensitivity_dbm(20e6, 6, 10):.2f} dBm")
print(f"PSNEXT of [45, 47, 50] dB: {psnext_db([45, 47, 50]):.2f} dB")
print(f"Capacitive crosstalk, 10 kOhm victim: "
      f"{capacitive_crosstalk_v(10e-12, 10e3, 24e6):.3f} V")
print(f"Capacitive crosstalk, 100 Ohm victim: "
      f"{capacitive_crosstalk_v(10e-12, 100, 24e6):.3f} V")
print(f"Inductive crosstalk: {inductive_crosstalk_v(0.5e-6, 1e6):.3f} V")
print(f"Shannon capacity, 20 MHz @ 30 dB SNR: "
      f"{shannon_capacity_bps(20e6, 30) / 1e6:.2f} Mbit/s")
print(f"Shannon capacity, 20 MHz @ 10 dB SNR: "
      f"{shannon_capacity_bps(20e6, 10) / 1e6:.2f} Mbit/s")
```

**Output**

```text
1 kOhm, 1 MHz thermal noise: 4.002 uV rms
Thermal floor, 100 MHz BW: -93.98 dBm
Receiver sensitivity (20 MHz, NF 6 dB, SNR 10 dB): -84.96 dBm
PSNEXT of [45, 47, 50] dB: 42.11 dB
Capacitive crosstalk, 10 kOhm victim: 2.400 V
Capacitive crosstalk, 100 Ohm victim: 0.024 V
Inductive crosstalk: 0.500 V
Shannon capacity, 20 MHz @ 30 dB SNR: 199.34 Mbit/s
Shannon capacity, 20 MHz @ 10 dB SNR: 69.19 Mbit/s
```

### 10. Worked Scenario: RS-485 Link Near a VFD

**Situation.** A 120 m shielded-twisted-pair RS-485 link (Modbus RTU at 115.2 kbit/s) runs alongside the motor cable of a variable-frequency drive for 5 m. CRC errors appear only while the drive runs above a certain speed.

**Analysis (illustrative, order-of-magnitude values) [Inference]**

1. The drive's output edges are on the order of 5 kV/µs ($5\times10^{9}\ \text{V/s}$). A parasitic coupling capacitance of 1 pF to the bus cable injects about $10^{-12}\times5\times10^{9} = 5\ \text{mA}$ of common-mode current.
2. A balanced receiver rejects most of this. If mode conversion is about −40 dB (1% imbalance), only about 1% of the common-mode disturbance appears as differential noise.
3. Real failures typically involve larger coupling (longer parallel run, unshielded segments), imbalance from poor termination or a stub, a shield connected by a pigtail, and a ground potential difference that pushes common-mode voltage near the receiver limits.

**Corrective actions (in typical order of cost and effectiveness)**

1. Verify termination (120 Ω at both ends only) and fail-safe biasing. Remove stubs.
2. Use a continuous shield with 360° terminations at both connectors and verify shield continuity through splices and terminal blocks.
3. Separate the bus cable from the motor cable, cross at 90° if necessary, or place them in separate grounded metal trays.
4. Use a shielded, symmetrical motor cable terminated 360° at the drive and motor.
5. Add a common-mode choke on the bus at the affected node, and a dv/dt or sine filter at the drive output.
6. Improve equipotential bonding between drive, motor, and bus nodes. If ground potential differences remain, use isolated RS-485 transceivers.
7. If the drive allows, test with a reduced carrier frequency or slower edge setting to confirm the cause.

Behavior varies with installation. Confirm each change with CRC error counters over a long observation window.

### 11. Layered Mitigation Strategy

| Layer | Measures |
| --- | --- |
| Design | Differential signaling, slew-rate-limited drivers, balanced layouts, low-impedance interfaces, adequate margin |
| Cabling | Twisted pair, appropriate category, shielded types, short runs, no unnecessary stubs |
| Segregation | Separate power, control, analog, and communication routes. Use metallic separators and 90° crossings. Typical rule of thumb is tens of centimeters for parallel unshielded runs [Inference: verify against EN 50174-2 or IEC 61918 and vendor guidelines] |
| Grounding and bonding | Meshed equipotential bonding, short low-impedance connections, appropriate shield grounding scheme |
| Shielding | 360° terminations, filtered connectors, enclosures with controlled apertures |
| Filtering | Common-mode chokes, ferrites, RC filters, feed-through capacitors, line filters at drives |
| Isolation | Isolated transceivers, optocouplers, transformers, fiber-optic links |
| Verification | Cable certification, immunity and emission testing, protocol error monitoring |

**Conclusion**

Thermal noise is a fixed physical floor that matters for sensitive front ends and wireless links, while crosstalk, EMI, and RFI are the practical causes of industrial communication faults. All three external sources reach a link through the same few paths (conductive, capacitive, inductive, radiated), and most of the energy arrives as common-mode current on cables. The reliable defense is layered: balanced differential signaling, well-terminated shielded twisted-pair cabling, disciplined segregation, equipotential bonding with 360° shield termination, filtering, and isolation or fiber where the environment demands it. Measuring error counters and noise directly turns noise control from guesswork into a repeatable engineering process.

**Related Topics**

- Differential Signaling and Common-Mode Rejection
- Transmission Line Theory, Characteristic Impedance, and Termination
- Signal Attenuation, Dispersion, and Reflections
- Grounding, Bonding, and Shield Termination Practices
- Galvanic Isolation Techniques (Transformers, Optocouplers, Digital Isolators)
- RS-485 Physical Layer Design and Biasing
- Industrial Ethernet Cabling and Connector Standards (M12, RJ45, Cat5e/6/6A)
- EMC Standards and Compliance Testing (IEC 61000 Series, CISPR 11)
- Surge, ESD, and Transient Protection Devices
- Bit Error Rate, Eye Diagrams, and Link Margin
- Fiber-Optic Links for Electrically Noisy Environments
- Wireless Coexistence and Spectrum Planning in Industrial Environments