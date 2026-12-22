## Analog to Digital Conversion and Resolution


### Overview

Industrial field instruments produce continuous (analog) quantities: temperature, pressure, flow, level, and position. Digital controllers (PLCs, DCS controllers, RTUs, edge gateways) can only process discrete binary numbers. An **Analog-to-Digital Converter (ADC)** bridges this gap by sampling a continuous signal and mapping it to an integer code. The quality of that mapping is governed by **resolution**, **sampling rate**, **accuracy**, **noise**, and **conversion architecture**.

In industrial networks, ADCs sit inside analog input modules (4–20 mA, 0–10 V, thermocouple, RTD), inside smart transmitters (which then publish digital values via HART, Foundation Fieldbus, PROFIBUS PA, or IO-Link), and inside remote I/O nodes that forward data over Modbus, PROFINET, EtherNet/IP, or OPC UA.

**Key Points**

- An ADC performs three conceptual steps: **sampling**, **quantization**, and **encoding**.
- **Resolution** is the number of discrete codes the ADC can output, usually expressed in bits ($N$).
- Resolution is **not** the same as accuracy. A 16-bit ADC can still be inaccurate because of offset, gain error, nonlinearity, reference drift, and noise.
- Effective resolution in real industrial environments (ENOB) is almost always lower than the nominal bit count.
- Sampling rate must respect the Nyquist criterion, and anti-aliasing filtering is mandatory in practice.

---

### Signal Chain in an Industrial Analog Input

```mermaid
flowchart LR
    A[Field Sensor] --> B[Transmitter / Signal Conditioning]
    B --> C[4-20 mA Loop]
    C --> D[Input Module: Shunt Resistor]
    D --> E[Isolation Barrier]
    E --> F[Anti-Alias Filter]
    F --> G[ADC]
    G --> H[Digital Code]
    H --> I[Scaling to Engineering Units]
    I --> J[PLC / DCS Controller Tag]
    J --> K[Fieldbus / Ethernet Network]
```

Each stage contributes error. Total system accuracy is determined by the combined contribution of the sensor, transmitter, loop wiring, shunt resistor tolerance, filter, ADC, and software scaling.

---

### Fundamental Concepts

#### Sampling

Sampling converts a continuous-time signal $x(t)$ into a sequence of discrete-time values $x[n] = x(nT_s)$, where $T_s$ is the sampling period and $f_s = 1/T_s$ is the sampling frequency.

#### Nyquist–Shannon Sampling Theorem

To reconstruct a band-limited signal without loss, the sampling frequency must satisfy:

$$f_s > 2 f_{max}$$

where $f_{max}$ is the highest frequency component in the signal. If violated, **aliasing** occurs: high-frequency content folds back into the lower-frequency band and appears as a false signal that cannot be distinguished from real data.

The aliased frequency for an input at $f_{in}$ sampled at $f_s$ is:

$$f_{alias} = \left| f_{in} - k \cdot f_s \right|$$

where $k$ is the integer that brings $f_{alias}$ into the range $0$ to $f_s/2$.

**Example**

A 60 Hz power-line interference pickup is sampled at $f_s = 50$ Hz.

- $k = 1$, so $f_{alias} = |60 - 50| = 10$ Hz.
- The controller sees a slow 10 Hz oscillation that does not physically exist in the process.

**Practical Note:** Industrial process variables (temperature, level) are slow, often below 1–10 Hz, but electrical noise, vibration, and motor drive switching are not. Anti-alias filtering, typically analog low-pass filtering in front of the ADC, is therefore essential.

#### Quantization

Quantization maps a continuous amplitude to the nearest of $2^N$ discrete levels.

- **Full-scale range (FSR):** the span of the input the ADC can represent, $V_{FSR} = V_{ref+} - V_{ref-}$ (or equivalent current span).
- **Number of codes:** $2^N$
- **LSB (Least Significant Bit) size**, also called the quantization step or code width:

$$LSB = \frac{V_{FSR}}{2^N}$$

- **Maximum quantization error** (ideal ADC): $\pm \frac{1}{2} LSB$
- **Quantization noise (RMS)** for an ideal ADC with a uniformly distributed error:

$$V_{q,rms} = \frac{LSB}{\sqrt{12}}$$

#### Encoding

The quantized level is expressed as a binary word. Common formats in industrial modules:

| Format | Description | Typical Use |
| --- | --- | --- |
| Unsigned binary | $0$ to $2^N - 1$ | Unipolar inputs (0–10 V, 4–20 mA) |
| Two's complement | Signed, $-2^{N-1}$ to $2^{N-1}-1$ | Bipolar inputs (±10 V, ±5 V) |
| Offset binary | Zero maps to mid-code | Bipolar converters |
| Normalized/scaled integer | Vendor-specific, e.g., 0–27648 | Siemens S7 analog modules |

---

### Resolution

#### Definition

**Resolution** is the smallest change in input that the converter can theoretically distinguish, equal to one LSB.

$$\text{Resolution (bits)} = N, \qquad \text{Resolution (analog)} = \frac{V_{FSR}}{2^N}$$

#### Resolution Table (for a 0–10 V Input)

| Bits ($N$) | Codes ($2^N$) | LSB Size | Percent of FSR |
| --- | --- | --- | --- |
| 8 | 256 | 39.06 mV | 0.391 % |
| 10 | 1,024 | 9.77 mV | 0.098 % |
| 12 | 4,096 | 2.44 mV | 0.024 % |
| 14 | 16,384 | 0.610 mV | 0.0061 % |
| 16 | 65,536 | 0.153 mV | 0.0015 % |
| 24 | 16,777,216 | 0.596 µV | 0.000006 % |

#### Resolution for a 4–20 mA Input

The usable span is $16$ mA. Because the ADC often digitizes a voltage developed across a shunt resistor (commonly 250 Ω, giving 1–5 V, or 100 Ω, giving 0.4–2 V), the 4 mA live-zero offset consumes part of the converter range.

**Example**

A 12-bit unipolar ADC with a $0$–$5$ V range reads a 250 Ω shunt:

- 4 mA gives $1$ V, and 20 mA gives $5$ V.
- $LSB = \dfrac{5\ \text{V}}{4096} = 1.221\ \text{mV}$
- Codes used for the 4–20 mA span: $\dfrac{(5 - 1)}{5} \times 4096 \approx 3277$ codes.
- Effective current resolution: $\dfrac{16\ \text{mA}}{3277} \approx 4.88\ \mu\text{A}$ per code.

**Output**



```
Total codes available   : 4096
Codes spanning 4–20 mA  : ~3277
Current per code        : ~4.88 µA
Percent of 16 mA span   : ~0.031 %
```

#### Resolution in Engineering Units

If a pressure transmitter is ranged 0–10 bar, mapped to 4–20 mA, and read with a 16-bit ADC over the full 0–20 mA range (with 4–20 mA corresponding to roughly 80% of codes):

$$\text{Codes in span} \approx 0.8 \times 65536 = 52429$$



$$\text{Pressure resolution} = \frac{10\ \text{bar}}{52429} \approx 0.00019\ \text{bar} = 0.19\ \text{mbar}$$

The ADC resolution is far finer than the sensor accuracy (typically ±0.05 % to ±0.25 % of span, or 5–25 mbar here), so the sensor, not the converter, is the limiting factor.

#### Resolution vs. Accuracy vs. Precision

| Term | Meaning | Affected By |
| --- | --- | --- |
| **Resolution** | Smallest distinguishable step | Number of bits, reference span |
| **Accuracy** | Closeness to the true value | Offset, gain, INL, reference, temperature drift |
| **Precision / Repeatability** | Consistency of repeated readings | Noise, drift, hysteresis |
| **Sensitivity** | Output change per unit input change | Sensor and signal conditioning gain |

A converter can have high resolution yet poor accuracy. Specifying "16-bit" does not imply "16-bit accurate."

---

### ADC Performance Specifications

#### Static Errors

- **Offset error:** Deviation of the first code transition from its ideal location; shifts the entire transfer function.
- **Gain (full-scale) error:** Deviation of the slope of the transfer function from ideal.
- **Differential Nonlinearity (DNL):** Deviation of each code width from 1 LSB. A DNL of $-1$ LSB or worse can cause **missing codes**.
- **Integral Nonlinearity (INL):** Maximum deviation of the actual transfer curve from the ideal straight line (end-point or best-fit).
- **Monotonicity:** Output code never decreases as input increases; guaranteed if $|DNL| < 1$ LSB.

```mermaid
flowchart TD
    A[ADC Static Errors] --> B[Offset Error]
    A --> C[Gain Error]
    A --> D[DNL]
    A --> E[INL]
    D --> F[Missing Codes if DNL <= -1 LSB]
    E --> G[Curve Bow / S-Shape Deviation]
    B --> H[Correctable by 2-Point Calibration]
    C --> H
```

Offset and gain errors can be removed by two-point calibration (zero and span). INL and DNL are inherent to the converter's construction and are not removable by simple calibration.

#### Dynamic Performance

- **Signal-to-Noise Ratio (SNR):** Ratio of signal power to noise power (excluding harmonics).
- **Total Harmonic Distortion (THD):** Ratio of harmonic power to fundamental power.
- **SINAD:** Signal-to-noise-and-distortion ratio.
- **ENOB (Effective Number of Bits):** The equivalent ideal resolution given the measured SINAD.

For an ideal $N$-bit ADC with a full-scale sine wave input:

$$SNR_{ideal} = 6.02N + 1.76\ \text{dB}$$

ENOB from a measured SINAD:

$$ENOB = \frac{SINAD - 1.76}{6.02}$$

**Example**

A nominally 16-bit sigma-delta ADC reports $SINAD = 92$ dB.

$$ENOB = \frac{92 - 1.76}{6.02} \approx 14.99 \approx 15.0\ \text{bits}$$

The converter effectively delivers about 15 bits under the specified conditions.

#### Noise-Free and Effective Resolution

Sigma-delta ADC datasheets commonly list two figures:

- **Effective resolution (RMS):** Based on RMS noise, $\log_2\!\left(\dfrac{V_{FSR}}{V_{noise,rms}}\right)$.
- **Noise-free resolution (peak-to-peak):** Based on peak-to-peak noise, typically about $2.7$ bits lower than effective resolution (since peak-to-peak noise $\approx 6.6 \times$ RMS noise).

$$\text{Effective Resolution} = \log_2\!\left(\frac{V_{FSR}}{V_{rms,noise}}\right)$$



$$\text{Noise-Free Resolution} = \log_2\!\left(\frac{V_{FSR}}{V_{pk\text{-}pk,noise}}\right)$$

Both figures typically degrade as the output data rate rises and as the programmable gain increases. Exact values vary by device, so the datasheet table for the selected data rate and gain must be consulted.

---

### Conversion Architectures

#### Comparison Overview

| Architecture | Typical Resolution | Speed | Typical Industrial Use |
| --- | --- | --- | --- |
| **Flash (parallel)** | 6–10 bit | Very high (GSPS) | Not used in process I/O; video, radar |
| **Successive Approximation Register (SAR)** | 10–18 bit | Medium (kSPS–MSPS) | Multiplexed analog input modules, data acquisition, fast loops |
| **Sigma-Delta ($\Sigma\Delta$)** | 16–24 bit | Low–medium (Hz–kSPS) | Thermocouple/RTD/4–20 mA modules, precision transmitters |
| **Dual-slope / Integrating** | 12–20 bit | Very low | Bench multimeters, older precision instruments |
| **Pipelined** | 8–16 bit | High (MSPS–100s MSPS) | High-speed acquisition |

#### Successive Approximation Register (SAR) ADC

A SAR ADC performs a binary search. A DAC generates trial voltages, and a comparator decides whether the input is above or below each trial value, starting from the most significant bit (MSB).

```mermaid
flowchart TD
    S[Sample and Hold captures Vin] --> T[Set MSB = 1, others 0]
    T --> U[Internal DAC outputs trial voltage]
    U --> V{Vin >= DAC output?}
    V -- Yes --> W[Keep bit = 1]
    V -- No --> X[Clear bit = 0]
    W --> Y{More bits?}
    X --> Y
    Y -- Yes --> Z[Move to next lower bit, set = 1]
    Z --> U
    Y -- No --> END[Output N-bit code]
```

**Properties**

- Conversion takes $N$ clock cycles (plus acquisition time).
- Low latency, a single deterministic conversion time per sample.
- Well suited to multiplexed multi-channel modules, where one ADC serves many inputs sequentially.
- Susceptible to aliasing and wideband noise unless an analog anti-alias filter is provided.

**Example**

For $N = 16$ and an ADC clock of $10$ MHz:

$$T_{conv} \approx \frac{16}{10\ \text{MHz}} = 1.6\ \mu s$$

#### Sigma-Delta ($\Sigma\Delta$) ADC

A sigma-delta ADC oversamples the input at a rate far above Nyquist using a low-resolution (often 1-bit) quantizer inside a feedback loop. The loop shapes quantization noise toward high frequencies, where a digital decimation filter removes it.

```mermaid
flowchart LR
    IN[Analog Input] --> SUM[Summer]
    SUM --> INT[Integrator]
    INT --> CMP[1-bit Quantizer / Comparator]
    CMP --> BS[1-bit Bitstream at fmod]
    BS --> DEC[Digital Decimation Filter]
    DEC --> OUT[N-bit Output at fs, low rate]
    BS --> DAC[1-bit DAC]
    DAC --> SUM
```

**Oversampling ratio (OSR):**

$$OSR = \frac{f_{mod}}{2 f_{B}}$$

where $f_{mod}$ is the modulator sampling frequency and $f_B$ is the signal bandwidth.

For a simple oversampling (no noise shaping) scheme, each doubling of OSR improves SNR by about $3$ dB, or $0.5$ bit. With a first-order noise-shaping modulator, each doubling improves SNR by about $9$ dB (1.5 bit); for second order, about $15$ dB (2.5 bit).

For an ideal $L$-th order modulator, the theoretical SQNR gain is approximately:

$$SQNR \approx 6.02 B + 1.76 - 10\log_{10}\!\left(\frac{\pi^{2L}}{2L+1}\right) + (2L+1) \cdot 10\log_{10}(OSR)$$

where $B$ is the quantizer's bit count ($B=1$ for single-bit).

**Properties**

- Very high resolution (up to 24 bit), excellent linearity, and inherent anti-aliasing (reduced demands on analog filter).
- Built-in digital filters can reject mains interference (50/60 Hz) at specific output data rates.
- Higher latency and settling time compared to SAR, especially when multiplexing channels, since the digital filter must settle after each channel switch.
- Widely used in thermocouple, RTD, and strain-gauge input modules.

#### 50/60 Hz Rejection

Many industrial analog input modules offer selectable integration/filter times so that the conversion window spans an integer number of mains periods, nulling line-frequency pickup:

| Mains Frequency | Integration Time for Notch |
| --- | --- |
| 50 Hz | 20 ms (or integer multiples) |
| 60 Hz | 16.67 ms (or integer multiples) |

Longer integration time yields better noise rejection and higher effective resolution, but slower update rates.

---

### Trade-Offs: Resolution, Speed, and Noise

```mermaid
flowchart LR
    A[Increase Resolution] --> B[Longer Conversion / Filter Time]
    A --> C[Lower Update Rate]
    A --> D[Higher Cost]
    E[Increase Speed] --> F[Higher Noise Bandwidth]
    F --> G[Lower ENOB]
    E --> H[Less Mains Rejection]
```

**Key Points**

- Module update time for a multiplexed analog input is approximately the per-channel conversion time multiplied by the number of enabled channels. **Disabling unused channels** shortens the cycle time.
- Fast control loops (pressure, flow) may require update times of 10–100 ms; slow loops (temperature, level) tolerate hundreds of milliseconds to seconds.
- Selecting the filter setting is a design decision that balances noise suppression against loop responsiveness.

---

### Scaling and Engineering Unit Conversion

#### Linear Scaling

A raw ADC code $C$ is converted to an engineering value $EU$ using the linear relationship:

$$EU = EU_{min} + \frac{(C - C_{min})}{(C_{max} - C_{min})} \cdot (EU_{max} - EU_{min})$$

**Example**

A 4–20 mA level transmitter ranges 0–5 m. The module encodes 4 mA as code $0$ and 20 mA as code $27648$ (a common normalized format on Siemens S7 modules; exact values are vendor-specific). The raw reading is $C = 13824$.

$$EU = 0 + \frac{13824 - 0}{27648 - 0} \cdot (5 - 0) = 0.5 \times 5 = 2.5\ \text{m}$$

#### Scaling Code (Structured Text)

```iecst
FUNCTION ScaleAnalog : REAL
VAR_INPUT
    Raw     : INT;     (* raw ADC counts *)
    RawMin  : INT;     (* count at 4 mA *)
    RawMax  : INT;     (* count at 20 mA *)
    EuMin   : REAL;    (* engineering min *)
    EuMax   : REAL;    (* engineering max *)
END_VAR
VAR
    Span    : REAL;
END_VAR

Span := INT_TO_REAL(RawMax - RawMin);
IF Span = 0.0 THEN
    ScaleAnalog := EuMin;  (* guard against divide-by-zero *)
ELSE
    ScaleAnalog := EuMin + (INT_TO_REAL(Raw - RawMin) / Span) * (EuMax - EuMin);
END_IF;
END_FUNCTION
```

#### Scaling in Python (Gateway / Edge Context)

```python
def scale_analog(raw: int, raw_min: int, raw_max: int,
                 eu_min: float, eu_max: float) -> float:
    """Linear scaling from raw ADC counts to engineering units."""
    span = raw_max - raw_min
    if span == 0:
        return eu_min
    return eu_min + (raw - raw_min) / span * (eu_max - eu_min)

# Example: 16-bit module, 0..27648 counts, 0..10 bar
print(scale_analog(13824, 0, 27648, 0.0, 10.0))
```

**Output**



```
5.0
```

#### Out-of-Range and Diagnostic Codes

Many modules extend the code range beyond nominal to signal faults, for example overrange (up to about 118 % of nominal) and underrange (below 4 mA, indicating a **wire break** or loop failure). Applications should:

- Check module diagnostic bits before trusting the value.
- Treat a reading well below 4 mA (commonly under about 3.6 mA, per NAMUR NE43 conventions) as a fault rather than a valid low process value.
- Apply a quality flag (e.g., OPC UA `StatusCode` Good/Bad/Uncertain) when forwarding data upstream.

---

### Worked Design Example

**Requirement:** Measure a $0$–$200\ °C$ process temperature with a resolution of at least $0.1\ °C$ using a 4–20 mA transmitter.

1. **Required distinguishable steps:** $\dfrac{200\ °C}{0.1\ °C} = 2000$ steps over the span.
2. **Minimum bits for the span:** $2^N \geq 2000$, so $N \geq \log_2(2000) \approx 10.97$, which means 11 bits across the 4–20 mA span.
3. **Account for live zero and headroom:** If the ADC range covers 0–20 mA and the signal span is 80 % of that range, total codes needed are $\dfrac{2000}{0.8} = 2500$, so $N \geq 11.29$, which requires 12 bits.
4. **Account for noise and ENOB loss:** Assume 2 bits of effective loss, so select a **14-bit or 16-bit** converter for margin.
5. **Check against sensor accuracy:** If the transmitter accuracy is $\pm 0.1\ \%$ of span ($\pm 0.2\ °C$), the converter's $0.1\ °C$ resolution is adequate, because accuracy, not resolution, bounds the measurement.

**Conclusion:** A 16-bit input module comfortably meets the requirement, while remaining dominated by transmitter accuracy.

---

### Total Measurement Error Budget

Independent error sources are typically combined by root-sum-square (RSS), assuming they are uncorrelated:

$$E_{total} = \sqrt{E_{sensor}^2 + E_{transmitter}^2 + E_{shunt}^2 + E_{ADC}^2 + E_{ref,drift}^2 + E_{quant}^2}$$

**Example**

All values as percent of span:

| Source | Error (% span) |
| --- | --- |
| Transmitter | 0.10 |
| Shunt resistor (0.1 % tolerance) | 0.10 |
| ADC gain and offset | 0.05 |
| Reference drift | 0.02 |
| Quantization (16-bit) | 0.001 |

$$E_{total} = \sqrt{0.10^2 + 0.10^2 + 0.05^2 + 0.02^2 + 0.001^2} \approx 0.15\ \%$$

Quantization error is negligible here. Increasing ADC resolution would not improve the result, while a tighter-tolerance shunt or transmitter would.

---

### HART and Digital Overlay Considerations

HART superimposes a digital FSK signal (1200 Hz = logic 1, 2200 Hz = logic 0, amplitude about 0.5 mA peak-to-peak) on the 4–20 mA analog current. Because the FSK signal is zero-mean, it averages out over time and does not shift the DC analog value.

Implications for ADC design:

- Analog input modules for HART-enabled loops require **low-pass filtering** (or sufficient integration time) so that the FSK tones do not alias into the measured DC value.
- A **HART-capable AI module** has a separate modem path to decode the digital channel in parallel with the ADC path.
- The primary variable is available both as an analog current (digitized by the AI module's ADC) and as a digital floating-point value (transmitted via HART); the two can differ slightly because the digital value avoids the receiver's ADC, shunt, and wiring errors. Behavior and update rates vary by device.

---

### Practical Implementation Guidelines

**Selection Checklist**

- Determine the required engineering-unit resolution and add margin for ENOB loss.
- Match the architecture to the signal: sigma-delta for slow, precise, noisy signals (RTD, thermocouple, 4–20 mA); SAR for fast multiplexed or higher-bandwidth signals.
- Check whether the module provides **channel-to-channel isolation**, **group isolation**, or **none**, and match it to the plant grounding scheme.
- Verify the **update time** with all enabled channels at the chosen filter setting.
- Confirm the **overrange/underrange and wire-break** behavior.

**Installation Practices**

- Use **shielded twisted-pair** cable, grounded at one end (typically at the controller side) to prevent ground loops; local practice may vary.
- Keep analog cables separated from power and VFD cables.
- Use precision, low-drift shunt resistors (0.1 % or better, low temperature coefficient) when an external shunt is required.
- Apply **calibration** against traceable references at commissioning, and at periodic intervals per the plant's maintenance procedures.

**Common Pitfalls**

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming 16-bit means 16-bit accuracy | Overestimating measurement quality | Review INL, gain/offset drift, ENOB |
| Ignoring 50/60 Hz rejection settings | Noisy readings | Choose a filter setting matched to the mains frequency |
| Leaving unused channels enabled | Slow module update time | Disable unused channels |
| Treating <4 mA as a valid low reading | Missed wire-break faults | Monitor underrange diagnostics |
| No anti-aliasing on SAR modules | Aliased noise appearing as signal | Use analog low-pass filtering or choose an oversampling architecture |
| Inconsistent raw-count ranges between vendors | Incorrect scaling | Read the vendor's module manual for the count-to-signal mapping |

---

### Summary of Key Equations

| Quantity | Formula |
| --- | --- |
| Number of codes | $2^N$ |
| LSB size | $\dfrac{V_{FSR}}{2^N}$ |
| Max quantization error | $\pm\dfrac{1}{2}LSB$ |
| Quantization noise RMS | $\dfrac{LSB}{\sqrt{12}}$ |
| Ideal SNR | $6.02N + 1.76\ \text{dB}$ |
| ENOB | $\dfrac{SINAD - 1.76}{6.02}$ |
| Nyquist criterion | $f_s > 2 f_{max}$ |
| Linear scaling | $EU = EU_{min} + \dfrac{C - C_{min}}{C_{max} - C_{min}}(EU_{max} - EU_{min})$ |

---

**Conclusion**

Analog-to-digital conversion is the point at which a physical measurement becomes data that industrial networks can carry. Resolution defines the granularity of that data, but real-world performance depends on ENOB, noise, linearity, reference stability, filtering, and the architecture of the converter. Good design aligns converter resolution with sensor accuracy, selects filtering suited to the electrical environment, and treats the whole measurement chain as an error budget rather than relying on a single bit-count figure.

**Related Topics**

- 4–20 mA Current Loop Fundamentals and Live Zero
- Signal Conditioning, Filtering, and Anti-Aliasing
- Thermocouple and RTD Input Modules (Cold-Junction Compensation, Linearization)
- HART Protocol Frame Structure and Device Commands
- NAMUR NE43 Fault Signaling Levels
- Digital-to-Analog Conversion and Analog Output Modules
- Calibration, Traceability, and Loop Checking
- Galvanic Isolation and Grounding in Analog I/O
- Scaling of Analog Values in PLC Programming
- Time-Stamping and Data Quality Flags in OPC UA