## Vibration Isolation and Transmissibility

### Overview

Vibration isolation is the practice of reducing the transmission of vibratory forces or motion between a source and a receiver, typically achieved by introducing a resilient element (an isolator, such as a spring or elastomeric mount) between the two. Transmissibility is the quantitative measure used to evaluate isolator effectiveness, expressing the ratio of vibration transmitted through the isolator to the vibration input at the source. Two complementary isolation scenarios are commonly analyzed: **force isolation** (where a vibrating machine must be prevented from transmitting force to its supporting structure) and **motion isolation** (where a sensitive instrument or occupant must be protected from vibration originating in its supporting base).

### Key Points

- Transmissibility $T_r$ quantifies the fraction of force or motion transmitted through an isolation system relative to the input.
- Effective isolation ($T_r < 1$) is achieved only when the frequency ratio $r = \omega/\omega_n$ exceeds $\sqrt{2}$.
- For $r < \sqrt{2}$ (including resonance at $r=1$), the isolator **amplifies** rather than reduces transmitted vibration.
- Increasing damping improves performance near resonance but **reduces** isolation effectiveness at high frequency ratios — a fundamental trade-off in isolator design.

### Force Transmissibility (Force Isolation)

Consider a machine of mass $m$ generating a harmonic disturbing force $F_0\sin(\omega t)$ (e.g., from rotating unbalance), mounted on an isolator of stiffness $k$ and damping coefficient $c$ connecting it to a rigid foundation. The steady-state force transmitted to the foundation through the spring and damper is:

$$F_T = kx + c\dot{x}$$

Using the previously derived steady-state response $x(t) = X\sin(\omega t - \phi)$, the transmitted force amplitude, after combining the spring and damping contributions (which are 90° out of phase with each other), works out to:

$$F_{T,max} = kX\sqrt{1 + (2\zeta r)^2}$$

The **transmissibility** is defined as the ratio of transmitted force amplitude to applied force amplitude:

$$T_r = \dfrac{F_{T,max}}{F_0} = \sqrt{\dfrac{1+(2\zeta r)^2}{(1-r^2)^2+(2\zeta r)^2}}$$

where $r = \omega/\omega_n$ is the frequency ratio and $\zeta$ is the damping ratio of the isolation mount.

### Diagram: Force Isolation System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<text x="250" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Force Isolation of a Vibrating Machine (svg_diagram)</text>
<rect x="150" y="70" width="140" height="80" fill="#dbe9f7" stroke="black" stroke-width="2" />
<text x="220" y="115" font-size="14" text-anchor="middle" font-weight="bold">Machine, m</text>
<text x="220" y="65" font-size="12" text-anchor="middle">F0 sin(ωt) — internal excitation</text>

<polyline points="170,150 170,165 190,170 170,180 190,190 170,200 170,215" fill="none" stroke="black" stroke-width="2" />
<polyline points="270,150 270,165 290,170 270,180 290,190 270,200 270,215" fill="none" stroke="black" stroke-width="2" />
<text x="140" y="185" font-size="12">k, c</text>
<text x="300" y="185" font-size="12">k, c</text>

<rect x="120" y="215" width="200" height="20" fill="#999" stroke="black" stroke-width="2" />
<g stroke="#333" stroke-width="1.2">
<line x1="140" y1="235" x2="130" y2="248" />
<line x1="170" y1="235" x2="160" y2="248" />
<line x1="200" y1="235" x2="190" y2="248" />
<line x1="230" y1="235" x2="220" y2="248" />
<line x1="260" y1="235" x2="250" y2="248" />
<line x1="290" y1="235" x2="280" y2="248" />
</g>
<text x="220" y="270" font-size="12" text-anchor="middle">Rigid Foundation</text>
<line x1="220" y1="215" x2="220" y2="255" stroke="red" stroke-width="2" marker-end="url(#arrow6)" />
<text x="240" y="260" font-size="11" fill="red">F_T (transmitted)</text>
</svg>

### Motion Transmissibility (Base/Support Isolation)

The complementary scenario involves an instrument or mass $m$ mounted on an isolator, where the **base or support** undergoes prescribed harmonic motion $y(t) = Y\sin(\omega t)$ (e.g., a sensitive instrument mounted on a vibrating floor, or a vehicle suspension responding to road roughness). The quantity of interest is the ratio of the mass's absolute motion amplitude $X$ to the base motion amplitude $Y$.

Remarkably, this **motion transmissibility** has the **exact same mathematical form** as force transmissibility:

$$T_r = \dfrac{X}{Y} = \sqrt{\dfrac{1+(2\zeta r)^2}{(1-r^2)^2+(2\zeta r)^2}}$$

This equivalence — known as the reciprocity of force and motion transmissibility — means that a single transmissibility curve and formula serves both isolation design contexts: protecting a foundation from a vibrating source (force isolation), and protecting a sensitive mass from a vibrating base (motion isolation).

### Diagram: Motion Isolation System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<text x="250" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Motion Isolation of a Sensitive Mass (svg_diagram)</text>
<rect x="150" y="60" width="140" height="70" fill="#dbe9f7" stroke="black" stroke-width="2" />
<text x="220" y="100" font-size="14" text-anchor="middle" font-weight="bold">Instrument, m</text>
<polyline points="170,130 170,145 190,150 170,160 190,170 170,180 170,195" fill="none" stroke="black" stroke-width="2" />
<polyline points="270,130 270,145 290,150 270,160 290,170 270,180 270,195" fill="none" stroke="black" stroke-width="2" />
<text x="140" y="165" font-size="12">k, c</text>
<text x="300" y="165" font-size="12">k, c</text>
<rect x="120" y="195" width="200" height="20" fill="#999" stroke="black" stroke-width="2" />
<text x="220" y="240" font-size="12" text-anchor="middle">Vibrating Base: y(t) = Y sin(ωt)</text>
<line x1="220" y1="195" x2="220" y2="250" stroke="blue" stroke-width="2" marker-end="url(#arrow7)" />
</svg>

### The Critical Isolation Threshold: $r = \sqrt{2}$

Examining the transmissibility formula reveals a critical frequency ratio at which $T_r = 1$ **regardless of damping ratio**:

$$T_r = 1 \quad \Rightarrow \quad r = \sqrt{2}$$

This can be verified by setting $T_r = 1$ in the formula and solving:

$$1 + (2\zeta r)^2 = (1-r^2)^2 + (2\zeta r)^2$$



$$1 = (1-r^2)^2 \quad \Rightarrow \quad 1 - r^2 = \pm 1 \quad \Rightarrow \quad r^2 = 0 \text{ or } r^2 = 2$$

The non-trivial solution $r = \sqrt{2} \approx 1.414$ is the universal crossover point, common to all transmissibility curves regardless of damping level. This threshold divides the transmissibility curve into two fundamentally different regimes:

- **$r < \sqrt{2}$: Amplification region** — transmitted force/motion exceeds the input ($T_r > 1$), reaching a peak near resonance ($r \approx 1$).
- **$r > \sqrt{2}$: Isolation region** — transmitted force/motion is reduced below the input ($T_r < 1$), which is the design goal of any effective vibration isolator.

### The Damping Trade-off in the Isolation Region

A defining and somewhat counterintuitive characteristic of vibration isolation is that **in the isolation region ($r > \sqrt{2}$), increasing damping ratio $\zeta$ actually worsens isolation performance** (increases $T_r$, though it still remains below 1). This is the opposite of the amplification region, where higher damping is beneficial in reducing peak resonant response.

This creates a fundamental **design trade-off**:

- **Low damping** is desirable for good high-frequency isolation performance (low $T_r$ at large $r$).
- **Higher damping** is desirable for limiting the amplitude during transient passage through resonance (e.g., during machine startup/shutdown, when the forcing frequency sweeps through $r=1$ before reaching its steady operating value).

Isolator selection therefore typically involves a compromise between these competing requirements, often resolved by selecting a **moderate damping ratio** (commonly cited practical values fall in a low range, though the specific optimal value is application-dependent) that limits resonant amplitude during transient startup while still providing adequate isolation at the intended steady operating frequency ratio.

**[Inference]** The specific damping ratio range considered "moderate" or optimal varies by isolator type (rubber, elastomeric, air spring, metal spring with separate damper) and application; general vibration engineering references commonly suggest damping ratios in the range of roughly 0.05 to 0.2 for typical isolation mounts, balancing startup transient control against steady-state isolation efficiency, though exact values depend on the specific machine and isolator design standard being followed.

### Diagram: Transmissibility Curve Regions

```mermaid
flowchart LR
    A["r = 0 (Tr = 1, rigid connection behavior)"] --> B["0 less than r less than 1: Tr greater than 1, rising"]
    B --> C["r = 1: Resonance peak, Tr maximum, highly damping-dependent"]
    C --> D["1 less than r less than sqrt(2): Tr greater than 1, falling"]
    D --> E["r = sqrt(2): Tr = 1 for all damping ratios - universal crossover"]
    E --> F["r greater than sqrt(2): Isolation region, Tr less than 1"]
    F --> G["As r increases further: Tr continues decreasing, isolator effectiveness improves"]
```

### Isolation Efficiency

Isolator performance is often expressed in terms of **percent isolation** (or isolation efficiency), defined as:

$$\text{Isolation \%} = (1 - T_r) \times 100\%$$

For example, a transmissibility of $T_r = 0.1$ corresponds to 90% isolation efficiency, meaning only 10% of the input force or motion is transmitted through the isolator.

### Worked Example: Force Isolation Design

A rotating machine of mass $m = 100\ \text{kg}$ operates at $1800\ \text{RPM}$ and must be isolated so that no more than 15% of the disturbing force is transmitted to the foundation ($T_r \leq 0.15$). Assume negligible damping ($\zeta \approx 0$) for the isolator (a common simplifying assumption for simple undamped isolator mounts).

**Operating frequency:**

$$\omega = 1800 \times \dfrac{2\pi}{60} = 188.5\ \text{rad/s}$$

**With $\zeta \approx 0$, the transmissibility formula simplifies to:**

$$T_r = \dfrac{1}{|1-r^2|} \quad \text{(for } r > \sqrt{2}\text{)}$$

Setting $T_r = 0.15$:

$$0.15 = \dfrac{1}{r^2-1} \quad \Rightarrow \quad r^2 - 1 = \dfrac{1}{0.15} = 6.667 \quad \Rightarrow \quad r^2 = 7.667 \quad \Rightarrow \quad r = 2.769$$

**Required natural frequency:**

$$\omega_n = \dfrac{\omega}{r} = \dfrac{188.5}{2.769} = 68.08\ \text{rad/s}$$

**Required isolator stiffness:**

$$k = m\omega_n^2 = 100 \times (68.08)^2 = 100 \times 4634.9 = 463{,}490\ \text{N/m}$$

**Corresponding static deflection** (useful cross-check via the static deflection method):

$$\delta_{st} = \dfrac{mg}{k} = \dfrac{100 \times 9.81}{463{,}490} = 2.117\ \text{mm}$$

This example illustrates the typical isolator design procedure: starting from a required transmissibility and known operating frequency, work backward to determine the necessary isolator stiffness (and hence the mount's static deflection), a value that would then be cross-referenced against commercially available isolator products with matching load capacity and stiffness characteristics.

### Diagram: Isolator Design Procedure

```mermaid
flowchart TD
    A[Identify operating/disturbance frequency omega] --> B[Specify target transmissibility Tr]
    B --> C[Select or estimate isolator damping ratio zeta]
    C --> D[Solve transmissibility equation for required frequency ratio r]
    D --> E[Compute required natural frequency: omega_n = omega / r]
    E --> F[Compute required isolator stiffness: k = m * omega_n^2]
    F --> G[Compute resulting static deflection: delta_st = m*g / k]
    G --> H[Select or specify commercial isolator matching k, damping, and load capacity]
```

### Types of Isolators and Practical Considerations

- **Metal coil springs**: Very low inherent damping, excellent for low-frequency isolation, but may require an auxiliary damper to control resonant transients during startup/shutdown.
- **Elastomeric (rubber) mounts**: Moderate inherent damping combined with elasticity, widely used due to compactness and combined spring-damper behavior in a single component.
- **Air springs (pneumatic isolators)**: Capable of very low natural frequencies (useful for isolating very low-frequency disturbances) with adjustable stiffness via air pressure, commonly used in precision equipment isolation and vehicle suspensions.
- **Wire rope isolators**: Provide isolation with significant damping and are effective across multiple degrees of freedom, often used in shock and multi-axis vibration environments.

**[Unverified]** The specific selection among isolator types for a given application depends on load capacity, required natural frequency, environmental conditions (temperature, chemical exposure), and cost constraints that are highly application-specific and are typically determined via manufacturer specification sheets rather than generic formulas alone.

### Common Design Pitfalls

- **Insufficient frequency separation**: Selecting an isolator with $\omega_n$ too close to the operating frequency $\omega$, resulting in operation near or within the amplification region rather than true isolation ($r > \sqrt{2}$).
- **Ignoring transient startup/shutdown**: A system isolated correctly for steady-state operation may still experience significant resonant amplification while passing through $r=1$ during startup and shutdown, particularly for machines with slow spin-up (e.g., large rotating equipment), requiring either adequate damping or rapid pass-through to limit transient buildup.
- **Neglecting multiple excitation frequencies**: Real machinery often generates disturbances at multiple frequencies (fundamental rotational speed plus harmonics); isolator design should verify adequate transmissibility across all significant excitation frequencies, not just the primary one.

### Conclusion

Vibration isolation relies on introducing a resilient mounting between a vibration source and a receiver, with effectiveness quantified by the transmissibility ratio $T_r$. The universal crossover point at $r = \sqrt{2}$ — where transmissibility equals unity regardless of damping — defines the boundary between the amplification region (where isolation should be avoided) and the true isolation region (where the isolator successfully reduces transmitted force or motion). The inherent trade-off between damping's beneficial effect near resonance and its detrimental effect on high-frequency isolation performance is a central and unavoidable consideration in practical isolator selection, requiring designers to balance transient resonance control against steady-state isolation efficiency for the specific operating conditions of the system.

**Related Topics**

- Forced vibration and resonance (magnification factor, phase behavior)
- Dynamic vibration absorbers and tuned mass dampers
- Rotating unbalance as a source of forced vibration
- Shock isolation and transient vibration response
- Selection and specification of commercial vibration isolation mounts