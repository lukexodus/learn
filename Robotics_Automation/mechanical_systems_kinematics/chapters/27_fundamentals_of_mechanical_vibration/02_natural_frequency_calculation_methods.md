## Natural Frequency Calculation Methods


### Overview

Natural frequency is the frequency at which a system oscillates when disturbed from equilibrium and left to vibrate freely, without external forcing or damping. Determining natural frequency accurately is central to mechanical design, since operating a system near its natural frequency can lead to resonance and potentially catastrophic amplification of vibration amplitude. Several analytical and semi-analytical methods exist for calculating natural frequency, each suited to different levels of system complexity, from simple lumped-parameter models to continuous elastic bodies.

### Key Points

- The most direct method solves the equation of motion for a lumped mass-spring system: $\omega_n = \sqrt{k/m}$.
- **Rayleigh's Method** uses energy conservation to estimate natural frequency, particularly useful for continuous or distributed-mass systems.
- **Equivalent system methods** reduce complex multi-element systems to a single equivalent mass and stiffness.
- For continuous systems (beams, shafts, plates), natural frequency is obtained from the solution of governing partial differential equations, yielding an infinite series of natural frequencies (modes).

### Method 1: Direct Equation of Motion (Newton's Second Law)

For a simple single degree of freedom (SDOF) mass-spring system, applying Newton's second law to the free body yields:

$$m\ddot{x} + kx = 0$$

The natural circular frequency follows directly:

$$\omega_n = \sqrt{\dfrac{k}{m}} \quad \text{(rad/s)}, \qquad f_n = \dfrac{1}{2\pi}\sqrt{\dfrac{k}{m}} \quad \text{(Hz)}$$

This method is exact for true lumped-parameter systems (rigid mass on a massless spring) but requires modification when the spring itself has non-negligible mass, or when multiple elastic and inertial elements are combined.

### Method 2: Static Deflection Method

For systems where a mass rests on or is suspended by an elastic element, the natural frequency can be computed directly from the **static deflection** $\delta_{st}$ caused by the weight of the mass under gravity:

$$k = \dfrac{mg}{\delta_{st}}$$

Substituting into the natural frequency formula:

$$\omega_n = \sqrt{\dfrac{k}{m}} = \sqrt{\dfrac{g}{\delta_{st}}}$$



$$f_n = \dfrac{1}{2\pi}\sqrt{\dfrac{g}{\delta_{st}}}$$

This is a particularly convenient experimental method: rather than measuring stiffness $k$ directly, one need only measure the static sag of a structure or support under a known load, making it widely used for quick estimation of natural frequency in machine foundations, vehicle suspensions, and structural supports.

### Method 3: Rayleigh's Energy Method

Rayleigh's method is based on the principle of **conservation of energy**: for an undamped system undergoing simple harmonic motion, the maximum kinetic energy (occurring at the equilibrium position, where velocity is maximum) must equal the maximum potential energy (occurring at maximum displacement, where velocity is zero).

$$T_{max} = V_{max}$$

**General procedure:**

1. Assume a reasonable deflection shape (mode shape) consistent with the system's boundary conditions.
2. Express displacement as $x(t) = X\sin(\omega_n t)$ everywhere in the system, scaled by the assumed shape function.
3. Compute maximum kinetic energy $T_{max}$ (in terms of $\omega_n^2$) and maximum potential energy $V_{max}$ using the assumed shape.
4. Equate $T_{max} = V_{max}$ and solve for $\omega_n^2$.

**General form:**

$$\omega_n^2 = \dfrac{V_{max}}{T_{max}/\omega_n^2} = \dfrac{\text{Equivalent stiffness}}{\text{Equivalent mass}}$$

Rayleigh's method is especially valuable for systems with **distributed mass** (such as a beam with its own self-mass, or a spring with non-negligible mass), where a simple point-mass model would be inaccurate. The method gives an **upper-bound approximation** to the true fundamental natural frequency, with accuracy dependent on how closely the assumed shape function matches the true mode shape.

**[Inference]** The "upper bound" property of Rayleigh's method is a well-established mathematical result of the Rayleigh quotient formulation, valid when the assumed shape satisfies the system's geometric boundary conditions; if boundary conditions are only approximately satisfied, this strict upper-bound guarantee may not hold precisely.

### Example: Spring with Mass Included (Rayleigh's Method Applied)

For a spring of mass $m_s$ and stiffness $k$, supporting a lumped end mass $m$, assuming the spring's velocity varies linearly along its length (from zero at the fixed end to maximum at the free end):

$$T_{max} = \dfrac{1}{2}m\dot{x}_{max}^2 + \dfrac{1}{2}\left(\dfrac{m_s}{3}\right)\dot{x}_{max}^2$$



$$V_{max} = \dfrac{1}{2}kX^2$$

This yields the well-known correction for spring mass effects:

$$\omega_n = \sqrt{\dfrac{k}{m + \dfrac{m_s}{3}}}$$

This result — that one-third of the spring's mass should be added to the lumped mass — is a classic application of Rayleigh's method and demonstrates how distributed inertia can be approximated within an equivalent lumped-parameter framework.

### Method 4: Equivalent Mass-Spring Reduction

For systems with multiple springs and/or multiple masses connected through rigid links, levers, or gear trains, the system is reduced to a single equivalent mass $m_{eq}$ and equivalent stiffness $k_{eq}$ using **energy equivalence**: the kinetic and potential energy of the equivalent single-DOF system must match the total kinetic and potential energy of the actual system, expressed in terms of a single reference coordinate.

$$\omega_n = \sqrt{\dfrac{k_{eq}}{m_{eq}}}$$

**Common equivalent stiffness combinations:**

| Configuration | Formula |
| --- | --- |
| Springs in series | $\dfrac{1}{k_{eq}} = \dfrac{1}{k_1} + \dfrac{1}{k_2} + \cdots$ |
| Springs in parallel | $k_{eq} = k_1 + k_2 + \cdots$ |

**Common equivalent mass for geared/lever systems:** for a mass $m_2$ connected through a lever arm ratio $n = a/b$ or gear ratio $n$ relative to the reference coordinate, the equivalent mass referred to the reference point is:

$$m_{eq} = m_1 + n^2 m_2$$

This follows from equating kinetic energies: $\frac{1}{2}m_2 v_2^2 = \frac{1}{2}m_2(n v_1)^2 = \frac{1}{2}(n^2 m_2)v_1^2$.

### Method 5: Continuous System (Distributed Parameter) Approach

For elements where mass and elasticity are inherently distributed (beams, shafts, strings, plates), the equation of motion is a **partial differential equation** rather than an ordinary one. For example, the transverse vibration of a uniform beam is governed by:

$$EI\dfrac{\partial^4 y}{\partial x^4} + \rho A\dfrac{\partial^2 y}{\partial t^2} = 0$$

where $E$ = modulus of elasticity, $I$ = area moment of inertia, $\rho$ = material density, $A$ = cross-sectional area.

Applying separation of variables and boundary conditions yields an **infinite set of natural frequencies** $\omega_{n,i}$, each associated with a distinct mode shape. For a simply supported beam of length $L$, the natural frequencies are:

$$\omega_{n,i} = \left(\dfrac{i\pi}{L}\right)^2\sqrt{\dfrac{EI}{\rho A}}, \quad i = 1, 2, 3, \ldots$$

This method provides exact results for idealized continuous geometries but requires solving boundary-value problems, making it more mathematically involved than lumped-parameter approaches.

**[Unverified]** Closed-form natural frequency solutions of this type exist for a limited set of standard boundary conditions (simply supported, cantilever, fixed-fixed, free-free); more complex geometries or boundary conditions typically require numerical methods such as finite element analysis.

### Method 6: Dunkerley's Approximation

For a shaft or beam carrying multiple lumped masses, **Dunkerley's empirical formula** provides a quick approximate estimate of the fundamental (lowest) natural frequency by combining the natural frequencies that would result if each mass acted alone:

$$\dfrac{1}{\omega_n^2} \approx \dfrac{1}{\omega_1^2} + \dfrac{1}{\omega_2^2} + \cdots + \dfrac{1}{\omega_n^2}$$

where each $\omega_i$ is the natural frequency of the system considering only mass $i$ acting alone at its location (all other masses removed).

Dunkerley's method consistently **underestimates** the true fundamental frequency (a lower-bound approximation), in contrast to Rayleigh's method, which overestimates it. This complementary bounding behavior makes the two methods useful together for bracketing the true natural frequency value. **[Inference]** The degree of underestimation from Dunkerley's method depends on how closely spaced the individual mode contributions are; it is generally considered reasonably accurate for the fundamental mode but is not intended for estimating higher modes.

### Method 7: Numerical / Computational Methods

For complex, real-world systems where analytical solutions are impractical, natural frequencies are typically obtained using:

- **Finite Element Analysis (FEA)**: The continuous structure is discretized into elements, and the eigenvalue problem $[K]\{\phi\} = \omega_n^2[M]\{\phi\}$ is solved numerically, where $[K]$ = global stiffness matrix, $[M]$ = global mass matrix, $\{\phi\}$ = mode shape vector.
- **Matrix iteration methods** (e.g., Stodola/Vianello method, Jacobi method) for multi-degree-of-freedom systems, used historically before widespread computational FEA and still valuable for understanding eigenvalue extraction conceptually.
- **Experimental Modal Analysis**: Natural frequencies are identified directly from measured frequency response functions (FRFs) using impact hammer testing or shaker excitation, useful when analytical models are unavailable or require validation.

### Diagram: Method Selection Logic

```mermaid
flowchart TD
    A[Identify system type] --> B{Lumped mass and massless spring?}
    B -- Yes --> C[Direct method: omega_n = sqrt(k/m)]
    B -- No --> D{Static deflection known or measurable?}
    D -- Yes --> E[Static deflection method: omega_n = sqrt(g / delta_st)]
    D -- No --> F{Distributed mass or multiple elements?}
    F -- Yes, single equivalent DOF possible --> G[Rayleigh's Energy Method or Equivalent Mass-Spring Reduction]
    F -- Yes, continuous elastic body --> H[Solve governing PDE for exact mode shapes and frequencies]
    F -- Multiple lumped masses on shared shaft/beam --> I[Dunkerley's Approximation for fundamental frequency]
    G --> J{System too complex for hand calculation?}
    H --> J
    I --> J
    J -- Yes --> K[Finite Element Analysis / Numerical Eigenvalue Solution]
    J -- No --> L[Analytical result sufficient]
```

### Worked Example: Static Deflection Method

A machine of mass $m = 250\ \text{kg}$ rests on an elastic support pad that deflects $\delta_{st} = 2\ \text{mm} = 0.002\ \text{m}$ under the machine's weight.

$$f_n = \dfrac{1}{2\pi}\sqrt{\dfrac{g}{\delta_{st}}} = \dfrac{1}{2\pi}\sqrt{\dfrac{9.81}{0.002}} = \dfrac{1}{2\pi}\sqrt{4905} = \dfrac{70.04}{2\pi} = 11.15\ \text{Hz}$$

This rapid estimate is commonly used in preliminary machine foundation design to check for proximity to expected excitation frequencies (e.g., motor operating speed) before more detailed analysis.

### Worked Example: Dunkerley's Method

A shaft carries two masses. Considered individually:

- Mass 1 alone gives $f_1 = 25\ \text{Hz}$
- Mass 2 alone gives $f_2 = 40\ \text{Hz}$

$$\dfrac{1}{f_n^2} \approx \dfrac{1}{25^2} + \dfrac{1}{40^2} = \dfrac{1}{625} + \dfrac{1}{1600} = 0.0016 + 0.000625 = 0.002225$$



$$f_n \approx \sqrt{\dfrac{1}{0.002225}} = \sqrt{449.4} = 21.2\ \text{Hz}$$

Note that this combined estimate is **lower** than either individual value, consistent with Dunkerley's known conservative (underestimating) behavior.

### Comparison of Methods

| Method | Best Suited For | Result Type |
| --- | --- | --- |
| Direct (Newton's Law) | Simple lumped SDOF systems | Exact |
| Static deflection | Systems where deflection is measurable | Exact (equivalent to direct method) |
| Rayleigh's method | Distributed mass, assumed mode shape | Upper-bound approximation |
| Equivalent mass-spring reduction | Multi-element lumped systems, levers, gears | Exact (for correctly derived equivalents) |
| Continuous system (PDE) | Beams, shafts, plates, strings | Exact (idealized boundary conditions) |
| Dunkerley's approximation | Multiple lumped masses on a shared shaft | Lower-bound approximation |
| FEA / Numerical | Complex, real-world geometries | Approximate (converges to exact with refinement) |

### Conclusion

Natural frequency calculation methods range from the direct and exact (Newton's second law for ideal lumped systems) to approximate energy-based techniques (Rayleigh's and Dunkerley's methods) suited to distributed or multi-mass systems, up to fully numerical solutions (finite element analysis) for complex real-world structures. Selecting an appropriate method depends on the system's complexity, the acceptable level of approximation, and whether mass and stiffness are genuinely lumped or meaningfully distributed. Understanding the bounding behavior of approximate methods — Rayleigh's method overestimating and Dunkerley's method underestimating the true fundamental frequency — allows engineers to bracket the expected natural frequency even before resorting to full numerical analysis.

**Related Topics**

- Free undamped vibration of single degree of freedom systems
- Multi-degree-of-freedom systems and normal mode analysis
- Finite element modal analysis workflow and mesh convergence
- Experimental modal analysis and frequency response function measurement
- Torsional vibration and critical speed of rotating shafts