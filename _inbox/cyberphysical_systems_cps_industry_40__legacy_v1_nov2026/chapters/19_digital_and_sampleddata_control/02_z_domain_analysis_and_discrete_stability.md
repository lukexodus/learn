## Z Domain Analysis and Discrete Stability


### Overview

The **$z$-domain** is the algebraic framework for analyzing discrete-time linear systems, in the same way the Laplace $s$-domain serves continuous-time systems. Difference equations become polynomial (rational) equations in the complex variable $z$, so convolution turns into multiplication, system poles and zeros become geometric objects in the complex plane, and stability reduces to a question of whether poles lie inside the **unit circle**.

In Cyber-Physical Systems (CPS) and Industry 4.0, every digital controller, state estimator, and digital filter running on a PLC, microcontroller, or edge node is a discrete-time system. $z$-domain analysis is the basis for:

- Verifying that a sampled-data control loop is stable before deployment.
- Predicting transient response (overshoot, settling time) from pole locations.
- Computing steady-state error and system type for digital loops.
- Designing and analyzing digital filters and compensators.
- Assessing how sampling period, computational delay, and quantization affect stability margins.

### Prerequisite Refresher: Discrete-Time Systems and Difference Equations

A **linear time-invariant (LTI) discrete-time system** relates an input sequence $u[k]$ to an output sequence $y[k]$ through a linear constant-coefficient **difference equation**:

$$y[k]+a_1y[k-1]+\dots+a_ny[k-n]=b_0u[k]+b_1u[k-1]+\dots+b_mu[k-m]$$

The **impulse response** $h[k]$ is the output for the unit impulse $\delta[k]$, and the output for any input is the **convolution sum**

$$y[k]=\sum_{i=0}^{\infty}h[i]\,u[k-i]$$

The same system can be expressed in state-space form:

$$x[k+1]=Ax[k]+Bu[k],\qquad y[k]=Cx[k]+Du[k]$$

### The $z$-Transform

#### Definition

The **(unilateral) $z$-transform** of a causal sequence $x[k]$, $k\ge0$, is

$$X(z)=\mathcal{Z}\{x[k]\}=\sum_{k=0}^{\infty}x[k]z^{-k}$$

where $z$ is a complex variable. The series converges in a **region of convergence (ROC)**, which for causal sequences is the exterior of a circle, $\lvert z\rvert>R$.

#### Common Transform Pairs

| Sequence $x[k]$ ($k\ge0$) | $X(z)$ | ROC |
| --- | --- | --- |
| $\delta[k]$ | $1$ | all $z$ |
| $1$ (unit step) | $\dfrac{z}{z-1}$ | $\lvert z\rvert>1$ |
| $a^k$ | $\dfrac{z}{z-a}$ | $\lvert z\rvert>\lvert a\rvert$ |
| $k$ (ramp) | $\dfrac{z}{(z-1)^2}$ | $\lvert z\rvert>1$ |
| $ka^k$ | $\dfrac{az}{(z-a)^2}$ | $\lvert z\rvert>\lvert a\rvert$ |
| $\sin(\omega_0k)$ | $\dfrac{z\sin\omega_0}{z^2-2z\cos\omega_0+1}$ | $\lvert z\rvert>1$ |
| $\cos(\omega_0k)$ | $\dfrac{z(z-\cos\omega_0)}{z^2-2z\cos\omega_0+1}$ | $\lvert z\rvert>1$ |
| $r^k\cos(\omega_0k)$ | $\dfrac{z(z-r\cos\omega_0)}{z^2-2rz\cos\omega_0+r^2}$ | $\lvert z\rvert>r$ |

#### Key Properties

| Property | Statement |
| --- | --- |
| Linearity | $\mathcal{Z}\{\alpha x_1+\beta x_2\}=\alpha X_1+\beta X_2$ |
| Time delay | $\mathcal{Z}\{x[k-d]\}=z^{-d}X(z)$ (for causal $x$ with zero initial conditions) |
| Time advance | $\mathcal{Z}\{x[k+1]\}=zX(z)-zx[0]$ |
| Convolution | $\mathcal{Z}\{x*h\}=X(z)H(z)$ |
| Scaling in $z$ | $\mathcal{Z}\{a^kx[k]\}=X(z/a)$ |
| Differentiation in $z$ | $\mathcal{Z}\{kx[k]\}=-z\dfrac{dX}{dz}$ |
| Initial value theorem | $x[0]=\lim_{z\to\infty}X(z)$ |
| Final value theorem | $\lim_{k\to\infty}x[k]=\lim_{z\to1}(z-1)X(z)$, valid only if $(z-1)X(z)$ has all poles strictly inside the unit circle |

**Key Points**

- The unit delay $z^{-1}$ is the fundamental building block of discrete-time implementation: a block diagram of a difference equation is built from delays, gains, and summers.
- The final value theorem must be applied only after verifying stability. Applying it to a sequence that oscillates or diverges gives meaningless results.

#### Inverse $z$-Transform

Three standard methods:

1. **Partial fraction expansion** of $X(z)/z$, then use table pairs. This is the most common analytic method.
2. **Power series (long division):** divide numerator by denominator to obtain coefficients $x[0],x[1],\dots$ directly. This is the method behind recursive computation of the response.
3. **Residue / inversion integral:** $x[k]=\frac{1}{2\pi j}\oint X(z)z^{k-1}\,dz$.

**Example**

Find the step response of $G(z)=\dfrac{0.3935}{z-0.6065}$.

The step input has $U(z)=\dfrac{z}{z-1}$, so

$$Y(z)=\frac{0.3935\,z}{(z-1)(z-0.6065)}$$

Dividing by $z$ and expanding:

$$\frac{Y(z)}{z}=\frac{0.3935}{(z-1)(z-0.6065)}=\frac{1}{z-1}-\frac{1}{z-0.6065}$$

Hence $Y(z)=\dfrac{z}{z-1}-\dfrac{z}{z-0.6065}$ and

$$y[k]=1-0.6065^k,\qquad k\ge0$$

The response converges to $1$ with the discrete time constant determined by the pole at $0.6065$.

### Pulse Transfer Function

For zero initial conditions, applying the $z$-transform to the difference equation gives the **pulse transfer function**

$$G(z)=\frac{Y(z)}{U(z)}=\frac{b_0+b_1z^{-1}+\dots+b_mz^{-m}}{1+a_1z^{-1}+\dots+a_nz^{-n}}=\frac{B(z)}{A(z)}$$

$G(z)$ is the $z$-transform of the impulse response $h[k]$. Equivalent relations:

- **From state space:** $G(z)=C(zI-A)^{-1}B+D$.
- **Poles:** roots of the denominator $A(z)$, which for a minimal realization equal the eigenvalues of the state matrix $A$.
- **Zeros:** roots of the numerator $B(z)$.
- **Causality:** $G(z)$ is causal (physically realizable) when the degree of the numerator does not exceed that of the denominator (when expressed in positive powers of $z$). The **relative degree** equals the number of pure sample delays between input and output.

#### Interconnections

| Configuration | Result |
| --- | --- |
| Series | $G_1(z)G_2(z)$ |
| Parallel | $G_1(z)+G_2(z)$ |
| Negative feedback $G(z)$, $H(z)$ | $\dfrac{G(z)}{1+G(z)H(z)}$ |

A caution for sampled-data loops: transfer functions of continuous blocks separated by samplers cannot simply be multiplied in $s$ and then sampled. Sampling must be applied to the product of the transfer functions that are *not* separated by a sampler, which is why $\mathcal{Z}\{G_1G_2\}\ne\mathcal{Z}\{G_1\}\mathcal{Z}\{G_2\}$ in general.

### Poles, Zeros, and the Mapping $z=e^{sT_s}$

A continuous pole $s=\sigma+j\omega$ maps to

$$z=e^{sT_s}=e^{\sigma T_s}\,e^{j\omega T_s}$$

with magnitude $\lvert z\rvert=e^{\sigma T_s}$ and angle $\angle z=\omega T_s$. This yields a geometric dictionary between $s$-plane and $z$-plane features:

| $s$-plane feature | $z$-plane image |
| --- | --- |
| Left half-plane ($\sigma<0$) | Inside the unit circle |
| Imaginary axis ($\sigma=0$) | Unit circle |
| Right half-plane ($\sigma>0$) | Outside the unit circle |
| Vertical line $\sigma=$ const | Circle of radius $e^{\sigma T_s}$ |
| Horizontal line $\omega=$ const | Ray at angle $\omega T_s$ |
| Constant damping ratio $\zeta$ | Logarithmic spiral |
| Primary strip $\lvert\omega\rvert<\pi/T_s$ | Whole $z$-plane (one-to-one) |
| $\omega=\pm\pi/T_s$ | Negative real axis |

**Pole location and time response.** A pole at $z=re^{\pm j\theta}$ contributes a term proportional to $r^k\cos(\theta k+\phi)$:

- **Radius $r$** sets decay: smaller $r$ means faster decay. A pole at the origin gives a finite-time (dead-beat) response.
- **Angle $\theta$** sets oscillation frequency in rad/sample: $\omega=\theta/T_s$ rad/s.
- **Positive real pole** ($0<z<1$): monotonic decay.
- **Negative real pole** ($-1<z<0$): alternating-sign (oscillating at the Nyquist rate) decay, often called "ringing", which usually indicates poor design in a control loop.
- **Complex pair near the unit circle:** lightly damped oscillation.

**Specifications from pole locations.** For a dominant complex pair $z=re^{\pm j\theta}$ obtained by sampling a second-order continuous pair with damping $\zeta$ and natural frequency $\omega_n$:

$$r=e^{-\zeta\omega_nT_s},\qquad\theta=\omega_nT_s\sqrt{1-\zeta^2}$$

so that

$$\zeta=\frac{-\ln r}{\sqrt{\ln^2r+\theta^2}},\qquad\omega_n=\frac{\sqrt{\ln^2r+\theta^2}}{T_s}$$

A common estimate for the 2% settling time is $t_s\approx4/(\zeta\omega_n)=-4T_s/\ln r$ (the equivalent of $4/\sigma$ in continuous time).

**Example**

A discrete pole pair at $z=0.8\pm j0.4$ with $T_s=0.1\ \text{s}$:

- $r=\sqrt{0.64+0.16}=0.8944$, $\ln r=-0.1116$
- $\theta=\arctan(0.4/0.8)=0.4636\ \text{rad}$
- $\sqrt{\ln^2r+\theta^2}=\sqrt{0.01246+0.21493}=0.4768$
- $\zeta=0.1116/0.4768=0.234$, $\omega_n=0.4768/0.1=4.77\ \text{rad/s}$
- $t_s\approx-4(0.1)/(-0.1116)=3.58\ \text{s}$

The response is therefore lightly damped ($\zeta\approx0.23$), which would show roughly 47% overshoot for a pure second-order system. Since this applies the standard second-order formulas, real systems with zeros will differ.

### Stability of Discrete-Time Systems

#### Definitions

For an LTI discrete-time system:

- **BIBO stable:** every bounded input produces a bounded output. Equivalent to $\sum_{k=0}^{\infty}\lvert h[k]\rvert<\infty$ (absolutely summable impulse response).
- **Asymptotically (internally) stable:** the zero-input state $x[k]=A^kx[0]\to0$ for every $x[0]$.
- **Marginally stable:** the zero-input state stays bounded but does not decay to zero for all initial conditions.

**Fundamental stability criterion.** A discrete LTI system is asymptotically stable if and only if all eigenvalues of $A$ (all poles of a minimal realization) satisfy

$$\lvert z_i\rvert<1$$

A matrix with this property is called **Schur stable**. For BIBO stability of $G(z)$, all poles of $G(z)$ must lie strictly inside the unit circle. A system can be BIBO stable yet internally unstable if an unstable mode is uncontrollable or unobservable (a hidden mode cancelled in the transfer function), which is why internal stability is the stronger and preferred criterion.

**Marginal cases.** Poles on the unit circle:

- Simple (non-repeated) poles at $\lvert z\rvert=1$ give bounded, non-decaying responses (marginal stability), e.g., a pole at $z=1$ for a discrete integrator, or $z=\pm j$ for a pure oscillation.
- Repeated poles on the unit circle produce responses that grow polynomially (e.g., $k$), which are unstable.
- A marginally stable system is not BIBO stable. A discrete integrator driven by a constant input grows without bound.

#### Why the Unit Circle

The zero-input response of a mode with pole $z_i$ is proportional to $z_i^k$. If $\lvert z_i\rvert<1$ this decays geometrically, if $\lvert z_i\rvert=1$ it neither decays nor grows, and if $\lvert z_i\rvert>1$ it grows geometrically. The unit circle is therefore the discrete-time counterpart of the imaginary axis.

```mermaid
flowchart TD
    A["Discrete LTI system"] --> B["Find poles: roots of A(z) or eigenvalues of A"]
    B --> C{"All |z_i| < 1?"}
    C -- "Yes" --> D["Asymptotically stable"]
    C -- "No" --> E{"Any |z_i| > 1?"}
    E -- "Yes" --> F["Unstable"]
    E -- "No: poles on unit circle" --> G{"All unit-circle poles simple?"}
    G -- "Yes" --> H["Marginally stable, not BIBO"]
    G -- "No" --> F
```

### Algebraic Stability Tests

Computing roots is easy numerically, but tests that need no root-finding are valuable for symbolic analysis, parametric design (for example, finding the range of gain $K$), and quick hand checks.

#### The Jury Stability Test

For the characteristic polynomial

$$P(z)=a_nz^n+a_{n-1}z^{n-1}+\dots+a_1z+a_0,\qquad a_n>0$$

all roots lie strictly inside the unit circle if and only if the following hold.

**Necessary conditions:**

1. $P(1)>0$
2. $(-1)^nP(-1)>0$
3. $\lvert a_0\rvert<a_n$

**Jury table:** Construct rows from the coefficients. Row 1 is $a_0,a_1,\dots,a_n$, and row 2 is the same list reversed. Each subsequent pair of rows is produced by the $2\times2$ determinant reduction

$$b_i=\begin{vmatrix}a_0&a_{n-i}\\a_n&a_i\end{vmatrix},\qquad i=0,\dots,n-1$$

followed by the reversed row, and so on, until only three entries remain. The table has $2n-3$ rows. The additional necessary and sufficient conditions are

$$\lvert b_0\rvert>\lvert b_{n-1}\rvert,\quad\lvert c_0\rvert>\lvert c_{n-2}\rvert,\quad\dots$$

for each reduced row (the first coefficient's magnitude must exceed the magnitude of the last).

**Second-order special case.** For $P(z)=z^2+a_1z+a_0$, the Jury conditions reduce to the **stability triangle**:

$$\lvert a_0\rvert<1,\qquad 1+a_1+a_0>0,\qquad 1-a_1+a_0>0$$

The region of $(a_1,a_0)$ satisfying these is a triangle with vertices at $(-2,1)$, $(2,1)$, and $(0,-1)$.

**Example (range of gain)**

A plant $G(z)=\dfrac{K(z+0.5)}{(z-1)(z-0.5)}$ under unity negative feedback has characteristic equation $1+G(z)=0$:

$$(z-1)(z-0.5)+K(z+0.5)=z^2+(K-1.5)z+(0.5+0.5K)=0$$

So $a_1=K-1.5$ and $a_0=0.5+0.5K$.

- $\lvert a_0\rvert<1\Rightarrow-3<K<1$
- $1+a_1+a_0=1+K-1.5+0.5+0.5K=1.5K>0\Rightarrow K>0$
- $1-a_1+a_0=1-K+1.5+0.5+0.5K=3-0.5K>0\Rightarrow K<6$

Combining the three conditions: $0<K<1$. The upper limit $K=1$ comes from the $\lvert a_0\rvert<1$ condition, where the roots reach the unit circle as a complex pair. A direct check at $K=1$ gives $z^2-0.5z+1=0$, with roots of magnitude $1$, which confirms the boundary.

#### The Bilinear Transform and the Routh-Hurwitz Test

The substitution

$$z=\frac{1+w}{1-w}\quad\left(\text{equivalently }w=\frac{z-1}{z+1}\right)$$

maps the interior of the unit circle to the left half of the $w$-plane. Substituting into $P(z)$ and multiplying out the denominators gives a polynomial in $w$ to which the standard **Routh-Hurwitz** array applies: stable if and only if there are no sign changes in the first column. This lets continuous-time analysis tools be reused. The $w$-plane is only a stability-analysis device. Frequencies in the $w$-plane are warped relative to true frequency, so it is not a substitute for a physical frequency axis.

#### Schur-Cohn and Lyapunov Criteria

- The **Schur-Cohn** test is the algorithmic basis of the Jury test and recursively checks reflection coefficients, which must have magnitude less than one. The same recursion appears in lattice filters.
- **Lyapunov test:** $x[k+1]=Ax[k]$ is asymptotically stable if and only if for every $Q\succ0$ the **discrete Lyapunov (Stein) equation**

$$A^\top PA-P=-Q$$

has a unique solution $P\succ0$. The function $V(x)=x^\top Px$ then decreases along trajectories, since $V(x[k+1])-V(x[k])=-x[k]^\top Qx[k]<0$.

**Example**

For $A=\begin{bmatrix}0.5&0.2\\0&0.8\end{bmatrix}$, the eigenvalues are $0.5$ and $0.8$, both inside the unit circle, so $A$ is Schur stable. With $Q=I$ the Stein equation can be solved numerically:

```python
import numpy as np
from scipy.linalg import solve_discrete_lyapunov

A = np.array([[0.5, 0.2],
              [0.0, 0.8]])
Q = np.eye(2)

# SciPy solves  a X a^H - X + q = 0, which matches A^T P A - P = -Q for a = A^T
P = solve_discrete_lyapunov(A.T, Q)
print("P =\n", P)
print("eig(P) =", np.linalg.eigvalsh(P))      # all positive  ->  Schur stable
print("spectral radius =", max(abs(np.linalg.eigvals(A))))
```

**Output**

All eigenvalues of $P$ are positive and the spectral radius is $0.8<1$, which confirms stability. The exact entries of $P$ depend on $Q$ and are not reproduced here.

### Root Locus and Nyquist Analysis in the $z$-Plane

#### Root Locus

The root locus rules are identical to those in continuous time because they depend only on the algebra of $1+KL(z)=0$. The only change is the **stability boundary**: branches are acceptable only inside the unit circle, and the critical gain is found where a branch crosses $\lvert z\rvert=1$. Consequences:

- Raising the loop gain eventually destabilizes most sampled-data loops because sampling zeros and the delay pull branches toward the unit circle. A continuous plant that is stable for all gains can become unstable above a finite gain once it is sampled.
- Branches that end at zeros at $z=-1$ (from sampling zeros) are a warning sign of high-frequency ringing at large gain.
- Locations of poles for target damping and settling time are read directly from the $z$-plane damping curves and constant-radius circles.

#### Nyquist Criterion

The discrete Nyquist criterion applies the argument principle to the unit circle contour. For a loop transfer function $L(z)$ with $P$ poles outside the unit circle, the closed loop is stable if and only if the plot of $L(e^{j\omega T_s})$, $0\le\omega\le\pi/T_s$ (and its mirror image), encircles $-1$ exactly $P$ times counterclockwise. The frequency range is **finite** because $L(e^{j\omega T_s})$ is periodic in $\omega$ with period $\omega_s$. This bounded range makes the discrete Nyquist plot a closed curve without an infinite semicircle. Gain and phase margins are read exactly as in continuous time.

### Frequency Response of Discrete Systems

Setting $z=e^{j\Omega}$ with $\Omega=\omega T_s$ (normalized frequency in rad/sample) gives the **discrete-time Fourier transform (DTFT)** of the impulse response:

$$G(e^{j\Omega})=\sum_{k=0}^{\infty}h[k]e^{-j\Omega k}$$

- $G(e^{j\Omega})$ is **periodic** with period $2\pi$ in $\Omega$ and, for real systems, conjugate-symmetric, so only $0\le\Omega\le\pi$ is unique ($\omega$ from $0$ to the Nyquist frequency).
- The frequency response exists (is a valid steady-state sinusoidal gain) only if the system is stable.
- **Geometric interpretation:** $\lvert G(e^{j\Omega})\rvert$ is the product of the distances from the point $e^{j\Omega}$ on the unit circle to each zero, divided by the product of the distances to each pole (times the gain). A pole close to the unit circle at angle $\Omega_0$ creates a resonance peak near $\Omega_0$, and a zero on the unit circle at $\Omega_0$ creates a perfect null there.

**Example**

For $G(z)=\dfrac{z+1}{z-0.5}$ (a low-pass shape): at $\Omega=0$ ($z=1$), $\lvert G\rvert=2/0.5=4$. At $\Omega=\pi$ ($z=-1$), the zero at $z=-1$ makes $\lvert G\rvert=0$. The zero at the Nyquist point therefore forces the gain to zero at the highest representable frequency.

```python
import numpy as np
from scipy import signal

Ts = 0.1
num, den = [1.0, 1.0], [1.0, -0.5]
w, H = signal.freqz(num, den, worN=512)       # w in rad/sample, 0..pi
f_hz = w / (2 * np.pi * Ts)                   # convert to Hz
print("DC gain:", abs(H[0]))                  # 4.0
print("Gain at Nyquist:", abs(H[-1]))         # near 0
```

**Output**

The DC gain is $4$ and the gain at the last frequency point (approximately Nyquist) is nearly $0$, matching the geometric argument. The value at the very last grid point is only approximately zero because `freqz` excludes exactly $\pi$ unless the `whole` option or an endpoint setting is used, and the exact numerical printout may differ slightly.

### Steady-State Error and System Type

For a unity-feedback loop with open-loop transfer function $L(z)$ and error $E(z)=R(z)/(1+L(z))$, the final value theorem (valid if the closed loop is stable) gives the steady-state error. The **system type** is the number of poles of $L(z)$ at $z=1$ (discrete integrators).

| Input | Error constant | Steady-state error $e_{ss}$ |
| --- | --- | --- |
| Unit step | $K_p=\lim_{z\to1}L(z)$ | $\dfrac{1}{1+K_p}$ |
| Unit ramp | $K_v=\lim_{z\to1}\dfrac{(z-1)L(z)}{T_s}$ | $\dfrac{1}{K_v}$ |
| Unit parabola | $K_a=\lim_{z\to1}\dfrac{(z-1)^2L(z)}{T_s^2}$ | $\dfrac{1}{K_a}$ |

- Type 0: finite $e_{ss}$ for steps, infinite for ramps.
- Type 1: zero $e_{ss}$ for steps, finite for ramps.
- Type 2: zero for steps and ramps, finite for parabolas.

**Example**

For $L(z)=\dfrac{0.2(z+0.8)}{(z-1)(z-0.6)}$ with $T_s=0.1\ \text{s}$:

- A single pole at $z=1$, so Type 1: $K_p=\infty$ and the step error is zero.
- $K_v=\lim_{z\to1}\dfrac{(z-1)L(z)}{T_s}=\dfrac{0.2(1.8)}{(0.4)(0.1)}=9$, so the ramp error is $1/9\approx0.111$.

This holds only after verifying that the closed loop is stable. For this example, the characteristic polynomial is $(z-1)(z-0.6)+0.2(z+0.8)=z^2-1.4z+0.76$, with $a_0=0.76<1$, $1+a_1+a_0=0.36>0$, and $1-a_1+a_0=3.16>0$, so the stability triangle conditions hold.

### Delays, Sampling, and Stability Margins

**Computational and transport delay.** A pure delay of $d$ samples multiplies the loop by $z^{-d}$. Its magnitude is $1$ on the unit circle and it contributes phase $-d\Omega$. The **phase margin** therefore shrinks by $d\,\Omega_c$ radians at the gain-crossover frequency $\Omega_c$, and each added sample of delay introduces $d$ extra poles at the origin that bend root-locus branches outward. Control loops that are stable with no delay can become unstable with one extra sample of computation delay if the crossover frequency is a sizable fraction of the Nyquist frequency.

**Sampling-rate effects.** As $T_s$ is reduced for a fixed continuous plant, discrete poles migrate toward $z=1$. A pole at $z=e^{-aT_s}$ approaches $1$ as $T_s\to0$, so very small sampling periods compress all poles into a small neighborhood of $z=1$. This makes the coefficients of the characteristic polynomial nearly equal to those of $(z-1)^n$, and the system becomes numerically sensitive. This is a real concern for fixed-point and single-precision implementations.

**Sampling zeros.** Sampling a plant with relative degree $\ge2$ introduces zeros with no continuous-time counterpart (see Related Topics). For small $T_s$ these can lie outside the unit circle even when the continuous plant is minimum phase, which limits attainable performance.

### Computational Tools

```python
import numpy as np
from scipy import signal

# 1. Stability by poles
den = [1.0, -1.4, 0.76]                         # closed-loop char. poly from the example
poles = np.roots(den)
print("poles:", poles, " |poles|:", np.abs(poles))
print("Stable:", np.all(np.abs(poles) < 1))

# 2. Step response of a discrete system
sys_d = signal.dlti([0.3935], [1.0, -0.6065], dt=0.1)
t, y = signal.dstep(sys_d, n=30)
print("Final value ~", np.squeeze(y)[-1])       # approaches 1

# 3. Jury-style quick check for a second-order polynomial z^2 + a1 z + a0
def stable_second_order(a1, a0):
    return abs(a0) < 1 and (1 + a1 + a0) > 0 and (1 - a1 + a0) > 0

print("Triangle test:", stable_second_order(-1.4, 0.76))
```

**Output**

The poles of $z^2-1.4z+0.76$ are $0.7\pm j0.5177$, with magnitude $\sqrt{0.76}\approx0.872$, so the system is stable and the triangle test returns `True`. The step response final value approaches $1$ for the first-order discrete system, whose DC gain is $0.3935/(1-0.6065)=1$.

### Diagram: Pole Location and Response Character

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 360" width="560" height="360" role="img">
<rect x="0" y="0" width="560" height="360" fill="#ffffff" />
<text x="280" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Unit Circle Stability Regions (svg_diagram)</text>
<line x1="40" y1="190" x2="520" y2="190" stroke="#333333" stroke-width="1.5" />
<line x1="280" y1="50" x2="280" y2="340" stroke="#333333" stroke-width="1.5" />
<circle cx="280" cy="190" r="120" fill="#e9f5e9" stroke="#2c7a2c" stroke-width="3" />
<text x="280" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111" dy="-8">Stable region</text>
<text x="280" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" dy="10">|z| &lt; 1</text>
<text x="440" y="120" font-family="sans-serif" font-size="13" fill="#c0392b">Unstable: |z| &gt; 1</text>
<circle cx="340" cy="190" r="4" fill="#111111" />
<text x="346" y="182" font-family="sans-serif" font-size="11" fill="#111111">slow decay</text>
<circle cx="240" cy="190" r="4" fill="#111111" />
<text x="170" y="182" font-family="sans-serif" font-size="11" fill="#111111">ringing</text>
<circle cx="318" cy="140" r="4" fill="#111111" />
<circle cx="318" cy="240" r="4" fill="#111111" />
<text x="326" y="136" font-family="sans-serif" font-size="11" fill="#111111">oscillatory decay</text>
<circle cx="280" cy="190" r="3" fill="#111111" />
<text x="286" y="212" font-family="sans-serif" font-size="11" fill="#111111">dead-beat (z = 0)</text>
<circle cx="400" cy="190" r="4" fill="#c0392b" />
<text x="404" y="208" font-family="sans-serif" font-size="11" fill="#c0392b">z = 1 (integrator, marginal)</text>
<text x="400" y="330" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Re(z)</text>
<text x="292" y="62" font-family="sans-serif" font-size="11" fill="#111111">Im(z)</text>
</svg>

### Common Pitfalls

- **Declaring stability from the $s$-plane picture** of the original continuous design. The sampled loop has delay and sampling zeros that can destabilize it even when the continuous loop is robustly stable.
- **Treating the unit circle as the imaginary axis** and forgetting that smaller $\lvert z\rvert$ means faster decay. A pole at $0.99$ is stable but extremely slow.
- **Misapplying the final value theorem** to a system with poles on or outside the unit circle.
- **Forgetting hidden unstable modes** cancelled in the transfer function (pole-zero cancellation outside the unit circle), which are invisible to BIBO analysis but unstable internally.
- **Ignoring negative real poles**, which pass the stability test but give alternating-sign ringing in the control signal.
- **Using the $w$-plane frequency axis** as if it were physical frequency, when it is warped.
- **Multiplying sampled transfer functions** of blocks that are not separated by samplers.
- **Neglecting one-sample computation delay** in the loop model, which overstates phase margin.
- **Assuming a stable design survives quantization.** Poles near the unit circle (or very close to $z=1$ at fast sampling) are sensitive to coefficient rounding, so implement high-order filters as cascaded second-order sections.
- **Confusing marginal stability with acceptable behavior.** A discrete integrator under constant input drifts without bound.

**Conclusion**

$z$-domain analysis translates difference equations and sampled-data loops into algebra in a complex variable, where poles, zeros, and frequency response have precise geometric meaning relative to the unit circle. Asymptotic stability holds exactly when every pole lies strictly inside the unit circle, and algebraic tools (Jury test, the stability triangle, the bilinear map to Routh-Hurwitz, and Lyapunov/Stein equations) allow stability and parametric gain ranges to be determined without computing roots. Pole radius and angle give decay rate, damping, and oscillation frequency, and the discrete root locus, Nyquist plot, and error constants carry over from continuous theory with the unit circle as the boundary. In CPS and Industry 4.0 practice, the analysis must include the effects that sampling introduces: computation delay, sampling zeros, and numerical sensitivity of poles near $z=1$, because they determine whether a design that works on paper remains stable on real embedded hardware.

**Related Topics**

- Discretization methods: ZOH, Tustin, and matched pole-zero
- Sampling zeros and the Euler-Frobenius polynomials
- Jury and Schur-Cohn tests in depth
- Discrete Lyapunov theory and Stein equations
- Dead-beat control and finite-settling-time design
- Discrete root locus design and pole placement
- Digital filter structures: direct form, cascade biquads, lattice
- Fixed-point quantization and limit cycles
- Computational delay compensation (Smith predictor, state prediction)
- Multirate systems and lifting
- Discrete-time Nyquist and sensitivity-based robustness margins