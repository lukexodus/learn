## Second-Order System Response


### Purpose and Context

The standard second-order system is the single most important canonical model in classical control theory. It has already appeared repeatedly as the transfer function structure underlying the mass-spring-damper, torsional spring-damper-inertia, and series RLC systems, and as the linearized form of the pendulum equation. This topic consolidates the full formal time-domain analysis of that canonical form — deriving the complete step response and every standard performance metric (overshoot, peak time, rise time, settling time) from first principles, providing the quantitative toolkit used throughout the rest of classical control design.

### Standard Canonical Form

$$G(s) = \frac{K\omega_n^2}{s^2+2\zeta\omega_n s+\omega_n^2}$$

| Parameter | Meaning |
| --- | --- |
| $\omega_n$ | Natural frequency (rad/s) — oscillation frequency with zero damping |
| $\zeta$ | Damping ratio (dimensionless) — classifies response character |
| $K$ | DC gain |

**Poles** (roots of the characteristic equation $s^2+2\zeta\omega_n s+\omega_n^2=0$):

$$s_{1,2} = -\zeta\omega_n \pm \omega_n\sqrt{\zeta^2-1} = -\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2} \quad (\text{for } \zeta<1)$$

### Damping Regimes (Formal Classification)

| Regime | $\zeta$ | Pole locations | Response |
| --- | --- | --- | --- |
| Undamped | $\zeta=0$ | $\pm j\omega_n$ (pure imaginary) | Sustained oscillation, never settles |
| Underdamped | $0<\zeta<1$ | Complex conjugate pair, $\text{Re}<0$ | Decaying oscillation |
| Critically damped | $\zeta=1$ | Repeated real pole at $-\omega_n$ | Fastest non-oscillatory response |
| Overdamped | $\zeta>1$ | Two distinct real poles | Slow, non-oscillatory |

### Step Response: Underdamped Case ($0 < \zeta < 1$) — Full Derivation

For a unit step input, $C(s) = G(s)/s$ with $K=1$:

$$C(s) = \frac{\omega_n^2}{s(s^2+2\zeta\omega_n s+\omega_n^2)}$$

Applying partial fraction expansion using the complex-conjugate-pole methodology (irreducible quadratic factor, previously established):

$$C(s) = \frac{1}{s} - \frac{s+2\zeta\omega_n}{s^2+2\zeta\omega_n s+\omega_n^2} = \frac{1}{s} - \frac{s+\zeta\omega_n}{(s+\zeta\omega_n)^2+\omega_d^2} - \frac{\zeta\omega_n}{(s+\zeta\omega_n)^2+\omega_d^2}$$

where $\omega_d = \omega_n\sqrt{1-\zeta^2}$ is the **damped natural frequency**. Applying the standard cosine/sine Laplace pairs:

$$\boxed{c(t) = 1 - e^{-\zeta\omega_n t}\left(\cos\omega_d t + \frac{\zeta}{\sqrt{1-\zeta^2}}\sin\omega_d t\right)}$$

Equivalently, in single-sinusoid amplitude-phase form (obtained via standard trigonometric identity combining the cosine and sine terms):

$$c(t) = 1 - \frac{e^{-\zeta\omega_n t}}{\sqrt{1-\zeta^2}}\sin(\omega_d t + \theta), \qquad \theta = \tan^{-1}\left(\frac{\sqrt{1-\zeta^2}}{\zeta}\right) = \cos^{-1}\zeta$$

This exact expression is the source of every standard performance metric formula that follows.

### Performance Metric Derivations

**Peak time $t_p$** — time of the first (maximum) overshoot peak, found by differentiating $c(t)$ and setting $\dot c(t_p)=0$:

$$t_p = \frac{\pi}{\omega_d} = \frac{\pi}{\omega_n\sqrt{1-\zeta^2}}$$

**Percent overshoot %OS** — found by evaluating $c(t_p)$ and subtracting the final value:

$$\%OS = e^{-\zeta\pi/\sqrt{1-\zeta^2}}\times 100\%$$

Solving this relation for $\zeta$ in terms of desired %OS (the inverse form used in controller design specification):

$$\zeta = \frac{-\ln(\%OS/100)}{\sqrt{\pi^2+\ln^2(\%OS/100)}}$$

**Settling time $t_s$** (2% criterion) — derived from the envelope $e^{-\zeta\omega_nt}/\sqrt{1-\zeta^2} = 0.02$:

$$t_s \approx \frac{4}{\zeta\omega_n}$$

(The quantity $1/(\zeta\omega_n)$ is often called the **time constant of the envelope**, denoted $\tau$, directly analogous to the first-order time constant — giving the memorable relation $t_s \approx 4\tau$, structurally identical to the first-order settling-time rule.)

**Rise time $t_r$** (0%–100%, standard convention for underdamped second-order systems, distinct from the 10%–90% convention used for overdamped/first-order systems): no simple closed form exists; the standard engineering approximation is:

$$t_r \approx \frac{1.8}{\omega_n}$$

**[Unverified]** This rise-time approximation is an empirical curve fit valid primarily for $0.3 \lesssim \zeta \lesssim 0.8$, a commonly cited range in control textbooks; accuracy degrades outside this range and exact values require numerical solution of $c(t_r)=1$.

### Overdamped and Critically Damped Step Responses

**Critically damped** ($\zeta=1$, repeated pole at $-\omega_n$):

$$c(t) = 1 - e^{-\omega_n t}(1+\omega_n t)$$

Derived via the repeated-real-pole partial fraction methodology (previously established), producing the characteristic $t\,e^{-\omega_nt}$ term.

**Overdamped** ($\zeta>1$, distinct real poles $s_1, s_2$):

$$c(t) = 1 + \frac{1}{s_2-s_1}\left(s_1 e^{s_2t}\text{-type terms}\right) \quad \text{(standard distinct-real-pole expansion)}$$

more explicitly, with $p_1 = -\zeta\omega_n+\omega_n\sqrt{\zeta^2-1}$, $p_2=-\zeta\omega_n-\omega_n\sqrt{\zeta^2-1}$:

$$c(t) = 1 + \frac{\omega_n}{2\sqrt{\zeta^2-1}}\left(\frac{e^{p_1t}}{-\zeta+\sqrt{\zeta^2-1}} \cdot \text{(sign convention per pole)}\right)$$

**[Inference]** Overdamped closed-form expressions are algebraically more cumbersome and less frequently memorized than the underdamped case; in practice, overdamped systems are usually characterized by their two effective time constants ($-1/p_1$, $-1/p_2$) rather than a single closed-form time-domain equation.

### Worked Example: Full Metric Extraction

Given $\omega_n = 5\ \text{rad/s}$, $\zeta = 0.4$, unit step input:

$$\omega_d = 5\sqrt{1-0.16} = 5(0.917) = 4.58\ \text{rad/s}$$



$$t_p = \frac{\pi}{4.58} \approx 0.686\ \text{s}$$



$$\%OS = e^{-0.4\pi/\sqrt{0.84}}\times100\% = e^{-1.376}\times100\% \approx 25.3\%$$



$$t_s \approx \frac{4}{0.4(5)} = 2.0\ \text{s}$$



$$t_r \approx \frac{1.8}{5} = 0.36\ \text{s}$$

These four numbers fully characterize the transient shape of the step response without needing to plot or numerically simulate $c(t)$ — this is precisely why $\zeta$ and $\omega_n$ (rather than raw transfer function coefficients) are the standard specification variables used in control system design requirements.

### Diagram: Damping Regime Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 260">
<text x="80" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Second-Order Step Responses by Damping (svg_diagram)</text>
<line x1="50" y1="220" x2="450" y2="220" stroke="black" stroke-width="2" />
<line x1="50" y1="220" x2="50" y2="40" stroke="black" stroke-width="2" />
<line x1="50" y1="120" x2="450" y2="120" stroke="gray" stroke-width="1" stroke-dasharray="4" />
<text x="455" y="123" font-size="11">1.0</text>
<path d="M50,220 Q90,60 130,100 Q160,130 180,120 Q200,112 220,120 Q240,125 260,120 L450,120" stroke="red" stroke-width="2" fill="none" />
<text x="270" y="95" font-size="11" fill="red">underdamped (zeta=0.3)</text>
<path d="M50,220 C 150,220 180,120 260,120 S 350,120 450,120" stroke="green" stroke-width="2" fill="none" />
<text x="270" y="145" font-size="11" fill="green">critically damped (zeta=1)</text>
<path d="M50,220 C 200,220 280,150 450,120" stroke="blue" stroke-width="2" fill="none" />
<text x="270" y="170" font-size="11" fill="blue">overdamped (zeta=2)</text>
<text x="440" y="235" font-size="12">t</text>
<text x="30" y="45" font-size="12">c(t)</text>
</svg>

### Effect of Pole Location on Response (Design Intuition)

Since $s_{1,2} = -\zeta\omega_n \pm j\omega_d$:

- **Moving poles further left** (more negative real part, larger $\zeta\omega_n$) → faster decay envelope → shorter settling time.
- **Moving poles further from the real axis** (larger $\omega_d$) → higher oscillation frequency → shorter peak time.
- **Constant-$\zeta$ radial lines** in the s-plane (lines through the origin at angle $\theta=\cos^{-1}\zeta$ from the negative real axis) represent constant percent overshoot — a standard graphical design aid used directly in root locus design when placing closed-loop poles to meet an overshoot specification.

```mermaid
flowchart LR
    A[Specification: percent overshoot] --> B[Compute required zeta]
    C[Specification: settling time] --> D[Compute required zeta*omega_n]
    E[Specification: peak time] --> F[Compute required omega_d]
    B --> G[Desired pole location in s-plane]
    D --> G
    F --> G
    G --> H[Root locus or pole-placement controller design]
```

### Common Pitfalls

- **Applying underdamped overshoot/peak-time formulas to critically or overdamped systems**: these formulas are derived specifically for $0<\zeta<1$ and are meaningless (or produce complex/undefined results) outside that range.
- **Confusing rise-time conventions**: 0%–100% (standard for underdamped second-order) vs. 10%–90% (standard for first-order/overdamped) — mixing conventions when comparing systems produces inconsistent results.
- **Forgetting that %OS depends only on $\zeta$, not $\omega_n$**: a common misconception is that increasing $\omega_n$ alone reduces overshoot; $\omega_n$ affects response speed (peak time, settling time) but not the overshoot percentage, which is governed by $\zeta$ alone.
- **Misapplying the $t_r\approx1.8/\omega_n$ approximation** far outside its validated $\zeta$ range without verifying against exact numerical solution or simulation.

**Related Topics**

- First-order system response and time constants (structural precursor)
- Mechanical translational systems (mass-spring-damper) — canonical physical source of this form
- Root locus design and pole-placement to meet transient specifications
- Partial fraction expansion for system response (derivation methodology used throughout)
- Dominant pole approximation for higher-order systems
- Frequency response and Bode plots (frequency-domain counterpart to this time-domain analysis)