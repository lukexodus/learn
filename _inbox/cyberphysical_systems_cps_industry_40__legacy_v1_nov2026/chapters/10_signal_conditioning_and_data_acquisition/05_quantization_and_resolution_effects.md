## Quantization and Resolution Effects


Quantization is the amplitude-discretization step of analog-to-digital conversion: a continuous-valued sample is mapped to one of a finite set of $2^N$ levels. Resolution is the size of the smallest distinguishable step. In a Cyber-Physical System (CPS), quantization sets a hard floor on measurement granularity, injects an error signal that behaves like noise (or like distortion when the signal is small or periodic), and creates nonlinear effects such as limit cycles inside feedback loops. Understanding these effects allows engineers to size converters, choose gain and reference values, apply dithering and averaging correctly, and predict the consequences of word-length limits in digital controllers and edge analytics.

### 1. Quantization Fundamentals

#### 1.1 Uniform Quantizer Model

An $N$-bit uniform quantizer with full-scale range $V_{FS}$ has a step size (one least significant bit, LSB):

$$\Delta = V_{LSB} = \frac{V_{FS}}{2^N}$$

The quantizer output is:

$$x_q = \Delta \cdot \text{round}\!\left(\frac{x}{\Delta}\right)$$

and the quantization error is $e_q = x_q - x$. For a rounding (mid-tread or mid-riser) quantizer operating within range, the error is bounded:

$$-\frac{\Delta}{2} \le e_q \le \frac{\Delta}{2}$$

A truncating quantizer (floor) has error in $[-\Delta, 0]$ and a mean offset of $-\Delta/2$, which is a systematic bias that rounding avoids.

| Quantizer Type | Zero Handling | Typical Use |
| --- | --- | --- |
| Mid-tread | Zero is a code level | Signed converters, control signals that must be able to read exactly zero |
| Mid-rise | Zero lies between two levels | Some audio and delta-sigma converters |
| Rounding | Error symmetric, zero mean | Standard ADC behavior |
| Truncation | Error one-sided, mean $-\Delta/2$ | Fixed-point arithmetic without rounding |

#### 1.2 Transfer Characteristic

```mermaid
flowchart LR
    X[Analog input x] --> S[Sample and hold]
    S --> Q[Quantizer: round x over delta]
    Q --> C[Digital code D]
    C --> R[Reconstructed value D times delta]
    R --> E[Error e_q = reconstructed minus x]
```

The ideal ADC transfer function maps input to code:

$$D = \text{clip}\!\left(\text{floor}\!\left(\frac{V_{in}}{V_{LSB}}\right),\ 0,\ 2^N - 1\right)$$

Values outside the range saturate (clipping), which is a separate and usually much larger error than quantization error.

### 2. Statistical Model of Quantization Noise

#### 2.1 White-Noise Approximation

When the input signal is "busy" (it spans many LSBs and is not synchronous with the sampling clock), the quantization error is approximately uniformly distributed on $[-\Delta/2, \Delta/2]$, uncorrelated with the signal, and spectrally white. Its power and RMS value are:

$$\sigma_q^2 = \frac{\Delta^2}{12}, \qquad \sigma_q = \frac{\Delta}{\sqrt{12}} \approx 0.289\,\Delta$$

The noise power spreads uniformly over the Nyquist band $[0, f_s/2]$, giving a one-sided noise density:

$$S_q(f) = \frac{\Delta^2}{12}\cdot\frac{2}{f_s} = \frac{\Delta^2}{6 f_s}\quad\left(\text{per Hz, one-sided}\right)$$

#### 2.2 Signal-to-Quantization-Noise Ratio

For a full-scale sinusoid (amplitude $V_{FS}/2$, RMS $V_{FS}/(2\sqrt{2})$):

$$SQNR = 6.02N + 1.76\ \text{dB}$$

For a signal that does not use the full range, the SQNR falls in proportion. If the signal RMS is $\sigma_x$ and the full-scale sine RMS is $V_{FS}/(2\sqrt{2})$:

$$SQNR = 6.02N + 1.76 + 20\log_{10}\!\left(\frac{\sigma_x}{V_{FS}/(2\sqrt{2})}\right)\ \text{dB}$$

Every 6 dB of unused headroom costs one bit of effective resolution.

**Key Points**

- Each added bit improves SQNR by about 6.02 dB and halves the LSB size.
- The formula assumes a full-scale sinusoid; other waveforms have different constants (a full-scale triangle or uniform-distributed signal yields about 6.02N dB).
- Signal crest factor matters: a high-crest-factor signal must be scaled down to avoid clipping, which reduces effective SQNR.

**Example: Resolution Requirement from SNR**

A signal with RMS amplitude 0.5 V must be digitized with SQNR of at least 70 dB on a converter with $V_{FS} = 5\ \text{V}$. The full-scale sine RMS is $5/(2\sqrt{2}) = 1.77\ \text{V}$, so the signal sits at $20\log_{10}(0.5/1.77) = -11\ \text{dB}$ relative to full scale.

$$6.02N + 1.76 - 11 \ge 70 \Rightarrow N \ge \frac{79.2}{6.02} \approx 13.2$$

A 14-bit converter meets the requirement on paper. Thermal noise, jitter, and nonlinearity will consume part of this margin, so a 16-bit converter is a common practical choice.

#### 2.3 When the White-Noise Model Fails

| Condition | Consequence |
| --- | --- |
| Signal amplitude comparable to or below 1 LSB | Error strongly correlated with the signal; output may be stuck or shows staircase behavior |
| Periodic signal with period synchronous to sampling | Error is periodic; appears as discrete harmonics, not noise |
| Slowly varying signal (near-DC) | Output holds one code for long stretches; error is a slowly varying offset |
| Very low-resolution quantizer (1–4 bits) | Noise is signal-dependent |

Bennett's conditions for the white-noise model: the quantizer must not overload, and the joint probability density of the input at successive samples must be smooth over many LSBs. Violations produce tonal distortion instead of noise ([Inference]: the degree of deviation depends on signal and converter details).

### 3. Resolution, Accuracy, and Related Terms

Resolution is frequently confused with accuracy. They are distinct properties.

| Term | Meaning | Example |
| --- | --- | --- |
| Resolution | Smallest step the digital word can represent | 16-bit over 5 V: 76.3 µV |
| Accuracy | Closeness of the reading to the true value | ±0.05% of reading |
| Precision / Repeatability | Scatter of repeated readings | Set by noise |
| Sensitivity | Output change per unit input change | mV per °C |
| Effective resolution | Resolution based on RMS noise, in bits | $\log_2(V_{FS}/\sigma_n)$ |
| Noise-free resolution | Resolution based on peak-to-peak noise | $\log_2(V_{FS}/(6.6\,\sigma_n))$ |
| ENOB | Effective bits from measured SINAD | $(SINAD - 1.76)/6.02$ |

A converter can have high resolution but poor accuracy (offset, gain, or reference errors) and vice versa. The number of bits printed on a datasheet is an upper bound on performance, not a guarantee.

$$ENOB = \frac{SINAD - 1.76}{6.02}$$

Noise-free resolution is approximately 2.7 bits lower than effective resolution when the noise is Gaussian, since $\log_2(6.6) \approx 2.72$.

**Example: Resolution in Engineering Units**

A pressure transmitter spans 0 to 10 bar and feeds a 12-bit ADC with input matched to the full range:

$$\text{Resolution} = \frac{10\ \text{bar}}{4096} \approx 2.44\ \text{mbar per LSB}$$

If the process requires detecting changes of 1 mbar, 12 bits is inadequate and at least 14 bits ($\approx 0.61$ mbar per LSB) is needed, before considering noise, which typically raises the requirement further.

### 4. Combining Quantization with Other Noise Sources

Quantization noise adds in power with analog and timing noise:

$$\sigma_{total}^2 = \sigma_q^2 + \sigma_{thermal}^2 + \sigma_{amp}^2 + \sigma_{ref}^2 + \sigma_{jitter}^2$$

Equivalently, in terms of SNR:

$$SNR_{total} = -10\log_{10}\!\left(10^{-SNR_q/10} + 10^{-SNR_{thermal}/10} + 10^{-SNR_{jitter}/10}\right)$$

The clock-jitter-limited SNR for an input frequency $f_{in}$ and RMS jitter $\sigma_t$:

$$SNR_{jitter} = -20\log_{10}\!\left(2\pi f_{in}\sigma_t\right)\ \text{dB}$$

#### 4.1 Balancing Analog Noise and LSB

The relationship between analog noise RMS $\sigma_n$ and the LSB determines behavior:

| Regime | Condition | Behavior |
| --- | --- | --- |
| Quantization-limited | $\sigma_n \ll \Delta$ | Output often sits at one code; error is deterministic; resolution limited by LSB |
| Balanced | $\sigma_n \approx 0.5\text{ to }1\,\Delta$ | Noise randomizes the quantizer (natural dither); averaging improves resolution |
| Noise-limited | $\sigma_n \gg \Delta$ | Extra bits do not help; effective resolution set by analog noise |

Spending money on more converter bits beyond the noise-limited point yields no benefit unless the analog noise is also reduced.

**Example: Choosing the Number of Bits by Noise**

A conditioned signal has RMS analog noise of 0.5 mV on a 0 to 5 V range.

$$\text{Effective resolution} = \log_2\!\left(\frac{5}{0.0005}\right) = \log_2(10000) \approx 13.3\ \text{bits}$$

A 16-bit ADC has an LSB of 76 µV, much smaller than the noise, so the additional bits merely digitize noise. A 14-bit converter (LSB about 305 µV, comparable to noise) is a cost-effective match. Averaging can then recover additional resolution.

### 5. Dithering

#### 5.1 Purpose

Dither is a small, deliberately added noise signal applied before quantization. It decorrelates the quantization error from the input, converting signal-dependent distortion (harmonics, staircase, dead zones) into signal-independent noise, and it allows averaging to resolve sub-LSB changes.

#### 5.2 Dither Types

| Dither Type | Amplitude Distribution | Effect |
| --- | --- | --- |
| Rectangular (RPDF) | Uniform, width 1 LSB | Removes the mean of the error dependence on signal; residual noise modulation remains |
| Triangular (TPDF) | Sum of two uniform sources, width 2 LSB peak-to-peak | Removes both mean and variance dependence of the error on the signal |
| Gaussian | Normal, RMS about 0.5 to 1 LSB | Common where analog noise already provides dither |
| Subtractive dither | Known dither subtracted digitally after conversion | Best noise performance but needs synchronized reproduction of the dither |

Dither of about 1 LSB RMS is typical for wideband dither, and the total noise power becomes the sum of the quantization and dither powers. For TPDF dither of 1 LSB peak amplitude per source, the additional noise is roughly $\Delta^2/6$, so total error power is approximately $\Delta^2/12 + \Delta^2/6 = \Delta^2/4$ ([Inference]: exact values depend on the dither definition and should be checked for the specific implementation).

**Example: Dithering a Sub-LSB Signal (Python)**

```python
import numpy as np

rng = np.random.default_rng(0)

delta = 1.0                        # LSB size (arbitrary units)
n = 100_000
x = 0.3 * delta                    # constant input, smaller than 1 LSB

def quantize(v, delta):
    return delta * np.round(v / delta)

# Without dither: always rounds to 0, error is a fixed offset
y_plain = quantize(np.full(n, x), delta)

# With TPDF dither (sum of two uniform sources, each +/- 0.5 LSB)
d = (rng.uniform(-0.5, 0.5, n) + rng.uniform(-0.5, 0.5, n)) * delta
y_dith = quantize(x + d, delta)

print("no dither mean :", y_plain.mean())
print("dithered mean  :", y_dith.mean())
```

**Output**

The undithered mean is 0.0, so the 0.3 LSB input is invisible. The dithered mean is close to 0.3 (small statistical variation from the random draw), showing that averaging a dithered output resolves the sub-LSB input. The individual dithered samples are noisier than the undithered ones.

### 6. Averaging and Oversampling for Resolution Gain

#### 6.1 Averaging

Averaging $M$ independent samples of a stationary signal with uncorrelated noise reduces the RMS noise by $\sqrt{M}$, which corresponds to an extra number of bits:

$$N_{eff} \approx N + \frac{1}{2}\log_2 M$$

This requires the noise (analog or dither) to be at least about 0.5 LSB RMS so that quantization error is randomized. It does not correct systematic errors such as offset, gain error, or integral nonlinearity (INL).

#### 6.2 Oversampling and Decimation

Sampling at $f_s' = OSR \cdot f_s$ spreads the fixed quantization noise power over a wider band, and a digital low-pass filter retains only the band $[0, f_s/2]$. For a conventional (non-noise-shaped) converter:

$$\text{SQNR gain} = 10\log_{10}(OSR)\ \text{dB}$$

which corresponds to $0.5\log_2(OSR)$ additional bits (one extra bit per factor-of-four oversampling). Delta-sigma converters add noise shaping, obtaining a much larger improvement per octave of OSR (roughly $(6L+3)$ dB per doubling for an ideal modulator of order $L$).

**Example: Extra Bits from Oversampling**

To gain 4 extra bits with plain oversampling and averaging:

$$0.5\log_2(OSR) = 4 \Rightarrow OSR = 2^8 = 256$$

A 12-bit converter sampling at 256 times the required output rate, with proper digital filtering and decimation, can approach 16 bits of effective resolution for a signal with sufficient noise or dither, at the price of 256 times more samples and processing.

| Method | Bits Gained | Cost |
| --- | --- | --- |
| Averaging $M = 4$ | ~1 bit | 4 times more samples |
| Averaging $M = 16$ | ~2 bits | 16 times more samples |
| Averaging $M = 256$ | ~4 bits | 256 times more samples |
| Delta-sigma, 2nd order, OSR doubling | ~2.5 bits per octave (ideal) | Modulator and digital filter |

### 7. Nonideal Converter Effects on Resolution

#### 7.1 Static Nonlinearities

| Error | Definition | Effect on Resolution |
| --- | --- | --- |
| Offset error | Shift of the transfer curve | Constant bias; removable by calibration |
| Gain error | Slope error | Scaling error; removable by calibration |
| DNL | $DNL_k = (W_k - \Delta)/\Delta$ | $DNL < -1$ LSB implies missing codes |
| INL | Cumulative deviation from a straight line | Distortion; reduces ENOB |
| Missing codes | Codes that never appear | Effective resolution lower than nominal |

$$INL_k = \sum_{j \le k} DNL_j$$

Missing codes and large DNL reduce effective resolution at specific input values, which is critical for closed-loop control near a setpoint where the input dwells at one region of the transfer curve.

#### 7.2 Dynamic Effects

- **Aperture jitter** limits SNR at high input frequency.
- **Reference noise** appears directly as noise on the digital output, since the code is the ratio $V_{in}/V_{REF}$.
- **Thermal (kT/C) noise** of the sampling capacitor sets an analog noise floor $\sqrt{k_BT/C}$ at the sampling instant.
- **Charge injection and kickback** in SAR converters cause signal-dependent errors when the driver cannot settle.

The kT/C noise for a sampling capacitance $C_s$:

$$v_{n,kTC} = \sqrt{\frac{k_BT}{C_s}}$$

**Example: kT/C Limit**

For $C_s = 1\ \text{pF}$ at 300 K: $v_n = \sqrt{4.14\times10^{-21}/10^{-12}} \approx 64\ \mu\text{V RMS}$. For a converter with $V_{FS} = 2\ \text{V}$ and $N = 16$, $\sigma_q = 30.5\ \mu\text{V}/\sqrt{12} \approx 8.8\ \mu\text{V}$, so kT/C noise alone would dominate quantization noise unless the sampling capacitor is larger (about 100 pF or more is typical for high-resolution parts).

#### 7.3 Reference Stability

One LSB corresponds to $1/2^N$ of full scale, so reference drift of $\epsilon$ ppm produces an error of $\epsilon \times 2^N \times 10^{-6}$ LSB at full scale.

| Resolution | 1 LSB (ppm of FS) |
| --- | --- |
| 12 bits | 244 |
| 16 bits | 15.3 |
| 20 bits | 0.95 |
| 24 bits | 0.06 |

A 16-bit system with a reference drift of 50 ppm/°C shifts full scale by about 3.3 LSB per °C, larger than the resolution. Ratiometric measurement (using the sensor excitation as the ADC reference) cancels this dependence.

### 8. Gain, Range, and Headroom Selection

To use the converter's resolution efficiently, scale the signal to occupy a large portion of the input range while leaving headroom for offset and overrange:

$$G = \frac{k\,V_{FS}}{V_{sensor,max}}, \quad k \approx 0.7\text{ to }0.9$$

Programmable gain amplifiers (PGA) extend dynamic range through auto-ranging. The overall dynamic range of a measurement system spanning multiple gain ranges is:

$$DR = 20\log_{10}\!\left(\frac{V_{max}}{V_{min,resolvable}}\right)\ \text{dB}$$

**Example: Load Cell with PGA**

A load cell outputs 0 to 20 mV. With a 24-bit delta-sigma ADC whose $V_{FS} = \pm 2.5\ \text{V}$ and PGA gain 64, the amplified full-scale signal is 1.28 V (about 26% of the full-scale span of 5 V peak-to-peak, or 51% of the $\pm 2.5\ \text{V}$ half-range). The LSB referred to the input is $5\ \text{V}/(2^{24}\times64) \approx 4.7\ \text{nV}$, far below the analog noise, so the effective resolution is set by noise, not by bits.

### 9. Quantization in Digital Processing and Control

Quantization occurs not only at the ADC but in every fixed-word-length operation: coefficient storage, multiplier outputs, accumulators, and the DAC input.

#### 9.1 Sources in a Digital Controller

| Source | Effect |
| --- | --- |
| ADC quantization | Measurement noise, limit cycles |
| Coefficient quantization | Shifts filter poles and zeros; can destabilize high-order IIR filters |
| Arithmetic rounding (fixed point) | Roundoff noise and overflow |
| DAC quantization | Actuation granularity, steady-state error |

#### 9.2 Limit Cycles and Dead Zones

A quantizer inside a feedback loop with integral action can produce sustained small oscillations (limit cycles) because the loop cannot resolve errors smaller than one LSB, and the integrator repeatedly overshoots the quantization threshold. Typical amplitude is on the order of one to a few LSB.

| Mitigation | Effect |
| --- | --- |
| Higher resolution ADC/DAC | Shrinks limit cycle amplitude |
| Deadband around the setpoint | Stops actuator motion for errors within about 1 LSB |
| Dither (used with care) | Breaks correlation; can raise activity in the actuator |
| Anti-windup and integrator clamping | Prevents accumulation of sub-LSB error |
| Oversampling and filtering of the measurement | Reduces effective quantization noise |
| Floating point or wider accumulators | Reduces arithmetic quantization |

#### 9.3 Fixed-Point Word Length

In Q$m$.$n$ fixed-point notation ($m$ integer bits, $n$ fractional bits), the resolution is $2^{-n}$ and the representable range is $[-2^{m-1}, 2^{m-1} - 2^{-n}]$ for signed values. Roundoff noise variance per multiplication is $2^{-2n}/12$.

**Example: Coefficient Quantization of an IIR Filter (Python)**

```python
import numpy as np
from scipy import signal

# 4th-order low-pass Butterworth, cutoff at 0.05 of Nyquist
b, a = signal.butter(4, 0.05)

def quantize_coeffs(c, frac_bits):
    scale = 2 ** frac_bits
    return np.round(c * scale) / scale

for bits in (8, 12, 16):
    aq = quantize_coeffs(a, bits)
    poles = np.roots(aq)
    print(bits, "fractional bits -> max pole radius:", np.max(np.abs(poles)))
```

**Output**

With few fractional bits, the denominator coefficients are coarsely rounded, and the pole radius moves noticeably (and can approach or exceed 1.0, which indicates instability), while at 16 fractional bits the poles stay close to their designed positions. Exact values depend on the filter and rounding, so simulate the specific design. Cascaded second-order sections (SOS) are far less sensitive to coefficient quantization than a single high-order direct form and are the recommended structure for fixed-point implementations.

### 10. Measuring and Verifying Resolution

| Test | Method | Result |
| --- | --- | --- |
| Shorted-input noise | Tie input to a clean reference or short it, collect thousands of samples | RMS and peak-to-peak noise; effective and noise-free resolution |
| Code histogram | Apply a slow linear ramp or a sine wave and histogram the codes | DNL, INL, and missing codes |
| Sine-wave FFT test | Apply a coherent, low-distortion sine near full scale | SNR, SINAD, THD, SFDR, ENOB |
| Step or staircase test | Apply small, known steps | Verifies the practical smallest detectable change |

**Example: Computing Effective and Noise-Free Resolution (Python)**

```python
import numpy as np

def resolution_stats(codes, vfs, n_bits):
    """codes: raw ADC integer samples with a shorted/constant input."""
    lsb = vfs / (2 ** n_bits)
    volts = np.asarray(codes, dtype=float) * lsb
    rms = volts.std(ddof=1)
    pp = volts.max() - volts.min()
    eff_bits = np.log2(vfs / rms) if rms > 0 else float("inf")
    nf_bits = np.log2(vfs / pp) if pp > 0 else float("inf")
    return {"rms_V": rms, "pp_V": pp,
            "effective_bits": eff_bits, "noise_free_bits": nf_bits}
```

Note that peak-to-peak noise grows with record length, so noise-free resolution figures should be compared using the same number of samples.

```mermaid
flowchart TD
    A[Define smallest change to detect] --> B[Compute required LSB and bits]
    B --> C[Estimate analog noise floor]
    C --> D{Noise larger than LSB?}
    D -- Yes --> E[Reduce analog noise or accept noise-limited resolution]
    D -- No --> F[Add dither if signal is near or below LSB]
    E --> G[Consider averaging or oversampling]
    F --> G
    G --> H[Budget reference, jitter, kT/C, INL]
    H --> I[Verify with shorted-input and sine-FFT tests]
    I --> J{Meets requirement?}
    J -- No --> B
    J -- Yes --> K[Release]
```

### 11. Integrated Design Example

Requirement: monitor a furnace temperature with a Type K thermocouple (about 41 µV/°C), needing to resolve 0.1 °C over 0 to 1000 °C, with a 10 Hz bandwidth.

1. **Signal at input**: 0.1 °C corresponds to about 4.1 µV, and full scale is about 41 mV.
2. **Required dynamic range**: $1000/0.1 = 10^4$ steps, about 13.3 bits, before allowing margin for noise. Allowing a factor of about 6.6 (peak-to-peak noise) and a factor of 2 for accuracy margin, target roughly 16.4 noise-free bits.
3. **Converter choice**: a 24-bit delta-sigma ADC with PGA (gain 32 to 64) provides the necessary noise-free resolution at low output data rates, and its digital filter provides oversampling gain and mains rejection.
4. **Noise check**: the amplifier input noise density of about 10 nV/√Hz over a 15.7 Hz equivalent noise bandwidth gives roughly 40 nV RMS, which is about 0.001 °C, well below the 0.1 °C requirement.
5. **Reference and drift**: use a low-drift reference or ratiometric arrangement, and account for cold-junction compensation sensor resolution (the cold-junction measurement has its own resolution requirement, comparable to the target 0.1 °C).
6. **Result**: quantization is negligible compared with sensor, cold-junction, and calibration errors, so the system is accuracy-limited rather than resolution-limited.

**Conclusion of the example:** high resolution does not by itself confer accuracy. The uncertainty budget remains dominated by sensor tolerance, cold-junction compensation, and calibration.

### 12. Common Pitfalls

- Equating the number of converter bits with measurement accuracy or with usable resolution
- Using the $6.02N + 1.76$ dB formula for signals that are not full-scale sinusoids without adjustment
- Buying more bits when analog noise, reference noise, or INL already limits performance
- Averaging without sufficient noise or dither, so quantization error does not randomize
- Expecting averaging or oversampling to correct offset, gain error, or INL
- Applying the white-noise model to sub-LSB, periodic, or synchronous signals
- Truncating instead of rounding in fixed-point code, introducing a bias of half an LSB
- Overlooking coefficient quantization in high-order direct-form IIR filters
- Ignoring quantizer-induced limit cycles in loops with integral action
- Wasting resolution by leaving large unused headroom in the input range
- Comparing noise-free resolution figures measured over different record lengths
- Neglecting reference drift, which can exceed one LSB in high-resolution systems

### 13. Conclusion

Quantization converts amplitude into a finite set of levels and injects an error whose power, $\Delta^2/12$, sets the ideal signal-to-noise limit of $6.02N + 1.76$ dB. Real systems are bounded not only by quantization but also by analog noise, reference stability, clock jitter, sampling-capacitor noise, and converter nonlinearity, so effective resolution (ENOB and noise-free bits) is usually lower than nominal bits. Techniques such as correct gain scaling, dithering, averaging, and oversampling extend usable resolution when noise randomizes the quantizer, while limit cycles, coefficient quantization, and arithmetic rounding must be managed in digital control. Sizing resolution against measurement requirements, verifying with shorted-input and sine-FFT tests, and recognizing when accuracy rather than resolution is the true limit yields reliable CPS measurement and control.

**Related Topics**

- Analog to Digital and Digital to Analog Conversion
- Sampling Theory, Aliasing, and the Nyquist Criterion
- Delta-Sigma Modulators and Noise Shaping
- Digital Filter Design and Fixed-Point Implementation
- Voltage References and Precision Power Supplies
- Sensor Calibration and Uncertainty Budgets
- Limit Cycles and Nonlinear Effects in Sampled-Data Control
- Dithering and Statistical Signal Processing
- Multirate Signal Processing (Decimation and Interpolation)
- ADC Testing and Characterization (Histogram and FFT Methods)