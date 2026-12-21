## Test Artifacts and Benchmark Geometries for Rule Validation


### Purpose and Scope

A **design rule** in additive manufacturing (AM) is a quantified constraint, such as minimum wall thickness, minimum hole diameter, maximum unsupported overhang angle, or minimum assembly clearance. It guarantees that a feature can be built, survives post-processing, and meets a functional requirement. Design rules are only trustworthy if they are validated against physical evidence for a specific **machine, material, parameter set, orientation, and post-processing route**.

A **test artifact** (also called a test part, coupon, or benchmark geometry) is a purpose-built part, or a set of features, designed so that a single build yields measurable evidence about process capability. A **benchmark geometry** is a standardized or widely adopted artifact whose results can be compared across machines, materials, sites, or time.

**Key Points**

- Rules derived from vendor datasheets or literature are *starting hypotheses*. Artifacts convert them into locally validated rules.
- Artifacts answer three distinct questions: *Can the process make this feature?* (resolution/feasibility), *How close to nominal is it?* (accuracy/precision), and *Does it perform?* (mechanical/functional).
- A validated rule always has a stated **confidence basis** (sample size, replication, pass criterion) and a **safety margin**.
- Validation is not one-off. Artifacts are re-run for re-qualification after machine maintenance, material lot changes, software/slicer updates, or parameter changes.

### Classification of Test Artifacts

| Category | Question answered | Typical outputs |
| --- | --- | --- |
| Feature resolution | What is the smallest feature that forms reliably? | Min wall, min pin, min hole, min slot, min gap, min text height |
| Dimensional accuracy | How far are dimensions from nominal? | Bias, scale error, per-axis shrinkage, standard deviation |
| Geometric form | How good is form/orientation/location? | Flatness, cylindricity, perpendicularity, parallelism, position |
| Overhang/support | At what angle or span does quality or success degrade? | Critical overhang angle, max bridge span, down-skin roughness |
| Assembly/clearance | What gap enables movement or fit? | Min clearance, press-fit interference, print-in-place hinge gap |
| Surface | What roughness/texture results? | Ra/Sa by orientation and angle |
| Mechanical | What strength/stiffness/ductility results? | Tensile, fatigue, impact, anisotropy |
| Thermal/process | What parameter window is stable? | Temperature towers, warpage, residual stress distortion |
| Depowdering/drainage | Can unfused material or resin be removed? | Min escape-hole diameter, channel clear rate |
| Position/uniformity | Does result vary over the build volume? | Position-dependent bias, plate-wide uniformity map |

### Relevant Standards and Reference Artifacts

- **ISO/ASTM 52902**: general principles for test artifacts used in geometric capability assessment of AM systems. It defines how to design an artifact, which features to include, and how to report results. It establishes the practice of assessing *capability* with a standardized evaluation set (details vary by edition).
- **ISO/ASTM 52900**: AM terminology (build orientation, build volume, support structure, and so on).
- **ISO/ASTM 52921**: coordinate systems and test methodologies, defining axes and build orientations (X, Y, Z conventions).
- **ISO/ASTM 52941** and related PBF acceptance-test documents: acceptance testing of laser metal powder bed fusion machines, including geometric and mechanical test builds (scope varies by edition).
- **ASTM F3122** and **ASTM E8/E8M** / **ISO 6892-1**: mechanical test methods and coupons for metals. **ASTM D638** / **ISO 527** cover plastics tensile bars, and **ISO 179 / ISO 180 / ASTM D256** cover impact.
- **ISO 4287 / ISO 21920** (profile roughness) and **ISO 25178** (areal roughness): surface texture parameters for surface artifacts.
- **ISO 286 / ISO 1101**: limits and fits, and geometric tolerancing, used to express and evaluate artifact results.
- **NIST AM Test Artifact** (Moylan et al., 2012/2014): a widely cited benchmark for powder bed systems with staircases, pins, holes, cylinders, and fine-feature structures that probe resolution, accuracy, and repeatability. It is designed to be measured by CMM or optical systems.
- **Kruth et al. benchmark part** (2005): early cross-machine benchmark for SLS/SLM processes featuring varied geometries for accuracy, surface, and feature tests.
- **Community FDM calibrations**: calibration cube, temperature towers, retraction towers, bridging/overhang ramps, tolerance/clearance plates, and composite boats such as 3DBenchy used as qualitative composite checks.

[Unverified] Exact clause numbers, annex contents, and artifact dimensions differ by standard edition. Consult the current published edition before claiming conformance.

### Benchmark Geometry Building Blocks

Each rule corresponds to one or more canonical features. Good artifacts combine them in a structured, replicated layout.

#### Feature Library

| Feature | Rule it validates | Design notes |
| --- | --- | --- |
| Wall ladder (increasing thickness) | Minimum wall thickness | Fix height and length; vary only thickness; repeat in X and Y |
| Pin/post ladder | Minimum standing pin diameter | Include aspect ratios to separate "forms" from "survives depowdering/handling" |
| Hole ladder (vertical and horizontal) | Minimum hole diameter, circularity, undersize | Horizontal holes show sag; vertical show shrinkage and clogging |
| Slot/gap ladder | Minimum gap between features | Fused-gap failures reveal thermal bleed or overcure |
| Embossed/engraved text | Minimum legible emboss/deboss | Vary stroke width and depth |
| Overhang ramp/fan (angles) | Critical overhang angle | Angled panels from 10° to 90° from the build plate in constant increments |
| Bridge series (spans) | Maximum unsupported span | Fixed thickness, varied span |
| Cantilever/tab series | Max unsupported length, curl/warp | Orientation-dependent |
| Staircase/step block | Layer-related stair-stepping, Z accuracy | Heights across multiples of layer thickness |
| Large flat plate | Flatness, warpage | Include thin and thick variants |
| Cylinder/sphere set | Form accuracy, circularity | Multiple diameters and orientations |
| Shaft-in-hole pairs | Clearance, interference fit | Range of diametral clearances, replicated in all three axes |
| Print-in-place hinge or captive ball | Minimum functional gap | Verifies mobility after cleaning |
| Escape-hole/drain channel set | Depowdering/resin drainage | Hole diameters against internal cavity volumes |
| Fine lattice/strut block | Min strut size, lattice manufacturability | Vary strut diameter and cell size |
| Thread series | Min thread pitch, M-size printability | Both external and internal |
| Tensile/impact bars | Mechanical properties | Orientation matrix (XY, XZ, ZX, ZY, 45°) |

#### Design Principles for Artifacts

1. **Isolate variables.** Change only one parameter per ladder (for example thickness only), keeping height, length, and neighbors constant.
2. **Use geometric progression or well-chosen increments.** Fine steps near the expected threshold, such as 0.1 mm increments around an expected limit of 0.5 mm.
3. **Replicate in orientation.** Features aligned with X, Y, and Z behave differently. Each ladder should be built in at least X and Y, and where relevant Z or angled.
4. **Replicate in position.** Place identical artifacts at the center and corners of the build plate to capture position-dependent variation.
5. **Keep it economical.** Artifacts should be small and fast. Large artifacts tempt teams to skip re-qualification.
6. **Embed identification.** Engrave a unique ID, build date, and parameter set so measurements remain traceable.
7. **Include datum features.** A flat base and clearly defined datum surfaces let metrology repeat consistently.
8. **Design for measurability.** Features must be reachable by calipers, pin gauges, CMM probes, or optical scanners. Avoid features smaller than the probe tip or scanner resolution.
9. **Include a "known good" anchor.** A large, easy feature (for example a 20 mm cube) yields a baseline for scale/shrinkage independent of fine features.
10. **Separate print failure from post-process failure.** Record whether a feature formed in the as-built condition and again after support removal, depowdering, cleaning, or machining.

### Illustration: Minimum Wall Coupon

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Minimum Wall Ladder Coupon (svg_diagram)</text>
<rect x="30" y="190" width="580" height="24" fill="#cccccc" stroke="#333333" />
<rect x="70" y="70" width="3" height="120" fill="#3366cc" />
<rect x="130" y="70" width="5" height="120" fill="#3366cc" />
<rect x="190" y="70" width="8" height="120" fill="#3366cc" />
<rect x="250" y="70" width="12" height="120" fill="#3366cc" />
<rect x="310" y="70" width="16" height="120" fill="#3366cc" />
<rect x="370" y="70" width="24" height="120" fill="#3366cc" />
<rect x="430" y="70" width="32" height="120" fill="#3366cc" />
<rect x="490" y="70" width="44" height="120" fill="#3366cc" />
<text x="72" y="236" text-anchor="middle">0.2</text>
<text x="132" y="236" text-anchor="middle">0.3</text>
<text x="194" y="236" text-anchor="middle">0.5</text>
<text x="256" y="236" text-anchor="middle">0.8</text>
<text x="318" y="236" text-anchor="middle">1.0</text>
<text x="382" y="236" text-anchor="middle">1.5</text>
<text x="446" y="236" text-anchor="middle">2.0</text>
<text x="512" y="236" text-anchor="middle">3.0</text>
<text x="320" y="254" text-anchor="middle">nominal wall thickness (mm, schematic, not to scale)</text>
<text x="320" y="55" text-anchor="middle" fill="#cc3333">Thin walls: warp, break, or fail to form. Thick walls: reliable.</text>
</svg>

### Validation Methodology

#### Workflow

```mermaid
flowchart TD
    A[Define candidate design rule] --> B[Select artifact and feature ladder]
    B --> C[Design experiment: orientations, positions, replicates]
    C --> D[Build with locked process parameters]
    D --> E[Record as-built and post-processed state]
    E --> F[Measure: gauges, CMM, scan, profilometer]
    F --> G[Analyze: pass rate, bias, spread, capability]
    G --> H{Meets acceptance criterion?}
    H -- No --> I[Adjust rule value or process parameters]
    I --> C
    H -- Yes --> J[Apply safety margin and publish rule]
    J --> K[Confirmation build on representative part]
    K --> L{Confirmed?}
    L -- No --> I
    L -- Yes --> M[Schedule periodic re-qualification]
```

#### Step 1: Define the Rule and Acceptance Criterion Before Building

Write the rule as a testable statement with a measurable criterion, for example: "A vertical wall of thickness $t$ and height 10 mm must survive depowdering and measure within ±0.15 mm of nominal in at least 95% of replicates."

Define explicitly:

- **Success criterion** (formed, intact after cleaning, within tolerance, mobile after cleaning).
- **Pass-rate threshold** (for example 90% or 95% at a stated confidence).
- **Process state** (as-built, stress-relieved, machined, tumbled, dyed, and so on).

#### Step 2: Design of Experiments

- **Factors:** feature size, orientation, plate position, material lot, parameter set.
- **Replication:** at least 3 replicates per feature condition for screening, and more for rule publication.
- **Randomization/blocking:** distribute artifacts across the plate so position effects are not confounded with orientation effects.
- **Full factorial vs fractional:** full factorial for few factors, fractional when the build volume or time is limited. Document aliasing in fractional designs.

#### Step 3: Statistical Treatment of Pass/Fail Data

For binary outcomes (feature formed or not), estimate the success probability $p$ with a one-sided lower confidence bound. If all $n$ trials succeed, the exact one-sided $(1-\alpha)$ lower bound is:

$$p_L = \alpha^{1/n}$$

For $\alpha = 0.05$:

| Replicates $n$ (all pass) | Lower 95% bound on $p$ |
| --- | --- |
| 5 | ≈ 0.55 |
| 10 | ≈ 0.74 |
| 30 | ≈ 0.91 |
| 59 | ≈ 0.95 |

This is why a "worked once" feature is not a validated rule. For general counts, use the Clopper–Pearson interval, where the lower bound with $k$ successes in $n$ trials is the $\alpha$-quantile of $\text{Beta}(k,\,n-k+1)$.

For continuous outcomes (dimensions), model measured error per axis and per feature size:

$$e_i = L_{meas,i} - L_{nom}$$

Report the mean bias $\bar{e}$, standard deviation $s$, and range per condition. Where a tolerance band $[LSL, USL]$ is relevant, process capability indices apply:

$$C_p = \frac{USL - LSL}{6s}, \qquad C_{pk} = \min\left(\frac{USL-\bar{x}}{3s},\ \frac{\bar{x}-LSL}{3s}\right)$$

[Inference] Because AM builds are often small-sample and not necessarily statistically stable, treat $C_p$/$C_{pk}$ values as indicative and prefer tolerance intervals or direct pass-rate evidence for rule setting.

#### Step 4: Derive the Rule with Margin

A feature size that just barely passes is not a rule. Convert the threshold into a rule with margin:

$$d_{rule} = SF \times d_{min,validated}$$

where $d_{min,validated}$ is the smallest size at which that size and all larger sizes meet the criterion. The safety factor $SF$ is typically 1.25 to 1.5 [Inference: practitioner convention rather than a standardized value]. Increase $SF$ for safety-critical parts, poorly characterized materials, or features that cannot be inspected after build.

#### Step 5: Scale Compensation and Bias Correction

Where per-axis scale error is systematic (for example shrinkage on cooling or cure), derive a scale compensation factor from a large, easy-to-measure reference dimension:

$$s_a = \frac{L_{nom,a}}{\bar{L}_{meas,a}}, \qquad a \in \{X, Y, Z\}$$

Apply $s_a$ in slicing or machine settings, then rebuild and re-measure. Small features (holes, thin walls) usually exhibit an additional **offset** (kerf-like growth or shrink from beam/nozzle/spot size) that scale alone cannot fix, so model scale and offset separately:

$$L_{meas} = s \cdot L_{nom} + b$$

Fit $s$ and $b$ by linear regression across several feature sizes.

#### Step 6: Clearance Rule Derivation

For mating features, let the actual shaft diameter be $d + e_s$ and the actual hole be $D - e_h$, where $e_s$ and $e_h$ are the "unfavorable direction" errors (shaft oversize, hole undersize). The actual clearance is:

$$c_{actual} = c_{nom} - (e_s + e_h)$$

To guarantee a minimum functional clearance $c_{func}$ with coverage factor $k$ (commonly 3), the nominal design clearance must satisfy:

$$c_{nom} \ge c_{func} + \mu_s + \mu_h + k\sqrt{\sigma_s^2 + \sigma_h^2}$$

This formula connects measured artifact statistics directly to a published clearance rule.

#### Step 7: Confirmation Build

Apply the derived rules to a representative production-like part, then measure and test it. If the real part contradicts the artifact-derived rule, the rule is not validated. Causes include geometry interaction effects, support strategy, and thermal load differences that single-feature coupons do not reveal.

### Measurement Methods

| Method | Best for | Limitations |
| --- | --- | --- |
| Calipers/micrometers | Overall dimensions, wall thickness (accessible) | Probe contact deforms soft polymers; limited access |
| Pin gauges / go–no-go gauges | Hole diameter and circularity pass/fail | Discrete steps only |
| Feeler gauges | Clearance gaps | Rough accuracy |
| CMM (tactile) | Position, form, datum-based GD&T | Probe size limits small features; slow |
| Optical/structured-light scanning | Whole-surface deviation maps | Reflective or translucent surfaces need coating; noise at sharp edges |
| Micro-CT | Internal channels, wall thickness, porosity, trapped powder | Cost, resolution depends on part size |
| Profilometer / focus variation | Ra, Sa, step height, down-skin texture | Small measurement area |
| Optical microscope / SEM | Fine strut/pin size, fractography | Sample preparation |
| Weighing/flow tests | Depowdering effectiveness, drainage | Indirect |

**Measurement discipline**

- Fix measurement location and datum for each feature (for example "mid-height of wall").
- Measure at controlled temperature (20 °C reference) for tight tolerances. Polymers and metals both change dimensionally with temperature and humidity.
- Quantify **measurement uncertainty** and, for manual methods, perform a gauge repeatability and reproducibility (R&R) study. A rule cannot be tighter than the measurement system can resolve.
- Keep raw data, not only summary values.

### Process-Specific Artifact Suites and Typical Rule Ranges

The values below are **typical orders of magnitude** to help plan ladders. They vary strongly by machine, material, layer thickness, nozzle or spot size, and parameter set, and are exactly the quantities the artifacts exist to establish locally.

#### Material Extrusion (FDM/FFF)

- **Artifacts:** wall ladder (multiples of nozzle diameter), overhang fan, bridge series, tolerance/clearance plate, hole ladder (vertical and horizontal), temperature and retraction towers, stringing tests, thin-feature fidelity (pins, text).
- **Rule drivers:** nozzle diameter, line width, layer height, cooling, slicer perimeter logic.
- **Typical findings:** minimum reliable wall is roughly one to two times the extrusion line width. Overhangs degrade below roughly 45° from the horizontal without supports. Bridges degrade beyond several millimeters up to a few centimeters depending on cooling. Holes print undersize, and horizontal holes sag at the top.

#### Vat Photopolymerization (SLA/DLP/LCD)

- **Artifacts:** wall and pin ladders, hole ladders including drain-hole tests, gap/clearance ladders, overhang/support test, cure-compensation (over-/under-cure) plates, orientation-dependent warp tests, peel-force survival tests for large cross sections.
- **Rule drivers:** pixel/spot size, exposure, layer thickness, resin chemistry, post-cure.
- **Typical findings:** fine features can resolve at a few tenths of a millimeter. Gaps close from over-cure or light bleed. Post-cure causes additional shrink and warp, so measure both before and after post-cure.

#### Powder Bed Fusion of Polymers (SLS/MJF)

- **Artifacts:** wall/pin ladders, clearance (captive, hinge, and moving-assembly tests), escape-hole sets for hollow parts, lattice and strut tests, shrinkage-by-position plates, living-hinge tests, thread tests.
- **Rule drivers:** powder refresh ratio, build temperature, laser or fusing agent settings, part packing density.
- **Typical findings:** clearances of roughly 0.3 to 0.6 mm for moving parts are common starting values. Hollow parts need escape holes sized so powder can flow out. Dimensional behavior varies with plate position and neighboring part density.

#### Powder Bed Fusion of Metals (LPBF/SLM/DMLS)

- **Artifacts:** wall/pin ladders, overhang angle fan (as-built down-skin quality), bridge/span tests, thin channel and hole ladders, lattice/strut tests, residual-stress cantilever (bridge deflection after cut-off), support-removal accessibility tests, density cubes, tensile bars in multiple orientations, roughness by orientation and angle.
- **Rule drivers:** laser spot size, scan strategy, powder particle size, plate preheating, support design.
- **Typical findings:** minimum walls are often a few tenths of a millimeter. Overhangs below roughly 45° typically require supports, with degraded down-skin quality approaching the limit. Small horizontal channels sag or close, and residual stress distorts large flat or thin features.

#### Binder Jetting

- **Artifacts:** shrinkage-by-axis cubes (critical because sintering shrinkage is large), wall/hole ladders in green and sintered states, sinter-distortion cantilever and thin-plate tests, depowdering tests for internal channels, density/porosity coupons.
- **Rule drivers:** binder saturation, powder packing density, sintering profile, furniture and support strategy.
- **Typical findings:** green parts are fragile, so rules must cover handling survivability and final sintered dimensions separately. [Inference] Scale compensation is usually per-axis and part-geometry dependent.

#### Directed Energy Deposition and Material Jetting

- **DED artifacts:** single-bead width/height characterization, thin-wall height-stability tests, corner/turn geometry, overhang angle and tilt-axis tests, heat-accumulation tests.
- **Material jetting artifacts:** minimum feature and gap ladders, support-material removal tests, color or multi-material interface tests.

### Example: Parametric Wall Coupon Generator (OpenSCAD)

```plaintext
// Parametric minimum-wall ladder coupon
walls   = [0.2, 0.3, 0.4, 0.5, 0.6, 0.8, 1.0, 1.5, 2.0];  // nominal thicknesses (mm)
pitch   = 6;     // spacing between walls (mm)
wall_len = 15;   // wall length (mm)
wall_h  = 10;    // wall height (mm)
base_t  = 2;     // base plate thickness (mm)
base_x  = (len(walls) + 1) * pitch;
base_y  = wall_len + 10;

cube([base_x, base_y, base_t]);

for (i = [0 : len(walls) - 1]) {
    // wall
    translate([pitch * (i + 1) - walls[i] / 2, 3, base_t])
        cube([walls[i], wall_len, wall_h]);
    // embossed label on base
    translate([pitch * (i + 1), wall_len + 5, base_t])
        linear_extrude(0.4)
            text(str(walls[i]), size = 2, halign = "center");
}
```

Duplicate the generator at 90° rotation (to probe X versus Y) and at several plate positions to build the orientation and position replicates described earlier.

### Example: Result Analysis Script (Python)

```python
import numpy as np
import pandas as pd
from scipy import stats

# CSV columns: orientation, position, nominal_mm, replicate, intact (1 = passed criterion, 0 = failed)
df = pd.read_csv("wall_results.csv")

def lower_bound(k, n, conf=0.95):
    """One-sided Clopper-Pearson lower bound on success probability."""
    if k == 0:
        return 0.0
    return stats.beta.ppf(1 - conf, k, n - k + 1)

g = (df.groupby(["orientation", "nominal_mm"])["intact"]
       .agg(k="sum", n="count").reset_index())
g["p_lower"] = [lower_bound(k, n) for k, n in zip(g["k"], g["n"])]

def smallest_validated(sub, target=0.90):
    """Smallest size such that it AND all larger sizes meet the target lower bound."""
    sub = sub.sort_values("nominal_mm", ascending=False)
    best = None
    for _, row in sub.iterrows():
        if row["p_lower"] >= target:
            best = row["nominal_mm"]
        else:
            break
    return best

SF = 1.25  # safety factor (practitioner convention)
rules = {}
for orient, sub in g.groupby("orientation"):
    d_min = smallest_validated(sub)
    rules[orient] = None if d_min is None else round(d_min * SF, 3)

print(rules)


def cpk(x, lsl, usl):
    x = np.asarray(x, dtype=float)
    mu, s = x.mean(), x.std(ddof=1)
    return min(usl - mu, mu - lsl) / (3 * s)

# Linear scale/offset fit: measured = s * nominal + b
dims = pd.read_csv("dimension_results.csv")  # columns: axis, nominal_mm, measured_mm
for axis, sub in dims.groupby("axis"):
    s, b, r, p, se = stats.linregress(sub["nominal_mm"], sub["measured_mm"])
    print(f"{axis}: scale={s:.4f}, offset={b:.3f} mm, R^2={r**2:.4f}")
```

**Output**

The script prints a dictionary of per-orientation minimum wall rules (validated threshold times safety factor) and the fitted scale and offset per axis. Example format (values depend entirely on your data):

```plaintext
{'X': 0.625, 'Y': 0.75, 'Z': 1.0}
X: scale=0.9961, offset=0.142 mm, R^2=0.9999
```

The `smallest_validated` function deliberately requires that all larger sizes also pass, which prevents a spurious lucky small feature from becoming a rule.

### Worked Example: Deriving a Minimum Wall Rule

1. **Candidate rule:** minimum vertical wall of 0.5 mm.
2. **Artifact:** nine-step wall ladder from 0.2 to 2.0 mm, 10 mm tall, built in X and Y orientations, at three plate positions (center, front-left, rear-right), 3 replicates each, so 18 walls per thickness.
3. **Criterion:** wall survives depowdering with no cracks and the measured thickness is within ±0.1 mm of nominal.
4. **Results:** at 0.5 mm, 17 of 18 pass. At 0.6 mm and above, 18 of 18 pass.
5. **Analysis:** at 0.5 mm the one-sided 95% lower bound is below 90%, so 0.5 mm is not validated at the 90% target. From the all-pass bound, $0.05^{1/18} \approx 0.85$ at 0.6 mm, which does not reach 90% either, so a larger replicate count is needed for the target.
6. **Action:** either increase replicates at 0.6 mm (30 all-pass gives about 0.91) or accept a lower confidence target for non-critical features. Publish $d_{rule} = 1.25 \times 0.6 = 0.75$ mm once validated.
7. **Confirmation:** build a representative part containing 0.75 mm walls and verify.

### Common Pitfalls

- **Single-build conclusions:** one build cannot separate real capability from machine-day variation. Repeat across builds.
- **Confounding orientation and position:** placing all X features at the front of the plate and all Y features at the back makes the two effects inseparable.
- **Ignoring post-processing:** many features form but do not survive support removal, depowdering, sintering, or cleaning.
- **Testing isolated features only:** interactions (thermal accumulation, neighboring features, support contact) appear only on realistic geometry, hence the confirmation build.
- **Over-trusting measurement:** caliper-measured thin walls in soft polymers can be distorted by the measurement force, and optical scans can bias thin features.
- **Using a transferred rule on a different configuration:** rules do not transfer across material lots, layer heights, nozzle sizes, resin batches, or parameter sets without revalidation.
- **Passing criteria written after seeing data:** defining acceptance post hoc undermines validity.
- **Reporting best case:** report spread and worst case, not only the best specimen.

### Reporting Template

A validated rule record should contain:

- Machine identifier, firmware/software version, and parameter set
- Material, lot, and condition (virgin/recycled ratio, humidity, storage)
- Artifact ID, version, and orientation/position map
- Build date, operator, and environmental conditions
- Post-processing history
- Measurement method, instrument ID, calibration status, and uncertainty
- Raw data reference
- Acceptance criterion, replicate count, and statistical method
- Derived rule value, safety factor, and validity limits (what it does *not* cover)
- Confirmation-build result
- Re-qualification triggers and schedule

### Re-Qualification Triggers

- Machine maintenance: optics, recoater, nozzle, build platform, or heater replacement
- New material lot, powder reuse threshold crossed, or resin batch change
- Slicer, firmware, or build-preparation software update
- Parameter changes (layer thickness, exposure, speed, temperature)
- Drift detected by periodic control artifacts (a small standard artifact included in selected production builds)
- Out-of-tolerance finding in production inspection

**Conclusion**

Test artifacts and benchmark geometries turn design rules from folklore into evidence. A well-designed artifact isolates one variable per feature ladder, replicates across orientation and position, is measured with a characterized instrument, and is analyzed with an explicit statistical criterion. The derived rule includes a safety margin, a stated validity scope, and a confirmation build on a representative part. Periodic control artifacts keep the rule trustworthy as the process drifts. Behavior and typical values vary by machine, material, and configuration, so always validate locally.

**Related Topics**

- ISO/ASTM 52902 artifact design and geometric capability reporting
- Geometric dimensioning and tolerancing (GD&T) applied to AM parts
- Measurement system analysis and gauge R&R for small features
- Design of experiments (factorial, fractional, response surface) for AM parameter windows
- Dimensional compensation and scaling strategies per process
- Overhang, support, and bridge design rules
- Minimum feature size and resolution limits per process
- Clearance and print-in-place assembly design rules
- Depowdering and drainage design rules
- Mechanical property coupons, orientation anisotropy, and qualification
- Surface roughness characterization and surface artifacts
- Statistical process control and periodic control artifacts in production
- Process qualification (IQ/OQ/PQ) in regulated AM
- CT-based inspection of internal features

**Next Steps**

- Select the candidate rules for your process and write measurable acceptance criteria.
- Build or adopt a feature-ladder artifact, replicated in orientation and position.
- Run a pilot build, analyze pass rates and bias, then plan a replicated validation campaign.
- Verify with a confirmation build, document the rule record, and schedule re-qualification.