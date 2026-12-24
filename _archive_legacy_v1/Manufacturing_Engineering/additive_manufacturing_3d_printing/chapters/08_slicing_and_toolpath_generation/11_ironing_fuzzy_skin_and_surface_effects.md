## Ironing, Fuzzy Skin and Surface Effects


### Overview

In material extrusion (FDM/FFF) additive manufacturing, the visible and tactile quality of a part is determined largely by its outer surfaces: top layers, outer walls, and the first layer in contact with the build plate. Slicers expose a family of features that deliberately modify how these surfaces are produced, either to improve smoothness and accuracy or to create a specific texture. This topic covers:

- **Ironing**: a post-top-layer pass in which the hot nozzle travels over the finished top surface with very little extrusion, smoothing it.
- **Fuzzy skin**: random lateral displacement of the outer perimeter path, producing a matte, textured finish that hides layer lines and improves grip.
- **Other surface effects**: seam control, top-surface infill patterns, surface-quality passes, vase mode, bottom-surface patterns, wall-order choices, and related toolpath-level options that shape appearance.

**Key Points**

- Surface effects are toolpath modifications, not material modifications: they change where, how fast, and how much the nozzle extrudes along visible faces.
- Most of these options trade print time and path complexity for appearance or tactile quality.
- Behavior, parameter names, and defaults vary by slicer (Cura, PrusaSlicer, OrcaSlicer, Bambu Studio, SuperSlicer, Simplify3D), by version, by firmware, and by hardware. The values below are starting points, not guarantees.

---

### Origins of Surface Roughness in FDM

#### Layer Stair-Stepping

Because the part is built from discrete layers of height $h$, any surface that is not perfectly vertical or horizontal shows a stair-step profile. For a surface inclined at angle $\alpha$ from the horizontal, the cusp height (the theoretical peak-to-valley height of the stair-step) can be approximated for a rectangular layer profile by:

$$c = h \cos\alpha$$

For a surface inclined at $\alpha$, the horizontal width of each step is:

$$s = \frac{h}{\tan\alpha}$$

Shallow surfaces (small $\alpha$) have long, thin steps that are especially visible on gently sloping top surfaces. This is one reason adaptive layer height and ironing are commonly applied to domes and slopes. Real beads are rounded rather than rectangular, so these figures are an upper-bound illustration [Inference: actual roughness depends on bead shape and overlap].

#### Top-Surface Roughness

Even on a perfectly flat top face, roughness arises from:

1. **Gaps between adjacent lines**: round beads placed side by side leave small valleys. With line width $w$ and layer height $h$, a bead cross-section is often approximated as a stadium (rounded-rectangle) shape of area:

$$A \approx h\,(w - h) + \pi \left(\frac{h}{2}\right)^2$$

2. **Extrusion variability**: pressure fluctuation, over- or under-extrusion, and filament diameter variation.
3. **Pillowing**: top skin sagging into low-density infill gaps when there are too few solid top layers or insufficient cooling.
4. **Scarring**: nozzle collisions with slightly raised features during travel.

Ironing and top-surface pattern selection target these effects directly.

---

### Ironing

#### Principle

After the final top layer of a region is printed, the nozzle passes again over the same area at the same height (or a tiny fraction of a layer height above it), extruding a small amount of material. The hot nozzle tip softens the top surface and drags molten polymer across it, filling micro-gaps and flattening ridges. The nozzle acts like a heated trowel.

#### Key Parameters

| Parameter | Typical Role |
| --- | --- |
| Ironing enabled / type | Chooses which surfaces are ironed: top surfaces only, topmost surface only, or all solid surfaces |
| Ironing flow (percent of normal) | Very low flow (commonly in the range of a few percent to around 15%) supplies just enough material to fill gaps |
| Ironing speed | Slow speeds (often 10–30 mm/s) give the nozzle time to melt and smooth |
| Ironing line spacing | Distance between adjacent ironing passes; smaller spacing improves coverage and increases time |
| Ironing pattern | Rectilinear/zigzag or concentric |
| Ironing inset | Offset from the edge to avoid dragging material over the outer wall |
| Ironing angle | Direction of passes, which can differ from the top-layer infill angle |
| Ironing fan / temperature | Some slicers allow independent fan or temperature adjustments for the pass |

[Inference: the numeric ranges above are common community starting points and vary widely by printer and material.]

#### Flow Calculation

The extruded volume for an ironing pass is a small fraction of what a normal layer of the same area would require. For a pass with line spacing $s_i$, layer height $h$, and path length $L$, the nominal (non-ironing) extruded volume would be:

$$V_{nom} = h \cdot s_i \cdot L$$

and the ironing volume with a flow ratio $r_f$ is:

$$V_{iron} = r_f \cdot V_{nom}$$

**Example**

For $h = 0.2\,\text{mm}$, $s_i = 0.1\,\text{mm}$, $L = 100\,\text{mm}$ and $r_f = 0.10$:

$$V_{nom} = 0.2 \times 0.1 \times 100 = 2.0\,\text{mm}^3, \qquad V_{iron} = 0.10 \times 2.0 = 0.2\,\text{mm}^3$$

Slicers apply additional geometric and filament-diameter conversions to turn this volume into an E-axis distance. Note that some slicers define the ironing flow relative to the layer's standard flow, and others relative to a per-pass flow, so the definition must be checked in the documentation of your slicer.

#### Time Cost

Ironing time depends on the area $A_t$, line spacing $s_i$, and ironing speed $v_i$:

$$t_{iron} \approx \frac{A_t}{s_i\, v_i}$$

**Example**

For a top surface of $A_t = 2000\,\text{mm}^2$, $s_i = 0.15\,\text{mm}$, $v_i = 20\,\text{mm/s}$:

$$t_{iron} \approx \frac{2000}{0.15 \times 20} \approx 667\,\text{s} \approx 11\,\text{min}$$

This ignores accelerations and travel, so real times are longer. Ironing large surfaces significantly increases print time, which is why many slicers allow limiting it to the topmost surface only.

#### Example G-code Behavior

An ironing move resembles a normal top-layer move with greatly reduced extrusion:

```gcode
; TYPE:Ironing
G1 X50.0 Y50.0 F1200
G1 X80.0 Y50.0 E0.0035 F1200
G1 X80.0 Y50.15 F1200
G1 X50.0 Y50.15 E0.0035 F1200
```

The extrusion values are illustrative only.

#### Slicer-Specific Notes

**Example (PrusaSlicer-style INI excerpt)**

```ini
ironing = 1
ironing_type = top
ironing_flowrate = 15%
ironing_spacing = 0.1
ironing_speed = 15
```

**Example (Cura-style equivalents)**

```ini
ironing_enabled = True
ironing_only_highest_layer = True
ironing_pattern = zigzag
speed_ironing = 15
ironing_line_spacing = 0.1
ironing_flow = 10
ironing_inset = 0.35
```

Setting names, defaults, and units change between versions; verify against your installed release.

#### Benefits

- Visibly smoother and often glossier top surfaces.
- Reduced pillowing artifacts in some cases, since the pass reflows and fills gaps.
- Improved flatness for surfaces intended to mate or receive labels or coatings.

#### Drawbacks and Failure Modes

| Symptom | Likely Cause | Adjustment |
| --- | --- | --- |
| Ridges or raised lines after ironing | Excess ironing flow | Reduce flow; verify extrusion calibration |
| Scratchy, tearing marks | Flow too low or speed too high | Raise flow slightly; slow down |
| Blobs at the start/end of passes | Pressure buildup, retraction behavior | Tune pressure advance; adjust inset |
| Heat damage or gloss streaks | Nozzle too hot or too slow on heat-sensitive material | Lower temperature; adjust speed |
| Edge bulging | Ironing too close to the outer wall | Increase ironing inset |
| Excessive time | Large ironed area, tight spacing | Restrict to topmost surface; widen spacing |
| Dragging the part loose | Large, light parts with weak adhesion | Improve adhesion; reduce area ironed |

#### Material Considerations

| Material | Notes |
| --- | --- |
| PLA | Ironing typically works well; low warping and a tidy, glossy finish are common |
| PETG | Prone to stringing and sticking to the nozzle; may require lower flow and careful temperature tuning |
| ABS / ASA | Can iron acceptably, particularly in enclosures; warping risk affects the underlying part |
| TPU / flexible | Generally poor candidates because of compressibility and slow speeds [Inference] |
| Matte or filled filaments | Ironing can alter the intended matte look to a glossy one, and abrasive fillers wear nozzles |

#### Prerequisites for Good Ironing

- **Sufficient solid top layers**: enough layers so the top skin is continuous and not floating over infill gaps.
- **Adequate infill support** under the top skin to prevent sagging.
- **Calibrated extrusion multiplier**: ironing is very sensitive to flow errors.
- **Level, consistent first layers and Z calibration**: ironing amplifies height inconsistencies.
- **Clean nozzle**: residue on the nozzle tip gets dragged across the surface.

---

### Fuzzy Skin

#### Principle

Fuzzy skin adds small random lateral offsets to the outer perimeter so that the wall appears rough, like fine sandpaper or a leather-like grain. It disguises layer lines, hides small defects, and creates a non-slip tactile surface. The slicer subdivides the outer wall into short segments and displaces each segment's points perpendicular to the path by a random amount, which produces the textured look when printed.

#### Mathematical Description

For a perimeter path parameterized by arc length $s$, with unit normal vector $\mathbf{n}(s)$, the displaced point is:

$$\mathbf{p}'(s_i) = \mathbf{p}(s_i) + \xi_i\, \mathbf{n}(s_i), \qquad \xi_i \sim \mathcal{U}(-a,\ a)$$

where $a$ is the **fuzzy skin thickness** (maximum displacement amplitude) and the points $s_i$ are spaced by the **point distance** $\Delta s$. Some implementations use a different random distribution or offset only inward or only outward; the uniform distribution above is illustrative [Inference: slicer implementations vary].

The lateral displacement means the printed line's width and location vary around the nominal contour. Large amplitude relative to line width weakens bead overlap with inner perimeters, so amplitude should remain a modest fraction of the wall's line width.

#### Parameters

| Parameter | Role |
| --- | --- |
| Fuzzy skin mode / enabled | Applies to outer walls only, or outer and inner walls, or all walls |
| Fuzzy skin thickness | Maximum displacement amplitude (commonly a few tenths of a millimeter) |
| Fuzzy skin point distance | Spacing between displaced points; smaller values give a finer grain but produce more G-code segments |
| Apply to first layer | Whether the first layer also receives the effect |
| Noise type | Random, Perlin, billow, ridged multifractal, or Voronoi, depending on the slicer |
| Noise scale / octaves / persistence | Control the spatial frequency and character of the noise |
| Fuzzy skin by painting | Limits the effect to selected faces (supported in some slicers) |

**Example (PrusaSlicer-style INI excerpt)**

```ini
fuzzy_skin = external
fuzzy_skin_thickness = 0.3
fuzzy_skin_point_dist = 0.8
```

**Example (OrcaSlicer-style INI excerpt)**

```ini
fuzzy_skin = external
fuzzy_skin_mode = displacement
fuzzy_skin_noise_type = perlin
fuzzy_skin_thickness = 0.3
fuzzy_skin_point_distance = 0.8
fuzzy_skin_scale = 1.0
```

Naming and available noise types depend on slicer and version, so verify against the documentation for your release.

#### Noise Types

| Noise | Visual Character |
| --- | --- |
| Uniform random (classic) | Fine, grainy, isotropic texture |
| Perlin | Smooth, organic undulation, less harsh |
| Billow | Rounded, puffy features |
| Ridged multifractal | Sharp ridges, rock-like |
| Voronoi | Cellular, cracked, or scale-like patterns |

#### Practical Effects

**Benefits**

- Hides layer lines, z-wobble, and minor extrusion inconsistencies.
- Provides a grippy handle or tool surface.
- Masks the seam in many cases.
- Gives a matte look to otherwise glossy filaments.

**Drawbacks**

- Reduces dimensional accuracy of the outer wall, because the contour is deliberately perturbed. For fit-critical surfaces, it should not be applied.
- Increases G-code size because of many short segments.
- Can slow printing since short segments limit achievable velocity.
- Can create fine fuzz that traps dirt or is uncomfortable on skin if the amplitude is high.
- Interacts with small features: on thin walls or tiny holes, the displacement may be comparable to the feature size.

#### Speed and Resolution Considerations

Because fuzzy skin generates many short segments, the motion planner is often limited by acceleration and junction handling rather than the nominal print speed. The effective average speed on a segment of length $\ell$ with acceleration $a_c$ and nominal speed $v$ is capped approximately by:

$$v_{eff} \lesssim \sqrt{2\, a_c\, \ell}$$

For $\ell = 0.8\,\text{mm}$ and $a_c = 5000\,\text{mm/s}^2$:

$$v_{eff} \lesssim \sqrt{2 \times 5000 \times 0.8} = \sqrt{8000} \approx 89\,\text{mm/s}$$

This is a rough bound ignoring junction deviation and look-ahead, but it shows why very small point distances reduce throughput on machines with modest acceleration.

#### Design and Use Cases

- Handles, grips, knobs, and tool housings.
- Enclosures and cosmetic panels where a leather or stone texture is wanted.
- Parts printed with visible layer lines or imperfect extrusion that need to look uniform.
- Painted or primed surfaces, where texture improves paint adhesion [Inference].

---

### Other Surface-Effect Features

#### Top and Bottom Surface Patterns

The infill pattern of the topmost solid layers strongly affects appearance and surface quality.

| Pattern | Characteristics |
| --- | --- |
| Monotonic / monotonic lines | Lines printed in a consistent direction and order so adjacent lines are laid with uniform overlap, producing a smooth, directionally consistent surface |
| Rectilinear / zigzag | Fast, common, but with alternating directions that can show subtle sheen variation |
| Concentric | Follows the outline; good for round parts, can leave gaps in the center |
| Archimedean chords | Decorative spiral-like finish; slower and bend-heavy |
| Hilbert curve / octagram spiral | Decorative, textured looks [Inference: varies by slicer] |

**Monotonic** ordering ensures each line is placed adjacent to the previous one in the same traversal direction, giving more consistent light reflection and fewer visible seams between passes.

Bottom surface patterns affect the underside that touches the bed. The bed surface (smooth PEI, textured PEI, glass) transfers its texture to the first layer. A textured plate produces a matte, grainy bottom; a smooth plate produces a glossy one.

#### Seam Control

The seam is the point where each perimeter loop starts and ends. It appears as a vertical line, zipper, or blob.

| Seam Position | Effect |
| --- | --- |
| Aligned | All seams stacked in a vertical line; easy to sand or hide at a corner |
| Nearest | Minimizes travel; scatters seams |
| Random | Distributes seams to avoid a visible line; creates a speckled look |
| Rear | Places the seam at the back of the part |
| Scarf seam | Gradual start and end overlap with ramped flow and height, producing a nearly invisible seam |

Related parameters:

- **Seam gap / start-end overlap**: small gap or overlap to prevent blobs.
- **Seam painting / enforcers and blockers**: manual control of seam placement.
- **Wipe on loop / wipe distance**: moves the nozzle inward at the end of a loop to hide the exit mark.
- **Scarf joint seam**: ramps both the extrusion height and width over a length (often several millimeters), so the loop closes with a smooth blend. It typically requires slower speeds and careful flow calibration.

#### Wall Ordering

The order in which inner and outer walls are printed influences accuracy and surface finish.

| Order | Effect |
| --- | --- |
| Inner-outer (inside-out) | Outer wall is printed last against already-printed inner walls; often better surface quality and dimensional accuracy |
| Outer-inner (outside-in) | Outer wall is printed first, free of pressure from inner walls; can improve accuracy on overhangs but may produce slight surface irregularities |
| Inner-outer-inner (sandwich) | Prints the inner wall first, then the outer wall, then the remaining inner walls, balancing smoothness and accuracy |

Which order performs best depends on the printer, material, and geometry [Inference].

#### Outer Wall Speed and Acceleration

Reducing outer-wall speed and acceleration lowers vibration artifacts (ringing/ghosting), improving surface quality. Many slicers separately control:

- Outer wall speed (slower than inner walls and infill).
- Outer wall acceleration and jerk or junction deviation.
- Small-perimeter speed.

#### Ringing Mitigation

Surface ripples that echo sharp features arise from resonance excited by acceleration changes. Mitigation includes:

- **Input shaping** (Klipper, and implementations in newer Marlin and other firmware): cancels dominant resonance frequencies.
- **Lowering outer-wall acceleration.**
- **Stiffening the frame** and reducing moving mass.

#### Vase (Spiral) Mode

Spiralize or vase mode prints a single continuous outer wall that rises gradually in Z, with no seam and no travel moves.

- Produces a seamless surface with a single-line wall.
- The wall thickness equals the line width, so strength is low.
- The base is printed as solid layers; no infill is generated above the base.
- Flow calibration and temperature control are critical, because there are no pauses for cooling or pressure recovery.

#### Adaptive and Variable Layer Height

Adaptive layer height reduces layer height on shallow slopes and curves where stair-stepping is most visible, and increases it on vertical sections to save time. The slicer estimates local slope from the model's surface normal and chooses $h$ to bound the cusp height:

$$h \le \frac{c_{max}}{\cos\alpha}$$

This follows from the cusp-height approximation earlier; in practice, slicers use a tolerance-based algorithm with smoothing between layers.

#### Ironing-Adjacent: Top-Surface Layer Count and Skin Settings

- **Top solid layers / top thickness**: more layers produce a more continuous, pillow-free top.
- **Top infill line width**: wider lines reduce the number of passes and seams; narrower lines yield finer detail.
- **Top surface flow**: slight reductions in top-layer flow can prevent ridging.
- **Top surface speed and fan**: slower speed and stronger cooling help the surface solidify cleanly.
- **Skin overlap / infill overlap**: how much top skin overlaps perimeters, which affects edge definition.

#### Z-Offset and First-Layer Surface

First-layer squish determines bottom surface quality. Excess squish produces "elephant's foot" bulging at the base edge; insufficient squish causes poor adhesion and visible gaps. Slicers provide **elephant-foot compensation** (insetting the first layer perimeter) and **first-layer line width and flow** controls.

---

### Decision Flow

```mermaid
flowchart TD
    A[Define surface goal] --> B{Need smooth, glossy top?}
    B -- Yes --> C[Enable ironing on top surfaces]
    C --> D[Set low flow, slow speed, tight spacing]
    B -- No --> E{Need to hide layer lines or add grip?}
    E -- Yes --> F[Enable fuzzy skin on outer walls]
    F --> G[Tune thickness and point distance]
    E -- No --> H{Need seamless vertical wall?}
    H -- Yes --> I[Use vase mode or scarf seam]
    H -- No --> J[Tune seam, wall order, outer speed]
    D --> K{Fit-critical or tight tolerance?}
    G --> K
    I --> K
    J --> K
    K -- Yes --> L[Avoid fuzzy skin on mating faces and verify dimensions]
    K -- No --> M[Print test piece and iterate]
    L --> M
```

---

### Interactions and Trade-offs

| Combination | Interaction |
| --- | --- |
| Ironing + fuzzy skin | Complementary: ironing finishes the top face, fuzzy skin textures the sides; ironing near a fuzzy edge needs sufficient inset |
| Fuzzy skin + small features | Displacement can swamp thin walls and tiny holes; use painting or disable on those regions |
| Ironing + slow cooling | Hot nozzle dragging over a poorly cooled surface can smear; fan and temperature settings matter |
| Scarf seam + fuzzy skin | Fuzzy skin on outer wall can mask the seam so a scarf seam may be unnecessary |
| Adaptive layer height + ironing | Variable heights complicate uniform ironing flow; verify the slicer handles flow per layer |
| Monotonic top pattern + ironing | Together they minimize directional gloss variation |
| Vase mode + fuzzy skin | Supported in some slicers; produces a textured single-wall surface, but increases segment count |

---

### Calibration and Tuning Workflow

1. **Calibrate fundamentals first**: extrusion multiplier, nozzle temperature, Z-offset, pressure advance, and cooling, because all surface effects amplify errors in these.
2. **Choose the surface objective**: smooth top, textured sides, seamless, or high accuracy.
3. **Print a test piece**: a small block with a flat top, a sloped section, a cylinder, and a hole exposes every effect at once.
4. **Ironing**: start with low flow (around 10%), moderate speed, and spacing near a quarter of the line width; adjust flow until ridges or tearing disappear.
5. **Fuzzy skin**: start with modest thickness and point distance, then increase until the desired texture is reached without losing structural integrity.
6. **Seam**: choose placement based on geometry; test scarf seam only after flow is calibrated.
7. **Measure**: check dimensions of fit-critical faces with calipers after enabling any texture effect.
8. **Save profiles** per material and nozzle.

**Test Print Summary**

| Test | Reveals |
| --- | --- |
| Ironing flow sweep (patches at different flow) | Optimal ironing flow |
| Fuzzy skin amplitude sweep | Visual and dimensional impact of thickness |
| Seam test cylinder | Seam visibility under different strategies |
| Top-surface pattern comparison | Pattern appearance and pillowing |
| Ringing test | Effectiveness of input shaping and acceleration limits |
| Dimensional block with and without fuzzy skin | Accuracy cost of texture |

---

### Common Pitfalls

- Enabling ironing without enough top solid layers, which exposes infill gaps and produces uneven results.
- Using ironing flow that is too high, creating raised lines instead of a smooth surface.
- Applying fuzzy skin to mating or press-fit surfaces and then wondering why parts do not fit.
- Choosing very small fuzzy point distances that cause G-code bloat and slow motion.
- Ironing large flat areas on every layer when only the topmost surface is needed.
- Ignoring nozzle cleanliness, so residue is smeared across the top surface.
- Expecting ironing to fix severe under-extrusion or poor first-layer height.
- Overlooking that textured build plates and bed temperature affect the bottom surface appearance.

---

### Conclusion

Surface effects in slicing are toolpath-level controls that shape how a printed part looks and feels. Ironing refines flat top surfaces by remelting them with a low-flow pass, fuzzy skin deliberately perturbs the outer wall to produce texture, and supporting features such as seam control, wall order, top-surface patterns, vase mode, and adaptive layer height address other aspects of finish. Because each feature trades time, accuracy, or strength for appearance, the best results come from a calibrated baseline, a clear surface objective, and targeted test prints before committing to a full-size part.

**Related Topics**

- Seam placement and scarf seam algorithms
- Variable-width perimeters (Arachne) and wall generation
- Adaptive layer height algorithms
- Input shaping and resonance compensation
- Pressure advance and linear advance calibration
- Top and bottom solid layer configuration
- Elephant's foot compensation and first-layer tuning
- Build plate surface types and their effect on finish
- Post-processing: sanding, vapor smoothing, priming, and painting
- Vase mode and spiralize toolpaths