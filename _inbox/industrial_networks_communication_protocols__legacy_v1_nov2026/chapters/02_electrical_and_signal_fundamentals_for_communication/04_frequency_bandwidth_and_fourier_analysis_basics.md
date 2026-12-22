## Frequency, Bandwidth, and Fourier Analysis Basics


### Overview

Every signal on an industrial network, whether a 31.25 kbit/s fieldbus waveform, a 12 Mbit/s PROFIBUS frame, or a 1000BASE-T symbol stream, is a time-varying quantity. It can be described in two equivalent ways: as a function of **time** (what an oscilloscope shows) or as a function of **frequency** (what a spectrum analyzer shows). The bridge between the two views is **Fourier analysis**. The frequency view explains why cables distort fast edges, why a channel has a maximum data rate, why filters and shielding work, and how noise is characterized.

This reference covers:

- Periodic signals, frequency, period, angular frequency, and phase
- Sinusoids and phasor representation
- Fourier series for periodic signals, including the square wave and harmonic content
- Fourier transform, spectra, and key transform properties
- Discrete-time signals, sampling, aliasing, DFT, and FFT
- Bandwidth definitions (−3 dB, null-to-null, occupied, noise-equivalent)
- Rise time and bandwidth, and the link to cable length and data rate
- Nyquist and Shannon limits, line coding, and spectral shape
- Filters, frequency response, and spectral leakage
- Worked examples, a simulation script, measurement practice, and pitfalls

### Quantity Summary

| Quantity | Symbol / Unit | Meaning |
| --- | --- | --- |
| Frequency | $f$ (hertz, Hz) | Number of cycles per second |
| Period | $T$ (seconds, s) | Duration of one cycle, $T = 1/f$ |
| Angular frequency | $\omega$ (rad/s) | $\omega = 2\pi f$ |
| Phase | $\phi$ (rad or degrees) | Offset of a sinusoid relative to a reference |
| Wavelength | $\lambda$ (m) | Spatial period of a wave, $\lambda = v/f$ |
| Bandwidth | $B$ (Hz) | Range of frequencies a signal occupies or a system passes |
| Spectrum | $X(f)$ | Frequency-domain representation of a signal |
| Bit rate | $R_b$ (bit/s) | Number of bits transmitted per second |
| Symbol (baud) rate | $R_s$ (symbols/s) | Number of signaling events per second |

### Frequency, Period, and Phase

A sinusoidal signal is described by amplitude, frequency, and phase:

$$x(t) = A\cos(2\pi f t + \phi) = A\cos(\omega t + \phi)$$



$$f = \frac{1}{T} \qquad \omega = 2\pi f$$

| Prefix | Factor | Example in industrial networks |
| --- | --- | --- |
| kHz | $10^3$ Hz | 31.25 kHz fieldbus bit rate (31.25 kbit/s), 1200/2200 Hz HART tones |
| MHz | $10^6$ Hz | 4 MHz Nyquist frequency of a 8 Mbit/s signal, 100BASE-TX clock rates |
| GHz | $10^9$ Hz | 2.4 GHz and 5 GHz industrial Wi-Fi bands |

**Refresher: wavelength and propagation velocity.** A wave in a medium travels at velocity $v$, related to frequency and wavelength by $v = f\lambda$. In a cable, $v = c \times VF$, where $c \approx 3\times10^8$ m/s and $VF$ is the velocity factor (typically 0.6 to 0.7 for twisted-pair and about 0.66 for common coax). A 10 MHz signal in a cable with $VF = 0.66$ has $\lambda = (0.66)(3\times10^8)/(10^7) \approx 19.8$ m.

### Phasors and Complex Representation

A sinusoid can be represented by a **phasor**, a complex number that holds its amplitude and phase while the common frequency is understood:

$$x(t) = \text{Re}\left\{A e^{j\phi} e^{j\omega t}\right\} \qquad \mathbf{X} = A e^{j\phi}$$

Euler's identity underpins the notation:

$$e^{j\theta} = \cos\theta + j\sin\theta$$

Phasors turn differential equations of linear circuits into algebra, and impedances such as $Z_L = j\omega L$ and $Z_C = 1/(j\omega C)$ operate on phasors directly. A linear, time-invariant (LTI) system responds to a sinusoid with a sinusoid of the **same frequency**, with only amplitude and phase changed. This property is the reason frequency-domain analysis is so effective.

### Fourier Series: Periodic Signals

**Refresher: periodic signal.** A signal is periodic with period $T_0$ if $x(t + T_0) = x(t)$ for all $t$. The fundamental frequency is $f_0 = 1/T_0$. Any reasonably well-behaved periodic signal (satisfying the Dirichlet conditions) can be written as a sum of harmonically related sinusoids.

#### Trigonometric Form

$$x(t) = a_0 + \sum_{n=1}^{\infty}\left[a_n\cos(2\pi n f_0 t) + b_n\sin(2\pi n f_0 t)\right]$$



$$a_0 = \frac{1}{T_0}\int_{0}^{T_0} x(t)\,dt$$



$$a_n = \frac{2}{T_0}\int_{0}^{T_0} x(t)\cos(2\pi n f_0 t)\,dt \qquad b_n = \frac{2}{T_0}\int_{0}^{T_0} x(t)\sin(2\pi n f_0 t)\,dt$$

#### Complex Exponential Form

$$x(t) = \sum_{n=-\infty}^{\infty} c_n e^{j2\pi n f_0 t} \qquad c_n = \frac{1}{T_0}\int_{0}^{T_0} x(t)\,e^{-j2\pi n f_0 t}\,dt$$

The coefficients relate as $c_0 = a_0$ and $c_n = (a_n - jb_n)/2$ for $n > 0$, with $c_{-n} = c_n^*$ for real signals. The magnitude $|c_n|$ versus $n f_0$ is the **line spectrum**, containing discrete lines at integer multiples of the fundamental.

#### Parseval's Relation for Periodic Signals

The average power equals the sum of the power in each harmonic:

$$\frac{1}{T_0}\int_{0}^{T_0}|x(t)|^2\,dt = \sum_{n=-\infty}^{\infty}|c_n|^2$$

#### Symmetry Shortcuts

| Signal symmetry | Result |
| --- | --- |
| Even: $x(-t) = x(t)$ | Only cosine terms ($b_n = 0$) |
| Odd: $x(-t) = -x(t)$ | Only sine terms ($a_n = 0$, $a_0 = 0$) |
| Half-wave symmetry: $x(t + T_0/2) = -x(t)$ | Only odd harmonics |

### Square Wave and Harmonic Content

A symmetric square wave of amplitude $\pm A$ (odd, with half-wave symmetry) has the Fourier series:

$$x(t) = \frac{4A}{\pi}\sum_{k=0}^{\infty}\frac{1}{2k+1}\sin\!\big(2\pi(2k+1)f_0 t\big)$$



$$x(t) = \frac{4A}{\pi}\left[\sin(\omega_0 t) + \frac{1}{3}\sin(3\omega_0 t) + \frac{1}{5}\sin(5\omega_0 t) + \dots\right]$$

Key observations:

- Only **odd harmonics** are present, and their amplitudes fall as $1/n$ (−20 dB/decade).
- The fundamental has amplitude $4A/\pi \approx 1.273A$, which is larger than the square wave's own amplitude.
- A bit stream is a square-wave-like signal, so its sharp edges demand energy at many harmonics. Removing the higher harmonics (by cable attenuation or filtering) rounds the edges.

| Harmonic $n$ | Amplitude relative to $A$ | Amplitude relative to the fundamental |
| --- | --- | --- |
| 1 | 1.273 | 1.000 (0 dB) |
| 3 | 0.424 | 0.333 (−9.5 dB) |
| 5 | 0.255 | 0.200 (−14.0 dB) |
| 7 | 0.182 | 0.143 (−16.9 dB) |
| 9 | 0.141 | 0.111 (−19.1 dB) |

**Refresher: the Gibbs phenomenon.** When a discontinuous signal is approximated with a finite number of Fourier terms, an overshoot of about 9% of the jump height appears near each discontinuity, and it does not vanish as more terms are added, although it narrows. In communication links, band-limiting produces similar ringing near edges.

#### Duty Cycle and Pulse Trains

For a rectangular pulse train of amplitude $A$, pulse width $\tau$, and period $T_0$ (duty cycle $D = \tau/T_0$), the complex coefficients are:

$$c_n = A\,D\,\text{sinc}(nD) \qquad \text{sinc}(x) = \frac{\sin(\pi x)}{\pi x}$$

The envelope has its first null at $f = 1/\tau$. Narrower pulses spread energy over a wider band, which is the fundamental time-bandwidth trade-off.

### Fourier Transform: Non-Periodic Signals

**Refresher: energy signal.** A signal with finite total energy, such as a single pulse, has a continuous spectrum rather than discrete lines. The Fourier transform pair is:

$$X(f) = \int_{-\infty}^{\infty} x(t)\,e^{-j2\pi f t}\,dt$$



$$x(t) = \int_{-\infty}^{\infty} X(f)\,e^{j2\pi f t}\,df$$

$|X(f)|$ is the **magnitude spectrum** and $\angle X(f)$ is the **phase spectrum**. $|X(f)|^2$ is the **energy spectral density**.

#### Parseval's (Rayleigh's) Theorem

$$\int_{-\infty}^{\infty}|x(t)|^2\,dt = \int_{-\infty}^{\infty}|X(f)|^2\,df$$

#### Important Transform Pairs

| Time-domain signal | Frequency-domain $X(f)$ |
| --- | --- |
| Impulse $\delta(t)$ | 1 (flat, contains all frequencies) |
| Constant 1 | $\delta(f)$ |
| $\cos(2\pi f_0 t)$ | $\tfrac{1}{2}[\delta(f-f_0) + \delta(f+f_0)]$ |
| Rectangular pulse of width $\tau$ and height $A$, centered at 0 | $A\tau\,\text{sinc}(f\tau)$ |
| $\text{sinc}(2Bt)$ | Rectangle of width $2B$ and height $1/(2B)$ |
| Gaussian $e^{-\pi t^2}$ | Gaussian $e^{-\pi f^2}$ |
| One-sided exponential $e^{-at}u(t)$, $a>0$ | $\dfrac{1}{a + j2\pi f}$ |

#### Key Properties

| Property | Time domain | Frequency domain |
| --- | --- | --- |
| Linearity | $a x_1(t) + b x_2(t)$ | $a X_1(f) + b X_2(f)$ |
| Time shift | $x(t - t_0)$ | $X(f)\,e^{-j2\pi f t_0}$ (magnitude unchanged, linear phase) |
| Frequency shift (modulation) | $x(t)\,e^{j2\pi f_0 t}$ | $X(f - f_0)$ |
| Time scaling | $x(at)$ | $\dfrac{1}{|a|}X\!\left(\dfrac{f}{a}\right)$ |
| Convolution | $x(t) * h(t)$ | $X(f)\,H(f)$ |
| Multiplication | $x(t)\,y(t)$ | $X(f) * Y(f)$ |
| Differentiation | $\dfrac{dx}{dt}$ | $j2\pi f\,X(f)$ |
| Duality | $X(t)$ | $x(-f)$ |

**Time-scaling** is the formal statement of the time-bandwidth trade-off: compressing a pulse in time by a factor $a$ stretches its spectrum by the same factor.

**Convolution** is why LTI channels are analyzed in the frequency domain: the output spectrum is the product of the input spectrum and the channel's frequency response $H(f)$:

$$Y(f) = X(f)\,H(f)$$

#### Frequency Response

The frequency response $H(f)$ of an LTI system gives its gain and phase shift at each frequency:

$$H(f) = |H(f)|\,e^{j\angle H(f)}$$



$$\text{Gain}_{dB} = 20\log_{10}|H(f)|$$

**Group delay** characterizes how much each frequency component is delayed, and its variation causes dispersion:

$$\tau_g(f) = -\frac{1}{2\pi}\frac{d\angle H(f)}{df}$$

A system with linear phase (constant group delay) delays all frequency components equally and preserves the waveform shape. Nonconstant group delay distorts pulses even when the magnitude response is flat.

### Diagram: Time Domain and Frequency Domain Views

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img">
<title>Square Wave in Time Domain and Its Line Spectrum (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Square Wave: Time Domain and Line Spectrum (svg_diagram)</text>

<text x="190" y="52" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Time domain</text>

<line x1="30" y1="170" x2="350" y2="170" stroke="currentColor" stroke-width="1" />

<line x1="30" y1="70" x2="30" y2="270" stroke="currentColor" stroke-width="1" />

<polyline points="30,220 30,120 110,120 110,220 190,220 190,120 270,120 270,220 350,220" fill="none" stroke="currentColor" stroke-width="2.5" />

<text x="352" y="188" font-family="sans-serif" font-size="12" fill="currentColor">t</text>

<text x="22" y="124" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">+A</text>

<text x="22" y="224" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">−A</text>

<line x1="30" y1="285" x2="190" y2="285" stroke="currentColor" stroke-width="1.5" />

<text x="110" y="302" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Period T0 = 1/f0</text>

<line x1="390" y1="45" x2="390" y2="315" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />

<text x="585" y="52" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Frequency domain</text>

<line x1="420" y1="250" x2="750" y2="250" stroke="currentColor" stroke-width="1" />

<line x1="420" y1="70" x2="420" y2="250" stroke="currentColor" stroke-width="1" />

<line x1="450" y1="250" x2="450" y2="90" stroke="currentColor" stroke-width="4" />

<line x1="510" y1="250" x2="510" y2="180" stroke="currentColor" stroke-width="4" />

<line x1="570" y1="250" x2="570" y2="204" stroke="currentColor" stroke-width="4" />

<line x1="630" y1="250" x2="630" y2="217" stroke="currentColor" stroke-width="4" />

<line x1="690" y1="250" x2="690" y2="226" stroke="currentColor" stroke-width="4" />

<text x="450" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">f0</text>

<text x="510" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">3f0</text>

<text x="570" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">5f0</text>

<text x="630" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">7f0</text>

<text x="690" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">9f0</text>

<text x="752" y="268" font-family="sans-serif" font-size="12" fill="currentColor">f</text>

<text x="412" y="94" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">|c|</text>

<text x="585" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Odd harmonics only, amplitude falls as 1/n</text>

<text x="390" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Sharp edges require energy at many harmonics</text>

</svg>

### Bandwidth

#### Why "Bandwidth" Has Several Meanings

Bandwidth is the width of a range of frequencies, but the definition depends on context. Always identify which definition applies.

| Definition | Description | Typical context |
| --- | --- | --- |
| −3 dB (half-power) bandwidth | Width of the band where $|H(f)|$ is within 3 dB of its peak or passband value | Filters, amplifiers, cables, instruments |
| Null-to-null bandwidth | Width of the main lobe of a spectrum, between the first nulls | Rectangular pulses, line codes |
| Occupied bandwidth | Band containing a stated fraction (commonly 99%) of the total signal power | Radio regulations |
| Noise-equivalent bandwidth (NEB) | Width of an ideal rectangular filter passing the same noise power as the actual filter | Noise calculations |
| Absolute bandwidth | Total width of frequencies with nonzero spectrum | Idealized band-limited signals |
| Analog bandwidth of a channel | Range over which the channel meets attenuation and distortion limits | Cable certification categories (for example, Cat5e specified to 100 MHz) |
| "Bandwidth" as bit rate | Data throughput in bit/s (colloquial usage) | Networking marketing, which is **not** the same as analog bandwidth in hertz |

For baseband signals, bandwidth is measured from 0 Hz to the upper limit. For passband signals (modulated on a carrier), bandwidth is the width of the occupied band around the carrier.

#### Bandwidth of a First-Order Low-Pass System

An RC low-pass filter has the frequency response and −3 dB bandwidth:

$$H(f) = \frac{1}{1 + j\,f/f_c} \qquad B_{-3dB} = f_c = \frac{1}{2\pi RC}$$



$$|H(f)| = \frac{1}{\sqrt{1 + (f/f_c)^2}}$$

Its noise-equivalent bandwidth is $B_{n} = \dfrac{\pi}{2}f_c \approx 1.571\,f_c$.

#### Rise Time and Bandwidth

For a first-order system, the 10%-90% rise time and −3 dB bandwidth are related by:

$$t_r = \frac{\ln 9}{2\pi f_c} = \frac{0.350}{B_{-3dB}} \approx \frac{0.35}{B}$$

This rule of thumb is approximate for other response shapes. A Gaussian response gives a similar constant of about 0.34 to 0.35, and systems with steeper roll-off can differ.

| Bandwidth $B$ | Approximate rise time $t_r = 0.35/B$ |
| --- | --- |
| 1 MHz | 350 ns |
| 10 MHz | 35 ns |
| 100 MHz | 3.5 ns |
| 1 GHz | 350 ps |

When cascading several systems with rise times $t_{r1}, t_{r2}, \dots$, the overall rise time is approximately:

$$t_{r,total} \approx \sqrt{t_{r1}^2 + t_{r2}^2 + \dots + t_{rn}^2}$$

This root-sum-of-squares combination is an approximation that holds best for Gaussian-like responses [Inference].

**Oscilloscope probing rule:** for less than 3% to 5% rise-time error, choose an instrument whose bandwidth is at least 3 to 5 times the highest significant frequency in the signal. A common knee-frequency estimate for a digital edge is:

$$f_{knee} \approx \frac{0.5}{t_r}$$

For a 2 ns edge, $f_{knee} \approx 250$ MHz, so the measurement path should have a bandwidth of well over 250 MHz.

### Sampling, Aliasing, and the Nyquist Theorem

**Refresher: sampling.** Sampling converts a continuous-time signal into a sequence of values taken at intervals $T_s = 1/f_s$, where $f_s$ is the sampling rate. Digital instruments, ADCs, and network interface hardware all work with sampled signals.

#### Nyquist-Shannon Sampling Theorem

A signal band-limited to $B$ (with no components above $B$) can be perfectly reconstructed from its samples if:

$$f_s > 2B$$

The quantity $2B$ is the **Nyquist rate**, and $f_s/2$ is the **Nyquist frequency** (folding frequency).

#### Aliasing

If a component of frequency $f$ exceeds $f_s/2$, it appears in the sampled data as an alias at a lower frequency:

$$f_{alias} = \left|f - k f_s\right| \qquad k = \text{the integer that brings } f_{alias} \text{ into } [0, f_s/2]$$

Example: a 7 kHz tone sampled at $f_s = 10$ kHz appears at $|7 - 10| = 3$ kHz. Aliasing cannot be removed after sampling, so an **anti-aliasing low-pass filter** must precede the ADC.

| Rule | Practical guidance |
| --- | --- |
| Anti-alias filter cutoff | Set below $f_s/2$ with enough roll-off to suppress out-of-band noise to below the ADC resolution |
| Oversampling | Using $f_s$ well above $2B$ relaxes anti-alias filter requirements |
| Data acquisition for industrial signals | Sample at least 2.5 to 10 times the highest frequency of interest (common practice) |

#### Quantization

An ideal $N$-bit ADC has a theoretical maximum signal-to-quantization-noise ratio for a full-scale sine wave:

$$SQNR_{dB} \approx 6.02N + 1.76$$

A 12-bit ADC gives about 74 dB. Real converters achieve lower values, expressed as the effective number of bits (ENOB).

### Discrete Fourier Transform and FFT

**Refresher: DFT.** The Discrete Fourier Transform converts $N$ time samples into $N$ frequency-domain values. The Fast Fourier Transform (FFT) is a family of algorithms that compute the DFT efficiently.

$$X[k] = \sum_{n=0}^{N-1} x[n]\,e^{-j2\pi kn/N} \qquad k = 0, 1, \dots, N-1$$



$$x[n] = \frac{1}{N}\sum_{k=0}^{N-1} X[k]\,e^{j2\pi kn/N}$$

#### Frequency Resolution and Bins

$$\Delta f = \frac{f_s}{N} = \frac{1}{N T_s} = \frac{1}{T_{obs}}$$

Bin $k$ corresponds to frequency $f_k = k\,\Delta f$, valid for $k \le N/2$ for real inputs. The only way to improve true resolution is to **observe the signal for a longer time**. Zero-padding interpolates the spectrum visually but does not add real resolution.

| Parameter | Effect |
| --- | --- |
| Higher $f_s$ | Wider frequency span (up to $f_s/2$), but coarser $\Delta f$ for the same $N$ |
| Larger $N$ | Finer $\Delta f$ and lower noise floor per bin |
| Longer observation time | Better resolution |

The radix-2 FFT reduces the computational cost from $O(N^2)$ to $O(N\log_2 N)$.

#### Spectral Leakage and Windowing

The DFT implicitly treats the captured block as one period of a repeating signal. If the record does not contain an integer number of cycles of a component, the discontinuity at the block boundary spreads that component's energy across neighboring bins, which is called **spectral leakage**. A **window function** tapers the data to reduce leakage at the cost of broader main lobes.

| Window | Main-lobe width (relative) | Side-lobe level (approx.) | Typical use |
| --- | --- | --- | --- |
| Rectangular (none) | Narrowest | About −13 dB | Transients, coherent (integer-cycle) captures |
| Hann | Moderate | About −31 dB | General-purpose spectral analysis |
| Hamming | Moderate | About −41 dB | Narrowband separation with moderate dynamic range |
| Blackman | Wide | About −58 dB | High dynamic range spectra |
| Flat-top | Widest | Very low side lobes | Accurate amplitude measurement of tones |

Values are typical figures from standard references and vary slightly by definition.

#### Power Spectral Density

For random signals and noise, the **power spectral density (PSD)** describes how power is distributed over frequency, with units of W/Hz (or V²/Hz). The total power is the integral of the PSD:

$$P = \int_{-\infty}^{\infty} S_x(f)\,df$$

The **Wiener-Khinchin theorem** states that the PSD is the Fourier transform of the autocorrelation function:

$$S_x(f) = \int_{-\infty}^{\infty} R_x(\tau)\,e^{-j2\pi f\tau}\,d\tau$$

White noise has a flat PSD, and filtered noise power is $\int S_x(f)|H(f)|^2\,df$.

### Data Rate, Bandwidth, and Channel Limits

#### Nyquist Limit for a Noiseless Channel

For an ideal low-pass channel of bandwidth $B$ carrying $M$ distinct signal levels, the maximum bit rate is:

$$R_{b,max} = 2B\log_2 M$$

The maximum symbol rate through an ideal low-pass channel of bandwidth $B$ without intersymbol interference (ISI) is $R_s = 2B$ symbols/s. Realizable (raised-cosine) pulse shaping with roll-off factor $\beta$ uses:

$$B = \frac{R_s}{2}(1 + \beta) \qquad 0 \le \beta \le 1$$

#### Shannon-Hartley Capacity for a Noisy Channel

$$C = B\log_2\!\left(1 + \frac{S}{N}\right)$$

where $S/N$ is the linear signal-to-noise power ratio. For example, a channel with $B = 3\ \text{kHz}$ and $SNR = 30\ \text{dB}$ (a linear ratio of 1000) has:

$$C = 3000\log_2(1001) \approx 29.9\ \text{kbit/s}$$

The capacity is a theoretical upper bound. Practical systems operate below it, and the actual rate depends on coding and implementation.

#### Spectral Efficiency

$$\eta = \frac{R_b}{B}\ \ \text{(bit/s/Hz)}$$

Industrial Ethernet standards improve spectral efficiency with multi-level line codes, as the table shows.

| Standard | Line code / signaling | Symbol rate (per pair) | Approx. fundamental frequency scale |
| --- | --- | --- | --- |
| 10BASE-T | Manchester | 10 Mbaud | Up to 10 MHz (energy concentrated at 5-10 MHz) |
| 100BASE-TX | 4B5B + MLT-3 | 125 Mbaud | MLT-3 reduces fundamental frequency to about 31.25 MHz maximum |
| 1000BASE-T | PAM-5 over four pairs, full duplex | 125 Mbaud per pair | Band of roughly 62.5 MHz fundamental energy, specified up to 100 MHz |
| 10GBASE-T | PAM-16 (DSQ128 with LDPC) | 800 Mbaud per pair | Specified to 500 MHz (Cat6A) |

Confirm details against the applicable IEEE 802.3 clauses.

### Line Codes and Their Spectra

The choice of line code determines how signal energy is spread across frequency, which affects bandwidth, clock recovery, DC balance, and EMI.

| Line code | Description | Spectral characteristics | Where used |
| --- | --- | --- | --- |
| NRZ (non-return-to-zero) | Level represents the bit | Energy concentrated from DC to about $R_b$ with first null at $R_b$, strong DC and low-frequency content | UART, RS-232, RS-485 serial links |
| RZ (return-to-zero) | Pulse returns to zero within the bit | Wider bandwidth (first null at $2R_b$ for 50% duty) | Some optical and infrared links |
| Manchester | Transition in the middle of every bit | No DC component, about twice the NRZ bandwidth, self-clocking | 10BASE-T, FOUNDATION Fieldbus H1, PROFIBUS PA |
| MLT-3 | Three-level cyclic code | Reduced energy at high frequency for the same bit rate, lower EMI | 100BASE-TX |
| PAM-N | Multi-level amplitude | Higher bits per symbol, lower symbol rate for a given bit rate, but higher SNR requirement | 1000BASE-T and 10GBASE-T |
| 4B5B, 8B10B | Block codes that guarantee transitions | Add overhead, provide clock recovery and DC balance | 100BASE-X, Gigabit fiber links |

For random NRZ data, the power spectral density has the shape $S(f) \propto \text{sinc}^2(fT_b)$, with the first null at $f = R_b$.

**Practical rule for NRZ binary signals:** an NRZ signal of bit rate $R_b$ has a worst-case fundamental frequency of $R_b/2$ (alternating 1010 pattern), and the minimum analog bandwidth to pass the data with acceptable edge shape is commonly taken as $R_b/2$ to about $R_b$, depending on how much edge distortion and ISI can be tolerated [Inference].

### Frequency Content of Industrial Signals

| Signal / protocol | Approximate frequency of interest | Notes |
| --- | --- | --- |
| Mains power and harmonics | 50/60 Hz and multiples | Source of low-frequency interference and ground loops |
| HART FSK | 1200 Hz and 2200 Hz | Superimposed on 4-20 mA, filtered so the average analog value is unchanged |
| Process control analog (4-20 mA) | DC to a few Hz | Slow process variables |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | 31.25 kbit/s, Manchester coded, around 31.25 kHz | Spectrum extends to a few hundred kHz |
| CAN | 10 kbit/s to 1 Mbit/s classical, higher with CAN FD data phase | Edges contain energy well into the MHz range |
| RS-485 / Modbus RTU | 9.6 kbit/s to 10 Mbit/s | Edge rate governs EMI as much as bit rate |
| PROFIBUS DP | 9.6 kbit/s to 12 Mbit/s | 12 Mbit/s NRZ gives fundamental up to 6 MHz and harmonics into tens of MHz |
| Industrial Ethernet | 10 / 100 / 1000 Mbit/s | Spectrum up to 100 MHz (Cat5e) and beyond for faster standards |
| Switching power supplies and VFDs | 10 kHz to several hundred kHz fundamental, with harmonics into MHz | Major noise sources in industrial plants |
| Industrial wireless | 2.4 GHz, 5 GHz, sub-GHz bands | Bandwidth of channels ranges from hundreds of kHz to 20-160 MHz |

### Frequency-Domain View of Noise and Interference

- **Thermal noise** has a flat (white) PSD, and noise power grows with bandwidth: $P_n = k_B T B$.
- **Flicker (1/f) noise** dominates at low frequency in amplifiers and sensors.
- **Narrowband interference** (mains hum, switching frequencies, radio carriers) appears as discrete spectral lines.
- **Broadband impulsive noise** (relay contacts, arcing, ESD) contains energy across a wide spectrum.
- **Harmonics** of power converters and motor drives extend high into the radio frequency range.

Narrowing the receiver bandwidth to the signal's needs reduces integrated noise power. Notch and band-pass filters remove specific interference lines, and shielding effectiveness, common-mode rejection, and cable attenuation all vary with frequency.

### Filters and Frequency Selectivity

| Filter type | Passes | Industrial application |
| --- | --- | --- |
| Low-pass | Below the cutoff | Anti-aliasing, noise reduction on analog inputs, edge rate control |
| High-pass | Above the cutoff | DC blocking (AC coupling, transformer-coupled Ethernet) |
| Band-pass | A band around a center frequency | HART FSK detection, radio receivers |
| Band-stop (notch) | Everything except a narrow band | Removing 50/60 Hz hum |

For an ideal-style Butterworth low-pass of order $n$ with cutoff $f_c$:

$$|H(f)|^2 = \frac{1}{1 + (f/f_c)^{2n}}$$

The asymptotic roll-off is $-20n$ dB/decade (about $-6n$ dB/octave). The following table helps compare common filter families.

| Filter family | Magnitude response | Phase / group delay | Typical use |
| --- | --- | --- | --- |
| Butterworth | Maximally flat passband | Moderate group-delay variation | General-purpose signal conditioning |
| Chebyshev | Steeper roll-off with passband ripple | More group-delay variation | When sharp cutoff matters more than flatness |
| Bessel | Gentler roll-off | Nearly constant group delay | Preserving pulse shape |
| Elliptic | Sharpest transition, ripple in passband and stopband | Largest group-delay variation | Strict selectivity |

Q factor for a resonant band-pass system relates center frequency and bandwidth:

$$Q = \frac{f_0}{B_{-3dB}}$$

### Diagram: From Signal to Spectrum to Channel

```mermaid
flowchart LR
    S["Time-domain signal x(t)"] --> FT["Fourier transform: X(f)"]
    FT --> CH["Channel response H(f): attenuation and phase"]
    CH --> Y["Output spectrum Y(f) = X(f) H(f)"]
    Y --> IFT["Inverse transform: y(t)"]
    N["Noise PSD added at the receiver"] --> IFT
    IFT --> R["Received waveform: rounded edges, ISI, noise"]
    R --> D{"Bandwidth and SNR sufficient?"}
    D -->|Yes| OK["Reliable detection"]
    D -->|No| FIX["Lower bit rate, shorten cable, add equalization, improve SNR"]
```

### Worked Examples

**Example 1: Frequency and Period**

A fieldbus runs at 31.25 kbit/s, so each bit lasts:

$$T_b = \frac{1}{31250} = 32\ \mu\text{s}$$

An alternating 1010 pattern has a period of two bits ($64\ \mu\text{s}$) and a fundamental frequency of 15.625 kHz.

**Example 2: Harmonic Amplitudes of a Square Wave**

A 5 V peak square wave ($A = 5\ \text{V}$) has a fundamental amplitude:

$$\frac{4A}{\pi} = \frac{20}{\pi} \approx 6.37\ \text{V}$$

The third harmonic has an amplitude of $6.37/3 \approx 2.12\ \text{V}$, and the fifth is $6.37/5 \approx 1.27\ \text{V}$.

**Example 3: RC Cutoff and Rise Time**

An RC network has $R = 1\ \text{k}\Omega$ and $C = 100\ \text{pF}$.

$$f_c = \frac{1}{2\pi(1000)(100\times10^{-12})} \approx 1.59\ \text{MHz}$$



$$t_r \approx \frac{0.35}{1.59\times10^{6}} \approx 220\ \text{ns}$$

Equivalently $t_r = 2.2\,RC = 2.2(100\ \text{ns}) = 220\ \text{ns}$. A 1 Mbit/s NRZ signal has a 1 $\mu$s bit time, so this edge is acceptable. A 10 Mbit/s signal (100 ns bit time) would not reach full amplitude within one bit.

**Example 4: Bandwidth Needed for a Fieldbus**

A PROFIBUS DP segment runs at 12 Mbit/s with NRZ coding. The fundamental frequency of the alternating pattern is:

$$f_{fund} = \frac{12}{2} = 6\ \text{MHz}$$

The third harmonic lies at 18 MHz and the fifth at 30 MHz. A path that passes only a few MHz would round the edges severely. This is one reason why high-speed segments require specified cable, short stubs, and proper terminations.

**Example 5: Aliasing**

A 50 Hz mains hum is sampled at $f_s = 60$ Hz.

$$f_{alias} = |50 - 60| = 10\ \text{Hz}$$

The sampled data shows a spurious 10 Hz component. Raising $f_s$ above 100 Hz, or applying an anti-aliasing filter, avoids this.

**Example 6: FFT Resolution**

An acquisition takes $N = 4096$ samples at $f_s = 20$ kHz.

$$\Delta f = \frac{20000}{4096} \approx 4.88\ \text{Hz} \qquad T_{obs} = \frac{4096}{20000} = 0.2048\ \text{s}$$

The usable frequency span (for real input) is 0 to 10 kHz. To resolve tones separated by 1 Hz, the observation time must be at least about 1 s (and more when a window broadens the main lobe).

**Example 7: Nyquist Bit Rate**

A noiseless low-pass channel has $B = 4\ \text{kHz}$ and carries 4 levels ($M = 4$):

$$R_{b,max} = 2(4000)\log_2(4) = 16\ \text{kbit/s}$$

**Example 8: Shannon Capacity**

A channel has $B = 1\ \text{MHz}$ and $SNR = 20\ \text{dB}$ (ratio 100):

$$C = 10^6\log_2(101) \approx 6.66\ \text{Mbit/s}$$

Increasing SNR to 30 dB (ratio 1000) yields $C \approx 9.97$ Mbit/s, a gain of about 50% for a 10 dB improvement.

**Example 9: Cascaded Rise Time**

A driver has $t_r = 3\ \text{ns}$, the cable adds $4\ \text{ns}$, and the receiver adds $2\ \text{ns}$.

$$t_{r,total} \approx \sqrt{3^2 + 4^2 + 2^2} = \sqrt{29} \approx 5.39\ \text{ns}$$

Equivalent system bandwidth is about $0.35 / 5.39\ \text{ns} \approx 65\ \text{MHz}$.

**Example 10: Knee Frequency and Instrument Choice**

A driver produces a 1 ns edge. The knee frequency is:

$$f_{knee} \approx \frac{0.5}{1\ \text{ns}} = 500\ \text{MHz}$$

An oscilloscope with at least 1.5 to 2.5 GHz bandwidth is appropriate to capture it with small error. A 100 MHz instrument would show a slower edge than reality.

**Example 11: Noise Bandwidth**

A first-order filter with $f_c = 1\ \text{kHz}$ has a noise-equivalent bandwidth of $\tfrac{\pi}{2}(1000) \approx 1571\ \text{Hz}$. White noise with a PSD of $10\ \text{nV}/\sqrt{\text{Hz}}$ then produces:

$$V_{n,rms} = 10\times10^{-9}\sqrt{1571} \approx 396\ \text{nV}$$

**Example 12: Wavelength and Cable Length**

A 100 MHz signal in a cable with $VF = 0.65$ has:

$$\lambda = \frac{0.65 \times 3\times10^8}{10^8} = 1.95\ \text{m}$$

Cable segments of a significant fraction of $\lambda$ (commonly one-tenth or more) behave as transmission lines, so reflections and termination matter.

### Code Example: Spectrum, Harmonics, Aliasing, and Rise Time

The script builds a square wave from its Fourier series, analyzes it with an FFT, demonstrates aliasing, and shows how band-limiting changes the edge.

```python
import numpy as np

# 1. Fourier series synthesis of a square wave (A = 1, f0 = 1 kHz)
f0, A = 1000.0, 1.0
fs, N = 100_000.0, 10_000            # 0.1 s record -> integer number of cycles
t = np.arange(N) / fs
x = np.where(np.sin(2 * np.pi * f0 * t) >= 0, A, -A)

# 2. FFT of the ideal square wave (rectangular window is fine: integer cycles)
X = np.fft.rfft(x) / N
freqs = np.fft.rfftfreq(N, 1 / fs)
amp = 2 * np.abs(X)                   # single-sided amplitude

print("Harmonic | measured amp | theory 4A/(pi n)")
for n in (1, 3, 5, 7, 9):
    k = int(round(n * f0 * N / fs))
    theory = 4 * A / (np.pi * n)
    print(f"{n:8d} | {amp[k]:12.4f} | {theory:.4f}")

# 3. Band-limit by keeping only harmonics up to n_max (brick-wall filter in frequency)
def bandlimit(x, n_max):
    Xf = np.fft.rfft(x)
    cut = int(round(n_max * f0 * N / fs))
    Xf[cut + 1:] = 0
    return np.fft.irfft(Xf, n=len(x))

for n_max in (1, 5, 21):
    y = bandlimit(x, n_max)
    print(f"Harmonics up to {n_max:2d}: peak = {y.max():.3f}  (Gibbs overshoot above 1.0)")

# 4. Aliasing: 7 kHz tone sampled at 10 kHz
fs_a, f_tone, Na = 10_000.0, 7_000.0, 1000
ta = np.arange(Na) / fs_a
xa = np.sin(2 * np.pi * f_tone * ta)
Xa = np.abs(np.fft.rfft(xa))
fa = np.fft.rfftfreq(Na, 1 / fs_a)
print(f"Aliasing: 7 kHz tone sampled at 10 kHz appears at {fa[np.argmax(Xa)]:.0f} Hz")

# 5. RC rise time check
R, C = 1e3, 100e-12
fc = 1 / (2 * np.pi * R * C)
print(f"RC fc = {fc/1e6:.3f} MHz, 10-90% rise time = {2.2*R*C*1e9:.0f} ns, 0.35/fc = {0.35/fc*1e9:.0f} ns")
```

**Output**

```text
Harmonic | measured amp | theory 4A/(pi n)
       1 |       1.2732 | 1.2732
       3 |       0.4244 | 0.4244
       5 |       0.2546 | 0.2546
       7 |       0.1818 | 0.1819
       9 |       0.1414 | 0.1415
Harmonics up to  1: peak = 1.273  (Gibbs overshoot above 1.0)
Harmonics up to  5: peak = 1.178  (Gibbs overshoot above 1.0)
Harmonics up to 21: peak = 1.090  (Gibbs overshoot above 1.0)
Aliasing: 7 kHz tone sampled at 10 kHz appears at 3000 Hz
RC fc = 1.592 MHz, 10-90% rise time = 220 ns, 0.35/fc = 220 ns
```

The measured amplitudes are shown to the precision typical of this setup, and small differences from theory (in the fourth decimal) arise from the finite sampling grid. The brick-wall peak values are approximate and may differ slightly with sample alignment and numerical details. Exact digits will vary by platform and version.

### Measurement Practice

| Measurement | Instrument | Notes |
| --- | --- | --- |
| Time-domain waveform, rise time | Oscilloscope with adequate bandwidth | Use scope bandwidth of at least 3 to 5 times the knee frequency, and short ground leads |
| Frequency spectrum | Spectrum analyzer, FFT function on an oscilloscope | Set resolution bandwidth (RBW), span, and window appropriately |
| Frequency response of a cable or filter | Vector network analyzer (VNA), or a tracking generator and spectrum analyzer | Measure $|S_{21}|$ for insertion loss and phase |
| Cable certification | Handheld cable certifier | Tests insertion loss, NEXT, and return loss across frequency against the category limit lines |
| EMI emissions | EMI receiver or spectrum analyzer with LISN and antennas | Measurements follow defined standards (for example, CISPR) |
| Noise analysis | FFT analyzer, spectrum analyzer | Use averaging and a suitable RBW because noise level readings scale with $\sqrt{RBW}$ |
| Fieldbus signal quality | Bus analyzer or scope, with waveform and eye-diagram tools | Check amplitude, edge quality, and jitter |

**Spectrum analyzer resolution bandwidth:** noise-like signals read about $10\log_{10}(RBW_2/RBW_1)$ dB higher when RBW is increased. Narrowband signals (tones) do not change in reading. This distinction helps separate noise from discrete interference.

Results vary with instrument bandwidth, probing, sample rate, window selection, and settings.

### Common Pitfalls

- **Confusing bit rate with bandwidth:** bit rate (bit/s) and analog bandwidth (Hz) are different quantities, linked by the line code and modulation scheme.
- **Ignoring harmonics:** a digital signal's useful content extends to several harmonics, so a channel bandwidth equal to the bit rate in Hz is often insufficient for clean edges without careful analysis.
- **Assuming one bandwidth definition:** −3 dB, null-to-null, and occupied bandwidth give different numbers for the same signal.
- **Insufficient oscilloscope bandwidth:** a slow instrument understates amplitude and overstates rise time.
- **Aliasing from inadequate sampling:** sampling too slowly or omitting an anti-aliasing filter creates false low-frequency components that cannot be removed afterwards.
- **Leakage misinterpreted as signal:** a non-integer number of cycles in the record spreads energy across bins. Use an appropriate window.
- **Believing zero-padding improves resolution:** it only interpolates, and true resolution depends on observation time.
- **Neglecting phase and group delay:** a flat magnitude response with nonlinear phase still distorts pulses.
- **Treating the 0.35/B rule as exact:** it is accurate for first-order responses and approximate for others.
- **Applying brick-wall filter intuition to real filters:** real filters have transition bands, ripple, and delay.
- **Ignoring edge rate in EMI:** emissions depend strongly on edge rates (knee frequency), not only on the bit rate.

Actual behavior varies by cable, transceiver, line code, and installation. Consult the relevant standard and device datasheet.

**Key Points**

- Any signal can be described in the time domain or the frequency domain. Fourier analysis links the two, and an LTI channel acts on a signal as $Y(f) = X(f)H(f)$.
- Periodic signals have line spectra (Fourier series). A symmetric square wave contains only odd harmonics with amplitudes $4A/(\pi n)$, and sharp edges require many harmonics.
- Non-periodic signals have continuous spectra (Fourier transform). Compressing a pulse in time widens its spectrum, which is the time-bandwidth trade-off.
- Bandwidth has several definitions (−3 dB, null-to-null, occupied, noise-equivalent), so the context matters. Bit rate in bit/s is not analog bandwidth in Hz.
- Rise time and bandwidth are related by $t_r \approx 0.35/B$ for first-order systems, and cascaded rise times combine approximately as the root sum of squares.
- Sampling requires $f_s > 2B$. Violating it causes aliasing, and an anti-aliasing filter is required before the ADC.
- The DFT/FFT resolution is $\Delta f = f_s/N = 1/T_{obs}$, and windowing trades leakage against main-lobe width.
- Channel limits are $R_{b,max} = 2B\log_2 M$ (Nyquist, noiseless) and $C = B\log_2(1 + S/N)$ (Shannon, noisy).
- Line codes (NRZ, Manchester, MLT-3, PAM-N) shape the spectrum and thereby set bandwidth, DC content, clock recovery, and EMI.
- Cable attenuation, shielding, filtering, and noise all vary with frequency, so a frequency-domain view is essential for design and troubleshooting.

**Conclusion**

Frequency, bandwidth, and Fourier analysis provide the common language for understanding how signals travel through industrial networks. Fourier series and transforms explain why sharp digital edges contain high-frequency energy, why cables and filters round those edges, and why higher data rates demand more bandwidth or more sophisticated line coding. Sampling theory and the DFT make it possible to measure and analyze signals digitally without aliasing or leakage artifacts, while the Nyquist and Shannon limits set the boundaries of what any channel can carry. A working command of these ideas enables correct cable and instrument selection, informed line-code and baud-rate choices, effective noise and EMI diagnosis, and reliable high-speed network design. Always confirm exact limits against the applicable standard, cable datasheet, and device specification.

**Related Topics**

- Decibels, gain, and attenuation in cable, fiber, and wireless links
- Noise sources, coupling mechanisms, and signal-to-noise ratio
- Modulation techniques (ASK, FSK, PSK, QAM) and baseband versus passband transmission
- Line coding, clock recovery, and eye diagrams
- Intersymbol interference, equalization, and pulse shaping
- Transmission line theory, reflections, and TDR
- Filter design for signal conditioning and anti-aliasing
- EMC, shielding, and grounding practices
- Analog-to-digital conversion, sampling, and quantization
- Time-domain versus frequency-domain test methods for industrial networks