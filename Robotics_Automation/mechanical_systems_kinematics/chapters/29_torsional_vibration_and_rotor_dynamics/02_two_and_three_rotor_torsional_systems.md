## Two and Three Rotor Torsional Systems

### Overview

Two and three rotor torsional systems consist of multiple disks (rotors) of significant rotational inertia connected in series along a common shaft, with torsional elasticity distributed between them. These systems are the torsional analog of translational multi-degree-of-freedom mass-spring systems and are of direct practical importance in analyzing geared power transmission trains, multi-cylinder engine crankshafts, and turbine-generator shaft assemblies. A defining and practically significant feature of these systems is the existence of one or more **nodal points** — locations along the shaft where torsional amplitude is always zero — and, for systems with more than two rotors, an important special case involving a fixed central rotor that produces the same essential decoupling behavior.

### Key Points

- A system with $n$ rotors possesses $n-1$ non-zero natural frequencies (a rigid-body mode of zero frequency exists if the shaft ends are unrestrained, and free rotation of the entire system as a rigid body is possible).
- A **two-rotor system** free at both ends has exactly **one non-zero natural frequency**, with a stationary **node** located somewhere along the connecting shaft at that frequency.
- The location of the node in a two-rotor system depends on the ratio of the two rotors' mass moments of inertia.
- **Three-rotor systems** possess two non-zero natural frequencies, each with its own distinct pair of node locations (or a single node, depending on mode shape).

### Two-Rotor Torsional System — Free-Free Configuration

Consider two rotors of mass moment of inertia $J_1$ and $J_2$, connected by a shaft of torsional stiffness $k_t$, with **both ends of the system free** (no external fixed support — as in, for example, a motor-load coupling connected by a flexible shaft, both ends otherwise unconstrained in rotation).

### Diagram: Two-Rotor Free-Free System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 220">
<text x="240" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Two-Rotor Torsional System (Free-Free) (svg_diagram)</text>
<ellipse cx="100" cy="120" rx="45" ry="65" fill="#dbe9f7" stroke="black" stroke-width="2.5" />
<text x="100" y="125" font-size="13" text-anchor="middle" font-weight="bold">J1</text>
<rect x="145" y="115" width="190" height="10" fill="#888" stroke="black" stroke-width="1" />
<text x="240" y="105" font-size="12" text-anchor="middle">Shaft: k_t</text>
<ellipse cx="380" cy="120" rx="45" ry="65" fill="#f9e79f" stroke="black" stroke-width="2.5" />
<text x="380" y="125" font-size="13" text-anchor="middle" font-weight="bold">J2</text>
<line x1="240" y1="130" x2="240" y2="175" stroke="red" stroke-width="2" stroke-dasharray="4,3" />
<text x="240" y="192" font-size="11" fill="red" text-anchor="middle">Node location (at natural frequency)</text>
</svg>

### Equations of Motion

$$J_1\ddot{\theta}_1 = -k_t(\theta_1-\theta_2)$$



$$J_2\ddot{\theta}_2 = -k_t(\theta_2-\theta_1)$$



$$J_1\ddot{\theta}_1 + k_t\theta_1 - k_t\theta_2 = 0$$



$$J_2\ddot{\theta}_2 + k_t\theta_2 - k_t\theta_1 = 0$$

### The Rigid-Body Mode

Adding the two equations together:

$$J_1\ddot{\theta}_1 + J_2\ddot{\theta}_2 = 0$$

This shows that the system permits a solution where $\theta_1 = \theta_2$ (both rotors rotate together, identically, with no relative twist and hence no strain energy stored in the shaft) and $\ddot{\theta}_1 = \ddot{\theta}_2 = 0$ (constant angular velocity, including the case of zero angular velocity, i.e., a static rigid rotation). This is the **rigid-body mode**, corresponding to a natural frequency of exactly **zero** — physically representing the entire unconstrained system's ability to rotate freely as a rigid unit without any elastic deformation of the shaft.

### The Non-Zero Natural Frequency

Assuming a harmonic solution $\theta_1 = \Theta_1\sin(\omega t)$, $\theta_2 = \Theta_2\sin(\omega t)$ and substituting into the equations of motion, the resulting frequency equation (after eliminating the trivial zero-frequency root) yields the single non-zero natural frequency:

$$\omega_n = \sqrt{k_t\left(\dfrac{1}{J_1}+\dfrac{1}{J_2}\right)} = \sqrt{\dfrac{k_t(J_1+J_2)}{J_1 J_2}}$$

At this natural frequency, the two rotors vibrate **out of phase** with each other (twisting the shaft back and forth), with amplitude ratio:

$$\dfrac{\Theta_1}{\Theta_2} = -\dfrac{J_2}{J_1}$$

The negative sign confirms the out-of-phase relationship: when $J_1$ rotates one way, $J_2$ rotates the opposite way, consistent with conservation of angular momentum for the isolated two-rotor system (no external torque acts on the system as a whole).

### Location of the Node

A **node** is the point along the shaft where the torsional amplitude is always zero — the shaft twists on either side of this point, but the point itself does not rotate at all during the vibration at this natural frequency. If the shaft has total length $L$, and the node is located at distance $L_1$ from rotor $J_1$ (with the remaining length $L_2 = L - L_1$ to rotor $J_2$), the two shaft segments on either side of the node behave as **independent cantilever torsional systems**, each vibrating at the *same* natural frequency $\omega_n$ (since it's a single connected system oscillating at one frequency), with each rotor "seeing" only the stiffness of its own segment up to the node:

$$\omega_n^2 = \dfrac{k_{t1}}{J_1} = \dfrac{GJ/L_1}{J_1}, \qquad \omega_n^2 = \dfrac{k_{t2}}{J_2} = \dfrac{GJ/L_2}{J_2}$$

Equating these two expressions for $\omega_n^2$:

$$\dfrac{1}{L_1 J_1} = \dfrac{1}{L_2 J_2} \quad \Rightarrow \quad J_1 L_1 = J_2 L_2$$

Combined with $L_1 + L_2 = L$, the node location can be solved directly:

$$L_1 = \dfrac{J_2}{J_1+J_2}L, \qquad L_2 = \dfrac{J_1}{J_1+J_2}L$$

**Key physical insight:** The node divides the shaft in **inverse proportion** to the rotors' mass moments of inertia — the node is located **closer to the larger rotor** (since a larger inertia rotor "resists" motion more, requiring a shorter, stiffer effective shaft segment to reach the same natural frequency as the longer, more compliant segment serving the smaller rotor).

### Diagram: Two-Rotor Analysis Procedure

```mermaid
flowchart TD
    A[Identify rotor inertias J1, J2 and shaft torsional stiffness kt] --> B[Recognize rigid-body mode: omega = 0]
    B --> C[Compute non-zero natural frequency: omega_n = sqrt(kt * (1/J1 + 1/J2))]
    C --> D[Determine node location: L1 = J2/(J1+J2) * L, L2 = J1/(J1+J2) * L]
    D --> E[Confirm: node is closer to the LARGER rotor inertia]
    E --> F[Mode shape: rotors move out of phase, amplitude ratio Theta1/Theta2 = -J2/J1]
```

### Worked Example: Two-Rotor System

A motor with rotor inertia $J_1 = 0.8\ \text{kg·m}^2$ drives a load with inertia $J_2 = 3.2\ \text{kg·m}^2$ through a shaft of length $L = 1.2\ \text{m}$ and torsional stiffness $k_t = 50{,}000\ \text{N·m/rad}$ (based on the full shaft length).

**Non-zero natural frequency:**

$$\omega_n = \sqrt{50{,}000\left(\dfrac{1}{0.8}+\dfrac{1}{3.2}\right)} = \sqrt{50{,}000(1.25+0.3125)} = \sqrt{50{,}000 \times 1.5625} = \sqrt{78{,}125} = 279.5\ \text{rad/s}$$



$$f_n = \dfrac{279.5}{2\pi} = 44.5\ \text{Hz}$$

**Node location:**

$$L_1 = \dfrac{J_2}{J_1+J_2}L = \dfrac{3.2}{0.8+3.2}(1.2) = \dfrac{3.2}{4.0}(1.2) = 0.8 \times 1.2 = 0.96\ \text{m (from } J_1\text{)}$$



$$L_2 = \dfrac{J_1}{J_1+J_2}L = \dfrac{0.8}{4.0}(1.2) = 0.2 \times 1.2 = 0.24\ \text{m (from } J_2\text{)}$$

As expected, the node sits much closer to the larger inertia ($J_2 = 3.2\ \text{kg·m}^2$), at only $0.24\ \text{m}$ from it, compared to $0.96\ \text{m}$ from the smaller motor inertia.

### Three-Rotor Torsional System

For three rotors $J_1$, $J_2$, $J_3$ connected in series by two shaft segments of torsional stiffness $k_{t1}$ (between $J_1$ and $J_2$) and $k_{t2}$ (between $J_2$ and $J_3$), free at both ends, the system possesses **three total natural frequencies**: one rigid-body mode ($\omega = 0$) and **two non-zero natural frequencies**, each with a distinct mode shape and associated node pattern.

### Diagram: Three-Rotor Free-Free System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 220">
<text x="280" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Three-Rotor Torsional System (svg_diagram)</text>
<ellipse cx="80" cy="120" rx="40" ry="60" fill="#dbe9f7" stroke="black" stroke-width="2.5" />
<text x="80" y="125" font-size="13" text-anchor="middle" font-weight="bold">J1</text>
<rect x="120" y="115" width="120" height="10" fill="#888" stroke="black" stroke-width="1" />
<text x="180" y="105" font-size="11" text-anchor="middle">kt1</text>
<ellipse cx="280" cy="120" rx="40" ry="60" fill="#f9e79f" stroke="black" stroke-width="2.5" />
<text x="280" y="125" font-size="13" text-anchor="middle" font-weight="bold">J2</text>
<rect x="320" y="115" width="120" height="10" fill="#888" stroke="black" stroke-width="1" />
<text x="380" y="105" font-size="11" text-anchor="middle">kt2</text>
<ellipse cx="480" cy="120" rx="40" ry="60" fill="#d5e8d4" stroke="black" stroke-width="2.5" />
<text x="480" y="125" font-size="13" text-anchor="middle" font-weight="bold">J3</text>
</svg>

### Equations of Motion (Three-Rotor System)

$$J_1\ddot{\theta}_1 + k_{t1}(\theta_1-\theta_2) = 0$$



$$J_2\ddot{\theta}_2 + k_{t1}(\theta_2-\theta_1) + k_{t2}(\theta_2-\theta_3) = 0$$



$$J_3\ddot{\theta}_3 + k_{t2}(\theta_3-\theta_2) = 0$$

Assuming harmonic solutions and forming the characteristic equation leads, after eliminating the trivial $\omega=0$ root, to a **quadratic equation in $\omega^2$**, yielding the two non-zero natural frequencies $\omega_1$ and $\omega_2$ — structurally analogous to the two-mass translational system's characteristic equation, but now embedded within the three-rotor torsional context.

### Mode Shapes in the Three-Rotor System

**First non-zero mode ($\omega_1$, lower frequency):** Typically, the two end rotors ($J_1$ and $J_3$) move in **phase with each other**, while the middle rotor $J_2$ may move with a different amplitude (often smaller, or even in the opposite direction depending on the specific inertia and stiffness values) — this mode typically has a **single node** located somewhere between $J_2$ and one of the end rotors, or in some configurations, within one of the two shaft segments.

**Second non-zero mode ($\omega_2$, higher frequency):** This mode typically exhibits **two nodes**, one within each shaft segment, with all three rotors potentially moving with different phase relationships relative to each other — this is the more complex, higher-order torsional deformation pattern.

**[Inference]** The precise number and location of nodes in each mode of a three-rotor system depends on the specific combination of inertia and stiffness values; while the general trend of "mode $n$ has $n-1$ nodes" (counting from the lowest non-rigid-body mode) is a well-established general pattern for multi-rotor and multi-mass torsional/vibration systems, the exact node positions must be calculated for each specific system rather than assumed from a generic rule.

### Special Case: Rotor at a Fixed Node Location (Branched or Symmetric Systems)

A useful special case arises when a three-rotor system possesses **symmetry** — for example, when $J_1 = J_3$ (identical end rotors) and $k_{t1} = k_{t2}$ (identical shaft segments on either side of the central rotor). In this symmetric configuration, one of the vibration modes has **the exact midpoint rotor $J_2$ remaining stationary** (a node exactly at $J_2$'s location), effectively **decoupling** the system into two independent identical two-rotor subsystems (each consisting of one end rotor and half the shaft, with the midpoint treated as a fixed support).

This decoupling significantly simplifies analysis for symmetric systems, since the two end rotors' shared-symmetry mode can be analyzed as a simple two-rotor problem with one end effectively "fixed" at the stationary midpoint, without needing to solve the full three-rotor characteristic equation for that particular mode.

### Diagram: Three-Rotor System Analysis Procedure

```mermaid
flowchart TD
    A[Identify rotor inertias J1, J2, J3 and shaft stiffnesses kt1, kt2] --> B[Set up three coupled equations of motion]
    B --> C[Assume harmonic solution, form characteristic equation]
    C --> D[Identify rigid-body root: omega = 0]
    D --> E[Solve remaining quadratic in omega^2 for omega1 and omega2]
    E --> F[Substitute each omega_i to find mode shape ratios and node locations]
    F --> G{System symmetric: J1 = J3 and kt1 = kt2?}
    G -- Yes --> H[One mode has node exactly at J2, decoupling into two independent two-rotor subsystems]
    G -- No --> I[Solve general asymmetric mode shapes and node locations directly]
```

### Worked Example: Symmetric Three-Rotor System

A shaft carries three rotors with $J_1 = J_3 = 1.0\ \text{kg·m}^2$ (identical end rotors) and $J_2 = 2.5\ \text{kg·m}^2$ (central rotor), connected by two identical shaft segments each with torsional stiffness $k_{t1} = k_{t2} = 40{,}000\ \text{N·m/rad}$.

**Symmetric mode (node at $J_2$):** Since the system is symmetric, one mode has $J_2$ stationary, decoupling the problem into two identical, independent two-rotor-equivalent subsystems, each consisting of one end rotor ($J_1$ or $J_3$) connected to a **fixed** support (at the stationary midpoint) through its own shaft segment ($k_{t1}$ or $k_{t2}$):

$$\omega_{sym} = \sqrt{\dfrac{k_{t1}}{J_1}} = \sqrt{\dfrac{40{,}000}{1.0}} = \sqrt{40{,}000} = 200.0\ \text{rad/s}$$



$$f_{sym} = \dfrac{200.0}{2\pi} = 31.83\ \text{Hz}$$

In this mode, $J_1$ and $J_3$ oscillate with **equal and opposite** angular displacement (mirror-image motion about the stationary center), while $J_2$ remains motionless throughout.

**Note:** [Inference] The remaining non-zero natural frequency (the "antisymmetric" mode, where $J_1$ and $J_3$ move together, and $J_2$ moves oppositely to balance angular momentum) would require solving the full three-rotor characteristic equation (or exploiting the antisymmetric boundary condition at the shaft midpoint) rather than the simplified decoupling shortcut used for the purely symmetric mode shown here.

### Practical Applications

- **Marine propulsion shaft trains**: Engine-gearbox-propeller systems are often modeled as multi-rotor torsional systems to identify and avoid critical torsional resonance at operating shaft speeds.
- **Multi-cylinder engine crankshafts**: Each crank throw (with its associated reciprocating and rotating mass) can be modeled as a rotor in a multi-rotor torsional chain, connected by the torsional stiffness of the crankshaft sections between throws.
- **Geared transmission systems**: Motor-gearbox-load configurations are frequently reduced to equivalent two- or three-rotor torsional models (referring all inertias and stiffnesses to a common reference shaft speed via gear ratios) to assess torsional resonance risk.

### Conclusion

Two and three rotor torsional systems extend the single rotor torsional model to systems with multiple interconnected inertias, introducing the essential concepts of the rigid-body (zero-frequency) mode for free-free systems, non-zero natural frequencies with characteristic out-of-phase mode shapes, and — critically for practical design — the existence and location of vibration **nodes** along the connecting shaft. The node-location relationship (inversely proportional to rotor inertia in the two-rotor case) and the decoupling simplification available for symmetric three-rotor systems provide practical tools for analyzing real multi-rotor drive trains, such as those found in marine propulsion systems, multi-cylinder engines, and geared power transmission equipment, where avoiding torsional resonance at operating speeds is a critical design requirement.

**Related Topics**

- Torsional vibration of single rotor systems
- Multi-degree-of-freedom systems and modal analysis
- Geared and branched torsional system equivalent modeling
- Critical speed of rotating shafts and rotor dynamics
- Torsiograph and torsional vibration measurement techniques