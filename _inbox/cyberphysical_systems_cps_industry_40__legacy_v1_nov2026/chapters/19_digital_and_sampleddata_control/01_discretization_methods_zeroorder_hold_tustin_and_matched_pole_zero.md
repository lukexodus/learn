## Discretization Methods: Zero-Order Hold, Tustin, and Matched Pole Zero


### Overview

**Discretization** converts a continuous-time model or controller into a discrete-time equivalent that can be simulated or executed on a digital processor at a fixed sampling period $T_s$. It appears in two distinct situations:

- **Plant discretization:** the physical plant is continuous, but it is driven by a digital controller through a DAC and sampled through an ADC. The discrete model must describe exactly what the computer sees.
- **Controller discretization (emulation):** a controller was designed in continuous time (PID, lead-lag, notch, observer) and must be implemented as a difference equation. The designer approximates the continuous law so that it behaves similarly at the sampling instants.

In Cyber-Physical Systems (CPS) and Industry 4.0, discretization sits at the boundary between physics and computation. PLCs, microcontrollers, and edge nodes execute control code periodically, so every continuous design decision is eventually mapped to a sampled implementation. The choice of method determines stability preservation, frequency-response accuracy, steady-state gain, and numerical robustness.

This reference covers three standard methods:

| Method | Principle | Best known for |
| --- | --- | --- |
| **Zero-Order Hold (ZOH)** | Exact equivalence for piecewise-constant inputs | Plant discretization |
| **Tustin (bilinear transform)** | Trapezoidal-rule integration, rational mapping of $s$ to $z$ | Controller emulation, stability preservation |
| **Matched Pole-Zero (MPZ)** | Map each pole and zero by $z=e^{sT_s}$ | Preserving pole and zero locations, simple low-order compensators |

### Prerequisite Refresher: Sampling and the $z$-Transform

A discrete-time signal $x[k]=x(kT_s)$ has the $z$-transform $X(z)=\sum_{k=0}^{\infty}x[k]z^{-k}$. The variable $z^{-1}$ is a unit delay. A discrete transfer function $G(z)$ is **stable** when all poles satisfy $\lvert z\rvert<1$ (inside the unit circle).

The sampling period determines the **sampling frequency** $\omega_s=2\pi/T_s$ and the **Nyquist frequency** $\omega_N=\omega_s/2=\pi/T_s$. Frequencies above $\omega_N$ alias into lower frequencies. The relation between the $s$-plane and $z$-plane for sampled signals is

$$z=e^{sT_s}$$

This is exact for pole locations of sampled exponentials, but it is **not** a rational function of $s$, which is why different approximations are used to convert continuous transfer functions into rational functions of $z$.

**Key Points**

- The left half of the $s$-plane maps to the interior of the unit circle under $z=e^{sT_s}$. The $j\omega$ axis maps to the unit circle, covering it repeatedly (once for every interval of width $\omega_s$), which is the origin of aliasing.
- A continuous pole at $s=-a$ becomes a discrete pole at $z=e^{-aT_s}$. Fast poles ($aT_s$ large) land near the origin, and slow poles ($aT_s$ small) land near $z=1$.
- Choosing $T_s$ about 10 to 30 times faster than the closed-loop bandwidth is a common rule of thumb for emulation. The right value depends on the application.

### Zero-Order Hold (ZOH) Equivalence

#### Principle

A DAC with a ZOH holds the control signal constant over each sampling interval: $u(t)=u[k]$ for $kT_s\le t<(k+1)T_s$. If the plant is driven by exactly this signal, the sampled outputs can be computed **exactly**, with no approximation. The resulting discrete model is the **step-invariant** (ZOH-equivalent) model.

#### State-Space Derivation

For the continuous plant $\dot{x}=Ax+Bu$, $y=Cx+Du$, the solution over one interval with constant input is

$$x[k+1]=e^{AT_s}x[k]+\int_0^{T_s}e^{A\tau}\,d\tau\,B\,u[k]$$

so the discrete model is

$$x[k+1]=A_dx[k]+B_du[k],\qquad y[k]=Cx[k]+Du[k]$$

with

$$A_d=e^{AT_s},\qquad B_d=\int_0^{T_s}e^{A\tau}\,d\tau\,B$$

If $A$ is invertible, $B_d=A^{-1}\left(A_d-I\right)B$. If $A$ is singular (for example, plants with integrators), use the **augmented matrix exponential**:

$$\exp\!\left(\begin{bmatrix}A&B\\0&0\end{bmatrix}T_s\right)=\begin{bmatrix}A_d&B_d\\0&I\end{bmatrix}$$

This single matrix exponential gives both $A_d$ and $B_d$ and is numerically robust, since it never inverts $A$.

#### Transfer Function Form

The ZOH-equivalent transfer function is

$$G_d(z)=\left(1-z^{-1}\right)\mathcal{Z}\left\{\frac{G(s)}{s}\right\}$$

where $\mathcal{Z}\{\cdot\}$ denotes the $z$-transform of the sampled step response of $G(s)$. Equivalently, $G_d(z)=\mathcal{Z}\{\mathcal{L}^{-1}[(1-e^{-sT_s})G(s)/s]\}$, with $(1-e^{-sT_s})/s$ the ZOH transfer function.

**Example**

Discretize the first-order plant $G(s)=\dfrac{a}{s+a}$ with ZOH.

$$\frac{G(s)}{s}=\frac{a}{s(s+a)}=\frac{1}{s}-\frac{1}{s+a}$$

The sampled step response has $z$-transform $\dfrac{z}{z-1}-\dfrac{z}{z-e^{-aT_s}}$. Multiplying by $\left(1-z^{-1}\right)=\dfrac{z-1}{z}$ gives

$$G_d(z)=1-\frac{z-1}{z-e^{-aT_s}}=\frac{1-e^{-aT_s}}{z-e^{-aT_s}}$$

The discrete pole is exactly $e^{-aT_s}$, and the DC gain is $G_d(1)=1=G(0)$, so **ZOH preserves the DC gain**.

#### Frequency-Domain Behavior and Delay

The ZOH has frequency response

$$H_{ZOH}(j\omega)=T_s\,\frac{\sin(\omega T_s/2)}{\omega T_s/2}\,e^{-j\omega T_s/2}$$

For low frequencies this is approximately a pure delay of $T_s/2$. This **half-sample delay** reduces phase margin, and the loss at the crossover frequency $\omega_c$ is approximately $\omega_cT_s/2$ radians. When emulating a controller, this delay is often compensated by designing with extra phase margin or by adding a corresponding delay to the continuous design model.

#### Zeros and Sampling Effects

Sampling a continuous plant can introduce **sampling zeros** that have no counterpart in $G(s)$. For a plant with relative degree $r\ge2$, as $T_s\to0$, some sampling zeros converge to fixed locations determined by $r$ (the zeros of Euler-Frobenius polynomials). For $r=2$ one such zero tends to $-1$, and for $r\ge3$ some zeros can lie outside the unit circle for small $T_s$. A continuous minimum-phase plant can therefore become **non-minimum-phase** after ZOH discretization. This matters for controllers that rely on plant inversion or pole-zero cancellation, because cancelling a zero outside the unit circle produces a hidden unstable mode.

Also, for an input with a delay or higher-order hold, variations such as First-Order Hold (FOH, triangle-hold) give a different equivalence, but a ZOH matches how typical DACs behave.

#### Fractional Delays

A plant with a delay $\tau=dT_s-\mu T_s$, where $d$ is an integer and $0\le\mu<1$, discretizes to a model with $d$ pure sample delays plus an additional state or zero from the fractional part. The state-space ZOH formula remains exact when the delay is handled by augmenting the state with the stored inputs.

#### Implementation

```python
import numpy as np
from scipy.linalg import expm
from scipy import signal

def zoh_discretize(A, B, Ts):
    n, m = A.shape[0], B.shape[1]
    M = np.zeros((n + m, n + m))
    M[:n, :n] = A
    M[:n, n:] = B
    Md = expm(M * Ts)
    return Md[:n, :n], Md[:n, n:]        # Ad, Bd

# Example: mass-spring-damper  m x'' + c x' + k x = u
m_, c_, k_ = 1.0, 0.4, 4.0
A = np.array([[0.0, 1.0],
              [-k_/m_, -c_/m_]])
B = np.array([[0.0],
              [1.0/m_]])
C = np.array([[1.0, 0.0]])
D = np.zeros((1, 1))
Ts = 0.05

Ad, Bd = zoh_discretize(A, B, Ts)
print("Ad =\n", Ad)
print("Bd =\n", Bd)

# Cross-check with SciPy
Ad2, Bd2, Cd2, Dd2, _ = signal.cont2discrete((A, B, C, D), Ts, method="zoh")
print("max |Ad - Ad2| =", np.max(np.abs(Ad - Ad2)))
print("max |Bd - Bd2| =", np.max(np.abs(Bd - Bd2)))
```

**Output**

The two methods agree to numerical round-off (differences on the order of $10^{-16}$ in typical double-precision runs). The printed values of $A_d$ and $B_d$ depend on the parameters above and are not reproduced here.

### Tustin (Bilinear) Transform

#### Derivation

Tustin's method approximates the integrator $1/s$ with the **trapezoidal rule**. Integrating over one sample gives

$$y[k]=y[k-1]+\frac{T_s}{2}\left(u[k]+u[k-1]\right)$$

whose $z$-domain form is $\dfrac{T_s}{2}\dfrac{1+z^{-1}}{1-z^{-1}}$. Hence $s$ is replaced by

$$s\;\longleftarrow\;\frac{2}{T_s}\,\frac{1-z^{-1}}{1+z^{-1}}=\frac{2}{T_s}\,\frac{z-1}{z+1}$$

so that $G_d(z)=G(s)\big|_{s=\frac{2}{T_s}\frac{z-1}{z+1}}$. The inverse mapping is

$$z=\frac{1+sT_s/2}{1-sT_s/2}$$

which is the first-order Padé approximation of $e^{sT_s}$.

#### Properties

**Key Points**

- **Stability preservation:** the entire left half of the $s$-plane maps into the unit disk, and the $j\omega$ axis maps one-to-one onto the unit circle. A stable continuous system always yields a stable discrete system, and an unstable system an unstable one, for any $T_s$.
- **Order preservation:** the discrete system has the same order as the continuous one, and a proper $G(s)$ yields a proper $G_d(z)$. Every zero at $s=\infty$ is mapped to $z=-1$, which adds zeros at $z=-1$ when the relative degree is positive. These zeros at $-1$ correspond to the Nyquist frequency and can produce ringing in the control signal for some compensators.
- **No aliasing:** the one-to-one mapping of the imaginary axis avoids aliasing, at the cost of **frequency warping**.
- **DC gain:** $s=0$ maps to $z=1$, so the DC gain is preserved.
- **Not exact for any input class:** unlike ZOH, it does not reproduce sampled responses exactly. It integrates a piecewise-linear signal exactly, but typical control signals are held constant.

#### Frequency Warping

On the unit circle $z=e^{j\omega_dT_s}$, the substitution gives

$$s=\frac{2}{T_s}\,\frac{e^{j\omega_dT_s}-1}{e^{j\omega_dT_s}+1}=j\,\frac{2}{T_s}\tan\!\left(\frac{\omega_dT_s}{2}\right)$$

Thus the discrete frequency $\omega_d$ corresponds to the continuous frequency

$$\omega_a=\frac{2}{T_s}\tan\!\left(\frac{\omega_dT_s}{2}\right)$$

and the entire continuous axis $0\le\omega_a<\infty$ maps to $0\le\omega_d<\pi/T_s$. For small $\omega_dT_s$, $\omega_a\approx\omega_d$, so warping is negligible. Near the Nyquist frequency it is severe. A feature of the continuous design at $\omega_a$ appears in the discrete response at the lower frequency

$$\omega_d=\frac{2}{T_s}\arctan\!\left(\frac{\omega_aT_s}{2}\right)$$

#### Prewarping

To place a critical frequency $\omega_0$ (notch center, crossover, lead-network peak) exactly at the right location, use **prewarped Tustin**. Substitute

$$s\;\longleftarrow\;\frac{\omega_0}{\tan(\omega_0T_s/2)}\,\frac{z-1}{z+1}$$

This makes the mapping exact at $\omega_0$ and at DC, with warping between and around those points.

**Example**

Prewarp for a 50 Hz notch implemented at $T_s=1\,\text{ms}$ (sampling frequency 1 kHz). With $\omega_0=2\pi\cdot50=314.16\ \text{rad/s}$, we have $\omega_0T_s/2=0.15708$ and $\tan(0.15708)=0.15838$. The standard Tustin factor would be $2/T_s=2000$, whereas the prewarped factor is $\omega_0/\tan(\omega_0T_s/2)=314.16/0.15838=1983.5$. The difference is under 1% here because $50\,\text{Hz}$ is far below the Nyquist frequency of 500 Hz, but it grows rapidly as the notch frequency approaches the Nyquist limit.

#### Algebraic Example

Discretize the first-order lag $G(s)=\dfrac{a}{s+a}$ with Tustin. Substituting $s=\frac{2}{T_s}\frac{z-1}{z+1}$:

$$G_d(z)=\frac{a}{\frac{2}{T_s}\frac{z-1}{z+1}+a}=\frac{aT_s(z+1)}{2(z-1)+aT_s(z+1)}=\frac{aT_s}{2+aT_s}\cdot\frac{z+1}{z-\dfrac{2-aT_s}{2+aT_s}}$$

The discrete pole is $z_p=\dfrac{2-aT_s}{2+aT_s}$, which is always inside the unit circle for $a,T_s>0$ and approximates $e^{-aT_s}$ (it matches the first two terms of the series). A zero sits at $z=-1$. The DC gain is $G_d(1)=\dfrac{aT_s}{2+aT_s}\cdot\dfrac{2}{1-z_p}=1$.

#### State-Space Form

For $\dot{x}=Ax+Bu$, $y=Cx+Du$, the bilinear transform gives

$$A_d=\left(I-\tfrac{T_s}{2}A\right)^{-1}\left(I+\tfrac{T_s}{2}A\right)$$



$$B_d=\left(I-\tfrac{T_s}{2}A\right)^{-1}\sqrt{T_s}\,B,\qquad C_d=\sqrt{T_s}\,C\left(I-\tfrac{T_s}{2}A\right)^{-1}$$



$$D_d=D+C\left(I-\tfrac{T_s}{2}A\right)^{-1}\tfrac{T_s}{2}B$$

The $\sqrt{T_s}$ scaling is one common symmetric choice, and implementations vary in how they distribute the scaling between $B_d$ and $C_d$. The transfer function is the same either way. The matrix $\left(I-\tfrac{T_s}{2}A\right)$ must be invertible, which is guaranteed for stable $A$ and holds unless $A$ has an eigenvalue at $2/T_s$.

#### Implementation

```python
import numpy as np
from scipy import signal

def tustin_tf(num, den, Ts, prewarp=None):
    """Discretize a SISO continuous TF via bilinear transform.
    prewarp: critical frequency w0 in rad/s (None for standard Tustin)."""
    if prewarp is None:
        k = 2.0 / Ts
    else:
        k = prewarp / np.tan(prewarp * Ts / 2.0)
    # Substitute s = k (z-1)/(z+1) polynomial by polynomial
    n = max(len(num), len(den)) - 1
    def sub(poly):
        poly = np.atleast_1d(poly)[::-1]          # ascending powers of s
        out = np.zeros(n + 1)
        for i, c in enumerate(poly):
            p = np.array([1.0])
            for _ in range(i):
                p = np.convolve(p, [1.0, -1.0])    # (z - 1)
            for _ in range(n - i):
                p = np.convolve(p, [1.0, 1.0])     # (z + 1)
            p = np.pad(p, (n + 1 - len(p), 0))
            out += c * (k**i) * p
        return out
    nd, dd = sub(num), sub(den)
    return nd / dd[0], dd / dd[0]

# Lead compensator C(s) = (s + 10)/(s + 100), Ts = 5 ms
Ts = 0.005
nd, dd = tustin_tf([1.0, 10.0], [1.0, 100.0], Ts)
print("num:", nd, "den:", dd)

# Cross-check with SciPy's bilinear
nd2, dd2, _ = signal.cont2discrete(([1.0, 10.0], [1.0, 100.0]), Ts, method="bilinear")
print("SciPy num:", np.squeeze(nd2), "den:", dd2)
```

**Output**

The hand-built and SciPy results should agree to round-off. For this lead network with $T_s=5\,\text{ms}$ the discrete pole is $z=\dfrac{2-100T_s}{2+100T_s}=\dfrac{1.5}{2.5}=0.6$ and the zero from $s=-10$ is $z=\dfrac{2-10T_s}{2+10T_s}=\dfrac{1.95}{2.05}\approx0.9512$, along with an extra zero at $z=-1$ from the relative-degree mapping is absent here because numerator and denominator have equal degree. The compensator is therefore $C_d(z)=\dfrac{2.05\cdot\ \cdots}{\cdots}$ with a gain that normalizes the DC value to $0.1$.

### Matched Pole-Zero (MPZ)

#### Principle

The **matched pole-zero** method (also called pole-zero mapping) maps every finite pole and zero of $G(s)$ to the $z$-plane by $z=e^{sT_s}$, and then adjusts the gain. It preserves the exact locations of poles (as in ZOH), and it also maps zeros the same way.

#### Procedure

1. **Map poles and finite zeros:** each pole $s=p_i$ goes to $z=e^{p_iT_s}$, and each finite zero $s=z_j$ goes to $z=e^{z_jT_s}$.
2. **Handle zeros at infinity:** if $G(s)$ has $n$ poles and $m<n$ finite zeros, there are $n-m$ zeros at $s=\infty$. Place $n-m$ zeros at $z=-1$ (the Nyquist point) to retain the high-frequency roll-off. Many designers instead place $n-m-1$ zeros at $z=-1$, which leaves the discrete model with a **one-sample delay** (the strictly causal form, suitable when computation time of a full sample is allowed). The choice must be stated explicitly because the two variants differ.
3. **Match the gain** at a reference frequency, almost always DC:

$$K_d\,\frac{\prod_j(1-e^{z_jT_s})}{\prod_i(1-e^{p_iT_s})}=G(0)\quad\Rightarrow\quad K_d=G(0)\,\frac{\prod_i(1-e^{p_iT_s})}{\prod_j(1-e^{z_jT_s})}$$

(for a $G(s)$ with no pole or zero at the origin, where factors at the origin must be excluded from the gain match). If the reference frequency of importance is not DC (for example, a bandpass or notch filter, or a controller with an integrator), match the magnitude at that frequency instead.

#### Properties

**Key Points**

- **Pole locations are preserved** exactly as $e^{pT_s}$, and so are zero locations. Stable continuous poles map to stable discrete poles.
- **Zero mapping is not exact in a systematic sense:** zeros do not generally map by $e^{zT_s}$ for the true sampled system, since sampling creates additional zeros. MPZ is therefore an approximation of the response, not an equivalence of the sampled behavior.
- **Stability is preserved** for any $T_s$, because it maps the left half-plane to the unit disk. However, a nonminimum-phase continuous zero in the right half-plane maps to a zero outside the unit circle, which retains the non-minimum-phase behavior.
- **Simple gain correction** gives the right DC (or chosen frequency) gain, which is not automatic in the mapping.
- **Zeros close to the origin or at high frequency**: a zero at large $\lvert s\rvert$ maps to a point near $z=0$, which is less meaningful, and it can distort the response near the Nyquist frequency. MPZ is better suited to **low-order compensators** with a few poles and zeros well below the Nyquist frequency.

#### Example

Discretize the lead compensator $C(s)=\dfrac{s+10}{s+100}$ with $T_s=5\,\text{ms}$.

- Pole: $s=-100\to z=e^{-0.5}=0.60653$
- Zero: $s=-10\to z=e^{-0.05}=0.95123$
- Relative degree is 0, so no extra zeros at $z=-1$.
- Gain match at DC: $C(0)=0.1$, and

$$K_d\,\frac{1-0.95123}{1-0.60653}=0.1\quad\Rightarrow\quad K_d=0.1\cdot\frac{0.39347}{0.04877}=0.80680$$

so

$$C_d(z)=0.8068\,\frac{z-0.95123}{z-0.60653}$$

The corresponding difference equation is $u[k]=0.60653\,u[k-1]+0.8068\left(e[k]-0.95123\,e[k-1]\right)$.

For comparison, the Tustin result for the same compensator has pole $0.6$ and zero $0.9512$, so the two methods agree closely when $T_s$ is small relative to the compensator's time constants.

```python
import numpy as np

def mpz_tf(zeros, poles, Ts, K, ref_s=0.0, extra_zeros_at_minus1=None):
    """Matched pole-zero for K * prod(s - z_j) / prod(s - p_i).
    Gain is matched at s = ref_s (DC by default)."""
    zeros, poles = np.atleast_1d(zeros), np.atleast_1d(poles)
    zd = np.exp(zeros * Ts)
    pd = np.exp(poles * Ts)
    n_inf = len(poles) - len(zeros)               # zeros at infinity
    if extra_zeros_at_minus1 is None:
        extra_zeros_at_minus1 = n_inf             # full set at z = -1
    zd = np.concatenate([zd, -np.ones(extra_zeros_at_minus1)])

    # Continuous gain at reference frequency
    Gc = K * np.prod(ref_s - zeros) / np.prod(ref_s - poles)
    # Discrete gain at the corresponding z
    zref = np.exp(ref_s * Ts)
    Gd0 = np.prod(zref - zd) / np.prod(zref - pd)
    Kd = Gc / Gd0
    return zd, pd, Kd

zd, pd, Kd = mpz_tf(zeros=[-10.0], poles=[-100.0], Ts=0.005, K=1.0)
print("zero:", zd, "pole:", pd, "gain:", Kd)
```

**Output**

For the lead compensator this prints a zero near $0.9512$, a pole near $0.6065$, and a gain near $0.8068$, matching the hand calculation. If a gain match at DC is attempted for a function that has a pole or zero at $s=0$ (for example, a PI controller), that factor must be excluded from the match, since $z=1$ makes it vanish.

### Comparison of the Three Methods

| Property | ZOH | Tustin | Matched Pole-Zero |
| --- | --- | --- | --- |
| Underlying idea | Exact for piecewise-constant input | Trapezoidal integration, $s\to\frac{2}{T_s}\frac{z-1}{z+1}$ | Pole and zero mapping $z=e^{sT_s}$ |
| Pole mapping | Exact: $e^{pT_s}$ | Approximate: $\dfrac{1+pT_s/2}{1-pT_s/2}$ | Exact: $e^{pT_s}$ |
| Zero mapping | Creates sampling zeros, not a simple mapping | Rational mapping of zeros | $e^{zT_s}$, plus zeros at $z=-1$ |
| Stability preserved | Yes (stable plants) | Always, both directions | Yes (poles) |
| Frequency warping | Aliasing at high frequency, no warping | Warping (prewarp available) | Aliasing, no warping |
| DC gain | Preserved | Preserved | Preserved only after the gain match |
| Typical use | Plant discretization | Controller and filter emulation | Low-order compensators, notches, simple lead-lag |
| Handles high orders | Yes, exact | Yes | Becomes less reliable for many zeros |
| Introduces delay | Half-sample effective delay in the loop | None built in | Depends on the zeros-at-infinity choice |
| Computation | Matrix exponential | Matrix inverse | Scalar exponentials |

**Choosing among them.**

- For a **plant** driven through a DAC with a ZOH, use ZOH. It is the correct model.
- For a **controller** designed in continuous time, Tustin is the standard default, with prewarping at the frequency that matters (crossover or notch).
- Use **matched pole-zero** when exact pole and zero locations are desirable and the compensator is low order, or when the filter's behavior is dominated by well-separated poles and zeros.
- If the sampling rate is high (the sampling frequency well above 20 to 30 times the closed-loop bandwidth), the three methods give nearly identical results, so the choice matters most at low sampling rates.
- Alternatively, **design directly in discrete time** (for example, with a ZOH-equivalent plant model and discrete-time root locus, pole placement, or LQR), which avoids emulation errors.

### Worked Comparison

**Example**

Compare the three methods on $G(s)=\dfrac{1}{s+1}$ with $T_s=0.5\,\text{s}$ (deliberately coarse).

| Method | Discrete pole | Zero | Gain at DC |
| --- | --- | --- | --- |
| ZOH | $e^{-0.5}=0.6065$ | none | $1$ |
| Tustin | $\dfrac{2-0.5}{2+0.5}=0.6$ | $z=-1$ | $1$ |
| MPZ (zero at $z=-1$) | $e^{-0.5}=0.6065$ | $z=-1$ | $1$ after gain match |

- **ZOH:** $G_d(z)=\dfrac{0.3935}{z-0.6065}$.
- **Tustin:** $G_d(z)=\dfrac{0.2(z+1)}{z-0.6}$.
- **MPZ:** $G_d(z)=\dfrac{K_d(z+1)}{z-0.6065}$ with $K_d$ chosen so $G_d(1)=1$, giving $K_d=\dfrac{1-0.6065}{2}=0.19673$.

All three match at DC. The ZOH version has one fewer zero and matches the sampled step response exactly. The Tustin and MPZ versions have a zero at the Nyquist frequency, which reduces high-frequency gain, and their step responses differ slightly at the sample points.

```python
import numpy as np
from scipy import signal

Ts = 0.5
num, den = [1.0], [1.0, 1.0]

methods = {"zoh": "zoh", "tustin": "bilinear"}
for name, m in methods.items():
    nd, dd, _ = signal.cont2discrete((num, den), Ts, method=m)
    print(name, "num:", np.round(np.squeeze(nd), 5), "den:", np.round(dd, 5))

# Matched pole-zero (one zero at z = -1, DC gain matched)
p = np.exp(-Ts)
Kd = (1 - p) / 2
print("mpz num:", [Kd, Kd], "den:", [1.0, -p])
```

**Output**

```plaintext
zoh num: [0.      0.39347] den: [ 1.      -0.60653]
tustin num: [0.2 0.2] den: [ 1.  -0.6]
mpz num: [0.19673469..., 0.19673469...] den: [1.0, -0.6065306597126334]
```

The MPZ numerator digits are shown to illustrate the structure, and exact trailing digits depend on floating-point formatting. The SciPy ZOH output pads the numerator with a leading zero, so that it is proper and has the same length as the denominator.

### Diagrams

```mermaid
flowchart TD
    A["Need a discrete-time model or controller"] --> B{"What is being discretized?"}
    B -- "Physical plant driven by DAC" --> C["ZOH: Ad = exp(A Ts), Bd = integral of exp(A t) B"]
    B -- "Continuous-time controller or filter" --> D{"Priority?"}
    D -- "Stability guarantee, general purpose" --> E["Tustin, prewarp at critical frequency"]
    D -- "Keep pole and zero locations, low order" --> F["Matched pole-zero with gain match"]
    D -- "Maximum accuracy" --> G["Redesign directly in discrete time on the ZOH plant"]
    C --> H["Validate: step response, Bode, pole-zero map"]
    E --> H
    F --> H
    G --> H
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Frequency Warping of the Tustin Mapping (svg_diagram)</text>
<line x1="70" y1="250" x2="560" y2="250" stroke="#333333" stroke-width="2" />
<line x1="70" y1="250" x2="70" y2="50" stroke="#333333" stroke-width="2" />
<text x="315" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Discrete frequency (0 to Nyquist)</text>
<text x="24" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 24 150)">Equivalent continuous frequency</text>
<line x1="70" y1="250" x2="540" y2="70" stroke="#999999" stroke-width="2" stroke-dasharray="6,4" />
<text x="430" y="130" font-family="sans-serif" font-size="12" fill="#555555">ideal (no warping)</text>
<path d="M70,250 C200,215 330,160 430,110 C490,80 520,60 540,52" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="170" y="196" font-family="sans-serif" font-size="12" fill="#c0392b">Tustin: tangent-shaped curve</text>
<line x1="540" y1="250" x2="540" y2="50" stroke="#333333" stroke-width="1" stroke-dasharray="3,3" />
<text x="540" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Nyquist</text>
<text x="300" y="72" font-family="sans-serif" font-size="12" fill="#111111">Close to ideal at low frequency, strong warping near Nyquist</text>
</svg>

### Stability and Accuracy Considerations

**Choice of sampling period.** Discretization error grows with $T_s$. A practical guide for emulated controllers is to keep $\omega_s$ well above the closed-loop bandwidth, so the approximation errors and the half-sample delay of the ZOH stay small. Quantization and execution-time jitter impose practical lower limits on $T_s$ for the opposite reason: very small $T_s$ pushes discrete poles toward $z=1$ and causes poor numerical conditioning (coefficients that differ by tiny amounts must be represented precisely, which matters on fixed-point and single-precision targets).

**Delay from computation.** When computing the control output takes a significant fraction of the period, the effective delay grows beyond the ZOH half-sample. Models should include the actual delay (a one-sample computational delay is common), and the controller should be designed or checked against it.

**Controller structure and numerics.** High-order discrete filters should be implemented as cascaded second-order sections (biquads) or in state-space form rather than as a single high-order polynomial, because coefficient quantization moves poles substantially for polynomials near the unit circle. [Inference] Direct form II transposed or state-space realizations with scaled states are typically more robust on fixed-point hardware, though the best choice depends on the platform.

**Anti-windup and derivative handling.** Discretizing PID controllers raises implementation questions that the continuous formula hides: use backward Euler or Tustin for the integral term, use a filtered derivative (with the filter pole discretized by an exact or matched method), and add anti-windup to the integrator. Discretizing an ideal differentiator with Tustin produces a pole at $z=-1$ that rings, so a filtered derivative is preferred.

**Multirate and asynchronous operation.** Networked CPS may run different loops at different rates or with irregular timing. Discretization assumes a fixed $T_s$, so jitter should be bounded and, where it matters, modeled as a time-varying delay.

### Applications in CPS and Industry 4.0

| Domain | Discretization task | Typical method |
| --- | --- | --- |
| Motor drives and servo axes | Current and speed loops on a fixed interrupt period | Tustin for compensators with prewarped notch filters, ZOH for the plant model |
| Temperature and process loops on PLCs | Slow PID with seconds-level $T_s$ | ZOH-based plant model, Tustin or backward-Euler PID |
| Power converters | Digital current and voltage control with PWM update delay | ZOH plant plus explicit computational and PWM delay, direct discrete design |
| Mechatronics with resonances | Notch and lead filters near the mechanical resonance | Prewarped Tustin or matched pole-zero |
| Robot joints and UAV attitude control | Fast inner loops on embedded processors | ZOH state-space plant, discrete LQR or Tustin-emulated compensators |
| Digital twins | Simulating continuous plant models at the controller rate | ZOH for exact sampled-data simulation |
| Signal conditioning and sensor filtering | Anti-aliasing and smoothing filters | Tustin or matched pole-zero on low-order filters |

### Common Pitfalls

- **Using Tustin without prewarping** for a notch or resonant filter whose center frequency is a meaningful fraction of the Nyquist frequency. The notch lands at the wrong frequency.
- **Forgetting the ZOH half-sample delay** when emulating a controller, which erodes phase margin and can destabilize a loop that was fine in continuous time.
- **Applying ZOH to a controller** and assuming the result is equivalent. ZOH is exact only for the signal class it assumes (piecewise-constant input), which is true for plant inputs but not for general controller signals.
- **Inverting the matrix $A$ in $B_d=A^{-1}(A_d-I)B$** for plants with integrators or near-singular $A$. Use the augmented matrix exponential.
- **Cancelling sampling zeros** that lie outside the unit circle, which hides an unstable mode in the loop.
- **Skipping the gain match** after matched pole-zero mapping, which produces the wrong DC gain.
- **Ignoring the zeros at infinity** in MPZ, producing a model whose relative degree and delay do not match the intended implementation.
- **Treating Tustin's zeros at $z=-1$ as harmless** in a derivative-like compensator, where they cause alternating-sign oscillations in the control output.
- **Choosing $T_s$ too small** on fixed-point hardware, leaving poles at $z\approx1$ that coefficient rounding can push outside the unit circle.
- **Assuming all methods agree**, when the differences matter at low sampling ratios. Always compare frequency responses and step responses against the continuous design.

**Conclusion**

Discretization maps continuous dynamics onto the sampled world of digital controllers, and each method embodies a different assumption. ZOH is exact for plants driven by held inputs and yields the correct model of what a DAC-driven plant does, including the unavoidable half-sample delay. Tustin offers a simple, order-preserving, stability-preserving rational mapping whose main cost is frequency warping, which prewarping corrects at one critical frequency. Matched pole-zero keeps pole and zero locations through $z=e^{sT_s}$, with explicit handling of zeros at infinity and a gain match, and is most dependable for low-order compensators. In practice, the plant is discretized with ZOH, emulated controllers use prewarped Tustin or MPZ, and designs at modest sampling ratios benefit from direct discrete-time synthesis and validation against delay and quantization effects.

**Related Topics**

- Forward Euler, backward Euler, and other numerical-integration mappings
- First-order hold and higher-order hold equivalents
- Sampling zeros and the Euler-Frobenius polynomials
- Direct digital design: discrete root locus, pole placement, and LQR
- Digital PID: derivative filtering, anti-windup, and velocity form
- Aliasing, anti-aliasing filters, and sampling theory
- Computational delay and its effect on loop stability
- Multirate and event-triggered sampled-data control
- Fixed-point implementation and coefficient quantization
- Lifting and sampled-data $H_\infty$ analysis of hybrid systems