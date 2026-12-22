## Signal Conditioning and Analog Front Ends


### Purpose and Scope

**Signal conditioning** is the set of analog (and mixed-signal) operations that convert a raw sensor output into a clean, correctly scaled, bandwidth-limited voltage that an **analog-to-digital converter (ADC)** can digitize with known accuracy. The **analog front end (AFE)** is the circuitry between the sensor connector and the ADC input, sometimes integrated into one device (for example a bridge-sensor ΣΔ ADC with a built-in instrumentation amplifier, excitation and reference).

In robotics and automation, sensor signals span nine or more orders of magnitude in amplitude and many decades in bandwidth. A thermocouple delivers tens of µV per °C. A motor shunt delivers 100 mV riding on a 48 V PWM-switching common-mode voltage. A strain-gauge load cell delivers a 10 mV full-scale signal that must resolve to microvolts. A photodiode delivers nanoamps. All of them must be measured while sharing a chassis with servo drives, brakes and radios.

| Function | Purpose |
| --- | --- |
| Amplification and level shifting | Match the sensor span to the ADC input range |
| Excitation and biasing | Power passive sensors (bridges, RTDs, potentiometers) and provide bias-current return paths |
| Filtering | Limit noise bandwidth, reject interference and prevent aliasing |
| Protection | Survive overvoltage, ESD, miswiring and transients |
| Isolation | Break ground loops and cross safety barriers |
| Linearization and compensation | Correct nonlinearity, offset, gain and temperature drift |
| Conversion interface | Drive the ADC and supply a quiet reference |

**Key Points**

- Front-end performance is usually limited by the **first stage**. Noise, offset and drift introduced there are amplified by every later stage, while later-stage errors are divided by the preceding gain.
- Accuracy is an **error budget**, not a single number. Offset, gain, nonlinearity, noise, drift and interference must be combined (typically by root-sum-square for independent terms) and compared with the requirement.
- Resolution is not accuracy. A 24-bit converter cannot deliver 24 meaningful bits if the sensor, reference, noise or layout limit the signal chain to 16.

---

### Signal Chain Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img" aria-label="Analog signal chain from sensor to digital processor">
<rect x="0" y="0" width="860" height="330" fill="#ffffff" stroke="#999999" />
<text x="430" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#000000">Analog Signal Chain (svg_diagram)</text>
<rect x="18" y="80" width="104" height="80" rx="6" fill="#fff3e0" stroke="#b36b00" stroke-width="2" />
<text x="70" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Sensor</text>
<text x="70" y="126" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">Bridge, RTD, TC,</text>
<text x="70" y="140" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">shunt, photodiode</text>
<rect x="138" y="80" width="104" height="80" rx="6" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="190" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Protection</text>
<text x="190" y="126" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">TVS, series R,</text>
<text x="190" y="140" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">RFI filter</text>
<rect x="258" y="80" width="104" height="80" rx="6" fill="#e6f0ff" stroke="#1f4e9c" stroke-width="2" />
<text x="310" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">In-Amp / PGA</text>
<text x="310" y="126" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">Gain, CMRR,</text>
<text x="310" y="140" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">level shift</text>
<rect x="378" y="80" width="104" height="80" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="430" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Anti-Alias</text>
<text x="430" y="126" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">Low-pass filter,</text>
<text x="430" y="140" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">noise bandwidth</text>
<rect x="498" y="80" width="104" height="80" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="550" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">ADC Driver</text>
<text x="550" y="126" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">Buffer, RC</text>
<text x="550" y="140" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">charge bucket</text>
<rect x="618" y="80" width="104" height="80" rx="6" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="670" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">ADC</text>
<text x="670" y="126" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">SAR, delta-sigma,</text>
<text x="670" y="140" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">pipeline</text>
<rect x="738" y="80" width="104" height="80" rx="6" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="790" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Digital Side</text>
<text x="790" y="126" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">Isolator, MCU/FPGA,</text>
<text x="790" y="140" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">digital filter</text>
<line x1="122" y1="120" x2="138" y2="120" stroke="#000000" stroke-width="2" marker-end="url(#arr)" />
<line x1="242" y1="120" x2="258" y2="120" stroke="#000000" stroke-width="2" marker-end="url(#arr)" />
<line x1="362" y1="120" x2="378" y2="120" stroke="#000000" stroke-width="2" marker-end="url(#arr)" />
<line x1="482" y1="120" x2="498" y2="120" stroke="#000000" stroke-width="2" marker-end="url(#arr)" />
<line x1="602" y1="120" x2="618" y2="120" stroke="#000000" stroke-width="2" marker-end="url(#arr)" />
<line x1="722" y1="120" x2="738" y2="120" stroke="#000000" stroke-width="2" marker-end="url(#arr)" />
<rect x="18" y="210" width="104" height="50" rx="6" fill="#fffde7" stroke="#f9a825" stroke-width="2" />
<text x="70" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Excitation</text>
<text x="70" y="248" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">Voltage or current</text>
<rect x="498" y="210" width="104" height="50" rx="6" fill="#fffde7" stroke="#f9a825" stroke-width="2" />
<text x="550" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Reference</text>
<text x="550" y="248" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">Low noise, low drift</text>
<rect x="738" y="210" width="104" height="50" rx="6" fill="#fffde7" stroke="#f9a825" stroke-width="2" />
<text x="790" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Timing</text>
<text x="790" y="248" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#000000">Clock, sync trigger</text>
<line x1="70" y1="210" x2="70" y2="160" stroke="#000000" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<line x1="550" y1="210" x2="635" y2="160" stroke="#000000" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<line x1="790" y1="210" x2="700" y2="160" stroke="#000000" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="430" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Solid arrows: signal path. Dashed arrows: supporting excitation, reference and timing.</text>
<text x="430" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Noise, drift and error budgets apply across every stage.</text>
</svg>

#### Design Flow

```mermaid
flowchart TD
    A["Define measurand: range, resolution, bandwidth, accuracy, environment"] --> B["Characterize sensor: output type, impedance, sensitivity, excitation, noise"]
    B --> C["Select topology: voltage, current, ratiometric, differential, isolated"]
    C --> D["Gain and range planning: map full scale to ADC input with headroom"]
    D --> E["Noise budget: source, amplifier, filter, ADC, reference"]
    E --> F["Filter design: anti-alias, noise bandwidth, phase and group delay"]
    F --> G["Protection and RFI: clamps, series R, common-mode and differential filters"]
    G --> H["ADC and reference selection, driver design, sampling synchronization"]
    H --> I["Layout and grounding: guarding, Kelvin, zoning, isolation barrier"]
    I --> J["Prototype verification: shorted-input noise, FFT, step response, temperature sweep"]
    J --> K{"Budget met?"}
    K -- "No" --> E
    K -- "Yes" --> L["Calibration strategy and production test"]
```

---

### Sensor Interface Characteristics

The interface circuit is determined by the sensor's output type, source impedance and required excitation.

| Sensor | Output | Typical signal level | Key front-end challenge |
| --- | --- | --- | --- |
| **Strain-gauge bridge / load cell** | Differential voltage, ratiometric to excitation | 1 to 3 mV/V (for example 10 mV at 5 V excitation) | Microvolt resolution, offset drift, lead resistance |
| **RTD (Pt100/Pt1000)** | Resistance | 0.385 Ω/°C (Pt100 near 0 °C) | Excitation current, lead resistance, self-heating |
| **Thermistor (NTC)** | Resistance, strongly nonlinear | Large resistance change | Linearization, self-heating |
| **Thermocouple** | Differential voltage | Tens of µV/°C (type K about 41 µV/°C) | Cold-junction compensation, bias return, noise pickup |
| **Current shunt** | Differential voltage with large common-mode | 10 to 250 mV | Common-mode range, PWM edge rejection, thermal errors |
| **Hall / fluxgate current sensor** | Voltage or current | Hundreds of mV to V | Offset drift, magnetic interference |
| **Photodiode** | Current | pA to mA | Transimpedance stability, leakage, bandwidth |
| **Sin/cos encoder** | Differential analog pair (about 1 V peak-to-peak) | 0.5 to 1.2 V p-p | Offset, amplitude and phase mismatch, interpolation |
| **Resolver / LVDT** | AC-modulated amplitude | Volts, carrier 1 to 20 kHz | Demodulation, phase alignment |
| **Piezoelectric / IEPE accelerometer** | AC voltage on constant-current line | mV/g | Constant-current supply, AC coupling |
| **MEMS accelerometer / gyro** | Often digital, sometimes analog | Sensor-dependent | Supply noise, sampling synchronization |
| **4–20 mA transmitter** | Loop current | 4 to 20 mA | Loop power, sense resistor, fault detection |
| **Potentiometer** | Ratiometric voltage | 0 to excitation | Wiper noise, wear, loading |

---

### Noise, Accuracy and Resolution Fundamentals

#### Noise Sources

| Source | Character | Spectral form | Mitigation |
| --- | --- | --- | --- |
| **Thermal (Johnson) noise** | Fundamental, from any resistance | White, $e_n=\sqrt{4kTR}$ V/√Hz | Lower source and feedback resistances, limit bandwidth |
| **Shot noise** | Current flowing across a junction | White, $i_n=\sqrt{2qI}$ A/√Hz | Lower bias currents |
| **Flicker (1/f) noise** | Device imperfections | Rises at low frequency | Chopper or zero-drift amplifiers, larger input devices |
| **Quantization noise** | ADC resolution | White within the Nyquist band | Oversampling, higher-resolution ADC |
| **Interference** | Mains, switching, RF | Narrowband or impulsive | Shielding, filtering, differential signaling |
| **Reference and supply noise** | Couples into gain or offset | Broadband and low-frequency | Low-noise reference, PSRR, ratiometric design |

**Example**

A 350 Ω bridge (output resistance 350 Ω) at 300 K has thermal noise density

$$e_n=\sqrt{4kTR}=\sqrt{(1.66\times10^{-20})(350)}\approx2.4\ \text{nV}/\sqrt{\text{Hz}}$$

#### Total Input-Referred Noise

For an amplifier with voltage noise density $e_n$, current noise density $i_n$ and source resistance $R_s$:

$$e_{n,tot}=\sqrt{e_n^{2}+(i_nR_s)^{2}+4kTR_s}$$

Integrate over the **equivalent noise bandwidth (ENBW)** of the complete chain:

$$v_{n,rms}=e_{n,tot}\sqrt{\text{ENBW}}$$

For a single-pole low-pass filter with corner $f_c$, $\text{ENBW}=\tfrac{\pi}{2}f_c\approx1.57f_c$. Higher-order Butterworth filters approach $f_c$. Peak-to-peak noise is commonly estimated as about 6.6 times the rms value for Gaussian noise (containing the peaks about 99.9% of the time).

**Key Points**

- Match the amplifier to the source impedance. Low-impedance sources favor bipolar-input amplifiers (low $e_n$), while high-impedance sources favor JFET or CMOS inputs (low $i_n$).
- Bandwidth reduction is the most direct way to reduce noise, but only for noise outside the signal band. Noise inside the signal band needs better devices, lower source impedance, or averaging.
- Chopper and zero-drift amplifiers remove flicker noise and offset but can introduce switching ripple and charge-injection artifacts at the chopping frequency.

#### ADC Resolution Metrics

For an ideal $N$-bit converter, the least significant bit (LSB) and ideal signal-to-noise ratio for a full-scale sine are

$$\text{LSB}=\frac{V_{ref}}{2^{N}},\qquad \text{SNR}_{ideal}=6.02N+1.76\ \text{dB}$$

Real converters are characterized by SINAD (signal-to-noise-and-distortion ratio), from which the **effective number of bits** follows:

$$\text{ENOB}=\frac{\text{SINAD}-1.76}{6.02}$$

**Example**

A converter measured at SINAD = 86 dB gives $\text{ENOB}=(86-1.76)/6.02\approx14.0$ bits, even if the part is marketed as 16-bit. A 16-bit ADC with $V_{ref}=3.3\ \text{V}$ has $\text{LSB}\approx50.4\ \mu\text{V}$.

**Noise-free resolution** for DC measurements is the number of counts not disturbed by noise (peak-to-peak), often quoted for ΣΔ converters by data rate and gain. **Dynamic range** and **accuracy** are separate concepts, and gain error, offset, INL and drift must be budgeted individually.

---

### Amplification

#### Op-Amp Error Sources

| Parameter | Effect | Remedy |
| --- | --- | --- |
| **Input offset voltage ($V_{os}$)** | Output error $G\cdot V_{os}$; drifts with temperature | Zero-drift amplifier, calibration, auto-zero |
| **Input bias / offset current** | $I_bR_s$ error; bias needs a DC return path | Match source impedances, use low-bias inputs |
| **Gain-bandwidth product (GBW)** | Closed-loop bandwidth $\approx\text{GBW}/G$ | Choose GBW with margin over signal bandwidth times gain |
| **Slew rate** | Distortion on large, fast signals | Adequate slew for the full-scale, full-bandwidth signal |
| **CMRR / PSRR** | Conversion of common-mode or supply noise to the output | High-CMRR in-amps, regulated and filtered supplies |
| **Input and output range** | Saturation and crossover distortion | Rail-to-rail types, correct headroom and level shifts |
| **Output drive and capacitive loading** | Instability, ringing | Isolation resistor at the output, appropriate compensation |

Refer offsets to the input when budgeting. A $V_{os}$ of 50 µV on a chain for a 10 mV full-scale bridge equals 0.5% of full scale, which demands offset calibration (zeroing or tare).

#### Instrumentation Amplifiers

An **instrumentation amplifier (in-amp)** is a differential amplifier with high input impedance, a single-resistor gain setting and high common-mode rejection. **Common-mode rejection ratio (CMRR)** is the ratio of differential gain to common-mode gain, expressed in dB. It measures how well the amplifier ignores a voltage that appears equally on both inputs.

The classic three-op-amp topology has two input buffers sharing a gain resistor $R_G$, followed by a difference amplifier:

$$G=\left(1+\frac{2R_1}{R_G}\right)\cdot\frac{R_3}{R_2}$$

where $R_1$ are the first-stage feedback resistors and $R_3/R_2$ is the difference-stage gain (commonly 1).

**Key Points**

- The first stage amplifies only the differential signal, so the **overall CMRR typically improves with gain** (common-mode gain of the first stage stays at unity).
- Discrete difference amplifiers are limited by resistor matching. For a difference amplifier of gain $G_d$ with resistor tolerance $t$, worst-case CMRR is approximately $(1+G_d)/(4t)$. At $G_d=1$, 1% resistors give about 34 dB and 0.1% resistors about 54 dB. Integrated in-amps use laser-trimmed thin-film networks that achieve 90 to 120 dB.
- In-amp CMRR degrades with frequency, and mismatched source impedances (or mismatched input filter components) convert common-mode interference into differential error.
- The output stage must have headroom. **Input common-mode range depends on gain and reference voltage**, so check the manufacturer's common-mode versus output-voltage plot.
- Input bias currents need a DC path to a defined potential. A floating sensor (thermocouple, AC-coupled source) needs bias resistors to a reference or mid-supply.
- For a fully differential ADC, a fully differential amplifier or an in-amp followed by a differential driver creates the required balanced drive.

#### PGAs and Zero-Drift Amplifiers

A **programmable-gain amplifier (PGA)** switches the gain digitally (for example 1, 2, 4, ..., 128). It lets one channel handle multiple sensor ranges. Switch on-resistance adds gain error and temperature drift unless the gain network is arranged so the switches sit outside the signal path (as in many precision PGAs). Gain switching takes time to settle and, in multiplexed systems, can add significant latency.

**Zero-drift** (chopper or auto-zero) amplifiers continuously cancel offset, giving sub-µV offset and near-zero drift. The cost is residual ripple at the chopping frequency and input-current spikes, so a low-pass filter after the amplifier is usually required. [Inference: severity depends on the specific device and source impedance, so characterize the actual part.]

---

### Input Protection and RFI Filtering

Every sensor cable is an antenna and a hazard path. Protection and filtering belong at the connector, before the first active stage.

#### Overvoltage and ESD Protection

1. **Series resistors** limit fault current into clamp diodes and amplifier ESD structures. They add thermal noise, so size them against the noise budget.
2. **TVS diodes or bidirectional clamps** at the connector divert ESD and surge energy to the chassis or protective earth reference (see shielding and grounding practice for the return path).
3. **Overvoltage-tolerant amplifiers and multiplexers** (fault-protected to tens of volts beyond the rails) tolerate miswiring without external clamps.
4. **Low-leakage clamp devices** are required on high-impedance inputs, because leakage currents produce offset across the source resistance.

#### RFI Filter

A differential RC network with common-mode capacitors suppresses radio-frequency energy that an in-amp can rectify into DC offset:

$$f_{DIFF}=\frac{1}{2\pi\cdot2R\left(C_D+\tfrac{C_C}{2}\right)},\qquad f_{CM}=\frac{1}{2\pi R\,C_C}$$

Here $R$ is each series resistor, $C_D$ is the capacitor across the inputs and $C_C$ is each capacitor to reference.

**Key Points**

- Choose $C_D\ge10\,C_C$. Any mismatch between the two $C_C$ values converts common-mode signals into a differential one and degrades AC CMRR.
- Place the filter at the amplifier input, with short leads and a low-inductance return.
- Use C0G/NP0 capacitors in precision filters. High-K dielectrics such as X7R have voltage and piezoelectric effects that add distortion and microphonic noise.
- Include the filter's source-impedance effects in the gain and bandwidth calculations.

---

### Sensor-Specific Front Ends

#### Bridge Sensors and Load Cells

A full bridge produces

$$V_{out}=V_{ex}\cdot S\cdot\frac{\text{load}}{\text{rated load}}$$

where $S$ is the sensitivity in V/V (for example 2 mV/V). Output is **ratiometric**: proportional to excitation, so using the excitation (or a divided version) as the ADC reference cancels excitation drift.

| Practice | Reason |
| --- | --- |
| **Six-wire connection (remote sense)** | Sense leads measure the excitation at the bridge, so cable resistance and its temperature drift do not alter the excitation |
| **Ratiometric ADC reference** | Removes excitation noise and drift from the result |
| **Low-pass filtering** | Bridge signals are slow, so narrow bandwidth reduces noise |
| **Offset and span calibration** | Tare and scale compensate bridge imbalance and gain variation |
| **Shunt calibration** | A precision resistor across one bridge arm produces a known equivalent output, verifying the signal path in the field |
| **AC excitation (optional)** | Removes thermal EMF and amplifier offset by demodulation, at the cost of complexity |

#### RTDs

Platinum RTDs follow the Callendar–Van Dusen relation. For $T\ge0\ °\text{C}$:

$$R(T)=R_0\left(1+AT+BT^{2}\right),\quad A=3.9083\times10^{-3},\ B=-5.775\times10^{-7}$$

**Example**

A Pt100 at 100 °C gives $R=100(1+0.39083-0.005775)\approx138.5\ \Omega$. With 1 mA excitation the signal is 138.5 mV and the dissipation is $I^2R\approx138.5\ \mu\text{W}$. For an assumed dissipation constant of 2.5 mW/°C (the real value depends on the probe and medium), self-heating is about 0.055 °C.

| Wiring | Lead-resistance behavior |
| --- | --- |
| **2-wire** | Lead resistance adds directly. Two 1 Ω leads add 2 Ω, which is about 5.2 °C of error at 0.385 Ω/°C |
| **3-wire** | Compensates lead resistance if the leads match. Residual error from lead mismatch |
| **4-wire (Kelvin)** | Current flows through two leads and voltage is sensed through the other two, so lead resistance is eliminated |

Use a precision reference resistor and a ratiometric measurement so the excitation current does not need to be accurate. Limit excitation to keep self-heating below the accuracy target, and consider excitation current reversal to cancel thermal EMFs.

#### Thermocouples

A thermocouple produces a voltage proportional to the **difference** between the measurement junction and the reference (cold) junction. The front end must therefore measure the cold-junction temperature and add its equivalent voltage:

$$V_{meas}=V(T_{hot})-V(T_{cj})\ \Rightarrow\ V(T_{hot})=V_{meas}+V(T_{cj})$$

**Example**

Type K, cold junction at 25 °C. The table values are approximately $V(25\ °\text{C})=1.000\ \text{mV}$ and $V(500\ °\text{C})=20.644\ \text{mV}$ (per the NIST ITS-90 tables; confirm against the current reference). The amplifier sees 19.644 mV. After adding the cold-junction term 1.000 mV, the converted value is 20.644 mV, which maps to 500 °C through the inverse polynomial.

**Key Points**

- Measure cold-junction temperature at an **isothermal** terminal block, close to the connection point. Thermal gradients across the block are a leading error source.
- Thermocouple outputs are nonlinear, so apply the ITS-90 polynomial coefficients or a lookup table, and never use a single $\mu\text{V}/°\text{C}$ constant across the range.
- Provide a **bias-current return path** (for example a resistor to ground or mid-supply) because the floating junction has no DC reference. Keep bias resistors high enough not to load the source yet low enough to limit offset from bias current.
- Open-thermocouple detection uses a small pull-up/pull-down current or a dedicated diagnostic. The injected current produces a small measurement error.
- Thermocouple wire is a long antenna, so use twisted, shielded extension cable of the correct thermocouple-grade type and filter at the input.

#### Current Sensing

Current measurement in motor drives uses a **shunt resistor** (low-side, high-side or in-line), a Hall or fluxgate sensor, or an isolated ΣΔ modulator across a shunt.

**Example**

Measuring ±20 A with a 5 mΩ shunt: full-scale voltage ±100 mV and shunt power $P=I^2R=2\ \text{W}$. An amplifier of gain 16 produces ±1.6 V about a 1.65 V midscale for a 3.3 V ADC.

| Consideration | Guidance |
| --- | --- |
| **Kelvin connection** | Sense directly at the shunt's voltage terminals, not across the current-carrying traces |
| **Shunt materials** | Low temperature coefficient of resistance (TCR) alloys (for example manganin-type) and low inductance construction |
| **Common-mode voltage** | High-side and phase-leg sensing see the switching node. Choose amplifiers with a wide common-mode range and high CMRR at PWM edges ("enhanced PWM rejection" types) |
| **Sampling instant** | Trigger the ADC at a quiet point relative to PWM switching (for example the center of the low-side on-time in center-aligned PWM) and account for ringing |
| **Thermal EMF and self-heating** | At millivolt levels, dissimilar-metal junctions and shunt heating produce drift |
| **Isolated sensing** | An isolated ΣΔ modulator across the shunt provides galvanic isolation and high CMTI. Typical input ranges are on the order of ±50 to ±250 mV, and the digital bitstream needs a digital filter (for example sinc3) in the controller |
| **Hall / fluxgate** | Galvanic isolation without a shunt loss. Offset drift and magnetic interference must be managed |

**Amplifier settling.** To settle within ½ LSB of an $N$-bit converter, a single-pole amplifier needs about $(N+1)\ln2$ time constants. For $N=12$ that is about 9.0 τ. An amplifier with a 2 MHz closed-loop bandwidth has $\tau\approx80\ \text{ns}$, so it needs about 0.72 µs to settle. This must fit between switching edges and the sampling instant.

#### Photodiode Transimpedance Amplifiers

A **transimpedance amplifier (TIA)** converts photodiode current to voltage: $V_{out}=-I_{pd}R_F$. The input capacitance $C_{in}$ (photodiode plus amplifier) and $R_F$ create a pole that reduces phase margin, so a feedback capacitor $C_F$ is required for stability. A standard starting value (approximately a maximally flat response) is

$$C_F\approx\sqrt{\frac{C_{in}}{2\pi R_F\,\text{GBW}}},\qquad f_{-3\text{dB}}\approx\frac{1}{2\pi R_FC_F}\approx\sqrt{\frac{\text{GBW}}{2\pi R_FC_{in}}}$$

**Example**

$R_F=1\ \text{M}\Omega$, $C_{in}=20\ \text{pF}$, $\text{GBW}=10\ \text{MHz}$ gives $C_F\approx0.56\ \text{pF}$ and $f_{-3\text{dB}}\approx282\ \text{kHz}$. The parasitic capacitance of layout and the feedback resistor itself is of the same order as $C_F$, so tune on the real board.

Leakage currents at pA and nA levels matter here, so use guard rings, clean boards and low-leakage components.

#### Encoders, Resolvers and LVDTs

- **Incremental digital encoders (A/B/Z)**: use RS-422 differential receivers with line termination (commonly 120 Ω) and shielded twisted pairs. See the isolation and grounding practices for shield termination.
- **Sin/cos analog encoders (about 1 V peak-to-peak)**: digitize both channels and compute $\theta=\text{atan2}(\sin,\cos)$. Correct amplitude, offset and phase errors, which appear as a distorted Lissajous circle and cause interpolation error within each period.

**Example**: A 2048 line-per-revolution sin/cos encoder interpolated with 12 bits per period gives $2048\times4096=2^{23}$ counts per revolution (23 bits). Real accuracy is limited by the signal errors and noise, not the count.

- **Resolvers and LVDTs**: excite with an AC carrier, then demodulate synchronously (resolver-to-digital converter or synchronous detector). Phase alignment between excitation and demodulation reference sets gain accuracy.

#### 4–20 mA Current Loops

A precision sense resistor converts loop current to voltage. A 250 Ω resistor maps 4 to 20 mA to 1 to 5 V. The "live zero" at 4 mA lets the receiver detect broken wires (current near 0 mA). Many industrial systems use out-of-range currents to signal faults (for example NAMUR NE43 defines a valid measurement range slightly wider than 4 to 20 mA and failure ranges beyond it [Unverified: confirm exact limits against the current edition]). Provide loop-power compliance, reverse-polarity protection, surge protection and, for multi-channel systems, isolation between channels.

#### IEPE Accelerometers

An **IEPE (integrated electronics piezoelectric)** sensor is powered by a constant-current source (commonly 2 to 20 mA) at a compliance voltage of about 18 to 30 V. The signal is a low-impedance AC voltage riding on a DC bias of roughly 8 to 12 V. The front end AC-couples the signal, which sets a high-pass corner, then amplifies and filters. Include sensor fault detection based on the DC bias voltage (open cable and short cable produce distinct bias levels).

---

### Filtering and Anti-Aliasing

#### Why Filter

Sampling at rate $f_s$ folds any energy above $f_s/2$ back into the baseband (**aliasing**), where it is indistinguishable from signal. The anti-alias filter must attenuate energy in the alias band to below the ADC's noise floor. For a signal of bandwidth $f_{sig}$, the lowest frequency that aliases into the signal band is $f_s-f_{sig}$.

**Example**

$f_s=10\ \text{kSPS}$, $f_{sig}=1\ \text{kHz}$, 12-bit target (about 74 dB). Alias frequencies start at 9 kHz, which is 9 times the corner frequency. An $n$-th order Butterworth filter attenuates by about $20n\log_{10}(f/f_c)$ dB well above the corner. At 9 kHz, this is $19.08n$ dB. Order $n=4$ gives about 76 dB, meeting the target.

#### Filter Types

| Type | Passband | Transition | Transient behavior | Typical use |
| --- | --- | --- | --- | --- |
| **Butterworth** | Maximally flat | Moderate | Some overshoot | General purpose, DC accuracy |
| **Bessel** | Gentle roll-off | Shallow | Near-linear phase, minimal overshoot | Step response, time-domain measurements |
| **Chebyshev** | Ripple | Steep | More ringing | Tighter alias rejection |
| **Elliptic** | Ripple in both bands | Steepest | Poor phase | Where transition width is critical |

Active implementations include Sallen-Key and multiple-feedback stages. A common guideline is that the op-amp's GBW should greatly exceed the filter's corner frequency times the stage gain and $Q$ (often 50 to 100 times, or more for high-$Q$ stages) so that the amplifier does not distort the response. Use precision C0G capacitors and 0.1% thin-film resistors where response accuracy matters.

#### Oversampling and Digital Filtering

Oversampling by a factor OSR and decimating spreads the quantization noise over a wider band, so in-band noise falls by $10\log_{10}(\text{OSR})$ dB for white noise. That is about one extra bit for each factor of four in OSR with plain oversampling. A **ΣΔ modulator** adds noise shaping, pushing quantization noise to high frequency, where a digital decimation filter (commonly sinc-based) removes it. Oversampling relaxes the analog anti-alias filter to a simple RC, because the digital filter handles the steep transition.

**Key Points**

- Digital filters do not remove aliasing that occurred at the original sampling rate. They can only remove noise *before* decimation, which is why oversampled architectures still need a modest analog filter.
- For 50/60 Hz rejection, choose the filter data rate so a notch in the digital filter's frequency response falls on the mains frequency and harmonics.
- **Group delay** matters in control loops. A first-order RC filter has a low-frequency group delay of $RC=1/(2\pi f_c)$. A 100 kHz corner adds about 1.6 µs. Include analog and digital filter delay in current-loop and position-loop phase-margin calculations.

---

### ADC Selection and Interface

#### Architectures

| Architecture | Typical strengths | Typical limits | Robotics use |
| --- | --- | --- | --- |
| **SAR** | Low latency, moderate to high speed, simple multiplexing | Resolution mostly 12 to 18 bits, needs a capable driver | Motor current, multi-channel monitoring, control loops |
| **Sigma-delta (ΣΔ)** | High resolution (16 to 24 bits), built-in filtering, excellent noise performance | Latency from the digital filter, settling after multiplexing | Load cells, temperature, precision DC |
| **Pipeline** | Very high speed | Latency, more power, lower DC accuracy | Vision front ends, high-speed acquisition |
| **Integrated AFE ADCs** | In-amp, PGA, excitation, reference, diagnostics in one device | Less flexibility in topology | Bridge, RTD and thermocouple channels |

#### Key Specifications

| Specification | Meaning |
| --- | --- |
| **INL / DNL** | Integral and differential nonlinearity (missing codes at DNL < −1 LSB) |
| **Offset and gain error** | Correctable by calibration, though they drift |
| **SNR / THD / SINAD / SFDR** | Dynamic quality figures for AC signals |
| **Throughput and latency** | Conversion rate and delay from input to result |
| **Input type and range** | Single-ended, pseudo-differential or fully differential; bipolar or unipolar |
| **Input impedance and kickback** | Sampling-capacitor charge disturbance at the driver |

#### Driving a SAR ADC

A SAR input presents a switched sampling capacitor that pulls a charge spike from the driver at each acquisition. The standard solution is an **RC charge bucket** between a buffer amplifier and the ADC: the capacitor supplies the charge and the resistor isolates the amplifier from the capacitive load. A common guideline is a bucket capacitor at least 20 times the ADC's sampling capacitance, with the resistor sized so the settling time fits the acquisition window. The buffer amplifier must be stable with that load and settle to the required accuracy before conversion. Consult the converter datasheet's recommended driver circuit.

#### Sigma-Delta Considerations

- A multiplexed ΣΔ channel needs the digital filter to settle after each channel switch, so effective throughput per channel is lower than the headline output data rate.
- Choose filter type and data rate for the noise and rejection target, since lower output data rates yield lower noise.
- Ratiometric connection (reference derived from the excitation) cancels excitation noise and drift.

---

### Reference, Excitation and Ratiometric Design

The ADC reference and the sensor excitation set the absolute accuracy of the measurement.

**Example**

A reference with 2 ppm/°C drift at 4.096 V changes by $4.096\times(2\times10^{-6})\times20\approx164\ \mu\text{V}$ over a 20 °C temperature swing, which is a 40 ppm gain error. This is acceptable for a 12-bit system but a significant fraction of the error budget for an 18-bit or higher system.

| Approach | Use when |
| --- | --- |
| **Precision voltage reference** | Absolute voltage measurements (for example a current shunt into an absolute ADC range) |
| **Ratiometric reference from the excitation** | Bridges, potentiometers and RTDs with a reference resistor, where the result depends only on a ratio |
| **Reference buffer** | SAR ADCs, which draw dynamic charge from the reference pin during conversion, so a low-impedance buffer and a decoupling capacitor at the pin are needed |
| **Current-source excitation** | RTDs and diodes, with matched source pairs for lead-resistance compensation |

Filter reference noise and keep reference and excitation return currents out of the signal ground path.

---

### Isolation and Grounding in the Front End

**Galvanic isolation** breaks the conductive path between sensor-side and controller-side circuits using a transformer, capacitive or optical barrier. This preserves accuracy where ground potentials differ and protects electronics from hazardous voltages. **Common-mode transient immunity (CMTI)** is the maximum rate of change of the common-mode voltage across the barrier that the isolator tolerates without an error.

| Method | Use | Notes |
| --- | --- | --- |
| **Isolation amplifier** | Analog sensor signals across a barrier | Bandwidth and accuracy limited by modulation scheme |
| **Isolated ΣΔ modulator / isolated ADC** | Motor current, high-voltage sensing | High CMTI, digital bitstream crosses the barrier |
| **Digital isolator after a local ADC** | Remote or floating sensor modules | Puts the ADC on the sensor side and isolates a digital bus (SPI, I²C-like) |
| **Isolated power** | Powers the sensor-side circuitry | Interwinding capacitance and switching noise can couple across the barrier |

Choose where the barrier goes deliberately. Isolating after the ADC (digital isolation) keeps the analog path short and avoids analog isolation errors, but needs isolated power for the sensor-side ADC. See grounding, shielding and isolation practice for shield terminations, ground-loop control and barrier layout.

---

### Synchronization and Timing

| Requirement | Technique |
| --- | --- |
| **Simultaneous sampling** (for example three motor phase currents) | Simultaneous-sampling ADC, or multiple ADCs on a common trigger, rather than multiplexing through a single converter |
| **Alignment to power stage** | Trigger conversions from the PWM timer at a fixed, quiet point in the switching period |
| **Sensor fusion across channels** | Hardware timestamps or a distributed-clock mechanism (for example a fieldbus distributed clock) so samples from different nodes share a time base |
| **Jitter** | Low-jitter sample clock for high-frequency inputs. Clock jitter limits SNR: $\text{SNR}_{jitter}=-20\log_{10}(2\pi f_{in}t_j)$ |
| **Data-ready signaling** | Use a data-ready line or interrupt to read results at a known latency, and account for digital filter delay |

**Example**

For an input at 100 kHz and sample-clock jitter of 1 ns rms, $\text{SNR}_{jitter}=-20\log_{10}(2\pi\times10^{5}\times10^{-9})\approx64\ \text{dB}$, which limits the converter to roughly 10.4 effective bits regardless of nominal resolution.

---

### Calibration, Compensation and Digital Post-Processing

#### Calibration

| Technique | What it corrects |
| --- | --- |
| **Two-point (zero and span)** | Offset and gain: $y=\dfrac{x-x_{zero}}{x_{span}-x_{zero}}\cdot\text{FS}$ |
| **Multi-point or polynomial** | Nonlinearity of the sensor or chain |
| **Temperature compensation** | Offset and gain drift using a temperature sensor and stored coefficients |
| **Ratiometric measurement** | Excitation and reference drift (removed by design, so it needs no calibration) |
| **Auto-zero or chopper operation** | Amplifier offset and low-frequency noise, continuously |
| **ADC self-calibration** | Internal offset and gain, which many ΣΔ ADCs can perform on demand or in the background |
| **Shunt or substitution calibration** | The complete path in situ, using a known injected signal |

Store calibration coefficients in non-volatile memory with version and checksum, and keep a procedure to re-verify them after service.

#### Digital Processing

- **Averaging and IIR filters** reduce noise at the cost of latency. A moving average of $M$ samples reduces white noise by $\sqrt{M}$.
- **Median filters** reject impulsive outliers (for example from EFT bursts) without smearing steps.
- **Linearization**: lookup tables with interpolation or polynomial evaluation, matched to the sensor's standard.
- **Plausibility and diagnostics**: range checks, rate-of-change limits, open-wire and short detection, and cross-checks between redundant channels. These are required inputs to functional-safety arguments for safety-related sensing.

---

### Layout and Implementation Practice

| Practice | Rationale |
| --- | --- |
| Place the input protection and RFI filter at the connector | Stops interference before it reaches active circuitry |
| Keep the first-stage loop small and symmetric | Preserves CMRR and reduces pickup |
| **Guard rings** on high-impedance nodes (TIAs, electrometers) | Surface leakage currents can reach nA levels on contaminated or humid boards [Inference: depends on cleanliness and conditions] |
| Kelvin (four-terminal) connections for shunts, RTD references and bridge sense | Excludes voltage drops in current-carrying traces |
| Keep copper symmetric around thermocouple and low-level inputs | Avoids thermoelectric (Seebeck) voltages at dissimilar junctions and thermal gradients |
| Partition analog and digital circuits by placement, over a continuous reference plane | Avoids split planes that enlarge return loops |
| Decouple every amplifier and reference pin at the pin | Low-inductance local supply |
| Keep switching power converters and digital clocks away from the first stage | Prevents near-field coupling |
| Clean flux residues and apply conformal coating suitable for high-impedance nodes | Preserves low leakage over life |
| Use ground-referenced shield terminations consistent with the EMC plan | Prevents ground-loop currents in the shield |

---

### Worked Design Example: Load Cell Channel

**Requirements**: A gripper force channel uses a 350 Ω load cell rated 2 mV/V, excited at 5 V (full-scale output 10 mV). Bandwidth: 100 Hz. Target: at least 13 noise-free bits over full scale. ADC: 16-bit SAR with $V_{ref}=4.096\ \text{V}$.

**Step 1: Gain.** Map 10 mV to about 73% of ADC range:

$$G=\frac{3\ \text{V}}{10\ \text{mV}}=300$$

This leaves headroom for overload and offset.

**Step 2: Noise.** An in-amp with $e_n=10\ \text{nV}/\sqrt{\text{Hz}}$ and the bridge's 2.4 nV/√Hz thermal noise combine as

$$e_{n,tot}=\sqrt{10^{2}+2.4^{2}}\approx10.3\ \text{nV}/\sqrt{\text{Hz}}$$

Over a 100 Hz noise bandwidth (brick-wall approximation), $v_{n,rms}\approx103\ \text{nV}$ and peak-to-peak $\approx6.6\times103\approx680\ \text{nV}$. Relative to 10 mV full scale, that is 68 ppm, or about 14,700 counts, equal to $\log_2(14{,}700)\approx13.8$ noise-free bits. Flicker noise and filter ENBW are ignored in this first pass.

**Step 3: ADC check.** The ADC LSB is $4.096/65536=62.5\ \mu\text{V}$. Referred to the input, $62.5\ \mu\text{V}/300\approx208\ \text{nV}$, which is well below the 680 nV peak-to-peak noise, so the converter is not the limiting element.

**Step 4: Offset.** An in-amp offset of 50 µV is 0.5% of the 10 mV span, so a zero calibration (tare) at startup is required, along with temperature drift characterization.

**Step 5: Filter.** A two-pole Bessel or Butterworth filter at about 100 Hz (when sampling is at 1 kSPS or higher) gives alias rejection consistent with the 13-bit target. Verify the required attenuation using the alias-frequency method from the filtering section.

**Step 6: Topology.** Use six-wire sensing with the ADC reference derived from the sensed excitation (ratiometric), RFI filtering with matched C0G capacitors, a TVS at the connector, and a shielded cable terminated 360° at the enclosure.

**Output (Verification Plan)**

| Test | Purpose |
| --- | --- |
| Shorted-input record at the final gain | Measure rms and peak-to-peak noise, and compare with the 680 nV target |
| Histogram of codes | Confirm there are no missing codes and the noise distribution is Gaussian |
| FFT of a long record | Reveal mains pickup, PWM-related tones, and aliased interference |
| Step or tap response | Verify filter settling and overshoot against the requirement |
| Temperature sweep with zero and span readings | Quantify offset and gain drift versus the budget |
| Motor-on test with a long record | Confirm interference from drives does not raise the noise floor |
| Shunt-calibration check | Confirm the complete signal path and calibration constants in the field |

---

### Verification and Diagnostics

| Symptom | Likely cause | Investigation |
| --- | --- | --- |
| Noise floor higher than calculated | Underestimated source impedance, 1/f noise, reference noise, or unfiltered interference | Measure with the input shorted, then with the sensor connected, then with actuators running |
| 50/60 Hz spurs | Ground loop, pickup on the cable, or an unsuitable digital filter rate | Check shield termination and filter notch placement |
| Tones at PWM frequency or harmonics | Coupling from the power stage, or sampling at the wrong point in the switching cycle | Move the sampling instant, add a filter, and improve cable separation |
| Slow drift | Temperature change in the reference, resistors or thermal EMFs | Temperature sweep with the reference and sensor isolated one at a time |
| Offset shifts when a motor starts | Common-mode or ground-bounce coupling into the in-amp | Differential probing at the input, verify CMRR and filter symmetry |
| Nonlinearity or distortion at large signals | Amplifier headroom, slew limitation, capacitor dielectric | Sweep amplitude and examine harmonics |
| Gain error that varies with channel switching | Insufficient settling after multiplexing | Lengthen the settling time or reduce source impedance |
| Sporadic large outliers | EFT, ESD or contact noise | Add median filtering and improve the front-end protection |

**Measurement tools**: a low-noise source (or shorted-input test) plus a high-resolution data record, an FFT or spectrum view, and **Allan deviation** for long-term drift and low-frequency noise analysis. Separate the effects of the sensor, the amplifier, and the ADC by testing each in turn.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Optimizing ADC resolution while ignoring front-end noise | Extra bits that only digitize noise | Build a full noise budget from the sensor to the ADC |
| No bias-current return on a floating source | Saturated or drifting output | Add a high-value bias resistor to reference or mid-supply |
| Mismatched input filter components | CMRR collapses at interference frequencies | Use tight-tolerance, matched C0G capacitors and resistors |
| Undersized anti-alias filter | Aliased interference indistinguishable from signal | Calculate required attenuation at the lowest alias frequency |
| Using a fixed µV/°C constant for a thermocouple | Large nonlinearity error | Use the ITS-90 polynomial or table, with cold-junction compensation |
| Two-wire RTD connection with long leads | Systematic temperature error | Use three- or four-wire measurement |
| Excessive RTD excitation | Self-heating error | Reduce current and verify against the dissipation constant |
| Sampling during PWM switching | Ringing and spikes in current measurements | Trigger conversions at a quiet point and add blanking |
| Reference driven directly by a noisy or high-impedance source | Noise and gain error | Use a buffered low-noise reference with proper decoupling |
| Ignoring filter group delay in a control loop | Reduced phase margin, instability | Include analog and digital delays in loop design |
| Amplifier bandwidth barely above the signal | Gain error and phase shift | Provide large margin between the closed-loop bandwidth and the signal band |
| X7R capacitors in precision signal paths | Distortion, microphonics | Use C0G/NP0 in filters and sample-and-hold paths |
| Forgetting ADC input kickback | Gain and linearity errors | Follow the converter's driver recommendation (RC charge bucket) |
| No fault diagnostics | Undetected open or shorted sensors | Include open-wire, over-range and plausibility checks |

---

### Design Checklist

- Measurand range, resolution, bandwidth, accuracy and environment are documented.
- Sensor output type, impedance, excitation and fault behavior are understood.
- Gain maps full scale to the ADC range with headroom for overload and offset.
- A noise and error budget covers sensor, amplifier, filter, ADC, reference, drift and quantization.
- First-stage amplifier is matched to the source impedance and common-mode range.
- Bias-current return paths exist for floating sources.
- Input protection, RFI filtering and ESD paths are in place at the connector, with matched filter components.
- Anti-alias attenuation is calculated at the lowest alias frequency, and filter group delay is accounted for.
- ADC driver, reference buffer and decoupling follow the converter's recommendations.
- Ratiometric design is used where the sensor and reference can share the same excitation.
- Sampling instants are synchronized with the power stage, and simultaneous sampling is used where phase matters.
- Isolation barriers are placed deliberately, with CMTI and isolated power considered.
- Calibration strategy, coefficient storage and temperature compensation are defined.
- Sensor diagnostics and plausibility checks feed the system's fault handling.
- Noise, step response, drift and interference tests are planned and executed on the prototype.

**Conclusion**

Signal conditioning and analog front ends turn physical quantities into trustworthy numbers. Success comes from treating the chain as a single system: match the first stage to the sensor, plan gain and bandwidth against a noise budget, protect and filter at the boundary, pick an ADC and reference that suit the measurement, and verify by measurement under real operating conditions. Good analog front ends remain accurate not just on the bench but inside a cabinet full of switching power electronics.

**Related Topics**

- Sensor physics and selection for robotics: strain, force/torque, position, inertial, vision, proximity
- ADC architecture deep dive: SAR, ΣΔ noise shaping, decimation filters, pipeline converters
- Active filter design: Sallen-Key, multiple-feedback, state-variable and switched-capacitor filters
- Noise analysis: spectral density, 1/f corner, Allan variance, noise-figure methods
- Motor current sensing and field-oriented control measurement chains
- Precision voltage references and low-drift excitation sources
- Isolated measurement: isolation amplifiers, isolated ΣΔ modulators, isolated power
- Sensor calibration and compensation: polynomial fitting, temperature models, in-field recalibration
- Functional safety for sensing: diagnostics, redundancy, dual-channel cross-checks
- Sensor fusion and time synchronization across distributed nodes