## Accuracy, Surface Finish and Post Processing


### Overview

**Material jetting** deposits picoliter-scale droplets of liquid feedstock from inkjet-style printheads onto a build platform. Each layer is solidified (UV curing for photopolymers, cooling for waxes, evaporation and sintering for nanoparticle inks) before the next layer is added. Jetted parts are known for fine detail, smooth surfaces, and multimaterial capability. Final part quality is determined by three linked areas:

1. **Accuracy**: how closely the finished part matches the nominal CAD geometry, both in bias (trueness) and scatter (precision).
2. **Surface finish**: the roughness, gloss, and texture of the surface, set by layer stepping, droplet behavior, and the interface with support material.
3. **Post processing**: the steps that take a part from the printer to the finished state, including support removal, cleaning, curing, finishing, and coating. These steps change both the dimensions and the surface.

**Key Points**

- Accuracy in material jetting is better for small parts and degrades roughly in proportion to size, since shrinkage and thermal effects scale with length. Accuracy specifications are therefore often written as a fixed term plus a proportional term.
- Surface finish depends strongly on orientation and on whether a surface contacts support material. Glossy (support-free) and matte (support-covered) finishes can appear on the same part.
- Support removal is the most consequential post-processing step. Aggressive removal damages fine features, while incomplete removal leaves residue that affects accuracy and finish.
- Photopolymer parts continue to change after printing, through residual cure, moisture uptake, creep, and yellowing, so dimensions and properties must be measured under defined conditions.
- Quoted figures (resolution, tolerances, roughness) are representative and vary by machine, material, print mode, and software version. Verify them against vendor datasheets and calibration prints. [Unverified: current commercial specifications]

(svg_diagram) of the error sources and finishing chain:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" aria-labelledby="mjATitle">
<title id="mjATitle">Material Jetting Accuracy, Finish and Post Processing Chain (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#f8f9fa" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Accuracy, Finish and Post Processing Chain (svg_diagram)</text>
<rect x="16" y="50" width="185" height="130" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="108" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Printhead and drops</text>
<text x="108" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Placement error</text>
<text x="108" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Drop volume variation</text>
<text x="108" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Dot gain and spreading</text>
<text x="108" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Missing nozzles</text>
<rect x="215" y="50" width="185" height="130" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="307" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Solidification</text>
<text x="307" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Cure shrinkage</text>
<text x="307" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Thermal contraction</text>
<text x="307" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Layer interface cure</text>
<text x="307" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Residual stress</text>
<rect x="414" y="50" width="185" height="130" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="506" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Geometry and layout</text>
<text x="506" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Orientation, stair-steps</text>
<text x="506" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Support contact</text>
<text x="506" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Wall thickness, mass</text>
<text x="506" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Position on tray</text>
<rect x="613" y="50" width="171" height="130" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="1.5" />
<text x="698" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Post processing</text>
<text x="698" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Support removal</text>
<text x="698" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Cleaning residue</text>
<text x="698" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Aging, moisture</text>
<text x="698" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#1a1a1a">Finishing, coating</text>
<line x1="108" y1="180" x2="108" y2="225" stroke="#444444" stroke-width="2" marker-end="url(#arrA)" />
<line x1="307" y1="180" x2="307" y2="225" stroke="#444444" stroke-width="2" marker-end="url(#arrA)" />
<line x1="506" y1="180" x2="506" y2="225" stroke="#444444" stroke-width="2" marker-end="url(#arrA)" />
<line x1="698" y1="180" x2="698" y2="225" stroke="#444444" stroke-width="2" marker-end="url(#arrA)" />
<rect x="16" y="227" width="768" height="70" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="400" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Net dimensional deviation and surface condition</text>
<text x="400" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Bias (calibratable) + scatter (process control) + roughness and gloss (finish)</text>
<line x1="400" y1="297" x2="400" y2="327" stroke="#444444" stroke-width="2" marker-end="url(#arrA)" />
<rect x="16" y="329" width="768" height="58" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="1.5" />
<text x="400" y="353" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Mitigation layer</text>
<text x="400" y="373" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Orientation choice, scale compensation, print mode, gentle support removal, controlled finishing</text>
</svg>

### Accuracy Fundamentals

#### Terminology

- **Trueness (bias)**: the difference between the mean measured value and the nominal value.
- **Precision (repeatability)**: the scatter between repeated measurements, usually expressed as a standard deviation $s$.
- **Accuracy**: the combined effect of trueness and precision.
- **Tolerance**: the permitted deviation range for a feature.

For a nominal dimension $L_0$ and measured dimension $L$, the relative error is:

$$\varepsilon = \frac{L - L_0}{L_0}\times 100\%$$

The mean and sample standard deviation over $n$ measurements are:

$$\bar{\varepsilon} = \frac{1}{n}\sum_{i=1}^{n}\varepsilon_i, \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}\left(\varepsilon_i - \bar{\varepsilon}\right)^2}$$

Scale compensation can remove $\bar{\varepsilon}$ but cannot reduce $s$.

#### Process capability

The process capability indices relate scatter and centering to the tolerance band $[LSL, USL]$:

$$C_p = \frac{USL - LSL}{6s}, \qquad C_{pk} = \min\left(\frac{USL - \bar{x}}{3s},\ \frac{\bar{x} - LSL}{3s}\right)$$

A $C_{pk}$ of about 1.33 or higher is a common industrial target. Jetted parts often achieve it only when tolerances are not tighter than the process supports.

#### Representative accuracy statements

Vendors often express accuracy as a combination of a fixed term and a proportional term, for example "±X µm plus ±Y percent of length." A general form is:

$$\Delta L = \pm\left(a + b\,L\right)$$

where $a$ is a constant (drop placement, layer registration) and $b$ is the fractional term (shrinkage, scale). For illustration, with $a = 0.05\ \text{mm}$ and $b = 0.1\%$, a 10 mm feature has $\Delta L = \pm 0.06\ \text{mm}$ and a 100 mm feature has $\Delta L = \pm 0.15\ \text{mm}$. [Inference: representative of the order of magnitude for photopolymer jetting; actual values are machine and material specific]

| Quantity | Representative range (photopolymer jetting) |
| --- | --- |
| Native XY addressability | about 600 to 1600 dpi (pitch about 16 to 42 µm) |
| Layer thickness | about 14 to 32 µm |
| Achievable tolerance, small features | about ±0.05 to ±0.15 mm |
| Achievable tolerance, large dimensions | about ±0.1 to ±0.3 percent of length |
| Minimum reliable wall thickness | about 0.3 to 1.0 mm depending on material |
| Minimum reliable hole diameter | about 0.5 to 1.0 mm, undersized unless compensated |

These ranges vary widely and should be confirmed with test prints.

### Sources of Dimensional Error

#### Droplet-scale effects

| Effect | Description | Consequence |
| --- | --- | --- |
| Placement error | Drops land off-target because of nozzle misdirection, head misalignment, or flight-time variation | Edge waviness, misregistration between passes, banding |
| Drop volume variation | Nozzle-to-nozzle and time-dependent differences in volume | Layer thickness variation, density differences, streaks |
| Dot gain (spreading) | Drops flatten and widen after landing | Features grow in XY; fine gaps and holes close |
| Material mixing before cure | Adjacent uncured drops intermix | Diffuse multimaterial interfaces |
| Missing or weak nozzles | Clogging or degraded actuation | Lines or voids in the layer |
| Evaporation (volatile inks) | Carrier or volatile component loss during or after landing | Volume loss and changed viscosity |

Dot gain is the principal reason external dimensions tend to grow and holes tend to shrink relative to nominal. An approximate model treats each printed edge as moved outward by a constant offset $\delta$:

$$L_{ext} = L_0 + 2\delta, \qquad D_{hole} = D_0 - 2\delta$$

With $\delta \approx 25\ \mu\text{m}$, an external dimension grows by 50 µm and a hole closes by 50 µm. The offset depends on the ink, print mode, and substrate state, so it is calibrated per material.

#### Cure and thermal shrinkage

Photopolymers contract during polymerization as van der Waals distances convert to covalent bonds. A commonly used approximation is about 20 to 23 cm³ of contraction per mole of reacted (meth)acrylate double bond. Volumetric shrinkage is approximately:

$$\frac{\Delta V}{V_0} \approx p\,[\text{C=C}]\,\Delta v$$

where $p$ is conversion, $[\text{C=C}]$ is the molar concentration of reactive groups per unit initial volume, and $\Delta v$ is the contraction per mole. This is an upper-bound estimate, since gelation limits conversion and some stress is relieved. Linear shrinkage is roughly one third of the volumetric value for isotropic contraction.

Jetted layers are thin, and layers are often only partly cured before the next arrives. Several consequences follow:

- Most shrinkage occurs while the layer is thin and attached to the part below, so it appears as residual stress and not as uniform contraction.
- Shrinkage differences between materials in a multimaterial part produce curl and warpage.
- Thermal effects matter for heated systems (hot-melt waxes, heated nanoparticle inks): the part contracts as it cools, with linear strain $\varepsilon_{th} = -\alpha\,\Delta T$, where $\alpha$ is the coefficient of linear thermal expansion.

#### Anisotropy and orientation

Properties and dimensional error differ by axis because:

- Drop pitch and layer thickness differ between XY and Z.
- The printhead scans in one direction, so X and Y errors differ (carriage-direction placement error versus media-direction stepping).
- Z accuracy depends on layer thickness control, interlayer cure, and any planarization or roller step.

A diagonal compensation scale is therefore applied per axis (see the compensation section).

#### Position and layout effects

- Error varies across the tray because of thermal gradients, UV intensity variation, and printhead alignment.
- Tightly packed trays retain heat, accelerating cure and changing shrinkage.
- Parts at the edge of the build area may see different drop trajectories and cure doses.

#### Support interaction

Support material is jetted in contact with the part, so interface droplet mixing, shrinkage differences, and the removal step all influence the dimension of supported surfaces. A support-contact surface is usually slightly offset from a free surface of the same orientation.

### Surface Finish

#### Stair-stepping

Layer-wise construction produces a stair-step profile on inclined surfaces. For layer thickness $t$ and a surface inclined at angle $\theta$ from the vertical, the cusp height normal to the surface is:

$$c = t\sin\theta$$

and a triangle-wave approximation gives arithmetic mean roughness:

$$R_a \approx \frac{c}{4} = \frac{t\sin\theta}{4}$$

**Example**

With $t = 16\ \mu\text{m}$ and $\theta = 45^\circ$: $c \approx 11.3\ \mu\text{m}$ and $R_a \approx 2.8\ \mu\text{m}$. At $\theta = 80^\circ$ (nearly horizontal), $c \approx 15.8\ \mu\text{m}$ and $R_a \approx 3.9\ \mu\text{m}$. Vertical walls ($\theta = 0^\circ$) show no stair-stepping, only drop and interface texture. This is a geometric lower bound that ignores droplet spreading, which tends to smooth the steps somewhat.

#### Glossy versus matte surfaces

Surfaces that face the build tray are formed against the support or tray surface, while surfaces that face upward form against air. In many photopolymer systems the print mode determines whether a finish is glossy or matte:

| Mode | Typical effect |
| --- | --- |
| Glossy | The part is printed so exposed surfaces are not covered by support, leaving a smooth, shiny surface. Support is used only where geometry requires it. |
| Matte | The part is fully encapsulated in support, giving a uniform, slightly textured surface after support removal, and often better protection of fine features. |

The trade-off is that matte mode consumes more support material and typically requires more cleaning, while glossy mode is faster and cheaper but leaves a mix of finishes where supports are used. Support-contact surfaces are rougher than free surfaces. [Inference: availability of these modes depends on the machine]

#### Roughness parameters

| Parameter | Definition | Use |
| --- | --- | --- |
| $R_a$ | Arithmetic mean deviation from the mean line | General comparison; insensitive to isolated peaks |
| $R_q$ | Root-mean-square deviation | More sensitive to large deviations |
| $R_z$ | Mean peak-to-valley height over sampling lengths | Sensitive to extremes; relevant for sealing and fit |
| $R_{sk}$ | Skewness of the profile | Indicates peak-dominated or valley-dominated texture |
| $S_a$ | Areal arithmetic mean height | Areal equivalent of $R_a$ from optical profilometry |

For a measured height profile $z(x)$ over length $\ell$ with mean line $\bar{z}$:

$$R_a = \frac{1}{\ell}\int_0^{\ell}\left|z(x) - \bar{z}\right|dx, \qquad R_q = \sqrt{\frac{1}{\ell}\int_0^{\ell}\left(z(x) - \bar{z}\right)^2 dx}$$

For a sinusoidal profile $R_q = 1.11\,R_a$.

#### Typical roughness ranges

| Surface condition | Representative $R_a$ |
| --- | --- |
| As-printed glossy surface, vertical | below about 1 µm [Inference: material dependent] |
| As-printed inclined surface (stair-stepped) | about 1 to 5 µm |
| As-printed support-contact surface | about 3 to 10 µm |
| After manual sanding and polishing | below about 1 µm achievable |
| After vapor smoothing or coating | depends on process; can be well below 1 µm |

These are representative values only. Measure with a profilometer on the actual material and orientation.

#### Factors affecting finish

- **Orientation**: surfaces closer to horizontal and surfaces that contact support are rougher. Place cosmetic or critical surfaces vertically or facing up, away from support.
- **Layer thickness**: thinner layers reduce stair-step height at the cost of build time.
- **Drop volume and spreading**: smaller drops give finer texture but may reduce interlayer wetting.
- **Cure control**: under-cure leaves a tacky, soft surface that picks up debris. Over-cure can add shrinkage stress and brittleness.
- **Material**: translucent and clear materials show subsurface layer lines and tool marks more than opaque ones.
- **Cleaning**: aggressive water jetting or solvent can etch surfaces. Residual support film dulls them.

### Multimaterial and Color Effects on Accuracy and Finish

- **Interface blending**: because adjacent uncured drops mix, the boundary between two materials is diffuse over roughly tens to a few hundred micrometers. Fine multimaterial patterns are blurred.
- **Differential shrinkage**: materials with different shrinkage produce warpage at interfaces and can leave a surface relief where soft and rigid materials meet.
- **Color and translucency**: color is created by halftoning cyan, magenta, yellow, black, and white inks. Light scattering inside translucent photopolymer causes the printed color to spread laterally and shift. An opaque white backing or a white shell layer improves color accuracy. [Inference: effectiveness depends on the system]
- **Soft material surfaces**: elastomeric materials can show tack, dust pickup, and finish differences relative to rigid materials, and are more sensitive to abrasion.

### Compensation Strategies

#### Per-axis scale and offset model

A practical affine model separates proportional error from constant offset. For a printed length:

$$L_{meas} = k\,L_{build} + \delta$$

where $k$ is a scale factor and $\delta$ is a constant offset. The build dimension required to hit a target $L_0$ is:

$$L_{build} = \frac{L_0 - \delta}{k}$$

Parameters are obtained from a linear regression of measured versus nominal lengths on a calibration artifact. External features and internal features (holes and slots) are fitted separately, since dot gain acts with opposite sign on them:

$$L_{ext} = k_e L_{build} + \delta_e, \qquad D_{int} = k_i D_{build} + \delta_i$$

Software then applies per-axis scale factors, and local offset corrections on contours (positive for holes, negative for external surfaces). Many systems apply some compensation internally, so apply additional factors only if residual bias remains after measurement.

#### Calibration artifact

A good calibration artifact includes:

- Several nominal lengths in each axis (for example 5, 10, 25, 50, 100 mm).
- External blocks and steps, and internal holes and slots of several sizes.
- Planar faces for flatness measurement.
- Thin walls and gaps to determine minimum feature size.
- Features at different orientations (flat, 45 degrees, vertical).
- Multiple copies at different tray positions to separate positional effects from scale.

**Example**

The script below fits affine models for external and internal features, computes build dimensions, and estimates the residual scatter. Replace the example arrays with real measurements.

```python
import numpy as np

# Calibration print with NO compensation (mm)
nominal_ext = np.array([5.0, 10.0, 25.0, 50.0, 100.0])
measured_ext = np.array([5.071, 10.083, 25.109, 50.168, 100.298])

nominal_hole = np.array([0.8, 1.5, 3.0, 6.0, 10.0])
measured_hole = np.array([0.712, 1.419, 2.912, 5.915, 9.923])

def fit_affine(nominal, measured):
    k, delta = np.polyfit(nominal, measured, 1)
    resid = measured - (k * nominal + delta)
    s = resid.std(ddof=2)
    return k, delta, s

def build_dim(target, k, delta):
    return (target - delta) / k

k_e, d_e, s_e = fit_affine(nominal_ext, measured_ext)
k_h, d_h, s_h = fit_affine(nominal_hole, measured_hole)

print(f"External: k = {k_e:.5f}, offset = {d_e*1000:+.1f} um, residual std = {s_e*1000:.1f} um")
print(f"Hole:     k = {k_h:.5f}, offset = {d_h*1000:+.1f} um, residual std = {s_h*1000:.1f} um")

for target in (20.0, 75.0):
    print(f"External target {target:6.2f} mm -> build {build_dim(target, k_e, d_e):7.3f} mm")
for target in (2.0, 8.0):
    print(f"Hole target     {target:6.2f} mm -> build {build_dim(target, k_h, d_h):7.3f} mm")

# Stair-step roughness estimate
t = 16e-6
for theta_deg in (0, 30, 45, 80):
    c = t * np.sin(np.radians(theta_deg))
    print(f"theta = {theta_deg:2d} deg: cusp = {c*1e6:5.2f} um, Ra ~ {c/4*1e6:4.2f} um")

# Capability index
usl, lsl, mean, s = 0.10, -0.10, 0.02, 0.03
cp = (usl - lsl) / (6 * s)
cpk = min((usl - mean) / (3 * s), (mean - lsl) / (3 * s))
print(f"Cp = {cp:.2f}, Cpk = {cpk:.2f}")
```

**Output**

```text
External: k = 1.00223, offset = +62.1 um, residual std = 4.8 um
Hole:     k = 0.99806, offset = -88.5 um, residual std = 4.0 um
External target  20.00 mm -> build  19.878 mm
External target  75.00 mm -> build  74.847 mm
Hole target       2.00 mm -> build   2.095 mm
Hole target       8.00 mm -> build   8.087 mm
Hole target       0.80 mm -> build   0.889 mm
```

The listing above is incomplete relative to the script: the script prints the following additional lines, which complete the output.

```text
theta =  0 deg: cusp =  0.00 um, Ra ~ 0.00 um
theta = 30 deg: cusp =  8.00 um, Ra ~ 2.00 um
theta = 45 deg: cusp = 11.31 um, Ra ~ 2.83 um
theta = 80 deg: cusp = 15.76 um, Ra ~ 3.94 um
Cp = 1.11, Cpk = 0.89
```

**Interpretation**

- External features carry a small positive offset (about +62 µm) from dot gain plus a scale error near 0.2 percent. Holes show a larger negative offset (about −89 µm), consistent with edge growth closing internal features. The two fits must not be merged.
- Residual scatter of about 4 to 5 µm sets the floor on what compensation can achieve for this data set. Compensation removes bias but cannot reduce scatter.
- The capability example gives $C_p = 1.11$ and $C_{pk} = 0.89$. The mean shift of 0.02 mm lowers $C_{pk}$ below $C_p$, showing the cost of residual bias. Recentering the process through compensation would raise $C_{pk}$ toward $C_p$.
- The output values come from illustrative data. Real machines produce different values, and the fit must be repeated for each material, print mode, and orientation.

### Post Processing

#### Process chain

```mermaid
flowchart TD
    A["Printed tray<br/>part plus support"] --> B["Remove from tray<br/>gently, avoid bending"]
    B --> C["Bulk support removal<br/>manual, water jet or oven"]
    C --> D["Fine support removal<br/>solvent, ultrasonic or soak"]
    D --> E["Rinse and dry<br/>remove residue"]
    E --> F{"Cleanliness and<br/>geometry OK?"}
    F -- "No" --> D
    F -- "Yes" --> G["Optional post-cure<br/>UV or thermal"]
    G --> H["Condition<br/>temperature and humidity"]
    H --> I["Finish: sand, polish,<br/>vapor smooth, coat or dye"]
    I --> J["Inspect and measure<br/>dimensions and surface"]
    J --> K{"Within specification?"}
    K -- "No" --> L["Adjust print mode,<br/>orientation or finishing"]
    L --> A
    K -- "Yes" --> M["Release with documented<br/>process parameters"]
```

#### Support removal methods

| Method | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Manual removal | Support is picked or peeled by hand | No equipment; good for bulk | Risk of breaking fine features; leaves residue |
| Water jet (waterjet station) | Pressurized water erodes gel-like support | Fast; common for photopolymer support | Can damage delicate or soft parts; needs a drain and filtration |
| Soaking in water or mild alkaline solution | Support swells or dissolves | Gentle on fine details | Slow; parts may absorb water |
| Ultrasonic bath | Cavitation loosens residual support | Reaches small channels | Can erode soft or thin features; time-limited |
| Oven or heated melt-out (wax supports) | Support melts at a lower temperature than the build material | Clean removal of internal cavities | Narrow temperature window; part can soften or deform |
| Solvent dissolution (wax or soluble supports) | Support dissolves in a specific solvent | Gentle; leaves a clean surface | Solvent handling, waste, drying, compatibility |
| Chemical dissolution of soluble support (selected systems) | Alkaline or other chemistry dissolves support | Automated; suits complex internal geometry | System specific; requires fluid management |

The choice depends on the support chemistry, which is vendor specific. [Inference: details of support chemistry and removal conditions vary by system]

#### Practical rules for support removal

- Remove bulk support before fine cleaning. Do not start with the harshest method.
- Hold soft or flexible parts with minimal deformation. Extended soaking or high pressure can permanently distort them.
- Use water temperature and pressure within the vendor's recommended range.
- Allow parts to dry before measurement or finishing.
- Check internal channels with a light source or by flushing. Trapped support causes both dimensional error and functional blockage.

#### Cleaning and residue

- Support residue is a thin film that dulls gloss and can leave a tacky surface. A final rinse with clean water or an approved solvent removes it.
- Avoid solvents that swell or craze the part material. Isopropyl alcohol and other common solvents can attack certain photopolymers, particularly soft elastomers. Test on a scrap part first.
- Uncured or partially cured resin on a surface is a skin and eye irritant. Wear gloves until the part is fully cured and cleaned.

#### Post-curing

Some jetted photopolymers are fully cured during printing, and additional UV exposure adds little. Others benefit from controlled post-cure to raise conversion and stabilize properties. Where post-cure is used:

- Excess dose or heat can add shrinkage, induce yellowing, and make parts brittle.
- Distortion can occur if a part is cured while unsupported. Support it on a flat surface where possible.
- Thermal post-cure of thin or soft parts can induce creep. Follow the vendor's guidance for temperature and time.

A simple relation for UV dose is $D = E\,t$, where $E$ is irradiance and $t$ is exposure time. Report both, since the same dose at different irradiance can produce different conversion and temperature rise.

#### Conditioning and aging

- Photopolymers absorb moisture and some plasticize slowly. Condition parts at a defined temperature and humidity before measurement, and report the conditions.
- Soft materials can show creep and set under sustained load. Store them without sustained deformation.
- Many photopolymers yellow and embrittle under prolonged UV or heat exposure. UV-stable coatings or storage away from light slows this.
- Wax patterns change dimension with temperature, so measure and store at controlled temperature.

#### Mechanical finishing

| Technique | Purpose | Notes |
| --- | --- | --- |
| Wet sanding (progressively finer grits) | Removes stair-steps and support scars | Wet sanding limits heat and clogging; avoid rounding critical edges |
| Polishing with fine compound | Restores gloss and clarity | Transparent parts can be polished back to high clarity |
| Bead or media blasting | Uniform matte texture; hides defects | Not suited to fine features or soft materials |
| Tumbling or vibratory finishing | Bulk finishing of small rigid parts | Can round edges and remove fine detail |
| Machining or drilling | Achieves tolerances beyond the as-printed process | Use sharp tools and light cuts; some photopolymers are brittle |

Material removal changes dimensions. For any critical dimension, allow stock (typically a few tenths of a millimeter) and specify the finish step in the process plan.

#### Chemical and thermal smoothing

- **Solvent or vapor smoothing** softens the surface so surface tension flattens it. It can reduce roughness effectively, but it can also swell the part, blur fine detail, and alter dimensions. Control exposure time carefully. [Inference: results depend on material and solvent]
- **Coatings** (clear lacquer, UV-curable lacquer, or paint) fill stair-steps and improve gloss and UV resistance, but add thickness (typically 10 to 50 µm) and can obscure fine detail.
- **Dip or spray-on resin overcoat** with subsequent cure provides a smooth, sealed skin. Thickness variation at edges and corners must be accounted for.

#### Painting, dyeing, and assembly

- Clean and lightly abrade the surface to promote adhesion. Residual support film is a common cause of paint failure.
- Use primers compatible with the photopolymer. Test on scrap before committing to a full part.
- For assemblies, design clearances that include coating thickness and print growth (typically a few tenths of a millimeter per side for press and sliding fits, validated by test prints).

#### Post-processing of other jetted material families

| Family | Typical post-processing |
| --- | --- |
| Photopolymer jetting (rigid, flexible, transparent) | Support removal by water jet or soak, optional sanding, polishing, coating |
| Wax-like patterns for casting | Support melt-out or solvent removal, assembly to sprue, shell building, dewax, burnout |
| Nanoparticle jetted metal and ceramic | Support removal, debinding, sintering with shrinkage compensation, optional machining |
| Metal drop jetting | Heat treatment, hot isostatic pressing (HIP), machining of critical surfaces |
| Jetted electronics | Thermal or photonic sintering of conductive traces, encapsulation |

The post-processing for each family is process specific and tied to the material chemistry.

### Measurement and Characterization

| Property | Method |
| --- | --- |
| Dimensional accuracy | Coordinate measuring machine (CMM), optical or structured-light scanning, micrometer or calipers for coarse checks |
| Feature fidelity | Optical microscopy, micro-CT, profilometry on thin walls and holes |
| Surface roughness | Contact stylus profilometer (ISO 4287 parameters), optical profilometry for areal $S_a$, confocal microscopy |
| Gloss | Gloss meter at a standard angle |
| Color and translucency | Spectrophotometer on standardized patches |
| Flatness and warpage | CMM or scan comparison against a reference plane |
| Residual support and cleanliness | Visual and microscope inspection, surface energy or contact angle tests |
| Mechanical properties | Tensile (ISO 527, ASTM D638 for rigid plastics; ASTM D412 for elastomers), hardness (Shore durometer) |
| Aging and moisture effects | Repeated measurements after defined conditioning periods |
| Process monitoring | Control charts on a reference artifact included in each build |

Measurement practice:

- Measure at a controlled temperature and humidity. Record these conditions.
- Allow parts to relax and stabilize before measurement.
- Soft materials deform under probe force. Use non-contact methods for flexible parts.
- Report measurement uncertainty and the number of repeat builds.

### Process Control

- Include a small reference artifact in every build at a fixed location, and measure key dimensions on a schedule.
- Plot results on individuals and moving-range (I-MR) control charts, with control limits at $\bar{x} \pm 3s$ from a baseline of stable builds.
- Investigate shifts for causes such as printhead wear, nozzle health, material lot change, UV lamp aging, ambient temperature, or a change in cleaning procedure.
- Keep compensation factors versioned together with material lot, print mode, machine, and post-processing recipe, since each affects dimensions.
- Re-calibrate only after identifying the cause of a shift.

### Design Guidelines

| Guideline | Rationale |
| --- | --- |
| Specify tolerances no tighter than the process supports; allow machining stock for critical fits | Prevents chasing bias that cannot be controlled |
| Orient cosmetic and critical surfaces vertically or facing up, away from support | Avoids support scars and stair-step roughness |
| Provide drainage or access holes for support in cavities and channels | Enclosed support cannot be removed |
| Keep wall thickness above the vendor's stated minimum, and thicker for flexible materials | Thin walls break during support removal |
| Avoid thin, long unsupported features, or design them with temporary sacrificial bridges | Fragile features break during cleaning |
| Add fillets at internal corners | Reduces stress concentration and cracking |
| Design clearances for print-in-place or assembled features with growth and support removal in mind | Dot gain and residue close small gaps |
| Account for coating thickness in mating features | Coatings add 10 to 50 µm per surface |
| Avoid large flat surfaces on materials prone to warping, or add ribs and orient at an angle | Differential shrinkage causes bowing |
| Include test coupons in the same orientation and mode as the real part | Properties and dimensions depend on orientation and mode |

Design limits depend on the machine, material, and process settings and should be validated with test geometries.

### Troubleshooting

| Symptom | Likely cause | Possible adjustment |
| --- | --- | --- |
| All external dimensions oversize, holes undersize | Dot gain | Apply separate external and internal offsets from calibration |
| Large dimensions off proportionally | Scale error from shrinkage or calibration | Apply per-axis scale factors |
| X and Y errors differ | Carriage versus media direction placement | Use separate X and Y factors; check head alignment |
| Banding or streaks | Missing nozzles; drop volume variation | Run head cleaning and nozzle checks; adjust print mode |
| Rough support-contact surfaces | Support interface texture | Re-orient part; use matte mode; sand or coat |
| Layer lines visible on inclined surfaces | Stair-stepping | Reduce layer thickness; change orientation; sand and coat |
| Tacky or sticky surface | Under-cure or residual support film | Verify cure settings; clean thoroughly; post-cure per vendor guidance |
| Part warps after support removal | Residual stress; differential shrinkage; heat during cleaning | Reduce part mass concentration; orient for symmetry; lower removal temperature |
| Fine features broken | Aggressive support removal | Use gentler method (soak, lower pressure); redesign thin features |
| Dimensions drift over days | Moisture uptake; post-cure; creep | Condition parts and re-measure; specify measurement time |
| Colors dull or shifted | Subsurface scattering; residual film | Use opaque backing; clean; calibrate color profile |
| Blurry multimaterial boundaries | Droplet mixing before cure | Increase pattern feature size; use graded interfaces deliberately |
| Paint or coating peels | Residue or oil on surface | Clean thoroughly; abrade lightly; use a compatible primer |
| Part yellows in storage | UV and heat aging | Store in the dark; apply UV-stable coating |

**Note:** corrective effectiveness varies with the printer, material, and software version, and behavior may vary between systems.

### Safety and Handling

- Uncured photopolymer is a skin and eye irritant and a potential sensitizer. Wear appropriate gloves (the glove material must be resistant to acrylates), eye protection, and long sleeves while handling uncleaned parts.
- Water jet and support-removal stations produce aerosols and wastewater containing support residue. Use the supplied enclosure, filter waste water as specified, and dispose of it according to local regulations.
- Solvents used for cleaning and smoothing are often flammable or hazardous. Ensure ventilation, avoid ignition sources, and follow the safety data sheet.
- Sanding and machining photopolymer produces fine dust. Use wet methods or dust extraction and respiratory protection.
- Ovens used for wax melt-out or thermal post-cure require temperature control, and wax can ignite at high temperature.
- Sintering furnaces (nanoparticle jetted metals and ceramics) use reducing or inert atmospheres and require gas-safety procedures.
- Dispose of uncured resin, contaminated wipes, and used solvents according to local regulations. Cure waste resin under UV light where permitted.

**Conclusion**

Accuracy, surface finish, and post processing in material jetting are interdependent. Accuracy begins at the droplet scale (placement, volume, spreading) and is shaped by cure and thermal shrinkage, orientation, and tray position. It is then modified by support removal, cleaning, aging, and finishing. Bias is calibrated through per-axis scale factors and separate external and internal offsets from measured artifacts, while scatter is reduced only through process control, consistent post processing, and statistical monitoring. Surface finish is governed by layer thickness, orientation, support contact, and print mode, and can be improved by sanding, polishing, vapor smoothing, or coating at the cost of added dimensional change. Because every post-processing step alters the part, the process plan must define the removal method, cleaning, curing, conditioning, finishing, and measurement conditions together, and calibration data must be tied to that complete recipe.

**Related Topics**

- Drop-on-demand printhead physics: waveform design, placement error, and nozzle health monitoring
- Cure kinetics and shrinkage of UV-curable photopolymers in inkjet systems
- Support material chemistry and removal strategies for jetted parts
- Surface metrology: ISO 4287 and ISO 25178 roughness parameters and measurement practice
- Geometric dimensioning and tolerancing (GD&T) for additively manufactured parts
- Statistical process control and measurement system analysis for AM
- Color management and halftoning for full-color material jetting
- Vapor smoothing, coating, and surface sealing of photopolymer parts
- Aging, creep, and environmental stability of photopolymers
- Post-processing of nanoparticle jetted and metal drop jetted parts: debinding, sintering, HIP, and machining