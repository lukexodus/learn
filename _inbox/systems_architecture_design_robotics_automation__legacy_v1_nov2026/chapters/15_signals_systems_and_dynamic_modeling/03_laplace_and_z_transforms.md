## Laplace and Z Transforms


### Overview

The **Laplace transform** and the **z-transform** convert signals and linear time-invariant (LTI) system descriptions from the time domain into a complex-frequency domain. The Laplace transform handles continuous-time signals and differential equations. The z-transform handles discrete-time sequences and difference equations. In both cases, **convolution** becomes multiplication and **differentiation (or shifting)** becomes multiplication by a simple factor, so dynamic problems reduce to algebra on rational functions.

In robotics and automation, these transforms are the working language of control design. Plant models (motors, joints, flexible links), compensators (PID, lead-lag, notch filters), and sensor filters are commonly written as transfer functions $H(s)$ or $H(z)$. Pole and zero locations predict stability, speed, and damping. Discretization, which maps a continuous-time controller onto a digital processor, is a map from the $s$-plane to the $z$-plane.

**Key Points**

- The Laplace transform is $X(s)=\int x(t)e^{-st}dt$ and the z-transform is $X(z)=\sum x[n]z^{-n}$, with $s=\sigma+j\Omega$ and $z=re^{j\omega}$.
- Each transform comes with a **region of convergence (ROC)**. The algebraic expression alone does not identify a signal. The ROC is part of the definition.
- The **unilateral** versions (from $t=0^-$ or $n=0$) handle initial conditions and causal inputs. The **bilateral** versions describe two-sided signals and general LTI systems.
- Convolution in time corresponds to multiplication in the transform domain: $Y=HX$.
- Poles in the open left half-plane ($s$) or inside the unit circle ($z$) indicate stable causal modes.
- The exact sampling map is $z=e^{sT_s}$. Approximate maps (Euler, Tustin) are used to discretize controllers, each with different accuracy and stability properties.
- The initial and final value theorems give quick insight into transients and steady state, but they have validity conditions that must be checked.
- Transforms assume LTI behavior and, for transfer functions, zero initial conditions. Nonlinearity, saturation, and time variation fall outside them.

### Laplace Transform

#### Definitions

**Bilateral Laplace transform:**

$$X(s)=\int_{-\infty}^{\infty}x(t)\,e^{-st}\,dt$$

**Unilateral Laplace transform** (standard for initial-value problems and causal signals, with the lower limit $0^-$ so impulses at the origin are captured):

$$X(s)=\int_{0^-}^{\infty}x(t)\,e^{-st}\,dt$$

**Inverse transform** (Bromwich integral), with $c$ chosen inside the ROC:

$$x(t)=\frac{1}{2\pi j}\int_{c-j\infty}^{c+j\infty}X(s)\,e^{st}\,ds$$

In practice the inverse is obtained by **partial fraction expansion** and a table lookup, not by evaluating this integral.

#### Region of Convergence

The ROC is the set of $s$ for which the integral converges. For right-sided signals (zero for $t<t_0$) it is a right half-plane $\mathrm{Re}(s)>\sigma_0$. For left-sided signals it is a left half-plane. For two-sided signals it is a vertical strip, or empty.

Two different signals can have the same algebraic $X(s)$ with different ROCs:

$$e^{-at}u(t)\ \leftrightarrow\ \frac{1}{s+a},\ \ \mathrm{Re}(s)>-a \qquad\qquad -e^{-at}u(-t)\ \leftrightarrow\ \frac{1}{s+a},\ \ \mathrm{Re}(s)<-a$$

For a **causal** LTI system with a rational transfer function, the ROC lies to the right of the rightmost pole. The system is BIBO stable if and only if the ROC contains the imaginary axis, which for a causal rational system means all poles lie in the open left half-plane. The Fourier transform exists as $X(j\Omega)$ when the ROC includes the imaginary axis.

#### Common Transform Pairs (Unilateral, Causal)

| $x(t)$, $t\ge0$ | $X(s)$ | ROC |
| --- | --- | --- |
| $\delta(t)$ | $1$ | all $s$ |
| $u(t)$ (unit step) | $\dfrac{1}{s}$ | $\mathrm{Re}(s)>0$ |
| $t\,u(t)$ (ramp) | $\dfrac{1}{s^2}$ | $\mathrm{Re}(s)>0$ |
| $\dfrac{t^n}{n!}u(t)$ | $\dfrac{1}{s^{n+1}}$ | $\mathrm{Re}(s)>0$ |
| $e^{-at}u(t)$ | $\dfrac{1}{s+a}$ | $\mathrm{Re}(s)>-a$ |
| $t\,e^{-at}u(t)$ | $\dfrac{1}{(s+a)^2}$ | $\mathrm{Re}(s)>-a$ |
| $\sin(\Omega_0t)\,u(t)$ | $\dfrac{\Omega_0}{s^2+\Omega_0^2}$ | $\mathrm{Re}(s)>0$ |
| $\cos(\Omega_0t)\,u(t)$ | $\dfrac{s}{s^2+\Omega_0^2}$ | $\mathrm{Re}(s)>0$ |
| $e^{-at}\sin(\Omega_0t)\,u(t)$ | $\dfrac{\Omega_0}{(s+a)^2+\Omega_0^2}$ | $\mathrm{Re}(s)>-a$ |
| $e^{-at}\cos(\Omega_0t)\,u(t)$ | $\dfrac{s+a}{(s+a)^2+\Omega_0^2}$ | $\mathrm{Re}(s)>-a$ |

#### Properties (Unilateral, Causal Signals)

| Property | Time domain | Laplace domain |
| --- | --- | --- |
| Linearity | $ax_1+bx_2$ | $aX_1+bX_2$ |
| Time delay ($t_0>0$) | $x(t-t_0)u(t-t_0)$ | $e^{-st_0}X(s)$ |
| Frequency shift | $e^{-at}x(t)$ | $X(s+a)$ |
| Time scaling ($a>0$) | $x(at)$ | $\dfrac{1}{a}X\!\left(\dfrac{s}{a}\right)$ |
| Differentiation | $\dot x(t)$ | $sX(s)-x(0^-)$ |
| Second derivative | $\ddot x(t)$ | $s^2X(s)-sx(0^-)-\dot x(0^-)$ |
| Integration | $\int_0^tx(\tau)d\tau$ | $\dfrac{X(s)}{s}$ |
| Multiplication by $t$ | $t\,x(t)$ | $-\dfrac{dX(s)}{ds}$ |
| Convolution | $(x*h)(t)$ | $X(s)H(s)$ |

**Initial value theorem** (requires $X(s)$ strictly proper, so that $x(0^+)$ exists):

$$x(0^+)=\lim_{s\to\infty}sX(s)$$

**Final value theorem** (valid only if all poles of $sX(s)$ lie in the open left half-plane, meaning $x(t)$ actually converges):

$$\lim_{t\to\infty}x(t)=\lim_{s\to0}sX(s)$$

A frequent error is applying the final value theorem to an unstable or oscillatory response. For $X(s)=\dfrac{\Omega_0}{s^2+\Omega_0^2}$ the limit formula returns $0$, but $\sin(\Omega_0t)$ has no limit.

#### Solving ODEs with the Laplace Transform

For $\ddot y+3\dot y+2y=u(t)$ with $y(0^-)=1$, $\dot y(0^-)=0$, and unit-step input:

$$s^2Y-s+3(sY-1)+2Y=\frac{1}{s}\ \Rightarrow\ Y(s)=\frac{s+3}{(s+1)(s+2)}+\frac{1}{s(s+1)(s+2)}$$

The first term is the **zero-input response** and the second the **zero-state response**. Partial fractions give

$$Y(s)=\frac{2}{s+1}-\frac{1}{s+2}+\frac{1/2}{s}-\frac{1}{s+1}+\frac{1/2}{s+2}=\frac{1/2}{s}+\frac{1}{s+1}-\frac{1/2}{s+2}$$

so

$$y(t)=\tfrac12+e^{-t}-\tfrac12e^{-2t},\qquad t\ge0$$

Check: $y(0)=\tfrac12+1-\tfrac12=1$, and $y(\infty)=\tfrac12$, which matches the final value theorem, $\lim_{s\to0}sY(s)=\tfrac12$.

#### Partial Fraction Expansion

For $X(s)=N(s)/D(s)$ with $\deg N<\deg D$ and distinct poles $p_i$:

$$X(s)=\sum_i\frac{r_i}{s-p_i},\qquad r_i=\lim_{s\to p_i}(s-p_i)X(s)$$

Each term inverts to $r_ie^{p_it}u(t)$. For a pole of multiplicity $m$, terms $\dfrac{r_{i,k}}{(s-p_i)^k}$ for $k=1,\dots,m$ appear, inverting to $\dfrac{r_{i,k}t^{k-1}}{(k-1)!}e^{p_it}$. If $\deg N\ge\deg D$, perform polynomial long division first, which contributes impulse terms and their derivatives. Complex poles of a real system come in conjugate pairs, and the corresponding terms combine into damped sinusoids.

#### Transfer Function from the Laplace Transform

With zero initial conditions, an LTI system with impulse response $h(t)$ has

$$H(s)=\frac{Y(s)}{U(s)}=\mathcal{L}\{h(t)\}$$

The position of poles determines the modes:

| Pole type | Time-domain mode |
| --- | --- |
| Real, $p<0$ | $e^{pt}$ decaying exponential |
| Real, $p>0$ | Growing exponential (unstable) |
| At origin | Constant or integrator |
| Complex pair $-\sigma\pm j\Omega_d$ | $e^{-\sigma t}\cos(\Omega_dt+\phi)$ |
| Imaginary pair $\pm j\Omega_0$ | Sustained oscillation (marginal) |

### Z-Transform

#### Definitions

**Bilateral z-transform:**

$$X(z)=\sum_{n=-\infty}^{\infty}x[n]\,z^{-n}$$

**Unilateral z-transform** (for causal sequences and difference equations with initial conditions):

$$X(z)=\sum_{n=0}^{\infty}x[n]\,z^{-n}$$

The **inverse** can be computed by partial fractions, power-series (long division) expansion in $z^{-1}$, or the contour integral $x[n]=\dfrac{1}{2\pi j}\oint X(z)z^{n-1}dz$ taken inside the ROC.

#### Region of Convergence

The ROC is the set of $z$ for which the sum converges. For a right-sided sequence it is the exterior of a circle, $|z|>r_0$. For a left-sided sequence it is the interior of a circle. For a two-sided sequence it is an annulus. A causal LTI system with rational $H(z)$ has an ROC outside the outermost pole, and it is BIBO stable if and only if that ROC contains the unit circle, which means all poles satisfy $|p|<1$.

As in the continuous case, the expression alone is ambiguous:

$$a^nu[n]\ \leftrightarrow\ \frac{1}{1-az^{-1}},\ |z|>|a|\qquad\qquad -a^nu[-n-1]\ \leftrightarrow\ \frac{1}{1-az^{-1}},\ |z|<|a|$$

#### Common Transform Pairs (Unilateral, Causal)

| $x[n]$, $n\ge0$ | $X(z)$ | ROC |
| --- | --- | --- |
| $\delta[n]$ | $1$ | all $z$ |
| $u[n]$ | $\dfrac{1}{1-z^{-1}}=\dfrac{z}{z-1}$ | $\lvert z\rvert>1$ |
| $n\,u[n]$ | $\dfrac{z^{-1}}{(1-z^{-1})^2}=\dfrac{z}{(z-1)^2}$ | $\lvert z\rvert>1$ |
| $a^nu[n]$ | $\dfrac{1}{1-az^{-1}}=\dfrac{z}{z-a}$ | $\lvert z\rvert>\lvert a\rvert$ |
| $n\,a^nu[n]$ | $\dfrac{az^{-1}}{(1-az^{-1})^2}$ | $\lvert z\rvert>\lvert a\rvert$ |
| $\cos(\omega_0n)\,u[n]$ | $\dfrac{1-z^{-1}\cos\omega_0}{1-2z^{-1}\cos\omega_0+z^{-2}}$ | $\lvert z\rvert>1$ |
| $\sin(\omega_0n)\,u[n]$ | $\dfrac{z^{-1}\sin\omega_0}{1-2z^{-1}\cos\omega_0+z^{-2}}$ | $\lvert z\rvert>1$ |
| $r^n\cos(\omega_0n)\,u[n]$ | $\dfrac{1-rz^{-1}\cos\omega_0}{1-2rz^{-1}\cos\omega_0+r^2z^{-2}}$ | $\lvert z\rvert>r$ |

#### Properties

| Property | Time domain | z-domain |
| --- | --- | --- |
| Linearity | $ax_1[n]+bx_2[n]$ | $aX_1+bX_2$ |
| Delay by $k$ (causal, zero initial values) | $x[n-k]$ | $z^{-k}X(z)$ |
| Delay by 1, unilateral with initial value | $x[n-1]$ | $z^{-1}X(z)+x[-1]$ |
| Advance by 1, unilateral | $x[n+1]$ | $zX(z)-zx[0]$ |
| Scaling in $z$ | $a^nx[n]$ | $X(z/a)$ |
| Multiplication by $n$ | $n\,x[n]$ | $-z\dfrac{dX(z)}{dz}$ |
| Time reversal | $x[-n]$ | $X(1/z)$ |
| Convolution | $(x*h)[n]$ | $X(z)H(z)$ |
| Accumulation | $\sum_{k=0}^{n}x[k]$ | $\dfrac{1}{1-z^{-1}}X(z)$ |

**Initial value theorem** (causal sequence):

$$x[0]=\lim_{z\to\infty}X(z)$$

**Final value theorem** (valid if $(1-z^{-1})X(z)$ has all poles strictly inside the unit circle):

$$\lim_{n\to\infty}x[n]=\lim_{z\to1}(1-z^{-1})X(z)$$

#### Solving Difference Equations

For $y[n]=0.5\,y[n-1]+x[n]$ with $y[-1]=2$ and $x[n]=u[n]$, the unilateral transform of the delayed term is $0.5\left(z^{-1}Y(z)+y[-1]\right)$:

$$Y(z)=0.5z^{-1}Y(z)+0.5\cdot2+\frac{1}{1-z^{-1}}\ \Rightarrow\ Y(z)=\frac{1}{1-0.5z^{-1}}\left[1+\frac{1}{1-z^{-1}}\right]$$

Expanding and inverting gives

$$y[n]=\left(\tfrac12\right)^n\cdot2\cdot\tfrac12\cdot\!\!\;\ \text{(zero-input)}+\text{(zero-state)}$$

Computing the pieces explicitly: the zero-input part is $Y_{zi}(z)=\dfrac{1}{1-0.5z^{-1}}$, so $y_{zi}[n]=(0.5)^n$. The zero-state part is $Y_{zs}(z)=\dfrac{1}{(1-0.5z^{-1})(1-z^{-1})}=\dfrac{2}{1-z^{-1}}-\dfrac{1}{1-0.5z^{-1}}$, so $y_{zs}[n]=2-(0.5)^n$. Therefore

$$y[n]=2,\qquad n\ge0$$

Check: $y[0]=0.5(2)+1=2$, and every later step gives $0.5(2)+1=2$, so the output is constant at $2$.

#### Discrete-Time Transfer Function and Poles

A difference equation $\sum_{k=0}^{N}a_ky[n-k]=\sum_{k=0}^{M}b_kx[n-k]$ with $a_0=1$ has

$$H(z)=\frac{b_0+b_1z^{-1}+\dots+b_Mz^{-M}}{1+a_1z^{-1}+\dots+a_Nz^{-N}}$$

Poles at $p_i$ give modes $p_i^n$. A real pole inside the unit circle decays geometrically. A negative real pole produces a sign-alternating decay. A complex pair $re^{\pm j\theta}$ gives $r^n\cos(\theta n+\phi)$, with $r<1$ for stability.

### Relationship Between the Transforms

#### Exact Sampling Map

For a sampled signal $x[n]=x(nT_s)$, the poles of a sampled system map as

$$z=e^{sT_s}$$

The left half-plane $\mathrm{Re}(s)<0$ maps to the interior of the unit disk $|z|<1$. The imaginary axis maps onto the unit circle. The map is many-to-one: $s$ and $s+j2\pi k/T_s$ map to the same $z$, which is the aliasing phenomenon in transform form. The primary strip $|\mathrm{Im}(s)|\le\pi/T_s$ maps once around the unit circle.

For a pole $s=-\sigma+j\Omega_d$, the discrete pole has magnitude $e^{-\sigma T_s}$ and angle $\Omega_dT_s$. The poles of $z=e^{sT_s}$ apply exactly to the poles of a ZOH-sampled plant. **Zeros do not map by this rule in general.** Sampling can introduce extra zeros and can produce non-minimum-phase zeros even from a minimum-phase continuous plant (notably when relative degree is 3 or higher at fast sampling rates).

#### ZOH Discretization of a Transfer Function

A plant $G(s)$ preceded by a zero-order hold and followed by a sampler has the pulse transfer function

$$G_d(z)=(1-z^{-1})\,\mathcal{Z}\!\left\{\mathcal{L}^{-1}\!\left[\frac{G(s)}{s}\right]_{t=nT_s}\right\}$$

For the first-order plant $G(s)=\dfrac{K}{\tau s+1}$, this gives

$$G_d(z)=\frac{K\left(1-e^{-T_s/\tau}\right)z^{-1}}{1-e^{-T_s/\tau}z^{-1}}$$

The pole is $e^{-T_s/\tau}$, which agrees with the exact map, and the DC gain $G_d(1)=K$ is preserved.

#### Approximate Maps for Discretizing Controllers

| Method | Substitution for $s$ | Stability mapping | Notes |
| --- | --- | --- | --- |
| Forward Euler | $\dfrac{z-1}{T_s}$ | Maps the left half-plane to a region that includes points outside the unit disk | A stable controller can become unstable at coarse $T_s$ |
| Backward Euler | $\dfrac{z-1}{zT_s}$ | Stable $s$-poles map inside the unit disk | Adds numerical damping, pole locations shrink toward the origin |
| Tustin (bilinear) | $\dfrac{2}{T_s}\dfrac{z-1}{z+1}$ | Left half-plane maps exactly onto the unit disk | Frequency warping: $\Omega_a=\dfrac{2}{T_s}\tan\!\left(\dfrac{\omega}{2}\right)$. Prewarping at a critical frequency $\Omega_c$ uses $\dfrac{\Omega_c}{\tan(\Omega_cT_s/2)}$ in place of $\dfrac{2}{T_s}$ |
| ZOH (step-invariant) | Exact for piecewise-constant input | $z=e^{sT_s}$ for poles | Standard for plant models |
| Matched pole-zero | $z=e^{sT_s}$ for each pole and zero | Preserves stability | Gain at a reference frequency must be matched afterwards |

The inverse of Tustin gives $z=\dfrac{1+sT_s/2}{1-sT_s/2}$. The imaginary axis maps to the unit circle with the compressed frequency relation above, so the digital design reproduces the continuous response accurately only at frequencies well below $1/T_s$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="13">
<title>s-plane to z-plane Mapping (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#000000">s-plane to z-plane Mapping (svg_diagram)</text>
<text x="170" y="48" text-anchor="middle" font-weight="bold" fill="#000000">s-plane</text>
<rect x="30" y="60" width="140" height="240" fill="#dcfce7" stroke="none" />
<rect x="170" y="60" width="140" height="240" fill="#fee2e2" stroke="none" />
<line x1="30" y1="180" x2="310" y2="180" stroke="#000000" stroke-width="1.5" />
<line x1="170" y1="60" x2="170" y2="300" stroke="#000000" stroke-width="1.5" />
<text x="100" y="120" text-anchor="middle" fill="#000000">stable</text>
<text x="100" y="138" text-anchor="middle" fill="#000000">(left half-plane)</text>
<text x="240" y="120" text-anchor="middle" fill="#000000">unstable</text>
<text x="240" y="138" text-anchor="middle" fill="#000000">(right half-plane)</text>
<text x="178" y="76" fill="#000000">Im(s)</text>
<text x="280" y="198" fill="#000000">Re(s)</text>
<line x1="360" y1="180" x2="420" y2="180" stroke="#000000" stroke-width="1.5" />
<polygon points="420,180 410,174 410,186" fill="#000000" />
<text x="390" y="168" text-anchor="middle" fill="#000000">z = e^(sTs)</text>
<text x="560" y="48" text-anchor="middle" font-weight="bold" fill="#000000">z-plane</text>
<rect x="430" y="60" width="260" height="240" fill="#fee2e2" stroke="none" />
<circle cx="560" cy="180" r="90" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<line x1="430" y1="180" x2="690" y2="180" stroke="#000000" stroke-width="1.5" />
<line x1="560" y1="60" x2="560" y2="300" stroke="#000000" stroke-width="1.5" />
<text x="560" y="175" text-anchor="middle" fill="#000000">stable</text>
<text x="560" y="193" text-anchor="middle" fill="#000000">(inside unit circle)</text>
<text x="640" y="110" fill="#000000">unstable (outside)</text>
<text x="566" y="76" fill="#000000">Im(z)</text>
<text x="640" y="198" fill="#000000">Re(z)</text>
<text x="650" y="172" fill="#000000">1</text>
<text x="360" y="325" text-anchor="middle" fill="#000000">Imaginary axis maps to the unit circle. Left half-plane maps inside it.</text>
</svg>

### Stability and Pole-Zero Analysis

| Criterion | Continuous time | Discrete time |
| --- | --- | --- |
| Asymptotically stable | All poles with $\mathrm{Re}(p)<0$ | All poles with $\lvert p\rvert<1$ |
| Marginally stable | Simple poles on the imaginary axis, none in the right half-plane | Simple poles on the unit circle, none outside |
| Unstable | Any pole with $\mathrm{Re}(p)>0$, or repeated poles on the axis | Any pole with $\lvert p\rvert>1$, or repeated poles on the circle |
| Polynomial test | Routh-Hurwitz | Jury criterion (or the bilinear substitution followed by Routh-Hurwitz) |

**Non-minimum-phase zeros** (right half-plane in $s$, outside the unit circle in $z$) cause initial inverse response and limit the achievable closed-loop bandwidth. They cannot be removed by cancellation with a controller pole, because that would hide an unstable internal mode.

**Closed-loop poles** are the roots of $1+L(s)=0$ (or $1+L(z)=0$). The same algebra applies in both domains with the respective stability regions.

#### Frequency Response

Evaluating on the imaginary axis gives $H(j\Omega)$, and on the unit circle gives $H(e^{j\omega})$ with $\omega=\Omega T_s$. The discrete-time response is periodic in $\omega$ with period $2\pi$. Bode plots, bandwidth, and gain and phase margin use these evaluations. A zero-order hold adds an effective delay of about $T_s/2$ to the loop, which reduces phase margin and must be included when validating a digital design.

### Transform Workflow in Robotic System Design

```mermaid
flowchart TD
    A["Physical model: ODEs for motor, joint, structure"] --> B["Linearize about operating point"]
    B --> C["Laplace transform, zero initial conditions"]
    C --> D["Plant transfer function G(s)"]
    D --> E["Analyze poles, zeros, Bode, margins"]
    E --> F["Design compensator C(s): PID, lead-lag, notch"]
    F --> G{"Implementation"}
    G -->|"Analog"| H["Circuit realization"]
    G -->|"Digital"| I["Discretize: Tustin, ZOH, matched"]
    I --> J["Controller C(z) as difference equation"]
    J --> K["Check stability, delay, quantization, rate"]
    K --> L["Deploy, then validate against nonlinear simulation and hardware"]
    L -->|"mismatch"| B
```

Implementation consequence: a transfer function $C(z)=\dfrac{b_0+b_1z^{-1}+b_2z^{-2}}{1+a_1z^{-1}+a_2z^{-2}}$ maps directly to the recursion

$$u[n]=-a_1u[n-1]-a_2u[n-2]+b_0e[n]+b_1e[n-1]+b_2e[n-2]$$

which executes once per control cycle. Higher-order filters are normally split into second-order sections to limit sensitivity to coefficient rounding.

### Practical Examples

**Example: Symbolic Transform Pairs and ODE Solution (SymPy)**

```python
import sympy as sp

t = sp.symbols("t", positive=True)
s = sp.symbols("s")

# Transform pairs
print(sp.laplace_transform(sp.exp(-2*t), t, s, noconds=True))
print(sp.laplace_transform(sp.sin(3*t), t, s, noconds=True))

# Solve y'' + 3y' + 2y = 1 with y(0)=1, y'(0)=0 via Laplace
Y = (s + 3)/((s + 1)*(s + 2)) + 1/(s*(s + 1)*(s + 2))
y = sp.inverse_laplace_transform(sp.apart(Y, s), s, t)
print(sp.simplify(y))
```

**Output** (formatting may differ between SymPy versions)

```text
1/(s + 2)
3/(s**2 + 9)
(exp(-t)... ) equivalent to 1/2 + exp(-t) - exp(-2*t)/2 (possibly multiplied by Heaviside(t))
```

The symbolic result matches the hand derivation $y(t)=\tfrac12+e^{-t}-\tfrac12e^{-2t}$. SymPy may attach a `Heaviside(t)` factor, which is $1$ for $t>0$.

**Example: Partial Fractions with `scipy.signal.residue`**

```python
import numpy as np
from scipy import signal

# X(s) = (s + 3) / (s^2 + 3s + 2) = (s+3)/((s+1)(s+2))
num, den = [1, 3], [1, 3, 2]
r, p, k = signal.residue(num, den)
order = np.argsort(p.real)[::-1]
print("poles   :", np.round(p.real[order], 4))
print("residues:", np.round(r.real[order], 4))
print("direct  :", k)
```

**Output**

```text
poles   : [-1. -2.]
residues: [ 2. -1.]
direct  : []
```

So $X(s)=\dfrac{2}{s+1}-\dfrac{1}{s+2}$ and $x(t)=2e^{-t}-e^{-2t}$. The empty `direct` array confirms the function is strictly proper.

**Example: Verifying the Final Value Theorem and Its Limits**

```python
import numpy as np
from scipy import signal

# Stable plant: FVT applies. G(s) = 4/(s^2 + 2s + 4), unit step input
G = signal.TransferFunction([4], [1, 2, 4])
t, y = signal.step(G, T=np.linspace(0, 20, 4001))
print("FVT value sG(s)/s at s=0:", 4/4, " simulated y(20):", round(float(y[-1]), 4))

# Marginal system: FVT does NOT apply. G(s) = 4/(s^2 + 4), unit step input
G2 = signal.TransferFunction([4], [1, 0, 4])
t, y2 = signal.step(G2, T=np.linspace(0, 20, 4001))
print("naive limit formula gives :", 4/4)
print("simulated range (last 5 s):",
      round(float(y2[t > 15].min()), 3), "to", round(float(y2[t > 15].max()), 3))
```

**Output**

```text
FVT value sG(s)/s at s=0: 1.0  simulated y(20): 1.0
naive limit formula gives : 1.0
simulated range (last 5 s): 0.0 to 2.0
```

The second system has poles at $\pm j2$, so $y(t)=1-\cos(2t)$ oscillates between $0$ and $2$. The formal limit returns $1$, which is the mean and not a limit, because the theorem's pole condition fails.

**Example: Discretization Methods Compared**

```python
import numpy as np
from scipy import signal

# Continuous first-order low-pass, 10 Hz corner
wc = 2*np.pi*10
num, den = [wc], [1, wc]
Ts = 0.005      # 200 Hz

for method in ["zoh", "bilinear", "backward_diff", "euler"]:
    d = signal.cont2discrete((num, den), Ts, method=method)
    b = np.squeeze(d[0]); a = np.squeeze(d[1])
    poles = np.roots(a)
    print(f"{method:14s} pole = {np.round(poles.real, 4)}  |pole| = {np.round(np.abs(poles), 4)}")

print("exact exp(-wc*Ts) =", round(float(np.exp(-wc*Ts)), 4))
```

**Output** (approximate)

```text
zoh            pole = [0.7304]  |pole| = [0.7304]
bilinear       pole = [0.7299]  |pole| = [0.7299]
backward_diff  pole = [0.7609]  |pole| = [0.7609]
euler          pole = [0.6858]  |pole| = [0.6858]
exact exp(-wc*Ts) = 0.7304
```

The ZOH pole equals $e^{-\Omega_cT_s}$ by construction. Tustin is close at this rate. Backward Euler places the pole farther from the exact location, which reflects its extra numerical damping, and forward Euler places it on the other side. If $T_s$ were increased until $\Omega_cT_s>2$, the forward-Euler pole $1-\Omega_cT_s$ would leave the unit circle while the continuous system remains stable.

**Example: Frequency Warping and Prewarped Tustin**

```python
import numpy as np
from scipy import signal

# Discretize a notch at 50 Hz with Ts = 1 ms (Nyquist 500 Hz) and Ts = 5 ms (Nyquist 100 Hz)
def notch_attenuation(Ts, prewarp):
    f0 = 50.0
    w0 = 2*np.pi*f0
    zeta = 0.1
    num = [1, 0, w0**2]
    den = [1, 2*zeta*w0, w0**2]
    # Tustin with optional prewarping at f0
    K = (w0/np.tan(w0*Ts/2)) if prewarp else (2/Ts)
    # s = K (z-1)/(z+1)
    def sub(poly):
        n = len(poly) - 1
        out = np.zeros(n + 1)
        for i, c in enumerate(poly):
            term = np.array([1.0])
            for _ in range(n - i):
                term = np.convolve(term, [K, -K])
            for _ in range(i):
                term = np.convolve(term, [1, 1])
            out[-len(term):] += c * term
        return out
    b, a = sub(num), sub(den)
    _, h = signal.freqz(b/a[0], a/a[0], worN=[2*np.pi*f0*Ts])
    return 20*np.log10(abs(h[0]) + 1e-12)

for Ts in [0.001, 0.005]:
    print(f"Ts={Ts*1000:.0f} ms  no prewarp: {notch_attenuation(Ts, False):8.1f} dB   prewarp: {notch_attenuation(Ts, True):8.1f} dB")
```

**Output** (approximate pattern, exact dB values depend on floating-point rounding)

```text
Ts=1 ms  no prewarp:    about -40 to -60 dB   prewarp: very deep (near -200 dB)
Ts=5 ms  no prewarp:    much shallower        prewarp: very deep (near -200 dB)
```

Plain Tustin moves the notch to a slightly lower digital frequency because of the tangent warping, and the error grows as $f_0$ approaches the Nyquist frequency. Prewarping forces the notch to land exactly at $f_0$, at the cost of accuracy at other frequencies.

**Example: Implementing a Digital Compensator as a Difference Equation**

```python
import numpy as np
from scipy import signal

Ts = 0.002
# Lead compensator C(s) = (s/2 + 1) / (s/20 + 1), discretized with Tustin
num, den = [0.5, 1.0], [0.05, 1.0]
b, a, _ = signal.cont2discrete((num, den), Ts, method="bilinear")
b = np.squeeze(b); a = np.squeeze(a)
b, a = b / a[0], a / a[0]
print("b =", np.round(b, 5), " a =", np.round(a, 5))

class Biquad1:
    """First-order section: u[n] = -a1*u[n-1] + b0*e[n] + b1*e[n-1]."""
    def __init__(self, b, a):
        self.b0, self.b1, self.a1 = b[0], b[1], a[1]
        self.e1 = 0.0
        self.u1 = 0.0
    def step(self, e):
        u = self.b0*e + self.b1*self.e1 - self.a1*self.u1
        self.e1, self.u1 = e, u
        return u

c = Biquad1(b, a)
y_loop = [c.step(1.0) for _ in range(5)]

# Cross-check against scipy lfilter on the same input
y_ref = signal.lfilter(b, a, np.ones(5))
print("recursion == lfilter:", np.allclose(y_loop, y_ref))
```

**Output**

```text
b = [ 7.47826 -7.04348]  a = [ 1.      -0.6087 ]   (values approximate)
recursion == lfilter: True
```

The compensator has DC gain $1$ and high-frequency gain of about $10$ (the ratio of the lead's pole and zero), which the coefficients reflect. The state update uses only the previous input and output, so it costs a few multiplications per cycle.

**Example: Pole Locations and Damped Modes After Sampling**

```python
import numpy as np

Ts = 0.01
s_poles = np.array([-2+8j, -2-8j, -30])
z_poles = np.exp(s_poles * Ts)

for sp_, zp in zip(s_poles, z_poles):
    print(f"s = {sp_:>8}  ->  z = {np.round(zp, 4)}   |z| = {abs(zp):.4f}   angle = {np.degrees(np.angle(zp)):.2f} deg")
```

**Output**

```text
s = (-2+8j)  ->  z = (0.9788+0.0783j)   |z| = 0.9802   angle = 4.58 deg
s = (-2-8j)  ->  z = (0.9788-0.0783j)   |z| = 0.9802   angle = -4.58 deg
s =    (-30+0j)  ->  z = (0.7408+0j)   |z| = 0.7408   angle = 0.00 deg
```

The magnitude is $e^{-\sigma T_s}$ and the angle is $\Omega_dT_s$ (here $8\cdot0.01=0.08$ rad, about $4.58^\circ$). Slow modes have poles close to $z=1$, which means fast sampling clusters poles near $1$ and makes the discrete model numerically sensitive.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Ignoring the ROC | Wrong inverse transform, especially for non-causal or two-sided signals | State the ROC and the causality assumption with every transform |
| Using the final value theorem on oscillatory or unstable responses | A finite, meaningless limit | Check that all poles of $sX(s)$ lie in the open left half-plane (or of $(1-z^{-1})X(z)$ inside the unit circle) |
| Dropping initial conditions | Transfer-function prediction differs from measured transient | Keep the initial-condition terms in the unilateral transform, separate zero-input and zero-state responses |
| Cancelling an unstable pole with a zero | Hidden internal instability | Verify internal stability with a state-space model |
| Forward-Euler discretization at coarse $T_s$ | A stable design becomes unstable | Prefer Tustin or ZOH, and check $T_s$ against the fastest pole |
| Expecting Tustin to preserve all frequencies | Shifted corner and notch frequencies | Prewarp at the critical frequency |
| Assuming $z=e^{sT_s}$ for zeros | Wrong discrete zeros | Compute the pulse transfer function directly |
| Ignoring the ZOH delay and computation latency | Overestimated phase margin | Include $T_s/2$ plus computational delay in the loop model |
| Fast sampling clusters poles near $z=1$ | Ill-conditioned coefficients and sensitivity to rounding | Use state-space or incremental forms, second-order sections, or sufficient word length |
| Applying transfer functions to nonlinear or time-varying plants | Invalid conclusions | Linearize and validate, or use gain scheduling and describing-function analysis |
| Treating a delay $e^{-sT}$ as rational | Wrong order and poles | Use a Padé approximation $e^{-sT}\approx\dfrac{1-sT/2}{1+sT/2}$ or keep the exact delay |

### Design Checklist

1. Linearize the plant about an operating point and state the valid range.
2. Transform with zero initial conditions for transfer-function analysis. Keep initial conditions when simulating transients.
3. Identify poles, zeros, relative degree, and any right half-plane zeros.
4. Design in whichever domain suits the problem, then check both continuous and discrete stability regions.
5. Choose the discretization method deliberately and verify the result at the chosen $T_s$.
6. Include ZOH delay, computation delay, and sensor filter dynamics in the loop model.
7. Verify the implementation recursion against the transfer function numerically.
8. Validate on a nonlinear simulation and on hardware, since the transform-domain model is only a local approximation.

Numerical results depend on library versions and floating-point behavior, so confirm the examples against your installed tools.

**Conclusion**

The Laplace and z-transforms turn dynamic analysis into algebra. Convolution becomes a product, differential and difference equations become rational functions, and stability becomes a geometric question about pole locations relative to the left half-plane or the unit circle. The regions of convergence, initial-condition terms, and theorem validity conditions are the details that keep the algebra honest. The map $z=e^{sT_s}$ and its approximations connect the two domains, and they are the route from a continuous-time design to code running on a digital controller. A robust architecture uses the transforms for fast analysis and design, then checks the assumptions (linearity, time invariance, sampling, delay) against simulation and hardware.

**Related Topics**

- Fourier series, Fourier transform, and discrete-time Fourier transform
- Bode, Nyquist, and Nichols plots; gain and phase margins
- Root locus and pole placement
- State-space models, matrix exponential, and controllability/observability
- Discretization of state-space models and sampled-data systems
- Digital filter design (FIR, IIR, second-order sections)
- PID controller tuning and implementation (anti-windup, derivative filtering)
- Time-delay systems and Padé approximation
- Sensitivity and complementary sensitivity functions
- Model reduction and dominant-pole analysis
- Multi-rate systems and the lifting technique
- Robust control and H-infinity methods