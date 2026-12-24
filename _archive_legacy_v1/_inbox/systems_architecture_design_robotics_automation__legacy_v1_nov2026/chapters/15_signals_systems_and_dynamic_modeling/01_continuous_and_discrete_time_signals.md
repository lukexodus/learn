## Continuous and Discrete Time Signals


### Overview

A **signal** is a function that carries information about a physical quantity, such as joint angle, motor current, acceleration, or force. Robotic and automation systems sit on the boundary between two worlds. The physical plant (motors, links, gears, loads, fluids) evolves in **continuous time**. The controllers, estimators, planners, and networks that manage it run on digital hardware and operate in **discrete time**. Systems architecture in this domain is largely about crossing that boundary correctly: how to sample, how fast, with what filtering, at what amplitude resolution, and how to reconstruct continuous actuation from discrete commands.

**Key Points**

- A continuous-time (CT) signal is defined for every real time value $t$. A discrete-time (DT) signal is defined only at integer indices $n$, usually obtained by sampling at $t=nT_s$.
- A **digital** signal is discrete in both time and amplitude. Amplitude discretization (quantization) is a separate effect from time discretization (sampling).
- Sampling preserves information only under conditions (bandlimiting and a sufficient sampling rate). Otherwise **aliasing** irreversibly corrupts the data.
- Several properties of CT signals do not carry over to DT signals. Periodicity of sinusoids, frequency range, and the nature of the impulse all change.
- Practical loop design must account for quantization, timing jitter, anti-aliasing filtering, and hold behavior, not only the sampling frequency.

### Formal Definitions

| Signal type | Time variable | Amplitude | Notation | Robotics example |
| --- | --- | --- | --- | --- |
| Continuous-time analog | $t\in\mathbb{R}$ | Continuous | $x(t)$ | Motor shaft angle, analog tachometer voltage |
| Discrete-time (sampled-data) | $n\in\mathbb{Z}$ | Continuous | $x[n]$ | Ideal samples of a sensor signal |
| Digital | $n\in\mathbb{Z}$ | Finite set of levels | $x_q[n]$ | ADC output, encoder counts, IMU register values |

The DT signal obtained by uniform sampling with period $T_s$ (sampling frequency $f_s=1/T_s$) is

$$x[n]=x(nT_s),\qquad n\in\mathbb{Z}$$

Two frequency variables are used. The CT angular frequency $\Omega$ has units of rad/s, and the DT angular frequency $\omega$ has units of rad/sample. They are related by

$$\omega=\Omega T_s=\frac{2\pi f}{f_s}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="13">
<title>Continuous-Time Signal and Its Samples (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#000000">Continuous-Time Signal and Its Samples (svg_diagram)</text>
<line x1="40" y1="150" x2="700" y2="150" stroke="#000000" stroke-width="1.5" />
<line x1="60" y1="40" x2="60" y2="260" stroke="#000000" stroke-width="1.5" />
<text x="700" y="172" text-anchor="end" fill="#000000">time</text>
<text x="70" y="50" fill="#000000">amplitude</text>
<polyline fill="none" stroke="#1d4ed8" stroke-width="2" points="60,150 75.5,125.3 91,103 106.5,85.3 122,73.9 137.5,70 153,73.9 168.5,85.3 184,103 199.5,125.3 215,150 230.5,174.7 246,197 261.5,214.7 277,226.1 292.5,230 308,226.1 323.5,214.7 339,197 354.5,174.7 370,150 385.5,125.3 401,103 416.5,85.3 432,73.9 447.5,70 463,73.9 478.5,85.3 494,103 509.5,125.3 525,150 540.5,174.7 556,197 571.5,214.7 587,226.1 602.5,230 618,226.1 633.5,214.7 649,197 664.5,174.7 680,150" />
<g stroke="#dc2626" stroke-width="1.5">
<line x1="60" y1="150" x2="60" y2="150" />
<line x1="91" y1="150" x2="91" y2="103" />
<line x1="122" y1="150" x2="122" y2="73.9" />
<line x1="153" y1="150" x2="153" y2="73.9" />
<line x1="184" y1="150" x2="184" y2="103" />
<line x1="215" y1="150" x2="215" y2="150" />
<line x1="246" y1="150" x2="246" y2="197" />
<line x1="277" y1="150" x2="277" y2="226.1" />
<line x1="308" y1="150" x2="308" y2="226.1" />
<line x1="339" y1="150" x2="339" y2="197" />
<line x1="370" y1="150" x2="370" y2="150" />
<line x1="401" y1="150" x2="401" y2="103" />
<line x1="432" y1="150" x2="432" y2="73.9" />
<line x1="463" y1="150" x2="463" y2="73.9" />
<line x1="494" y1="150" x2="494" y2="103" />
<line x1="525" y1="150" x2="525" y2="150" />
<line x1="556" y1="150" x2="556" y2="197" />
<line x1="587" y1="150" x2="587" y2="226.1" />
<line x1="618" y1="150" x2="618" y2="226.1" />
<line x1="649" y1="150" x2="649" y2="197" />
<line x1="680" y1="150" x2="680" y2="150" />
</g>
<g fill="#dc2626">
<circle cx="60" cy="150" r="4" /><circle cx="91" cy="103" r="4" /><circle cx="122" cy="73.9" r="4" /><circle cx="153" cy="73.9" r="4" /><circle cx="184" cy="103" r="4" /><circle cx="215" cy="150" r="4" /><circle cx="246" cy="197" r="4" /><circle cx="277" cy="226.1" r="4" /><circle cx="308" cy="226.1" r="4" /><circle cx="339" cy="197" r="4" /><circle cx="370" cy="150" r="4" /><circle cx="401" cy="103" r="4" /><circle cx="432" cy="73.9" r="4" /><circle cx="463" cy="73.9" r="4" /><circle cx="494" cy="103" r="4" /><circle cx="525" cy="150" r="4" /><circle cx="556" cy="197" r="4" /><circle cx="587" cy="226.1" r="4" /><circle cx="618" cy="226.1" r="4" /><circle cx="649" cy="197" r="4" /><circle cx="680" cy="150" r="4" />
</g>
<line x1="120" y1="278" x2="150" y2="278" stroke="#1d4ed8" stroke-width="2" />
<text x="158" y="282" fill="#000000">continuous-time x(t)</text>
<line x1="340" y1="278" x2="370" y2="278" stroke="#dc2626" stroke-width="1.5" />
<circle cx="355" cy="278" r="4" fill="#dc2626" />
<text x="378" y="282" fill="#000000">discrete-time x[n] = x(nTs), 10 samples per period</text>
</svg>

### Classification of Signals

#### Deterministic vs. Random

A **deterministic** signal is described exactly by a rule (a reference trajectory, a sinusoidal test input). A **random** (stochastic) signal is described statistically (sensor noise, disturbance torques, terrain-induced vibration). Real measurements are usually a deterministic component plus a random one.

#### Periodicity

A CT signal is periodic with period $T_0>0$ if $x(t+T_0)=x(t)$ for all $t$. A DT signal is periodic with integer period $N_0\ge1$ if $x[n+N_0]=x[n]$ for all $n$. The smallest such value is the **fundamental period**.

For a sum of periodic signals with periods $T_1$ and $T_2$, the sum is periodic only if $T_1/T_2$ is rational. The same holds for DT sums, where periods are integers and the fundamental period of the sum is bounded by the least common multiple of the component periods.

#### Even and Odd

$$x(t)\ \text{even:}\ x(-t)=x(t),\qquad x(t)\ \text{odd:}\ x(-t)=-x(t)$$

Any signal decomposes uniquely as $x=x_e+x_o$ with

$$x_e(t)=\tfrac12\left[x(t)+x(-t)\right],\qquad x_o(t)=\tfrac12\left[x(t)-x(-t)\right]$$

The same definitions apply to $x[n]$.

#### Causality

A signal is **causal** if $x(t)=0$ for $t<0$ (or $x[n]=0$ for $n<0$). A **system** is causal if its output at time $t$ depends only on inputs at times up to $t$. Real-time controllers must be causal. Offline signal processing (zero-phase smoothing of logged data) may be non-causal.

#### Energy and Power

For CT signals:

$$E=\int_{-\infty}^{\infty}|x(t)|^2\,dt,\qquad P=\lim_{T\to\infty}\frac{1}{2T}\int_{-T}^{T}|x(t)|^2\,dt$$

For DT signals:

$$E=\sum_{n=-\infty}^{\infty}|x[n]|^2,\qquad P=\lim_{N\to\infty}\frac{1}{2N+1}\sum_{n=-N}^{N}|x[n]|^2$$

An **energy signal** has $0<E<\infty$ (and therefore $P=0$). A **power signal** has $0<P<\infty$ (and therefore $E=\infty$). Transients and pulses are energy signals. Sinusoids and periodic waveforms are power signals. A sinusoid of amplitude $A$ has $P=A^2/2$ in both the CT and DT cases.

#### Boundedness

A signal is **bounded** if $|x|\le M<\infty$ for all time. Bounded-input bounded-output (BIBO) stability analysis of controllers and filters depends on this property.

### Elementary Signals

| Signal | Continuous time | Discrete time |
| --- | --- | --- |
| Unit step | $u(t)=1$ for $t>0$, $0$ for $t<0$ | $u[n]=1$ for $n\ge0$, $0$ for $n<0$ |
| Unit impulse | $\delta(t)$, a distribution with $\int\delta(t)\,dt=1$ | $\delta[n]=1$ for $n=0$, else $0$ (an ordinary sequence) |
| Ramp | $r(t)=t\,u(t)$ | $r[n]=n\,u[n]$ |
| Real exponential | $e^{at}$ | $a^n$ (decays if $|a|<1$) |
| Complex exponential | $e^{j\Omega t}$ | $e^{j\omega n}$ |
| Sinusoid | $A\cos(\Omega_0t+\phi)$ | $A\cos(\omega_0n+\phi)$ |
| Rectangular pulse | $\mathrm{rect}(t/\tau)$ | $1$ for $0\le n<L$, else $0$ |
| Sinc | $\mathrm{sinc}(t)=\dfrac{\sin(\pi t)}{\pi t}$ | $\dfrac{\sin(\pi n)}{\pi n}$ sampled at integers |

Important relationships:

$$u(t)=\int_{-\infty}^{t}\delta(\tau)\,d\tau,\qquad \delta(t)=\frac{du(t)}{dt}$$



$$u[n]=\sum_{k=-\infty}^{n}\delta[k],\qquad \delta[n]=u[n]-u[n-1]$$

The **sifting property** underlies convolution and the sampling model:

$$x(t)=\int_{-\infty}^{\infty}x(\tau)\,\delta(t-\tau)\,d\tau,\qquad x[n]=\sum_{k=-\infty}^{\infty}x[k]\,\delta[n-k]$$

The CT impulse is an idealization (infinite height, zero width, unit area). The DT impulse is a genuine finite sequence, which makes DT signal algebra simpler in some respects.

The **complex exponential** is the central building block. Sinusoids follow from Euler's formula:

$$\cos(\theta)=\frac{e^{j\theta}+e^{-j\theta}}{2},\qquad e^{j\theta}=\cos\theta+j\sin\theta$$

### Signal Operations

#### Time Shifting, Reversal, and Scaling

| Operation | CT | DT |
| --- | --- | --- |
| Shift (delay by $t_0$ or $n_0$) | $x(t-t_0)$ | $x[n-n_0]$, $n_0\in\mathbb{Z}$ |
| Reversal | $x(-t)$ | $x[-n]$ |
| Scaling | $x(at)$, any real $a\neq0$ | $x[Mn]$ (decimation) or expansion, integer factors only |

Time scaling differs fundamentally. Compressing a CT signal by any real factor is well defined. A DT signal can be compressed only by integer factors, and doing so **discards samples**:

$$y[n]=x[Mn]\qquad(\text{downsampling by }M)$$

Expansion by an integer $L$ inserts zeros:

$$y[n]=\begin{cases}x[n/L]&n\ \text{a multiple of }L\\0&\text{otherwise}\end{cases}$$

Downsampling without prior lowpass filtering causes aliasing, and expansion is normally followed by an interpolation filter.

#### Amplitude Operations

Scaling ($y=ax$), offset ($y=x+c$), and superposition ($y=x_1+x_2$) work identically in both domains. Amplitude scaling and offset compensation are the digital counterparts of analog gain and bias correction.

### Discrete-Time Sinusoids: Properties That Differ from Continuous Time

Consider $x[n]=A\cos(\omega_0n+\phi)$.

**1. Periodicity requires a rational frequency ratio.** The sequence is periodic only if $\omega_0/2\pi$ is a rational number $k/N$ in lowest terms. The fundamental period is then $N$. For example, $\cos(2\pi\cdot\tfrac38\,n)$ has fundamental period 8. By contrast, $\cos(n)$ (with $\omega_0=1$ rad/sample) is **not** periodic, although its CT counterpart $\cos(t)$ is.

**2. Frequencies $2\pi$ apart are indistinguishable.**

$$\cos\big((\omega_0+2\pi k)n+\phi\big)=\cos(\omega_0n+\phi),\qquad k\in\mathbb{Z}$$

So DT frequency is meaningful only on an interval of length $2\pi$, conventionally $(-\pi,\pi]$. This is the algebraic origin of aliasing.

**3. Highest oscillation rate occurs at $\omega_0=\pi$.** The sequence $\cos(\pi n)=(-1)^n$ alternates every sample. Increasing $\omega_0$ beyond $\pi$ makes the sequence look like one of lower frequency.

### Sampling

#### Ideal Sampling Model

Ideal sampling is modeled as multiplication by an impulse train:

$$x_s(t)=x(t)\sum_{n=-\infty}^{\infty}\delta(t-nT_s)$$

The **Fourier transform** $X(j\Omega)=\int x(t)e^{-j\Omega t}dt$ expresses a signal's frequency content. Sampling in time causes **periodic replication** in frequency, with $\Omega_s=2\pi f_s$:

$$X_s(j\Omega)=\frac{1}{T_s}\sum_{k=-\infty}^{\infty}X\big(j(\Omega-k\Omega_s)\big)$$

If $X(j\Omega)=0$ for $|\Omega|>\Omega_{\max}$ and the replicas do not overlap, the original spectrum can be recovered.

#### Nyquist-Shannon Sampling Theorem

A bandlimited signal with highest frequency $f_{\max}$ is uniquely determined by its uniformly spaced samples if

$$f_s>2f_{\max}$$

The quantity $f_s/2$ is the **Nyquist frequency**. The theorem assumes an exactly bandlimited signal and ideal reconstruction. Real signals contain noise and content above any chosen band, so physical systems need margin beyond the theoretical minimum.

#### Aliasing

When $f_s\le2f_{\max}$, spectral replicas overlap, and a component at frequency $f$ appears at the **alias frequency**

$$f_a=\left|f-f_s\cdot\mathrm{round}\!\left(\frac{f}{f_s}\right)\right|$$

Once aliasing has occurred, the corrupted samples cannot be separated from genuine low-frequency content by any later processing. Prevention must happen **before** sampling.

**Anti-aliasing filter:** an analog lowpass filter placed ahead of the sampler, with its cutoff below $f_s/2$ and sufficient stopband attenuation at and above $f_s/2$. Many modern ADCs and MEMS IMUs include configurable digital filtering and oversampling. The exact filter characteristics are device-specific, so consult the datasheet.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="sans-serif" font-size="13">
<title>Spectral Replication and Aliasing (svg_diagram)</title>
<rect x="0" y="0" width="720" height="260" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#000000">Spectral Replication and Aliasing (svg_diagram)</text>
<line x1="40" y1="200" x2="690" y2="200" stroke="#000000" stroke-width="1.5" />
<line x1="365" y1="50" x2="365" y2="210" stroke="#000000" stroke-width="1" />
<text x="690" y="222" text-anchor="end" fill="#000000">frequency</text>
<polygon points="305,200 365,80 425,200" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="2" />
<polygon points="465,200 525,80 585,200" fill="#fecaca" stroke="#dc2626" stroke-width="2" />
<polygon points="145,200 205,80 265,200" fill="#fecaca" stroke="#dc2626" stroke-width="2" />
<text x="365" y="70" text-anchor="middle" fill="#000000">original spectrum</text>
<text x="525" y="70" text-anchor="middle" fill="#000000">replica at +fs</text>
<text x="205" y="70" text-anchor="middle" fill="#000000">replica at -fs</text>
<text x="365" y="222" text-anchor="middle" fill="#000000">0</text>
<text x="525" y="222" text-anchor="middle" fill="#000000">fs</text>
<text x="205" y="222" text-anchor="middle" fill="#000000">-fs</text>
<text x="445" y="236" text-anchor="middle" fill="#000000">fs/2</text>
<line x1="445" y1="200" x2="445" y2="192" stroke="#000000" stroke-width="1" />
<text x="360" y="252" text-anchor="middle" fill="#000000">Replicas overlap where content exceeds fs/2, so that region is aliased</text>
</svg>

### Reconstruction

#### Ideal Reconstruction

Perfect recovery of a properly sampled bandlimited signal uses sinc interpolation, with $\mathrm{sinc}(x)=\sin(\pi x)/(\pi x)$:

$$x(t)=\sum_{n=-\infty}^{\infty}x[n]\,\mathrm{sinc}\!\left(\frac{t-nT_s}{T_s}\right)$$

This filter is non-causal and has infinite support, so it cannot be implemented in real time.

#### Zero-Order Hold (ZOH)

A DAC typically holds each output value constant over one sample interval:

$$x_{\text{zoh}}(t)=x[n],\qquad nT_s\le t<(n+1)T_s$$

Its frequency response is

$$H_{\text{zoh}}(j\Omega)=\frac{1-e^{-j\Omega T_s}}{j\Omega}=T_s\,e^{-j\Omega T_s/2}\,\frac{\sin(\Omega T_s/2)}{\Omega T_s/2}$$

Two consequences matter for control design. The hold introduces an average **delay of $T_s/2$**, which erodes phase margin in digital control loops. It also produces a **sinc-shaped droop** in magnitude and leaves spectral images above $f_s/2$ only partly suppressed, so actuators and plants generally need to provide additional lowpass behavior.

### Quantization

An $b$-bit converter with full-scale range $V_{FS}$ has a step size

$$\Delta=\frac{V_{FS}}{2^b}$$

The quantization error $e[n]=x_q[n]-x[n]$ satisfies $|e|\le\Delta/2$ for a rounding quantizer within range. Under the standard modeling assumptions (error uniformly distributed and uncorrelated with the signal, input spanning many levels), its power is

$$\sigma_e^2=\frac{\Delta^2}{12}$$

and, for a full-scale sinusoid, the signal-to-quantization-noise ratio is approximately

$$\mathrm{SQNR}\approx6.02\,b+1.76\ \text{dB}$$

These assumptions fail for small or slowly varying signals, where the error becomes signal-dependent and produces limit cycles or dead zones. Real converters also add thermal noise, nonlinearity, and offset, so effective resolution (ENOB) is below the nominal bit count.

**Robotics consequence:** an incremental encoder with $C$ counts per revolution quantizes angle to $\Delta\theta=2\pi/C$. A backward finite-difference velocity estimate $\hat\omega[n]=(\theta[n]-\theta[n-1])/T_s$ then has a velocity resolution of $\Delta\theta/T_s$. Shortening $T_s$ makes this resolution coarser, which is why low-speed velocity estimation from encoders is difficult.

### Timing Jitter

Real sampling instants deviate from the ideal grid by a random error $\delta t[n]$. The resulting amplitude error is approximately $\dot x(t)\,\delta t$ for small deviations. For a sinusoid of frequency $f$ and RMS timing jitter $\sigma_t$, the jitter-limited signal-to-noise ratio is

$$\mathrm{SNR}_{\text{jitter}}\approx-20\log_{10}\!\left(2\pi f\,\sigma_t\right)\ \text{dB}$$

High-frequency content is therefore more sensitive to jitter. In a software control loop, jitter comes from operating-system scheduling, bus arbitration, and interrupt latency. Its magnitude depends on the platform, so it should be measured rather than assumed.

### Relating Continuous and Discrete Dynamics

Consider the first-order CT plant $\dot x(t)=-ax(t)+bu(t)$ with $a>0$ driven by a ZOH input, which is constant at $u[n]$ over each interval. The exact solution over one interval gives a DT model:

$$x[n+1]=e^{-aT_s}\,x[n]+\frac{b}{a}\left(1-e^{-aT_s}\right)u[n]$$

The forward-Euler approximation replaces the derivative by $(x[n+1]-x[n])/T_s$:

$$x[n+1]=(1-aT_s)\,x[n]+bT_s\,u[n]$$

The exact model is stable for every $T_s>0$ because $0<e^{-aT_s}<1$. The Euler model is stable only when $|1-aT_s|<1$, i.e. $T_s<2/a$. Discretization method and sampling period therefore directly affect stability, not only accuracy.

### Signals in a Robotic System Architecture

```mermaid
flowchart LR
    P["Physical quantity (CT)"] --> S["Sensor / transducer"]
    S --> C["Analog conditioning and anti-alias filter"]
    C --> A["ADC: sample at fs, quantize to b bits"]
    A --> D["Digital processing: filtering, estimation, control law"]
    D --> W["DAC / PWM with zero-order hold"]
    W --> T["Actuator and power stage"]
    T --> L["Plant dynamics (CT)"]
    L --> P
    CLK["Sample clock / scheduler"] -.-> A
    CLK -.-> W
```

Typical rates differ by subsystem and must be reconciled in multi-rate designs. The values below are illustrative ranges only; actual rates vary widely by platform.

| Subsystem | Illustrative rate range | Notes |
| --- | --- | --- |
| Current loop (motor drive) | Several kHz to tens of kHz | Often synchronized with the PWM carrier |
| Joint position/velocity loop | Hundreds of Hz to a few kHz | Commonly chosen well above closed-loop bandwidth |
| IMU | Hundreds of Hz to a few kHz | Internal filtering and output data rate are configurable |
| Camera | Tens of Hz | Frame timestamps matter more than the nominal rate |
| Lidar scan | Roughly 5 to 50 Hz | Samples within a scan are captured at different times |
| High-level planning | Roughly 1 to 100 Hz | Often asynchronous and event-driven |

A commonly cited heuristic is to choose the control sampling rate some 10 to 30 times the desired closed-loop bandwidth. It is application-dependent and not a guarantee.

Architectural consequences:

- **Timestamping:** attach a hardware-derived timestamp at the moment of acquisition, not at message arrival. Fusing sensors with different rates and latencies depends on correct timestamps.
- **Multi-rate handling:** lower the rate only after lowpass filtering. Raise it with an interpolation filter or hold, and document which one is used.
- **Event-based sensing:** some sensors (event cameras, certain encoders) produce irregular samples. Uniform-sampling theory does not apply directly, and representations must handle irregular timing.
- **Latency budget:** total loop delay includes acquisition, computation, communication, and the ZOH half-sample delay. Account for all of these when assessing stability margins.

### Practical Examples

**Example: Energy and Power of Elementary Signals**

```python
import numpy as np

# DT energy signal: x[n] = 0.9^n u[n]
n = np.arange(0, 2000)
x = 0.9**n
E_num = np.sum(np.abs(x)**2)
E_closed = 1.0 / (1.0 - 0.9**2)
print(E_num, E_closed)

# DT power signal: A cos(w0 n + phi), averaged over whole periods
A, w0, phi = 2.0, 2*np.pi/16, 0.3
m = np.arange(16 * 1000)
P_num = np.mean((A*np.cos(w0*m + phi))**2)
print(P_num, A**2 / 2)
```

**Output** (expected values)

```text
5.263157894736842 5.263157894736842
2.0 2.0
```

The second pair agrees up to floating-point rounding because the averaging window spans a whole number of periods.

**Example: Fundamental Period of a DT Sinusoid**

```python
from fractions import Fraction
import numpy as np

def dt_fundamental_period(freq_ratio: Fraction):
    """freq_ratio = w0 / (2*pi). Returns N if periodic, given an exact rational ratio."""
    return freq_ratio.denominator

ratio = Fraction(3, 8)                  # cos(2*pi*(3/8)*n)
N0 = dt_fundamental_period(ratio)
n = np.arange(0, 40)
x = np.cos(2*np.pi*float(ratio)*n)
print("period:", N0, "periodic check:", np.allclose(x[:-N0], x[N0:]))
```

**Output**

```text
period: 8 periodic check: True
```

An irrational ratio (for example $\omega_0=1$ rad/sample) has no exact `Fraction` representation, which mirrors the fact that the sequence is not periodic.

**Example: Aliasing Demonstrated in Time and Frequency**

```python
import numpy as np

fs = 100.0
n = np.arange(200)
t = n / fs

def alias_freq(f, fs):
    return abs(f - fs * np.round(f / fs))

f_true = 130.0
x_true = np.sin(2*np.pi*f_true*t)
x_alias = np.sin(2*np.pi*alias_freq(f_true, fs)*t)

X = np.abs(np.fft.rfft(x_true))
freqs = np.fft.rfftfreq(len(x_true), d=1/fs)

print("predicted alias:", alias_freq(f_true, fs), "Hz")
print("FFT peak at:", freqs[np.argmax(X)], "Hz")
print("samples identical:", np.allclose(x_true, x_alias))
```

**Output**

```text
predicted alias: 30.0 Hz
FFT peak at: 30.0 Hz
samples identical: True
```

The 130 Hz tone and a 30 Hz tone produce the same samples at $f_s=100$ Hz, so no downstream algorithm can tell them apart.

**Example: Encoder Quantization and Velocity Estimation**

```python
import numpy as np

Ts = 0.001                      # 1 kHz loop
t = np.arange(0, 2.0, Ts)
rev_per_s = 0.3
theta_true = 2*np.pi*rev_per_s*t          # rad, constant speed
cpr = 2000                                # counts per revolution
dtheta = 2*np.pi / cpr

counts = np.floor(theta_true / dtheta)
theta_meas = counts * dtheta

v_fd = np.diff(theta_meas) / Ts           # raw finite difference
win = 50
v_ma = np.convolve(v_fd, np.ones(win)/win, mode="valid")   # moving average

print("true speed      :", 2*np.pi*rev_per_s)
print("velocity step   :", dtheta / Ts)
print("raw FD values   :", np.unique(np.round(v_fd, 4)))
print("MA range (min, max):", v_ma.min().round(3), v_ma.max().round(3))
```

**Output** (approximate)

```text
true speed      : 1.8849555921538759
velocity step   : 3.141592653589793
raw FD values   : [0.     3.1416]
MA range (min, max): about 1.76 to 2.01
```

At this speed the encoder advances 0.6 counts per sample on average, so each raw finite-difference value is either 0 or one full count step. The instantaneous estimate is very coarse, while the average is correct. The moving average trades this coarse resolution for added **delay** (about half the window length), which is a general trade-off in digital filtering. Exact MA bounds depend on the window and count phase.

**Example: Safe Decimation with an Anti-Alias Filter**

```python
import numpy as np
from scipy import signal

fs = 1000.0
t = np.arange(0, 2.0, 1/fs)
x = np.sin(2*np.pi*5*t) + 0.5*np.sin(2*np.pi*130*t)   # 5 Hz motion + 130 Hz vibration

q = 10                                                 # 1 kHz -> 100 Hz
x_naive = x[::q]                                       # no filtering
x_dec = signal.decimate(x, q, ftype="iir", zero_phase=True)

def top_peaks(sig, fs_new, k=2):
    S = 2*np.abs(np.fft.rfft(sig)) / len(sig)
    f = np.fft.rfftfreq(len(sig), 1/fs_new)
    idx = np.argsort(S)[-k:][::-1]
    return [(float(f[i]), round(float(S[i]), 3)) for i in idx]

print("naive   :", top_peaks(x_naive, fs/q))
print("filtered:", top_peaks(x_dec, fs/q))
```

**Output** (illustrative)

```text
naive   : [(5.0, 1.0), (30.0, 0.5)]
filtered: [(5.0, about 1.0), (some low frequency, much smaller than 0.5)]
```

Naive downsampling folds the 130 Hz vibration down to 30 Hz at its original amplitude, where it looks like real low-frequency motion. The filtered path attenuates it before the rate reduction. Exact residual values depend on the SciPy version and filter design.

**Example: Exact (ZOH) vs. Euler Discretization**

```python
import numpy as np

a, b = 2.0, 4.0

def simulate(Ts, steps, method):
    x = 0.0
    hist = []
    for _ in range(steps):
        if method == "zoh":
            x = np.exp(-a*Ts)*x + (b/a)*(1 - np.exp(-a*Ts))*1.0
        else:  # forward Euler
            x = (1 - a*Ts)*x + b*Ts*1.0
        hist.append(x)
    return np.array(hist)

print("ZOH   Ts=0.05 final:", simulate(0.05, 100, "zoh")[-1])
print("Euler Ts=0.05 final:", simulate(0.05, 100, "euler")[-1])
print("Euler Ts=1.10 abs(last):", abs(simulate(1.10, 40, "euler")[-1]))
```

**Output** (approximate)

```text
ZOH   Ts=0.05 final: 1.99991
Euler Ts=0.05 final: 1.99...   (close to the steady state b/a = 2)
Euler Ts=1.10 abs(last): large (growing oscillation, since |1 - a*Ts| = 1.2 > 1)
```

The steady state is $b/a=2$. With $T_s=1.1$ the Euler recursion has a multiplier of magnitude 1.2, so it diverges even though the continuous plant is stable.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Sampling above Nyquist for the *signal* but ignoring out-of-band noise | Noise aliases into the signal band | Apply an analog anti-alias filter before sampling |
| Downsampling logged data with `x[::q]` | Aliasing in offline analysis | Use a filtered decimator |
| Treating message arrival time as sample time | Latency and jitter corrupt fusion | Use acquisition-time hardware timestamps |
| Differentiating quantized signals at high rates | Noise and quantization amplified | Filter, use longer differencing baselines, or use observers |
| Assuming DT sinusoids are always periodic | Wrong analysis of mixed-frequency sequences | Check rationality of $\omega_0/2\pi$ |
| Ignoring ZOH delay in loop design | Overestimated phase margin | Include $T_s/2$ delay (or an exact discrete model) in analysis |
| Discretizing with a coarse Euler step | Instability or distorted dynamics | Use exact or higher-order discretization; check $T_s$ against the fastest mode |
| Non-uniform or drifting sample clocks | Breaks the uniform-sampling assumptions | Monitor jitter and drift, resample to a uniform grid where needed |

### Design Checklist

1. Identify the highest frequency of interest and the highest frequency of significant energy (including noise and vibration modes).
2. Choose $f_s$ with margin above the Nyquist bound, and place an anti-aliasing filter with adequate stopband attenuation at $f_s/2$.
3. Select converter resolution from required precision, noting that effective resolution is lower than nominal.
4. Budget total loop latency, including ZOH delay, computation, and communication.
5. Measure timing jitter on the real target, under load.
6. Discretize plant models with a method whose accuracy and stability are verified at the chosen $T_s$.
7. Verify every rate change (up or down) with an explicit filter.
8. Record timestamps at acquisition and validate synchronization across sensors.

Behavior of specific libraries, converters, and operating systems varies by version and hardware, so validate these practices against the documentation and measurements of your actual platform.

**Conclusion**

Continuous-time and discrete-time signals are two views of the same physical reality, joined by sampling and reconstruction. CT signals describe the plant, and DT sequences describe what digital hardware can observe and command. The crossing is governed by the sampling theorem, anti-aliasing filtering, quantization, hold dynamics, and timing quality. DT signals also differ in their own right from CT signals, in their frequency periodicity of $2\pi$, their rational-ratio condition for periodicity, and their integer-only time scaling. A robust robotic architecture treats every sampled interface as a designed component, with a stated rate, filter, resolution, timestamp source, and latency.

**Related Topics**

- Fourier series, Fourier transform, and discrete-time Fourier transform
- Discrete Fourier transform and FFT-based spectral analysis
- Linear time-invariant systems, impulse response, and convolution
- Laplace transform and z-transform
- Anti-aliasing and reconstruction filter design
- Multi-rate signal processing, decimation, and interpolation
- Discretization methods for continuous plants (ZOH, Tustin, matched pole-zero)
- Quantization effects and dithering
- Noise models, power spectral density, and sensor characterization
- Sensor synchronization, time-stamping, and clock discipline
- Nonuniform and event-based sampling