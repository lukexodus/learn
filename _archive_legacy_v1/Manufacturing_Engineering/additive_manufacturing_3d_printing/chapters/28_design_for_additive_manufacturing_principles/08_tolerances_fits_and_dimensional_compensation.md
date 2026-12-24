## Tolerances, Fits and Dimensional Compensation


### Overview

Additive manufacturing (AM) parts rarely come off the machine at exactly the dimensions in the CAD model. Layer-wise deposition, thermal cycles, finite beam or nozzle size, shrinkage, and post-processing all move the final geometry away from the design intent. Three related disciplines address this:

- **Tolerancing** specifies how much deviation from nominal is acceptable for a feature to still function.
- **Fits** specify the intended relationship between mating features (a hole and a shaft, a pin and a socket, a snap hook and a groove) as a controlled range of clearance or interference.
- **Dimensional compensation** deliberately modifies the model, toolpath, or process settings so the manufactured result lands inside the tolerance zone, usually by cancelling a measured, repeatable error.

**Key Points**

- Compensation corrects systematic error (bias and scale). It cannot remove random scatter, so process repeatability sets the achievable tolerance.
- Achievable tolerance depends on process, material, part size, orientation, build position, and machine calibration. Treat published figures as starting points and validate them on your own machine.
- Fits made directly from as-built AM surfaces need larger allowances than machined fits. Critical interfaces are often finished by machining, reaming, or tapping.
- A closed loop of print, measure, fit a correction, apply, and re-verify is the standard method for establishing compensation.

### Tolerance Terminology

| Term | Meaning |
| --- | --- |
| Nominal (basic) size | The theoretical dimension in the design model |
| Limits of size | Maximum and minimum permitted sizes |
| Tolerance | Difference between upper and lower limits ($T = \text{USL} - \text{LSL}$) |
| Bilateral / unilateral | Deviation split on both sides of nominal vs. entirely on one side |
| Fundamental deviation | The deviation that positions the tolerance zone relative to the zero line (ISO 286 system) |
| IT grade | International Tolerance grade; sets the zone width as a function of size (IT7 is tighter than IT11) |
| Datum | Theoretical reference feature from which geometric tolerances are measured |
| Maximum Material Condition (MMC) | The size at which a feature contains the most material (smallest hole, largest shaft) |

### Standards Landscape

| Standard | Scope |
| --- | --- |
| ISO 286-1 / -2 | System of limits and fits: IT grades, fundamental deviations, hole-basis and shaft-basis fits |
| ISO 2768-1 | General tolerances for linear and angular dimensions without individual indications |
| ISO 1101 / ASME Y14.5 | Geometrical tolerancing and GD&T (form, orientation, location, runout) |
| ISO/ASTM 52900 | Additive manufacturing terminology |
| ISO/ASTM 52902 | Test artifacts for geometric capability assessment of AM systems |

### Sources of Dimensional Error in AM

| Process family | Dominant error sources | Typical compensation approach |
| --- | --- | --- |
| Material extrusion (FFF/FDM) | Extrusion width and bead squash, thermal contraction, "elephant foot" at the first layers, undersized holes | Horizontal expansion offset, hole compensation, axis-wise scaling, flow calibration |
| Vat photopolymerization (SLA/DLP) | Overcure and light bleed, cure shrinkage, post-cure shrinkage, support-induced deformation | Spot/exposure compensation, scaling, post-cure parameter control |
| Powder bed fusion, polymer (SLS/MJF) | Cooling shrinkage, position-dependent thermal history, powder adhesion | Machine-side scale factors, anisotropic scaling, build-position rules |
| Powder bed fusion, metal (L-PBF) | Melt-pool width, residual-stress distortion, spring-back after cutting from the plate, powder adhesion on downskin surfaces | Beam offset, simulation-based pre-deformation, machining stock |
| Sinter-based routes (binder jetting, debound-and-sinter metal/ceramic) | Large linear shrinkage during sintering, anisotropic shrinkage, gravity sag | Scale factors per axis, sinter support design |
| Directed energy deposition / wire-arc | Bead geometry variation, heat accumulation, coarse near-net shape | Generous machining allowance |
| Material jetting | Droplet spreading, support removal, cure shrinkage | Process presets, scaling |

### Achievable Tolerances

The ranges below are indicative. They depend on machine, material, size, orientation, and calibration, and behavior may vary.

| Process | Typical as-built accuracy (indicative) |
| --- | --- |
| FFF/FDM | About ±0.2 mm or ±0.5% (whichever is greater) |
| SLA/DLP | About ±0.05 to ±0.15 mm |
| SLS/MJF (PA12) | About ±0.3% with a lower limit around ±0.2 to ±0.3 mm |
| L-PBF metal | About ±0.1 to ±0.2 mm, or ±0.1 to ±0.2% |
| Sintered metal (binder jetting) | About ±1 to ±2% as-sintered, tighter with calibration |
| DED / WAAM | About ±0.5 mm or worse; machining expected |
| Material jetting | About ±0.05 to ±0.1 mm |

[Inference] For features of 10 to 18 mm, these ranges correspond roughly to IT11 to IT14, so ISO IT6 to IT8 quality generally requires machining or other finishing.

### Tolerance Mathematics

**ISO tolerance grades.** The standard tolerance factor, for a size range with geometric mean $D$ in mm, is:

$$i = 0.45\sqrt[3]{D} + 0.001D \quad (\mu\text{m})$$

Tolerance widths follow as multiples of $i$ (for example IT6 = $10i$, IT7 = $16i$, IT8 = $25i$, IT9 = $40i$, IT11 = $100i$).

**Tolerance stack-up.** For an assembly dimension depending on $n$ toleranced contributors:

$$T_{wc} = \sum_{k=1}^{n} T_k \qquad\qquad T_{rss} = \sqrt{\sum_{k=1}^{n} T_k^2}$$

Worst-case stack-up guarantees interchangeability. Root-sum-square (RSS) assumes independent, centered, roughly normal errors and gives a tighter, statistical estimate. AM errors are often correlated (the same machine, orientation, and scale error affects every feature), so RSS can be optimistic. Use worst case where the errors share a common cause.

**Process capability.**

$$C_p = \frac{\text{USL}-\text{LSL}}{6\sigma} \qquad\qquad C_{pk} = \min\left(\frac{\text{USL}-\mu}{3\sigma},\ \frac{\mu-\text{LSL}}{3\sigma}\right)$$

$C_p$ measures spread against the tolerance. $C_{pk}$ also penalizes an off-center mean. Compensation shifts $\mu$ and so improves $C_{pk}$. It does not change $\sigma$.

**Stair-stepping.** For a sloped surface whose normal makes an angle $\theta$ with the build direction, idealized rectangular layers of thickness $t$ give a maximum cusp height (normal to the surface) of:

$$c = t\cos\theta$$

This falls to zero at vertical walls ($\theta = 90^\circ$) and approaches $t$ at shallow slopes. It is an idealization, and real layer profiles are rounded.

### Fits

#### Fit Classes

| Fit type | Relationship | Typical use |
| --- | --- | --- |
| Clearance | Shaft always smaller than hole | Sliding, rotating, and print-in-place joints |
| Transition | Clearance or interference possible | Location with light assembly force |
| Interference | Shaft always larger than hole | Press fits, permanent assembly |

For limit dimensions, the diametral clearance bounds are:

$$c_{min} = D_{min} - d_{max} \qquad\qquad c_{max} = D_{max} - d_{min}$$

The hole-basis system keeps the hole at a fixed tolerance zone starting at the nominal size and varies the shaft. Common ISO designations include H7/g6 (sliding), H7/h6 (locational clearance), H7/k6 (transition), and H7/p6 (press).

#### Fits in Additive Manufacturing

- Interference fits are unreliable on as-printed polymer parts because layer anisotropy and stress relaxation or creep change the grip over time. Prefer snap fits, crush ribs, heat-set inserts, or threaded fasteners.
- Machined H7-type fits are normally achieved by printing with stock and then reaming, boring, or turning the interface.
- As-built clearance fits need a deliberate allowance. Starting values often used for per-side clearance (validate with a calibration coupon, as they vary by machine and material):

| Process | Moving or print-in-place joint | Assembled slip fit |
| --- | --- | --- |
| FFF/FDM | 0.3 to 0.5 mm | 0.2 to 0.3 mm |
| SLA/DLP | 0.15 to 0.3 mm | 0.1 to 0.2 mm |
| SLS/MJF | 0.3 to 0.5 mm | 0.2 to 0.3 mm |
| L-PBF metal | 0.3 to 0.5 mm (also must clear trapped powder) | Machine instead |

#### Hole-Basis Clearance Fit Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="13">
<title>Hole-Basis Clearance Fit Tolerance Zones (svg_diagram)</title>
<rect width="640" height="340" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Hole-Basis Clearance Fit Tolerance Zones (svg_diagram)</text>

<line x1="60" y1="170" x2="600" y2="170" stroke="#222" stroke-width="2" stroke-dasharray="6,4" />
<text x="62" y="162" fill="#222">Basic size (zero line) 12.00 mm</text>

<rect x="150" y="110" width="140" height="60" fill="#cfe3f5" stroke="#2b6cb0" stroke-width="2" />
<text x="220" y="136" text-anchor="middle" fill="#1a365d">Hole zone</text>
<text x="220" y="154" text-anchor="middle" fill="#1a365d">0 to +0.30</text>

<rect x="350" y="210" width="140" height="60" fill="#fbd9b5" stroke="#c05621" stroke-width="2" />
<text x="420" y="236" text-anchor="middle" fill="#7b341e">Shaft zone</text>
<text x="420" y="254" text-anchor="middle" fill="#7b341e">-0.20 to -0.50</text>

<line x1="320" y1="170" x2="320" y2="210" stroke="#2f855a" stroke-width="3" />
<text x="326" y="196" fill="#2f855a">Min clearance 0.20</text>

<line x1="540" y1="110" x2="540" y2="270" stroke="#9b2c2c" stroke-width="3" />
<text x="546" y="194" fill="#9b2c2c">Max</text>
<text x="546" y="210" fill="#9b2c2c">clearance</text>
<text x="546" y="226" fill="#9b2c2c">0.80</text>
<text x="60" y="310" fill="#444">Values in mm (diametral). Vertical scale exaggerated for clarity.</text>
</svg>

### Geometric Tolerancing and Datums in AM

- **Form errors dominate in AM.** Flatness, cylindricity, and straightness are affected by warping, shrinkage gradients, and stair-stepping. Large flat faces in powder-bed and extrusion processes are prone to warping.
- **Datum strategy.** Choose datums that can be reproduced after post-processing, such as machined pads or reamed holes, rather than as-printed surfaces whose position depends on supports or the build plate.
- **Add functional datum features.** Small sacrificial pads, tooling holes, and fixture lugs let the part be located for machining and inspection.
- **Specify only what function requires.** Over-tolerancing AM parts raises cost because it forces machining or scrapping.
- **Orientation-dependent tolerances.** If the drawing has tight requirements in one direction (for example Z-height or a bore axis), orient the part so that direction lies in the most accurate axis of the process.

### Dimensional Compensation

#### 1. Global and Anisotropic Scaling

If a process shrinks the part by a fraction $s$ (as with cooling or sintering shrinkage), the printed size must be enlarged by:

$$S = \frac{1}{1-s} \qquad\qquad L_{print} = \frac{L_{target}}{1-s}$$

Using $1+s$ instead underestimates the factor, and the error grows quickly at the large shrinkage values of sinter-based processes. Shrinkage is often different along X, Y, and Z, so separate factors $S_x, S_y, S_z$ are applied.

#### 2. Offset (Kerf/Bead-Width) Compensation

The finite beam spot, melt pool, nozzle width, or cure bleed adds or removes material at the contour. A constant offset $\delta$ corrects it. External contours are offset inward and internal contours (holes) outward by the amount the process adds or removes. Slicers and build-preparation software expose this as horizontal expansion, XY size compensation, or beam/contour offset.

#### 3. Linear Calibration Model

Print features of known nominal size, measure them, and fit:

$$y = a\,x + b \qquad\qquad x_{comp} = \frac{y_{target} - b}{a}$$

The slope $a$ captures scale error and the intercept $b$ captures constant offset. External and internal features generally need separate fits, because they err in opposite directions. Fit each axis and feature class independently.

#### 4. Feature-Specific Compensation

Small holes typically come out undersized, and small pins oversized. The relative error grows as feature size decreases. Apply a hole-diameter correction (often a lookup or a size-dependent function) rather than a single global factor.

#### 5. Distortion Pre-Compensation (Simulation-Based)

For processes with significant residual stress, a thermo-mechanical simulation predicts the distortion field $u(X)$, so the distorted shape is $\phi(X) = X + u(X)$. The goal is a compensated geometry $X_c$ such that $\phi(X_c) = X_{nom}$. A common fixed-point iteration is:

$$X_{k+1} = X_k - \left(\phi(X_k) - X_{nom}\right), \qquad X_0 = X_{nom}$$

It repeats until the residual deviation is below a tolerance threshold. Commercial simulation and build-preparation tools implement variants of this idea. Accuracy depends on calibrated material and process models and on geometric fidelity of the simulation, so results may vary and must be verified by measurement.

#### 6. Machining Allowance

For surfaces that must meet a tighter tolerance or roughness than the process delivers, add stock so that finishing removes the as-built layer, the support witness marks, and expected distortion. The amount depends on process, size, and orientation. Allowances of a few tenths of a millimeter to a few millimeters are common depending on process (a rule of thumb, to be set from your own distortion data).

#### 7. Position and Orientation Dependence

Errors may vary with location on the build plate, build orientation, and part density in the build. Compensation derived in one position and orientation does not automatically transfer to another. Calibrate for the orientations and regions you will use in production.

### Calibration and Compensation Workflow

```mermaid
flowchart TD
    A["Define functional requirements and tolerances"] --> B["Select process, material, orientation"]
    B --> C["Print calibration artifact at multiple positions and orientations"]
    C --> D["Measure with CMM, scanner, or CT"]
    D --> E["Separate features: external, internal, per axis"]
    E --> F["Fit correction model: scale and offset"]
    F --> G["Apply compensation in CAD, slicer, or build-prep software"]
    G --> H["Print validation parts, not the calibration artifact"]
    H --> I["Measure and compute Cp and Cpk"]
    I --> J{"Within tolerance and capable?"}
    J -->|"Yes"| K["Release and monitor with SPC"]
    J -->|"No, bias remains"| F
    J -->|"No, scatter too high"| L["Reduce variation or add finishing"]
    L --> B
```

### Worked Example

**Example**

The script below applies five of the methods above: a linear calibration fit, anisotropic sintering compensation, ISO tolerance grades, a stair-step estimate, and process capability before and after centering.

```python
import math
import numpy as np

# 1) Linear calibration from measured external features
nominal  = np.array([10.0, 20.0, 30.0, 40.0, 50.0])
measured = np.array([10.18, 20.21, 30.26, 40.29, 50.35])
a, b = np.polyfit(nominal, measured, 1)
target = 25.00
x_comp = (target - b) / a
print(f"Fit: measured = {a:.4f}*nominal + {b:.3f}")
print(f"CAD value for 25.000 mm target: {x_comp:.3f} mm")

# 2) Anisotropic sintering shrinkage compensation
def scale_factor(s):
    return 1.0 / (1.0 - s)

sxy, sz = 0.16, 0.20
final = np.array([40.0, 40.0, 30.0])
factors = np.array([scale_factor(sxy), scale_factor(sxy), scale_factor(sz)])
print("Scale factors:", np.round(factors, 4))
print("Print size (mm):", np.round(final * factors, 2))

# 3) ISO tolerance factor for the 10-18 mm size range
D = math.sqrt(10 * 18)
i = 0.45 * D ** (1 / 3) + 0.001 * D
print(f"i = {i:.3f} um, IT7 = {16 * i:.1f} um, IT11 = {100 * i:.1f} um")

# 4) Stair-step cusp height
t, theta = 0.1, math.radians(60)
print(f"Cusp height: {t * math.cos(theta):.3f} mm")

# 5) Process capability before and after centering
usl, lsl, mu, sigma = 20.20, 19.80, 20.12, 0.04
cp = (usl - lsl) / (6 * sigma)
cpk = min(usl - mu, mu - lsl) / (3 * sigma)
cpk_centered = min(usl - 20.0, 20.0 - lsl) / (3 * sigma)
print(f"Cp = {cp:.2f}, Cpk = {cpk:.2f}, Cpk after centering = {cpk_centered:.2f}")
```

**Output**

```text
Fit: measured = 1.0042*nominal + 0.132
CAD value for 25.000 mm target: 24.764 mm
Scale factors: [1.1905 1.1905 1.25  ]
Print size (mm): [47.62 47.62 37.5 ]
i = 1.083 um, IT7 = 17.3 um, IT11 = 108.3 um
Cusp height: 0.050 mm
Cp = 1.67, Cpk = 0.67, Cpk after centering = 1.67
```

**Interpretation**

- The fit shows a scale error of about 0.4% and a constant oversize of about 0.13 mm. To obtain a 25.000 mm feature, the model dimension is set to 24.764 mm.
- With 16% XY and 20% Z shrinkage, a 40 x 40 x 30 mm final part is printed at about 47.62 x 47.62 x 37.5 mm.
- The computed IT7 of 17.3 µm and IT11 of 108.3 µm agree with the standard tables (18 µm and 110 µm) after rounding.
- The process spread is adequate ($C_p = 1.67$), but the off-center mean gives $C_{pk} = 0.67$. Compensation recovers $C_{pk} = 1.67$ without changing $\sigma$.

### DfAM Rules for Tolerance and Fit

- Tolerance only the features that need it, and relax the rest to the process's natural capability.
- Make a separate "print model" with compensation applied and keep the nominal design model unchanged, so design intent is preserved and compensation can be revised.
- Oversize or undersize features according to the measured feature-class bias: enlarge holes, trim pins.
- Put critical interfaces on finished (machined, reamed, tapped) features, and add stock plus datum pads to support that.
- Avoid large flat areas that must stay within tight flatness. Add ribs, split the part, or plan for finishing.
- Orient critical dimensions along the more accurate axis, and keep mating features in the same build orientation where possible so their errors are correlated and partly cancel in the fit.
- For small threads in polymer parts, use inserts or tap the holes instead of relying on printed threads (larger threads print more reliably).
- Allow for powder or resin evacuation and for support access in clearance joints.
- Design compliance into snap fits and crush features to absorb size variation.

### Metrology and Verification

- Measurement uncertainty should be much smaller than the tolerance, commonly 1:10 and not worse than about 1:4 as a rule of thumb.
- Common instruments: CMM for datums and critical features, optical or structured-light scanners for freeform surfaces, and X-ray computed tomography for internal features and channels.
- Measure after stabilization: after cooling, after post-cure, after stress relief, and after support removal, since each can change dimensions.
- Use test artifacts designed for AM (for example those described in ISO/ASTM 52902) to characterize accuracy, and validate on production-representative parts rather than only on the artifact.
- Track results with statistical process control. Recalibrate after material lot changes, machine maintenance, parameter changes, or drift in the measured mean.

### Common Pitfalls

- Using one global scale for all axes and feature types when errors are anisotropic or feature-dependent.
- Aiming at the tolerance limit instead of the mid-tolerance target.
- Over-fitting a model from too few measurements or from a single build position.
- Verifying only the calibration artifact and not independent validation parts.
- Attempting to compensate a drifting or unstable process. Stabilize the process first, because compensation assumes repeatable error.
- Applying compensation to the design model, which silently changes design intent and downstream analyses.
- Ignoring post-processing (heat treatment, sintering, support removal, polishing), which shifts dimensions after printing.

**Conclusion**

Dimensional control in AM combines three activities: specifying tolerances and fits that match what the process can repeatably deliver, compensating the systematic part of the error through scaling, offsets, calibration fits, and distortion pre-compensation, and finishing critical interfaces where as-built capability is insufficient. Compensation moves the mean onto target, so the final capability is set by process scatter. A disciplined calibrate, apply, validate, and monitor loop is what makes the results reliable.

**Related Topics**

- Geometric Dimensioning and Tolerancing (GD&T) for AM Parts
- Residual Stress and Distortion Simulation
- Support Structure Design and Removal
- Build Orientation Optimization
- Surface Roughness and Post-Processing
- Sintering Shrinkage Modeling for Binder Jetting
- Design of Print-in-Place Mechanisms and Compliant Joints
- Metrology and CT Inspection for AM
- Statistical Process Control and Process Qualification
- Test Artifacts and Machine Capability Benchmarking