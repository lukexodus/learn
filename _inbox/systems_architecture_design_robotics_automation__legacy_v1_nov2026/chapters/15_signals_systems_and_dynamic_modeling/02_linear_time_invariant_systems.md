## Linear Time Invariant Systems


### Overview

A **system** maps an input signal to an output signal. A **Linear Time-Invariant (LTI) system** obeys two rules: superposition holds (linearity), and delaying the input only delays the output by the same amount (time invariance). These two rules make a large part of engineering analysis tractable. The entire input-output behavior collapses into a single function, the **impulse response**. Output computation becomes **convolution**. Sinusoids pass through unchanged in shape and frequency, scaled and phase-shifted. Differential equations become algebra in the Laplace or z domain.

Robots and automated machines are nonlinear, but their subsystems are frequently well approximated as LTI near an operating point. Current loops, velocity loops, sensor filters, structural resonances, and compensators (PID, lead-lag, notch filters) are all commonly modeled and designed as LTI systems. Much of systems architecture and control design rests on identifying when the LTI model is valid, working with it, and verifying its limits.

**Key Points**

- LTI means **linear** (superposition) plus **time-invariant** (shift-commuting). Both must hold.
- An LTI system is completely characterized by its impulse response $h(t)$ or $h[n]$. The output is the convolution $y=x*h$.
- Complex exponentials are **eigenfunctions** of LTI systems. This is the basis of frequency response, transfer functions, and Bode analysis.
- An LTI system never creates new frequencies. Harmonics at the output of a sinusoid-driven system indicate nonlinearity or time variation.
- Equivalent representations include differential or difference equations, impulse response, transfer function, frequency response, and state space. Each suits different tasks.
- Stability is read from pole locations: left half-plane for continuous time, inside the unit circle for discrete time.
- A linearized robot model is an LTI model of **deviations** about an operating point. It is only locally valid, and the same plant can yield stable or unstable models at different operating points.
- Pure time delay is LTI but is not a rational transfer function. Integrators and differentiators are LTI but not BIBO stable.

### Formal Definitions

Let $S\{\cdot\}$ denote a system that maps input $x$ to output $y=S\{x\}$.

**Linearity** (additivity plus homogeneity): for all signals $x_1,x_2$ and scalars $a,b$,

$$S\{a\,x_1+b\,x_2\}=a\,S\{x_1\}+b\,S\{x_2\}$$

**Time invariance**: if $y(t)=S\{x(t)\}$, then for every delay $t_0$,

$$S\{x(t-t_0)\}=y(t-t_0)$$

In discrete time the same statement holds for integer shifts: $S\{x[n-n_0]\}=y[n-n_0]$.

Other properties that frequently accompany LTI analysis:

| Property | Continuous time | Discrete time |
| --- | --- | --- |
| Memoryless | $y(t)$ depends only on $x(t)$ | $y[n]$ depends only on $x[n]$ |
| Causal | $y(t)$ depends only on $x(\tau),\ \tau\le t$ | $y[n]$ depends only on $x[k],\ k\le n$ |
| BIBO stable | bounded input gives bounded output | bounded input gives bounded output |
| Invertible | distinct inputs give distinct outputs | distinct inputs give distinct outputs |

**Initial conditions.** The definitions above apply to the input-output map with the system initially at rest (zero state). With a nonzero initial state, the total response splits into a **zero-state response** (linear in the input) and a **zero-input response** (linear in the initial state). The combination is linear in the pair (initial state, input) but not in the input alone. Transfer-function analysis assumes zero initial conditions.

### Testing Linearity and Time Invariance

| System | Linear | Time-invariant | Comment |
| --- | --- | --- | --- |
| $y=3x$ | Yes | Yes | Static gain |
| $y(t)=x(t-\tau)$ | Yes | Yes | Pure delay |
| $y=x^2$ | No | Yes | Squaring law, for example power computation |
| $y(t)=t\,x(t)$ | Yes | No | Time-varying gain |
| $y=x+c$, $c\ne0$ | No | Yes | Affine (offset). Only the increment is linear |
| $y=\mathrm{sat}(x)$ | No | Yes | Actuator saturation |
| $y(t)=x(2t)$ | Yes | No | Time scaling |
| $y(t)=x(-t)$ | Yes | No | Time reversal (also non-causal) |
| $y=\dot x$ | Yes | Yes | Differentiator (not BIBO stable) |
| $y=\int_{-\infty}^{t}x(\tau)d\tau$ | Yes | Yes | Integrator (not BIBO stable) |
| Coulomb friction $\tau=-F_c\,\mathrm{sgn}(\omega)$ | No | Yes | Also causes harmonics and stick-slip |
| Manipulator dynamics $M(q)\ddot q+\dots$ | No | Configuration-dependent | Linear only after linearization or compensation |

**Diagnostic tests in practice:**

1. **Superposition test:** apply $x_1$, $x_2$, and $a x_1+b x_2$ and compare outputs.
2. **Shift test:** apply $x$ and a delayed copy. The outputs should be delayed copies of each other.
3. **Frequency test:** apply a pure sinusoid. A linear time-invariant system returns the same frequency, with only amplitude and phase changed. Harmonics or subharmonics reveal nonlinearity, and sidebands reveal time variation.
4. **Amplitude test:** scale the input amplitude. The normalized output should not change for a linear system. Gain that changes with amplitude points to saturation, friction, or backlash.

### Impulse Response and Convolution

The **impulse response** $h$ is the output when the input is a unit impulse: $h(t)=S\{\delta(t)\}$ in continuous time and $h[n]=S\{\delta[n]\}$ in discrete time, for a system initially at rest.

**Derivation (discrete time).** Any sequence decomposes into shifted impulses:

$$x[n]=\sum_{k=-\infty}^{\infty}x[k]\,\delta[n-k]$$

By linearity, the output is a weighted sum of the responses to each impulse. By time invariance, the response to $\delta[n-k]$ is $h[n-k]$. Therefore

$$y[n]=\sum_{k=-\infty}^{\infty}x[k]\,h[n-k]=(x*h)[n]$$

The continuous-time counterpart follows from the sifting property of the impulse $\delta(t)$ (a generalized function with unit area):

$$y(t)=\int_{-\infty}^{\infty}x(\tau)\,h(t-\tau)\,d\tau=(x*h)(t)$$

Exchanging the linear operator with the integral requires mild continuity assumptions, which are standard and satisfied by physical systems.

**Convolution algebra:**

$$x*h=h*x,\qquad (x*h_1)*h_2=x*(h_1*h_2),\qquad x*(h_1+h_2)=x*h_1+x*h_2$$

**Property checks from $h$:**

| Property | Continuous time | Discrete time |
| --- | --- | --- |
| Causal | $h(t)=0$ for $t<0$ | $h[n]=0$ for $n<0$ |
| Memoryless | $h(t)=K\delta(t)$ | $h[n]=K\delta[n]$ |
| BIBO stable | $\int_{-\infty}^{\infty}\lvert h(t)\rvert\,dt<\infty$ | $\sum_{n}\lvert h[n]\rvert<\infty$ |

For a causal system, convolution simplifies to $y(t)=\int_{-\infty}^{t}x(\tau)h(t-\tau)d\tau$ and $y[n]=\sum_{k=-\infty}^{n}x[k]h[n-k]$.

The **step response** is the running integral (or sum) of the impulse response:

$$s(t)=\int_{-\infty}^{t}h(\tau)\,d\tau,\qquad s[n]=\sum_{k=-\infty}^{n}h[k]$$

### Eigenfunctions and Frequency Response

If the input is a complex exponential $x(t)=e^{st}$, the output of a stable LTI system is the same exponential multiplied by a complex constant:

$$y(t)=\int h(\tau)e^{s(t-\tau)}d\tau=H(s)\,e^{st},\qquad H(s)=\int_{-\infty}^{\infty}h(\tau)e^{-s\tau}d\tau$$

$H(s)$ is the **Laplace transform** of $h$, where $s=\sigma+j\Omega$. In discrete time, $x[n]=z^n$ gives $y[n]=H(z)z^n$ with

$$H(z)=\sum_{k=-\infty}^{\infty}h[k]\,z^{-k}$$

the **z-transform** of $h$. Convolution in time becomes multiplication in the transform domain:

$$Y(s)=H(s)X(s),\qquad Y(z)=H(z)X(z)$$

The **frequency response** is $H$ evaluated on the imaginary axis (continuous time) or the unit circle (discrete time):

$$H(j\Omega),\qquad H(e^{j\omega})=\sum_{n}h[n]e^{-j\omega n}$$

The discrete-time frequency response is periodic in $\omega$ with period $2\pi$. For a stable system driven by $x(t)=A\cos(\Omega t+\theta)$, the steady-state output is

$$y_{ss}(t)=A\,\lvert H(j\Omega)\rvert\cos\!\big(\Omega t+\theta+\angle H(j\Omega)\big)$$

This is the basis of Bode plots, bandwidth specifications, and frequency-sweep identification.

### System Representations

| Representation | Continuous time | Discrete time | Typically used for |
| --- | --- | --- | --- |
| Differential / difference equation | $\sum_k a_k y^{(k)}=\sum_k b_k x^{(k)}$ | $\sum_k a_k y[n-k]=\sum_k b_k x[n-k]$ | Physical modeling, real-time implementation |
| Impulse response | $h(t)$ | $h[n]$ | Convolution, FIR filters, identification |
| Transfer function | $H(s)$ | $H(z)$ | Block algebra, pole-zero analysis, compensator design |
| Frequency response | $H(j\Omega)$ | $H(e^{j\omega})$ | Bandwidth, margins, measured data |
| State space | $(A,B,C,D)$ | $(A_d,B_d,C,D)$ | MIMO systems, simulation, optimal control, observers |

### Transfer Functions, Poles, and Zeros

A linear constant-coefficient ODE

$$a_n y^{(n)}+\dots+a_1\dot y+a_0y=b_m x^{(m)}+\dots+b_1\dot x+b_0x$$

has transfer function (zero initial conditions)

$$H(s)=\frac{b_ms^m+\dots+b_0}{a_ns^n+\dots+a_0}=K\frac{\prod_i(s-z_i)}{\prod_i(s-p_i)}$$

- **Poles** $p_i$ are roots of the denominator. They set the natural modes $e^{p_it}$ and therefore stability and speed.
- **Zeros** $z_i$ are roots of the numerator. They shape how modes are combined and can cause overshoot, undershoot, or blocked frequencies.
- The system is **proper** if $m\le n$ and **strictly proper** if $m<n$. The **relative degree** is $n-m$. Physical plants are usually strictly proper. An ideal PID controller is improper, which is why a derivative filter is used in practice.
- A system is **minimum phase** if all zeros (and poles) lie in the open left half-plane. Right half-plane zeros impose fundamental limits on achievable closed-loop performance and can cause initial inverse response (undershoot).

**Stability regions:**

| Pole location | Continuous time ($s$-plane) | Discrete time ($z$-plane) |
| --- | --- | --- |
| Asymptotically stable | $\mathrm{Re}(p)<0$ | $\lvert p\rvert<1$ |
| Marginal (simple poles only) | $\mathrm{Re}(p)=0$ | $\lvert p\rvert=1$ |
| Unstable | $\mathrm{Re}(p)>0$ | $\lvert p\rvert>1$ |

Repeated poles on the stability boundary produce unbounded polynomial growth, so they are unstable. A pole at $s=0$ is an integrator. A step input gives an unbounded ramp, which is why an integrator is not BIBO stable even though it is LTI.

A sampled continuous pole $p$ maps to the discrete pole $z=e^{pT_s}$ under exact (zero-order-hold) sampling. The left half-plane maps to the interior of the unit disk.

### State-Space Models

**Continuous time:**

$$\dot x(t)=Ax(t)+Bu(t),\qquad y(t)=Cx(t)+Du(t)$$

with state $x\in\mathbb{R}^n$, input $u\in\mathbb{R}^p$, and output $y\in\mathbb{R}^q$. The solution is

$$x(t)=e^{At}x(0)+\int_0^te^{A(t-\tau)}Bu(\tau)\,d\tau$$

where $e^{At}$ is the matrix exponential. The impulse response and transfer function are

$$h(t)=Ce^{At}B+D\,\delta(t),\qquad H(s)=C(sI-A)^{-1}B+D$$

**Discrete time:**

$$x[k+1]=A_dx[k]+B_du[k],\qquad y[k]=Cx[k]+Du[k]$$



$$x[k]=A_d^kx[0]+\sum_{j=0}^{k-1}A_d^{k-1-j}B_du[j],\qquad H(z)=C(zI-A_d)^{-1}B_d+D$$

**Zero-order-hold (ZOH) discretization** with sample period $T_s$ is exact for piecewise-constant inputs:

$$A_d=e^{AT_s},\qquad B_d=\int_0^{T_s}e^{A\sigma}d\sigma\,B=A^{-1}(A_d-I)B\ \ (\text{if }A\text{ is invertible})$$

**Key structural facts:**

- **Eigenvalues of $A$** are the poles of the system in a minimal realization. Stability is determined by them (left half-plane for $A$, unit disk for $A_d$).
- **Similarity transformations** $\tilde x=Tx$ with invertible $T$ give $\tilde A=TAT^{-1}$, $\tilde B=TB$, $\tilde C=CT^{-1}$. Eigenvalues and the transfer function do not change. State-space realizations are not unique.
- **Controllability**: the system can be driven from any state to any other if

$$\mathrm{rank}\begin{bmatrix}B&AB&\cdots&A^{n-1}B\end{bmatrix}=n$$

- **Observability**: the state can be reconstructed from outputs if

$$\mathrm{rank}\begin{bmatrix}C\\CA\\\vdots\\CA^{n-1}\end{bmatrix}=n$$

- A realization that is both controllable and observable is **minimal**. Otherwise uncontrollable or unobservable modes can cancel in the transfer function and hide from input-output tests.
- Rank tests are numerically fragile for large or badly scaled systems. Gramian-based measures or Hautus tests are often preferred in practice, and singular values of the test matrices give a graded measure.

### Stability

There are two distinct notions, and they can disagree.

1. **BIBO (input-output) stability:** every bounded input produces a bounded output. For LTI systems this is equivalent to absolute integrability (or summability) of $h$, and to all poles of the transfer function lying in the open stable region.
2. **Internal (asymptotic) stability:** with zero input, the state decays to zero from any initial condition. This is equivalent to all eigenvalues of $A$ lying in the open left half-plane (or all eigenvalues of $A_d$ inside the unit disk).

Internal stability implies BIBO stability. The converse holds for minimal realizations. A non-minimal system can be BIBO stable while an unobservable or uncontrollable unstable mode grows inside it, for example through an unstable pole cancelled by a zero.

**Tools:**

- **Routh-Hurwitz criterion** (continuous time) and the **Jury criterion** (discrete time) decide root location from polynomial coefficients without computing roots.
- **Lyapunov equation:** $A$ is Hurwitz if and only if for every symmetric $Q\succ0$ the equation below has a solution $P\succ0$. The discrete-time analog is $A_d^\top PA_d-P=-Q$.

$$A^\top P+PA=-Q$$

- **Numerical eigenvalue computation** is the practical default. For high-order polynomials, compute roots from the state-space form, since high-order polynomial roots are ill-conditioned.
- **Nyquist criterion and margins** assess closed-loop stability from open-loop frequency data.

### Time-Domain Response

**First-order system:**

$$H(s)=\frac{K}{\tau s+1},\qquad y_{\text{step}}(t)=K\big(1-e^{-t/\tau}\big)$$

The output reaches about 63.2% of its final value at $t=\tau$, and the 2% settling time is about $4\tau$. The $-3$ dB bandwidth is $1/\tau$ rad/s.

**Standard second-order prototype:**

$$H(s)=\frac{\omega_n^2}{s^2+2\zeta\omega_ns+\omega_n^2}$$

with natural frequency $\omega_n$ and damping ratio $\zeta$. For $0<\zeta<1$, the poles are $-\zeta\omega_n\pm j\omega_d$ with $\omega_d=\omega_n\sqrt{1-\zeta^2}$, and the step response has:

$$\text{Peak time: }t_p=\frac{\pi}{\omega_d},\qquad \text{Overshoot: }M_p=\exp\!\left(\frac{-\pi\zeta}{\sqrt{1-\zeta^2}}\right),\qquad \text{2\% settling time: }t_s\approx\frac{4}{\zeta\omega_n}$$

These formulas are exact or standard approximations only for this zero-free prototype. Additional zeros, extra poles, or delay change the actual overshoot and timing, so they serve as design starting points.

| Damping ratio $\zeta$ | Behavior |
| --- | --- |
| $\zeta=0$ | Undamped oscillation (poles on the imaginary axis) |
| $0<\zeta<1$ | Underdamped: oscillatory decay with overshoot |
| $\zeta=1$ | Critically damped: fastest non-oscillatory response |
| $\zeta>1$ | Overdamped: two real poles, slower |

**Dominant-pole approximation:** when one pole (or pair) is much closer to the imaginary axis than the others, a high-order system often behaves like a lower-order one. The approximation fails when zeros sit near those poles or when fast modes are excited by the input.

### Frequency-Domain Characteristics

A **Bode plot** shows $20\log_{10}\lvert H(j\Omega)\rvert$ (dB) and $\angle H(j\Omega)$ versus log frequency. Useful facts:

- Each pole adds roughly $-20$ dB/decade slope beyond its corner frequency and up to $-90^\circ$ of phase. Each left half-plane zero adds $+20$ dB/decade and up to $+90^\circ$.
- A pure delay $e^{-s\tau}$ has unit magnitude and phase $-\Omega\tau$ that grows linearly with frequency. It consumes phase margin but does not change the magnitude plot.
- **Bandwidth** is commonly the frequency at which the magnitude falls $3$ dB below its low-frequency value.
- A **resonant peak** in magnitude signals a lightly damped mode, such as a flexible transmission or link.

For a feedback loop with open-loop transfer function $L(s)$:

$$S=\frac{1}{1+L},\qquad T=\frac{L}{1+L},\qquad S+T=1$$

$S$ (sensitivity) governs disturbance rejection and $T$ (complementary sensitivity) governs reference tracking and noise transmission. **Gain margin** and **phase margin** measure how far $L(j\Omega)$ is from the critical point $-1$, and they are standard robustness indicators.

### Interconnections and Block Algebra

For single-input single-output (SISO) LTI blocks:

| Configuration | Equivalent transfer function |
| --- | --- |
| Series (cascade) | $G_1G_2$ (commutative for SISO LTI) |
| Parallel | $G_1+G_2$ |
| Negative feedback, forward $G$, feedback $H$ | $\dfrac{G}{1+GH}$ |

The closed-loop poles are the roots of the characteristic equation $1+G(s)H(s)=0$. For multi-input multi-output (MIMO) systems the blocks are matrices, and **order matters** (series connection gives a matrix product that does not commute in general).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" font-family="sans-serif" font-size="13">
<title>LTI Block Interconnections (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#000000">LTI Block Interconnections (svg_diagram)</text>

<text x="20" y="74" font-weight="bold" fill="`#000000`">Series</text>

<text x="96" y="62" fill="`#000000`">x</text>

<line x1="90" y1="70" x2="150" y2="70" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="150" y="50" width="70" height="40" rx="4" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="185" y="75" text-anchor="middle" fill="`#000000`">G1</text>

<line x1="220" y1="70" x2="280" y2="70" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="280" y="50" width="70" height="40" rx="4" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="315" y="75" text-anchor="middle" fill="`#000000`">G2</text>

<line x1="350" y1="70" x2="410" y2="70" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<text x="420" y="74" fill="`#000000`">y</text>

<text x="470" y="74" fill="`#000000`">= G1 G2 (product)</text>

<text x="20" y="174" font-weight="bold" fill="`#000000`">Parallel</text>

<text x="96" y="162" fill="`#000000`">x</text>

<line x1="90" y1="170" x2="130" y2="170" stroke="`#000000`" stroke-width="1.5" />

<circle cx="130" cy="170" r="3" fill="`#000000`" />

<polyline points="130,170 130,140 190,140" fill="none" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<polyline points="130,170 130,200 190,200" fill="none" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="190" y="120" width="70" height="40" rx="4" fill="`#dcfce7`" stroke="`#166534`" />

<text x="225" y="145" text-anchor="middle" fill="`#000000`">G1</text>

<rect x="190" y="180" width="70" height="40" rx="4" fill="`#dcfce7`" stroke="`#166534`" />

<text x="225" y="205" text-anchor="middle" fill="`#000000`">G2</text>

<polyline points="260,140 350,140 350,158" fill="none" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<polyline points="260,200 350,200 350,182" fill="none" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<circle cx="350" cy="170" r="12" fill="`#ffffff`" stroke="`#000000`" stroke-width="1.5" />

<text x="350" y="175" text-anchor="middle" fill="`#000000`">+</text>

<line x1="362" y1="170" x2="410" y2="170" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<text x="420" y="174" fill="`#000000`">y</text>

<text x="470" y="174" fill="`#000000`">= G1 + G2 (sum)</text>

<text x="20" y="304" font-weight="bold" fill="`#000000`">Feedback</text>

<text x="96" y="292" fill="`#000000`">r</text>

<line x1="90" y1="300" x2="138" y2="300" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<circle cx="150" cy="300" r="12" fill="`#ffffff`" stroke="`#000000`" stroke-width="1.5" />

<text x="150" y="304" text-anchor="middle" fill="`#000000`">Σ</text>

<text x="132" y="290" fill="`#000000`">+</text>

<text x="158" y="334" fill="`#000000`">−</text>

<line x1="162" y1="300" x2="220" y2="300" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="220" y="280" width="70" height="40" rx="4" fill="`#fef9c3`" stroke="`#854d0e`" />

<text x="255" y="305" text-anchor="middle" fill="`#000000`">G</text>

<line x1="290" y1="300" x2="410" y2="300" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<circle cx="370" cy="300" r="3" fill="`#000000`" />

<text x="420" y="304" fill="`#000000`">y</text>

<polyline points="370,300 370,350 290,350" fill="none" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="220" y="330" width="70" height="40" rx="4" fill="`#fef9c3`" stroke="`#854d0e`" />

<text x="255" y="355" text-anchor="middle" fill="`#000000`">H</text>

<polyline points="220,350 150,350 150,312" fill="none" stroke="`#000000`" stroke-width="1.5" marker-end="url(#arr)" />

<text x="470" y="304" fill="`#000000`">= G / (1 + G H)</text>

</svg>

### Discrete-Time LTI Systems

**Difference equation:**

$$y[n]=-\sum_{k=1}^{N}a_ky[n-k]+\sum_{k=0}^{M}b_kx[n-k]$$

**FIR vs. IIR filters:**

| Feature | FIR (all $a_k=0$) | IIR (recursive) |
| --- | --- | --- |
| Impulse response | Finite length | Infinite length |
| Stability | Always BIBO stable | Stable only if poles are inside the unit circle |
| Phase | Exactly linear phase possible (symmetric coefficients) | Generally nonlinear phase |
| Cost for sharp cutoff | Higher order | Lower order |
| Sensitivity to coefficient quantization | Low | Can be high for high-order direct forms |

For IIR filters of moderate or high order, **second-order sections (biquads)** are preferred over a single high-order polynomial because they are far less sensitive to coefficient rounding.

**Discretization of continuous-time models and controllers:**

| Method | Substitution for $s$ | Notes |
| --- | --- | --- |
| Zero-order hold (step-invariant) | Exact for piecewise-constant input | Standard for plant models driven by a DAC or PWM |
| Forward Euler | $\dfrac{z-1}{T_s}$ | Simple, but can map a stable continuous system to an unstable discrete one if $T_s$ is too large |
| Backward Euler | $\dfrac{z-1}{zT_s}$ | Maps the left half-plane inside the unit disk, but adds numerical damping |
| Tustin (bilinear) | $\dfrac{2}{T_s}\dfrac{z-1}{z+1}$ | Preserves stability. Warps frequency: $\Omega_a=\frac{2}{T_s}\tan(\omega/2)$. Prewarping can match a critical frequency |
| Matched pole-zero | Poles and zeros mapped by $z=e^{sT_s}$ | Common for compensators, needs gain matching |

The choice matters most when $T_s$ is not small relative to the fastest dynamics of interest.

### LTI Modeling in Robotics

**DC motor (armature-controlled).** With armature resistance $R$, inductance $L$, torque/back-EMF constant $K$ (equal in SI units), rotor inertia $J$, and viscous friction $b$:

$$L\frac{di}{dt}=v-Ri-K\omega,\qquad J\frac{d\omega}{dt}=Ki-b\omega-\tau_{\text{load}}$$

Transfer function from voltage $v$ to speed $\omega$ (with $\tau_{\text{load}}=0$):

$$\frac{\Omega(s)}{V(s)}=\frac{K}{(Js+b)(Ls+R)+K^2}=\frac{K}{JLs^2+(JR+bL)s+(bR+K^2)}$$

When the electrical time constant $L/R$ is much smaller than the mechanical one, this reduces to a first-order model with $\tau_m=\dfrac{JR}{bR+K^2}$ and DC gain $\dfrac{K}{bR+K^2}$. Position is the integral of speed, which adds a pole at the origin: $\Theta(s)=\Omega(s)/s$.

**Joint with gear reduction.** With gear ratio $N$ (motor turns per joint turn), load inertia reflects to the motor side as $J_{\text{load}}/N^2$. Variations of link inertia with configuration are therefore attenuated at the motor, which is one reason decentralized joint-level LTI control often works well for highly geared robots. It is weaker for direct-drive or low-ratio actuators.

**Flexible transmission.** A motor coupled to a load through a finite-stiffness shaft or belt produces a two-mass model with a resonance and an anti-resonance pair. Controllers commonly place notch filters or limit loop bandwidth below the first resonance.

**Linearization of a nonlinear model.** For $\dot x=f(x,u)$ and an equilibrium $(x^*,u^*)$ with $f(x^*,u^*)=0$, define deviations $\delta x=x-x^*$ and $\delta u=u-u^*$. To first order,

$$\delta\dot x\approx A\,\delta x+B\,\delta u,\qquad A=\frac{\partial f}{\partial x}\bigg|_{(x^*,u^*)},\quad B=\frac{\partial f}{\partial u}\bigg|_{(x^*,u^*)}$$

If no eigenvalue of $A$ lies on the imaginary axis, the linearization's stability determines the local stability of the nonlinear equilibrium (Lyapunov's indirect method). If eigenvalues lie on the imaginary axis, the linearization is inconclusive.

**Handling non-LTI behavior:**

| Effect | Typical source | Common approach |
| --- | --- | --- |
| Configuration-dependent dynamics | Manipulator inertia, Coriolis terms | Gain scheduling, linear parameter-varying (LPV) models, computed-torque (feedback linearization) |
| Saturation | Current or voltage limits | Anti-windup, constrained control, analysis with describing functions |
| Friction and stiction | Bearings, gears, seals | Friction compensation, dither, integral action with care |
| Backlash and dead zone | Gear trains | Dual-loop (motor and load) sensing, anti-backlash hardware |
| Quantization | Encoders, ADCs | Filtering, observers, sufficient resolution |
| Time delay | Communication, computation, filtering | Delay in the model (Padé approximation $e^{-s\tau}\approx\frac{1-s\tau/2}{1+s\tau/2}$), predictor structures |

**System identification.** LTI models are commonly identified from data by step tests (estimating gain and time constant), frequency sweeps or chirps (estimating $H(j\Omega)$), or least-squares fitting of difference-equation models such as ARX. Identification requires sufficiently exciting inputs, operation near the intended operating point, and caution when data is collected under feedback. Results depend on the excitation amplitude if nonlinearities are present.

### Modeling and Analysis Workflow

```mermaid
flowchart TD
    A["Physical plant: equations of motion"] --> B["Choose operating point"]
    B --> C["Linearize: obtain A, B, C, D"]
    C --> D["LTI model"]
    D --> E1["Transfer function H(s)"]
    D --> E2["State space"]
    D --> E3["Impulse response h(t)"]
    D --> E4["Frequency response H(jw)"]
    E1 --> F["Analysis: poles, stability, step response, margins"]
    E2 --> F
    E3 --> F
    E4 --> F
    F --> G["Controller or filter design"]
    G --> H["Discretize for digital implementation"]
    H --> I["Validate on nonlinear simulation and hardware"]
    I -->|"mismatch"| B
```

### Practical Examples

**Example: Testing Linearity and Time Invariance Numerically**

```python
import numpy as np

rng = np.random.default_rng(0)
N = 64

def delay(x, k):
    """Shift right by k samples, inserting zeros (finite-window model of a delay)."""
    return np.concatenate([np.zeros(k), x[:N - k]])

def is_linear(S, trials=20):
    for _ in range(trials):
        x1, x2 = rng.standard_normal(N), rng.standard_normal(N)
        a, b = rng.standard_normal(2)
        if not np.allclose(S(a*x1 + b*x2), a*S(x1) + b*S(x2)):
            return False
    return True

def is_time_invariant(S, k=5, trials=20):
    for _ in range(trials):
        x = rng.standard_normal(N)
        if not np.allclose(S(delay(x, k)), delay(S(x), k)):
            return False
    return True

h = np.ones(3) / 3
systems = {
    "moving average":           lambda x: np.convolve(x, h)[:N],
    "square":                   lambda x: x**2,
    "time-varying gain n*x[n]": lambda x: np.arange(N) * x,
    "saturation":               lambda x: np.clip(x, -1, 1),
}
for name, S in systems.items():
    print(f"{name:26s} linear={is_linear(S)!s:5}  time-invariant={is_time_invariant(S)}")
```

**Output**

```text
moving average             linear=True   time-invariant=True
square                     linear=False  time-invariant=True
time-varying gain n*x[n]   linear=True   time-invariant=False
saturation                 linear=False  time-invariant=True
```

Numerical tests with random inputs can refute a property but cannot prove it for all signals. Offset (affine) systems are omitted because the finite zero-padded window used here would misreport their time invariance.

**Example: Difference Equation, Impulse Response, and Convolution**

```python
import numpy as np
from scipy import signal

a1, b0 = 0.9, 0.1                  # y[n] = 0.9 y[n-1] + 0.1 x[n]
N = 50
delta = np.zeros(N); delta[0] = 1.0

h = signal.lfilter([b0], [1, -a1], delta)              # impulse response
y_rec = signal.lfilter([b0], [1, -a1], np.ones(N))     # step response by recursion
y_conv = np.convolve(np.ones(N), h)[:N]                # step response by convolution

print("h[:4]             :", np.round(h[:4], 4))
print("closed form h[n]  :", np.allclose(h, b0 * a1**np.arange(N)))
print("conv == recursion :", np.allclose(y_rec, y_conv))
print("y[:4]             :", np.round(y_rec[:4], 4))
print("sum|h| (N=50)     :", round(np.sum(np.abs(h)), 4))
```

**Output**

```text
h[:4]             : [0.1    0.09   0.081  0.0729]
closed form h[n]  : True
conv == recursion : True
y[:4]             : [0.1    0.19   0.271  0.3439]
sum|h| (N=50)     : 0.9948
```

The impulse response is $h[n]=0.1\cdot0.9^n$ for $n\ge0$. Its infinite sum is $1$, so the system is BIBO stable with DC gain $1$. Recursion and convolution agree because they describe the same LTI system.

**Example: Frequency Response and the Eigenfunction Property**

```python
import numpy as np
from scipy import signal

fc = 10.0
wc = 2*np.pi*fc
H = signal.TransferFunction([wc], [1, wc])             # first-order low-pass, 10 Hz

w, mag, phase = signal.bode(H, w=2*np.pi*np.array([1.0, 10.0, 100.0]))
print("magnitude (dB):", np.round(mag, 2))
print("phase (deg)   :", np.round(phase, 1))

# Time-domain check: a 10 Hz sinusoid comes out as a 10 Hz sinusoid, scaled
t = np.linspace(0, 2, 20001)
u = np.sin(2*np.pi*fc*t)
_, y, _ = signal.lsim(H, u, t)
print("steady-state amplitude:", round(float(np.max(np.abs(y[t > 1.0]))), 3))
```

**Output**

```text
magnitude (dB): [ -0.04  -3.01 -20.04]
phase (deg)   : [ -5.7 -45.  -84.3]
steady-state amplitude: 0.707
```

At the corner frequency the magnitude is $1/\sqrt2\approx0.707$ ($-3$ dB) and the phase is $-45^\circ$. The output remains a pure sinusoid at the input frequency, as the eigenfunction property requires.

**Example: DC Motor Transfer Function**

```python
import numpy as np
from scipy import signal

# Illustrative parameters (not from a specific motor)
R, L, K, J, b = 1.2, 2e-3, 0.05, 1e-4, 1e-4
motor = signal.TransferFunction([K], [J*L, J*R + b*L, b*R + K**2])

dc_gain = K / (b*R + K**2)
print("poles   :", np.round(np.sort(motor.poles.real), 2))
print("DC gain :", round(dc_gain, 3), "rad/s per V")

# 10 V step: steady-state speed and 2% settling time
w_ss = 10 * dc_gain
t, w = signal.step(motor, T=np.linspace(0, 0.4, 4001))
w = 10 * w
outside = np.where(np.abs(w - w_ss) > 0.02 * w_ss)[0]
print("steady state (10 V):", round(w_ss, 2), "rad/s")
print("2% settling time   :", round(float(t[outside[-1] + 1]), 2), "s")
```

**Output**

```text
poles   : [-578.35  -22.65]
DC gain : 19.084 rad/s per V
steady state (10 V): 190.84 rad/s
2% settling time   : 0.17 s
```

There are two real poles: a slow mechanical pole near $-22.65$ rad/s (time constant about $44$ ms) and a fast electrical pole near $-578$ rad/s. The slow pole dominates. The first-order approximation $\tau_m=JR/(bR+K^2)\approx45.8$ ms is close to the dominant time constant.

**Example: State-Space Model, ZOH Discretization, and Structural Tests**

```python
import numpy as np
from scipy import signal
from scipy.linalg import expm

m, c, k = 1.0, 0.5, 4.0                      # mass-spring-damper
A = np.array([[0.0, 1.0], [-k/m, -c/m]])
B = np.array([[0.0], [1.0/m]])
C = np.array([[1.0, 0.0]])
D = np.array([[0.0]])

Ts = 0.01
Ad, Bd, Cd, Dd, _ = signal.cont2discrete((A, B, C, D), Ts, method="zoh")

print("CT eigenvalues    :", np.round(np.linalg.eigvals(A), 4))
print("DT |eigenvalues|  :", np.round(np.abs(np.linalg.eigvals(Ad)), 4))
print("Ad == expm(A*Ts)  :", np.allclose(Ad, expm(A*Ts)))

ctrb = np.hstack([B, A @ B])
obsv = np.vstack([C, C @ A])
print("rank(ctrb), rank(obsv):", np.linalg.matrix_rank(ctrb), np.linalg.matrix_rank(obsv))
```

**Output** (eigenvalue ordering may vary)

```text
CT eigenvalues    : [-0.25+1.9843j -0.25-1.9843j]
DT |eigenvalues|  : [0.9975 0.9975]
Ad == expm(A*Ts)  : True
rank(ctrb), rank(obsv): 2 2
```

The continuous poles have negative real part, and the discrete poles have magnitude $e^{-0.25\cdot0.01}\approx0.9975<1$, so both models are asymptotically stable and consistent with $z=e^{sT_s}$. Both rank tests give $2$, so the model is minimal.

**Example: Linearizing a Pendulum About Two Equilibria**

```python
import numpy as np

g, l, c = 9.81, 0.5, 0.1

def f(x, u=0.0):
    th, om = x
    return np.array([om, -(g/l)*np.sin(th) - c*om + u])   # u: torque / (m l^2)

def jacobian(fun, x0, u0, eps=1e-6):
    n = len(x0)
    A = np.zeros((n, n))
    for i in range(n):
        d = np.zeros(n); d[i] = eps
        A[:, i] = (fun(x0 + d, u0) - fun(x0 - d, u0)) / (2*eps)
    B = ((fun(x0, u0 + eps) - fun(x0, u0 - eps)) / (2*eps)).reshape(n, 1)
    return A, B

for name, x_eq in [("hanging", np.array([0.0, 0.0])), ("upright", np.array([np.pi, 0.0]))]:
    A, B = jacobian(f, x_eq, 0.0)
    print(name, "A =", np.round(A, 3).tolist(), " eig =", np.round(np.linalg.eigvals(A), 2))
```

**Output** (eigenvalue ordering may vary)

```text
hanging A = [[0.0, 1.0], [-19.62, -0.1]]  eig = [-0.05+4.43j -0.05-4.43j]
upright A = [[0.0, 1.0], [19.62, -0.1]]  eig = [ 4.38 -4.48]
```

The same physical pendulum gives a stable, oscillatory LTI model when hanging and an unstable model (one positive real eigenvalue) when upright. An LTI model describes behavior near one operating point and cannot be transferred to another.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating a linearized model as globally valid | Large-signal behavior differs, including instability or limit cycles | State the valid operating envelope and verify on the nonlinear model |
| Ignoring initial conditions | Transfer-function predictions differ from measured transients | Separate zero-state and zero-input responses |
| Cancelling unstable poles with zeros | Hidden internal instability | Check internal stability with a state-space model, never rely on the transfer function alone |
| Reading stability from a marginal or integrator plant as BIBO | Step inputs yield unbounded outputs | Check BIBO and internal stability separately |
| Identifying a model from small-signal data and applying it to large signals | Friction, saturation, and backlash distort the result | Identify at several amplitudes and compare |
| Discretizing with forward Euler at coarse $T_s$ | Stable plant model becomes unstable | Use ZOH or Tustin, and check $T_s$ against the fastest mode |
| High-order polynomial transfer functions | Ill-conditioned roots and filters | Use state space or second-order sections |
| Neglecting delay in the loop | Overestimated phase margin | Include computation, communication, and hold delays in the model |
| Using rise or overshoot formulas outside their assumptions | Wrong specifications | Use the second-order formulas as a first estimate, then simulate the real model |
| Applying LTI tools to time-varying systems | Wrong frequency-domain conclusions | Use LPV or time-varying analysis, or freeze parameters only for slowly varying cases and check that assumption |

### Design Checklist

1. Decide the operating point or envelope and linearize around it.
2. Verify linearity and time invariance empirically (superposition, shift, amplitude, and harmonic tests).
3. Choose a representation suited to the task: transfer function for loop shaping, state space for MIMO and estimation, impulse response for FIR design and identification.
4. Check pole locations, both BIBO and internal stability, and minimality.
5. Identify dominant dynamics and any resonances, delays, and right half-plane zeros.
6. Include actuator, sensor, filter, hold, and communication dynamics in the plant model.
7. Discretize with a method whose accuracy and stability are checked at the chosen $T_s$.
8. Validate against the nonlinear simulation and hardware data, then iterate.

Numerical results depend on library versions, solver settings, and hardware, and they can vary between environments, so validate the examples against your installed tools.

**Conclusion**

LTI systems are the central analytical model of robotics and automation because they turn dynamic behavior into a small set of interchangeable descriptions. Impulse response, transfer function, frequency response, and state space describe the same object from different angles, and each supports a different engineering task. Poles encode stability and speed, convolution and frequency response predict outputs, and block algebra composes subsystems. The assumptions are strong, since real plants have friction, saturation, delay, and configuration-dependent dynamics. A sound architecture therefore treats an LTI model as a local, validated approximation, states its operating envelope, tests its assumptions with data, and keeps the nonlinear and time-varying effects in view.

**Related Topics**

- Laplace transform and z-transform, regions of convergence
- Fourier series, Fourier transform, and spectral analysis
- Bode, Nyquist, and Nichols plots; gain and phase margins
- Root locus and pole placement
- State feedback, observers, and Kalman filtering
- Discretization methods and sampled-data control
- Linear parameter-varying (LPV) systems and gain scheduling
- Describing functions and analysis of nonlinear limit cycles
- System identification (ARX, subspace methods, frequency-domain identification)
- Feedback linearization and computed-torque control
- Model reduction (balanced truncation) and dominant-pole analysis
- Time-delay systems and Padé approximation
- H-infinity and robust control of uncertain LTI plants