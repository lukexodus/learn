## Flywheel Sizing Calculations

### Overview

Flywheel sizing calculations translate the required moment of inertia — determined from the maximum fluctuation of energy and the target coefficient of fluctuation of speed — into concrete physical dimensions: rim mean radius, rim cross-sectional area, rim mass, and overall flywheel geometry. While earlier stages of the analysis (turning moment diagram, energy fluctuation, coefficient of fluctuation of speed) establish *how much* rotational inertia is needed, flywheel sizing addresses *how to physically build* a flywheel that provides that inertia safely and efficiently.

### Starting Point: Required Moment of Inertia

**Key Points**

The sizing process begins with the moment of inertia $I$ already determined from the energy-fluctuation relation:

$$I = \frac{\Delta E}{\omega_{mean}^2\,C_s}$$

where $\Delta E$ is the maximum fluctuation of energy (from the turning moment diagram), $\omega_{mean}$ is the mean angular velocity, and $C_s$ is the target coefficient of fluctuation of speed. This $I$ is the total moment of inertia required of the flywheel (and any other significantly rotating masses treated as part of the same effective inertia).

### Rim-Dominant Flywheel Model

**Key Points**

- For most flywheel designs, the **rim** (the heavy outer ring) is assumed to contribute the vast majority of the total moment of inertia, while the hub and spokes/web contribute comparatively little due to their much smaller radius from the axis (moment of inertia scales with radius squared, so mass concentrated near the outer rim dominates).
- Under this simplifying (and standard) assumption, the flywheel's moment of inertia is approximated using the **rim mass** $m_{rim}$ and the **mean rim radius** $R$ (radius to the centroid of the rim cross-section):



  $$I \approx m_{rim} R^2$$
- This approximation allows the sizing problem to be reduced to selecting a combination of rim mass and radius that satisfies the required $I$, subject to additional constraints from rim material strength and permissible rim velocity.

### Rim Mass and Radius Selection

**Key Points**

Given the required $I$, if a mean rim radius $R$ is chosen (often constrained by available space, shaft height, or existing design convention), the required rim mass follows directly:

$$m_{rim} = \frac{I}{R^2}$$

- Conversely, if the maximum allowable rim mass is constrained (e.g., by total flywheel weight limits), the required radius can instead be solved as:



  $$R = \sqrt{\frac{I}{m_{rim}}}$$
- In practice, the choice between prioritizing radius or mass is governed by a combination of packaging constraints (available space) and the maximum permissible rim peripheral (tangential) velocity, since a larger radius increases rim velocity at a given rotational speed, which is itself limited by material strength considerations (see below).

### Rim Cross-Section and Volume

**Key Points**

Once the rim mass $m_{rim}$ and mean radius $R$ are known, and a rim material of density $\rho$ is selected, the required rim volume is:

$$V_{rim} = \frac{m_{rim}}{\rho}$$

The rim volume relates to its cross-sectional area $A$ and mean circumference $2\pi R$ by:

$$V_{rim} = A \times 2\pi R \quad \Rightarrow \quad A = \frac{V_{rim}}{2\pi R} = \frac{m_{rim}}{2\pi R \rho}$$

This cross-sectional area $A$ is then further divided into rim width and thickness dimensions based on manufacturing considerations, available stock sizes, and structural/stress requirements.

### Rim Peripheral Velocity and Stress Limit

**Key Points**

- The rim's peripheral (tangential) velocity at mean radius $R$ and angular velocity $\omega$ is:



  $$v = \omega R$$
- Rotating rim material experiences a **hoop (tensile) stress** due to centrifugal effects, approximately:



  $$\sigma = \rho v^2$$

  (for a thin rim, where stress arises purely from the rim's own rotational inertia reacting against its own tensile strength holding it together).
- This stress must remain safely below the **permissible tensile stress** of the rim material (accounting for an appropriate factor of safety), which places an **upper limit on the peripheral velocity** $v$, and hence an upper limit on the product $\omega R$ for the material chosen:



  $$v_{max} = \sqrt{\frac{\sigma_{permissible}}{\rho}}$$
- If the required radius $R$ (from the moment-of-inertia calculation) would cause $v = \omega R$ to exceed $v_{max}$ for the chosen material at the given operating speed, the design must be revised — typically by choosing a **larger rim mass at smaller radius** (increasing cross-section rather than radius), by selecting a **stronger rim material**, or by re-examining whether a smaller $C_s$ trade-off is acceptable to reduce the required $I$.

### Step-by-Step Sizing Procedure

**Key Points**

1. Obtain $\Delta E$, $\omega_{mean}$, and target $C_s$ from the prior turning-moment/energy-fluctuation analysis.
2. Compute required $I = \Delta E / (\omega_{mean}^2 C_s)$.
3. Select a trial mean rim radius $R$ based on space constraints or established proportion to shaft/engine size.
4. Compute required rim mass $m_{rim} = I/R^2$.
5. Check peripheral velocity $v = \omega_{mean} R$ against the material's permissible velocity limit $v_{max}$ (derived from allowable stress and density).
6. If $v$ exceeds $v_{max}$: reduce $R$ and recompute $m_{rim}$ (increasing cross-section instead), or select a higher-strength rim material, then repeat the check.
7. Once $v \le v_{max}$ is satisfied, compute rim volume $V_{rim} = m_{rim}/\rho$, then cross-sectional area $A = V_{rim}/(2\pi R)$.
8. Finalize rim width and thickness from $A$, consistent with manufacturing practice and available material stock.

### Worked Example

**Example**

A flywheel is required to provide $I = 300$ kg·m² at a mean operating speed of $N_{mean} = 400$ rpm. A cast iron rim is proposed, with density $\rho = 7200$ kg/m³ and permissible tensile stress $\sigma_{permissible} = 6 \times 10^6$ Pa (after applying an appropriate factor of safety).

**Step 1 — Mean angular velocity:**

$$\omega_{mean} = \frac{2\pi \times 400}{60} = 41.89 \text{ rad/s}$$

**Step 2 — Permissible peripheral velocity:**

$$v_{max} = \sqrt{\frac{\sigma_{permissible}}{\rho}} = \sqrt{\frac{6\times10^6}{7200}} = \sqrt{833.3} \approx 28.87 \text{ m/s}$$

**Step 3 — Maximum permissible radius at this speed:**

$$R_{max} = \frac{v_{max}}{\omega_{mean}} = \frac{28.87}{41.89} \approx 0.689 \text{ m}$$

**Step 4 — Trial radius**, choosing $R = 0.6$ m (within the safe limit, allowing margin):

$$m_{rim} = \frac{I}{R^2} = \frac{300}{0.6^2} = \frac{300}{0.36} \approx 833.3 \text{ kg}$$

**Step 5 — Rim volume:**

$$V_{rim} = \frac{m_{rim}}{\rho} = \frac{833.3}{7200} \approx 0.1157 \text{ m}^3$$

**Step 6 — Rim cross-sectional area:**

$$A = \frac{V_{rim}}{2\pi R} = \frac{0.1157}{2\pi \times 0.6} = \frac{0.1157}{3.770} \approx 0.0307 \text{ m}^2$$

**Output**

A cast iron flywheel rim with a mean radius of **0.6 m**, mass of approximately **833.3 kg**, and cross-sectional area of approximately **0.0307 m²** (equivalently about 307 cm², which might be realized, for example, as a rim roughly 30 cm wide by 10 cm thick, subject to further proportioning) satisfies the required moment of inertia while keeping the peripheral velocity (approximately $0.6 \times 41.89 \approx 25.1$ m/s) safely within the material's permissible limit of 28.87 m/s.

### Rim Sizing Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 320">
<text x="80" y="20" font-size="14" font-weight="bold">Flywheel Rim Cross-Section (svg_diagram)</text>
<circle cx="240" cy="170" r="120" fill="none" stroke="black" stroke-width="1" />
<circle cx="240" cy="170" r="100" fill="none" stroke="#1f77b4" stroke-width="14" />
<text x="200" y="175" font-size="11" fill="white">Rim</text>
<line x1="240" y1="170" x2="340" y2="170" stroke="#d62728" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="260" y="160" font-size="10" fill="#d62728">R (mean radius)</text>
<circle cx="240" cy="170" r="20" fill="#ccc" stroke="black" stroke-width="1" />
<text x="220" y="175" font-size="9">Hub</text>
<line x1="240" y1="150" x2="240" y2="70" stroke="#2ca02c" stroke-width="2" />
<text x="245" y="65" font-size="9" fill="#2ca02c">Spoke/web (minor inertia contribution)</text>

<text x="90" y="300" font-size="10">Rim cross-section area A = width x thickness, sized from required rim mass</text>

</svg>

### Sizing Procedure Flow

```mermaid
flowchart TD
    A[Obtain Delta E, omega_mean, target C_s from energy fluctuation analysis] --> B[Compute required I = Delta E / omega_mean^2 times C_s]
    B --> C[Select trial mean rim radius R]
    C --> D[Compute required rim mass m_rim = I / R^2]
    D --> E[Compute peripheral velocity v = omega_mean times R]
    E --> F{v within material permissible limit v_max?}
    F -->|No| G[Reduce R, increase cross-section, or choose stronger material]
    G --> C
    F -->|Yes| H[Compute rim volume V_rim = m_rim / rho]
    H --> I[Compute cross-sectional area A = V_rim / 2 pi R]
    I --> J[Proportion rim width and thickness from A]
    J --> K[Finalize flywheel rim design]
```

### Practical Considerations

- **[Inference]** The thin-rim stress approximation $\sigma = \rho v^2$ assumes the rim's own centrifugal loading dominates and neglects contributions from spokes, hub constraint effects, and any stress concentration at spoke-rim junctions; for detailed engineering design (as opposed to a first-pass sizing estimate), a more complete stress analysis accounting for the actual rim, spoke, and hub geometry would typically be performed rather than relying solely on this simplified relation.
- The rim-dominant approximation ($I \approx m_{rim}R^2$, neglecting hub and spoke inertia) is standard practice and generally introduces only small error, but for flywheels with unusually massive hubs or webs relative to the rim, the hub/spoke contribution to total $I$ may need to be calculated separately and added.
- **[Unverified]** Specific factors of safety applied to rim material permissible stress, and specific material property values (density, tensile strength) for actual cast iron, steel, or other flywheel rim materials, vary by material grade and applicable design code, and should be confirmed against the specific material specification and governing design standard rather than assumed as fixed figures.
- Peripheral velocity limits are a genuine physical safety constraint — exceeding the safe rim velocity risks rim rupture under centrifugal loading, a serious failure mode — so the velocity check should never be skipped or treated as merely optional in a real design, even though it may not bind in every sizing scenario.

### Next Steps

- Coefficient of fluctuation of speed (source of the target $C_s$ used in sizing)
- Fluctuation of energy and speed (source of $\Delta E$ used in sizing)
- Flywheel materials and stress analysis in rotating rims
- Flywheels in punching presses and other non-engine energy-storage applications
- Flywheel design standards and permissible peripheral velocity guidelines