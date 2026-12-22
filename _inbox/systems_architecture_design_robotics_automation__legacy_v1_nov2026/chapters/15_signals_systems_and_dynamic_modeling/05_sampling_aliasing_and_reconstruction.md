## Sampling, Aliasing and Reconstruction


### Overview

**Sampling** converts a continuous-time signal $x_c(t)$ into a sequence of numbers $x[n]=x_c(nT_s)$ taken at a uniform **sampling period** $T_s$, with **sampling frequency** $f_s=1/T_s$. **Aliasing** is the irreversible corruption that occurs when the signal contains frequency content that the sampling rate cannot represent, so that different frequencies produce identical samples. **Reconstruction** is the inverse operation: turning a sequence of numbers back into a continuous-time signal, for example with a digital-to-analog converter (DAC), a pulse-width-modulated (PWM) output, or software interpolation.

Two terms are easily confused:

- **Nyquist rate** is $2B$, a property of a *signal* whose highest frequency is $B$ Hz.
- **Nyquist frequency** is $f_s/2$, a property of the *sampling system*.

In robotics and automation, every sensor-to-controller and controller-to-actuator interface is a sampling or reconstruction stage. Current sensing synchronized to PWM, IMU vibration rejection, encoder and camera timing, servo command interpolation, and multi-rate sensor fusion all depend on getting these stages right.

**Key Points**

- Uniform sampling replicates the signal spectrum at every multiple of $f_s$. If the copies overlap, information is lost.
- A signal bandlimited to $B$ Hz is uniquely determined by its samples when $f_s>2B$. Real signals are never perfectly bandlimited, so an analog **anti-aliasing filter** must act *before* sampling.
- Aliasing cannot be undone after sampling. Digital filtering removes content that is genuinely at a low frequency, but it cannot distinguish a true low-frequency component from an alias.
- Any frequency $f$ appears at the **alias frequency** $f_a=\lvert f-f_s\,\mathrm{round}(f/f_s)\rvert\in[0,f_s/2]$.
- Sampling does not reduce noise variance. It folds out-of-band noise into the band of interest.
- Ideal (sinc) reconstruction is non-causal. Practical converters use a **zero-order hold (ZOH)**, which adds a sinc-shaped droop, an average delay of $T_s/2$, and spectral images that must be removed by an analog reconstruction filter or by the actuator's own low-pass behavior.
- Oversampling followed by digital filtering and **decimation** relaxes the analog filter requirement and improves resolution, at the cost of higher data rates.
- Timing quality (jitter, skew, clock drift) limits achievable accuracy at high frequencies, independently of the sampling rate.
- Bandpass (sub-Nyquist) sampling is valid for narrowband signals, but it folds all noise in the front-end bandwidth and places stringent demands on clock jitter.

### Sampling Fundamentals

#### Uniform Sampling and the Spectrum

Use the Fourier transform convention $X_c(j\Omega)=\int_{-\infty}^{\infty}x_c(t)e^{-j\Omega t}dt$, with $\Omega$ in rad/s. The sampling angular frequency is $\Omega_s=2\pi f_s$, and the discrete-time angular frequency is $\omega=\Omega T_s$ rad/sample.

Ideal sampling is modeled as multiplication by an impulse train $p(t)=\sum_{n}\delta(t-nT_s)$. The impulse train has the Fourier series $p(t)=\frac{1}{T_s}\sum_{k}e^{jk\Omega_st}$, so multiplication in time becomes a sum of shifted spectra:

$$X_s(j\Omega)=\frac{1}{T_s}\sum_{k=-\infty}^{\infty}X_c\big(j(\Omega-k\Omega_s)\big)$$

The spectrum of the sample sequence (its discrete-time Fourier transform, DTFT) is the same picture on a normalized frequency axis:

$$X(e^{j\omega})=\frac{1}{T_s}\sum_{k=-\infty}^{\infty}X_c\!\left(j\,\frac{\omega-2\pi k}{T_s}\right)$$

Two consequences follow directly:

1. **Periodicity:** $X(e^{j\omega})$ repeats every $2\pi$ rad/sample, which corresponds to every $f_s$ Hz.
2. **Overlap:** if $X_c$ has content beyond $\pm f_s/2$, neighboring copies overlap and their contributions add. This is aliasing.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 410" width="720" height="410" font-family="sans-serif" font-size="13">
<title>Spectral Replication: Separated vs. Overlapping (svg_diagram)</title>
<rect x="0" y="0" width="720" height="410" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#000000">Spectral Replication: Separated vs. Overlapping (svg_diagram)</text>
<text x="40" y="52" font-weight="bold" fill="#000000">(a) fs &gt; 2B: replicas do not overlap</text>
<line x1="40" y1="170" x2="690" y2="170" stroke="#000000" stroke-width="1.5" />
<polygon points="325,170 365,100 405,170" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="2" />
<polygon points="125,170 165,100 205,170" fill="#fecaca" stroke="#dc2626" stroke-width="2" />
<polygon points="525,170 565,100 605,170" fill="#fecaca" stroke="#dc2626" stroke-width="2" />
<line x1="465" y1="170" x2="465" y2="177" stroke="#000000" />
<line x1="405" y1="170" x2="405" y2="177" stroke="#000000" />
<text x="365" y="192" text-anchor="middle" fill="#000000">0</text>
<text x="405" y="192" text-anchor="middle" fill="#000000">B</text>
<text x="465" y="192" text-anchor="middle" fill="#000000">fs/2</text>
<text x="565" y="192" text-anchor="middle" fill="#000000">fs</text>
<text x="165" y="192" text-anchor="middle" fill="#000000">-fs</text>
<text x="465" y="150" text-anchor="middle" fill="#000000">guard band</text>
<text x="365" y="92" text-anchor="middle" fill="#000000">baseband</text>
<text x="40" y="240" font-weight="bold" fill="#000000">(b) fs &lt; 2B: replicas overlap (aliasing)</text>
<line x1="40" y1="350" x2="690" y2="350" stroke="#000000" stroke-width="1.5" />
<polygon points="325,350 365,280 405,350" fill="#bfdbfe" fill-opacity="0.6" stroke="#1d4ed8" stroke-width="2" />
<polygon points="265,350 305,280 345,350" fill="#fecaca" fill-opacity="0.6" stroke="#dc2626" stroke-width="2" />
<polygon points="385,350 425,280 465,350" fill="#fecaca" fill-opacity="0.6" stroke="#dc2626" stroke-width="2" />
<line x1="395" y1="350" x2="395" y2="357" stroke="#000000" />
<text x="365" y="372" text-anchor="middle" fill="#000000">0</text>
<text x="305" y="372" text-anchor="middle" fill="#000000">-fs</text>
<text x="425" y="372" text-anchor="middle" fill="#000000">fs</text>
<text x="395" y="392" text-anchor="middle" fill="#000000">fs/2</text>
<text x="500" y="310" fill="#000000">overlapping regions = aliased content</text>
<text x="500" y="328" fill="#000000">(copies add into the baseband)</text>
</svg>

#### The Sampling Theorem

**Statement.** Let $x_c(t)$ be bandlimited to $B$ Hz, meaning $X_c(j\Omega)=0$ for $\lvert\Omega\rvert>2\pi B$. If $f_s>2B$, then $x_c(t)$ is uniquely determined by its samples $x[n]=x_c(nT_s)$ and is recovered by

$$x_c(t)=\sum_{n=-\infty}^{\infty}x[n]\,\mathrm{sinc}\!\left(\frac{t-nT_s}{T_s}\right),\qquad \mathrm{sinc}(u)=\frac{\sin(\pi u)}{\pi u}$$

**Proof outline.** With $f_s>2B$, the replicas in $X_s(j\Omega)$ do not overlap. An ideal low-pass filter with gain $T_s$ and any cutoff $f_c$ satisfying $B\le f_c\le f_s-B$ isolates the $k=0$ copy and returns $X_c(j\Omega)$ exactly. For the choice $f_c=f_s/2$, the filter's impulse response is $\mathrm{sinc}(t/T_s)$, which gives the interpolation formula.

**Important details:**

| Point | Explanation |
| --- | --- |
| Strict inequality | At $f_s=2B$ a component exactly at $B$ is ambiguous. For example, $\sin(2\pi Bt)$ sampled at $2B$ yields all zeros, while the cosine survives with a phase-dependent amplitude |
| Sufficient condition | The theorem says $f_s>2B$ is *sufficient* for bandlimited signals. Other signal models (sparse, bandpass, finite rate of innovation) allow recovery from fewer samples under different assumptions |
| Bandlimited means unbounded in time | A nonzero signal cannot be exactly bandlimited and time-limited. Finite records therefore always carry some approximation error |
| Real signals | Noise, switching ripple, and structural resonances contain energy above any chosen $B$. The working requirement is about *attenuating* out-of-band energy below an acceptable level before sampling |
| Reconstruction filter freedom | When $f_s>2B$, the reconstruction filter may have a transition band between $B$ and $f_s-B$. This is what lets practical (non-ideal) filters work |

#### Sampling Random Signals

For a wide-sense stationary random process with autocorrelation $r_c(\tau)$ and power spectral density $S_c(\Omega)=\int r_c(\tau)e^{-j\Omega\tau}d\tau$, the sampled sequence has autocorrelation $r[m]=r_c(mT_s)$, and its spectral density is the **periodized** sum

$$S_d(e^{j\omega})=\sum_m r[m]e^{-j\omega m}=\frac{1}{T_s}\sum_{k=-\infty}^{\infty}S_c\!\left(\frac{\omega-2\pi k}{T_s}\right)$$

The variance is unchanged: $r[0]=r_c(0)$. Sampling therefore does **not** reduce noise power. Noise lying beyond $f_s/2$ is folded into $[0,f_s/2]$. For white sensor noise sampled at rate $f_s$ with variance $\sigma^2$, the one-sided density is $2\sigma^2/f_s$ per Hz, so halving $f_s$ without filtering doubles the noise density seen in band.

#### Real Samplers Are Not Impulses

A physical sample-and-hold circuit averages the input over a finite **aperture time** $\tau_a$, which multiplies the spectrum by approximately $\mathrm{sinc}(f\tau_a)$ (a mild high-frequency droop). The impulse-train model remains the standard analysis tool, with aperture, settling time, and jitter treated as separate non-idealities.

### Aliasing

#### Frequency Folding

Two sinusoids whose frequencies differ by an integer multiple of $f_s$ produce identical samples:

$$\cos\big(2\pi(f+kf_s)nT_s+\phi\big)=\cos\big(2\pi fnT_s+\phi\big),\qquad k\in\mathbb{Z}$$

Every frequency therefore maps into the interval $[0,f_s/2]$:

$$f_a=\left\lvert f-f_s\,\mathrm{round}\!\left(\frac{f}{f_s}\right)\right\rvert$$

The mapping is a triangle wave in $f$ with period $f_s$, called **folding** because the axis is folded at every multiple of $f_s/2$. Regions ("Nyquist zones") of width $f_s/2$ alternate between direct mapping (zones 1, 3, ...) and **spectrally inverted** mapping (zones 2, 4, ...). For a sine (as opposed to a cosine) an inverted zone also flips the sign: $\sin(2\pi(f_s-f_a)nT_s)=-\sin(2\pi f_anT_s)$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" font-family="sans-serif" font-size="13">
<title>Frequency Folding Map (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#000000">Frequency Folding Map (svg_diagram)</text>
<text x="370" y="62" text-anchor="middle" fill="#000000">f = 0.3, 0.7, 1.3, 1.7 fs all appear at fa = 0.3 fs</text>
<line x1="60" y1="300" x2="680" y2="300" stroke="#000000" stroke-width="1.5" />
<line x1="60" y1="90" x2="60" y2="300" stroke="#000000" stroke-width="1.5" />
<text x="70" y="84" fill="#000000">apparent frequency fa</text>
<polyline points="60,300 210,100 360,300 510,100 660,300" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<line x1="60" y1="180" x2="570" y2="180" stroke="#dc2626" stroke-width="1.2" stroke-dasharray="5 4" />
<circle cx="150" cy="180" r="5" fill="#dc2626" />
<circle cx="270" cy="180" r="5" fill="#dc2626" />
<circle cx="450" cy="180" r="5" fill="#dc2626" />
<circle cx="570" cy="180" r="5" fill="#dc2626" />
<text x="52" y="304" text-anchor="end" fill="#000000">0</text>
<text x="52" y="104" text-anchor="end" fill="#000000">fs/2</text>
<text x="52" y="184" text-anchor="end" fill="#000000">0.3fs</text>
<text x="60" y="318" text-anchor="middle" fill="#000000">0</text>
<text x="210" y="318" text-anchor="middle" fill="#000000">fs/2</text>
<text x="360" y="318" text-anchor="middle" fill="#000000">fs</text>
<text x="510" y="318" text-anchor="middle" fill="#000000">3fs/2</text>
<text x="660" y="318" text-anchor="middle" fill="#000000">2fs</text>
<text x="135" y="338" text-anchor="middle" fill="#000000">zone 1</text>
<text x="285" y="338" text-anchor="middle" fill="#000000">zone 2 (inverted)</text>
<text x="435" y="338" text-anchor="middle" fill="#000000">zone 3</text>
<text x="585" y="338" text-anchor="middle" fill="#000000">zone 4 (inverted)</text>
<text x="370" y="364" text-anchor="middle" fill="#000000">true frequency f</text>
</svg>

**Alias table for $f_s=1000$ Hz:**

| True frequency $f$ (Hz) | Alias $f_a$ (Hz) | Comment |
| --- | --- | --- |
| 100 | 100 | In band, unaltered |
| 400 | 400 | Below Nyquist |
| 500 | 500 | Exactly at $f_s/2$, amplitude and phase ambiguous |
| 600 | 400 | Zone 2, inverted |
| 900 | 100 | Zone 2, inverted |
| 1100 | 100 | Zone 3, direct |
| 1300 | 300 | Zone 3, direct |
| 2600 | 400 | Zone 5, direct |

#### Time-Domain Manifestation: The Wagon-Wheel Effect

Periodic visual patterns sampled by a camera at frame rate $f_s$ alias in exactly the same way. A rotor with $N$ symmetric blades spinning at $f_{rot}$ revolutions per second produces a pattern repeating at $f_p=Nf_{rot}$. The apparent pattern rate is the folded, signed version of $f_p$. A *negative* apparent rate means apparent backward rotation.

| Blades | Rotation rate | Pattern rate $f_p$ | Camera rate | Apparent pattern rate | Apparent rotation |
| --- | --- | --- | --- | --- | --- |
| 4 | 7.0 rev/s | 28 Hz | 30 fps | $28-30=-2$ Hz | Backward, about 0.5 rev/s |
| 4 | 7.5 rev/s | 30 Hz | 30 fps | 0 Hz | Appears stationary |
| 4 | 8.0 rev/s | 32 Hz | 30 fps | $+2$ Hz | Forward, about 0.5 rev/s |

The apparent rotation rate is ambiguous for symmetric patterns, because the image repeats after $1/N$ of a revolution. The same mechanism explains flicker beats between pulsed LED lighting and camera exposure timing. Spatial aliasing (moiré) arises when the image sensor's pixel pitch $p$ under-samples fine texture above $1/(2p)$ cycles per unit length.

#### Aliasing of Noise and Interference

Every spectral component folds, whether it is a tone or noise. The folded power at a frequency $f_a$ in band is the sum of the source power at $f_a$ and at all images $kf_s\pm f_a$. This has three practical consequences:

- Broadband wideband noise lying between $f_s/2$ and the front-end bandwidth contributes to the in-band noise floor.
- A narrowband interferer such as switching ripple, radio-frequency coupling, or a structural resonance appears as a spurious tone at its alias frequency. The alias moves when $f_s$ or the interferer frequency changes.
- A spurious tone that stays put when $f_s$ is changed is probably a real in-band signal. One that moves is an alias. Changing $f_s$ slightly and watching the spurious tone is a standard diagnostic.

#### Where Aliasing Arises in Robotic Systems

| Source | Mechanism | Typical mitigation |
| --- | --- | --- |
| Motor current sensing | PWM switching ripple and ringing sampled at the wrong instant or at a low rate | Sample at the PWM carrier's peak or valley (synchronous sampling, where the ripple is at its average), add an analog filter sized against the loop delay |
| Joint encoder or tachometer velocity | High-frequency mechanical vibration sampled by the velocity loop | Filter before downsampling, raise loop rate, mechanical damping |
| IMU on a vibrating platform | Motor, propeller, or gear vibration above the sensor's bandwidth folds into the attitude estimator's band | Enable the sensor's internal digital low-pass, use vibration isolation, choose output data rate consistent with the sensor's filter settings (datasheet-specific) |
| Camera | Temporal aliasing of periodic motion and lighting, spatial moiré | Exposure control, optical low-pass filter, motion-aware processing |
| Lidar and depth sensors | Angular or spatial under-sampling misses thin objects or aliases periodic structure | Match angular resolution to smallest feature, multi-scan fusion |
| Logged data decimation | Plain subsampling (`x[::q]`) of high-rate logs for plots or analysis | Use a filtered decimator |
| Multi-rate fusion | Plain subsampling of a fast sensor to match a slow estimator | Low-pass filter, then decimate |

### Anti-Aliasing Filters

#### Requirements

An **anti-aliasing filter (AAF)** is an analog low-pass filter placed ahead of the sampler. Let $f_p$ be the highest frequency that must be preserved. Content at frequency $f$ with $f_s-f_p\le f$ folds into the band $[0,f_p]$. Content between $f_p$ and $f_s-f_p$ folds *outside* the band of interest and is harmless to the signal of interest (though it may matter for other reasons such as dynamic range). The filter therefore needs:

- a **passband** up to $f_p$ with limited gain error and limited phase distortion,
- a **transition band** between $f_p$ and $f_{stop}=f_s-f_p$,
- a **stopband** above $f_{stop}$ with attenuation $A_s$ dB sufficient to push aliased energy below the noise floor or a fraction of one converter least-significant bit (LSB).

The required stopband attenuation depends on how large the out-of-band energy is relative to the signal. A converter with $b$ bits has a dynamic range of roughly $6.02b$ dB, so a worst-case out-of-band component at full scale needs about $6.02b$ dB of attenuation to fall under one LSB.

The order of a Butterworth filter meeting passband attenuation $A_p$ dB at $f_p$ and stopband attenuation $A_s$ dB at $f_{stop}$ satisfies

$$n\ge\frac{\log_{10}\!\left[\dfrac{10^{A_s/10}-1}{10^{A_p/10}-1}\right]}{2\log_{10}\!\left(f_{stop}/f_p\right)}$$

Because $f_{stop}=f_s-f_p$, raising $f_s$ widens the transition band and reduces the required order:

| $f_s/f_p$ | $f_{stop}/f_p$ | Butterworth order ($A_p=1$ dB, $A_s=60$ dB) |
| --- | --- | --- |
| 3 | 2 | 11 |
| 4 | 3 | 7 |
| 10 | 9 | 4 |
| 20 | 19 | 3 |

This is the main reason **oversampling** simplifies analog design: a modest analog filter plus a sharp digital filter is cheaper and more predictable than a steep analog filter.

#### Filter Families

| Family | Passband | Sharpness (per order) | Phase and delay behavior | Typical use |
| --- | --- | --- | --- | --- |
| Butterworth | Maximally flat | Moderate | Moderate group-delay variation | General-purpose AAF |
| Chebyshev I | Ripple in passband | Sharper than Butterworth | More group-delay variation near cutoff | When passband ripple is acceptable |
| Chebyshev II | Flat passband, ripple in stopband | Sharp | Moderate | When stopband depth at one frequency matters |
| Elliptic | Ripple in both bands | Sharpest | Largest group-delay variation | Minimum order, when phase is unimportant |
| Bessel | Gentle roll-off | Lowest | Nearly constant group delay (best waveform preservation) | Time-domain fidelity, loops sensitive to delay distortion |

For a Butterworth filter of order $n$ and cutoff $\omega_c$, the low-frequency group delay is

$$\tau_g(0)=\frac{1}{\omega_c\sin\!\big(\pi/(2n)\big)}$$

For example, a 4th-order Butterworth filter with a 100 Hz cutoff has about $1/(2\pi\cdot100\cdot\sin(\pi/8))\approx4.2$ ms of delay at low frequency.

#### Filter Lag Inside a Control Loop

The AAF is part of the loop. A first-order filter with corner $f_c$ adds phase $-\arctan(f/f_c)$ at frequency $f$. At the loop's gain crossover frequency $f_{gc}$:

| $f_c/f_{gc}$ | Phase lag at crossover |
| --- | --- |
| 2 | $26.6^\circ$ |
| 5 | $11.3^\circ$ |
| 10 | $5.7^\circ$ |

This creates a design tension: a low filter corner protects against aliasing but consumes phase margin. The usual resolution is to raise $f_s$ so the AAF corner can sit far above the loop crossover while still attenuating at $f_s-f_p$.

#### Practical Notes

- Component tolerances shift the corner frequency. Analyze the worst case, not only the nominal filter.
- External interference (radio-frequency pickup, switching noise) enters the sampler directly. The AAF also serves as the converter's interference filter.
- Delta-sigma ADCs sample internally at a very high rate and include a digital decimation filter, which relaxes the external AAF to a simple first- or second-order filter (device-specific, check the datasheet).
- Digital filtering applied after sampling cannot repair aliasing. If an alias lands in the band of interest, the signal is permanently contaminated.

### Reconstruction

#### Ideal Reconstruction

The sinc interpolation formula is equivalent to applying an ideal low-pass filter with gain $T_s$ and cutoff $f_s/2$ to the impulse train of samples. It is exact for properly sampled bandlimited signals but is **non-causal** (each output depends on all future samples) and has infinite support. For offline processing (logged data), a truncated or windowed sinc approximates it well. For real-time output, causal approximations are needed.

#### Zero-Order Hold

A DAC, a PWM stage, or a digital output register typically holds each value constant for one period:

$$x_{zoh}(t)=x[n],\qquad nT_s\le t<(n+1)T_s$$

This is equivalent to filtering the impulse train with a rectangular pulse of width $T_s$. Its frequency response is

$$H_{zoh}(f)=T_s\,\mathrm{sinc}(fT_s)\,e^{-j\pi fT_s}$$

with these consequences:

| Property | Value | Effect |
| --- | --- | --- |
| Magnitude | $\lvert H_{zoh}\rvert/T_s=\lvert\mathrm{sinc}(fT_s)\rvert$ | Droop across the passband, null at every multiple of $f_s$ |
| Delay | $T_s/2$ (linear phase $-\pi fT_s$) | Erodes phase margin in digital loops |
| Droop at $f_s/2$ | $20\log_{10}(2/\pi)\approx-3.92$ dB | Noticeable near Nyquist |
| Image suppression | Partial only | Images near $f_s\pm f$ are attenuated by about $\lvert\mathrm{sinc}\rvert$ and need further filtering |

The first spectral image of a tone at $f=rf_s$ sits at $(1-r)f_s$. Its level relative to the wanted tone is exactly

$$20\log_{10}\frac{r}{1-r}\ \text{dB}$$

For $r=0.1$ this is $-19.1$ dB, and for $r=0.25$ it is $-9.5$ dB. A ZOH alone therefore leaves strong images for signals that are a sizeable fraction of $f_s$. The remedies are an **analog reconstruction filter** (a low-pass with cutoff near $f_s/2$), an **actuator that low-passes naturally** (motor inertia and winding inductance act as a filter for PWM and DAC commands), or **digital upsampling** before the DAC (oversampling DACs), which pushes the first image far away where a simple analog filter can remove it. The ZOH droop can be pre-compensated with an **inverse-sinc** digital filter.

#### Higher-Order Holds

| Hold | Shape | Frequency magnitude (normalized) | Causality and delay |
| --- | --- | --- | --- |
| Zero-order (ZOH) | Staircase | $\lvert\mathrm{sinc}(fT_s)\rvert$ | Causal, $T_s/2$ average delay |
| First-order, triangular (linear interpolation) | Straight segments between samples | $\mathrm{sinc}^2(fT_s)$ | Non-causal as an interpolator. The causal version waits one sample, adding $T_s$ delay |
| Predictive first-order hold | Extrapolates using the previous two samples | Better in-band, worse images | Causal, but overshoots after abrupt changes |

Higher-order holds suppress images better, at the price of delay or overshoot. In control loops, the ZOH is standard because it is causal and simple.

#### Software Interpolation

Reconstruction also happens in software: servo commands are generated at one rate and sent to a faster inner loop, sensor streams are resampled to a common clock, and trajectories defined at waypoints are sampled at the servo rate.

| Method | Error behavior (for a signal with bounded derivatives) | Smoothness | Typical use |
| --- | --- | --- | --- |
| Zero-order (nearest, previous) | $\le T_s\max\lvert x'\rvert$ | Discontinuous | Hold commands, status values |
| Linear | $\le\frac{T_s^2}{8}\max\lvert x''\rvert$ | Continuous, velocity steps | Sensor timestamp alignment |
| Cubic Hermite or spline | About $O(T_s^4)$ with exact slopes | Continuous velocity, bounded acceleration | Trajectory interpolation |
| Quintic polynomial | Higher order | Continuous acceleration | Jerk-limited motion |
| Windowed sinc, polyphase, Farrow | Low error within the signal band | Smooth | High-quality resampling, fractional delay |

For motion commands, the order of interpolation determines which derivative jumps: holding a position setpoint at a slow rate injects velocity impulses, and linear interpolation injects acceleration impulses. Both can excite structural resonances, so commands sent at a slow rate to a fast servo are typically smoothed by cubic or quintic interpolation or by a low-pass filter.

### Non-Idealities of Practical Sampling

#### Quantization

An ideal $b$-bit converter with full-scale range $V_{FS}$ has step size $\Delta=V_{FS}/2^b$. Under the standard assumptions (error uniform, white, uncorrelated with the signal, signal spans many levels), the noise power is $\Delta^2/12$ and a full-scale sine achieves

$$\mathrm{SQNR}\approx6.02\,b+1.76\ \text{dB}$$

These assumptions fail for small or slowly varying inputs, where the error becomes signal-dependent. Thermal noise, nonlinearity, and offset reduce the **effective number of bits (ENOB)** below the nominal resolution.

#### Clock Jitter

Timing error $\sigma_t$ (RMS) converts to amplitude error proportional to the signal slope. For a sinusoid at frequency $f$ the jitter-limited signal-to-noise ratio is approximately

$$\mathrm{SNR}_{jitter}\approx-20\log_{10}\big(2\pi f\sigma_t\big)\ \text{dB}$$

| Signal frequency | RMS jitter | SNR limit | Equivalent bits |
| --- | --- | --- | --- |
| 1 kHz | 1 ns | 104.0 dB | about 17.0 |
| 100 kHz | 100 ps | 84.0 dB | about 13.7 |
| 1 MHz | 1 ns | 44.0 dB | about 7.0 |

Jitter sensitivity scales with the signal's *absolute* frequency, not with the sampling rate. In software-timed control loops, jitter comes from scheduling latency and interrupt timing, and it should be measured on the target hardware under load.

#### Channel Skew and Synchronization

A multiplexed converter samples channels at slightly different instants. A skew $\Delta t$ causes a phase error $2\pi f\Delta t$ between channels. For a 1 kHz electrical frequency and 1 µs skew, this is $2\pi\cdot10^3\cdot10^{-6}\approx6.3$ mrad, or about $0.36^\circ$. In multi-phase motor control, this error directly distorts the reconstructed current vector, which is why simultaneous-sampling converters and PWM-synchronized triggers are standard.

### Oversampling, Decimation, and Sample-Rate Conversion

#### Oversampling and Noise Spreading

Define the **oversampling ratio** $M=f_s/(2B)$. Quantization noise power is fixed but spreads uniformly over $[0,f_s/2]$. A digital low-pass filter that keeps only $[0,B]$ retains a fraction $1/M$ of it, which gives an SNR improvement of

$$10\log_{10}M\ \text{dB}\quad(\text{about }3\text{ dB, or }0.5\text{ bit, per doubling of }M)$$

| $M$ | SNR improvement | Extra bits |
| --- | --- | --- |
| 4 | 6.02 dB | 1.0 |
| 16 | 12.04 dB | 2.0 |
| 64 | 18.06 dB | 3.0 |
| 256 | 24.08 dB | 4.0 |

This assumes the quantization error is white and independent of the signal (dither may be needed for small signals) and that other noise sources do not dominate. Noise that is already band-limited or correlated between samples does not average down this way.

#### Noise-Shaping (Delta-Sigma) Converters

A delta-sigma modulator wraps a feedback loop around a coarse quantizer to push quantization noise toward high frequencies, where the digital decimation filter removes it. In the standard linear model, an order-$L$ modulator with a $b$-bit quantizer achieves

$$\mathrm{SQNR}\approx6.02b+1.76-10\log_{10}\!\frac{\pi^{2L}}{2L+1}+(20L+10)\log_{10}M\ \text{dB}$$

For a 1-bit quantizer and $M=64$ this gives about 56.8 dB for $L=1$ and about 85.2 dB for $L=2$. These are linear-model estimates. Real modulators deviate because of idle tones, overload behavior, and finite loop gain, so treat them as design estimates.

#### Decimation and Interpolation

**Downsampling** by $M$ keeps every $M$th sample, $y[n]=x[Mn]$, and produces overlapping copies:

$$Y(e^{j\omega})=\frac{1}{M}\sum_{k=0}^{M-1}X\!\left(e^{j(\omega-2\pi k)/M}\right)$$

A **decimator** is therefore a low-pass filter (cutoff $\pi/M$) followed by downsampling. **Upsampling** by $L$ inserts $L-1$ zeros between samples, $Y(e^{j\omega})=X(e^{jL\omega})$, which creates $L-1$ spectral images. An **interpolator** follows it with a low-pass filter (cutoff $\pi/L$, gain $L$) to remove them. **Rational rate conversion** by $L/M$ upsamples by $L$, filters with cutoff $\pi/\max(L,M)$, and downsamples by $M$. For example, 1 kHz to 400 Hz uses $L=2$, $M=5$. Polyphase implementations compute only the outputs that are kept.

| Structure | Properties |
| --- | --- |
| FIR decimator | Linear phase possible, cost proportional to filter length divided by $M$ with polyphase form |
| IIR decimator | Fewer operations, nonlinear phase |
| Cascaded integrator-comb (CIC) | Multiplier-free, suited to large ratios. Magnitude is $\left\lvert\dfrac{\sin(\pi Rf/f_{in})}{R\sin(\pi f/f_{in})}\right\rvert^{K}$ (normalized) for ratio $R$ and $K$ stages. It has passband droop, corrected by a compensation filter, and finite alias rejection near multiples of the output rate |
| Farrow / fractional delay | Asynchronous and fractional-ratio resampling, sample-time alignment |

**Averaging is a weak decimation filter.** A plain $M$-point moving average has response $\dfrac{1}{M}\dfrac{\sin(M\omega/2)}{\sin(\omega/2)}$ with nulls at multiples of $f_s/M$, a delay of $(M-1)/2$ samples, and a first sidelobe only about 13 dB down. It reduces aliasing but does not remove it.

### Sub-Nyquist, Non-Uniform, and Event-Based Sampling

#### Bandpass (Undersampling) Sampling

A narrowband signal occupying $[f_L,f_H]$ with bandwidth $B=f_H-f_L$ can be sampled below $2f_H$ if the replicas fall between copies without overlapping. The condition for an integer $n$ with $1\le n\le\lfloor f_H/B\rfloor$ is

$$\frac{2f_H}{n}\le f_s\le\frac{2f_L}{n-1}$$

(with the upper limit infinite for $n=1$). The band then sits in the $n$th Nyquist zone. Even-numbered zones invert the spectrum.

Example for a 20 to 25 MHz band: $n=1$ needs $f_s\ge50$ MHz, $n=2$ allows 25 to 40 MHz, $n=3$ allows 16.67 to 20 MHz, $n=4$ allows 12.5 to 13.33 MHz, and $n=5$ allows exactly 10 MHz (no guard band, impractical).

Cautions: a narrow **bandpass** AAF is required before the sampler, all noise within the front-end bandwidth folds into the band (an SNR penalty), and the sampler's analog bandwidth and **jitter** are set by the *carrier* frequency and not by $B$. Applications in robotics include radar and ultrasonic receivers and narrowband vibration sensing.

#### Non-Uniform Sampling

If sampling instants are irregular (timing jitter, dropped samples, asynchronous sensors, event triggers), spectral replicas no longer form clean copies. Key facts:

- For stable recovery of a bandlimited signal, the *average* sampling density must be at least the Nyquist rate (Landau's result).
- Random (jittered) sampling can convert coherent aliases into broadband noise, trading distinct spurs for a higher noise floor.
- Unevenly sampled data can be analyzed with methods such as the Lomb-Scargle periodogram, or resampled to a uniform grid by interpolation (with attention to the interpolation error).

#### Event-Based Sampling

Send-on-delta and level-crossing schemes sample when the signal changes by more than a threshold $\delta$. They reduce network traffic and computation for slowly varying signals. Event cameras and some encoders behave this way. Reconstruction between events is commonly a hold, with error bounded by $\delta$ for ideal signals. Uniform-sampling theory does not apply directly, so analysis uses amplitude-domain error bounds.

#### Compressed Sensing

If a signal is sparse in some basis and the measurement process is sufficiently incoherent with it, recovery from fewer random measurements than the Nyquist count is possible, with conditions such as the restricted isometry property. It is used in imaging and some spectral-sensing contexts. It does not replace an AAF in general-purpose real-time control.

### Sampling in Robotic System Architecture

```mermaid
flowchart LR
    X["Analog signal x(t) plus noise and interference"] --> AAF["Analog anti-alias filter"]
    AAF --> SH["Sample and hold at fs"]
    SH --> Q["Quantizer, b bits"]
    Q --> DSP["Digital filter, decimation, control law"]
    DSP --> DAC["DAC or PWM with zero-order hold"]
    DAC --> RF["Reconstruction filter or actuator low-pass"]
    RF --> Y["Continuous output y(t)"]
    CLK["Low-jitter sample clock"] -.-> SH
    CLK -.-> DAC
```

#### Choosing the Sampling Rate

Sampling rate is chosen from several constraints at once.

| Constraint | Typical guidance |
| --- | --- |
| Sampled-data control | Often 10 to 30 times the closed-loop bandwidth (heuristic, application-dependent), set by the allowable phase loss from ZOH and computation delay |
| Data acquisition with an AAF | Often 2.5 times or more the highest frequency of interest, because real filters need a transition band (spectrum analyzers commonly use about 2.56 times) |
| Anti-aliasing filter order | Higher $f_s$ permits a lower-order analog filter (see the order table) |
| Computation and bandwidth budget | Higher $f_s$ costs CPU, bus bandwidth, and storage |
| Delay budget | ZOH adds $T_s/2$, and any one-sample computation latency adds $T_s$ |

Worked example: a loop with crossover $\omega_{gc}=200$ rad/s and $T_s=2$ ms. The ZOH phase loss is about $200\cdot0.002/2=0.2$ rad, or $11.5^\circ$. Adding one sample of computation delay makes the total delay $1.5T_s=3$ ms and the loss $0.6$ rad, or $34.4^\circ$, which can consume most of a $45^\circ$ margin.

#### Multi-Rate Systems and Interfaces

Robotic controllers typically nest loops running at different rates (for example, a fast current loop, a slower velocity loop, a slower position loop, and an asynchronous planner). Rules at each interface:

- **Fast to slow (downsampling):** low-pass filter first, then decimate. The filter must cut off below the slower loop's Nyquist frequency.
- **Slow to fast (upsampling):** interpolate or smooth the command. A held slow setpoint creates steps that excite resonances in the fast loop.
- **Synchronization:** trigger converters from a common hardware clock. Synchronize current sampling with PWM. Use hardware timestamps at acquisition, not at message arrival.
- **Sensor alignment:** resample to a common clock with interpolation (between timestamped samples), never extrapolation, and document the added latency.

### Practical Examples

**Example: Aliases Produce Identical Samples**

```python
import numpy as np

fs = 1000.0
n = np.arange(64)

def alias_freq(f, fs):
    return abs(f - fs * np.round(f / fs))

tones = [100.0, 900.0, 1100.0, 1900.0]
x = {f: np.cos(2*np.pi*f*n/fs) for f in tones}

for f in tones:
    print(f"{f:7.1f} Hz -> alias {alias_freq(f, fs):6.1f} Hz   "
          f"identical to 100 Hz samples: {np.allclose(x[f], x[100.0])}")

print("sine at fs/2 is numerically zero:", bool(np.max(np.abs(np.sin(2*np.pi*500.0*n/fs))) < 1e-9))
```

**Output**

```text
  100.0 Hz -> alias  100.0 Hz   identical to 100 Hz samples: True
  900.0 Hz -> alias  100.0 Hz   identical to 100 Hz samples: True
 1100.0 Hz -> alias  100.0 Hz   identical to 100 Hz samples: True
 1900.0 Hz -> alias  100.0 Hz   identical to 100 Hz samples: True
sine at fs/2 is numerically zero: True
```

Four different analog tones are indistinguishable once sampled at 1 kHz. A sine at exactly $f_s/2$ vanishes entirely, which illustrates why the sampling theorem requires a strict inequality.

**Example: Anti-Aliasing Filter Order versus Oversampling**

```python
import numpy as np
from scipy import signal

f_pass = 100.0                                  # Hz, band that must survive
for ratio in [3, 4, 10, 20]:
    fs = ratio * f_pass
    f_stop = fs - f_pass                        # content above this folds into the band
    n, _ = signal.buttord(2*np.pi*f_pass, 2*np.pi*f_stop,
                          gpass=1.0, gstop=60.0, analog=True)
    print(f"fs = {ratio:2d} x f_pass  ->  Butterworth order {n}")
```

**Output**

```text
fs =  3 x f_pass  ->  Butterworth order 11
fs =  4 x f_pass  ->  Butterworth order 7
fs = 10 x f_pass  ->  Butterworth order 4
fs = 20 x f_pass  ->  Butterworth order 3
```

Order drops quickly as $f_s$ rises because the transition band widens. The same formula is evaluated in closed form in the filter-family section.

**Example: Zero-Order Hold Droop and Image Levels**

```python
import numpy as np

def zoh_mag_db(f_over_fs):
    return 20*np.log10(np.abs(np.sinc(f_over_fs)))     # np.sinc(x) = sin(pi x)/(pi x)

for r in [0.10, 0.25, 0.50]:
    print(f"passband droop at {r:.2f} fs : {zoh_mag_db(r):6.2f} dB")

for r in [0.10, 0.25]:
    image = zoh_mag_db(1 - r) - zoh_mag_db(r)            # first image vs wanted tone
    print(f"first image of a {r:.2f} fs tone : {image:6.2f} dB relative to the tone")
```

**Output**

```text
passband droop at 0.10 fs :  -0.14 dB
passband droop at 0.25 fs :  -0.91 dB
passband droop at 0.50 fs :  -3.92 dB
first image of a 0.10 fs tone : -19.08 dB relative to the tone
first image of a 0.25 fs tone :  -9.54 dB relative to the tone
```

The image levels equal $20\log_{10}\!\big(r/(1-r)\big)$ exactly. A ZOH alone leaves strong images for signals that are a large fraction of $f_s$.

**Example: Bandpass Sampling Ranges**

```python
import numpy as np

fL, fH = 20e6, 25e6
B = fH - fL
for n in range(1, int(np.floor(fH / B)) + 1):
    lo = 2*fH / n
    hi = np.inf if n == 1 else 2*fL / (n - 1)
    print(f"n = {n}:  {lo/1e6:7.3f} MHz <= fs <= {hi/1e6:7.3f} MHz")
```

**Output**

```text
n = 1:   50.000 MHz <= fs <=     inf MHz
n = 2:   25.000 MHz <= fs <=  40.000 MHz
n = 3:   16.667 MHz <= fs <=  20.000 MHz
n = 4:   12.500 MHz <= fs <=  13.333 MHz
n = 5:   10.000 MHz <= fs <=  10.000 MHz
```

Each row is a valid sampling-rate window. Choose the interior of a window for guard bands. The $n=5$ row is a single point and is not practical.

**Example: Jitter-Limited SNR**

```python
import numpy as np

def snr_jitter_db(f_hz, sigma_s):
    return -20*np.log10(2*np.pi*f_hz*sigma_s)

for f, s in [(1e3, 1e-9), (1e5, 1e-10), (1e6, 1e-9)]:
    snr = snr_jitter_db(f, s)
    enob = (snr - 1.76) / 6.02
    print(f"f = {f:9.0f} Hz, jitter = {s*1e12:6.0f} ps -> SNR limit {snr:6.1f} dB (about {enob:4.1f} bits)")
```

**Output**

```text
f =      1000 Hz, jitter =   1000 ps -> SNR limit  104.0 dB (about 17.0 bits)
f =    100000 Hz, jitter =    100 ps -> SNR limit   84.0 dB (about 13.7 bits)
f =   1000000 Hz, jitter =   1000 ps -> SNR limit   44.0 dB (about  7.0 bits)
```

The same clock that is ample at 1 kHz limits a 1 MHz signal to about 7 effective bits.

**Example: Comparing Reconstruction Methods**

```python
import numpy as np

fs = 40.0
Ts = 1/fs
n = np.arange(-40, 121)                          # padded record around the region of interest
x_n = np.sin(2*np.pi*3*n*Ts) + 0.5*np.cos(2*np.pi*7*n*Ts)

t = np.linspace(0.5, 1.5, 2001)
x_true = np.sin(2*np.pi*3*t) + 0.5*np.cos(2*np.pi*7*t)

x_zoh  = x_n[np.floor(t/Ts).astype(int) + 40]    # zero-order hold
x_lin  = np.interp(t, n*Ts, x_n)                 # linear interpolation
x_sinc = np.array([np.sum(x_n * np.sinc((tt - n*Ts)/Ts)) for tt in t])   # truncated sinc

for name, xr in [("zero-order hold", x_zoh), ("linear", x_lin), ("truncated sinc", x_sinc)]:
    print(f"{name:16s} max error = {np.max(np.abs(xr - x_true)):.4f}")
```

**Output** (approximate, the sinc value depends on record length)

```text
zero-order hold  max error = about 0.9
linear           max error = about 0.1
truncated sinc   max error = a few 1e-3
```

The ordering reflects the error bounds $T_s\max\lvert x'\rvert$ for the hold and $(T_s^2/8)\max\lvert x''\rvert$ for linear interpolation. The bandlimited signal here (3 and 7 Hz) sits well below $f_s/2=20$ Hz, so the truncated sinc sum is accurate.

**Example: Naive Subsampling versus Filtered Decimation**

```python
import numpy as np
from scipy import signal

fs, q = 1000.0, 10
t = np.arange(0, 2.0, 1/fs)
x = np.sin(2*np.pi*5*t) + 0.5*np.sin(2*np.pi*130*t)      # slow motion + vibration

x_naive = x[::q]
x_filt  = signal.decimate(x, q, ftype="fir", zero_phase=True)

def amp_at(sig, fs_new, f0):
    S = 2*np.abs(np.fft.rfft(sig)) / len(sig)
    f = np.fft.rfftfreq(len(sig), 1/fs_new)
    return float(S[np.argmin(np.abs(f - f0))])

for name, sig in [("naive x[::10]", x_naive), ("FIR decimate", x_filt)]:
    print(f"{name:14s} 5 Hz: {amp_at(sig, fs/q, 5):.3f}   30 Hz: {amp_at(sig, fs/q, 30):.3f}")
```

**Output** (naive row exact, filtered row approximate)

```text
naive x[::10]  5 Hz: 1.000   30 Hz: 0.500
FIR decimate   5 Hz: about 1.000   30 Hz: a few 1e-3 to 1e-2 (edge effects dominate)
```

The 130 Hz vibration aliases to $\lvert130-100\rvert=30$ Hz at the 100 Hz output rate, with its full amplitude in the naive case. The filtered path attenuates it before the rate reduction. Exact residuals depend on the SciPy version and filter design.

**Example: Noise Folding and Variance**

```python
import numpy as np
from scipy import signal

rng = np.random.default_rng(0)
x = rng.standard_normal(200_000)          # white noise, variance 1, at 1 kHz
q = 10

naive = x[::q]
filt  = signal.decimate(x, q, ftype="fir", zero_phase=True)

print("variance before decimation :", round(float(np.var(x)), 3))
print("naive keep-every-10th      :", round(float(np.var(naive)), 3))
print("FIR decimate               :", round(float(np.var(filt)), 3))
```

**Output** (approximate, depends on the random seed and filter)

```text
variance before decimation : about 1.0
naive keep-every-10th      : about 1.0
FIR decimate               : about 0.10
```

Subsampling alone keeps the variance at 1 but squeezes it into a band one tenth as wide, so the noise density in band rises tenfold. The filtered decimator keeps only the in-band tenth of the noise power.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Sampling above twice the *signal* bandwidth but ignoring out-of-band noise and interference | Noise and spurs alias into the band | Place an analog AAF sized to attenuate at $f_s-f_p$ |
| Plain subsampling (`x[::q]`) of logs or sensor streams | Aliasing in plots, estimators, and fused data | Use a filtered decimator |
| Trying to remove aliases by digital filtering after sampling | Alias and true signal are indistinguishable | Prevent aliasing before the sampler |
| Mixing up Nyquist rate ($2B$) and Nyquist frequency ($f_s/2$) | Wrong rate or wrong filter cutoff | Keep the two definitions distinct |
| Ignoring ZOH delay and computation latency | Overestimated phase margin | Add $T_s/2$ plus computation delay to the loop model |
| Assuming a ZOH output is a clean analog signal | Images remain near $f_s\pm f$ | Add a reconstruction filter, rely on actuator low-pass, or oversample the DAC |
| Setting the AAF corner without checking loop phase | Filter lag erodes margin | Budget filter phase at crossover and raise $f_s$ if needed |
| Sampling PWM current at arbitrary instants | Ripple appears as noise or offset | Synchronize sampling with the carrier |
| Reconstructing slow setpoints with a hold at a fast servo | Steps excite structural resonances | Interpolate (cubic or quintic) or low-pass the command |
| Estimating jitter requirements from the sampling rate | Jitter limit set by signal frequency is missed | Use $-20\log_{10}(2\pi f\sigma_t)$ with the highest signal frequency |
| Bandpass sampling with a wideband front end | All noise in the front-end bandwidth folds in | Use a narrow bandpass AAF |
| Treating measured spectra as true without checking for aliases | Spurious tones interpreted as real dynamics | Change $f_s$ slightly and see whether tones move |
| Averaging as the only decimation filter | Weak alias rejection (first sidelobe about 13 dB down) | Use a proper low-pass decimator |
| Extrapolating sensor data to align timestamps | Amplified noise and lag | Interpolate between timestamped samples |

### Design Checklist

1. List the signals: band of interest, known interferers (PWM, structural modes, radio-frequency coupling), and noise sources.
2. Set the required alias attenuation relative to the noise floor or one converter LSB.
3. Choose $f_s$ from the control bandwidth, delay budget, AAF complexity, and computation and bus limits.
4. Design the AAF for passband flatness, attenuation at $f_s-f_p$, and acceptable phase and group delay. Account for component tolerance.
5. Evaluate total loop delay: AAF, ZOH ($T_s/2$), computation, and communication. Re-check margins.
6. Choose converter resolution, and measure ENOB. Check jitter and channel skew against the highest signal frequency.
7. Synchronize sampling with PWM and other periodic disturbances, and with the other sensors. Use hardware timestamps.
8. Define every rate change explicitly: filter before downsampling, interpolate after upsampling.
9. Choose a reconstruction strategy for outputs: hold plus filter, actuator low-pass, or oversampled DAC, and interpolation for slow command streams.
10. Validate on hardware: inject tones above $f_s/2$, vary $f_s$ slightly, and look for spurs that move.

Numerical results depend on library versions, filter designs, and random seeds, and they can vary between environments. Validate the examples against your installed tools and measured hardware behavior.

**Conclusion**

Sampling, aliasing, and reconstruction form the boundary between the continuous physical world and digital computation. Sampling replicates the spectrum, aliasing results when replicas overlap, and reconstruction must remove the images that sampling creates. The sampling theorem supplies the ideal conditions, and the working engineering practice consists of handling the departures from them: real signals are not bandlimited, filters are not brick walls, holds are not sinc interpolators, and clocks are not perfect. A robust architecture treats every sampled interface as a designed component with a stated rate, anti-aliasing filter, resolution, timing source, hold behavior, and delay. It also validates that design against measurements on the real system.

**Related Topics**

- Discrete-time Fourier transform and discrete Fourier transform (spectral leakage, windowing)
- Analog and digital filter design (Butterworth, Bessel, elliptic, FIR and IIR)
- Multi-rate signal processing and polyphase filter banks
- Delta-sigma modulation and noise shaping
- Sampled-data control, discretization of continuous plants, and sampling-delay effects
- PWM generation, synchronous current sampling, and dead-time effects
- Clock discipline, timestamping, and sensor synchronization
- Trajectory interpolation: cubic, quintic, and jerk-limited profiles
- Quantization effects, dithering, and ENOB measurement
- Non-uniform and event-based sampling, and Lomb-Scargle spectral estimation
- Compressed sensing and sparse sampling
- Spatial sampling and aliasing in cameras, lidar, and sensor arrays