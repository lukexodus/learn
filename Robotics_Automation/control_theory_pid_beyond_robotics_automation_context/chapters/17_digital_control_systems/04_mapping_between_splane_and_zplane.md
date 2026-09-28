## Mapping Between S-Plane and Z-Plane

### Overview

Digital control design frequently requires translating stability and dynamic-response knowledge developed in continuous-time analysis (the $s$-plane) into the discrete-time domain (the $z$-plane), and vice versa. The mapping $z=e^{sT_s}$ formalizes this relationship exactly for ZOH-sampled systems, and understanding its geometric consequences — how continuous-time stability regions, natural frequencies, and damping characteristics translate into $z$-plane pole locations — is essential for both analyzing discretized plants and interpreting discrete transfer function pole placement in physically meaningful terms.

### The Fundamental Mapping

Sampling a continuous-time signal $x(t)=e^{st}$ at interval $T_s$ produces the discrete sequence $x[k]=e^{skT_s}=(e^{sT_s})^k$. Comparing this to the standard discrete-time exponential $z^k$ identifies the mapping:

$$z = e^{sT_s}$$

**Key Points:**

- This mapping is **exact** for the ZOH-based exact discretization of LTI systems, directly connecting a continuous-time pole at $s=\sigma+j\omega$ to its discrete-time equivalent at $z=e^{(\sigma+j\omega)T_s}$.
- Because $z=e^{sT_s}$ is a transcendental (not algebraic) function, it is **many-to-one**: multiple values of $s$ map to the same $z$, a direct consequence of and mathematically equivalent to the aliasing phenomenon described by the sampling theorem.

### Mapping the Stability Boundary

Writing $s=\sigma+j\omega$:

$$z = e^{(\sigma+j\omega)T_s} = e^{\sigma T_s}\,e^{j\omega T_s}$$

This shows that $|z|=e^{\sigma T_s}$ (magnitude depends only on the real part $\sigma$) and $\angle z = \omega T_s$ (phase depends only on the imaginary part $\omega$).

**Key Points:**

- $\sigma < 0$ (stable continuous-time pole, left-half $s$-plane) $\Rightarrow$ $|z|=e^{\sigma T_s}<1$ (inside the unit circle) — confirming that the standard discrete-time stability criterion (poles inside the unit circle) is the direct image of the standard continuous-time criterion (poles in the left-half plane) under this mapping.
- $\sigma = 0$ (marginally stable, imaginary axis) $\Rightarrow$ $|z|=1$ (exactly on the unit circle) — the continuous-time imaginary axis maps exactly onto the discrete-time unit circle.
- $\sigma > 0$ (unstable) $\Rightarrow$ $|z|>1$ (outside the unit circle).

This correspondence is why the unit circle in the $z$-plane plays exactly the same stability-boundary role that the imaginary axis plays in the $s$-plane.

```mermaid
flowchart LR
    A["s-plane: Left-half plane (sigma < 0)"] -->|"z = e^(sTs)"| B["z-plane: Inside unit circle (|z| < 1)"]
    C["s-plane: Imaginary axis (sigma = 0)"] -->|"z = e^(sTs)"| D["z-plane: Unit circle (|z| = 1)"]
    E["s-plane: Right-half plane (sigma > 0)"] -->|"z = e^(sTs)"| F["z-plane: Outside unit circle (|z| > 1)"]
```

### The Primary Strip and Aliasing of Poles

Because $\angle z = \omega T_s$ is periodic in $\omega$ with period $2\pi/T_s = \omega_s$ (the sampling frequency in rad/s), an infinite family of $s$-plane poles at $s = \sigma + j(\omega + n\omega_s)$ for any integer $n$ all map to the *same* $z$-plane location.

**Key Points:**

- The **primary strip**, defined as $-\omega_s/2 < \omega \leq \omega_s/2$ (equivalently, frequencies within the Nyquist frequency), is the region of the $s$-plane that maps one-to-one onto the entire $z$-plane; all other horizontal strips (secondary strips, at $\omega$ shifted by multiples of $\omega_s$) map onto the same $z$-plane repeatedly.
- This is the same underlying mathematical phenomenon as aliasing in the sampling theorem: a continuous-time pole (or any frequency component) outside the primary strip is indistinguishable, after sampling, from some other pole inside the primary strip — the many-to-one nature of the $s$-to-$z$ mapping *is* the geometric statement of aliasing.

### Mapping Natural Frequency and Damping Ratio

For a standard underdamped second-order continuous-time pole pair:

$$s = -\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2}$$

the corresponding discrete-time pole location is:

$$z = e^{-\zeta\omega_nT_s}\left[\cos\left(\omega_nT_s\sqrt{1-\zeta^2}\right) \pm j\sin\left(\omega_nT_s\sqrt{1-\zeta^2}\right)\right]$$

**Key Points:**

- Lines of constant damping ratio $\zeta$ in the $s$-plane (radial lines from the origin) map to **logarithmic spiral curves** in the $z$-plane, not straight lines — a geometric consequence of the exponential mapping that is frequently a source of confusion when first working with $z$-plane root locus designs.
- Lines of constant natural frequency $\omega_n$ in the $s$-plane (circles centered at the origin) map to more complex curves in the $z$-plane as well; standard control engineering references and software (e.g., MATLAB's `zgrid` function) overlay these constant-$\zeta$ and constant-$\omega_n$ curves directly onto $z$-plane root locus plots specifically to make this mapping usable for design purposes without requiring the designer to derive the curves manually each time.

### Worked Example: Visualizing the S-to-Z Mapping

```python
import numpy as np

Ts = 0.1  # sampling period

# Example continuous-time poles (various damping ratios, same natural frequency)
wn = 10.0  # rad/s
zetas = [0.1, 0.3, 0.5, 0.7, 0.9]

print(f"Sampling period Ts = {Ts} s, wn = {wn} rad/s\n")
print(f"{'zeta':>6} | {'s pole':>25} | {'z pole':>25} | {'|z|':>8}")
print("-"*75)

for zeta in zetas:
    sigma = -zeta * wn
    omega_d = wn * np.sqrt(1 - zeta**2)
    s = complex(sigma, omega_d)
    z = np.exp(s * Ts)
    print(f"{zeta:6.1f} | {s:25} | {z:25} | {abs(z):8.4f}")

# Confirm: as sigma becomes more negative (more stable / more damped),
# |z| moves further inside the unit circle
```

**Output** [numerical values depend on the specific $\omega_n$, $\zeta$, and $T_s$ chosen]: for each damping ratio, the resulting $z$-plane pole magnitude $|z|=e^{\sigma T_s}$ decreases as $\zeta$ increases (since $\sigma=-\zeta\omega_n$ becomes more negative), confirming that better-damped continuous-time poles map to $z$-plane poles closer to the origin — consistent with faster discrete-time decay for more heavily damped continuous-time dynamics.

### The Nyquist Frequency as a Geometric Boundary

The top and bottom edges of the primary strip, $\omega = \pm\omega_s/2 = \pm\pi/T_s$, map to:

$$z = e^{\sigma T_s}e^{\pm j\pi} = -e^{\sigma T_s}$$

which lies on the **negative real axis** of the $z$-plane. This is a geometrically important boundary: the entire negative real axis in the $z$-plane (for $\sigma \leq 0$) corresponds to the Nyquist frequency itself, and discrete-time poles located near $z=-1$ correspond to oscillation at exactly the Nyquist frequency — the fastest possible oscillation representable at the given sampling rate, alternating sign every single sample.

**Key Points:**

- A discrete-time pole near $z=-1$ indicates a mode oscillating near the Nyquist frequency — often a warning sign in practice, since such fast oscillation is close to the theoretical resolution limit of the sampling rate and may indicate the sampling rate is marginal relative to the system's actual dynamics.
- A discrete-time pole near $z=+1$ (on the positive real axis) corresponds to very low-frequency or DC-like behavior (small $\omega$), consistent with a continuous-time pole near the origin of the $s$-plane.

### Geometric Diagram: S-Plane to Z-Plane Correspondence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 360">
<text x="340" y="24" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">S-Plane to Z-Plane Mapping (svg_diagram)</text>

<line x1="60" y1="190" x2="280" y2="190" stroke="#1a1a1a" stroke-width="1" />
<line x1="170" y1="70" x2="170" y2="310" stroke="#1a1a1a" stroke-width="1" />
<text x="180" y="80" font-size="11" fill="#1a1a1a">jw</text>
<text x="270" y="185" font-size="11" fill="#1a1a1a">sigma</text>
<text x="100" y="330" font-size="12" font-weight="bold" fill="#1a1a1a">s-plane</text>
<rect x="65" y="90" width="105" height="200" fill="#dbeafe" opacity="0.5" stroke="none" />
<text x="68" y="105" font-size="9" fill="#1e40af">left-half plane (stable)</text>
<line x1="65" y1="120" x2="170" y2="120" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="30" y="123" font-size="9" fill="#dc2626">ws/2</text>
<line x1="65" y1="260" x2="170" y2="260" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="30" y="263" font-size="9" fill="#dc2626">-ws/2</text>
<circle cx="110" cy="150" r="4" fill="#15803d" />
<circle cx="110" cy="230" r="4" fill="#15803d" />
<text x="60" y="150" font-size="9" fill="#15803d">pole pair</text>

<path d="M 300 190 L 380 190" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrow4)" />
<text x="305" y="180" font-size="11" fill="#1a1a1a">z = e^(sTs)</text>

<circle cx="530" cy="190" r="100" fill="none" stroke="#1a1a1a" stroke-width="1.5" />
<line x1="410" y1="190" x2="650" y2="190" stroke="#1a1a1a" stroke-width="1" />
<line x1="530" y1="70" x2="530" y2="310" stroke="#1a1a1a" stroke-width="1" />
<text x="640" y="185" font-size="11" fill="#1a1a1a">Re</text>
<text x="540" y="80" font-size="11" fill="#1a1a1a">Im</text>
<text x="480" y="330" font-size="12" font-weight="bold" fill="#1a1a1a">z-plane</text>

<text x="420" y="192" font-size="9" fill="`#dc2626`">z=-1 (Nyquist)</text>

<circle cx="430" cy="190" r="3" fill="`#dc2626`" />

<circle cx="560" cy="160" r="4" fill="#15803d" />
<circle cx="560" cy="220" r="4" fill="#15803d" />
<text x="565" y="155" font-size="9" fill="#15803d">mapped pole pair</text>
</svg>

### Practical Uses of the S-to-Z Mapping

**Key Points:**

- **Discrete controller design via emulation:** a controller can be designed entirely in the continuous-time $s$-domain using familiar classical techniques (root locus, frequency response), then converted to discrete-time using a discretization method (Tustin's method is common precisely because it maps the stability regions consistently, though with frequency warping) — this "design in continuous time, then discretize" workflow relies on understanding this mapping's fidelity and limitations.
- **Direct discrete-time design:** alternatively, controllers can be designed directly in the $z$-domain (e.g., discrete pole placement, discrete root locus), in which case the $s$-to-$z$ mapping is used primarily to interpret the resulting $z$-plane pole locations in physically meaningful continuous-time terms (settling time, damping ratio, oscillation frequency) for the engineer's intuition, even though the design itself never leaves the $z$-domain.
- **Choosing sampling rate from desired closed-loop dynamics:** given a target continuous-time natural frequency and damping ratio for closed-loop performance, this mapping (together with the primary strip constraint) provides the theoretical basis for translating that requirement into a minimum required sampling rate.

### Related Topics

- Discrete Transfer Functions and Difference Equations
- Sampling Theorem and Aliasing
- Zero-Order Hold and Discretization Methods
- Discrete-Time Root Locus and Pole Placement
- Tustin's Method and Frequency Warping
- Digital Control Loop Stability Margins
- Discrete-Time Frequency Response Analysis