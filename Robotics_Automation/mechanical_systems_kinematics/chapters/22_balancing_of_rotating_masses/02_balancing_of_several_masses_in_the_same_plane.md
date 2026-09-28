## Balancing of Several Masses in the Same Plane

### Overview

Balancing of several rotating masses in the same plane is a static and dynamic balancing problem where multiple eccentric masses, all mounted on a single transverse plane of a shaft, must be counteracted so that the net centrifugal force on the shaft is zero. This is the simplest case of rotating mass balancing because all masses lie in one plane — there is no couple to consider, only a single resultant force that must be nullified.

### Fundamentals of Centrifugal Force

Each rotating mass $m_i$ located at radius $r_i$ from the shaft axis, rotating at angular velocity $\omega$, produces a centrifugal force:

$$F_i = m_i r_i \omega^2$$

Since $\omega^2$ is common to every mass on the same shaft (they all rotate together), the magnitude and direction of the resultant force depend only on the **mass-radius product** $m_i r_i$, treated as a vector quantity acting radially outward at the angular position $\theta_i$ of that mass.

### Condition for Balance

For the system to be in complete balance, the vector sum of all centrifugal forces must equal zero:

$$\sum_{i=1}^{n} m_i r_i \omega^2 = 0$$

Since $\omega^2 \neq 0$ for a rotating shaft, this reduces to:

$$\sum_{i=1}^{n} m_i r_i = 0 \quad \text{(vector sum)}$$

This vector equation is equivalent to two independent scalar (component) equations:

$$\sum m_i r_i \cos\theta_i = 0$$



$$\sum m_i r_i \sin\theta_i = 0$$

If both conditions are satisfied, the resultant of all $m_i r_i$ vectors is zero, and no net force is transmitted to the bearings from this plane.

### Graphical (Vector Polygon) Method

**Key Points**

- Each mass is represented as a vector whose length is proportional to $m_i r_i$ and whose direction corresponds to the angular position $\theta_i$ of that mass on the rotor, measured from a common reference line.
- All known vectors are drawn head-to-tail to scale, in their correct angular orientation, forming an open polygon.
- The vector required to close the polygon (from the end of the last known vector back to the start of the first) represents the balance mass vector $m_b r_b$, with its direction giving the angular position $\theta_b$ at which the balancing mass must be placed.
- The magnitude of the balance mass is found by measuring the closing vector's length against the same scale, then solving for $m_b$ once a convenient balancing radius $r_b$ is chosen: $m_b = \dfrac{(m r)_{\text{closing vector}}}{r_b}$.

This graphical approach is a direct application of vector polygon principles (as used in force/vector-diagram analysis for coplanar force systems) and gives a quick, visually verifiable solution without requiring simultaneous equations.

### Analytical Method

**Key Points**

- Choose a reference direction (typically along one of the masses, say mass 1, at $\theta_1 = 0°$).
- Resolve each $m_i r_i$ vector into horizontal (H) and vertical (V) components:



  $$H = \sum m_i r_i \cos\theta_i, \qquad V = \sum m_i r_i \sin\theta_i$$
- The resultant unbalance vector has magnitude:



  $$(mr)_R = \sqrt{H^2 + V^2}$$
- and direction:



  $$\theta_R = \tan^{-1}\left(\frac{V}{H}\right)$$

  (with quadrant determined by the signs of $H$ and $V$).
- The balancing mass $m_b$ must be placed at radius $r_b$ and angle $\theta_b = \theta_R + 180°$ (diametrically opposite the resultant), such that:



  $$m_b r_b = (mr)_R$$

Once $r_b$ is selected based on available design space, $m_b$ is calculated directly.

### Worked Example

**Example**

Consider four masses rotating in the same plane on a shaft:

| Mass | $m_i$ (kg) | $r_i$ (mm) | $\theta_i$ (°) | $m_i r_i$ (kg·mm) |
| --- | --- | --- | --- | --- |
| 1 | 10 | 100 | 0 | 1000 |
| 2 | 5 | 150 | 60 | 750 |
| 3 | 4 | 200 | 135 | 800 |
| 4 | 6 | 120 | 270 | 720 |

**Step 1 — Resolve into components:**

$$H = 1000\cos0° + 750\cos60° + 800\cos135° + 720\cos270°$$



$$H = 1000 + 375 - 565.7 + 0 = 809.3 \text{ kg·mm}$$



$$V = 1000\sin0° + 750\sin60° + 800\sin135° + 720\sin270°$$



$$V = 0 + 649.5 + 565.7 - 720 = 495.2 \text{ kg·mm}$$

**Step 2 — Resultant magnitude and direction:**

$$(mr)_R = \sqrt{809.3^2 + 495.2^2} \approx 948.7 \text{ kg·mm}$$



$$\theta_R = \tan^{-1}\left(\frac{495.2}{809.3}\right) \approx 31.5°$$

**Step 3 — Balancing mass:**

The balance mass must act opposite to the resultant, i.e., at $\theta_b = 31.5° + 180° = 211.5°$.

Choosing a convenient radius $r_b = 150$ mm:

$$m_b = \frac{948.7}{150} \approx 6.32 \text{ kg}$$

**Output**

A balance mass of approximately $6.32$ kg placed at radius $150$ mm and angular position $211.5°$ (measured from the same reference as mass 1) will bring the system into complete force balance.

### Vector Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 500">
<text x="150" y="25" font-size="16" font-weight="bold">Vector Polygon of mr (svg_diagram)</text>
<line x1="250" y1="250" x2="450" y2="250" stroke="black" stroke-width="1" stroke-dasharray="4,2" />
<text x="455" y="255" font-size="12">Reference (0°)</text>

<line x1="250" y1="250" x2="350" y2="250" stroke="#1f77b4" stroke-width="3" />
<text x="290" y="240" font-size="11" fill="#1f77b4">m1r1=1000</text>

<line x1="350" y1="250" x2="387" y2="185" stroke="#ff7f0e" stroke-width="3" />
<text x="355" y="200" font-size="11" fill="#ff7f0e">m2r2=750</text>

<line x1="387" y1="185" x2="330" y2="128" stroke="#2ca02c" stroke-width="3" />
<text x="330" y="145" font-size="11" fill="#2ca02c">m3r3=800</text>

<line x1="330" y1="128" x2="330" y2="200" stroke="#d62728" stroke-width="3" />
<text x="335" y="165" font-size="11" fill="#d62728">m4r4=720</text>

<line x1="330" y1="200" x2="250" y2="250" stroke="#9467bd" stroke-width="3" stroke-dasharray="6,3" />
<text x="255" y="215" font-size="11" fill="#9467bd">Closing = balance mr</text>
<circle cx="250" cy="250" r="4" fill="black" />
<text x="230" y="270" font-size="11">O</text>
</svg>

### Balancing Procedure Flow

```mermaid
flowchart TD
    A[List all masses m_i, radii r_i, angles theta_i] --> B[Compute m_i r_i for each mass]
    B --> C[Resolve each vector into H and V components]
    C --> D[Sum H components and V components separately]
    D --> E[Compute resultant magnitude sqrt of H squared plus V squared]
    E --> F[Compute resultant angle theta_R via arctan of V over H]
    F --> G[Place balance mass at theta_R plus 180 degrees]
    G --> H[Select convenient radius r_b]
    H --> I[Solve m_b equals resultant mr divided by r_b]
    I --> J[System balanced: net force equals zero]
```

### Practical Considerations

- **[Inference]** In practice, the balancing mass is often realized not as an added mass but as a removed mass (drilling) on the opposite side, or as a combination of both, depending on manufacturing constraints.
- The choice of $r_b$ is arbitrary in the analytical solution; larger $r_b$ values allow smaller balancing masses, which is often preferred to minimize added weight and rotational inertia.
- This method only balances the **resultant force** in the plane — it does not address any **unbalanced couple** that arises when masses lie in different axial planes along the shaft; that scenario requires the more general treatment of balancing masses in different planes.
- Real shafts may exhibit residual eccentricity due to manufacturing tolerances even after calculated balancing, so a small margin or subsequent trial-and-error balancing (as in dynamic balancing machines) is standard industrial practice.

### Next Steps

- Balancing of several masses rotating in different planes (introduction of couples and the couple polygon)
- Static vs. dynamic balancing distinctions
- Balancing machines and experimental balancing techniques
- Primary and secondary balancing of reciprocating masses
- Effect of residual unbalance on bearing loads and vibration