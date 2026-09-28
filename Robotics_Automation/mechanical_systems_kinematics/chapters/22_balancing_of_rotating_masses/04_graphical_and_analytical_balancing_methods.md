## Graphical and Analytical Balancing Methods


### Overview

Graphical and analytical methods are the two complementary techniques used to solve rotating-mass balancing problems — whether for masses in a single plane or across multiple planes. Both methods are built on the same underlying physics (centrifugal force and couple vectors) but differ in how the governing vector equations are solved: graphically through scaled vector polygons, or analytically through trigonometric resolution and simultaneous equations.

### Common Physical Basis

For any rotating mass $m_i$ at radius $r_i$ and angular position $\theta_i$, rotating at angular velocity $\omega$, the centrifugal force is:

$$F_i = m_i r_i \omega^2$$

Because $\omega^2$ is identical for every mass on a common shaft, balance calculations work directly with the mass-radius product $m_i r_i$ as a vector quantity, and — when masses lie in different axial planes at distance $l_i$ from a reference plane — with the couple term $m_i r_i l_i$. Both the graphical and analytical methods aim to satisfy:

$$\sum m_i r_i = 0 \quad \text{(force balance)}$$



$$\sum m_i r_i l_i = 0 \quad \text{(couple balance, for multi-plane problems)}$$

The methods differ only in execution, not in the underlying condition being solved.

### Graphical Method

**Key Points**

- Each $m_i r_i$ (or $m_i r_i l_i$) vector is drawn to scale, at its correct angular orientation, using a chosen linear scale (e.g., 1 cm = 100 kg·mm).
- Vectors are placed head-to-tail in sequence to form a **vector polygon**.
- If the polygon closes on its own, the system is already balanced in that respect (force or couple).
- If it does not close, the vector required to close the polygon — drawn from the head of the last vector back to the tail of the first — represents the unbalance that a balancing mass must cancel.
- For two-plane problems, the **couple polygon** is drawn first to find the balancing mass in one plane, followed by the **force polygon** (which incorporates that result) to find the balancing mass in the second plane.
- The angular position of the balancing mass is read directly off the polygon using a protractor; the magnitude is measured with a scale ruler and converted using the chosen mass-radius scale.

**Advantages**

- Intuitive and visual — errors in vector direction are easy to spot.
- No need to solve simultaneous trigonometric equations by hand.
- Well suited to problems with several masses at irregular, non-standard angles, since drawing is simpler than resolving many oblique angles algebraically.

**Limitations**

- Accuracy is bounded by drafting precision — ruler and protractor readings introduce measurable error.
- Not well suited to computer automation or repeated recalculation (e.g., iterative design changes).
- Becomes visually cluttered with a very large number of masses.

### Analytical Method

**Key Points**

- Each vector is resolved into horizontal and vertical (or $x$–$y$) components using the standard trigonometric decomposition:



  $$H_i = m_i r_i \cos\theta_i, \qquad V_i = m_i r_i \sin\theta_i$$
- Components are summed algebraically:



  $$H = \sum H_i, \qquad V = \sum V_i$$
- The resultant unbalance magnitude and direction are computed as:



  $$(mr)_R = \sqrt{H^2 + V^2}, \qquad \theta_R = \tan^{-1}\left(\frac{V}{H}\right)$$

  (quadrant corrected according to the signs of $H$ and $V$).
- The balancing mass is placed at $180°$ opposite this resultant direction, with magnitude chosen by selecting a convenient radius:



  $$m_b = \frac{(mr)_R}{r_b}$$
- For multi-plane problems, the same resolution is performed twice — once for the $m_i r_i l_i$ couple terms (solved first, about a chosen reference plane) and once for the $m_i r_i$ force terms (solved second, after substituting the now-known balancing mass in one plane).

**Advantages**

- Higher precision — limited only by computational/trigonometric rounding, not drafting skill.
- Easily programmed into spreadsheets, calculators, or software for rapid, repeatable, or iterative design work.
- Scales cleanly to problems with many masses without loss of clarity.

**Limitations**

- Requires careful bookkeeping of angles and quadrant signs; a sign error in $\cos\theta_i$ or $\sin\theta_i$ is a common source of mistakes.
- Less immediately intuitive than a picture — errors can be harder to catch by inspection compared to a visibly open polygon.

### Comparative Summary

| Aspect | Graphical Method | Analytical Method |
| --- | --- | --- |
| Basis | Vector polygon (drawn to scale) | Trigonometric resolution + algebra |
| Precision | Limited by drafting/measurement | Limited only by calculation precision |
| Tooling | Ruler, protractor, drawing scale | Calculator, spreadsheet, or code |
| Best suited for | Few masses, quick visual check, teaching intuition | Many masses, repeated/iterative design, automation |
| Error sources | Drawing/measurement inaccuracy | Sign/quadrant mistakes in components |
| Output | Read off polygon (magnitude by ruler, angle by protractor) | Computed directly via formulas |

### Worked Comparison Example

**Example**

Two masses are to be balanced by a single balancing mass in the same plane: $m_1 r_1 = 500$ kg·mm at $\theta_1 = 0°$, and $m_2 r_2 = 400$ kg·mm at $\theta_2 = 90°$.

**Graphical approach:** Draw a horizontal vector of length proportional to 500 units at 0°, then from its tip draw a vertical vector of length proportional to 400 units at 90°. The closing vector — from the tip of the second vector back to the origin — is measured with a ruler and protractor, giving approximately 640 units at roughly 219° (i.e., 39° below the negative $x$-axis, in the third quadrant).

**Analytical approach:**

$$H = 500\cos0° + 400\cos90° = 500 + 0 = 500$$



$$V = 500\sin0° + 400\sin90° = 0 + 400 = 400$$



$$(mr)_R = \sqrt{500^2 + 400^2} = \sqrt{410000} \approx 640.3 \text{ kg·mm}$$



$$\theta_R = \tan^{-1}\left(\frac{400}{500}\right) \approx 38.7°$$

The balancing mass acts opposite the resultant, at $\theta_b = 38.7° + 180° = 218.7°$, with magnitude $m_b r_b = 640.3$ kg·mm.

**Output**

Both methods converge on essentially the same result (≈640 kg·mm at ≈219°), confirming that the graphical polygon is simply a scaled visual representation of the same trigonometric relationship used analytically.

### Vector Resolution Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400">
<text x="60" y="25" font-size="15" font-weight="bold">Graphical vs Analytical Resolution (svg_diagram)</text>
<line x1="200" y1="300" x2="380" y2="300" stroke="#999" stroke-width="1" />
<line x1="200" y1="300" x2="200" y2="100" stroke="#999" stroke-width="1" />
<text x="360" y="315" font-size="10">H (0°)</text>
<text x="205" y="95" font-size="10">V (90°)</text>

<line x1="200" y1="300" x2="320" y2="300" stroke="#1f77b4" stroke-width="3" />
<text x="240" y="315" font-size="11" fill="#1f77b4">m1r1=500 @ 0deg</text>

<line x1="320" y1="300" x2="320" y2="204" stroke="#ff7f0e" stroke-width="3" />
<text x="325" y="255" font-size="11" fill="#ff7f0e">m2r2=400 @ 90deg</text>

<line x1="320" y1="204" x2="200" y2="300" stroke="#9467bd" stroke-width="3" stroke-dasharray="6,3" />
<text x="230" y="240" font-size="11" fill="#9467bd">mb rb = 640.3 @ 218.7deg</text>
<circle cx="200" cy="300" r="4" fill="black" />
<text x="180" y="320" font-size="10">O</text>
</svg>

### Decision Flow: Choosing a Method

```mermaid
flowchart TD
    A[Balancing problem defined: masses, radii, angles, plane positions] --> B{Number of masses and precision needs?}
    B -->|Few masses, quick check, teaching context| C[Use graphical vector polygon method]
    B -->|Many masses, high precision, repeated calculation| D[Use analytical trigonometric method]
    C --> E[Draw vectors to scale head to tail]
    E --> F[Measure closing vector for magnitude and angle]
    D --> G[Resolve each vector into H and V components]
    G --> H[Sum components and compute resultant magnitude and angle]
    F --> I[Determine balancing mass and position]
    H --> I
```

### Practical Considerations

- **[Inference]** In modern industrial practice, the analytical method (implemented in software or embedded in balancing-machine firmware) has largely superseded manual graphical construction for production work, while the graphical method remains widely used pedagogically because it builds physical intuition for how unbalance vectors combine.
- Both methods require consistent angle referencing (a single fixed reference direction and consistent rotational sense, typically counter-clockwise) — mixing conventions between masses is a common source of error in either approach.
- For two-plane problems, neither method eliminates the two-stage structure (couple polygon/equations solved before force polygon/equations); the graphical/analytical choice applies independently to each stage.
- Modern computer-aided balancing (e.g., in CAD/CAE tools or dedicated balancing software) essentially automates the analytical method, and multi-plane, multi-speed flexible-rotor balancing is generally intractable by hand-graphical methods, reserving graphical techniques for simpler rigid-rotor teaching problems.

### Next Steps

- Balancing of several masses in the same plane (worked application of both methods)
- Balancing of masses in different planes (two-stage graphical/analytical procedure)
- Computer-aided and software-based balancing calculations
- Balancing machines and experimental verification of calculated results
- Sources of residual error in graphical vs. analytical balancing solutions