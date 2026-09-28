## Hartnell and Spring-Loaded Governors

### Overview

The Hartnell governor is a spring-controlled centrifugal governor that replaces the gravity-and-dead-load restoring mechanism of the Watt, Porter, and Proell governors with a **compression spring** acting on a sleeve, combined with **bell-crank lever** arms carrying the rotating balls. This design decouples the restoring force from gravitational loading entirely, allowing much higher operating speeds and more compact configurations than gravity-loaded governors, at the cost of requiring careful spring stiffness selection to achieve the desired speed-sensing characteristic.

### Mechanical Configuration

**Key Points**

- The Hartnell governor uses two **bell-crank levers**, each pivoted on a fixed point on the rotating frame, with one arm of each lever carrying a rotating ball at its outer end and the other arm bearing against a central sleeve.
- A **helical compression spring**, mounted coaxially around the spindle, presses down on the sleeve, which in turn presses against the roller ends of the bell-crank levers; as the balls fly outward under increased centrifugal force, they push the bell-crank levers such that the sleeve is lifted, compressing the spring further.
- Unlike the Watt/Porter/Proell family, where gravity and dead-load weight provide the restoring force, in the Hartnell governor **the spring provides essentially all the restoring force**, with gravity effects on the arms/balls being comparatively small and often neglected in the basic analysis.
- The bell-crank arm ratio (ratio of the ball-arm length to the sleeve-arm length) is a key design parameter, since it determines the mechanical advantage between ball radial displacement and sleeve axial displacement.

### Governing Equation

**Key Points**

For a Hartnell governor with ball mass $m$, ball arm length $a$ (measured from the pivot to the ball), sleeve arm length $b$ (measured from the pivot to the roller contacting the sleeve), radius of rotation $r_1$ at minimum speed $\omega_1$ and $r_2$ at maximum speed $\omega_2$, and spring stiffness $s$ (force per unit deflection), the relationship between the change in centrifugal force and the change in spring force is:

$$s = \frac{2\left(F_{c2} - F_{c1}\right)}{\left(r_2 - r_1\right)} \times \left(\frac{b}{a}\right)^2$$

where $F_{c1} = m\omega_1^2 r_1$ and $F_{c2} = m\omega_2^2 r_2$ are the centrifugal forces at the two speed/radius extremes. This is derived by taking moments about the bell-crank pivot at each extreme position and using the fact that the sleeve displacement $s_{sleeve} = (r_2 - r_1)\left(b/a\right)$ due to the lever ratio, then relating this sleeve displacement to the change in spring force via the spring stiffness.

**Key Points**

- The spring stiffness $s$ (also denoted $k$ in some references) has units of force per unit length (e.g., N/mm), representing how much additional compressive force the spring exerts per unit further compression.
- Once $s$ is known (or specified as a design requirement), the required **initial spring compression** (preload) can also be determined by considering equilibrium at either the minimum or maximum speed condition individually, ensuring the spring force at that specific radius correctly balances the centrifugal force and lever moments at that operating point.

### Range of Speed and Sensitiveness

**Key Points**

- The Hartnell governor's operating range is defined by the radii $r_1$ (minimum, at lower speed $\omega_1$/$N_1$) and $r_2$ (maximum, at higher speed $\omega_2$/$N_2$), analogous to the height variation in gravity-loaded governors but expressed here as a change in ball **radius** rather than governor **height**, since the sleeve-arm/ball-arm geometry converts axial sleeve motion into radial ball motion through the bell-crank ratio.
- The **sensitiveness** of the governor (or, conversely, its coefficient of insensitiveness) is defined in terms of the range of speed relative to the mean speed:



  $$\text{Sensitiveness} = \frac{N_2 - N_1}{N_{mean}}$$

  where $N_{mean}$ is typically the arithmetic mean of $N_1$ and $N_2$ — this parallels directly the coefficient of fluctuation of speed used in flywheel design, though here it characterizes the governor's speed-sensing range for a full sleeve travel rather than a cyclic engine speed fluctuation.
- A **stiffer spring** ($s$ larger) generally corresponds to a **wider** range of speed for a given sleeve travel (i.e., the governor requires a larger speed change to produce full sleeve movement), while a **softer spring** narrows the range of speed, making the governor more sensitive to smaller speed changes — this trade-off is directly analogous to, though mechanically distinct from, the loading trade-offs seen in gravity-loaded governors.

### Advantages of Spring Control over Gravity/Dead-Load Control

**Key Points**

- **Compactness**: Because the spring (not gravitational height) provides the restoring force, the Hartnell governor can be built much more compactly than a Watt, Porter, or Proell governor operating at the same speed, since it does not require a large physical height to achieve a workable sensitivity.
- **Higher operating speeds**: Spring stiffness can be selected independently of gravitational acceleration, allowing the Hartnell governor to operate effectively at the **much higher rotational speeds** typical of modern high-speed engines and turbines, where gravity-loaded designs would require impractically small heights (as seen in the Watt governor's $1/\omega^2$ scaling limitation).
- **Design flexibility**: The spring stiffness, lever arm ratio, and initial spring compression are all independently adjustable design parameters, giving the designer more freedom to tune sensitivity, range of speed, and physical size to a specific application compared to the more constrained geometric relations of gravity-loaded governors.

### Worked Example

**Example**

A Hartnell governor has ball mass $m = 3$ kg, ball arm length $a = 120$ mm, sleeve arm length $b = 100$ mm. At minimum speed $N_1 = 300$ rpm, the ball radius is $r_1 = 100$ mm; at maximum speed $N_2 = 330$ rpm, the ball radius is $r_2 = 130$ mm.

**Step 1 — Angular velocities:**

$$\omega_1 = \frac{2\pi \times 300}{60} = 31.42 \text{ rad/s}, \qquad \omega_2 = \frac{2\pi \times 330}{60} = 34.56 \text{ rad/s}$$

**Step 2 — Centrifugal forces at each extreme:**

$$F_{c1} = m\omega_1^2 r_1 = 3 \times (31.42)^2 \times 0.100 \approx 296.2 \text{ N}$$



$$F_{c2} = m\omega_2^2 r_2 = 3 \times (34.56)^2 \times 0.130 \approx 465.3 \text{ N}$$

**Step 3 — Spring stiffness:**

$$s = \frac{2(F_{c2}-F_{c1})}{r_2-r_1}\times\left(\frac{b}{a}\right)^2 = \frac{2(465.3-296.2)}{0.130-0.100}\times\left(\frac{100}{120}\right)^2$$



$$= \frac{2\times169.1}{0.030}\times(0.8333)^2 = \frac{338.2}{0.030}\times0.6944 \approx 11{,}273 \times 0.6944 \approx 7828 \text{ N/m}$$

**Step 4 — Sensitiveness (range of speed):**

$$N_{mean} = \frac{300+330}{2} = 315 \text{ rpm}$$



$$\text{Sensitiveness} = \frac{330-300}{315} = \frac{30}{315} \approx 0.0952$$

**Output**

This Hartnell governor requires a spring stiffness of approximately **7828 N/m** to operate between 300 rpm and 330 rpm over the specified radius range, corresponding to a sensitiveness (range of speed as a fraction of mean speed) of approximately **9.5%**.

### Hartnell Governor Mechanism Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 320">
<text x="90" y="20" font-size="14" font-weight="bold">Hartnell Governor Mechanism (svg_diagram)</text>
<line x1="240" y1="40" x2="240" y2="280" stroke="black" stroke-width="2" />
<text x="245" y="35" font-size="9">Spindle axis</text>


<path d="M 240,220 L 250,225 L 230,235 L 250,245 L 230,255 L 250,265 L 240,270" fill="none" stroke="`#9467bd`" stroke-width="2" />

<text x="255" y="245" font-size="9" fill="`#9467bd`">Spring</text>


<rect x="225" y="270" width="30" height="15" fill="#999" stroke="black" stroke-width="1" />
<text x="260" y="282" font-size="9">Sleeve</text>

<circle cx="180" cy="150" r="5" fill="black" />
<text x="140" y="145" font-size="9">Pivot</text>
<line x1="180" y1="150" x2="230" y2="270" stroke="#1f77b4" stroke-width="2" />
<text x="190" y="220" font-size="8" fill="#1f77b4">arm b</text>
<line x1="180" y1="150" x2="100" y2="130" stroke="#ff7f0e" stroke-width="2" />
<text x="110" y="120" font-size="8" fill="#ff7f0e">arm a</text>
<circle cx="100" cy="130" r="10" fill="#ff7f0e" />
<text x="60" y="115" font-size="9">Ball</text>

<circle cx="300" cy="150" r="5" fill="black" />
<line x1="300" y1="150" x2="250" y2="270" stroke="#1f77b4" stroke-width="2" />
<line x1="300" y1="150" x2="380" y2="130" stroke="#ff7f0e" stroke-width="2" />
<circle cx="380" cy="130" r="10" fill="#ff7f0e" />
</svg>

### Analysis Flow

```mermaid
flowchart TD
    A[Determine ball mass m, arm lengths a and b] --> B[Determine r1, N1 (min speed) and r2, N2 (max speed)]
    B --> C[Compute omega1 and omega2 from N1 and N2]
    C --> D[Compute centrifugal forces Fc1 = m omega1^2 r1 and Fc2 = m omega2^2 r2]
    D --> E[Compute spring stiffness s = 2 times Fc2-Fc1 over r2-r1 times b/a squared]
    E --> F[Compute sensitiveness = N2-N1 over N_mean]
    F --> G{Sensitiveness meets design requirement?}
    G -->|No| H[Adjust arm ratio b/a or spring stiffness s, recompute]
    G -->|Yes| I[Determine initial spring compression from equilibrium at one extreme]
    I --> J[Finalize Hartnell governor design]
    H --> C
```

### Practical Considerations

- **[Inference]** The basic Hartnell governor analysis presented here neglects the weight of the balls and bell-crank arms themselves (treating the spring as the sole restoring force), which is a reasonable approximation at the comparatively high rotational speeds for which spring-controlled governors are typically selected, since centrifugal and spring forces dominate over gravitational effects at such speeds; at lower speeds, gravitational effects on the arms may warrant inclusion in a more detailed analysis.
- The Hartnell governor's initial spring compression (preload) is a separate design parameter from the stiffness $s$; correctly setting this preload is essential to ensure the governor operates within its intended radius/speed range rather than being permanently at one extreme or requiring an unreasonably large centrifugal force to begin lifting the sleeve.
- Compared to the Watt/Porter/Proell family, the Hartnell governor's sensitiveness and range of speed depend on the interaction of **three** adjustable parameters (spring stiffness, bell-crank arm ratio, and initial compression) rather than primarily on height and dead-load mass, giving more design flexibility but also requiring more careful multi-parameter tuning to achieve a target sensitivity.
- **[Unverified]** Real Hartnell governors used in specific historical or modern applications may include additional refinements (such as adjustable spring preload mechanisms or non-linear spring characteristics) beyond this basic linear-spring model, and such refinements should be confirmed against the specific governor's actual design documentation rather than assumed from the idealized linear-spring analysis presented here.

### Next Steps

- Watt, Porter, and Proell governors (gravity/dead-load-controlled comparison family)
- Sensitivity of governors and the coefficient of insensitiveness
- Governor effort and power
- Isochronous governors and stability considerations
- Controlling force diagrams and governor stability analysis