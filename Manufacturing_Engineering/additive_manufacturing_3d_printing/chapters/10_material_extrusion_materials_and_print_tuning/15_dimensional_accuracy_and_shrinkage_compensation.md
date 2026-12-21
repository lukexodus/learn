## Dimensional Accuracy and Shrinkage Compensation


Dimensional accuracy is how closely a printed part matches the size in its CAD model. In Fused Filament Fabrication (FFF) / Fused Deposition Modeling (FDM), error has four independent sources: machine motion (axis scale, squareness, resolution), process geometry (line width, flow, first-layer squish, corner behavior), material contraction (thermal and crystallization shrinkage) and model/slicer approximation (tessellation, rounding of layer heights). They add up, but each has a different signature (constant offset, size-proportional scale, or feature-dependent distortion), so each is measured separately and compensated at the right point in the pipeline.

**Key Points**

- Error splits into a constant offset (independent of size, usually from line width and flow) and a size-proportional scale term (from axis scale and shrinkage). A linear fit of measured versus CAD size separates them.
- External features and internal features (holes, slots) have opposite offset signs and must be compensated separately.
- Calibrate in order: mechanical baseline (axis scale, squareness), flow and temperature, then material shrinkage, then offsets. Calibrating shrinkage on top of an uncalibrated axis scale double-counts error.
- Shrinkage depends on the material, temperature, cooling, chamber temperature, geometry and fillers, so store compensation values per filament profile and re-verify after changes.
- Absolute accuracy of well-tuned FFF parts is commonly quoted around ±0.1 to ±0.3 mm or about ±0.5% of the dimension, whichever is larger [Unverified: depends on printer, material, geometry and measurement method].
- Numeric ranges here are typical starting points. Behavior varies with hardware, firmware and slicer version.

### Fundamentals

#### Accuracy, Precision and Trueness

| Term | Meaning | Typical FFF cause of poor performance |
| --- | --- | --- |
| Trueness (systematic accuracy) | Mean of measurements versus the nominal size | Wrong axis scale, shrinkage, line-width offset |
| Precision (repeatability) | Spread of repeated prints | Loose belts, flow variation, drafts, filament diameter variation |
| Total accuracy | Combination of both | All of the above |

Compensation fixes trueness. It cannot fix poor precision, which needs mechanical and process stabilization.

#### Error Model

For a feature of CAD size $L_{cad}$, a first-order model of the printed and measured size $L_m$ is:

$$L_m = a\,L_{cad} + b$$

- $a$ is the scale factor, combining axis scale error and shrinkage (a value below 1 means the part comes out smaller).
- $b$ is the constant offset, mainly from line width, flow and first-layer effects. It is positive for external dimensions (parts grow) and negative for internal dimensions (holes shrink).

To print a target size $L_t$, solve for the CAD size:

$$L_{cad} = \frac{L_t - b}{a}$$

In terms of slicer controls, the scale correction is $100/a$ percent, and the offset correction is a per-side contour or hole offset of roughly $-b/2$ for external features.

#### Error Sources

| Category | Source | Typical signature |
| --- | --- | --- |
| Mechanical | Steps per mm or rotation distance error, belt stretch, backlash | Scale error that is the same across materials |
| Mechanical | Frame out of square, skewed gantry | Diagonals unequal, parallelogram parts |
| Mechanical | Z lead-screw error, binding, wobble | Periodic height error, Z ribbing |
| Process | Over-/under-extrusion (flow ratio) | Constant offset on all external and internal features |
| Process | Elephant foot (first layer squished outward) | Oversize at the base, within the first 1 to 3 layers |
| Process | Corner overshoot, pressure advance error, ringing | Corner bulges and ripples near edges |
| Process | Line-width mismatch and perimeter order | Offsets that vary with wall count |
| Material | Thermal contraction after solidification | Scale error proportional to size |
| Material | Crystallization shrinkage (semi-crystalline polymers) | Larger scale error, strong warp, anisotropy |
| Material | Moisture uptake after printing (nylon) | Parts grow after conditioning |
| Model | STL tessellation, slicer arc approximation | Holes and cylinders slightly polygonal |
| Geometry | Layer height quantization | Z height rounded to a multiple of the layer height |
| Measurement | Caliper contact on layer-line peaks | Reading biased high by surface roughness |

### Shrinkage Mathematics

#### Thermal Contraction

A road solidifies near the glass transition temperature $T_g$ (amorphous polymers) or the crystallization onset (semi-crystalline polymers) and then contracts as it cools. With coefficient of thermal expansion $\alpha$, the free linear strain over a temperature drop $\Delta T$ is:

$$\varepsilon = \alpha\,\Delta T$$

and the size change of a feature of length $L$ is $\Delta L = L\,\alpha\,\Delta T$. In practice the effective $\Delta T$ is measured from the temperature at which stress freezes in to room temperature. The heated bed holds the lower layers near its temperature until the part is released, so much of the contraction happens during cooldown.

**Example**

- PLA: $\alpha \approx 70\times10^{-6}\ \text{K}^{-1}$, $\Delta T \approx 60-25 = 35$ K, so $\varepsilon \approx 0.25\%$.
- ABS: $\alpha \approx 90\times10^{-6}\ \text{K}^{-1}$, $\Delta T \approx 105-25 = 80$ K, so $\varepsilon \approx 0.72\%$.

These are order-of-magnitude estimates [Inference: real values depend on grade, crystallinity, restraint by neighboring material and cooling rate].

#### Typical Shrinkage Ranges

| Material | Typical linear shrinkage | Notes |
| --- | --- | --- |
| PLA | about 0.2–0.4% | Low, amorphous-dominant behavior |
| PETG | about 0.3–0.6% | Low to moderate |
| ABS / ASA | about 0.4–0.9% | Strong dependence on chamber temperature and cooling |
| PC | about 0.5–0.8% | High processing temperatures |
| Nylon (PA) | about 1–2.5% | Semi-crystalline; also swells with moisture |
| PP | about 1.5–2.5% or more | Semi-crystalline, severe warp |
| TPU | about 0.5–1.5% | Highly variable by grade |
| Fibre-filled grades | Usually lower, especially along the fibres | Anisotropic |

[Unverified: ranges are typical literature and datasheet orders of magnitude and vary by grade, geometry and process.]

Shrinkage can differ between X, Y and Z, and between thick and thin sections. Larger parts show larger absolute error even at the same percentage, and shrinkage stress also produces warp (see compensation limits below).

#### Compensating a Known Shrinkage

If the final size must be $L_t$ and the material shrinks by a fraction $\varepsilon$, print the CAD size as:

$$L_{cad} = \frac{L_t}{1-\varepsilon} \approx L_t\,(1+\varepsilon)$$

**Example**

A nominal 100 mm part measures 99.4 mm. Shrinkage is $0.6\%$ and the slicer scale should be $100/99.4 = 100.604\%$.

### Axis Scale and Squareness

Material shrinkage should only be calibrated after the machine moves the correct distance.

#### Axis Scale (steps per mm / rotation distance)

Measure a long printed or traced distance, preferably with a low-shrinkage material and a size where shrinkage is small, then correct the axis.

Marlin (steps per mm):

$$\text{steps}_{new} = \text{steps}_{old}\times\frac{L_{nominal}}{L_{measured}}$$

Klipper (rotation distance, the distance moved per motor rotation):

$$rd_{new} = rd_{old}\times\frac{L_{measured}}{L_{nominal}}$$

**Example**

A commanded 100 mm move measures 99.2 mm. Marlin: $80.0 \times 100/99.2 = 80.645$ steps/mm. Klipper: $40.0\times 99.2/100 = 39.68$.

```gcode
; Marlin
M503                 ; report current M92 values
M92 X80.645          ; apply new X steps per mm
M500                 ; save to EEPROM
```

```ini
# Klipper (printer.cfg)
[stepper_x]
rotation_distance: 39.68
```

[Inference] A practical way to separate machine scale from material shrinkage is to calibrate the axes with PLA at moderate size (where shrinkage is small), then treat any additional per-material error as shrinkage. Dial-indicator or pen-plot measurements of travel give a shrinkage-free reference.

#### Squareness (Skew)

For a nominally square calibration print of side $s$, a squareness error $\delta$ (radians) shows up as unequal diagonals:

$$\delta \approx \frac{AC-BD}{s\sqrt{2}}$$

**Example**

For $s = 100$ mm and $AC-BD = 0.30$ mm: $\delta \approx 0.30/141.4 = 0.0021$ rad, about $0.12^\circ$.

Fix mechanical racking first (frame, gantry, belt lengths). Residual skew can be corrected in firmware:

```ini
# Klipper printer.cfg
[skew_correction]
```

```gcode
; measure AC, BD, AD of a printed square then:
SET_SKEW XY=141.60,140.90,100.05
SKEW_PROFILE SAVE=skew1
; add SKEW_PROFILE LOAD=skew1 to the start G-code
```

Marlin supports skew correction through `M852` when compiled with `SKEW_CORRECTION`. Check the documentation for how the factor is calculated.

### Process Geometry Effects

#### Line Width and Perimeter Offset

A slicer places the outer perimeter centerline half a planned line width $w_p$ inside the model outline. If the actual line width is $w_a$, the outer edge lands at:

$$\delta = \frac{w_a - w_p}{2}\ \text{outside the outline (per side)}$$

External sizes therefore grow by $w_a-w_p$ and hole diameters shrink by $w_a-w_p$.

**Example**

Planned 0.45 mm, actual 0.50 mm: external features are $+0.05$ mm larger, and a hole is $0.05$ mm smaller in diameter.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" font-family="sans-serif" font-size="12">
<rect width="720" height="320" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Perimeter Offset: External Growth and Hole Shrinkage (svg_diagram)</text>
<rect x="92" y="52" width="256" height="206" fill="#9ecae1" stroke="#1f4e79" stroke-width="2" />
<rect x="100" y="60" width="240" height="190" fill="none" stroke="#111111" stroke-width="1.5" stroke-dasharray="6 4" />
<circle cx="220" cy="155" r="37" fill="#ffffff" stroke="#1f4e79" stroke-width="2" />
<circle cx="220" cy="155" r="45" fill="none" stroke="#d62728" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="348" y1="90" x2="400" y2="90" stroke="#111111" stroke-width="1" />
<text x="408" y="94" fill="#111111">External edge: outward by d per side</text>
<line x1="257" y1="155" x2="400" y2="155" stroke="#111111" stroke-width="1" />
<text x="408" y="159" fill="#111111">Hole edge: inward by d per side</text>
<text x="408" y="204" fill="#111111">d = (w_actual - w_planned) / 2</text>
<text x="408" y="224" fill="#111111">External size +2d, hole diameter -2d</text>
<text x="408" y="244" fill="#111111">(offsets exaggerated for clarity)</text>
<line x1="100" y1="290" x2="140" y2="290" stroke="#111111" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="148" y="294" fill="#111111">Nominal outline</text>
<line x1="300" y1="290" x2="340" y2="290" stroke="#1f4e79" stroke-width="2" />
<text x="348" y="294" fill="#111111">Printed outline</text>
</svg>

Calibrate flow before using offsets, because an over-extruded print bulges and can distort corners. Use the slicer's contour/hole offsets only for what remains.

#### Elephant Foot

Elephant foot is the outward bulge of the first layers, caused by the nozzle squishing the first layer into the hot bed and by the weight of the part on still-soft lower layers. Typical slicer compensation values are 0.1 to 0.3 mm (the lower layers are inset by this amount). Measure external dimensions at least 2 mm above the bed so the foot does not bias the reading.

#### Corners, Pressure Advance and Ringing

Pressure advance (Klipper) / Linear Advance (Marlin) adds extra extruder motion proportional to velocity changes to compensate for filament compliance and melt pressure lag. Without it, corners bulge and line ends fill. Input shaping and acceleration limits reduce ringing, the ripple pattern at edges after sharp direction changes. Both affect apparent corner dimensions, so tune them before judging offset errors.

#### Holes, Tessellation and Polygons

Curved surfaces in STL files are polygons. For a circle of radius $r$ approximated by $n$ segments with vertices on the circle, the sagitta (chord-to-arc gap) is:

$$s = r\left(1-\cos\frac{\pi}{n}\right)$$

and the radius needed so the flats are tangent to the target circle is:

$$r' = \frac{r}{\cos(\pi/n)}$$

**Example**

For $r = 5$ mm and $n = 16$: $s = 5(1-0.9808) \approx 0.0096$ mm, and $r' = 5.098$ mm. This is small, but coarse STL exports (fewer segments) or hole geometry modeled as inscribed polygons can produce larger errors. Export at a fine tolerance, use STEP or 3MF files where supported, and enable arc fitting in the slicer only if the firmware handles arc moves well.

#### Horizontal Holes and Z Quantization

- Holes whose axis is horizontal lose circularity through layer stair-stepping and the unsupported top of the bore. Model them as teardrops or diamonds so the top needs no support, or ream them after printing.
- Z height is set by layer count. For first layer height $h_1$ and layer height $h$, the printed height is $h_1 + N h$ with $N=\text{round}((H-h_1)/h)$.

**Example**

For $H = 10.1$ mm, $h_1 = 0.2$ mm and $h = 0.28$ mm: $N = \text{round}(9.9/0.28) = \text{round}(35.36) = 35$ and the printed height is 10.0 mm, 0.1 mm short. Choose layer heights that divide the critical heights, or use variable layer height.

### Calibration Procedure

#### Pre-Conditions

| Item | Check |
| --- | --- |
| Filament | Dry; consistent diameter (average several measurements) |
| Extrusion | Extruder steps, temperature and flow ratio calibrated |
| Machine | Belts tensioned, frame square, Z axis free of binding |
| Settings | Production speeds, acceleration, cooling and temperatures |
| Environment | Draft-free, stable ambient temperature |

#### Calibration Artifact

Use a model with both external and internal features at several sizes, including at least one dimension above 100 mm if you print large parts. The OpenSCAD sketch below makes a row of external bars and a plate with holes. Review and scale it to your bed.

```openscad
// dim_cal.scad : external bars of increasing length + plate of holes
$fn = 128;
h = 4;
lengths = [10, 20, 40, 60, 80, 100];
for (i = [0 : len(lengths) - 1])
    translate([0, i * 14, 0]) cube([lengths[i], 10, h]);

holes = [3, 4, 5, 6, 8, 10];
translate([0, len(lengths) * 14 + 4, 0])
difference() {
    cube([len(holes) * 16 + 4, 16, h]);
    for (i = [0 : len(holes) - 1])
        translate([10 + i * 16, 8, -1]) cylinder(d = holes[i], h = h + 2);
}
```

#### Measurement Protocol

1. Print on the production surface at production settings, in the position and orientation used for real parts.
2. Let the part cool fully and condition it (for example 24 hours for nylon or large ABS parts) before measuring.
3. Measure external dimensions with calipers or a micrometer at three locations per feature and average. Keep the same contact orientation each time.
4. Measure holes with pin gauges, go/no-go plugs or inside-jaw calipers. Calipers contact the layer-line peaks, so readings are biased high by roughness [Inference: bias is of the order of the surface roughness amplitude].
5. Record measurements to 0.01 mm. Calipers are typically specified to about ±0.02 to ±0.03 mm, so do not over-interpret differences smaller than that.

#### Fitting Scale and Offset

The script below fits $L_m = a L_{cad} + b$ separately for external and internal features, then prints the slicer scale percent, the offset, and the compensated CAD size for target dimensions.

```python
#!/usr/bin/env python3
"""Fit measured = a * cad + b from calibration prints and print compensation values.

Use separate fits for external dimensions (bosses, widths) and internal dimensions (holes, slots).
"""
import argparse
import math


def parse_pairs(items):
    pairs = []
    for item in items:
        try:
            nominal, measured = (float(v) for v in item.split(":"))
        except ValueError:
            raise SystemExit(f"Bad pair '{item}', expected NOMINAL:MEASURED")
        pairs.append((nominal, measured))
    return pairs


def fit_line(pairs):
    n = len(pairs)
    if n < 2:
        raise SystemExit("Need at least two distinct sizes per fit")
    mx = sum(x for x, _ in pairs) / n
    my = sum(y for _, y in pairs) / n
    sxx = sum((x - mx) ** 2 for x, _ in pairs)
    if sxx == 0:
        raise SystemExit("Sizes must not all be equal")
    a = sum((x - mx) * (y - my) for x, y in pairs) / sxx
    b = my - a * mx
    ss = sum((y - (a * x + b)) ** 2 for x, y in pairs)
    rms = math.sqrt(ss / (n - 2)) if n > 2 else 0.0
    return a, b, rms


def report(label, pairs, targets):
    a, b, rms = fit_line(pairs)
    print(f"{label}: measured = {a:.5f} * cad {b:+.3f}   (residual sd {rms:.3f} mm, n={len(pairs)})")
    print(f"  implied scale compensation: {100.0 / a:.3f} %  ({(1.0 / a - 1.0) * 100:+.3f} % size change)")
    print(f"  constant offset: {b:+.3f} mm total ({b / 2:+.3f} mm per side for a symmetric feature)")
    print(f"  {'target':>8} {'cad':>9} {'change':>8}")
    for t in targets:
        cad = (t - b) / a
        print(f"  {t:8.2f} {cad:9.3f} {cad - t:+8.3f}")


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--external", nargs="+", required=True, metavar="NOMINAL:MEASURED")
    p.add_argument("--internal", nargs="*", default=[], metavar="NOMINAL:MEASURED")
    p.add_argument("--targets", nargs="*", type=float, default=[10, 25, 50, 100])
    a = p.parse_args()

    report("External", parse_pairs(a.external), a.targets)
    if a.internal:
        print()
        report("Internal", parse_pairs(a.internal), a.targets)


if __name__ == "__main__":
    main()
```

**Example**

The measurements below are illustrative inputs, not data from a real printer. External bars of 20, 50, 100 and 150 mm measure 20.13, 49.89, 99.53 and 149.12 mm. Holes of 5, 10 and 20 mm measure 4.74, 9.71 and 19.70 mm.

```bash
python3 dim_fit.py --external 20:20.13 50:49.89 100:99.53 150:149.12 --internal 5:4.74 10:9.71 20:19.70 --targets 10 25 50 100
```

**Output**

```plaintext
External: measured = 0.99230 * cad +0.284   (residual sd 0.014 mm, n=4)
  implied scale compensation: 100.776 %  (+0.776 % size change)
  constant offset: +0.284 mm total (+0.142 mm per side for a symmetric feature)
    target       cad   change
     10.00     9.792   -0.208
     25.00    24.908   -0.092
     50.00    50.102   +0.102
    100.00   100.490   +0.490

Internal: measured = 0.99757 * cad -0.255   (residual sd 0.013 mm, n=3)
  implied scale compensation: 100.243 %  (+0.243 % size change)
  constant offset: -0.255 mm total (-0.127 mm per side for a symmetric feature)
    target       cad   change
     10.00    10.280   +0.280
     25.00    25.316   +0.316
     50.00    50.377   +0.377
    100.00   100.499   +0.499
```

#### Reading the Result

- **External scale:** Large parts shrink by about 0.78% and small parts grow by a constant 0.28 mm, so a single percentage scale alone cannot fix both. The error crosses zero near 37 mm ($b/(1-a) = 0.284/0.0077$).
- **Internal features:** The hole diameters come out about 0.25 mm small with very little scale term, so they need a separate hole offset rather than a shrinkage percentage.
- **Compensated CAD sizes:** For a 10 mm external feature, the model asks for 9.79 mm (a reduction), while for a 100 mm external feature it asks for 100.49 mm (an increase). Both effects are real and opposite in sign.
- **Residual spread:** The fit residual standard deviation (about 0.014 mm) is below typical caliper uncertainty, which indicates the linear model describes this illustrative data adequately. With only three or four points, treat the fit as indicative and confirm by reprinting.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<rect width="720" height="300" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">External Size Error Versus CAD Size, Illustrative Fit (svg_diagram)</text>
<rect x="60" y="60" width="580" height="180" fill="none" stroke="#444444" stroke-width="1" />
<line x1="60" y1="120" x2="640" y2="120" stroke="#888888" stroke-width="1" stroke-dasharray="5 4" />
<line x1="253" y1="60" x2="253" y2="240" stroke="#dddddd" />
<line x1="447" y1="60" x2="447" y2="240" stroke="#dddddd" />
<line x1="60" y1="86" x2="640" y2="225" stroke="#1f77b4" stroke-width="2.5" />
<circle cx="137" cy="104" r="5" fill="#d62728" />
<circle cx="253" cy="133" r="5" fill="#d62728" />
<circle cx="447" cy="176" r="5" fill="#d62728" />
<circle cx="640" cy="226" r="5" fill="#d62728" />
<circle cx="203" cy="120" r="4" fill="none" stroke="#111111" stroke-width="1.5" />
<text x="54" y="64" text-anchor="end" fill="#111111">+0.5</text>
<text x="54" y="124" text-anchor="end" fill="#111111">0</text>
<text x="54" y="184" text-anchor="end" fill="#111111">-0.5</text>
<text x="54" y="244" text-anchor="end" fill="#111111">-1.0</text>
<text x="60" y="258" text-anchor="middle" fill="#111111">0</text>
<text x="253" y="258" text-anchor="middle" fill="#111111">50</text>
<text x="447" y="258" text-anchor="middle" fill="#111111">100</text>
<text x="640" y="258" text-anchor="middle" fill="#111111">150</text>
<text x="350" y="276" text-anchor="middle" fill="#111111">CAD size (mm)</text>
<text x="14" y="150" transform="rotate(-90 14 150)" text-anchor="middle" fill="#111111">Error, measured minus CAD (mm)</text>
<text x="80" y="78" fill="#111111">Offset +0.28 mm at small sizes</text>
<text x="212" y="108" fill="#111111">Crossover near 37 mm</text>
<text x="400" y="212" fill="#111111">Scale error dominates at large sizes</text>
</svg>

### Applying Compensation

#### Order of Operations

1. Fix axis scale and squareness in firmware.
2. Calibrate flow, temperature and pressure advance.
3. Apply per-material shrinkage (scale).
4. Apply contour, hole and first-layer offsets.
5. Reprint the artifact and verify.

#### Slicer Controls

Names and locations vary by slicer and version, so check yours and test the sign convention with a small print.

| Control | Purpose | Examples of where it appears |
| --- | --- | --- |
| Per-filament shrinkage (XY, Z) | Scales the whole model to counter material contraction | Filament settings in recent PrusaSlicer and OrcaSlicer versions; scaling factor in Cura |
| XY contour / external size compensation | Offsets outer walls inward or outward | PrusaSlicer "XY Size Compensation"; Orca "X-Y contour compensation"; Cura "Horizontal Expansion" |
| XY hole compensation | Offsets internal bores | Orca "X-Y hole compensation"; Cura "Hole Horizontal Expansion" |
| Elephant foot compensation | Insets the first layers | PrusaSlicer and OrcaSlicer "Elephant foot compensation"; Cura "Initial Layer Horizontal Expansion" |
| Precise outer wall / wall order | Outer-wall-first or precise wall placement improves outer dimensions | Available in some slicers (for example Orca) |
| Path resolution / arc fitting | Limits tessellation and path rounding error | G-code resolution, arc fitting settings |
| Layer height and first layer height | Quantizes Z to the target height | All slicers |

Keep each value in the filament or printer profile it belongs to: shrinkage in the filament profile, axis scale in firmware, and line-width offsets in the process profile.

#### Compensation Limits

- Compensation corrects average size. It does not fix warp, which comes from the stress gradient between layers and is covered by thermal and adhesion measures (heated chamber, cooling control, brims).
- A single percentage cannot correct features whose behavior depends on geometry (thin walls shrink differently than thick blocks). Use test pieces that resemble the real part.
- Different axes can need different values. Measure X, Y and Z separately for large or critical parts.

### Design for Dimensional Accuracy

| Technique | Benefit |
| --- | --- |
| Keep uniform wall thickness | More uniform cooling and shrinkage |
| Add fillets or chamfers to outside corners | Reduces corner bulge and stress concentration |
| Model first-layer chamfer or relief | Counteracts elephant foot |
| Orient critical bores along Z | Circular profile printed in the XY plane stays rounder |
| Use teardrop or diamond shapes for horizontal holes | Avoids unsupported bridging at the bore top |
| Add reaming allowance (0.1–0.3 mm) on critical holes | Finish with a drill or reamer after printing |
| Place critical features near the bed center, away from corners | Less skew and thermal variation |
| Split long parts and join with alignment features | Limits accumulated shrinkage and warp |
| Choose layer height that divides critical heights | Reduces Z quantization error |
| Design for tuned clearances, not nominal fits | Accounts for printer-specific tolerance |

Typical starting clearances per side for a 0.4 mm nozzle (tune with a test; results depend on printer and material):

| Fit type | Clearance per side (mm) |
| --- | --- |
| Press / interference | about −0.05 to +0.05 |
| Snug / sliding | about 0.10–0.20 |
| Free / loose | about 0.25–0.40 |

[Unverified: these are widely used starting points and may differ for your machine and material.] Apply fit clearances after compensation, never instead of it.

### Process Capability and Monitoring

Dimensional capability across many parts is summarized by the process capability index, with upper and lower specification limits $USL$ and $LSL$, mean $\mu$ and standard deviation $\sigma$:

$$C_{pk} = \min\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

**Example**

A bore specified as $50.00 \pm 0.20$ mm, with $\mu = 50.05$ mm and $\sigma = 0.04$ mm: $C_{pk} = \min(0.15/0.12,\ 0.25/0.12) = \min(1.25,\ 2.08) = 1.25$. The mean is shifted high, so recentring the process improves capability more than reducing scatter.

Practical monitoring:

- Print a small control artifact on every plate or each new spool, and log its measurements.
- Track values per filament, nozzle diameter and environment.
- Re-verify after changing nozzles (wear changes line width), belt tension, hotend or filament brand.

### Calibration Workflow

```mermaid
flowchart TD
    A["Calibrate mechanics: axis scale, squareness, flow, temperature"] --> B["Print calibration artifact at production settings"]
    B --> C["Condition part and measure external and internal features"]
    C --> D["Fit measured versus CAD per feature class"]
    D --> E{"Scale error above tolerance?"}
    E -- "Yes" --> F["Apply per-material shrinkage percent"]
    E -- "No" --> G{"Offset error above tolerance?"}
    F --> G
    G -- "Yes" --> H["Apply contour, hole and elephant foot compensation"]
    G -- "No" --> I["Reprint artifact and verify"]
    H --> I
    I --> J{"Within tolerance?"}
    J -- "No" --> C
    J -- "Yes" --> K["Save per-material profile and log values"]
```

### Troubleshooting

| Symptom | Likely cause | Adjustment |
| --- | --- | --- |
| All external dimensions too large, holes too small | Over-extrusion or oversized line width | Recalibrate flow ratio, then apply contour and hole offsets |
| Large parts small, small parts large | Combined shrinkage (scale) and positive offset | Fit scale and offset separately and apply both |
| X and Y differ | Axis scale error or belt tension difference | Calibrate each axis, check belts |
| Diagonals unequal | Frame out of square | Square the frame; use skew correction for residual error |
| Base wider than the upper part | Elephant foot | Elephant foot compensation, lower bed temperature, raise Z offset |
| Corners bulge | Pressure advance too low, acceleration too high | Calibrate pressure advance, reduce acceleration |
| Ripples near edges | Ringing | Input shaping, lower acceleration |
| Heights not on target | Layer quantization or Z axis error | Pick matching layer height, check Z lead screw and rotation distance |
| Holes oval | Axis scale mismatch or skew | Calibrate X and Y independently, correct skew |
| Parts grow over time (nylon) | Moisture absorption | Measure after conditioning, design for service condition |
| Compensation works for one filament only | Brand-specific shrinkage and flow | Keep separate profiles per filament |
| Good dimensions but parts bow | Warp from shrinkage stress | Chamber heating, cooling control, brims, geometry changes |

### Common Pitfalls

- Applying a shrinkage percentage to correct what is actually an axis scale or flow problem, then finding the profile fails with a different material.
- Compensating with only one test size and assuming the scale applies at all sizes, when offset and scale are mixed.
- Using the same offset sign for external and internal features.
- Measuring immediately after printing, before the part has cooled or conditioned.
- Measuring the elephant foot and treating it as the part's true size.
- Reading calipers over rough layer lines and comparing results at the 0.01 mm level.
- Changing temperature, cooling or nozzle without re-verifying, since each shifts shrinkage and flow.
- Treating compensation as a fix for warp.
- Ignoring slicer resolution and tessellation when printing small precision holes.
- Using nominal clearances in assemblies instead of clearances validated on the same printer and material.

**Conclusion**

Dimensional accuracy comes from separating error sources and correcting each at the right stage: mechanics in firmware, extrusion in flow calibration, material contraction as a scale factor in the filament profile, and line-width effects as signed offsets for external and internal features. A small artifact measured at several sizes and fitted with a linear model exposes both the scale and offset terms, and a repeat print confirms the result. Keep compensation values per material and nozzle, re-verify after any change in hardware, filament or temperature, and design clearances on top of, not in place of, a well-calibrated process.

**Related Topics**

- Temperature, flow and retraction calibration
- Pressure advance, input shaping and acceleration tuning
- First layer adhesion and warping control
- Interlayer bonding and anisotropy control
- Calibration of printer kinematics and squareness
- Metrology for printed parts: calipers, pin gauges and 3D scanning
- Tolerance and fit design for additive manufacturing
- Moisture management and material conditioning
- Statistical process control for additive manufacturing