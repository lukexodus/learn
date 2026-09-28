## Torsional Vibration of Single Rotor Systems

### Overview

Torsional vibration refers to the oscillatory angular twisting motion of a shaft system about its rotational axis, arising from the interaction between the rotational inertia of attached rotors (disks, flywheels, gears) and the torsional (twisting) elasticity of the connecting shaft. A single rotor system — a single disk of significant rotational inertia mounted on a shaft — represents the simplest and most fundamental torsional vibration configuration, directly analogous to the translational single degree of freedom (SDOF) spring-mass system, with angular displacement replacing linear displacement and torsional stiffness replacing linear spring stiffness.

### Key Points

- A single rotor system is torsionally analogous to a translational SDOF mass-spring system, governed by an equation of the same mathematical form.
- The **torsional stiffness** of a shaft depends on its material shear modulus, cross-sectional polar moment of inertia, and length.
- The **mass moment of inertia** of the attached rotor plays the role of "mass" in the torsional equation of motion.
- Common configurations include a single disk on a shaft fixed at one end (cantilever torsional system) and a disk between two fixed supports.

### Torsional Stiffness of a Shaft

For a uniform circular shaft of length $L$, shear modulus $G$, and polar moment of inertia $J$ (a geometric property of the cross-section, not to be confused with the rotor's mass moment of inertia), subjected to a twisting (torque) at one end while the other end is held fixed, the angle of twist $\theta$ relates to the applied torque $T$ by:

$$\theta = \dfrac{TL}{GJ}$$

Rearranging to define **torsional stiffness** $k_t$ (torque required per unit angle of twist):

$$k_t = \dfrac{T}{\theta} = \dfrac{GJ}{L} \quad \text{(N·m/rad)}$$

For a **solid circular shaft** of diameter $d$, the polar moment of inertia is:

$$J = \dfrac{\pi d^4}{32}$$

For a **hollow circular shaft** with outer diameter $d_o$ and inner diameter $d_i$:

$$J = \dfrac{\pi(d_o^4 - d_i^4)}{32}$$

### Diagram: Single Rotor Torsional System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 260">
<text x="240" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Single Rotor Torsional Vibration System (svg_diagram)</text>

<rect x="50" y="110" width="15" height="60" fill="#555" />
<g stroke="#333" stroke-width="1.5">
<line x1="50" y1="115" x2="40" y2="125" />
<line x1="50" y1="130" x2="40" y2="140" />
<line x1="50" y1="145" x2="40" y2="155" />
<line x1="50" y1="160" x2="40" y2="170" />
</g>

<rect x="65" y="135" width="200" height="10" fill="#888" stroke="black" stroke-width="1" />
<text x="165" y="125" font-size="12" text-anchor="middle">Shaft: G, J, L (k_t = GJ/L)</text>

<ellipse cx="310" cy="140" rx="45" ry="70" fill="#dbe9f7" stroke="black" stroke-width="2.5" />
<text x="310" y="145" font-size="13" text-anchor="middle" font-weight="bold">Disk J0</text>

<path d="M 290 90 A 30 30 0 1 1 285 95" fill="none" stroke="red" stroke-width="2.5" marker-end="url(#arrow12)" />
<text x="330" y="75" font-size="12" fill="red">θ(t)</text>
</svg>

### Equation of Motion

For a rotor (disk) with mass moment of inertia $J_0$ about the shaft axis, mounted at the free end of a shaft of torsional stiffness $k_t$ fixed at the other end, applying the rotational analog of Newton's second law (the net torque equals mass moment of inertia times angular acceleration):

$$J_0\ddot{\theta} = -k_t\theta$$



$$J_0\ddot{\theta} + k_t\theta = 0$$

This equation is **mathematically identical in form** to the translational SDOF free-vibration equation $m\ddot{x} + kx = 0$, with the direct correspondence:

| Translational Quantity | Torsional Equivalent |
| --- | --- |
| Mass $m$ | Mass moment of inertia $J_0$ |
| Displacement $x$ | Angular displacement $\theta$ |
| Stiffness $k$ | Torsional stiffness $k_t$ |
| Force $F$ | Torque $T$ |

### Natural Frequency

Following directly from the analogy, the natural circular frequency of torsional oscillation is:

$$\omega_n = \sqrt{\dfrac{k_t}{J_0}} = \sqrt{\dfrac{GJ}{L \cdot J_0}} \quad \text{(rad/s)}$$



$$f_n = \dfrac{\omega_n}{2\pi} = \dfrac{1}{2\pi}\sqrt{\dfrac{GJ}{LJ_0}} \quad \text{(Hz)}$$

### Mass Moment of Inertia of Common Rotor Shapes

| Rotor Shape | Mass Moment of Inertia (about shaft axis) |
| --- | --- |
| Solid cylindrical disk, mass $m$, radius $r$ | $J_0 = \dfrac{1}{2}mr^2$ |
| Hollow cylindrical disk, mass $m$, outer radius $r_o$, inner radius $r_i$ | $J_0 = \dfrac{1}{2}m(r_o^2+r_i^2)$ |
| Solid sphere, mass $m$, radius $r$ | $J_0 = \dfrac{2}{5}mr^2$ |

### General Solution and Response

The general solution to the torsional equation of motion follows the same form as its translational counterpart:

$$\theta(t) = \theta_0\cos(\omega_n t) + \dfrac{\dot{\theta}_0}{\omega_n}\sin(\omega_n t)$$

where $\theta_0$ and $\dot{\theta}_0$ are the initial angular displacement and initial angular velocity, respectively. This represents simple harmonic angular oscillation about the equilibrium (untwisted) position, persisting indefinitely in the idealized undamped case.

### Diagram: Torsional System Analysis Procedure

```mermaid
flowchart TD
    A[Identify shaft properties: G, J, L] --> B[Compute torsional stiffness: k_t = G*J / L]
    A2[Identify rotor properties: mass and geometry] --> C[Compute mass moment of inertia J0]
    B --> D[Formulate equation of motion: J0*theta_ddot + kt*theta = 0]
    C --> D
    D --> E[Compute natural frequency: omega_n = sqrt(kt / J0)]
    E --> F[Apply initial angular displacement and velocity conditions]
    F --> G[Obtain complete time response theta(t)]
```

### Configuration Variant: Disk Between Two Fixed Supports

For a rotor mounted at some point along a shaft that is fixed (rigidly held against rotation) at **both** ends, the shaft segments on either side of the disk act as **two torsional springs in parallel** (from the disk's perspective, since twisting the disk in either direction is resisted simultaneously by both shaft segments):

$$k_{t,eq} = k_{t1} + k_{t2} = \dfrac{GJ_1}{L_1} + \dfrac{GJ_2}{L_2}$$

For a shaft of uniform cross-section ($J_1 = J_2 = J$) with the disk located at distance $L_1$ from one fixed end and $L_2$ from the other ($L_1 + L_2 = L$, the total shaft length):

$$k_{t,eq} = GJ\left(\dfrac{1}{L_1}+\dfrac{1}{L_2}\right) = \dfrac{GJ \cdot L}{L_1 L_2}$$

and the natural frequency becomes:

$$\omega_n = \sqrt{\dfrac{k_{t,eq}}{J_0}} = \sqrt{\dfrac{GJ \cdot L}{L_1 L_2 \cdot J_0}}$$

### Diagram: Disk Between Two Fixed Supports (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 220">
<text x="250" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Disk Between Two Fixed Supports (svg_diagram)</text>
<rect x="40" y="90" width="15" height="60" fill="#555" />
<g stroke="#333" stroke-width="1.5">
<line x1="40" y1="95" x2="30" y2="105" />
<line x1="40" y1="110" x2="30" y2="120" />
<line x1="40" y1="125" x2="30" y2="135" />
<line x1="40" y1="140" x2="30" y2="150" />
</g>
<rect x="420" y="90" width="15" height="60" fill="#555" />
<g stroke="#333" stroke-width="1.5">
<line x1="435" y1="95" x2="445" y2="105" />
<line x1="435" y1="110" x2="445" y2="120" />
<line x1="435" y1="125" x2="445" y2="135" />
<line x1="435" y1="140" x2="445" y2="150" />
</g>
<rect x="55" y="115" width="150" height="10" fill="#888" stroke="black" stroke-width="1" />
<text x="130" y="105" font-size="12" text-anchor="middle">L1, k_t1</text>
<ellipse cx="250" cy="120" rx="35" ry="55" fill="#dbe9f7" stroke="black" stroke-width="2.5" />
<text x="250" y="125" font-size="12" text-anchor="middle" font-weight="bold">J0</text>
<rect x="285" y="115" width="135" height="10" fill="#888" stroke="black" stroke-width="1" />
<text x="352" y="105" font-size="12" text-anchor="middle">L2, k_t2</text>
</svg>

### Worked Example 1: Cantilever Torsional Shaft

A solid steel shaft ($G = 80\ \text{GPa}$) of diameter $d = 40\ \text{mm}$ and length $L = 0.8\ \text{m}$ is fixed at one end and carries a solid steel disk of mass $m = 15\ \text{kg}$ and radius $r = 0.15\ \text{m}$ at the free end.

**Polar moment of inertia of shaft:**

$$J = \dfrac{\pi(0.040)^4}{32} = \dfrac{\pi(2.56\times10^{-6})}{32} = 2.513\times10^{-7}\ \text{m}^4$$

**Torsional stiffness:**

$$k_t = \dfrac{GJ}{L} = \dfrac{80\times10^9 \times 2.513\times10^{-7}}{0.8} = \dfrac{20{,}106}{0.8} = 25{,}133\ \text{N·m/rad}$$

**Mass moment of inertia of disk:**

$$J_0 = \dfrac{1}{2}mr^2 = \dfrac{1}{2}(15)(0.15)^2 = \dfrac{1}{2}(15)(0.0225) = 0.1688\ \text{kg·m}^2$$

**Natural frequency:**

$$\omega_n = \sqrt{\dfrac{25{,}133}{0.1688}} = \sqrt{148{,}891} = 385.9\ \text{rad/s}$$



$$f_n = \dfrac{385.9}{2\pi} = 61.4\ \text{Hz}$$

### Worked Example 2: Disk Between Two Fixed Supports

Using the same shaft material and disk as above, but now the disk is positioned at $L_1 = 0.3\ \text{m}$ from one fixed end and $L_2 = 0.5\ \text{m}$ from the other fixed end (same total shaft length and cross-section as before).

**Individual segment stiffnesses:**

$$k_{t1} = \dfrac{GJ}{L_1} = \dfrac{80\times10^9 \times 2.513\times10^{-7}}{0.3} = \dfrac{20{,}106}{0.3} = 67{,}020\ \text{N·m/rad}$$



$$k_{t2} = \dfrac{GJ}{L_2} = \dfrac{20{,}106}{0.5} = 40{,}212\ \text{N·m/rad}$$

**Equivalent stiffness (parallel combination):**

$$k_{t,eq} = 67{,}020 + 40{,}212 = 107{,}232\ \text{N·m/rad}$$

**Natural frequency:**

$$\omega_n = \sqrt{\dfrac{107{,}232}{0.1688}} = \sqrt{635{,}261} = 797.0\ \text{rad/s}$$



$$f_n = \dfrac{797.0}{2\pi} = 126.9\ \text{Hz}$$

As expected, fixing both ends of the shaft (rather than just one) substantially **increases** the effective torsional stiffness and hence the natural frequency, since the disk is now restrained by two shaft segments acting together rather than a single cantilevered segment.

### Practical Significance in Rotating Machinery

Torsional vibration analysis of single (and, by extension, multi-) rotor systems is of critical importance in rotating machinery design, including:

- **Engine crankshafts**: Torsional oscillation of the crankshaft-flywheel system under cyclic combustion torque can lead to fatigue failure if resonance with excitation harmonics (from firing pulses) is not avoided.
- **Turbine-generator shaft trains**: Torsional natural frequencies must be separated from electrical grid frequency harmonics and switching transient frequencies to avoid damaging torsional resonance.
- **Gear-driven systems**: Torsional compliance in shafts and couplings interacts with gear mesh stiffness variation, potentially exciting torsional resonance at gear-mesh frequencies or their harmonics.

**[Inference]** The specific consequences of unaddressed torsional resonance (ranging from increased noise and wear to catastrophic shaft or coupling failure) depend on the severity and duration of resonant operation, the fatigue properties of the shaft material, and the margin between operating and resonant torsional frequencies; torsional vibration analysis is generally considered a mandatory design verification step for engine crankshafts and turbine-generator shaft trains specifically due to the well-documented history of torsional fatigue failures in these applications when inadequately analyzed.

### Conclusion

Torsional vibration of a single rotor system follows an equation of motion mathematically identical to the translational SDOF spring-mass system, with mass moment of inertia replacing mass and torsional stiffness (governed by shaft shear modulus, polar moment of inertia, and length) replacing linear spring stiffness. This direct analogy allows all the standard SDOF vibration analysis tools — natural frequency calculation, free vibration response, and (with appropriate extension) forced and damped response — to be applied directly to rotational systems. Understanding single rotor torsional behavior provides the essential foundation for analyzing more complex multi-rotor torsional systems, such as those found in engine crankshafts, turbine-generator shaft trains, and geared power transmission systems, where torsional resonance avoidance is a critical design requirement.

**Related Topics**

- Torsional vibration of multi-rotor and geared shaft systems
- Free undamped vibration of single degree of freedom systems (translational analogy)
- Critical speed of rotating shafts and rotor dynamics
- Natural frequency calculation methods
- Fatigue failure analysis in rotating shaft and crankshaft design