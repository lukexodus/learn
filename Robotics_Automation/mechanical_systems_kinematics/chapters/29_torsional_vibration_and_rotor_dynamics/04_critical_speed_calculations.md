## Critical Speed Calculations

### Overview

Critical speed calculations determine the rotational speeds at which a rotating shaft system experiences resonant lateral (whirling) vibration, where the excitation frequency arising from rotation coincides with one of the shaft's natural transverse (bending) frequencies. Accurately calculating critical speed is essential for safe rotating machinery design, since sustained operation near a critical speed can produce dangerously large lateral deflections. This topic surveys the primary calculation methods, ranging from simple single-disk formulas to energy-based approximations for multi-mass and distributed-mass shaft systems.

### Key Points

- For a single disk on a massless shaft, critical speed equals the shaft's lateral natural frequency: $\omega_c = \sqrt{k/m}$.
- The **static deflection method** provides a fast and practically convenient way to estimate critical speed from a shaft's static sag under its own weight or attached loads.
- **Dunkerley's method** provides an approximate lower-bound estimate of the first (lowest) critical speed for shafts carrying multiple discrete masses.
- **Rayleigh's method** provides an approximate upper-bound estimate of critical speed, particularly useful for shafts with distributed mass or multiple loads, using an assumed deflection shape.

### Critical Speed for a Single Disk on a Massless Shaft

For a single disk of mass $m$ mounted on a shaft of lateral (bending) stiffness $k$, treating the shaft itself as massless, the critical speed is identical in form to the natural frequency of a simple SDOF system:

$$\omega_c = \sqrt{\dfrac{k}{m}}$$



$$N_c = \dfrac{60\omega_c}{2\pi} \quad \text{(RPM)}$$

For a simply supported shaft of length $L$ carrying a single disk at the midspan, with shaft modulus of elasticity $E$ and area moment of inertia $I$, the lateral stiffness at the midpoint is:

$$k = \dfrac{48EI}{L^3}$$

giving:

$$\omega_c = \sqrt{\dfrac{48EI}{mL^3}}$$

For a disk located at a general position (distance $a$ from one support, $b$ from the other, with $a+b=L$) on a simply supported shaft, the stiffness at that point is:

$$k = \dfrac{3EIL}{a^2b^2}$$

### Diagram: Single Disk on Simply Supported Shaft (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 220">
<text x="240" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Single Disk on Simply Supported Shaft (svg_diagram)</text>

<polygon points="60,160 80,160 70,140" fill="#555" />
<polygon points="400,160 420,160 410,140" fill="#555" />

<line x1="70" y1="140" x2="410" y2="140" stroke="black" stroke-width="4" />

<ellipse cx="240" cy="120" rx="18" ry="40" fill="#dbe9f7" stroke="black" stroke-width="2.5" />
<text x="240" y="125" font-size="12" text-anchor="middle" font-weight="bold">m</text>

<text x="150" y="175" font-size="12" text-anchor="middle">a</text>

<text x="330" y="175" font-size="12" text-anchor="middle">b</text>

<line x1="70" y1="180" x2="240" y2="180" stroke="#666" stroke-width="1" />

<line x1="240" y1="180" x2="410" y2="180" stroke="#666" stroke-width="1" />

</svg>

### Static Deflection Method

A practically convenient method for estimating critical speed exploits the relationship between stiffness and static deflection under the disk's own weight. If $\delta_{st}$ is the static deflection of the shaft at the disk location due to the disk's weight $mg$:

$$k = \dfrac{mg}{\delta_{st}}$$

Substituting into the critical speed expression:

$$\omega_c = \sqrt{\dfrac{k}{m}} = \sqrt{\dfrac{g}{\delta_{st}}}$$



$$N_c = \dfrac{60}{2\pi}\sqrt{\dfrac{g}{\delta_{st}}} \quad \text{(RPM)}$$

This method is valuable because static deflection is often easier to measure or calculate directly (using standard beam deflection formulas) than stiffness itself, and it directly parallels the natural frequency estimation technique used for translational SDOF systems.

### Multiple Discrete Masses on a Shaft — Dunkerley's Method

For a shaft carrying **multiple discrete disks or loads** at different locations, an exact analytical solution requires solving the full eigenvalue problem for the multi-degree-of-freedom system. However, **Dunkerley's empirical formula** provides a fast and reasonably reliable approximate estimate of the **lowest (first) critical speed**:

$$\dfrac{1}{N_c^2} \approx \dfrac{1}{N_{c1}^2} + \dfrac{1}{N_{c2}^2} + \cdots + \dfrac{1}{N_{cn}^2}$$

where $N_{ci}$ is the critical speed that would result if **only mass $i$** were present on the shaft (all other masses removed), calculated individually using the single-disk formula (via the static deflection method, using the deflection at mass $i$'s own location due to its own weight alone).

**Key characteristic:** Dunkerley's method **underestimates** the true first critical speed (a conservative, lower-bound approximation), making it a safe (if approximate) design tool, since the actual critical speed will generally be somewhat higher than the Dunkerley estimate.

### Diagram: Dunkerley's Method Concept

```mermaid
flowchart TD
    A[Shaft with multiple discrete masses m1, m2, ..., mn at various locations] --> B[Consider each mass acting alone on the shaft]
    B --> C[Compute individual critical speed Nc_i for each mass alone using static deflection method]
    C --> D[Combine using Dunkerley's formula: 1/Nc^2 approx sum of 1/Nc_i^2]
    D --> E[Obtain approximate lowest critical speed Nc]
    E --> F[Result is a conservative lower-bound estimate of true first critical speed]
```

### Worked Example: Dunkerley's Method

A shaft carries two discrete masses. Considered individually, mass 1 alone would produce a critical speed of $N_{c1} = 1800\ \text{RPM}$, and mass 2 alone would produce $N_{c2} = 2400\ \text{RPM}$.

$$\dfrac{1}{N_c^2} \approx \dfrac{1}{1800^2} + \dfrac{1}{2400^2} = \dfrac{1}{3{,}240{,}000} + \dfrac{1}{5{,}760{,}000}$$



$$\dfrac{1}{N_c^2} \approx 3.086\times10^{-7} + 1.736\times10^{-7} = 4.822\times10^{-7}$$



$$N_c \approx \sqrt{\dfrac{1}{4.822\times10^{-7}}} = \sqrt{2{,}073{,}827} \approx 1440.1\ \text{RPM}$$

As expected, this combined estimate ($1440.1\ \text{RPM}$) is **lower** than either individual critical speed value, consistent with the known conservative (underestimating) tendency of Dunkerley's method.

### Distributed Mass and Shaft Self-Weight — Rayleigh's Method

For shafts with **distributed mass** (including the shaft's own self-weight, which is often significant relative to attached disk masses in longer or heavier shafts), **Rayleigh's energy method** provides an approximate but generally accurate estimate of critical speed by assuming a deflection shape (typically the static deflection curve under gravity load) and equating maximum kinetic and potential energy.

**General Rayleigh formula for a shaft with distributed weight and discrete point loads:**

$$\omega_c^2 = \dfrac{g\displaystyle\sum_{i=1}^{n} W_i y_i}{\displaystyle\sum_{i=1}^{n} W_i y_i^2}$$

where $W_i$ is the weight (self-weight portion or discrete disk weight) acting at location $i$, and $y_i$ is the **static deflection** at that same location $i$ due to the combined loading of the entire shaft (self-weight plus all attached masses). This formulation effectively discretizes a distributed-mass problem into a summation over multiple representative points along the shaft, using the static deflection curve as the assumed vibration mode shape.

**Corresponding critical speed:**

$$N_c = \dfrac{60}{2\pi}\sqrt{\dfrac{g\sum W_i y_i}{\sum W_i y_i^2}}$$

**Key characteristic:** Unlike Dunkerley's method, Rayleigh's method provides an **upper-bound approximation** — the calculated critical speed will generally be slightly **higher** than the true value, with accuracy depending on how closely the assumed deflection shape (typically the static gravity-loaded shape) approximates the true dynamic mode shape.

### Diagram: Rayleigh's Method for Distributed Shaft Loading

```mermaid
flowchart TD
    A[Shaft with self-weight and/or multiple discrete loads] --> B[Divide shaft into representative points/segments with weights Wi]
    B --> C[Compute static deflection yi at each point due to combined total loading]
    C --> D[Compute sum of Wi*yi and sum of Wi*yi^2]
    D --> E[Apply Rayleigh formula: omega_c^2 = g * sum(Wi*yi) / sum(Wi*yi^2)]
    E --> F[Obtain approximate critical speed, upper-bound estimate]
```

### Worked Example: Rayleigh's Method with Two Point Loads

A shaft carries two discrete loads: $W_1 = 400\ \text{N}$ with static deflection $y_1 = 1.2\ \text{mm}$ at its location, and $W_2 = 600\ \text{N}$ with static deflection $y_2 = 1.8\ \text{mm}$ at its location (both deflections computed under the combined loading of both weights acting simultaneously).

**Numerator sum:**

$$\sum W_i y_i = (400 \times 1.2\times10^{-3}) + (600 \times 1.8\times10^{-3}) = 0.48 + 1.08 = 1.56\ \text{N·m}$$

**Denominator sum:**

$$\sum W_i y_i^2 = (400 \times (1.2\times10^{-3})^2) + (600\times(1.8\times10^{-3})^2)$$



$$= (400 \times 1.44\times10^{-6}) + (600\times3.24\times10^{-6}) = 5.76\times10^{-4} + 1.944\times10^{-3} = 2.520\times10^{-3}\ \text{N·m}^2$$

**Critical speed:**

$$\omega_c^2 = \dfrac{9.81 \times 1.56}{2.520\times10^{-3}} = \dfrac{15.30}{2.520\times10^{-3}} = 6071.6$$



$$\omega_c = \sqrt{6071.6} = 77.92\ \text{rad/s}$$



$$N_c = \dfrac{60\times77.92}{2\pi} = \dfrac{4675.2}{6.283} = 744.1\ \text{RPM}$$

### Bracketing the True Critical Speed

Since Dunkerley's method underestimates and Rayleigh's method overestimates the true first critical speed, applying **both methods to the same system** provides a useful practical bracket, with the true critical speed expected to lie somewhere between the two calculated values:

$$N_{c,Dunkerley} \leq N_{c,true} \leq N_{c,Rayleigh}$$

This bracketing approach is a valuable engineering check, particularly for preliminary design calculations where a full finite element or detailed eigenvalue analysis may not yet be warranted.

### Effect of Shaft End Conditions on Stiffness

The specific formula used for shaft lateral stiffness $k$ (or equivalently, static deflection $\delta_{st}$) depends critically on the shaft's **end support conditions**, since this determines the beam deflection formula to be applied:

| End Condition | Stiffness Formula (central point load, length $L$) |
| --- | --- |
| Simply supported both ends | $k = \dfrac{48EI}{L^3}$ |
| Fixed (cantilever), load at free end | $k = \dfrac{3EI}{L^3}$ |
| Fixed both ends, central load | $k = \dfrac{192EI}{L^3}$ |

**[Unverified]** These specific numerical coefficients follow from standard Euler-Bernoulli beam deflection theory under idealized boundary conditions; real bearing supports may not perfectly correspond to the idealized "simply supported" or "fixed" conditions assumed in these formulas, and some engineering judgment or more detailed bearing stiffness modeling may be needed for highly accurate results in practice.

### Higher Critical Speeds

While the discussion above focuses primarily on the **first (lowest) critical speed** — generally the most practically important, since it is the first resonant condition encountered during shaft speed startup — shafts with distributed mass or multiple discrete masses possess **multiple critical speeds** (analogous to the multiple natural frequencies of a multi-degree-of-freedom system), corresponding to higher-order lateral vibration mode shapes. Both Dunkerley's and the basic Rayleigh method described here are specifically formulated to estimate the **first** critical speed only; estimating higher critical speeds generally requires more advanced techniques (such as full eigenvalue analysis of the multi-mass or continuous system, or more refined Rayleigh-Ritz approaches using multiple assumed shape functions).

### Diagram: Critical Speed Estimation Workflow

```mermaid
flowchart TD
    A[Characterize shaft: single disk, multiple discrete masses, or distributed mass?] --> B{System type?}
    B -- Single disk, massless shaft --> C[Direct formula: omega_c = sqrt(k/m)]
    B -- Single disk, deflection known/measurable --> D[Static deflection method: omega_c = sqrt(g/delta_st)]
    B -- Multiple discrete masses --> E[Dunkerley's Method: lower-bound estimate]
    B -- Distributed mass or combined loading --> F[Rayleigh's Method: upper-bound estimate]
    E --> G[Optionally cross-check with Rayleigh's method for bracketing]
    F --> G
    G --> H{Higher critical speeds needed?}
    H -- Yes --> I[Full eigenvalue analysis or advanced Rayleigh-Ritz required]
    H -- No, first critical speed sufficient --> J[Proceed with obtained estimate for design margin verification]
```

### Design Margin and Practical Speed Ranges

Standard machinery design practice typically requires the **operating speed range** to maintain adequate separation from calculated critical speeds, commonly expressed as a percentage margin (e.g., operating speed kept below some fraction of the first critical speed, or well above it for machines designed to run supercritically). **[Inference]** The specific numerical margin considered acceptable varies by industry, machine type, and relevant engineering standard or code; general practice favors either operating comfortably below the first critical speed (subcritical design) or, for higher-speed machines, rapidly accelerating through the critical speed range during startup to operate supercritically (relying on the self-centering behavior of whirling shafts above critical speed), rather than sustained operation anywhere near a critical speed.

### Conclusion

Critical speed calculations determine the rotational speeds at which a shaft system's lateral vibration natural frequency coincides with its rotational speed, producing resonant whirling behavior. The choice of calculation method — direct formula for simple single-disk systems, the convenient static deflection method, Dunkerley's conservative lower-bound approximation for multiple discrete masses, or Rayleigh's upper-bound energy method for distributed-mass systems — depends on the complexity of the shaft-mass configuration being analyzed. Using Dunkerley's and Rayleigh's methods together to bracket the true critical speed provides a practical and widely used engineering approach for preliminary design verification, ensuring that a rotating machine's operating speed range maintains adequate separation from its critical speeds to avoid the excessive vibration amplitudes associated with whirling resonance.

**Related Topics**

- Whirling of rotating shafts and the self-centering phenomenon above critical speed
- Natural frequency calculation methods (Dunkerley's and Rayleigh's methods in the translational context)
- Torsional vibration of single and multi-rotor systems
- Rotor balancing and allowable residual unbalance
- Finite element analysis of rotor-bearing systems for multi-mode critical speed prediction