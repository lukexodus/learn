## Analog to Digital and Digital to Analog Conversion


Analog-to-digital converters (ADCs) and digital-to-analog converters (DACs) form the boundary between the physical and computational domains of a Cyber-Physical System (CPS). An ADC samples and quantizes a continuous-time, continuous-amplitude signal into a stream of digital words that controllers, edge nodes, and analytics can process. A DAC performs the inverse operation, turning digital commands into analog voltages or currents that drive actuators, set references, or generate excitation. In Industry 4.0 systems, converter resolution, linearity, noise, speed, and timing determine the accuracy, latency, and determinism of every measurement and control loop built on top of them.

### 1. Conversion Fundamentals

#### 1.1 Sampling and Quantization

Conversion consists of two independent operations:

1. **Sampling**: discretization in time at sample rate $f_s$
2. **Quantization**: discretization in amplitude to one of $2^N$ levels for an $N$-bit converter

The Nyquist–Shannon sampling criterion states that a band-limited signal with highest frequency component $f_{max}$ can be reconstructed without loss only if:

$$f_s > 2 f_{max}$$

Content above $f_s/2$ folds back into the baseband (aliasing). The frequency at which a tone $f_{in}$ appears after sampling is:

$$f_{alias} = \left| f_{in} - k f_s \right|, \quad k = \text{round}(f_{in}/f_s)$$

An analog anti-aliasing filter (AAF) placed ahead of the ADC attenuates out-of-band content. Bandpass (undersampling) techniques intentionally exploit aliasing when the signal occupies a known narrow band, provided the band lies entirely within one Nyquist zone.

#### 1.2 Resolution, LSB, and Quantization Error

For full-scale range $V_{FS}$ and $N$ bits:

$$V_{LSB} = \frac{V_{FS}}{2^N}$$

The quantization error of an ideal converter lies within $\pm V_{LSB}/2$. Treating this error as uniformly distributed, white noise (valid when the signal is busy relative to the LSB), the RMS quantization noise is:

$$\sigma_q = \frac{V_{LSB}}{\sqrt{12}}$$

The ideal signal-to-noise ratio for a full-scale sine wave is:

$$SNR_{ideal} = 6.02N + 1.76\ \text{dB}$$

**Example: LSB and Noise for a 12-bit ADC**

For $V_{FS} = 3.3\ \text{V}$ and $N = 12$:

$$V_{LSB} = \frac{3.3}{4096} \approx 0.806\ \text{mV}, \qquad \sigma_q = \frac{0.806\ \text{mV}}{\sqrt{12}} \approx 0.233\ \text{mV}$$

The ideal SNR is $6.02 \times 12 + 1.76 = 74.0\ \text{dB}$.

#### 1.3 Transfer Function and Coding

| Coding | Range | Typical Use |
| --- | --- | --- |
| Straight (unsigned) binary | 0 to $V_{FS}$ | Unipolar converters |
| Offset binary | $-V_{FS}/2$ to $+V_{FS}/2$ | Bipolar converters |
| Two's complement | Bipolar, signed arithmetic | Processor-friendly, common in delta-sigma parts |

The ideal ADC transfer function maps input voltage to code:

$$D = \text{floor}\left(\frac{V_{in}}{V_{LSB}}\right), \quad 0 \le D \le 2^N - 1$$

The inverse (code to voltage) for a DAC is:

$$V_{out} = D \cdot V_{LSB} = \frac{D}{2^N} V_{REF}$$

(with $V_{FS} = V_{REF}$ for a typical unipolar DAC; exact scaling of the last code varies by architecture, so consult the datasheet).

### 2. Performance Metrics

#### 2.1 Static Metrics

| Metric | Definition | Impact |
| --- | --- | --- |
| Offset error | Deviation of the first transition from ideal | Constant additive error; removable by calibration |
| Gain error | Deviation of the slope from ideal | Scaling error; removable by calibration |
| DNL (differential nonlinearity) | Deviation of each code width from 1 LSB | $\text{DNL} < -1\ \text{LSB}$ implies missing codes |
| INL (integral nonlinearity) | Deviation of the transfer curve from a straight line | Distortion; hard to calibrate without a lookup table |
| Monotonicity | Output never decreases as code increases | Essential for control loops (DAC) |

DNL and INL are defined as:

$$DNL_k = \frac{W_k - V_{LSB}}{V_{LSB}}, \qquad INL_k = \sum_{j \le k} DNL_j$$

where $W_k$ is the width of code $k$. A DNL that stays greater than $-1\ \text{LSB}$ guarantees no missing codes for an ADC, and a DAC with $|DNL| < 1\ \text{LSB}$ is monotonic.

#### 2.2 Dynamic Metrics

| Metric | Definition |
| --- | --- |
| SNR | Signal power over noise power (excluding harmonics) |
| SINAD | Signal power over noise plus distortion power |
| THD | Total power of harmonics relative to the fundamental |
| SFDR | Ratio of fundamental to the largest spurious tone |
| ENOB | Effective number of bits derived from SINAD |
| Aperture jitter | Sample-time uncertainty, converts to voltage noise |
| Settling time | Time to reach final value within a specified error (DAC) |
| Glitch energy | Transient area at major code transitions (DAC) |

$$ENOB = \frac{SINAD - 1.76}{6.02}$$

Clock jitter with RMS value $\sigma_t$ limits SNR at input frequency $f_{in}$:

$$SNR_{jitter} = -20\log_{10}\left(2\pi f_{in}\,\sigma_t\right)\ \text{dB}$$

**Example: Jitter Limit**

For $f_{in} = 100\ \text{kHz}$ and $\sigma_t = 1\ \text{ns}$:

$$SNR_{jitter} = -20\log_{10}(2\pi \times 10^5 \times 10^{-9}) \approx 64\ \text{dB}$$

This corresponds to about 10.3 effective bits, regardless of the converter's nominal resolution.

The total SNR combines independent contributions in power:

$$SNR_{total} = -10\log_{10}\left(10^{-SNR_q/10} + 10^{-SNR_{jitter}/10} + 10^{-SNR_{thermal}/10}\right)$$

#### 2.3 Noise-Free Resolution

For precision delta-sigma converters, datasheets specify effective resolution (based on RMS noise) and noise-free resolution (based on peak-to-peak noise, often approximated as about 6.6 times RMS). Noise-free resolution is typically about 2.7 bits lower than effective resolution:

$$\text{Noise-free bits} \approx \log_2\left(\frac{V_{FS}}{6.6\,\sigma_n}\right)$$

### 3. ADC Architectures

| Architecture | Resolution | Speed | Latency | Key Characteristics |
| --- | --- | --- | --- | --- |
| Flash | 4–8 bits | GSPS | Very low | $2^N - 1$ comparators; high power and area |
| Pipeline | 8–16 bits | 10s–100s of MSPS | Several clock cycles | Cascaded stages with residue amplification |
| SAR | 8–18 bits | kSPS–few MSPS | One conversion | Binary search; low power; multiplexing friendly |
| Delta-sigma ($\Delta\Sigma$) | 16–32 bits | Hz–hundreds of kSPS | Filter-dependent (multiple samples) | Oversampling with noise shaping |
| Integrating (dual-slope) | High | Very slow | Long | Excellent mains rejection |
| Time-interleaved | Varies | Very high | Low | Multiple ADCs in parallel; mismatch spurs |

#### 3.1 Successive Approximation Register (SAR) ADC

A SAR ADC uses a sample-and-hold (S/H), a comparator, a capacitive DAC (CDAC), and SAR logic to perform a binary search over $N$ cycles.

```mermaid
flowchart LR
    VIN[Vin] --> SH[Sample and Hold]
    SH --> CMP{Comparator}
    CDAC[Capacitive DAC] --> CMP
    CMP --> LOGIC[SAR Logic]
    LOGIC --> CDAC
    LOGIC --> OUT[N-bit Code]
    VREF[Reference] --> CDAC
```

Algorithm for each bit from MSB to LSB: set the bit, compare the CDAC output with the held input, keep the bit if the input is greater, clear it otherwise.

**Example: SAR Conversion (Python)**

```python
def sar_adc(vin, vref, n_bits):
    """Ideal SAR conversion of vin (0 <= vin < vref) to an n_bit code."""
    code = 0
    for bit in reversed(range(n_bits)):
        trial = code | (1 << bit)
        v_dac = vref * trial / (1 << n_bits)
        if vin >= v_dac:
            code = trial
    return code

print(sar_adc(1.30, 3.3, 8))   # 1.30 V on a 3.3 V, 8-bit scale
```

**Output**

The function returns 101 (binary 01100101), since $1.30 / (3.3/256) \approx 100.85$ and the ideal converter floors to the code below.

**SAR input considerations:**

- The sampling capacitor draws a charge spike (kickback) when the switch closes; a driver amplifier with an RC "charge bucket" (series resistor plus shunt capacitor) supplies this charge and limits bandwidth.
- The acquisition time must let the input settle to within half an LSB:

$$t_{acq} \ge (N+1)\ln(2)\,\tau = 0.69(N+1)\,R_{total}C_{total}$$

- Source impedance directly lengthens the settling time constant, so high-impedance sensors need a buffer.
- Multiplexed operation requires that the previous channel's residual charge settle before conversion, otherwise crosstalk appears.

#### 3.2 Delta-Sigma ($\Delta\Sigma$) ADC

A delta-sigma converter uses a low-resolution (often 1-bit) modulator running at a high oversampled rate $f_{mod}$, with feedback that shapes the quantization noise toward high frequencies. A digital decimation filter then removes out-of-band noise and reduces the output data rate.

```mermaid
flowchart LR
    VIN[Vin] --> SUM((Sum))
    SUM --> INT[Integrator]
    INT --> Q[1-bit Quantizer]
    Q --> DAC1[1-bit DAC]
    DAC1 --> SUM
    Q --> DEC[Digital Decimation Filter]
    DEC --> OUT[High-Resolution Output]
```

The oversampling ratio is:

$$OSR = \frac{f_{mod}}{2 f_B}$$

where $f_B$ is the signal bandwidth. For an ideal modulator of order $L$, the in-band SQNR for a 1-bit quantizer is approximately:

$$SQNR \approx 6.02 + 1.76 + 10(2L+1)\log_{10}(OSR) - 10\log_{10}\left(\frac{\pi^{2L}}{2L+1}\right)\ \text{dB}$$

which gives roughly $(6L+3)\ \text{dB}$ improvement per doubling of OSR (9 dB for first order, 15 dB for second order). Practical devices fall short of these ideal figures because of circuit noise, nonideal integrators, and stability limits for higher-order loops.

**Key Points**

- The modulator provides inherent anti-alias help because the analog filter need only reject content near $f_{mod}$ rather than near $f_s/2$ of the output rate, allowing a simple first- or second-order RC filter.
- The digital filter (sinc$^k$ or a combination with FIR stages) sets the output data rate, noise, settling time, and line-frequency rejection. Sinc filters have notches that can be placed at 50 Hz and 60 Hz.
- After a step change (multiplexer switch or gain change), a full filter settling time (several output periods for sinc$^3$ in a non-single-cycle mode) is needed before valid data appear, which limits multiplexed throughput. Many devices offer a single-cycle settling mode.
- Many precision parts integrate a PGA, reference buffers, excitation current sources, burnout detection, and calibration engines.

**Example: Delta-Sigma Output Rate and Noise Trade-off**

If a delta-sigma ADC's modulator runs at 1.024 MHz and the decimation ratio is 1024, the output data rate is 1 kSPS. Halving the decimation ratio to 512 doubles the output rate to 2 kSPS but reduces the in-band oversampling ratio, which raises the RMS noise (typically by around $\sqrt{2}$ or more depending on filter type). Datasheets tabulate noise versus output data rate for each configuration.

#### 3.3 Pipeline ADC

A pipeline ADC divides conversion into stages. Each stage resolves a few bits with a coarse sub-ADC, then subtracts the sub-DAC output and amplifies the residue to the next stage. Digital error correction, using redundant bits (for example, 1.5 bits per stage), tolerates comparator offset. Latency equals several clock cycles, which matters for closed-loop control but not for open-loop data logging.

#### 3.4 Flash ADC

A flash converter uses $2^N - 1$ comparators against a resistor-ladder reference in parallel. Conversion is single-cycle, but power and input capacitance grow exponentially with resolution, so flash is limited to about 8 bits and typically appears as a sub-block of pipeline or folding converters.

#### 3.5 Integrating ADC

A dual-slope integrator first integrates the input for a fixed time $T_1$, then integrates the reference of opposite polarity until the output returns to zero, taking time $T_2$:

$$V_{in} = V_{ref}\frac{T_2}{T_1}$$

Choosing $T_1$ as an integer multiple of the mains period (20 ms or 16.67 ms) nulls line-frequency interference. Speed is low, but linearity and noise rejection are excellent, so this architecture serves precision meters.

#### 3.6 Architecture Selection

| Requirement | Typical Choice |
| --- | --- |
| Precision temperature, weighing, pressure at low bandwidth | Delta-sigma (24-bit) |
| General data acquisition, control loops with low latency | SAR |
| Multiplexed multi-channel measurement | SAR (fast settling) or delta-sigma with single-cycle mode |
| Vibration with wide bandwidth | High-rate SAR, or delta-sigma designed for AC signals (with linear-phase filter) |
| Very high bandwidth (radar, ultrasound, communications) | Pipeline or time-interleaved |
| Motor current and isolated power sensing | Isolated delta-sigma modulator with an external digital filter |

### 4. Front-End Interface for ADCs

#### 4.1 Voltage Reference

Reference error appears directly as gain error. Reference selection criteria:

| Parameter | Consideration |
| --- | --- |
| Initial accuracy | Sets gain error at calibration |
| Temperature coefficient (ppm/°C) | Sets gain drift over temperature |
| Long-term drift | Determines recalibration interval |
| Noise (0.1–10 Hz, µVpp) | Adds to low-frequency noise floor |
| Load regulation and output impedance | SAR converters draw dynamic current from the reference and need a buffer with a decoupling capacitor |

One LSB of a 16-bit converter is about 15.3 ppm of full scale, and of a 24-bit converter about 0.06 ppm, so reference stability requirements grow rapidly with resolution.

A ratiometric measurement, in which the sensor excitation also serves as the ADC reference, cancels excitation drift because both numerator and denominator scale together:

$$D = \frac{V_{in}}{V_{REF}}\,2^N$$

#### 4.2 Input Ranges and Signal Scaling

Scale the sensor signal to occupy roughly 70% to 90% of full scale, leaving headroom for offset and overrange:

$$G = \frac{k\,V_{FS}}{V_{sensor,max}}, \quad k \approx 0.7\text{–}0.9$$

Verify the converter's absolute input range and common-mode range against the datasheet, particularly for single-supply designs and differential inputs.

#### 4.3 Anti-Aliasing Filter Requirements

Attenuation required at the lowest aliasing frequency $f_s - f_{max}$ to bring aliased content below the LSB level:

$$A_{req} \approx 6.02N + 1.76\ \text{dB}$$

A Butterworth filter of order $n$ provides roughly $20n\log_{10}(f/f_c)$ dB above cutoff.

**Example: AAF Order for a SAR System**

A 16-bit SAR ADC samples at $f_s = 100\ \text{kSPS}$ with $f_{max} = 10\ \text{kHz}$. The alias frequency is 90 kHz, and required attenuation is about 98 dB. With $f_c = 10\ \text{kHz}$:

$$n \ge \frac{98}{20\log_{10}(9)} = \frac{98}{19.08} \approx 5.1$$

A 6th-order filter is needed on paper. Increasing $f_s$ (oversampling) followed by digital decimation is often more economical. Practical requirements are usually less severe when actual out-of-band content is small.

#### 4.4 Driver and Charge-Bucket Design

Guidelines for SAR ADC drivers:

- Choose an op-amp whose settling time to $N$-bit accuracy is well within the acquisition window and with low distortion at the signal frequency.
- The shunt capacitor at the ADC input should be much larger than the internal sampling capacitor (commonly 10 or more times) so that the charge step is small.
- The series resistor isolates the amplifier from the capacitive load, giving stability and forming a one-pole low-pass filter with $f_c = 1/(2\pi R C)$.
- Verify with transient simulation and bench measurement of settling.

### 5. Multi-Channel Acquisition and Synchronization

| Scheme | Description | Trade-off |
| --- | --- | --- |
| Multiplexed single ADC | Analog mux feeds one converter | Low cost; channel skew and settling limits |
| Simultaneous sample-and-hold | S/H per channel captures all inputs at one instant; shared ADC converts sequentially | Coherent sampling; added S/H droop and cost |
| One ADC per channel | Parallel converters with common clock | Best coherence; highest cost |

Inter-channel skew $\Delta t$ produces a phase error at signal frequency $f$:

$$\Delta\phi = 360^\circ\cdot f\cdot\Delta t$$

**Example: Skew in Power Monitoring**

With a 5 µs scan skew between voltage and current channels at 50 Hz, the phase error is $360 \times 50 \times 5\times10^{-6} = 0.09^\circ$. This is small at mains frequency, but the same skew at 1 kHz gives $1.8^\circ$, which can be significant for vibration phase analysis or harmonic power measurement.

**Timestamping and synchronization.** In distributed Industry 4.0 deployments, sample timestamps should be captured at the converter using a hardware timer disciplined by IEEE 1588 Precision Time Protocol (PTP) or a Time-Sensitive Networking (TSN) time base, so that multi-node data fusion has a common timeline. Software timestamps taken after buffering add jitter and latency uncertainty.

### 6. DAC Architectures

| Architecture | Resolution | Characteristics |
| --- | --- | --- |
| Binary-weighted resistor | Low (few bits) | Simple; component ratio grows as $2^N$; poor matching at high N |
| R-2R ladder | 8–20 bits | Only two resistor values; good matching; common in precision DACs |
| Current-steering | 8–16 bits, high speed | Switched current sources; fast; used in communications |
| Segmented | Varies | Combines thermometer-coded MSBs with binary LSBs to improve monotonicity and glitch |
| String (resistor-divider) DAC | 8–16 bits | Inherently monotonic; area grows exponentially |
| Delta-sigma DAC | 16–24 bits | Oversampled with noise shaping; digital interpolation; common in audio and high-resolution use |
| PWM with filter | Low-to-moderate | Uses a timer output and RC filter; slow but inexpensive |

#### 6.1 R-2R Ladder DAC

In a voltage-mode R-2R ladder driven by reference $V_{REF}$ and digital bits $b_{N-1}\dots b_0$ (each switching between $V_{REF}$ and ground):

$$V_{out} = V_{REF}\sum_{k=0}^{N-1} b_k\,2^{k-N} = V_{REF}\frac{D}{2^N}$$

The ladder maintains a constant impedance of $R$ at each node, so accuracy depends on resistor ratio matching rather than absolute values. The output typically needs a buffer amplifier because the ladder's output impedance is $R$.

#### 6.2 Output Stages and Actuator Interfaces

| Output Type | Circuit | Typical Use |
| --- | --- | --- |
| Voltage output (0–10 V, ±10 V) | DAC plus gain/offset amplifier | Analog setpoints to drives and valves |
| Current output (4–20 mA) | DAC plus voltage-to-current converter | Process control; noise immune over long cables |
| Isolated output | DAC with isolation barrier and isolated supply | Ground-loop avoidance |
| Bipolar output | Offset-binary coding with level-shift amplifier | AC signals, servo commands |

A current-output stage converts the DAC's voltage to loop current with an op-amp and pass transistor or a dedicated loop-driver IC. Fault behavior (open-loop detection, output state at power-up, and high-impedance modes) should be specified for safety, since a DAC output that glitches at power-up can move an actuator unexpectedly.

#### 6.3 DAC Dynamic Behavior

- **Settling time**: time to reach within $\pm\frac{1}{2}$ LSB after a code change; determined by the output amplifier and load.
- **Glitch energy**: transient area at major-carry transitions (for example, code 0111...1 to 1000...0), which arises from switch timing mismatches.
- **Zero-order hold**: the output holds each code for one sample period, which imposes a sinc frequency response:

$$|H_{ZOH}(f)| = \left|\frac{\sin(\pi f/f_s)}{\pi f/f_s}\right|$$

At $f = f_s/2$, the droop is about $-3.9\ \text{dB}$; a digital or analog inverse-sinc compensation can correct this.

- **Reconstruction filter**: a low-pass filter after the DAC removes images at $k f_s \pm f_{out}$. The filter requirements mirror the anti-aliasing case.

**Example: DAC Resolution for a Control Application**

To position a valve with a 0–10 V command and a required step of 0.5 mV (for fine control), the minimum resolution is:

$$N \ge \log_2\left(\frac{10\ \text{V}}{0.5\ \text{mV}}\right) = \log_2(20000) \approx 14.3 \Rightarrow N = 15\ \text{bits}$$

A 16-bit DAC provides margin. The output amplifier's noise and offset drift must also be below the step size, and the actuator's own resolution and hysteresis usually limit effective control before DAC resolution does.

### 7. Error Sources and Calibration

#### 7.1 Error Model

A simple linear model of an ADC channel:

$$D_{out} = G_{true}\,V_{in} + O_{true}$$

Corrected estimate:

$$\hat{V}_{in} = \frac{D_{out} - O_{cal}}{G_{cal}}$$

#### 7.2 Calibration Techniques

- **Two-point calibration**: measure a low and a high reference to solve for gain and offset.
- **Multi-point or polynomial calibration**: stores a lookup table or polynomial to correct nonlinearity.
- **Internal self-calibration**: many delta-sigma ADCs offer offset and gain self-calibration and system calibration modes; repeat after temperature or PGA-setting changes.
- **Ratiometric design**: cancels excitation and reference drift.
- **Chopping and auto-zeroing**: reduce offset and $1/f$ noise.
- **Shorted-input and reference-injection checks**: periodic diagnostics for drift.

**Example: Two-Point ADC Calibration (Python)**

```python
import numpy as np

def calibrate(raw_lo, raw_hi, ref_lo, ref_hi):
    gain = (ref_hi - ref_lo) / (raw_hi - raw_lo)
    offset = ref_lo - gain * raw_lo
    return gain, offset

def to_volts(raw, gain, offset):
    return gain * np.asarray(raw, dtype=float) + offset

# 16-bit ADC read 25 counts at 0.000 V and 65 000 counts at 5.000 V
g, o = calibrate(25, 65000, 0.0, 5.0)
print(to_volts([25, 32512, 65000], g, o))
```

**Output**

The mapped values are approximately 0.000 V, 2.500 V, and 5.000 V (the midpoint is $32512.5$ counts, so small rounding differences may appear).

#### 7.3 Dithering

When the input signal is small relative to the LSB or highly periodic, quantization error becomes correlated with the signal, producing harmonic distortion rather than noise. Adding a small amount of noise (dither, commonly on the order of 0.5 to 1 LSB RMS) before conversion decorrelates the error and linearizes the average response at the cost of slightly increased noise. Averaging multiple dithered samples then recovers sub-LSB resolution.

#### 7.4 Averaging and Effective Resolution Gains

Averaging $M$ independent samples of uncorrelated noise reduces the RMS noise by $\sqrt{M}$, giving about $0.5\log_2 M$ extra bits, provided that noise is at least about 0.5 LSB RMS (so that quantization is randomized) and that the signal is stationary during the averaging period:

$$N_{eff} \approx N + \frac{1}{2}\log_2 M$$

This gain does not correct systematic errors such as gain, offset, or INL.

### 8. Interfaces, Timing, and Integration

#### 8.1 Digital Interfaces

| Interface | Notes |
| --- | --- |
| SPI | Most common; simple; clock rates up to tens of MHz; chip select per device (or daisy chain) |
| I²C | Lower speed; addressed multi-device bus; suited to slow, low-count channels |
| Parallel | Older or very fast converters; more pins |
| LVDS / JESD204 | High-speed converters; serialized data with deterministic latency options |
| I²S / TDM | Audio-class delta-sigma converters |

Data-ready (DRDY) signals allow interrupt- or DMA-driven reads, avoiding polling and reducing timing jitter in the sampling schedule.

**Example: Interrupt-Driven Acquisition Pattern (Pseudocode)**

```python
# Pseudocode: DRDY-triggered, DMA-assisted acquisition
def on_drdy_interrupt():
    ts = read_hardware_timer()          # timestamp at acquisition edge
    raw = spi_read_24bit()              # or trigger DMA transfer
    sample = sign_extend(raw, 24)
    ring_buffer.push((ts, sample))

def processing_loop():
    while True:
        block = ring_buffer.pop_block(N)
        calibrated = apply_calibration(block)
        publish(calibrated)             # e.g., to fieldbus or OPC UA server
```

#### 8.2 Clocking

Converter performance at high input frequency depends on low-jitter clocks. Use a dedicated low-phase-noise oscillator or clock-conditioning device, keep clock traces away from analog inputs, and avoid clocking the ADC from a noisy digital PLL output when high SNR is required.

#### 8.3 Isolation

Where grounds differ or safety separation is required, isolate the digital interface with digital isolators (capacitive, magnetic, or optical) and supply the analog side through an isolated DC-DC converter. Isolated delta-sigma modulators transmit a bitstream across the barrier and are widely used for motor-drive current and voltage sensing; their propagation delay and common-mode transient immunity (CMTI) matter for control-loop timing and noise immunity.

#### 8.4 Layout and Power Supply

- Place decoupling capacitors (commonly 100 nF ceramic plus a larger bulk capacitor) close to each supply and reference pin.
- Use a solid ground plane, keeping digital return currents away from the analog input area.
- Route differential inputs symmetrically and short.
- Use low-noise linear regulators for analog supplies where noise budgets are tight, since switching-regulator ripple couples into the measurement band (PSRR is finite and frequency dependent).

### 9. ADC and DAC in Control Loops

Converter characteristics enter control-loop design through delay, quantization, and sampling effects.

| Effect | Consequence | Mitigation |
| --- | --- | --- |
| Conversion latency | Adds phase lag; reduces phase margin | Choose low-latency architectures (SAR) for fast loops; account for filter group delay |
| Quantization | Limit cycles and steady-state chatter | Adequate resolution; dithering; deadband |
| Sampling period $T_s$ | Discrete-time dynamics; aliasing of disturbances | Sample at 10 to 20 times the closed-loop bandwidth or faster (guideline) |
| Zero-order-hold DAC | Adds approximately $T_s/2$ effective delay | Include in the plant model |
| Filter group delay | Adds delay in the feedback path | Prefer low-delay filters; Bessel or linear phase where waveform shape matters |

The zero-order hold contributes a delay of roughly half the sampling period, modeled in the Laplace domain as:

$$G_{ZOH}(s) = \frac{1 - e^{-sT_s}}{s} \approx T_s\, e^{-sT_s/2}$$

**Example: Latency Budget for a 1 kHz Control Loop**

| Element | Approximate Delay |
| --- | --- |
| Analog AAF (2nd-order, 2 kHz) | ~0.1–0.2 ms group delay |
| ADC conversion (SAR) | ~0.005 ms |
| Computation | ~0.1 ms |
| ZOH (half sample period at 1 kHz) | 0.5 ms |
| DAC settling and output stage | ~0.01–0.05 ms |
| **Total (approximate)** | **~0.7–0.9 ms** |

These values are illustrative; actual figures depend on hardware and firmware, and the loop's phase margin must be checked with the full delay included.

### 10. Selection Workflow

```mermaid
flowchart TD
    A[Define signal bandwidth, amplitude, accuracy] --> B[Compute required ENOB and sample rate]
    B --> C{Bandwidth and latency needs}
    C -- Low bandwidth, high precision --> D[Delta-sigma ADC]
    C -- Medium bandwidth, low latency --> E[SAR ADC]
    C -- Very high bandwidth --> F[Pipeline or time-interleaved ADC]
    D --> G[Select reference, PGA, filter]
    E --> G
    F --> G
    G --> H[Design AAF and driver]
    H --> I[Plan clocking, isolation, synchronization]
    I --> J[Simulate and prototype]
    J --> K[Calibrate and verify ENOB, INL, noise]
    K --> L{Meets spec?}
    L -- No --> B
    L -- Yes --> M[Release]
```

**Example: Selecting a Converter for a Load-Cell Channel**

Requirements: 20 mV full-scale bridge output, 0.01% resolution (1 part in 10,000), 10 Hz bandwidth, ratiometric bridge, 60 Hz rejection.

1. **Resolution**: 1 part in 10,000 needs about 13.3 bits noise-free after gain. A 24-bit delta-sigma ADC with a PGA provides ample margin even after accounting for noise-free resolution being lower than nominal.
2. **Architecture**: delta-sigma, because bandwidth is low, the noise floor is critical, and the decimation filter can null 50/60 Hz.
3. **Reference**: use the bridge excitation as the ADC reference (ratiometric), buffered as the datasheet requires.
4. **Filtering**: a simple first-order RC differential input filter, since the modulator oversamples heavily; set the digital filter to a low output rate (for example, 10 to 50 SPS) with a sinc notch at the mains frequency.
5. **Calibration**: two-point calibration with known weights, plus the device's internal offset self-calibration.
6. **Diagnostics**: burnout current sources for open-wire detection and monitoring of the reference voltage.

### 11. Common Pitfalls

- Choosing an ADC by nominal bit count rather than ENOB, noise-free resolution, and INL
- Insufficient anti-aliasing attenuation for the target resolution, or sampling without an AAF
- Ignoring SAR input kickback, so the driver cannot settle within the acquisition window
- Multiplexing delta-sigma channels without allowing full digital-filter settling
- Using a reference with insufficient noise or drift for the required accuracy
- Ignoring clock jitter at high input frequencies
- Treating averaging as a fix for systematic errors or when noise is smaller than the LSB
- Neglecting channel-to-channel skew in multiplexed multi-channel systems
- Failing to define DAC power-up and fault output states for actuator safety
- Overlooking ZOH and filter delays in control-loop stability analysis
- Using software timestamps for data that require precise time alignment
- Skipping calibration or assuming datasheet gain and offset hold across temperature

### 12. Conclusion

ADCs and DACs translate between the physical and digital worlds, and their specifications (resolution, ENOB, linearity, noise, speed, latency, and timing accuracy) directly bound measurement accuracy and control performance in CPS. Selecting the right architecture (delta-sigma for precision, SAR for low-latency general acquisition, pipeline for high bandwidth) requires a coordinated design of the reference, driver, anti-aliasing filter, clocking, isolation, and calibration strategy. Treating conversion, delay, and quantization as integral parts of the control and analytics chain, and validating them through simulation and measurement, yields trustworthy data and stable actuation in Industry 4.0 systems.

**Related Topics**

- Analog Front-End Design
- Amplifiers, Filters, and Instrumentation Circuits
- Sampling Theory, Aliasing, and Oversampling
- Delta-Sigma Modulators and Digital Decimation Filters
- Voltage References and Precision Power Supplies
- Sensor Calibration and Traceability
- Time-Synchronized Data Acquisition (IEEE 1588, TSN)
- Digital Signal Processing for Sensor Data (FIR/IIR, Decimation)
- Discrete-Time Control and Sampled-Data Systems
- Industrial Analog I/O Modules (4–20 mA, 0–10 V, HART)