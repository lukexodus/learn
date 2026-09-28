## Damping Ratio, Natural Frequency, and Pole Location

### Purpose and Context

This topic formalizes the geometric relationship between the s-plane pole locations of a second-order system and the two parameters ($\zeta$, $\omega_n$) that govern its time-domain response. While previous topics derived $\zeta$ and $\omega_n$ from physical parameters and used them to compute performance metrics, this topic focuses specifically on the **s-plane geometry** — how pole position visually encodes damping ratio and natural frequency, forming the geometric foundation for root locus design and pole-placement techniques.

### The s-Plane Pole Location Formula

For the standard second-order characteristic equation $s^2+2\zeta\omega_n s+\omega_n^2=0$, the poles are:

$$s_{1,2} = -\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2} \quad (0\leq\zeta<1)$$

Defining:

$$\sigma = \zeta\omega_n \quad \text{(real part magnitude)}, \qquad \omega_d = \omega_n\sqrt{1-\zeta^2} \quad \text{(imaginary part, damped frequency)}$$

the poles are simply $s_{1,2} = -\sigma \pm j\omega_d$.

### Geometric Interpretation: The Right Triangle

A critical geometric fact follows directly from the Pythagorean relationship between $\sigma$, $\omega_d$, and $\omega_n$:

$$\sigma^2 + \omega_d^2 = (\zeta\omega_n)^2 + \omega_n^2(1-\zeta^2) = \omega_n^2$$

This means: **$\omega_n$ is exactly the distance from the origin to the pole location in the s-plane.** The pole always lies on a circle of radius $\omega_n$ centered at the origin, regardless of $\zeta$.

Additionally, the angle $\theta$ between the pole location and the negative real axis satisfies:

$$\cos\theta = \frac{\sigma}{\omega_n} = \frac{\zeta\omega_n}{\omega_n} = \zeta$$

**This is the single most important geometric relationship in this topic: $\zeta = \cos\theta$, where $\theta$ is measured from the negative real axis to the pole location vector.**

### Diagram: s-Plane Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 320">
<text x="90" y="20" font-size="14" font-family="sans-serif" font-weight="bold">s-Plane Pole Geometry (svg_diagram)</text>
<line x1="40" y1="160" x2="440" y2="160" stroke="black" stroke-width="1.5" />
<line x1="240" y1="30" x2="240" y2="290" stroke="black" stroke-width="1.5" />
<text x="445" y="165" font-size="12">Re</text>
<text x="245" y="35" font-size="12">Im</text>
<circle cx="240" cy="160" r="120" fill="none" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<text x="330" y="240" font-size="11" fill="gray">radius = omega_n</text>
<line x1="240" y1="160" x2="130" y2="90" stroke="red" stroke-width="2" />
<circle cx="130" cy="90" r="4" fill="red" />
<text x="100" y="80" font-size="12" fill="red">pole s1</text>
<line x1="240" y1="160" x2="130" y2="230" stroke="red" stroke-width="2" />
<circle cx="130" cy="230" r="4" fill="red" />
<text x="100" y="248" font-size="12" fill="red">pole s2 (conjugate)</text>
<path d="M 190,160 A 50,50 0 0,0 165,116" fill="none" stroke="blue" stroke-width="1.5" />
<text x="175" y="140" font-size="12" fill="blue">theta</text>
<line x1="130" y1="90" x2="130" y2="160" stroke="green" stroke-width="1" stroke-dasharray="2" />
<text x="60" y="125" font-size="11" fill="green">omega_d</text>
<line x1="130" y1="160" x2="240" y2="160" stroke="purple" stroke-width="1" stroke-dasharray="2" />
<text x="165" y="178" font-size="11" fill="purple">sigma</text>
</svg>

### Constant-Parameter Loci in the s-Plane

This geometric relationship produces three important families of curves, each representing constant values of a key design parameter — the standard graphical vocabulary of root locus and pole-placement design:

| Locus type | Shape in s-plane | Constant parameter |
| --- | --- | --- |
| Radial line from origin | Straight line through origin, angle $\theta=\cos^{-1}\zeta$ | Constant $\zeta$ (constant %OS) |
| Circle centered at origin | Circle of radius $\omega_n$ | Constant $\omega_n$ |
| Vertical line | Vertical line at $\text{Re}(s)=-\sigma$ | Constant $\sigma=\zeta\omega_n$ (constant settling time) |
| Horizontal line | Horizontal line at $\text{Im}(s)=\omega_d$ | Constant $\omega_d$ (constant peak time) |

Since $\%OS$, $t_s$, and $t_p$ (previously derived) depend respectively only on $\zeta$, $\sigma=\zeta\omega_n$, and $\omega_d$, these loci translate design specifications directly into **regions of the s-plane** where acceptable closed-loop poles must lie — the fundamental technique underlying pole-placement and root-locus controller design.

### Diagram: Design Specification Regions

```mermaid
flowchart TD
    A[Max percent overshoot spec] --> B[Minimum zeta required]
    B --> C[Radial line boundary: theta = arccos of zeta]
    D[Max settling time spec] --> E[Minimum sigma = zeta*omega_n required]
    E --> F[Vertical line boundary: Re s greater than -sigma]
    G[Max peak time spec] --> H[Minimum omega_d required]
    H --> I[Horizontal line boundary: Im s greater than omega_d]
    C --> J[Intersection region: acceptable pole locations]
    F --> J
    I --> J
    J --> K[Root locus / pole placement targets this region]
```

### Damping Ratio as a Direct Function of Pole Angle

Since $\zeta=\cos\theta$, specific damping ratios correspond to specific, memorable angles:

| $\zeta$ | $\theta$ (degrees from negative real axis) | Regime |
| --- | --- | --- |
| $0$ | $90°$ | Undamped (pole on imaginary axis) |
| $0.5$ | $60°$ | Underdamped, moderate |
| $0.707$ ($1/\sqrt2$) | $45°$ | Underdamped, standard "good" design target |
| $1.0$ | $0°$ | Critically damped (pole on negative real axis) |

**[Inference]** $\zeta \approx 0.707$ is frequently cited as a common design target in introductory coursework because it corresponds to the maximally flat frequency response in a related frequency-domain sense and gives a reasonable balance between overshoot (~4.3%) and response speed; this is a design convention rather than a universal requirement, and the actual best target always depends on the specific application's tolerance for overshoot versus speed.

### Special Pole Configurations

**$\zeta = 0$ (undamped)**: poles at $s=\pm j\omega_n$, purely imaginary — lies exactly on the imaginary axis, producing sustained undamped oscillation. This is the marginal stability boundary: any pole configuration with $\text{Re}(s)>0$ (poles to the right of this line) is unstable.

**$\zeta = 1$ (critically damped)**: poles collapse to a single repeated real pole at $s=-\omega_n$ — the angle $\theta=0$ places the pole exactly on the negative real axis.

**$\zeta > 1$ (overdamped)**: poles split into two distinct real poles at $s_{1,2} = -\zeta\omega_n\pm\omega_n\sqrt{\zeta^2-1}$, both real and negative but at different distances from the origin — the "circle of radius $\omega_n$" geometric picture no longer directly applies in the same way since both poles are real (this simple circular geometry is specific to the complex-conjugate, underdamped case).

### Worked Example: Reading Pole Location from a Design Specification

Design requirement: percent overshoot $\leq 16\%$ and settling time $\leq 2\ \text{s}$.

**Step 1 — Convert %OS to minimum $\zeta$:**

$$\zeta \geq \frac{-\ln(0.16)}{\sqrt{\pi^2+\ln^2(0.16)}} = \frac{1.833}{\sqrt{9.87+3.36}} \approx 0.5$$

**Step 2 — Convert this to a maximum angle $\theta$:**

$$\theta \leq \cos^{-1}(0.5) = 60°$$

Any pole within $60°$ of the negative real axis (measured from it) satisfies the overshoot requirement.

**Step 3 — Convert settling time to minimum $\sigma$:**

$$t_s \leq 2 \implies \sigma = \zeta\omega_n \geq \frac{4}{2} = 2$$

Any pole with $\text{Re}(s) \leq -2$ satisfies the settling-time requirement.

**Combined region**: the acceptable pole placement region is the wedge bounded by the $60°$ radial lines, intersected with the half-plane $\text{Re}(s)\leq-2$ — this wedge-intersected-with-vertical-line region is a standard graphical construction directly usable in root locus design to select a compensator gain or pole/zero placement.

### Relationship to Physical Parameters (Recap and Consolidation)

Recall from previously established physical derivations (mass-spring-damper, RLC, rotational systems) that $\omega_n$ and $\zeta$ arise directly from physical component values:

$$\omega_n = \sqrt{\frac{k}{m}} \ (\text{mechanical}), \quad \omega_n=\frac{1}{\sqrt{LC}}\ (\text{electrical}), \quad \zeta = \frac{b}{2\sqrt{mk}}\ (\text{mechanical}), \quad \zeta = \frac{R}{2}\sqrt{\frac{C}{L}}\ (\text{electrical})$$

The pole-location geometry established in this topic is the universal downstream consequence of these physical parameters, regardless of which physical domain produced them — this is precisely why the s-plane analysis techniques developed here apply identically across all the mechanical, electrical, and electromechanical systems previously derived.

### Common Pitfalls

- **Confusing $\sigma$ (real part) with $\omega_n$ (distance from origin)**: these are related but distinct — $\sigma=\zeta\omega_n$ only equals $\omega_n$ when $\zeta=1$.
- **Applying the $\omega_n$-as-radius geometric picture to overdamped systems**: this circular relationship is specific to complex-conjugate (underdamped) poles; overdamped systems have two separate real poles not related by this circle.
- **Measuring $\theta$ from the wrong reference axis**: $\theta$ is conventionally measured from the **negative** real axis, not the positive real axis or the imaginary axis — sign/direction errors here directly invalidate the $\zeta=\cos\theta$ relationship.
- **Assuming a single "ideal" $\zeta$ value applies universally**: while $\zeta\approx0.707$ is a common textbook default, actual target damping ratio should be derived from the specific application's overshoot tolerance, not applied as a blanket rule.

**Related Topics**

- Second-order system response (source of the $\zeta$, $\omega_n$ metric derivations used here)
- Root locus design and pole-placement techniques
- Partial fraction expansion for system response
- Stability analysis and the Routh-Hurwitz criterion (right-half-plane pole boundary)
- Frequency response and Bode plots (resonant peak relationship to $\zeta$)
- Dominant pole approximation for higher-order systems