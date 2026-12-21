## Bridging, Overhangs and Small Feature Handling


### Overview

In material extrusion (FDM/FFF) additive manufacturing, a slicer converts a 3D model into layer-by-layer toolpaths. Most of that process assumes each new layer is deposited onto a solid, fully supported layer below. Three classes of geometry violate this assumption or stress the process in other ways:

- **Bridges**: horizontal spans of material anchored at both ends and unsupported underneath.
- **Overhangs**: surfaces that incline outward so that each layer is only partially supported by the layer below.
- **Small features**: thin walls, narrow gaps, tiny holes, fine text, sharp corners, and short or thin vertical protrusions whose size approaches the nozzle diameter or whose layer time is very short.

Slicers detect these situations from the sliced geometry and apply specialized rules: different print speed, flow, cooling, line width, path ordering, infill pattern, and support generation. The slicer's choices determine whether a part prints cleanly, sags, curls, or fails.

**Key Points**

- Detection is geometric (comparing each layer's outline against the layer below), while handling is parametric (speed, flow, fan, line width, path planning).
- Behavior varies by slicer (Cura, PrusaSlicer, OrcaSlicer, Bambu Studio, Simplify3D, SuperSlicer), by firmware, by material, and by hardware; the values below are starting points, not guarantees.
- Printing capability is bounded by physics: bead solidification time, polymer viscosity, nozzle geometry, and cooling.

---

### Geometric Detection in the Slicer

#### Layer-Differencing

For each layer $n$, the slicer holds a set of closed polygons $P_n$ (outer boundaries and holes) obtained by intersecting the model with a plane at that height. Unsupported regions can be found with a polygon boolean (Clipper-style) operation:

$$U_n = P_n \setminus \text{offset}(P_{n-1},\ \delta)$$

where $U_n$ is the unsupported region of layer $n$ and $\delta$ is a tolerance offset that accounts for the fact that an extruded bead can partially bridge onto a neighbor and that the bead has finite width. Typical practice sets $\delta$ close to a fraction of the line width [Inference: exact values are slicer-specific and not always documented].

#### Overhang Angle

For a surface inclined at angle $\theta$ from the vertical, the horizontal offset between consecutive layers of height $h$ is:

$$\Delta x = h \tan\theta$$

A layer is said to be well supported when $\Delta x$ is smaller than a fraction of the line width $w$, so that the new bead overlaps substantially with the bead below. The supported fraction of the bead is approximately:

$$f_s = 1 - \frac{\Delta x}{w} = 1 - \frac{h \tan\theta}{w}, \qquad 0 \le f_s \le 1$$

**Example**

With $h = 0.2\,\text{mm}$, $w = 0.45\,\text{mm}$ and $\theta = 45^\circ$:

$$\Delta x = 0.2 \tan 45^\circ = 0.2\,\text{mm}, \qquad f_s = 1 - \frac{0.2}{0.45} \approx 0.56$$

At $\theta = 60^\circ$, $\Delta x = 0.2 \times 1.732 = 0.346\,\text{mm}$ and $f_s \approx 0.23$, which is why steep overhangs often droop or curl. This simple geometric model ignores bead squish, surface tension, and cooling, so treat it as qualitative [Inference: real limits depend on material and conditions].

The commonly cited rule of thumb of about 45° from vertical as the point where support or special handling becomes advisable is only a guideline; well-tuned machines can print steeper angles, and poorly cooled ones fail earlier.

#### Classification Output

After analysis, the slicer tags extrusion segments by role, for example:

| Tag | Meaning |
| --- | --- |
| External perimeter | Outermost wall contour |
| Overhang perimeter | Wall segment with insufficient support below |
| Bridge infill | Infill spanning an unsupported region |
| Internal bridge | Bridge over sparse infill (not over air) |
| Thin wall / gap fill | Extrusions for features narrower than a full perimeter pair |

These tags drive the per-feature parameters described below.

---

### Bridging

#### Physics of a Bridge

A bridge is a suspended filament strand. While it crosses the gap, it is held only at its anchors and by its own tensile and viscous resistance. Three effects dominate:

1. **Gravity-induced sag**: the strand deflects under its own weight while molten.
2. **Pull-tension from cooling and shrinkage**: the strand contracts and tightens as it solidifies, which can help flatten it.
3. **Extrusion stretch**: the nozzle drags the strand across the gap, effectively drawing it down to a smaller cross-section.

Sag can be approximated by treating the strand as a uniformly loaded beam, but the strand is viscoelastic and cooling rapidly, so the model is only illustrative:

$$\delta_{max} = \frac{5\, q\, L^4}{384\, E I}$$

where $q$ is weight per unit length, $L$ is the span, $E$ is an effective modulus, and $I$ is the second moment of area of the strand. The strong $L^4$ dependence shows why longer bridges degrade quickly [Inference: $E$ changes with temperature during solidification, so quantitative predictions are unreliable].

#### Bridge Detection

The slicer identifies bridge regions as areas of layer $n$ with no material directly beneath them (from the layer-differencing step above) and with anchors on at least two sides. It then:

- Chooses a **bridge direction** (angle) to minimize span length and maximize anchoring. Many slicers test candidate angles and pick the one with the shortest spans or best-supported ends.
- Generates parallel, tightly packed bridge lines in that direction.
- Optionally prints a single **bridge-over-sparse-infill** layer (internal bridging) to span the gaps in low-density infill before printing top surfaces.

#### Bridge Parameters

| Parameter | Typical Effect |
| --- | --- |
| Bridge speed | Lower speeds give the strand time to cool, but too slow lets the strand sag; many profiles use a moderate speed (often around 20–60 mm/s) [Inference: varies widely] |
| Bridge flow ratio | Values below 1.0 (e.g., 0.8–0.95) thin the strand so it solidifies faster and sags less |
| Bridge fan speed | Typically maximum or near-maximum, since solidification time is critical |
| Bridge line width / spacing | Lines should touch or slightly overlap to form a continuous sheet |
| Bridge angle | Overrides the automatic direction when the slicer's choice is poor |
| Bridge acceleration | Lower acceleration prevents jerk-induced strand breakage |
| Extra perimeters on bridges | Some slicers add a thick bridge or double-bridge layer to improve the surface |

**Example (PrusaSlicer-style INI excerpt)**

```ini
bridge_speed = 30
bridge_flow_ratio = 0.85
bridge_fan_speed = 100
bridge_angle = 0
thick_bridges = 0
```

Setting `thick_bridges = 1` uses a larger, round-profile bead for bridges, which can improve strength and span capacity on some printers but uses more material and may print a rougher underside [Inference: results depend on nozzle and material].

#### Bridge Cooling Behavior

Fan spin-up has latency, so a fan that turns on at the first bridge move may not reach full speed until the bridge is partly complete. Mitigations include:

- Triggering the fan command slightly before the bridge starts (slicers differ in whether they provide a lead).
- Maintaining a baseline fan speed throughout the print on materials that tolerate it, such as PLA.
- Using a dedicated auxiliary fan for bridge layers on machines that support it.

#### Bridge Failure Modes

| Symptom | Likely Cause | Adjustment |
| --- | --- | --- |
| Sagging or drooping strands | Strand too hot or too thick; insufficient cooling | Raise fan; lower nozzle temperature; reduce bridge flow; shorten span |
| Strands snapping or stringing apart | Too fast or too cold; weak anchoring | Slow bridge speed slightly; improve anchoring; raise temperature slightly |
| Rough, ropey underside | Overextrusion or inconsistent flow | Calibrate flow; reduce bridge flow ratio |
| Strands not adhering at anchors | Insufficient overlap or cold anchor | Increase anchor overlap; ensure the layer below is not over-cooled |
| Bridge direction against the grain | Poor angle choice | Manually set the bridge angle along the shorter span |

#### Design-Side Bridging Practices

- Keep spans short where possible (many printers handle spans in the tens of millimeters with tuning, but results deteriorate with length [Inference]).
- Add a sacrificial layer or "teardrop" shape above horizontal holes so the span gradually closes rather than requiring a flat bridge.
- Use chamfers or slopes instead of flat ceilings when the design allows.

---

### Overhangs

#### Overhang Severity Classes

Slicers that support dynamic overhang handling (such as PrusaSlicer, OrcaSlicer, and Bambu Studio) classify wall segments by how much of the bead is unsupported. A typical classification, expressed as the fraction of line width overhanging, might be:

| Class | Overhang (fraction of line width) | Typical Handling |
| --- | --- | --- |
| Fully supported | 0–25% | Normal speed and fan |
| Slight | 25–50% | Slightly reduced speed; raised fan |
| Moderate | 50–75% | Reduced speed; high fan |
| Severe | 75–100% | Slow speed; maximum fan; reduced flow |
| Fully unsupported | 100% (bridge-like) | Treated as a bridge; separate speed and flow |

These thresholds and their names are illustrative; specific slicers define their own bins [Inference].

#### Overhang Parameters

| Parameter | Purpose |
| --- | --- |
| Overhang speed (by class) | Slows deposition on poorly supported segments |
| Overhang fan speed | Raises cooling on overhang walls |
| Detect overhang perimeters | Enables classification (often named "Detect bridging perimeters" or "Dynamic overhang speed") |
| Extra perimeters on overhangs | Adds walls where overhangs occur, improving support and surface |
| Reverse on odd layers | Alternates perimeter direction to counteract curling |
| Layer height | Smaller layer height reduces $\Delta x$ per layer |
| Line width | A wider bead overlaps more with the layer below, but reduces detail |
| Nozzle temperature | Lower temperatures solidify beads faster, reducing droop |

**Example**

```ini
overhangs = 1
overhang_fan_speed_0 = 100
overhang_fan_speed_1 = 100
overhang_fan_speed_2 = 80
overhang_fan_speed_3 = 60
```

Settings of this style (OrcaSlicer/Bambu-type) assign higher fan speeds to progressively more severe overhang classes. Names and indices differ among slicers and versions, so verify against the documentation for your release.

#### Perimeter Curling

Overhanging walls tend to curl upward because the deposited bead cools unevenly: the underside, in contact with air or little material, cools faster than the top and contracts, bending the bead upward. A curled edge can then collide with the nozzle on the next pass. Countermeasures:

- Increase cooling on the overhang.
- Reduce speed on affected segments.
- Reverse perimeter direction on alternating layers so curling does not accumulate directionally ("reverse on odd" / "alternate extra wall" style options).
- Lower nozzle temperature slightly.
- Use support structures when the angle is severe.

#### Support Structures as the Alternative

When geometry exceeds what dynamic handling can print reliably, slicers generate supports:

| Support Type | Description | Tradeoffs |
| --- | --- | --- |
| Normal (grid/linear) supports | Vertical columns or walls beneath overhangs | Reliable but can be hard to remove and mar the surface |
| Tree / organic supports | Branching structures that touch the model at fewer points | Less material and easier removal, but can be fragile or fail at some geometries |
| Soluble supports (dual extrusion) | A dissolvable material such as PVA or BVOH | Clean surfaces, but needs multi-material hardware and adds cost |
| Support interface layers | Dense layers between support and model | Better underside finish; easier to separate |
| Support Z-distance (gap) | Vertical gap between support and part | Larger gaps ease removal but reduce surface quality |
| Support-on-build-plate-only | Restricts supports to those reachable from the bed | Prevents supports from landing on the model |

The key support parameters are the **overhang threshold angle** (angle beyond which supports are generated), **support density**, **interface density**, **XY and Z distances**, and **support pattern**.

```mermaid
flowchart TD
    A[Slice layer n and compare with layer n-1] --> B{Unsupported region found?}
    B -- No --> C[Normal perimeters and infill]
    B -- Yes --> D{Anchored on two or more sides and spans air?}
    D -- Yes --> E[Classify as bridge]
    E --> F[Select bridge angle, apply bridge speed, flow, fan]
    D -- No --> G[Classify overhang by unsupported fraction]
    G --> H{Severity within printable limit?}
    H -- Yes --> I[Apply overhang speed, fan, extra perimeters]
    H -- No --> J[Generate support structure]
    F --> K[Emit toolpath and G-code]
    I --> K
    J --> K
    C --> K
```

#### Overhang Design Practices

- Orient the part so critical surfaces are vertical or gently sloped rather than steep overhangs.
- Replace sharp horizontal overhangs with 45° chamfers where the design permits.
- Split the model into pieces that print without supports and are assembled afterward.
- Use teardrop or diamond hole profiles for horizontal holes.

---

### Small Feature Handling

#### Why Small Features Are Difficult

Small features challenge the toolpath generator in several ways:

- **Geometry below the nozzle's resolution**: a feature narrower than one line width cannot be printed as a standard perimeter pair.
- **Short layer time**: little material is deposited per layer, so the previous layer has not cooled when the next arrives, leading to heat accumulation, blobbing, and deformation.
- **Path planning artifacts**: sharp corners, tiny loops, and short segments cause extrusion rate and acceleration fluctuations.
- **Rounding and numeric tolerance**: very small polygon details may be lost in slicing due to resolution settings.

#### Line-Width Limits

The theoretical minimum feature width printable with a given nozzle is on the order of a single bead width. A bead width commonly ranges from about 80% to 150% of the nozzle diameter $d_n$ [Inference: accepted ranges vary by slicer and printer], so the narrowest practical wall is roughly:

$$w_{min} \approx 0.8\, d_n \text{ to } 1.0\, d_n$$

For a $0.4\,\text{mm}$ nozzle, features thinner than about $0.3$–$0.4\,\text{mm}$ generally cannot be reproduced faithfully. Features between one and two line widths are the most problematic zone because the slicer must decide whether to print one wide line, two thin lines, or a gap fill.

#### Thin Wall Handling

When a wall is thinner than two perimeter widths, the slicer can either:

1. Print a **single-extrusion thin wall** (variable-width line centered on the medial axis).
2. Leave the region to **gap fill**.
3. Drop the feature entirely if it is below a **minimum feature size** or **minimum wall thickness** threshold.

Modern slicers use a **medial axis** (or Arachne-style variable-width perimeter) algorithm. In this approach, perimeter lines vary in width to fill the wall exactly, rather than leaving gaps or overlapping. Cura's Arachne engine and PrusaSlicer's Arachne perimeter generator are examples, and they adjust the line width continuously between configurable minimum and maximum bounds.

| Parameter | Purpose |
| --- | --- |
| Minimum feature size | Features below this size are removed or simplified |
| Minimum wall line width / minimum odd wall line width | Lower bound on line width |
| Wall transition length, angle, filter margin | Control how the slicer changes the number of walls as thickness varies |
| Print thin walls | Enables thin walls that are narrower than two perimeters |
| Gap fill | Fills narrow gaps between perimeters |
| Slice resolution / maximum resolution / gcode resolution | Control simplification of the model and path segments |

**Example (Cura-style variable-width settings)**

```ini
min_wall_line_width = 0.3
min_odd_wall_line_width = 0.3
wall_transition_length = 1.0
wall_transition_angle = 10
wall_distribution_count = 1
meshfix_maximum_resolution = 0.5
meshfix_maximum_deviation = 0.025
```

Key names and defaults change between slicer versions, so verify them against your installed release.

#### Gap Fill

Gap fill places thin extrusions between perimeters in regions too narrow for a full line. Considerations:

- It can improve strength and surface continuity, but creates many short, stop-start extrusions that can reduce quality.
- Gap fill moves at reduced speed in many slicers because short extrusions are hard for the extruder to control.
- Some users disable gap fill when it produces visible artifacts and instead adjust perimeter widths or wall counts.

#### Small Perimeters and Holes

Small circular holes and short perimeters have high curvature and short path length. Settings include:

| Parameter | Effect |
| --- | --- |
| Small perimeters speed | Slows perimeters under a length threshold (often defined by a perimeter length or area), improving accuracy and cooling |
| Small perimeter threshold | Length below which the slow rule applies |
| Hole compensation (horizontal expansion) | Adds an offset to compensate for the tendency of holes to print undersized |
| Polyholes | Modeling technique that adjusts hole polygon shape to improve fit [Inference: effectiveness varies] |
| Seam placement | Avoids placing seams in small features or hides them in corners |

Printed holes tend to come out smaller than designed because the bead is round and squishes into the hole, because of polygon approximation by the slicer, and because of corner rounding from acceleration limits. Compensation is usually an empirical offset added to the hole radius.

#### Sharp Corners and Acceleration

Sharp corners cause rapid direction changes. Handling involves:

- **Junction deviation or classic jerk** in firmware, which governs cornering speed.
- **Pressure advance / linear advance**, which compensates for the delay between extruder motion and nozzle flow, reducing bulging at corners and gaps at the end of lines.
- **Input shaping** (Klipper and some Marlin builds) reduces ringing on small features by canceling resonance.
- **Coasting and wipe**: stop extruding slightly before the end of a path to reduce oozing, which affects small features disproportionately [Inference: results depend on tuning].

**Example (Klipper pressure advance)**

```gcode
SET_PRESSURE_ADVANCE ADVANCE=0.045
```

Appropriate values depend on filament, nozzle, and hotend, and must be calibrated.

#### Small Layer Area: Thin Towers and Spires

A tall, thin vertical feature (a spire, a pin, a cone tip) deposits very little material per layer. The nozzle returns to the same spot before the previous layer solidifies. Slicers respond through minimum layer time logic:

$$t_{L} < t_{L,min} \;\Rightarrow\; v_{new} = \max\left(v_{min},\; v \cdot \frac{t_L}{t_{L,min}}\right)$$

where $t_L$ is the estimated layer time, $t_{L,min}$ is the configured minimum, $v$ is the nominal print speed and $v_{min}$ is the minimum speed floor. Combined with increased cooling, this gives each layer time to solidify. A related trick is to print multiple small features **simultaneously** (or "one-at-a-time" mode is avoided) so that the nozzle spends time elsewhere while one feature cools.

**Example**

If a spire layer would take $t_L = 4\,\text{s}$ at $v = 60\,\text{mm/s}$ and the minimum layer time is $t_{L,min} = 10\,\text{s}$, the speed is scaled to:

$$v_{new} = \max\left(10,\ 60 \times \frac{4}{10}\right) = \max(10,\ 24) = 24\,\text{mm/s}$$

#### Fine Text and Embossing

- Engraved (recessed) text prints more reliably than embossed (raised) text on small scales, because raised features can detach and bridge nothing.
- Stroke widths should be at least one line width, preferably two, with a minimum height of a few layers for legibility [Inference: depends on printer].
- Orient text on a vertical face or on the top surface for best resolution; text on a downward-facing surface suffers from overhang artifacts.
- Variable-width perimeters help preserve text stroke fidelity.

#### Small Features and Retraction

Small isolated features require frequent travel moves between islands. Retraction settings affect stringing and blobbing:

- Excess retraction on very short travels can cause filament grinding and under-extrusion.
- Setting a **minimum travel distance for retraction** avoids retracting on short hops.
- **Avoid crossing perimeters** and **combing** reduce visible stringing, at the cost of longer paths.

---

### Interactions Among the Three Topics

The three problem classes often overlap:

| Scenario | Interaction |
| --- | --- |
| A thin overhanging rib | Overhang cooling and thin-wall width logic both apply; the small layer area also triggers minimum layer time |
| A small bridged slot | Bridge flow and speed rules apply, but anchoring is limited by the tiny span ends |
| A tapering cone tip | Overhang angle is moderate, but small layer area drives heat accumulation more than angle |
| Fine text on a sloped face | Small feature width and overhang severity interact, producing ragged strokes |

Because parameters interact (for example, lowering speed for overhangs increases layer time, which may push the slicer to reduce fan speed through layer-time interpolation), tune them as a set rather than in isolation.

---

### Calibration and Test Prints

| Test | Reveals |
| --- | --- |
| Overhang test (angles from 20° to 70°) | Maximum unsupported angle at current settings |
| Bridging test (increasing spans) | Maximum bridge length and sag behavior |
| Thin wall / minimum feature test | Smallest reliably printed wall and gap fill behavior |
| Tolerance and hole test | Hole compensation and clearance values |
| Spire or cone test | Minimum layer time and cooling adequacy |
| Pressure advance pattern | Corner and line-end quality |
| Temperature tower | Temperature sweet spot for bridging and overhangs |
| Retraction tower | Stringing between small features |

#### Tuning Workflow

1. Calibrate extrusion flow and temperature first, because everything else builds on them.
2. Calibrate cooling (fan speed, ducting) for the material.
3. Print an overhang and bridge test; adjust bridge flow, speed, and fan.
4. Tune pressure advance and input shaping for corner and small-feature quality.
5. Print a thin-wall and hole test; set minimum feature size, gap fill, and hole compensation.
6. Print a spire test; set minimum layer time and minimum speed.
7. Save the result as a per-material, per-nozzle profile.

---

### Common Pitfalls

- Treating the 45° rule as a hard limit instead of a function of layer height, line width, material, and cooling.
- Setting bridge speed so slow that strands sag.
- Enabling every dynamic overhang or thin-wall feature without testing, producing inconsistent speed changes and surface artifacts.
- Ignoring slicer resolution settings, which can silently simplify small features out of existence.
- Applying aggressive cooling for overhangs to a material that suffers interlayer weakness from high airflow.
- Using gap fill indiscriminately in cosmetic regions.
- Forgetting that hole and feature sizes need empirical compensation per printer.
- Relying on supports for everything instead of redesigning geometry.

---

### Conclusion

Bridging, overhangs, and small features all stem from the same underlying constraint: the extruded bead must hold its shape while it solidifies, and the toolpath must be compatible with the nozzle's physical resolution. Slicers address this by detecting unsupported or tiny geometry in each layer and substituting specialized parameters for speed, flow, cooling, line width, and path order. Reliable results come from calibrating the process first, testing each geometric class with purpose-built prints, and using design changes (chamfers, teardrop holes, wider walls) alongside slicer settings.

**Related Topics**

- Support generation algorithms and tree supports
- Variable-width perimeter generation (Arachne and medial axis)
- Seam placement and seam hiding strategies
- Pressure advance and linear advance calibration
- Input shaping and resonance compensation
- Minimum layer time and cooling-based speed control
- Retraction, wipe, and coasting for fine detail
- Hole compensation and dimensional accuracy
- Orientation optimization for support minimization
- Adaptive layer height for fine detail