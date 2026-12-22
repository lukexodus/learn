## Laplace, Fourier, and Z Transforms


### Overview and Role in CPS

Cyber-Physical Systems (CPS) join continuous physical dynamics to sampled digital computation. Integral transforms convert difficult operations in the time domain (differentiation, convolution, solving differential equations) into algebra in a transform domain. Each transform serves a different purpose:

| Transform | Signal type | Complex variable | Primary CPS use |
| --- | --- | --- | --- |
| Laplace | Continuous-time, causal or two-sided | $s = \sigma + j\omega$ | Plant models, transfer functions, stability, controller design |
| Fourier (series / transform) | Continuous-time, periodic or aperiodic | $j\omega$ | Spectral analysis, vibration diagnostics, filter design |
| DFT / FFT | Finite sampled records | $e^{j2\pi k/N}$ | Real-time spectrum estimation on edge devices |
| Z | Discrete-time sequences | $z = e^{sT}$ (for sampled signals) | Digital controllers, difference equations, digital filters |

```mermaid
flowchart LR
    A["Continuous signal x(t)"] -->|"Laplace: s = sigma + j*omega"| B["X(s)"]
    B -->|"restrict to s = j*omega"| C["Fourier transform X(j*omega)"]
    A -->|"Sampling every T seconds"| D["Sequence x[k]"]
    D -->|"Z transform"| E["X(z)"]
    E -->|"restrict to z = e^(j*Omega)"| F["DTFT X(e^(j*Omega))"]
    F -->|"N equally spaced samples"| G["DFT / FFT X[k]"]
    B -.->|"z = e^(sT) mapping"| E
```

### Signals, Systems, and Convolution

A **linear time-invariant (LTI)** system obeys superposition and does not change its behavior when the input is delayed. Its response to a unit impulse $\delta(t)$ is the **impulse response** $h(t)$, and the output for any input is the **convolution**

$$y(t) = (h * u)(t) = \int_{-\infty}^{\infty} h(\tau)\,u(t-\tau)\,d\tau$$

In discrete time, $y[k] = \sum_{n} h[n]\,u[k-n]$. Convolution is expensive to compute and reason about directly. All three transforms turn it into multiplication: $Y = H\,U$. Complex exponentials $e^{st}$ and $z^k$ are eigenfunctions of LTI systems, which is why these transforms diagonalize system behavior.

### Laplace Transform

#### Definition and Region of Convergence

The unilateral Laplace transform of a signal $f(t)$ defined for $t \ge 0$ is

$$F(s) = \mathcal{L}\{f(t)\} = \int_{0^-}^{\infty} f(t)\,e^{-st}\,dt$$

The **region of convergence (ROC)** is the set of $s$ for which the integral is finite. For exponentially bounded signals it is a right half-plane $\mathrm{Re}(s) > \sigma_0$. The inverse is the Bromwich integral

$$f(t) = \frac{1}{2\pi j}\int_{\sigma - j\infty}^{\sigma + j\infty} F(s)\,e^{st}\,ds$$

which in practice is evaluated by partial fractions and tables.

#### Key Properties

| Property | Time domain | Laplace domain |
| --- | --- | --- |
| Linearity | $af + bg$ | $aF + bG$ |
| Differentiation | $\dot f(t)$ | $sF(s) - f(0^-)$ |
| Second derivative | $\ddot f(t)$ | $s^2F(s) - sf(0^-) - \dot f(0^-)$ |
| Integration | $\int_0^t f(\tau)d\tau$ | $F(s)/s$ |
| Time shift | $f(t-T)\,u(t-T)$ | $e^{-sT}F(s)$ |
| Frequency shift | $e^{-at}f(t)$ | $F(s+a)$ |
| Convolution | $(f*g)(t)$ | $F(s)\,G(s)$ |
| Time scaling | $f(at),\ a>0$ | $\frac{1}{a}F(s/a)$ |

**Initial value theorem:** $f(0^+) = \lim_{s\to\infty} sF(s)$ (when the limit exists).

**Final value theorem:** $\lim_{t\to\infty} f(t) = \lim_{s\to0} sF(s)$, valid only if all poles of $sF(s)$ lie in the open left half-plane. For $f(t)=\sin\omega t$, $sF(s) = \frac{s\omega}{s^2+\omega^2}\to 0$, but $f(t)$ has no limit. The theorem does not apply because the poles sit on the imaginary axis.

#### Common Transform Pairs

| $f(t),\ t\ge0$ | $F(s)$ |
| --- | --- |
| $\delta(t)$ | $1$ |
| $u(t)$ (unit step) | $1/s$ |
| $t$ | $1/s^2$ |
| $e^{-at}$ | $1/(s+a)$ |
| $te^{-at}$ | $1/(s+a)^2$ |
| $\sin\omega t$ | $\omega/(s^2+\omega^2)$ |
| $\cos\omega t$ | $s/(s^2+\omega^2)$ |
| $e^{-at}\sin\omega t$ | $\omega/((s+a)^2+\omega^2)$ |

#### Inverse Transform via Partial Fractions

Factor the denominator and expand $F(s)$ into simple terms. For distinct poles $p_i$, the residues are $r_i = \lim_{s\to p_i}(s-p_i)F(s)$ and $f(t) = \sum_i r_ie^{p_it}$.

**Example: Solving an ODE.** Solve $\ddot y + 3\dot y + 2y = u(t)$ with zero initial conditions and a unit step input.

$$Y(s) = \frac{1}{s(s+1)(s+2)} = \frac{1/2}{s} - \frac{1}{s+1} + \frac{1/2}{s+2}$$



$$y(t) = \tfrac12 - e^{-t} + \tfrac12e^{-2t}, \quad t\ge0$$

Check with the final value theorem: $\lim_{s\to0}sY(s) = \frac{1}{(1)(2)} = 0.5$, matching $y(\infty)=0.5$. Also $y(1)\approx0.1998$.

#### Transfer Functions, Poles, and Zeros

For zero initial conditions, the **transfer function** is the ratio of output to input transforms:

$$G(s) = \frac{Y(s)}{U(s)} = \frac{b_ms^m+\cdots+b_0}{s^n+a_{n-1}s^{n-1}+\cdots+a_0}$$

It equals the Laplace transform of the impulse response. Roots of the numerator are **zeros**, and roots of the denominator are **poles**. From a state-space model $\dot x = Ax+Bu$, $y=Cx+Du$:

$$G(s) = C(sI-A)^{-1}B + D$$

The poles of $G(s)$ are eigenvalues of $A$ (up to pole-zero cancellations that hide uncontrollable or unobservable modes).

**Example: RC low-pass sensor filter.** $\tau\dot v_c + v_c = v_{in}$ with $\tau = RC$ gives $G(s) = \frac{1}{\tau s+1}$. For $R=10\ \text{k}\Omega$ and $C=10\ \mu\text{F}$, $\tau=0.1$ s and the corner frequency is $f_c = \frac{1}{2\pi\tau}\approx1.59$ Hz.

**Example: DC motor speed from voltage.** With armature equations $L\,\frac{di}{dt}=-Ri-K\omega+v$ and $J\,\frac{d\omega}{dt}=Ki-b\omega$:

$$G(s)=\frac{\Omega(s)}{V(s)}=\frac{K}{(Js+b)(Ls+R)+K^2}$$

For $R=1$, $L=0.01$, $K=0.1$, $J=0.01$, $b=0.001$, this becomes $G(s)\approx\frac{1000}{s^2+100.1s+110}$. The DC gain is $1000/110\approx9.09$ rad/s per volt. The poles are at about $-1.11$ and $-98.99$, corresponding to a slow mechanical mode and a fast electrical mode.

#### Time Response and Stability

A rational transfer function is **BIBO stable** (bounded input yields bounded output) if and only if all poles lie in the open left half-plane. Each pole $p = -\sigma \pm j\omega_d$ contributes a mode $e^{-\sigma t}\cos(\omega_dt+\phi)$.

**Standard second-order system** $G(s)=\dfrac{\omega_n^2}{s^2+2\zeta\omega_ns+\omega_n^2}$:

| Metric | Formula (for $0<\zeta<1$) |
| --- | --- |
| Poles | $-\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2}$ |
| Percent overshoot | $100\,e^{-\pi\zeta/\sqrt{1-\zeta^2}}$ |
| 2% settling time | $\approx 4/(\zeta\omega_n)$ |
| Damped frequency | $\omega_d=\omega_n\sqrt{1-\zeta^2}$ |

**Routh-Hurwitz criterion.** Stability can be tested from the characteristic polynomial without computing roots. For $s^2+a_1s+a_0$, stability requires $a_1>0$ and $a_0>0$.

#### Frequency Response

For a stable LTI system, the steady-state response to $u(t)=A\sin\omega t$ is $y_{ss}(t) = A\,|G(j\omega)|\sin(\omega t+\angle G(j\omega))$. Evaluating $G(s)$ on the imaginary axis gives the **frequency response**. For the first-order lag $G(s)=1/(\tau s+1)$:

$$|G(j\omega)|=\frac{1}{\sqrt{1+(\omega\tau)^2}},\qquad \angle G(j\omega)=-\arctan(\omega\tau)$$

The magnitude is $-3$ dB (a factor of $1/\sqrt2$) at $\omega=1/\tau$. **Bode plots** display magnitude in dB and phase in degrees versus log frequency. **Gain margin** and **phase margin** measure how far a feedback loop is from instability (from the Nyquist criterion), and both are read from the open-loop frequency response.

#### Time Delays

A pure delay $\theta$ has transfer function $e^{-s\theta}$, which is not rational. The first-order Padé approximation is

$$e^{-s\theta}\approx\frac{1-s\theta/2}{1+s\theta/2}$$

which introduces a right half-plane zero at $s=2/\theta$. Delays are unavoidable in networked CPS (communication latency, computation time) and reduce phase margin without changing gain.

### Fourier Analysis

#### Fourier Series

A $T_0$-periodic signal with fundamental frequency $\omega_0=2\pi/T_0$ has the complex Fourier series

$$x(t)=\sum_{k=-\infty}^{\infty}c_ke^{jk\omega_0t},\qquad c_k=\frac1{T_0}\int_{T_0}x(t)\,e^{-jk\omega_0t}\,dt$$

**Example: Square wave** of amplitude $\pm1$:

$$x(t)=\frac4\pi\sum_{k\ \text{odd}}\frac{\sin(k\omega_0t)}{k}$$

Only odd harmonics appear, with amplitudes decaying as $1/k$. Near discontinuities, partial sums overshoot by about 9% (Gibbs phenomenon). Power converters and PWM drives produce such harmonic content, quantified by total harmonic distortion (THD).

#### Continuous-Time Fourier Transform

$$X(\omega)=\int_{-\infty}^{\infty}x(t)\,e^{-j\omega t}\,dt,\qquad x(t)=\frac1{2\pi}\int_{-\infty}^{\infty}X(\omega)\,e^{j\omega t}\,d\omega$$

**Selected properties**

- Convolution theorem: $x*h\ \leftrightarrow\ X(\omega)H(\omega)$
- Time shift: $x(t-t_0)\ \leftrightarrow\ e^{-j\omega t_0}X(\omega)$ (magnitude unchanged, linear phase)
- Differentiation: $\dot x(t)\ \leftrightarrow\ j\omega X(\omega)$
- Parseval's theorem: $\int|x(t)|^2dt=\frac1{2\pi}\int|X(\omega)|^2d\omega$ (energy preserved)
- Duality and scaling: compressing a signal in time widens its spectrum. Duration and bandwidth obey an uncertainty relation, with the Gaussian pulse meeting the lower bound.

**Common pairs**

| $x(t)$ | $X(\omega)$ |
| --- | --- |
| $\delta(t)$ | $1$ |
| $e^{-at}u(t),\ a>0$ | $1/(a+j\omega)$ |
| Rectangular pulse of width $\tau$ | $\tau\,\mathrm{sinc}$-shaped, $\tau\,\dfrac{\sin(\omega\tau/2)}{\omega\tau/2}$ |
| Gaussian $e^{-t^2/2\sigma^2}$ | Gaussian in $\omega$ with width $\propto1/\sigma$ |
| $\cos\omega_0t$ | $\pi[\delta(\omega-\omega_0)+\delta(\omega+\omega_0)]$ |

### Sampling and the Discrete Fourier Transform

#### Sampling and Aliasing

Sampling at rate $f_s=1/T$ replicates the spectrum of $x(t)$ at multiples of $f_s$. The **Nyquist-Shannon sampling theorem** states that a signal bandlimited to $f_{max}$ can be perfectly reconstructed if $f_s>2f_{max}$. If not, higher frequencies fold back (**aliasing**): a tone at frequency $f$ appears at $\lvert f-nf_s\rvert$ for the integer $n$ that brings it into $[0,f_s/2]$.

**Example.** A 1200 Hz vibration sampled at 1000 Hz appears at $\lvert1200-1000\rvert=200$ Hz and is indistinguishable from a genuine 200 Hz component. An analog **anti-aliasing low-pass filter** ahead of the ADC is therefore essential, because aliasing cannot be undone after sampling.

#### DFT and FFT

For $N$ samples $x[n]$:

$$X[k]=\sum_{n=0}^{N-1}x[n]\,e^{-j2\pi kn/N},\qquad x[n]=\frac1N\sum_{k=0}^{N-1}X[k]\,e^{j2\pi kn/N}$$

Bin $k$ corresponds to frequency $f_k=kf_s/N$, so the frequency resolution is $\Delta f=f_s/N=1/(NT)$. For $f_s=10$ kHz and $N=4096$, $\Delta f\approx2.44$ Hz. The **Fast Fourier Transform (FFT)** computes the DFT in $O(N\log N)$ operations instead of $O(N^2)$.

**Practical considerations**

- **Spectral leakage:** a tone that does not complete an integer number of cycles in the record smears across bins. Multiply by a **window** (Hann, Hamming, Blackman) to reduce sidelobes, at the cost of a wider main lobe.
- **Zero padding** interpolates the displayed spectrum but does not improve true resolution, which is set by record length.
- **Amplitude scaling:** for a real sinusoid of amplitude $A$ that is exactly bin-centered with a rectangular window, $\lvert X[k]\rvert=AN/2$. Multiply by $2/N$ to read amplitude on a one-sided spectrum.
- **Power spectral density** estimates are commonly obtained by averaging windowed segments (Welch's method) to reduce variance.
- For non-stationary signals (start-up transients, speed sweeps), a single FFT hides time variation. Time-frequency methods such as the short-time Fourier transform or wavelets are used instead.

### Z Transform

The unilateral Z transform of a sequence $x[k]$, $k\ge0$, is

$$X(z)=\sum_{k=0}^{\infty}x[k]\,z^{-k}$$

with ROC $\lvert z\rvert>R$ for causal sequences.

**Properties**

| Property | Time domain | Z domain |
| --- | --- | --- |
| Linearity | $ax+by$ | $aX+bY$ |
| Delay | $x[k-n]$ | $z^{-n}X(z)$ (zero initial conditions) |
| Advance | $x[k+1]$ | $zX(z)-zx[0]$ |
| Convolution | $x*h$ | $X(z)H(z)$ |
| Scaling | $a^kx[k]$ | $X(z/a)$ |

**Initial value:** $x[0]=\lim_{z\to\infty}X(z)$. **Final value:** $\lim_{k\to\infty}x[k]=\lim_{z\to1}(z-1)X(z)$, valid if all poles of $(z-1)X(z)$ lie strictly inside the unit circle.

**Common pairs**

| $x[k],\ k\ge0$ | $X(z)$ |
| --- | --- |
| $\delta[k]$ | $1$ |
| $u[k]$ | $z/(z-1)$ |
| $a^k$ | $z/(z-a)$ |
| $ka^k$ | $az/(z-a)^2$ |
| $k$ | $z/(z-1)^2$ |

**Stability.** A causal discrete LTI system is BIBO stable if and only if all poles satisfy $\lvert p\rvert<1$. For the second-order polynomial $z^2+a_1z+a_0$, the Jury conditions are $\lvert a_0\rvert<1$, $1+a_1+a_0>0$, and $1-a_1+a_0>0$.

**Example: First-order digital filter.** The difference equation $y[k]=0.5\,y[k-1]+x[k]$ has transfer function $H(z)=\dfrac{1}{1-0.5z^{-1}}=\dfrac{z}{z-0.5}$. For a unit step input,

$$Y(z)=\frac{z}{z-0.5}\cdot\frac{z}{z-1}\ \Rightarrow\ \frac{Y(z)}{z}=\frac{-1}{z-0.5}+\frac{2}{z-1}\ \Rightarrow\ y[k]=2-(0.5)^k$$

Check: $y[0]=1$, $y[1]=0.5(1)+1=1.5=2-0.5$, and the DC gain is $H(1)=2$.

**Exponential smoothing filter.** $y[k]=\alpha x[k]+(1-\alpha)y[k-1]$ has $H(z)=\dfrac{\alpha}{1-(1-\alpha)z^{-1}}$, a pole at $1-\alpha$, and unity DC gain. Matching a continuous time constant $\tau$ exactly for a zero-order-hold step gives $\alpha=1-e^{-T/\tau}$.

**Discrete PID.** With a backward-rectangular integral and backward-difference derivative,

$$u[k]=K_pe[k]+K_iT\sum_{i=0}^{k}e[i]+K_d\frac{e[k]-e[k-1]}{T},\qquad C(z)=K_p+K_iT\frac{z}{z-1}+\frac{K_d}{T}\frac{z-1}{z}$$

### Discretization Methods (s to z)

Controllers designed in continuous time must be converted for digital execution at sampling period $T$. Exact sampling of a pole $p$ gives $z=e^{pT}$, mapping the left half-plane to the interior of the unit circle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 250" width="500" height="250" role="img">
<title>Mapping of the s-plane stability region to the z-plane unit disk (svg_diagram)</title>
<text x="250" y="16" text-anchor="middle" font-size="13" fill="currentColor">s-plane to z-plane mapping (svg_diagram)</text>
<rect x="20" y="40" width="100" height="180" fill="currentColor" fill-opacity="0.08" />
<line x1="20" y1="130" x2="220" y2="130" stroke="currentColor" stroke-width="1" />
<line x1="120" y1="40" x2="120" y2="220" stroke="currentColor" stroke-width="1" />
<text x="200" y="146" font-size="11" fill="currentColor">Re(s)</text>
<text x="126" y="52" font-size="11" fill="currentColor">Im(s)</text>
<text x="26" y="62" font-size="11" fill="currentColor">stable: Re(s) &lt; 0</text>
<line x1="230" y1="130" x2="285" y2="130" stroke="currentColor" stroke-width="1.5" />
<polygon points="285,125 295,130 285,135" fill="currentColor" />
<text x="262" y="120" text-anchor="middle" font-size="11" fill="currentColor">z = e^(sT)</text>
<circle cx="390" cy="130" r="70" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="1.5" />
<line x1="300" y1="130" x2="480" y2="130" stroke="currentColor" stroke-width="1" />
<line x1="390" y1="40" x2="390" y2="220" stroke="currentColor" stroke-width="1" />
<text x="462" y="146" font-size="11" fill="currentColor">Re(z)</text>
<text x="396" y="52" font-size="11" fill="currentColor">Im(z)</text>
<text x="390" y="132" text-anchor="middle" font-size="10" fill="currentColor">stable: |z| &lt; 1</text>
<text x="460" y="80" font-size="10" fill="currentColor">unit circle</text>
<text x="250" y="242" text-anchor="middle" font-size="11" fill="currentColor">left half-plane maps into the unit disk; jw axis maps onto the unit circle</text>
</svg>

| Method | Substitution for $s$ | Stability preservation | Notes |
| --- | --- | --- | --- |
| Forward Euler | $\dfrac{z-1}{T}$ | Can map stable poles outside the unit circle | Simple, but needs small $T$ |
| Backward Euler | $\dfrac{z-1}{Tz}$ | Maps stable poles inside the unit circle | Adds numerical damping |
| Tustin (bilinear) | $\dfrac2T\dfrac{z-1}{z+1}$ | Maps the left half-plane exactly onto the unit disk | Frequency warping |
| Zero-order hold (ZOH) | Exact step-invariant equivalent | Preserves stability | $z=e^{pT}$ for each pole |

**Tustin frequency warping.** The bilinear map compresses the infinite analog frequency axis onto $[0,\pi/T]$, giving the relation $\omega_a=\frac2T\tan\left(\frac{\omega_dT}2\right)$ between analog and digital frequencies. **Prewarping** at a critical frequency (for example a notch or crossover) corrects the mismatch at that frequency.

**Example: Discretizing $G(s)=\dfrac1{0.1s+1}$ at $T=0.01$ s.**

- ZOH: $G_d(z)=\dfrac{1-e^{-0.1}}{z-e^{-0.1}}\approx\dfrac{0.0952}{z-0.9048}$
- Tustin: substituting $s=200\frac{z-1}{z+1}$ gives $G_d(z)=\dfrac{z+1}{21z-19}=\dfrac{1}{21}\dfrac{z+1}{z-0.9048}$

Both have DC gain 1 and a pole near 0.9048. Tustin adds a zero at $z=-1$ (at the Nyquist frequency).

**Choosing $T$.** A commonly cited rule of thumb is to sample 10 to 30 times faster than the closed-loop bandwidth. The right value depends on the application, noise, and computing budget.

### Relationships Among the Transforms

- **Laplace to Fourier:** for a causal, stable signal (or stable LTI system) whose ROC includes the imaginary axis, $X(j\omega)=X(s)\big|_{s=j\omega}$. Fourier analysis is the Laplace transform evaluated along the frequency axis.
- **Z to DTFT:** $X(e^{j\Omega})=X(z)\big|_{z=e^{j\Omega}}$, where $\Omega=\omega T$ is the normalized frequency in radians per sample. The DTFT is $2\pi$-periodic.
- **DTFT to DFT:** the DFT samples the DTFT at $\Omega_k=2\pi k/N$.
- **Laplace to Z:** through sampling, $z=e^{sT}$. Each strip of the $s$-plane of height $2\pi/T$ maps onto the whole $z$-plane (the source of aliasing).
- **Poles map consistently:** a continuous pole $-\sigma\pm j\omega_d$ becomes a discrete pole of magnitude $e^{-\sigma T}$ and angle $\omega_dT$.

### Applications in CPS and Industry 4.0

**Condition monitoring and predictive maintenance.** Rotating machinery shows fault signatures at characteristic frequencies. For a rolling-element bearing with outer-race defect, a commonly used kinematic estimate is

$$f_{BPFO}=\frac n2\,f_r\left(1-\frac dD\cos\phi\right)$$

where $n$ is the number of rolling elements, $f_r$ the shaft frequency, $d$ the rolling-element diameter, $D$ the pitch diameter, and $\phi$ the contact angle. Actual values should be taken from the bearing manufacturer's data. Peaks at these frequencies (and their harmonics or sidebands) in the vibration or motor-current spectrum indicate developing faults.

**Power quality.** FFT of voltage and current waveforms gives harmonic amplitudes and THD, used for drive and grid-interface diagnostics.

**Signal conditioning on edge devices.** Anti-aliasing, decimation, and IIR/FIR filters implemented with Z-domain coefficients run on microcontrollers and PLCs.

**Control design and tuning.** Transfer functions and Bode plots support PID and lead-lag design, while Z-domain models support sampled-data controller implementation and verification.

**System identification and digital twins.** Frequency-response measurements (swept-sine or broadband excitation with FFT ratios) identify plant dynamics, feeding model calibration.

**Networked and delayed control.** Delays enter as $e^{-s\theta}$ or $z^{-d}$ factors, and their effect on phase margin determines allowable communication latency.

### Python Implementation

The code below computes a partial-fraction expansion, simulates a step response, discretizes a first-order plant, and locates spectral peaks (including an aliased tone). Numerical details may vary with library versions and floating-point environment.

```python
import numpy as np
from scipy import signal

# ---------- 1. Partial fractions: 1 / (s^3 + 3 s^2 + 2 s) ----------
r, p, k = signal.residue([1], [1, 3, 2, 0])
print("residues:", np.round(r.real, 4))
print("poles:   ", np.round(p.real, 4))

# ---------- 2. Step response of y'' + 3y' + 2y = u ----------
sys = signal.TransferFunction([1], [1, 3, 2])
t = np.linspace(0, 8, 801)
t, y = signal.step(sys, T=t)
print("y(1) =", round(float(y[100]), 4), " y(8) =", round(float(y[-1]), 4))

# ---------- 3. Discretization of 1/(0.1 s + 1) at T = 0.01 s ----------
for method in ("zoh", "bilinear"):
    num_d, den_d, _ = signal.cont2discrete(([1.0], [0.1, 1.0]), 0.01, method=method)
    print(method, "num =", np.round(num_d.flatten(), 5), "den =", np.round(den_d, 5))

# ---------- 4. FFT peak detection and aliasing ----------
fs, N = 1000, 1000
n = np.arange(N)
tt = n / fs
rng = np.random.default_rng(0)
x = 1.0 * np.sin(2 * np.pi * 50 * tt) + 0.5 * np.sin(2 * np.pi * 120 * tt)
x += 0.05 * rng.standard_normal(N)

X = np.fft.rfft(x)
freqs = np.fft.rfftfreq(N, d=1 / fs)
amp = 2 * np.abs(X) / N
peaks, _ = signal.find_peaks(amp, height=0.3)
print("peaks (Hz, amplitude):", [(float(freqs[i]), round(float(amp[i]), 2)) for i in peaks])

# 1200 Hz tone sampled at 1000 Hz aliases to 200 Hz
xa = np.sin(2 * np.pi * 1200 * tt)
Xa = np.abs(np.fft.rfft(xa))
print("aliased tone appears at", float(freqs[np.argmax(Xa)]), "Hz")
```

**Output**

Expected values are approximate (last digits may differ with library versions):

```text
residues: [ 0.5 -1.   0.5]
poles:    [-2. -1.  0.]
y(1) = 0.1998  y(8) = 0.4998
zoh num = [0.      0.09516] den = [ 1.      -0.90484]
bilinear num = [0.04762 0.04762] den = [ 1.      -0.90476]
peaks (Hz, amplitude): [(50.0, ~1.0), (120.0, ~0.5)]
aliased tone appears at 200.0 Hz
```

### Common Pitfalls

- **Misapplying the final value theorem** to systems with poles on the imaginary axis or in the right half-plane.
- **Ignoring initial conditions** when deriving transfer functions. $G(s)$ describes only the zero-state response.
- **Cancelling unstable pole-zero pairs** in a model, which hides an unstable mode that internal signals still excite.
- **Aliasing** from omitting anti-aliasing filters or from sampling below twice the highest content, including noise and harmonics.
- **Spectral leakage** from analyzing records that do not contain an integer number of periods without windowing.
- **Confusing resolution with padding.** Frequency resolution comes from record length, not zero padding.
- **Forward Euler discretization** of controllers with fast dynamics, which can move stable poles outside the unit circle.
- **Forgetting Tustin frequency warping** when a design depends on a specific critical frequency.
- **Mixing units** of $\omega$ (rad/s) and $f$ (Hz), or $\Omega$ (rad/sample) and $\omega$.
- **Ignoring computational delay** in digital loops. The effective delay adds phase lag of roughly $\omega T_d$ at frequency $\omega$.
- **Interpreting a stationary FFT** as valid for signals whose spectrum changes over the record.

**Key Points**

- Transforms convert differentiation and convolution into algebra: $sF(s)$, $z^{-1}X(z)$, and $Y=HU$.
- The Laplace transform gives transfer functions, poles, zeros, and stability. BIBO stability requires all poles in the open left half-plane.
- Evaluating $G(s)$ at $s=j\omega$ yields the frequency response used for Bode analysis and margins.
- Fourier analysis exposes the frequency content of signals. Parseval's theorem and the convolution theorem connect time and frequency views.
- Sampling requires $f_s>2f_{max}$, and aliasing is irreversible after conversion.
- The DFT/FFT provides bins spaced $f_s/N$ apart. Windowing controls leakage.
- The Z transform handles difference equations and digital controllers. Stability requires all poles inside the unit circle.
- The map $z=e^{sT}$ links the domains, and discretization method choice (ZOH, Tustin, Euler) affects accuracy, stability, and frequency warping.

**Conclusion**

Laplace, Fourier, and Z transforms form a coordinated toolkit: Laplace for continuous-time plant analysis and control design, Fourier for spectral understanding of signals, and Z for sampled-data implementation. A CPS engineer moves between them routinely, modeling a plant with a transfer function, checking stability, discretizing the controller for a PLC or microcontroller, and using FFT-based spectra to monitor machine health. Fluency with the relationships among them prevents the common errors in sampling, discretization, and interpretation of frequency-domain data.

**Related Topics**

- Linear Algebra for state-space models (eigen-decomposition, matrix exponential, controllability and observability)
- Feedback control design (PID tuning, lead-lag compensation, root locus, Nyquist and Bode design)
- Digital filter design (FIR windowing, IIR from analog prototypes, multirate processing and decimation)
- Time-frequency analysis (short-time Fourier transform, wavelets, order tracking)
- Random signals, power spectral density, and stochastic processes
- Kalman filtering and state estimation
- System identification (frequency-domain and subspace methods)
- Networked control systems and delay compensation
- Model Predictive Control and discrete-time optimal control
- Sample-rate conversion and real-time signal processing on edge hardware