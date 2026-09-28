## Shaking force and shaking moment

### Overview and Definition

The **shaking force** is the net resultant force transmitted from a moving mechanism to its supporting frame/ground through all ground-connected joint reactions combined, and the **shaking moment** is the corresponding net resultant moment transmitted to the frame about a chosen reference point (commonly the fixed pivot of the input crank or the mechanism's overall center of ground support). These two quantities together represent the total dynamic disturbance a mechanism imparts to whatever structure it is mounted on — the practical consequence of the D'Alembert inertia forces and torques developed for individual links (refer to D'Alembert's principle and inertia forces) once their combined effect on the ground/frame connections is summed across the entire mechanism.

### Physical Origin

Every moving link's inertia force $\mathbf{F}_i = -m_k\mathbf{a}_{G,k}$ and inertia torque $M_{i,k} = -I_{G,k}\alpha_k$ (per D'Alembert's principle) must ultimately be reacted by *something* — for a mechanism with no external process load and only its own moving mass, the entire set of inertial reactions is transmitted through the ground-connected joints (the fixed pivots at the frame) back into the supporting structure. Even a mechanism carrying an external process load experiences a *shaking force contribution from inertia* superposed (refer to the superposition method in force analysis) on top of the static/process-load-driven ground reactions — the shaking force specifically isolates and characterizes the **inertially-driven** dynamic disturbance, since this is the component that varies with the square of operating speed and is the primary concern for vibration, noise, and structural fatigue of the supporting frame/foundation.

**Newton's third law consequence:** by Newton's third law, the force the mechanism's moving links exert back on the ground/frame through the fixed pivot joints is equal and opposite to the sum of the ground reaction forces acting on those moving links — so the shaking force can be computed either as the negative sum of all ground-joint reaction forces on the moving links (obtained from a full free-body/D'Alembert link-by-link solution), or, more directly, as the **negative of the total inertia force of the entire mechanism's moving mass** (summed as a single equivalent system), a substantially more direct computational route discussed below.

### Direct Computation via Total System Inertia

**Shaking force (direct method):** rather than solving the full link-by-link equilibrium system and then summing the resulting ground reactions, the shaking force can be computed directly as:

$$\mathbf{F}_{\text{shaking}} = -\sum_k m_k \mathbf{a}_{G,k}$$

summed over every moving link $k$ in the mechanism — this is simply the negative of the total (vector) sum of all individual link inertia forces, reflecting the physical fact that the entire mechanism's net inertial reaction must pass through its ground connections.

[Inference] An equivalent and often more convenient formulation treats the entire mechanism's moving mass as if concentrated at its **total system center of mass** and computes the shaking force as $-M_{\text{total}}\mathbf{a}_{G,\text{system}}$, where $M_{\text{total}}$ is the sum of all moving link masses and $\mathbf{a}_{G,\text{system}}$ is the acceleration of the composite system center of mass; this is mathematically equivalent to summing individual link inertia forces directly, and either approach yields the same shaking force result, with the choice being a matter of computational convenience depending on whether individual link accelerations or a composite system center-of-mass acceleration is more readily available from the kinematic analysis.

**Shaking moment:** the shaking moment about a chosen reference point combines the moment contributions of each link's inertia force (about that reference point) with each link's own inertia torque:

$$M_{\text{shaking}} = -\sum_k \left[I_{G,k}\alpha_k + \left(\mathbf{r}_{G,k} \times m_k\mathbf{a}_{G,k}\right)_z\right]$$

where $\mathbf{r}_{G,k}$ is the position vector from the chosen reference point to link $k$'s center of mass, and the cross product's $z$-component (in a planar problem) gives the moment contribution of that link's inertia force about the reference point.

### Why Shaking Force/Moment Matter in Design

**Vibration and noise:** an unbalanced shaking force transmitted into a machine's frame or foundation is a primary source of structural vibration, which can propagate into audible noise, degrade the performance of precision equipment mounted nearby, or accelerate fatigue damage in the frame and its mounting bolts/welds over the machine's service life.

**Foundation and mounting design:** the peak shaking force and moment across a mechanism's full operating cycle directly size the required foundation mass/stiffness, anti-vibration mount specifications, or structural reinforcement needed to keep the transmitted vibration within acceptable limits for the surrounding environment or connected equipment.

**Speed-squared scaling:** because inertia forces scale with acceleration, which in turn contains terms proportional to $\omega^2$ for a mechanism running at constant input angular velocity $\omega$, shaking force and moment generally scale with the **square of operating speed** — a mechanism redesigned to run twice as fast will generally experience roughly four times the shaking force magnitude (for the same masses and geometry), all else equal. [Unverified] This quadratic scaling is a general consequence of the kinematic acceleration relationships in most standard mechanism types (four-bar, slider-crank), but the exact scaling behavior for any specific mechanism and operating point should be confirmed via the mechanism's actual acceleration analysis rather than assumed universally, since higher-order kinematic terms and specific mechanism geometry can introduce deviations from a pure $\omega^2$ relationship at certain configurations.

### Balancing to Reduce Shaking Force and Moment

**Mass balancing (counterweighting):** the shaking force can be reduced, and in idealized cases eliminated for certain mechanism types, by adding counterweight mass to rotating links, positioned so that the counterweight's own inertia force contribution cancels (partially or, in special cases, fully) the inertia force contribution of the original link being balanced.

**Complete force balance vs. partial balance:** for some mechanism types (notably four-bar linkages under certain classical balancing conditions), it is theoretically possible to achieve **complete shaking force balance** (reducing the net shaking force to zero across the entire operating cycle) through appropriate counterweight placement on the rotating links, though this typically requires adding counterweight mass that increases the total moving mass and can, in some cases, increase the shaking moment even while the shaking force is fully balanced — illustrating that force balance and moment balance are not automatically achieved simultaneously and may require distinct or even conflicting design measures.

[Inference] Complete elimination of both shaking force and shaking moment simultaneously in a general mechanism typically requires more elaborate balancing techniques (such as additional counter-rotating masses or specifically shaped/distributed counterweights beyond simple point-mass counterweighting), and for many practical mechanisms, a partial balance — reducing shaking force/moment to an acceptable level rather than zero — represents the more common and cost-effective real-world design target, since achieving theoretically complete balance often adds mass, cost, and complexity disproportionate to the marginal vibration benefit beyond a "good enough" partial balance.

**Common balancing approach for slider-crank mechanisms:** in engines and similar reciprocating mechanisms, a portion of the reciprocating mass (piston, wrist pin, and a portion of the connecting rod's mass, per the standard rotating/reciprocating mass split approximation used in reciprocating machinery balance analysis) is balanced by counterweights on the rotating crankshaft, though the reciprocating inertia force's characteristic non-sinusoidal shape (containing both a "primary" once-per-revolution harmonic and a smaller "secondary" twice-per-revolution harmonic, arising from the connecting rod's angularity) means a simple rotating counterweight can fully balance only the primary component, leaving a residual secondary shaking force unless additional balance shafts (rotating at twice crankshaft speed) are incorporated — the basis for secondary balance shafts used in some multi-cylinder engine designs.

### Worked Example — Direct Shaking Force from Total System Inertia

A mechanism has two moving links with the following instantaneous properties at a given position:

- Link 1: $m_1 = 0.6\text{ kg}$, $a_{G1} = 30\text{ m/s}^2$ at 40° above horizontal
- Link 2: $m_2 = 0.4\text{ kg}$, $a_{G2} = 55\text{ m/s}^2$ at 200° (i.e., pointing into the third quadrant)

**Step 1 — Individual inertia force components:**

Link 1: $F_{i1,x} = -m_1 a_{G1}\cos(40°) = -(0.6)(30)(0.766) = -13.79\text{ N}$; $F_{i1,y} = -(0.6)(30)(0.643) = -11.57\text{ N}$

Link 2: $F_{i2,x} = -m_2 a_{G2}\cos(200°) = -(0.4)(55)(-0.940) = 20.68\text{ N}$; $F_{i2,y} = -(0.4)(55)(-0.342) = 7.52\text{ N}$

**Step 2 — Sum to obtain total shaking force components:**

$$F_{\text{shaking},x} = -13.79 + 20.68 = 6.89\text{ N}$$



$$F_{\text{shaking},y} = -11.57 + 7.52 = -4.05\text{ N}$$

**Step 3 — Resultant shaking force magnitude:**

$$F_{\text{shaking}} = \sqrt{6.89^2 + 4.05^2} = \sqrt{47.5 + 16.4} = \sqrt{63.9} \approx 8.0\text{ N}$$

This example illustrates a key practical point: the two individual link inertia forces (13.8 N-scale and roughly 24 N-scale magnitudes respectively) partially cancel in the vector sum, yielding a net shaking force of only about 8 N — demonstrating why the *phase relationship* between different links' accelerations across the mechanism's cycle (not just their individual magnitudes) governs the actual transmitted shaking force, and why balancing strategies specifically aim to engineer favorable cancellation through counterweight timing/placement rather than simply minimizing individual link masses.

### Illustration — Shaking Force Transmission to Ground

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Shaking Force Transmitted to Frame (svg_diagram)</text>
<rect x="80" y="260" width="480" height="30" fill="#90a4ae" stroke="#333" stroke-width="2" />
<text x="320" y="310" text-anchor="middle" font-size="11">Machine frame / foundation</text>
<circle cx="150" cy="230" r="4" fill="#333" />
<line x1="150" y1="230" x2="210" y2="170" stroke="#2b5d8a" stroke-width="4" />
<circle cx="210" cy="170" r="4" fill="#333" />
<line x1="210" y1="170" x2="290" y2="200" stroke="#a84300" stroke-width="4" />
<circle cx="290" cy="200" r="4" fill="#333" />
<line x1="150" y1="230" x2="150" y2="260" stroke="#c0392b" stroke-width="3" marker-end="url(#sharr1)" />
<text x="120" y="250" font-size="10" fill="#c0392b">Ground reaction (incl. shaking force)</text>
<circle cx="480" cy="180" r="4" fill="#333" />
<line x1="480" y1="180" x2="440" y2="130" stroke="#1a7a3c" stroke-width="2" marker-end="url(#sharr2)" />
<text x="440" y="120" font-size="10" fill="#1a7a3c">a_G (link acceleration)</text>

<text x="320" y="60" text-anchor="middle" font-size="11">F_shaking = -Σ(mₖ·a_Gₖ), transmitted through fixed pivots</text>

</svg>

### Shaking Force/Moment Analysis Flow

```mermaid
flowchart TD
    A[Perform kinematic analysis: obtain a_G and alpha for every moving link across full cycle] --> B[Compute individual inertia force -mk*aGk and inertia torque -IGk*alphak per link]
    B --> C[Vector-sum all inertia forces to obtain shaking force F_shaking]
    C --> D[Sum inertia torque plus moment-of-inertia-force contributions to obtain shaking moment]
    D --> E{Shaking force/moment magnitude acceptable for application?}
    E -->|Yes| F[Design acceptable; proceed to foundation/mount sizing at peak values]
    E -->|No| G[Apply mass balancing: counterweight rotating links]
    G --> H{Complete force balance achievable for this mechanism type?}
    H -->|Yes| I[Verify resulting shaking moment, may require separate moment balancing]
    H -->|No, only partial| J[Optimize counterweight for acceptable partial balance]
    I --> K[Re-verify shaking force/moment across full cycle]
    J --> K
    K --> E
```

**Related Topics**

- D'Alembert's principle and individual link inertia force/torque derivation
- Superposition method for isolating inertial contributions from static loads
- Mass balancing and counterweighting of rotating and reciprocating links
- Primary and secondary balance in reciprocating engine mechanisms
- Vibration isolation and foundation design for reciprocating machinery
- Method of virtual work for input torque analysis (complementary to shaking force analysis)