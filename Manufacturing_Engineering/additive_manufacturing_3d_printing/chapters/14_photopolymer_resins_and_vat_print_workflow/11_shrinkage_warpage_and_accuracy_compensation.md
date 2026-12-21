## Shrinkage, Warpage and Accuracy Compensation


### Prerequisites

Each prerequisite below is a concept this reference builds on.

- **Vat photopolymerization (SLA, DLP, MSLA/LCD):** A build plate dips into a vat of liquid photopolymer resin. Light cures one thin layer at a time against a transparent film at the bottom of the vat. The finished "green part" is only partly polymerized and is cured further in post-cure.
- **Photopolymerization and crosslinking:** Light-activated photoinitiators generate reactive species that link monomers and oligomers into a three-dimensional network. Each new covalent bond pulls molecules closer together than the liquid van der Waals spacing.
- **Degree of conversion (DC):** The fraction of reactive groups (for example, acrylate double bonds) that have reacted. Higher conversion means a stiffer, denser network.
- **Glass transition temperature ($T_g$):** The temperature range where a polymer shifts from rigid and glassy to soft and rubbery. A part held near or above $T_g$ can creep or sag.
- **Cure depth and layer overlap:** Each layer is exposed deeper than its thickness so it bonds to the layer below. The Jacobs working curve describes this: $C_d = D_p \ln(E/E_c)$, where $D_p$ is penetration depth, $E$ is exposure and $E_c$ is the critical exposure for gelation.
- **Residual stress:** Internal stress locked into a part because different regions shrank, cured or cooled by different amounts and restrained each other.
- **Terms used below:**
  - *Accuracy:* how close a measured dimension is to its nominal (design) value.
  - *Precision (repeatability):* how closely repeated prints agree with each other.
  - *Anisotropy:* a property or behavior that differs by direction, here X, Y and Z.
  - *Warpage:* out-of-plane distortion of a part from its intended shape.

We need these first because shrinkage and warpage are not separate defects. They are two outcomes of one mechanism: the resin loses volume as it converts from liquid to solid, and the part is not free to shrink uniformly. Compensation then means measuring that behavior and correcting for it in the design or the slicer.

### Why Parts Shrink

#### Origin of Polymerization Shrinkage

Liquid monomers sit at roughly van der Waals distances. When they react, those distances collapse into covalent bond lengths, which are shorter. The material therefore occupies less volume. For acrylates, shrinkage scales with the concentration of reacted double bonds.

A common first-order estimate of volumetric shrinkage is:

$$S_V \approx S_{V,\max} \cdot DC$$

where $S_{V,\max}$ is the shrinkage if all reactive groups converted and $DC$ is the degree of conversion between 0 and 1.

[Unverified] Published volumetric shrinkage for photopolymer resins spans a wide range, from under 1% for some filled or engineered formulations to several percent for acrylate-rich resins. The resin's datasheet or independent testing is the reliable source for a given material.

#### Linear Versus Volumetric Shrinkage

Designers work with linear dimensions, so convert volumetric shrinkage to linear. For small shrinkage, assuming isotropic behavior:

$$S_L \approx \frac{S_V}{3}$$

**Worked example.** A resin with 3% volumetric shrinkage:

$$S_L \approx \frac{3\%}{3} = 1\%$$

A 50.00 mm feature would shrink to about 49.50 mm. This is an estimate because real shrinkage is rarely isotropic (see Anisotropy below).

For larger shrinkage, the exact isotropic relation is:

$$S_L = 1 - (1 - S_V)^{1/3}$$

For $S_V = 0.03$ this gives $1 - 0.97^{1/3} \approx 0.0101$, or 1.01%, confirming that the simple division is adequate for small values.

#### Stages Where Dimensional Change Occurs

| Stage | Dominant effect | Notes |
| --- | --- | --- |
| **Layer exposure** | Shrinkage of the newly cured layer while bonded to the layer below | The bonded layer cannot shrink freely, so stress builds |
| **Build and peel** | Mechanical deflection and peel stress | Lift forces can flex slender features or shift the part on supports |
| **Wash** | Solvent absorption (swelling) | Parts may swell temporarily in solvent, then shrink back as it evaporates |
| **Drying** | Solvent loss | Residual solvent evaporating can add small shrinkage |
| **Post-cure** | Further conversion and shrinkage, thermal expansion and relaxation | Often where the largest distortion appears |
| **Aging** | Slow continued reaction, moisture uptake or loss, stress relaxation | Small, but relevant for tight-tolerance parts |

[Inference] Because conversion in a green part is incomplete, the shrinkage that happens during printing is only part of the total, and a meaningful share can occur later in post-cure.

### Why Parts Warp

#### Mechanism

Warpage requires both shrinkage and restraint. If every region shrank equally and freely, the part would simply get smaller. Distortion appears when:

- One region shrinks more than another (**differential shrinkage**), for example because of different thickness, exposure or light penetration.
- A cured region is attached to something that resists its shrinkage, such as the build plate, a raft, a support network, or an earlier cured layer.

The restrained region carries tensile stress, and when the restraint is released (cut from supports, removed from the plate, or warmed past $T_g$) the part bends to relieve it.

A simple beam-bending picture: a thin plate with a strain mismatch $\Delta\varepsilon$ between its two faces curls to a radius of curvature $R$ approximately given by:

$$\frac{1}{R} \approx \frac{2\,\Delta\varepsilon}{t}$$

where $t$ is the plate thickness. This is a simplified two-layer bending estimate (it assumes small strains and equal stiffness), but it shows the key trend: **thinner plates curl more for the same strain mismatch**.

**Worked example.** A 1.5 mm thick plate with a 0.1% strain mismatch ($\Delta\varepsilon = 0.001$):

$$\frac{1}{R} \approx \frac{2 \times 0.001}{1.5\ \text{mm}} = 0.00133\ \text{mm}^{-1}, \qquad R \approx 750\ \text{mm}$$

For a plate 100 mm long, the sagitta (edge deflection) of an arc of radius $R$ is approximately $L^2/(8R)$:

$$\delta \approx \frac{(100)^2}{8 \times 750} \approx 1.7\ \text{mm}$$

A seemingly tiny strain mismatch gives a visible 1.7 mm curl. This is an illustrative estimate, not a prediction for a specific resin.

#### Common Warpage Patterns

| Pattern | Typical cause | Typical appearance |
| --- | --- | --- |
| **Edge curl or bowing of flat parts** | Large flat layers cured against the plate with restraint | Corners lift, flat faces become concave or convex |
| **Cantilever droop** | Overhanging arm unsupported or released from supports | Free end sags |
| **Ring or cylinder ovalization** | Uneven support, asymmetric cure | Circular features become elliptical |
| **Thin wall bow** | Thin wall restrained at the base, cures faster at surface | Wall leans toward the light or away from it |
| **Twist** | Asymmetric geometry with diagonal restraint | Long parts rotate along their axis |
| **Support-removal spring-back** | Residual stress released when supports are cut | Part changes shape when supports come off |

### Sources of Dimensional Error

Shrinkage and warpage are only part of the error budget. Error sources fall into groups.

```mermaid
flowchart TD
    A[Dimensional error] --> B[Material]
    A --> C[Machine]
    A --> D[Process settings]
    A --> E[Geometry and orientation]
    A --> F[Post-processing]
    B --> B1[Polymerization shrinkage]
    B --> B2[Resin batch variation]
    C --> C1[XY pixel size and LCD or optics calibration]
    C --> C2[Z-axis lead screw and plate flatness]
    C --> C3[Light uniformity]
    D --> D1[Exposure time and over-cure]
    D --> D2[Layer height]
    D --> D3[Temperature of resin and vat]
    E --> E1[Support density and placement]
    E --> E2[Peak layer area and peel force]
    E --> E3[Feature size and wall thickness]
    F --> F1[Wash swelling]
    F --> F2[Post-cure shrinkage and warp]
    F --> F3[Support removal and sanding]
```

#### Machine Contributions

- **XY resolution.** In MSLA, XY resolution is set by the LCD pixel pitch. The smallest representable step is one pixel, so features are quantized. DLP projectors behave similarly. Laser SLA resolution depends on spot size and scanner calibration.
- **Z accuracy.** Layer height is only as good as the Z mechanism. Lead screw errors, backlash and plate tilt cause layer thickness variation.
- **Plate flatness and levelling.** A tilted plate makes the first layers uneven and can skew the whole part.
- **Light uniformity.** MSLA and DLP light sources are not perfectly uniform, so some regions of the build area receive more dose and over-cure more. [Unverified] Many printers show visible dose variation across the build area, and some provide light-uniformity correction or calibration features.
- **LCD or projector pixel crosstalk and light bleed.** Light spreads slightly beyond each pixel, which enlarges features, especially at high exposure.

#### Over-Exposure and Light Bleed

Over-exposure increases the cured width of every feature because the cure threshold is reached in a larger area around each pixel. Under the working-curve model, the lateral cure width $W_c$ grows with the log of exposure, similar to depth:

$$W_c \approx D_{p,xy}\,\ln\left(\frac{E}{E_c}\right)$$

where $D_{p,xy}$ is an effective lateral penetration or scattering length. [Inference] This lateral relation is a modeling convenience by analogy to the depth curve and is not as well standardized, but it explains why increasing exposure makes external dimensions grow and internal holes shrink.

This produces opposite signs of error for different feature types.

| Feature | Effect of over-exposure |
| --- | --- |
| External dimension (a pin or block) | Becomes larger |
| Internal dimension (a hole or slot) | Becomes smaller |
| Fine gaps between features | Fill in or close |
| Fine pins and posts | Thicken |

Shrinkage tends to act in the opposite direction on external dimensions (making them smaller), so the net error depends on the balance between over-exposure growth and shrinkage.

#### Elephant Foot

The first layers of a print are exposed longer than normal to bond to the plate. This causes the base of a part to bulge outward, called **elephant foot**. It raises dimensional error in the first millimeter or so of height, and affects fit of bottom faces and mating features.

Mitigations include shorter bottom exposure (within adhesion limits), fewer bottom layers, a chamfer on the base edge, raising the part on a raft or supports, and slicer features that offset or shrink the first layers' outlines.

### Anisotropy

Dimensional behavior commonly differs by axis.

| Axis | Typical cause of difference |
| --- | --- |
| **X and Y** | Pixel quantization, light bleed, LCD or optics calibration, shrinkage of each layer in plane |
| **Z** | Layer height accuracy, cure depth overlap (over-cure into the layer below), shrinkage accumulated across layers, plate and screw errors |

Because the Z axis stacks many layers bonded to one another, shrinkage and over-cure interact differently there than in the layer plane. [Unverified] It is commonly reported that XY and Z scale factors differ, sometimes noticeably, so each axis should be measured separately rather than assumed equal.

### Measuring Accuracy

#### Calibration Artifacts

A test part with known nominal dimensions is printed, run through the full wash and post-cure protocol, and measured. Useful features:

- **Calibration cube or block** with known edge length, measured in X, Y and Z.
- **Stepped or ladder blocks** with multiple sizes, to see whether error scales with size.
- **Pin and hole pairs** of graded diameters, to test fit tolerances (internal versus external bias).
- **Slot and gap gauges** for minimum gap and minimum feature size.
- **Flat plate or bar** to evaluate warpage and flatness.
- **Overhang and bridge tests** for support behavior.
- **Positioned in several locations** across the build plate, to check position-dependent error from light non-uniformity.

#### Measurement Tools

| Tool | Typical use | Notes |
| --- | --- | --- |
| **Digital calipers** | Overall dimensions, general checks | Resolution and repeatability limits matter, and caliper jaws can compress soft parts |
| **Micrometer** | More accurate external dimensions | Better repeatability for small parts |
| **Pin gauges or go/no-go gauges** | Hole fit | Direct fit measurement without needing numerical values |
| **Feeler gauges** | Gaps and flatness | Simple and cheap |
| **Surface plate with height gauge or dial indicator** | Flatness and warpage | Good for plates and bases |
| **Optical or 3D scanner, CMM** | Full-shape comparison | Highest information, higher cost |

Measure at a consistent temperature and at a consistent time after cure, since parts continue to change slowly. Record the time since post-cure along with the measurement.

#### Basic Statistics

For repeated measurements $x_1,\dots,x_n$ of the same feature:

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i, \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2}$$

The mean error relative to nominal is $\bar{x} - x_{nom}$ (accuracy bias), and $s$ measures repeatability (precision). Compensation corrects the bias but cannot fix a large $s$. A process with high scatter needs process control improvements first.

### Compensation Methods

#### Scale Compensation

The simplest correction scales the model in each axis by the ratio of target to measured dimension:

$$s_{axis} = \frac{L_{nom}}{L_{meas}}$$

**Worked example.** A calibration block with nominal dimensions 40.00 mm (X), 40.00 mm (Y), 40.00 mm (Z) comes out as 39.80 mm, 39.78 mm and 39.70 mm after full processing.

$$s_X = \frac{40.00}{39.80} = 1.0050, \quad s_Y = \frac{40.00}{39.78} = 1.0055, \quad s_Z = \frac{40.00}{39.70} = 1.0076$$

Scale the model by about 100.50% in X, 100.55% in Y and 100.76% in Z in the slicer. Print again and re-measure to confirm. The scale is a first correction, and each iteration should get closer to nominal.

**Limits of pure scaling:**

- It assumes error is proportional to size. Constant offsets (such as light bleed adding a fixed width) do not scale this way.
- Scale factors are specific to a resin, printer, exposure, orientation and post-cure protocol. Change any of these and the factors may change.

#### Offset (Bias) Compensation

When error is a roughly constant amount per surface, such as light bleed or elephant foot, an **offset** is more appropriate. External dimensions are too large by a fixed amount $\delta$ per side, and internal holes are too small by the same.

To correct, shrink external surfaces and enlarge internal surfaces by $\delta$:

$$D_{ext,model} = D_{nom} - 2\delta, \qquad D_{hole,model} = D_{nom} + 2\delta$$

**Worked example.** A nominal 10.00 mm pin prints at 10.12 mm, and a nominal 10.00 mm hole prints at 9.88 mm. The bias per surface is:

$$\delta = \frac{10.12 - 10.00}{2} = 0.06\ \text{mm}$$

(and the hole shows the same magnitude in the opposite direction). To print a 10.00 mm pin and a 10.00 mm hole, model the pin at $10.00 - 0.12 = 9.88$ mm and the hole at $10.00 + 0.12 = 10.12$ mm.

#### Combined Model

In practice error has both a proportional and a constant part. A linear model fitted to measurements of several sizes captures both:

$$L_{meas} = a \cdot L_{nom} + b$$

where $a$ is the scale factor and $b$ is the constant offset. Fit $a$ and $b$ from at least three different nominal sizes using least squares, then invert to find the model dimension that gives the desired result:

$$L_{model} = \frac{L_{target} - b}{a}$$

**Worked example.** Measurements of external dimensions for three block sizes:

| Nominal (mm) | Measured (mm) |
| --- | --- |
| 10.00 | 10.04 |
| 30.00 | 29.84 |
| 50.00 | 49.64 |

The slope between the first and last points:

$$a \approx \frac{49.64 - 10.04}{50.00 - 10.00} = \frac{39.60}{40.00} = 0.9900$$

Intercept using the first point:

$$b = 10.04 - 0.9900 \times 10.00 = 0.14\ \text{mm}$$

Check on the middle point: $0.9900 \times 30.00 + 0.14 = 29.84$ mm, which matches. To achieve a 20.00 mm external dimension:

$$L_{model} = \frac{20.00 - 0.14}{0.9900} \approx 20.06\ \text{mm}$$

The constant offset (+0.14 mm) represents growth from light bleed or similar effects, and the slope below 1 represents shrinkage. Using only the scale factor would misjudge small features, which is why the combined model is more useful when parts span a wide size range.

#### Slicer-Based Compensation Features

Many slicers offer built-in controls. [Unverified] Names, availability and behavior differ across slicers and versions, so check current documentation.

| Feature | Purpose |
| --- | --- |
| **Per-axis scaling** | Apply measured X, Y and Z scale factors |
| **XY compensation (outline offset or "XY size compensation")** | Shrink or grow outlines to correct over-exposure bias |
| **Bottom layer outline offset / elephant foot compensation** | Reduce base bulging |
| **Anti-aliasing and grayscale settings** | Influence edge definition and effective feature size |
| **Light uniformity or pixel-mask calibration** | Correct dose variation across the build area (printer-dependent) |
| **Exposure per layer and lift settings** | Control over-cure and peel stress |

#### CAD-Based Compensation

For functional parts, apply compensation in the design:

- Give mating features **clearance** for the process, such as additional gap on holes and slots.
- Draw shafts and holes with different offsets based on measured bias.
- Add **tolerance classes**: loose, sliding and press-fit clearances measured from your own test coupons.
- Avoid relying on exact fits for features below the process's minimum reliable size.

#### Design for Minimum Warpage

Many accuracy problems are better solved by geometry than by compensation.

| Design rule | Reason |
| --- | --- |
| Keep wall thickness as uniform as practical | Avoids differential shrinkage |
| Avoid large flat areas parallel to the build plate | Reduces peel force and restraint-driven curl |
| Add ribs or fillets to thin plates | Raises stiffness against curl |
| Round internal and external corners | Reduces stress concentration and cracking |
| Hollow thick sections with drain holes | Reduces mass and internal stress |
| Split long parts into sections with alignment features | Limits accumulated distortion |
| Avoid unsupported long spans | Reduces droop |
| Keep critical faces away from support contact points | Preserves surface accuracy |

#### Orientation and Support Strategy

- **Tilt flat parts** (roughly 30–45° is a common starting point) to reduce peak layer area and spread peel force across more layers. [Unverified] Best angles depend on printer, resin and geometry.
- **Orient critical dimensions** along the axis with the best measured accuracy.
- **Place round holes and cylinders** with their axes along Z for the most circular result.
- **Use adequate supports** so features do not shift during peel. Under-supported parts spring when supports are cut.
- **Add supports to the heaviest or most restrained regions**, but keep contact tips light on critical faces.
- **Allow part to cool and settle** before removing supports, if the resin guidance recommends it.

#### Process Controls

- **Exposure tuning.** Calibrate exposure (using an exposure test pattern) to find the shortest exposure that gives reliable layer adhesion. Over-exposure raises bleed-related error and brittleness.
- **Layer height.** Smaller layers improve Z resolution and stair-stepping, but increase print time and peel cycles.
- **Temperature.** Resin viscosity and reactivity change with temperature. Keep the resin and vat at a stable temperature for repeatable results.
- **Resin mixing.** Fillers and pigments settle. Stir resin thoroughly before use for consistent behavior.
- **Lift and retract speeds.** Slower lifts reduce peel stress on delicate features.
- **Consistent wash times.** Solvent swelling changes dimensions temporarily and can leave residual solvent. Standardize the wash and dry sequence.
- **Consistent post-cure.** Dose, temperature, atmosphere and time all change final dimensions, so use one protocol and record it.
- **Support removal timing.** Decide whether to remove supports before or after post-cure and keep it consistent.

### Residual Stress and Relaxation

Stress frozen into a part can release gradually over days to weeks (**creep and relaxation**), or immediately when the part is heated.

**Reducing residual stress:**

- Post-cure in stages rather than a single aggressive step.
- Cool slowly after thermal stages.
- Support parts during heating so they cannot sag under their own weight.
- Avoid abrupt changes in thickness.
- [Unverified] Some practitioners anneal parts at moderate temperature below the resin's softening range to relax stress, but suitability depends on the resin and should follow the datasheet.

**Fixtures and jigs.** A rigid fixture or jig that holds the part in shape during post-cure can reduce warpage. The fixture must not trap the part so tightly that thermal expansion or shrinkage cracks it.

### Worked End-to-End Example

Goal: a 60 mm long snap-fit housing with a 12.00 mm internal bore for a pin that has an external diameter of 12.00 mm, printed in one batch.

1. **Define critical features.** The 12 mm bore and the matching 12 mm pin are critical. The housing is a box with a thin base plate.
2. **Choose orientation.** Tilt the housing so the bore axis is roughly along Z where practical, and the large base plate is angled rather than parallel to the build plate.
3. **Print calibration set.** Print a block with 10, 30 and 50 mm external dimensions, and a pin-and-hole ladder, using the same resin, exposure, orientation, wash and post-cure that will be used for the real part.
4. **Measure.** Measure each dimension in X, Y and Z, three times each, and average. Record time since post-cure.
5. **Fit corrections.** Fit $a$ and $b$ per axis from the block data. From the ladder, find the bias for the pin and hole.
6. **Apply.** Enter per-axis scale in the slicer. Add the pin and hole offsets in CAD. Add clearance for sliding fit based on your measured pin–hole fit results.
7. **Print test housing and check.** Measure the real part, check fit and flatness of the base plate.
8. **Iterate.** If error remains, adjust one variable at a time (scale first, then offsets, then exposure), and log changes.
9. **Lock the protocol.** Once the part meets tolerance, freeze all process variables, including resin lot where possible, and re-check calibration when the resin batch, exposure, printer, film or lamp changes.

```mermaid
flowchart TD
    A[Define critical features and tolerances] --> B[Print calibration artifacts with full protocol]
    B --> C[Measure X, Y, Z at several positions]
    C --> D{Repeatable? scatter acceptable?}
    D -- No --> E[Fix process: exposure, temperature, levelling, resin mixing]
    E --> B
    D -- Yes --> F[Fit scale and offset corrections]
    F --> G[Apply in slicer and CAD]
    G --> H[Print real part and verify]
    H --> I{Within tolerance?}
    I -- No --> J[Adjust one variable and iterate]
    J --> B
    I -- Yes --> K[Freeze protocol and log settings]
    K --> L[Re-calibrate on resin, printer or setting change]
```

### Illustration of Warpage and Compensation

The following diagram shows a flat plate before and after warping, and an offset correction on a pin and hole.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 280" role="img">
<title>Warpage and Offset Compensation (svg_diagram)</title>
<text x="360" y="18" font-size="14" text-anchor="middle" fill="currentColor">Warpage and Offset Compensation (svg_diagram)</text>
<text x="40" y="44" font-size="12" fill="currentColor">A. Flat plate: design vs warped result</text>
<line x1="40" y1="110" x2="320" y2="110" stroke="#888888" stroke-width="3" stroke-dasharray="6 4" />
<text x="46" y="102" font-size="11" fill="currentColor">Design (flat)</text>
<path d="M40 110 Q180 150 320 110" fill="none" stroke="#4a90d9" stroke-width="4" />
<text x="140" y="168" font-size="11" fill="#2a5c99">Warped (edges curl up)</text>
<line x1="330" y1="110" x2="330" y2="130" stroke="#e8892b" stroke-width="2" />
<text x="336" y="124" font-size="11" fill="currentColor">deflection</text>
<text x="40" y="206" font-size="11" fill="currentColor">Thin plates curl more for the same strain mismatch</text>
<text x="400" y="44" font-size="12" fill="currentColor">B. Offset compensation for pin and hole</text>
<circle cx="460" cy="110" r="30" fill="none" stroke="#888888" stroke-width="2" stroke-dasharray="5 4" />
<circle cx="460" cy="110" r="36" fill="#4a90d9" fill-opacity="0.35" stroke="#2a5c99" stroke-width="2" />
<text x="400" y="168" font-size="11" fill="currentColor">Pin prints oversize (dashed = nominal)</text>
<circle cx="610" cy="110" r="36" fill="none" stroke="#888888" stroke-width="2" stroke-dasharray="5 4" />
<circle cx="610" cy="110" r="30" fill="none" stroke="#2a5c99" stroke-width="3" />
<text x="400" y="186" font-size="11" fill="currentColor">Hole prints undersize (dashed = nominal)</text>
<text x="400" y="216" font-size="11" fill="currentColor">Fix: model pin smaller, hole larger by the measured bias</text>
</svg>

### Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| All dimensions uniformly small | Polymerization and post-cure shrinkage | Apply scale compensation from calibration |
| External features oversize, holes undersize | Over-exposure or light bleed | Reduce exposure, apply outline offset, calibrate exposure |
| Base of part flared outward | Elephant foot from bottom exposure | Reduce bottom exposure, apply base offset, add chamfer |
| Flat plate bows or curls | Large flat layers, restrained shrinkage, thin section | Tilt, add ribs, reduce area, use fixture, soften post-cure |
| Cantilever droops | Heat near $T_g$, insufficient support | Add supports, lower cure temperature, fixture the part |
| Part changes shape when supports are cut | Residual stress locked in by supports | Remove supports before post-cure when advised, post-cure in stages |
| Round holes oval | Horizontal axis, anisotropy, asymmetric support | Orient axis along Z, balance supports |
| Dimensions drift over days | Stress relaxation, moisture or solvent loss | Wait before measuring, standardize drying, store consistently |
| Good in one build position, poor in another | Light non-uniformity, plate tilt | Re-level, use light-uniformity correction, print critical parts in the best zone |
| Different results between resin batches | Batch-to-batch variation | Re-run calibration for each batch or lot |
| Large scatter between repeated prints | Process variability | Control temperature, mixing and exposure before attempting compensation |
| Cracks on thin walls or corners | Stress concentration, over-cure | Add fillets, reduce exposure and cure, thicken walls |
| Mating parts too tight after cure | Under-compensated bias | Add clearance, remeasure after full protocol |

### Safety and Practical Notes

- Wear nitrile gloves and eye protection when handling uncured or under-cured parts and when cutting supports, since fragments can fly and uncured resin can sensitize skin.
- Do not heat parts that still contain solvent or trapped liquid, because rapid expansion can crack or rupture the part.
- Use only temperature-controlled equipment for thermal fixturing and annealing, and never a food-use oven.
- Treat measurement as destructive-free but time-sensitive. Record cure and storage conditions, because dimensions change as the part ages.

**Key Points**

- Shrinkage comes from the conversion of van der Waals spacing into covalent bonds, and it continues through post-cure. Linear shrinkage is roughly one-third of volumetric shrinkage for small values.
- Warpage needs both shrinkage and restraint, and appears as differential shrinkage releases stress. Thin sections curl more for the same strain mismatch.
- Light bleed and over-exposure push external dimensions oversize and internal dimensions undersize, in the opposite direction to shrinkage, so net error depends on both.
- Error varies by axis, size, position on the plate, orientation, resin batch and process settings, so measure X, Y and Z separately and across the build area.
- Compensation uses scale factors for proportional error, offsets for constant per-surface bias, and a combined linear model $L_{meas} = aL_{nom} + b$ when both are present.
- Fix scatter (precision) with process control before correcting bias (accuracy).
- Design and orientation choices (uniform walls, ribs, tilting flat parts, axes along Z) reduce warpage more reliably than compensation alone.
- Calibration values are specific to one resin, printer, exposure and post-cure protocol, and must be re-verified when any of them change.
- Shrinkage ranges, clearance values and suggested angles are starting points that vary by resin and printer.

**Conclusion**

Accurate vat-printed parts come from treating shrinkage, warpage and bias as measurable, repeatable behaviors rather than random defects. Control the process first so results are repeatable, measure a calibration set through the full wash and post-cure protocol, and apply scale and offset corrections per axis and per feature type. Pair those corrections with design choices that limit differential shrinkage, such as uniform walls, ribs, hollowing with drain holes and smart orientation. Then lock the protocol and re-calibrate whenever the resin batch, exposure, hardware or post-cure routine changes.

**Related Topics**

- Orientation, supports and drain holes
- Post-curing with light, heat and controlled atmosphere
- Exposure calibration and working curve measurement
- Elephant foot and bottom-layer tuning
- Light uniformity and LCD or projector calibration
- Tolerance design and clearance for functional fits
- Metrology and measurement uncertainty for 3D-printed parts
- Residual stress, creep and annealing of photopolymers