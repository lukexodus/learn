## Input Shaping and Resonance Compensation


### Overview

A material extrusion (FDM/FFF) printer is not a perfectly rigid machine. The toolhead, gantry, bed, belts, rails and frame together form a mechanical structure with elasticity and mass, so it has natural vibration modes. When the motion planner commands a sudden change in acceleration (at a corner, at the start of a move, or at the end of a move), the structure is excited and rings at its resonant frequencies. The nozzle position oscillates around the commanded position, and the oscillation is imprinted on the surface of the part as periodic ripples. This artifact is called **ringing**, **ghosting** or **echoing**.

**Input shaping** is a feedforward technique. It convolves the commanded motion with a short sequence of scaled and delayed impulses, so that the vibration excited by each impulse is cancelled by the vibration excited by the following impulses. **Resonance compensation** is the broader task of measuring, characterizing and counteracting these modes, using input shaping together with mechanical improvements, acceleration limits and other techniques.

**Key Points**

- Ringing wavelength on the part is $\lambda=v/f_r$, where $v$ is nozzle speed and $f_r$ is the resonant frequency. Measuring $\lambda$ on a test print gives an estimate of $f_r$.
- Input shapers are open-loop filters. They need an accurate estimate of the resonant frequency and, for some shapers, the damping ratio. They do not use feedback from the toolhead.
- Every shaper trades **vibration suppression** and **robustness to frequency error** against **motion delay**, which reduces the effective acceleration at corners and increases smoothing of sharp features.
- Input shaping does not remove the cause of resonance. Mechanical rigidity, moving mass, belt tension and frame stability determine the resonant frequencies and damping, and they set the ceiling on achievable quality.
- Firmware names, defaults, algorithms and command syntax differ between versions. Verify against the documentation for the installed release.

### Vibration Fundamentals

#### Single-mode model

The simplest model treats the toolhead (or bed) as a mass $m$ connected to the motion carriage by a spring of stiffness $k$ and a damper with coefficient $c$. The natural frequency, damping ratio and damped frequency are:

$$\omega_n=\sqrt{\frac{k}{m}},\qquad \zeta=\frac{c}{2\sqrt{km}},\qquad \omega_d=\omega_n\sqrt{1-\zeta^2}$$

with $f_n=\omega_n/2\pi$. For the low damping typical of printers ($\zeta\approx0.05$–$0.2$ [Inference: typical range, machine-dependent]), $\omega_d\approx\omega_n$.

The response of the toolhead position $x(t)$ to a displacement input $u(t)$ at the carriage is described by the transfer function:

$$G(s)=\frac{\omega_n^2}{s^2+2\zeta\omega_n s+\omega_n^2}$$

A step in carriage velocity or a step in acceleration produces a decaying sinusoid at $\omega_d$, with the amplitude envelope:

$$A(t)\propto e^{-\zeta\omega_n t}$$

#### Decay and the logarithmic decrement

If successive peaks of the free oscillation have amplitudes $x_1$ and $x_2$, the damping ratio can be estimated from the logarithmic decrement:

$$\delta=\ln\frac{x_1}{x_2},\qquad \zeta=\frac{\delta}{\sqrt{4\pi^2+\delta^2}}$$

**Example**

If one peak is 40% taller than the next, $x_1/x_2=1.4$ and $\delta=\ln1.4=0.336$, so $\zeta=0.336/\sqrt{39.48+0.113}=0.336/6.29\approx0.053$. The structure is lightly damped, and the oscillation takes many cycles to decay.

#### Multiple modes and axis coupling

Real printers have several modes:

| Mode type | Origin | Typical effect |
| --- | --- | --- |
| Toolhead on gantry (X) | Toolhead mass and belt or carriage compliance | Ringing along X |
| Bed (Y on a bed slinger) | Bed mass on the bed carriage and its supports | Ringing along Y, usually lower frequency |
| Gantry and frame | Frame flexing, gantry racking | Low-frequency, large-amplitude |
| Belt-related | Belt stiffness and span length | Frequency varies with belt tension and carriage position |
| Extruder and cable chain | Attached mass and compliance | Additional peaks or broadening |
| Toolhead lateral modes | Direct-drive toolhead flex | Higher-frequency ripples |

Resonant frequency depends on the **carriage position**. Belt span length changes along an axis, so the stiffness changes, and the frequency can vary across the bed [Inference: effect is larger on long belt spans and on bed slingers]. On CoreXY and similar kinematics, both motors move for a single-axis motion, so the modes along X and Y also depend on the diagonal belt arrangement.

### Ringing in the Printed Part

Ringing appears on the surface next to a sharp feature. When the nozzle turns a corner, the acceleration direction changes abruptly, the structure rings, and the wall following the corner carries the ripple pattern at spatial wavelength:

$$\lambda=\frac{v}{f_r}$$

**Example**

A ringing test prints at 100 mm/s and the ripples are measured with calipers at 1.9 mm period over several cycles:

$$f_r=\frac{v}{\lambda}=\frac{100}{1.9}\approx52.6\ \text{Hz}$$

Measuring across, for instance, 10 ripples and dividing by 10 reduces measurement error. Because ripple spacing is also affected by speed during the pattern, the speed must be known exactly, including at the point where the measurement is taken.

Ripple amplitude grows with the acceleration used at the corner. A common empirical statement is that, for a fixed speed, ringing amplitude scales roughly with the acceleration change [Inference: linear-system reasoning, real machines show nonlinearity].

### Input Shaping Theory

#### The impulse-pair idea

Take a single mode with frequency $\omega_n$ and damping ratio $\zeta$. A single impulse of amplitude $A_1$ applied at $t_1=0$ produces a residual vibration of amplitude proportional to $A_1$. Apply a second impulse $A_2$ at $t_2$ and the combined vibration is the sum of two phase-shifted sinusoids. If the delay is half of the damped period, $t_2=\pi/\omega_d$, the two sinusoids are in anti-phase and cancel when $A_2$ is chosen correctly.

For an undamped system the amplitudes are equal ($A_1=A_2=0.5$). With damping, the first oscillation decays during the delay, so the amplitudes must be unequal.

#### Zero Vibration (ZV) shaper

Define $K=e^{-\zeta\pi/\sqrt{1-\zeta^2}}$. The ZV shaper uses two impulses:

$$A_1=\frac{1}{1+K},\quad t_1=0;\qquad A_2=\frac{K}{1+K},\quad t_2=\frac{\pi}{\omega_d}$$

The amplitudes sum to 1, so the final position equals the commanded position, with no steady-state gain error. The shaper delay is $t_2=\pi/\omega_d=1/(2f_d)$, which is half of the damped period.

**Example**

With $f_n=50$ Hz and $\zeta=0.1$:

$$K=e^{-0.1\pi/\sqrt{0.99}}=e^{-0.3157}=0.7293$$



$$A_1=\frac{1}{1.7293}=0.578,\quad A_2=\frac{0.7293}{1.7293}=0.422$$



$$\omega_d=2\pi\times50\times\sqrt{0.99}=312.6\ \text{rad/s},\quad t_2=\frac{\pi}{312.6}=10.05\ \text{ms}$$

The shaper smooths a step by about 10 ms. At $\zeta=0.05$ the amplitudes would be about 0.54 and 0.46.

#### Frequency-error sensitivity

The residual vibration amplitude at a frequency $\omega$, relative to the vibration produced by an unshaped input, can be computed from the impulse sequence:

$$V(\omega,\zeta)=e^{-\zeta\omega t_n}\sqrt{\left[\sum_{i=1}^{n}A_ie^{\zeta\omega t_i}\cos\left(\omega_d t_i\right)\right]^2+\left[\sum_{i=1}^{n}A_ie^{\zeta\omega t_i}\sin\left(\omega_d t_i\right)\right]^2}$$

where $t_n$ is the time of the last impulse. For the ZV shaper, $V$ is zero at the design frequency and rises quickly if the real frequency differs. A shaper is said to be **robust** if $V$ stays below a tolerance (often 5%) over a wide frequency band. The **insensitivity** is the width of that band as a fraction of the design frequency.

| Shaper | Impulses | Delay (relative to the damped period $T_d$) | Typical 5% insensitivity (for low damping) | Character |
| --- | --- | --- | --- | --- |
| ZV | 2 | $0.5\,T_d$ | about ±6 to 7% | Shortest delay, least robust |
| MZV | 3 | $\approx 0.75\,T_d$ | about ±15 to 25% | Good compromise [verify exact values] |
| ZVD | 3 | $1.0\,T_d$ | about ±20% | Zero derivative at design frequency, more robust than ZV |
| EI | 3 | $1.0\,T_d$ | about ±40% | Extra-insensitive, accepts a small tolerated residual vibration |
| 2HUMP_EI | 4 | $\approx1.5\,T_d$ | about ±70% | Very robust, long delay |
| 3HUMP_EI | 5 | $\approx2.0\,T_d$ | about ±100% | Most robust, longest delay |

The percentages are approximate values for low damping and are provided to show the trend. Exact figures depend on the damping ratio and on the definition of tolerance, and should be checked against the firmware documentation or the original shaper derivations [Inference].

#### ZVD and EI

The **ZVD** shaper adds a third impulse so that the derivative of the residual vibration with respect to frequency is also zero at the design frequency. For zero damping, the impulses are:

$$A=\left[\tfrac14,\ \tfrac12,\ \tfrac14\right],\qquad t=\left[0,\ \tfrac{T}{2},\ T\right]$$

with $T=1/f_n$. The **Extra-Insensitive (EI)** shaper allows a small residual vibration level $V_{tol}$ at the design frequency (for example 5%). It relaxes the exact-zero condition at one frequency to widen the band where vibration is low. The amplitudes follow from $V_{tol}$:

$$A_1=\frac{1+V_{tol}}{4},\qquad A_2=\frac{1-V_{tol}}{2},\qquad A_3=1-A_1-A_2$$

for the undamped case with $t=[0,T/2,T]$ [Inference: undamped, first-order form; the full definition adds a damping-dependent correction].

**Example**

With $V_{tol}=0.05$: $A_1=0.2625$, $A_2=0.475$, $A_3=0.2625$.

#### Shaping the motion: convolution

Let $r(t)$ be the commanded motion and the shaper be $S(t)=\sum_iA_i\,\delta(t-t_i)$. The shaped command is the convolution:

$$r_s(t)=\sum_{i=1}^{n}A_i\,r(t-t_i)$$

Because $\sum A_i=1$, the final position is the same, and each impulse's copy of the move starts later by $t_i$. The shaped profile therefore takes longer by $t_n$, the delay of the last impulse.

```mermaid
flowchart LR
    A[Planned motion r of t] --> B[Input shaper: sum of A_i times r of t minus t_i]
    B --> C[Shaped motion r_s of t]
    C --> D[Step generation and motor drivers]
    D --> E[Mechanical structure with resonance G of s]
    E --> F[Nozzle position x of t]
    G[Estimated frequency and damping] --> B
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<title>Impulse train and shaped step (svg_diagram)</title>
<rect width="700" height="360" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">Impulse Train and Shaped Step (svg_diagram)</text>
<line x1="60" y1="150" x2="650" y2="150" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="150" x2="60" y2="50" stroke="#333333" stroke-width="1.5" />
<text x="355" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Time</text>
<line x1="100" y1="150" x2="100" y2="70" stroke="#1f618d" stroke-width="4" />
<line x1="260" y1="150" x2="260" y2="94" stroke="#1f618d" stroke-width="4" />
<line x1="420" y1="150" x2="420" y2="108" stroke="#1f618d" stroke-width="4" />
<text x="100" y="62" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f618d">A1</text>
<text x="260" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f618d">A2</text>
<text x="420" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f618d">A3</text>
<text x="100" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">t1 = 0</text>
<text x="260" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">t2</text>
<text x="420" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">t3</text>
<text x="350" y="206" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Shaper impulses (three-impulse shaper)</text>
<line x1="60" y1="320" x2="650" y2="320" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="320" x2="60" y2="225" stroke="#333333" stroke-width="1.5" />
<polyline points="60,320 100,320 100,245 650,245" fill="none" stroke="#c0392b" stroke-width="2.5" stroke-dasharray="6 4" />
<polyline points="60,320 100,320 100,282 260,282 260,258 420,258 420,245 650,245" fill="none" stroke="#1e8449" stroke-width="3" />
<text x="640" y="238" text-anchor="end" font-family="sans-serif" font-size="11" fill="#c0392b">Unshaped step command</text>
<text x="640" y="340" text-anchor="end" font-family="sans-serif" font-size="11" fill="#1e8449">Shaped command (staircase, delayed by t3)</text>
</svg>

#### Choosing the shaper type

| Situation | Preferred choice | Reason |
| --- | --- | --- |
| Rigid, clean single peak, accurate measurement | ZV or MZV | Minimal delay and smoothing |
| Moderate uncertainty, frequency drifting a little | MZV or ZVD | Compromise |
| Frequency varies across the bed, or the peak is broad | EI or 2HUMP_EI | Wider insensitivity |
| Several close peaks or heavy variability | 2HUMP_EI or 3HUMP_EI | Largest band, accepts strong delay |
| Low-frequency mode (below roughly 30 Hz) | Often lower acceleration or mechanical fix | Shaper delay would be very long |

Because delay scales as $1/f_n$, a low-frequency mode produces a long shaper and strong smoothing of corners. For example, a 3-impulse shaper with $T_d$ delay at $f_n=30$ Hz is about 33 ms long, whereas at 80 Hz it is about 12.5 ms.

#### Smoothing and maximum acceleration

A shaper smooths the motion over its duration $t_n$, which rounds the corner and reduces the acceleration that can be used before the rounding becomes visible. Firmware that implements shaping commonly provides a helper to estimate the maximum acceleration for a given shaper and smoothing target. If the allowed corner smoothing distance is $d_s$, and the shaper has duration $t_n$ and effective acceleration $a$, a rough bound is:

$$d_s\approx a\,t_n^2\cdot c_s$$

with $c_s$ a shaper-dependent constant of order 0.1–0.25 [Inference: order-of-magnitude form; the real relation depends on the shaper's impulse weights]. Reducing acceleration or choosing a shorter shaper reduces smoothing.

**Example**

With $a=5000$ mm/s², $t_n=0.02$ s and $c_s=0.15$: $d_s\approx5000\times0.0004\times0.15=0.3$ mm, so corners are rounded by roughly 0.3 mm. At $a=10\,000$ mm/s² the same shaper would round by about 0.6 mm.

### Measuring Resonances

#### Method 1: Ringing test print

A ringing tower or a corner test prints a feature with a sharp corner at high acceleration, with an acceleration or frequency parameter that varies with height.

Procedure:

1. Disable any existing input shaping and set a low pressure-advance value that does not interfere.
2. Print the test geometry at a high speed and acceleration (such as 100 mm/s and a high acceleration that causes visible ringing).
3. Measure the ripple period on each axis.
4. Compute $f=v/\lambda$ for each axis.
5. Set the shaper frequency from the result, and repeat the print to confirm the improvement.

Limits: measurement is manual and imprecise (±5–10%), speed is not constant during the pattern, the print includes the effect of the extruder, and it tells nothing about damping.

#### Method 2: Accelerometer measurement

An accelerometer mounted on the toolhead (and on the bed for a bed slinger) records the vibration response while the machine is excited by a sweep of frequencies or a series of pulses. The data are converted to a **power spectral density** (PSD), which displays which frequencies carry the vibration energy.

The PSD of a sampled signal $x[n]$ can be estimated with Welch's method. The signal is split into overlapping windows, each window is multiplied by a taper (for example Hann), the discrete Fourier transform is computed, and the squared magnitudes are averaged:

$$\hat{P}(f)=\frac{1}{K}\sum_{k=1}^{K}\frac{1}{U}\left|\sum_{n=0}^{N-1}w[n]\,x_k[n]\,e^{-j2\pi fn/N}\right|^2$$

where $w[n]$ is the window, $U$ the window power normalization, and $K$ the number of segments.

Practical requirements:

- A sampling rate well above the highest frequency of interest. By the Nyquist criterion, $f_s>2f_{max}$, and in practice $f_s$ of several times $f_{max}$ is used.
- Rigid mounting of the sensor, with short mass and a stiff attachment, because a loose mount adds its own resonance.
- Consistent excitation, so that results from different runs are comparable.
- Correct axis orientation, because the sensor's X, Y and Z axes must be mapped to the machine's axes.

Firmware tools such as Klipper's resonance testing workflow automate the excitation, data capture and shaper recommendation. Other firmwares and standalone tools offer similar capabilities, and the commands differ [verify against the installed version].

**Example**

A PSD for the X axis shows a sharp peak at 58 Hz, a smaller peak at 92 Hz and a broad hump near 130 Hz. The dominant mode at 58 Hz sets the shaper frequency. The 92 Hz peak may be partly cancelled by a robust shaper, and the 130 Hz hump can be treated as noise or mechanical (belt or toolhead) behavior to address separately.

#### Method 3: Modal estimation from the response

The damping ratio can be estimated from the peak shape in the PSD using the half-power bandwidth. If the peak at $f_n$ has width $\Delta f$ between the two points where the power is half of the peak:

$$\zeta\approx\frac{\Delta f}{2f_n}$$

**Example**

A peak at 55 Hz with half-power width of 5.5 Hz gives $\zeta\approx5.5/110=0.05$.

#### Interpreting the PSD

| Observation | Meaning | Action |
| --- | --- | --- |
| Single sharp peak | One dominant mode, low damping | A ZV or MZV shaper at that frequency is likely enough |
| Two close peaks | Two modes or a split caused by belt-tension imbalance | Use a robust shaper or fix the mechanical cause |
| Broad peak | High damping or position-dependent frequency | Use a robust shaper |
| Peak differs between runs | Loose parts or temperature effects | Tighten, retest hot and cold |
| Peak shifts with position | Position-dependent stiffness | Test at several positions, choose a robust shaper |
| High-amplitude low-frequency peak (below about 30 Hz) | Frame or gantry mode | Mechanical stiffening, lower acceleration |
| Peaks at multiples of a fundamental | Harmonics, nonlinear effects | Treat the fundamental first |

### Shaper Selection Workflow

```mermaid
flowchart TD
    A[Check mechanics: belts, bolts, rails, mounts] --> B[Measure resonance: ringing print or accelerometer]
    B --> C[Estimate frequency and damping per axis]
    C --> D{Single clean peak?}
    D -- Yes --> E[Candidate shapers: ZV or MZV]
    D -- No --> F[Candidate shapers: EI, 2HUMP_EI, 3HUMP_EI]
    E --> G[Compute residual vibration and smoothing for each candidate]
    F --> G
    G --> H[Select shaper with acceptable residual vibration and highest usable acceleration]
    H --> I[Set shaper type and frequency per axis]
    I --> J[Print ringing test and verify]
    J --> K{Ringing acceptable and corners not over-smoothed?}
    K -- No --> L[Adjust shaper, frequency or acceleration]
    L --> J
    K -- Yes --> M[Save settings and tune pressure advance at final acceleration]
```

### Implementation Example: Shaper Design and Evaluation

The Python sketch below builds common shapers for a given frequency and damping, evaluates residual vibration across a frequency range, and reports delay and the insensitivity band at a 5% tolerance. It implements the standard impulse formulas for ZV and ZVD, and a simple form of EI, as an educational model.

```python
import numpy as np

def zv(f, zeta):
    K = np.exp(-zeta * np.pi / np.sqrt(1 - zeta**2))
    Td = 1.0 / (f * np.sqrt(1 - zeta**2))
    A = np.array([1.0, K]) / (1.0 + K)
    t = np.array([0.0, Td / 2.0])
    return A, t

def zvd(f, zeta):
    K = np.exp(-zeta * np.pi / np.sqrt(1 - zeta**2))
    Td = 1.0 / (f * np.sqrt(1 - zeta**2))
    A = np.array([1.0, 2.0 * K, K**2]) / (1.0 + K) ** 2
    t = np.array([0.0, Td / 2.0, Td])
    return A, t

def ei(f, zeta, v_tol=0.05):
    # Undamped-form EI with damping used only for the period; illustrative.
    Td = 1.0 / (f * np.sqrt(1 - zeta**2))
    A1 = (1 + v_tol) / 4.0
    A2 = (1 - v_tol) / 2.0
    A3 = 1.0 - A1 - A2
    return np.array([A1, A2, A3]), np.array([0.0, Td / 2.0, Td])

def residual(A, t, f_real, zeta):
    w = 2 * np.pi * f_real
    wd = w * np.sqrt(1 - zeta**2)
    tn = t[-1]
    decay = np.exp(zeta * w * t)
    c = np.sum(A * decay * np.cos(wd * t))
    s = np.sum(A * decay * np.sin(wd * t))
    return np.exp(-zeta * w * tn) * np.hypot(c, s)

def band(A, t, f0, zeta, tol=0.05):
    freqs = np.linspace(0.5 * f0, 1.5 * f0, 2001)
    v = np.array([residual(A, t, f, zeta) for f in freqs])
    ok = freqs[v <= tol]
    if ok.size == 0:
        return 0.0
    return (ok.max() - ok.min()) / f0

f0, zeta = 50.0, 0.1
for name, fn in (("ZV", zv), ("ZVD", zvd), ("EI", ei)):
    A, t = fn(f0, zeta)
    print(f"{name:3s} amplitudes={np.round(A, 3)}  delay={t[-1] * 1000:.1f} ms  "
          f"5% band={band(A, t, f0, zeta) * 100:.0f}% of f0")
```

Reading the script:

- `residual` evaluates the residual-vibration formula given earlier at a real frequency that may differ from the design frequency.
- `band` scans from 50% to 150% of the design frequency and reports the width of the interval where the residual is at or below 5%, as a fraction of the design frequency. If the low-residual region is not contiguous, the width computed from the minimum and maximum frequency may overstate the band, so a production tool should locate the contiguous region around the design frequency.
- For the ZV shaper at $f_0=50$ Hz and $\zeta=0.1$, the delay is $t_2=1/(2\times50\times\sqrt{0.99})\approx10.05$ ms, matching the hand calculation above. The ZVD and EI delays are twice that, about 20.1 ms.

The numeric band values depend on the damping ratio and are not stated here, because the script was not executed for this reference [Unverified: values derived analytically for delay only; band percentages must be obtained by running the script].

### Firmware Implementation Notes

| Firmware | Input shaping support (summary) |
| --- | --- |
| Klipper | Supports ZV, MZV, ZVD, EI, 2HUMP_EI and 3HUMP_EI shapers per axis (`[input_shaper]`), with accelerometer-assisted calibration tools and a helper for estimating maximum acceleration [verify version-specific options] |
| Marlin | Provides input shaping (ZV-type shapers) on supported builds and boards, configured per axis with frequency and damping parameters, alongside the older Fixed-Time Motion path in recent versions [verify] |
| RepRapFirmware | Offers input shaping with a choice of shapers, configured by `M593`, and accelerometer-assisted tuning with supported hardware [verify] |
| Vendor firmwares | Often implement a fixed or automatically calibrated shaper, with limited user control |

Example Klipper configuration:



```
[input_shaper]
shaper_freq_x: 58.4
shaper_type_x: mzv
shaper_freq_y: 41.2
shaper_type_y: ei
damping_ratio_x: 0.1
damping_ratio_y: 0.1
```

Example Marlin-style configuration and commands (illustrative):



```
M593 X F58.4 D0.10     ; X input shaping frequency and damping ratio
M593 Y F41.2 D0.10     ; Y input shaping frequency and damping ratio
```

Illustrative RepRapFirmware command:



```
M593 P"mzv" F58.4      ; shaper type and frequency
```

The values are placeholders and must come from measurement on the specific machine. Command syntax, supported shapers and parameter names vary between versions, so confirm against the installed firmware's documentation [verify].

### Interaction With Other Motion Settings

#### Acceleration and junction behavior

Input shaping lets a machine use a higher acceleration with the same level of ringing, but the shaper delay and smoothing set a new quality limit. A typical tuning sequence selects the shaper first, then raises acceleration until either ringing, corner rounding or skipped steps become unacceptable. The cornering model (classic jerk or junction deviation) also influences how hard each corner excites the structure, so lowering cornering speed reduces the excitation [Inference].

#### Pressure advance

Pressure advance compensates for melt-pressure lag during speed changes. Input shaping changes the acceleration profile seen by the extruder, because the shaped motion is a sum of delayed copies of the planned motion. Pressure advance should therefore be tuned after the shaper and acceleration are chosen, using the final acceleration, since the optimum value depends on the speed-change rate [Inference]. Some firmwares apply pressure advance to the unshaped extruder motion and shaped XY motion, which creates a small timing offset between extrusion and motion that can show up as a subtle corner artifact [verify per firmware].

#### Extruder synchronization

If the extruder motion is not delayed together with the XY motion, material is deposited slightly early or late relative to the nozzle position. Firmware that applies shaping to the toolhead axes only must account for this, or the shaper delay must be small enough that it is invisible [Inference: effect size depends on delay and speed].

#### Z axis and non-planar motion

Input shaping is usually applied to X and Y (and diagonal combinations on kinematics such as CoreXY). Z motion is slower and the resonances are different, so shaping is rarely used there. For non-planar toolpaths with fast Z moves, ringing in Z may matter and is handled separately.

### Mechanical Contribution to Resonance

Compensation works best on a well-built machine. Raising the resonant frequency and the damping improves quality independently of the shaper.

For a given stiffness $k$ and moving mass $m$, the resonant frequency scales as:

$$f_n=\frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

Doubling the stiffness raises $f_n$ by about 41%, and halving the moving mass has the same effect. Because the shaper delay is proportional to $1/f_n$, a higher resonance gives a shorter shaper and less smoothing.

| Measure | Effect on resonance |
| --- | --- |
| Reduce toolhead mass (lighter hotend, remote extruder) | Raises $f_n$ |
| Reduce bed mass (lighter bed or a moving gantry design) | Raises $f_n$ |
| Stiffer frame and gantry (bracing, thicker profiles, rigid corner joints) | Raises $f_n$ and reduces racking |
| Correct belt tension and equal tension between belts | Avoids split peaks, improves repeatability |
| Tight linear bearings and carriage preload | Removes backlash and play |
| Rigid toolhead mounting and short cantilever | Reduces local modes |
| Remove loose cable chains and hanging mass | Reduces extra low-frequency peaks |
| Stable mounting surface and damping feet | Reduces frame-to-table coupling |
| Higher belt stiffness (wider or reinforced belts) | Raises belt-mode frequency |

Belt natural frequency can be estimated from the belt as a taut string of tension $F_t$, linear mass density $\mu$ and free span $L_b$:

$$f_{belt}=\frac{1}{2L_b}\sqrt{\frac{F_t}{\mu}}$$

This is the basis of belt-tension measurement by plucking and recording the pitch with a phone app or a dedicated meter. Equal tension on paired belts is important on CoreXY machines.

**Example**

A belt with $\mu=0.0085$ kg/m, free span $L_b=0.20$ m and $F_t=40$ N gives:

$$f_{belt}=\frac{1}{0.4}\sqrt{\frac{40}{0.0085}}=2.5\times68.6\approx171\ \text{Hz}$$

[Inference: values are illustrative; real belt mass density and tension depend on the product.]

### Limitations and Failure Modes

| Limitation | Description |
| --- | --- |
| Open-loop operation | No feedback, so errors in frequency or damping directly reduce effectiveness |
| Linear single-mode assumption | Strong nonlinearities and multiple close modes reduce performance |
| Position dependence | Frequency varies across the bed, so one setting is a compromise |
| Time variation | Temperature, belt wear and loosened screws shift frequencies over time |
| Delay and smoothing | Longer shapers round corners and cap usable acceleration |
| Shaper on Z or the extruder | Usually not applied, so those modes are untouched |
| Does not fix looseness | Mechanical play and backlash are not linear vibration and are not corrected |
| Input-shaping mismatch with extrusion | Pressure and flow timing can show artifacts that are not vibration |
| Measurement limits | Accelerometer noise, mount resonance and sampling errors can mislead |
| Cannot compensate non-vibration artifacts | Z banding, wobble from lead screws, and thermal effects are separate issues |

### Troubleshooting

| Symptom | Likely cause | Adjustment |
| --- | --- | --- |
| Ringing remains after enabling shaping | Wrong frequency, wrong axis assignment, poor damping estimate | Re-measure, verify axis mapping, retest at several positions |
| Ringing worse after enabling shaping | Frequency set far from the true peak, or the shaper amplifies a different mode | Check the PSD, restore a safe value and recalibrate |
| Ringing at a different spacing than before | Speed changed, or a different mode now dominates | Recompute $f=v/\lambda$ using the actual speed |
| Corners look rounded | Shaper too long, acceleration too high | Use a shorter shaper, reduce acceleration, improve stiffness |
| Two sets of ripples on the surface | Two modes or belt imbalance | Use EI or 2HUMP_EI, equalize belt tension, check the toolhead |
| Different results at the bed edge and center | Position-dependent frequency | Choose a robust shaper, measure at multiple positions |
| Frequency changes between sessions | Loose screws, belt creep, temperature | Re-tighten, retest hot, check mounts |
| Noisy PSD with no clear peak | Poor sensor mount, low sampling rate, motor noise | Re-mount the sensor, raise sampling rate, repeat the test |
| Calibration suggests an unusual shaper or very low frequency | Mechanical fault or wrong measurement | Inspect belts, bearings and mounts before accepting the result |
| Artifacts at corners with correct shaping | Pressure advance or cornering speed, not vibration | Tune pressure advance, lower junction deviation |
| Layer-aligned vertical ripples, not corner-related | Z-axis or extrusion effects | Investigate Z wobble, extruder consistency, temperature |

### Best Practices

- Fix mechanical looseness and belt imbalance **before** measuring, because the shaper compensates a stable structure and cannot rescue a loose one.
- Measure each axis separately, and use an accelerometer when available for frequency and damping.
- Take the measurement at the temperature and configuration used for printing, including toolhead mass and bed load.
- Prefer the shortest shaper that gives acceptable suppression, since delay and smoothing cost corner sharpness and allowed acceleration.
- Use more robust shapers when the peak is broad, when the frequency varies across the bed, or when the machine's state drifts.
- Verify with a ringing test print after any change, and compare to a baseline print.
- Tune acceleration, cornering behavior and pressure advance **after** the shaper is selected.
- Record the shaper type, frequency, damping assumption, acceleration and the measurement method in the process parameter set, so a result can be reproduced.
- Repeat calibration after hardware changes, belt replacement, toolhead changes or significant relocations of the machine.

**Conclusion**

Input shaping and resonance compensation reduce the vibration that a printer's own motion excites in its structure. The structure behaves approximately as a lightly damped mass–spring system with a dominant natural frequency per axis, and the shaper convolves the commanded motion with a few weighted, delayed impulses so that the vibration from each impulse cancels the vibration from the others. Shapers differ in how many impulses they use, and the choice trades delay and corner smoothing against robustness to frequency error. Effective compensation depends on accurate measurement of the resonant frequency and damping, which can come from a ringing test print or an accelerometer PSD, on a mechanically sound machine, and on tuning of acceleration, cornering and pressure advance after the shaper is set. The ceiling on quality remains the machine's rigidity, moving mass and damping.

**Related Topics**

- Motion planner, acceleration and junction deviation
- Pressure advance and linear advance calibration
- Accelerometer setup, sampling and PSD analysis
- Belt tension measurement and CoreXY kinematics
- Frame stiffness, damping and structural design of FFF machines
- Fixed-time and jerk-limited (S-curve) motion
- Ringing, ghosting and surface artifacts in printed parts
- Control theory basics: transfer functions, poles and feedforward filters
- Stepper motor dynamics, microstepping and driver settings
- Toolhead mass reduction and remote extruder design