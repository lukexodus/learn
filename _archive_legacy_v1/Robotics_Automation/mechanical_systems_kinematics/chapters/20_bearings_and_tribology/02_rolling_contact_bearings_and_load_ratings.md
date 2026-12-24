## Rolling contact bearings and load ratings


### Overview

Rolling contact bearings (also called rolling-element or anti-friction bearings) support rotating shafts through discrete rolling elements — balls or rollers — interposed between an inner and outer raceway, replacing the sliding friction of a plain bearing (covered under sliding contact bearing design) with predominantly rolling friction. This substantially lowers starting and running friction, particularly at low speed, and eliminates the dependency on establishing a hydrodynamic film that characterizes plain bearing operation. Rolling bearing selection and sizing is governed by standardized **dynamic and static load ratings**, defined and published according to ISO and ABMA (American Bearing Manufacturers Association) standards, allowing designers to compare and select bearings from different manufacturers using common rating conventions.

### Bearing Types and Element Geometry

- **Deep-groove ball bearings:** the most common general-purpose bearing, with balls riding in conforming grooved raceways; carries both radial and moderate axial (thrust) load simultaneously, tolerates some misalignment, and runs at high speed with relatively low friction.
- **Angular contact ball bearings:** raceway grooves are offset to create a contact angle, allowing higher axial (thrust) load capacity in one direction; often used in matched pairs (back-to-back or face-to-face) to handle thrust in both directions.
- **Cylindrical roller bearings:** line contact between rollers and raceway gives substantially higher radial load capacity than a ball bearing of similar envelope size, but generally limited or zero axial load capacity depending on design (some variants include a locating flange for limited thrust).
- **Tapered roller bearings:** rollers and raceways are conical, generating a contact angle that allows simultaneous high radial and axial load capacity; commonly used in matched pairs (e.g., automotive wheel hubs) to react thrust loads in both directions.
- **Spherical roller bearings:** barrel-shaped rollers running in a spherical outer raceway, providing high load capacity along with substantial self-aligning capability to accommodate shaft deflection or housing misalignment — used in heavy-duty applications (mining, pulp and paper, large gearboxes) where misalignment is unavoidable.
- **Thrust bearings (ball or roller):** designed specifically for axial load with the rolling elements oriented to react force parallel to the shaft axis, with limited or no radial load capacity depending on design.

### Dynamic Load Rating and L10 Life

**Basic dynamic load rating ($C$):** a catalog value specific to each bearing (dependent on size, internal geometry, and material), representing the constant radial (or axial, for thrust bearings) load a bearing can theoretically sustain for a rated life of one million revolutions with 90% statistical reliability (i.e., 90% of an identical population of bearings would survive at least that many revolutions before the first sign of fatigue spalling).

**L10 life equation:**

$$L_{10} = \left(\frac{C}{P}\right)^{p}$$

where $L_{10}$ is rated life in millions of revolutions, $C$ is the dynamic load rating, $P$ is the equivalent dynamic load actually applied, and $p$ is the life exponent:

- $p = 3$ for ball bearings (point contact — same exponent used for ball screws, reflecting the shared Hertzian point-contact fatigue physics)
- $p = 10/3$ for roller bearings (line contact — same exponent convention used for planetary roller screws)

**Life in operating hours** (converting from millions of revolutions using rotational speed $N$ in rev/min):

$$L_{10h} = \frac{10^6}{60N}\left(\frac{C}{P}\right)^{p}$$

### Equivalent Dynamic Load

Most real bearing applications involve combined radial and axial (thrust) loading simultaneously, which must be converted to a single **equivalent dynamic load** $P$ for use in the life equation:

$$P = XF_r + YF_a$$

where $F_r$ is the actual applied radial load, $F_a$ is the actual applied axial load, and $X$, $Y$ are radial and axial load factors specific to the bearing type and the ratio $F_a/F_r$ relative to a threshold value $e$ (also bearing-specific), both published in the bearing manufacturer's catalog or the applicable ISO 281 standard tables. [Unverified] The specific numeric values of $X$, $Y$, and $e$ vary by bearing series, internal design, and contact angle, so these factors must be taken from the specific bearing's catalog data rather than assumed as universal constants, even within the same broad bearing type (e.g., different deep-groove ball bearing series can have different $e$ thresholds).

### Static Load Rating

**Basic static load rating ($C_0$):** represents the load that produces a specified total permanent (plastic) deformation at the most heavily stressed rolling element/raceway contact — not a fatigue-life-based rating, but a limit against excessive permanent deformation under static or very slow-speed/oscillating loading, or under momentary shock loads.

**Static safety factor:**

$$s_0 = \frac{C_0}{P_0}$$

where $P_0$ is the equivalent static load. [Inference] Recommended minimum static safety factors are generally higher for applications with shock loading or where smooth, vibration-free operation is critical (e.g., precision machine tool spindles), and lower for applications where some permanent deformation is tolerable and smoothness is less critical; typical ranges cited in machine design references run from roughly 1.0–1.5 for normal smooth operation up to 3–5 or higher for shock-loaded or precision applications, though the applicable value should be confirmed against the bearing manufacturer's application guidelines for the specific service conditions.

### Worked Example — L10 Life Calculation

A deep-groove ball bearing has dynamic load rating $C = 12{,}500\text{ N}$, is subjected to a purely radial equivalent load $P = 2{,}500\text{ N}$, and operates at $N = 1{,}200\text{ rpm}$.

**Step 1 — L10 life in millions of revolutions** ($p=3$ for ball bearing):

$$L_{10} = \left(\frac{12{,}500}{2{,}500}\right)^3 = 5^3 = 125\text{ million revolutions}$$

**Step 2 — L10 life in hours:**

$$L_{10h} = \frac{10^6}{60 \times 1{,}200} \times 125 = \frac{10^6}{72{,}000} \times 125 = 13.89 \times 125 \approx 1{,}736\text{ hours}$$

**Step 3 — Combined loading variant:** if the same bearing instead experiences $F_r = 2{,}000\text{ N}$ radial and $F_a = 800\text{ N}$ axial, with catalog factors $X = 0.56$, $Y = 1.2$ applicable at this load ratio:

$$P = (0.56)(2{,}000) + (1.2)(800) = 1{,}120 + 960 = 2{,}080\text{ N}$$



$$L_{10} = \left(\frac{12{,}500}{2{,}080}\right)^3 = (6.01)^3 \approx 217\text{ million revolutions}$$

This illustrates that a bearing carrying a *lower* equivalent load (2,080 N combined vs. the 2,500 N pure-radial case) achieves a *longer* rated life — the equivalent load calculation, not the raw radial or axial component individually, governs life prediction whenever combined loading is present.

### Bearing Selection and Fit Considerations

**Life adjustment factors:** modern bearing life calculations often extend the basic L10 equation with additional multipliers for reliability level other than 90% ($a_1$), material and manufacturing quality ($a_2$), and operating conditions including lubrication adequacy ($a_3$), giving a modified life rating $L_{na} = a_1 a_2 a_3 L_{10}$ — reflecting improvements in bearing steel cleanliness and manufacturing precision since the original L10 rating convention was established. [Unverified] The specific values and calculation method for these adjustment factors are defined in the current ISO 281 standard and vary by bearing manufacturer's implementation, so the applicable factors should be taken from the standard or manufacturer's current published methodology rather than assumed generically.

**Shaft and housing fits:** rolling bearings are typically installed with an interference (press) fit on the rotating member (commonly the shaft, for the inner ring) and a clearance or transition fit on the stationary member (commonly the housing, for the outer ring), following standardized tolerance classes (e.g., ISO tolerance grades) to prevent creep (relative rotation between the ring and its mating surface) while avoiding excessive preload-induced internal clearance reduction.

**Internal clearance:** bearings are manufactured with a small internal radial clearance (standard clearance classes, e.g., C0/normal, C3, C4 for progressively larger clearance) to accommodate thermal expansion during operation and interference fit effects during installation; selecting the appropriate clearance class is part of the overall bearing specification alongside load rating.

### Comparison — Bearing Type Selection by Load Character

| Bearing Type | Radial Capacity | Axial Capacity | Misalignment Tolerance | Speed Capability |
| --- | --- | --- | --- | --- |
| Deep-groove ball | Moderate–high | Moderate (both directions) | Low–moderate | High |
| Angular contact ball | Moderate | High (one direction, or paired for both) | Low | High |
| Cylindrical roller | High | Low or none (design-dependent) | Low | High |
| Tapered roller | High | High (one direction, paired for both) | Low | Moderate |
| Spherical roller | High | Moderate | High (self-aligning) | Moderate |
| Thrust (ball/roller) | Low or none | High (axial only) | Low | Moderate–low |

### Illustration — L10 Life vs. Load Sensitivity

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<text x="320" y="26" text-anchor="middle" font-size="17" font-weight="bold">L10 Life Sensitivity to Load (svg_diagram)</text>
<line x1="90" y1="290" x2="580" y2="290" stroke="#333" stroke-width="2" />
<line x1="90" y1="290" x2="90" y2="60" stroke="#333" stroke-width="2" />
<text x="335" y="315" text-anchor="middle" font-size="12">Equivalent Load P →</text>
<text x="50" y="175" text-anchor="middle" font-size="12" transform="rotate(-90 50 175)">L10 Life →</text>

<path d="M 100 100 Q 200 200 300 260 Q 400 285 550 289" fill="none" stroke="#2b5d8a" stroke-width="3" />
<text x="180" y="120" font-size="11" fill="#2b5d8a">Ball bearing (p = 3)</text>

<path d="M 100 80 Q 210 210 310 265 Q 410 287 550 289.5" fill="none" stroke="#a84300" stroke-width="3" stroke-dasharray="5,3" />
<text x="330" y="230" font-size="11" fill="#a84300">Roller bearing (p = 10/3)</text>

<text x="335" y="55" text-anchor="middle" font-size="11">Life falls steeply with increasing load</text>

</svg>

### Bearing Selection Process Flow

```mermaid
flowchart TD
    A[Determine applied radial Fr and axial Fa loads, and shaft speed N] --> B[Select bearing type based on load character and misalignment]
    B --> C[Obtain catalog dynamic rating C and factors X, Y, e]
    C --> D[Compute equivalent dynamic load P = X Fr + Y Fa]
    D --> E[Compute L10 life using p=3 ball or p=10/3 roller exponent]
    E --> F{L10 life meets or exceeds required design life?}
    F -->|No| G[Select larger bearing, different type, or reduce load]
    G --> C
    F -->|Yes| H[Check static safety factor s0 = C0 / P0]
    H --> I{Static safety factor adequate for shock/precision needs?}
    I -->|No| G
    I -->|Yes| J[Specify fit class, internal clearance, and lubrication method]
```

**Related Topics**

- Sliding contact (journal) bearing design and hydrodynamic lubrication regimes
- ISO 281 life modification factors and reliability-adjusted life rating
- Bearing fit tolerance classes (shaft and housing) and creep prevention
- Angular contact and tapered roller bearing preload and matched-pair arrangements
- Lubrication methods for rolling bearings (grease vs. oil, relubrication intervals)
- Bearing failure modes: fatigue spalling, brinelling, and electrical fluting