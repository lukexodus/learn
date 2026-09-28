## Flat Belt Drive Kinematics

### Overview

Flat belt drive kinematics describes the motion relationships, contact geometry, and velocity behavior of a flexible flat belt wrapped around two (or more) pulleys, transmitting rotary motion and power via friction between the belt and pulley surfaces rather than through the positive tooth engagement used in gear trains. This distinction — friction-based rather than positive-mesh transmission — is the fundamental kinematic difference from every gear train architecture previously covered (simple and compound gear trains, epicyclic and planetary gear trains) and introduces phenomena, such as slip and creep, that have no direct gear-train analog.

### Basic Geometric Configuration

**Key Points**

- A flat belt drive consists of a **driver pulley** and a **driven pulley** connected by a continuous flexible belt loop, with the belt in contact with each pulley over an **arc of contact** (also called the wrap angle) determined by the pulley diameters and the center distance between them.
- **Open-belt drives** connect two pulleys rotating in the **same** direction, with the belt forming two straight (tangent) spans between the pulleys without crossing.
- **Crossed-belt drives** connect two pulleys rotating in **opposite** directions, with the belt spans crossing between the pulleys; crossed configurations are generally limited to lower speeds and specific applications due to belt-on-belt rubbing at the crossing point, which causes additional wear.
- **Quarter-turn (right-angle) belt drives** connect pulleys whose axes are perpendicular rather than parallel, requiring careful geometric arrangement (and typically a guide pulley) to maintain proper belt tracking.

### Velocity Ratio (Ideal, No-Slip Case)

For two pulleys of diameters $D_1$ (driver) and $D_2$ (driven), assuming no slip:

$$\frac{\omega_2}{\omega_1} = \frac{D_1}{D_2}$$

equivalently, since belt linear speed $v$ is common to both pulleys in the ideal case:

$$v = \omega_1 \frac{D_1}{2} = \omega_2 \frac{D_2}{2}$$

**Key Points**

- This relationship parallels the fixed-axis gear ratio relationship from simple and compound gear trains ($\omega_2/\omega_1 = N_1/N_2$ for gears), but uses pulley diameter directly rather than tooth count, since there is no discrete tooth-pitch constraint on a flat belt.
- Belt thickness introduces a subtlety: the belt's **effective (neutral-axis) diameter**, slightly larger than the pulley's outer diameter by roughly the belt thickness, is technically the correct diameter to use for precise velocity calculations, though this correction is often neglected for thin belts relative to pulley size. [Inference] Whether this thickness correction is significant depends on the ratio of belt thickness to pulley diameter for the specific application, and should be evaluated numerically rather than assumed negligible in all cases, particularly for smaller pulleys or thicker belts.

### Arc of Contact (Angle of Wrap)

For an open-belt drive with pulley radii $r_1$ (smaller) and $r_2$ (larger) and center distance $C$:

$$\alpha = \sin^{-1}\left(\frac{r_2 - r_1}{C}\right)$$

**Angle of wrap on the smaller pulley:** $\theta_1 = \pi - 2\alpha$ (radians)

**Angle of wrap on the larger pulley:** $\theta_2 = \pi + 2\alpha$ (radians)

For a crossed-belt drive:

$$\alpha = \sin^{-1}\left(\frac{r_1 + r_2}{C}\right)$$

**Angle of wrap (both pulleys, crossed configuration):** $\theta = \pi + 2\alpha$ (radians) — identical wrap angle on both pulleys in the crossed case, unlike the open case where wrap angle differs between the smaller and larger pulley.

**Key Points**

- The **smaller pulley always has a smaller wrap angle** in an open-belt configuration, which is significant because a smaller wrap angle means less total frictional contact available on that pulley — making the smaller pulley the typically limiting element for slip and power-transmission capacity in an open-belt drive.
- Crossed-belt drives achieve a **larger wrap angle on both pulleys** compared to the open configuration for the same pulley sizes and center distance, which increases available friction capacity — one practical advantage of crossed belts, offset by the belt-crossing wear issue noted above.

### Belt Length Calculation

**Open-belt drive:**

$$L = 2C + \frac{\pi}{2}(D_1+D_2) + \frac{(D_2-D_1)^2}{4C}$$

**Crossed-belt drive:**

$$L = 2C + \frac{\pi}{2}(D_1+D_2) + \frac{(D_1+D_2)^2}{4C}$$

**Key Points**

- These are standard approximate formulas widely used in belt-drive design; both are derived from the geometric sum of the two straight tangent spans plus the two wrapped arc lengths, expressed in terms of pulley diameters and center distance.
- Belt length is a practical design output used to select a standard belt size or to specify a custom belt length, and also constrains what center distance is achievable once a specific belt (fixed length) has been selected, particularly relevant when adjustable-center-distance tensioning is not available.

### Slip and Creep

**Key Points**

- **Slip** refers to gross relative sliding between the belt and pulley surface when the friction available is insufficient to transmit the required torque, causing the actual velocity ratio to differ measurably from the ideal no-slip ratio; slip generally increases with transmitted load and decreases as belt tension and wrap angle increase.
- **Creep** is a distinct, more subtle phenomenon: as the belt passes around a pulley, it alternates between the tight-side tension (higher) and slack-side tension (lower), and this changing tension causes the belt material to elastically stretch and contract slightly as it enters and leaves each pulley's arc of contact. This differential elastic elongation causes a very small relative velocity between belt and pulley surface even under otherwise ideal, non-slipping conditions — creep is generally understood as inherent to the physics of a tensioned elastic belt wrapped on a pulley, rather than a defect or sign of insufficient friction. [Inference] The magnitude of creep-induced velocity ratio deviation is generally small relative to gross slip in a properly designed drive, but the specific magnitude depends on belt elastic modulus, tension levels, and pulley diameters, so it should not be assumed negligible without checking for precision-sensitive applications.
- Because of slip and creep, the **actual velocity ratio in a real flat belt drive is always somewhat less than the ideal geometric ratio** computed from pulley diameters alone, and belt drives are consequently not considered a positive (exact) motion transmission method, unlike gear trains or (to a large extent) chain drives.

### Effect of Center Distance and Small-Pulley Wrap on Design

**Key Points**

- Excessively small center distance relative to pulley diameters increases the wrap-angle disparity between small and large pulleys and can create belt-flexing (bending fatigue) concerns on the smaller pulley, since the belt must bend to a tighter radius more frequently per unit time.
- Excessively large center distance increases belt length and can introduce belt whip/vibration concerns, particularly at high speed, and generally requires additional idler or tensioning provisions to manage sag on the slack side.
- [Inference] Practical belt-drive design guidance generally recommends a center distance within a moderate range relative to pulley diameters (neither too short nor excessively long) to balance these competing wrap-angle, fatigue, and vibration concerns, though the specific acceptable range depends on belt type, speed, and manufacturer specification rather than a single universal ratio.

### Worked Example

Given: An open-belt drive with driver pulley diameter $D_1 = 150\ \text{mm}$ rotating at $\omega_1 = 1200\ \text{rpm}$, driven pulley diameter $D_2 = 450\ \text{mm}$, center distance $C = 900\ \text{mm}$.

**Ideal velocity ratio:**

$$\omega_2 = \omega_1 \times \frac{D_1}{D_2} = 1200 \times \frac{150}{450} = 400\ \text{rpm}$$

**Wrap angle calculation:**

$$r_1 = 75\ \text{mm}, \quad r_2 = 225\ \text{mm}$$



$$\alpha = \sin^{-1}\left(\frac{225-75}{900}\right) = \sin^{-1}(0.1667) \approx 9.59°= 0.1674\ \text{rad}$$



$$\theta_1 = \pi - 2(0.1674) \approx 3.1416 - 0.3348 \approx 2.807\ \text{rad} \approx 160.8°$$



$$\theta_2 = \pi + 2(0.1674) \approx 3.1416 + 0.3348 \approx 3.476\ \text{rad} \approx 199.2°$$

**Belt length:**

$$L = 2(900) + \frac{\pi}{2}(150+450) + \frac{(450-150)^2}{4(900)} = 1800 + \frac{\pi}{2}(600) + \frac{90000}{3600}$$



$$L \approx 1800 + 942.5 + 25 = 2767.5\ \text{mm}$$

**Output:** Ideal driven-pulley speed is $400\ \text{rpm}$, with the smaller (driver) pulley wrapped at approximately $160.8°$ — the more limiting contact arc for friction capacity — and required belt length approximately $2767.5\ \text{mm}$. Actual driven speed in service will be slightly below $400\ \text{rpm}$ due to slip and creep, with the deviation increasing under higher transmitted torque.

### Diagram: Open vs. Crossed Belt Wrap Angle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340">
<text x="340" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Open vs. Crossed Belt Drive Geometry (svg_diagram)</text>


<text x="150" y="55" font-size="12" text-anchor="middle" font-family="sans-serif" font-weight="bold">Open belt drive</text>

<circle cx="80" cy="180" r="35" fill="none" stroke="`#2266cc`" stroke-width="2.5" />

<circle cx="240" cy="180" r="70" fill="none" stroke="`#cc4422`" stroke-width="2.5" />

<line x1="80" y1="145" x2="240" y2="110" stroke="#333" stroke-width="2" />

<line x1="80" y1="215" x2="240" y2="250" stroke="#333" stroke-width="2" />

<text x="150" y="300" font-size="9" text-anchor="middle" font-family="sans-serif">Same rotation direction; no crossing</text>

<text x="80" y="230" font-size="8" text-anchor="middle" font-family="sans-serif" fill="`#2266cc`">Smaller wrap angle</text>



<text x="530" y="55" font-size="12" text-anchor="middle" font-family="sans-serif" font-weight="bold">Crossed belt drive</text>

<circle cx="450" cy="180" r="35" fill="none" stroke="`#2266cc`" stroke-width="2.5" />

<circle cx="610" cy="180" r="70" fill="none" stroke="`#cc4422`" stroke-width="2.5" />

<line x1="450" y1="150" x2="610" y2="235" stroke="#333" stroke-width="2" />

<line x1="450" y1="210" x2="610" y2="125" stroke="#333" stroke-width="2" />

<text x="530" y="300" font-size="9" text-anchor="middle" font-family="sans-serif">Opposite rotation direction; belt crosses</text>

<text x="450" y="230" font-size="8" text-anchor="middle" font-family="sans-serif" fill="`#2266cc`">Larger wrap angle (both pulleys)</text>

</svg>

### Belt Drive Kinematic Analysis Flow

```mermaid
flowchart TD
    A[Define pulley diameters D1, D2 and center distance C] --> B[Compute ideal velocity ratio omega2/omega1 = D1/D2]
    B --> C{Open or crossed configuration?}
    C -->|Open| D[Compute wrap angles: theta1 = pi - 2 alpha, theta2 = pi + 2 alpha]
    C -->|Crossed| E[Compute equal wrap angle on both pulleys: theta = pi + 2 alpha]
    D --> F[Compute belt length using open-belt formula]
    E --> G[Compute belt length using crossed-belt formula]
    F --> H[Identify smaller-wrap-angle pulley as friction-capacity limiting element]
    G --> H
    H --> I[Estimate slip and creep effects under actual transmitted load]
    I --> J[Actual velocity ratio: slightly less than ideal geometric ratio]
```

**Conclusion**

Flat belt drive kinematics is governed by the ideal pulley-diameter velocity ratio familiar from gear-train reasoning, but is fundamentally distinguished by its friction-based (rather than positive-mesh) transmission, which introduces wrap-angle-dependent friction capacity, distinct open- and crossed-belt wrap and length geometry, and the slip and creep phenomena that make flat belt drives an inherently non-positive motion transmission method, in contrast to the exact ratio behavior of gear trains covered previously.

**Related Topics**

- Belt tension analysis (tight-side/slack-side tension ratio, capstan equation)
- V-belt and synchronous (timing) belt drives as alternatives addressing flat-belt slip limitations
- Belt drive power capacity and the effect of wrap angle on transmissible torque
- Idler and tensioner pulley design for belt drives with fixed center distance
- Belt material properties and their effect on creep and fatigue life