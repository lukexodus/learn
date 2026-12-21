## Perimeters, Skin and Infill Generation


### Overview

After a slicer intersects the model with a layer plane, each layer is a set of closed 2D polygons: outer boundaries and holes. Toolpath generation turns these polygons into the paths a nozzle (or laser, or print head) follows. For FFF, three families of paths account for nearly all deposited material:

- **Perimeters (walls, shells):** concentric loops that follow the part boundary and define surface quality, dimensional accuracy, and much of the part's strength.
- **Skin (top and bottom solid layers):** fully dense fill that closes the part above and below the sparse interior.
- **Infill:** a sparse internal structure that supports the skin and carries load while saving material and time.

Supports, brims, and ironing passes are separate features that build on the same polygon machinery.

**Key Points**

- All three path families derive from **polygon offsetting** and **polygon clipping (Boolean operations)** applied to layer contours.
- Perimeters are generated first. Skin and infill regions are computed from the **inner boundary** that remains after the perimeters are removed.
- Skin regions are found by comparing a layer with its neighbors above and below, so they are a **multi-layer** operation, not a per-layer one.
- Line width, overlap, and ordering decisions strongly influence surface finish, dimensional accuracy, and strength.
- Exact algorithms, defaults, and option names differ between slicers and versions. Treat the formulas below as the common underlying geometry.

### Generation Pipeline

```mermaid
flowchart TD
    A["Layer contours (outer boundaries and holes)"] --> B["Perimeter generation by inward offsetting"]
    B --> C["Inner boundary region"]
    C --> D["Neighbor-layer comparison: find exposed top and bottom areas"]
    D --> E["Skin regions (solid)"]
    D --> F["Sparse regions (interior)"]
    E --> G["Skin fill: rectilinear or concentric, alternating angle"]
    F --> H["Infill pattern clipped to region"]
    B --> I["Perimeter ordering and seam placement"]
    G --> J["Path ordering and travel planning"]
    H --> J
    I --> J
    J --> K["Extrusion math and G-code emission"]
```

### Foundations: Polygon Offsetting and Clipping

Both perimeters and infill rely on two primitives, usually supplied by an integer-coordinate library such as Clipper (used by several open-source slicers).

**Offsetting (inset/outset).** Moving every edge of a polygon along its normal by distance $d$. A negative offset shrinks outer boundaries and grows holes. Offsets create three geometric events:

- **Corner handling:** convex corners can be rounded, mitered, or squared when offsetting outward. Concave corners create self-intersections that must be trimmed.
- **Region splitting:** insetting a dumbbell shape eventually splits it into two polygons.
- **Region collapse:** features narrower than twice the inset distance disappear.

**Boolean operations.** Union, intersection, difference, and XOR of polygon sets. These are used to:

- Subtract the perimeter band from the layer to get the infill region
- Intersect a global infill pattern with the infill region
- Compute exposed areas by subtracting the layer above or below

**Morphological operations** built from these primitives:

$$\text{opening}(P, r) = \text{offset}\big(\text{offset}(P, -r), +r\big)$$



$$\text{closing}(P, r) = \text{offset}\big(\text{offset}(P, +r), -r\big)$$

Opening removes slivers thinner than $2r$. Closing fills gaps narrower than $2r$. Slicers use these to remove tiny islands and to merge nearby regions.

**Example**

A rectangle 20 mm × 10 mm, inset by 0.45 mm per loop:

```python
# Conceptual use of pyclipper (integer coordinates, scaled by 1e6 for precision)
import pyclipper

SCALE = 1_000_000
def to_int(poly): return [(int(x * SCALE), int(y * SCALE)) for x, y in poly]

def inset(poly, dist_mm, join=pyclipper.JT_MITER):
    pco = pyclipper.PyclipperOffset(miter_limit=2.0)
    pco.AddPath(to_int(poly), join, pyclipper.ET_CLOSEDPOLYGON)
    return pco.Execute(-dist_mm * SCALE)     # negative = shrink

rect = [(0, 0), (20, 0), (20, 10), (0, 10)]
loop1 = inset(rect, 0.225)      # first loop centerline: half a line width inside
loop2 = inset(rect, 0.225 + 0.45)
```

**Output**

`loop1` is a rectangle of about 19.55 × 9.55 mm, and `loop2` of about 18.65 × 8.65 mm. Each loop path represents a bead centerline.

### Line Width, Overlap, and Spacing

A deposited bead is not a rectangle. When extruded against a neighboring bead and the layer below, it is squashed into a shape often modeled as a rectangle with semicircular ends:

$$A = h\,(w - h) + \frac{\pi h^2}{4}$$

where $h$ is layer height and $w$ is line width. Center-to-center spacing $s$ between neighboring beads is chosen so that the voids between rounded bead edges are partly filled. The overlap fraction is:

$$\phi = 1 - \frac{s}{w}$$

Related relationships:

- **Perimeter-to-perimeter spacing** for dense walls is typically close to $w - h(1 - \pi/4)$, a spacing that preserves cross-sectional area. [Inference: this is the spacing from the stadium-shaped bead model. Individual slicers use their own variants.]
- **Perimeter-to-infill overlap** is a small configurable percentage so that the infill bonds to the innermost wall without bulging the surface.
- **External perimeters** often use a narrower line width for detail, and **inner perimeters** a wider one for speed and strength.

**Example**

For $h = 0.2$ mm and $w = 0.45$ mm:

- Area-preserving spacing: $s = 0.45 - 0.2(1 - 0.7854) = 0.407$ mm
- Overlap: $\phi = 1 - 0.407/0.45 \approx 9.6\%$

**Output**

```text
Spacing s = 0.407 mm   Overlap phi = 9.6 %
```

### Perimeter Generation

**Procedure**

1. **Place the outermost loop** a distance $w_{\text{ext}}/2$ inside the layer contour, so the outer edge of the bead sits on the nominal surface.
2. **Place subsequent loops** at an additional spacing per loop, using the spacing formula above.
3. **Stop** when the configured loop count is reached or the offset region collapses.
4. **Record the inner boundary:** the region inset by an additional half line width from the last loop. This is the domain for skin and infill.
5. **Order, orient, and seam-place** each loop.

**Wall count versus thickness.** For a wall of total thickness $t$ built from $n$ loops:

$$t \approx w_{\text{ext}} + (n - 1)\,s_{\text{int}}$$

where $s_{\text{int}}$ is the inner loop spacing. A frequently used engineering goal is a wall thickness that is an integer multiple of line width, which avoids partial-width gaps.

**Perimeter ordering.** Two common strategies:

| Strategy | Behavior | Typical effect |
| --- | --- | --- |
| Inside-out | Innermost loop first, outer loop last | Outer loop is not pushed by later beads, which can improve dimensional accuracy; overhang quality may suffer |
| Outside-in | Outer loop first, inner loops after | Outer loop is anchored by the layer below; inner loops can push the outer surface slightly |

Many slicers also offer "outer wall first" and hybrid "inner-outer-inner" orderings. [Unverified: the dimensional and cosmetic effects depend on material, flow calibration, and machine.]

**Loop orientation.** By convention outer boundaries are traversed counter-clockwise and holes clockwise (or the reverse), so the nozzle's travel direction relative to the material is consistent. This matters for features such as **coasting**, **wipe**, and **seam smoothing**.

**Seam placement.** Every closed loop has a start/end point (the seam) where extrusion begins and ends, leaving a visible mark. Strategies:

- **Aligned:** all seams on a vertical line, producing a clean visible seam line.
- **Nearest:** seam is where the previous travel ends, minimizing travel.
- **Random:** scatters seam blobs to hide them.
- **Sharpest corner:** hides the seam in concave or convex corners, where marks are less visible.
- **Rear:** places the seam at the back of the part, away from the viewer.

**Gap fill and thin walls.** When the remaining region between two loops is narrower than a full line width but wider than a minimum width, slicers fill it with a single variable-width bead or a thin back-and-forth path. Two broad approaches:

- **Gap fill:** fixed-width beads or zigzag fill placed in leftover gaps.
- **Variable-width extrusion (Arachne):** a wall generation algorithm based on the **medial axis** (skeleton) of the region, which adjusts bead width continuously to fill thin regions without gaps. This approach is implemented in current Cura and PrusaSlicer, as "Arachne" in both. [Unverified: availability and naming vary by version.]

```mermaid
flowchart LR
    A["Layer polygon"] --> B["Constant-width inset loops"]
    A --> C["Medial-axis skeleton"]
    C --> D["Variable-width beads along skeleton"]
    B --> E["Fixed-width walls + gap fill"]
    D --> F["Gap-free thin walls"]
```

**Overhang and bridge handling for perimeters.** Where a perimeter lies over empty space, slicers may:

- Slow down and increase cooling fan speed
- Reduce flow for bridges (short, stretched lines)
- Detect overhang percentage of a bead (fraction not supported by the layer below) and adapt speed to it

Overhang percentage is estimated as the fraction of the bead's footprint that does not intersect the previous layer's footprint:

$$o = 1 - \frac{\left|\,B \cap P_{\text{prev}}\,\right|}{\left|\,B\,\right|}$$

where $B$ is the bead footprint and $P_{\text{prev}}$ the previous layer's solid area.

**Example**

Configuration: 0.4 mm nozzle, $w_{\text{ext}} = 0.42$ mm, $w_{\text{int}} = 0.45$ mm, three loops.

- Outer loop centerline: $0.21$ mm inside the contour
- Second loop: $0.21 + 0.21 + 0.225 \cdot (\text{spacing adj.})$, about 0.63 mm inside
- Total wall thickness is roughly $0.42 + 2(0.41) \approx 1.24$ mm

**Output (G-code fragment, one outer-wall loop)**

```gcode
;TYPE:External perimeter
;WIDTH:0.42
G1 X10.210 Y10.210 F6000       ; travel to seam
G1 X29.790 Y10.210 E0.7215 F1800
G1 X29.790 Y19.790 E1.0502
G1 X10.210 Y19.790 E1.7717
G1 X10.210 Y10.210 E2.1004
```

Values are illustrative. Real G-code depends on firmware dialect, extrusion mode, and retraction settings.

### Skin (Top and Bottom Solid Layers)

Skin closes the part where the interior would otherwise be exposed.

**Detecting exposed regions.** For layer $i$ with inner region $R_i$ (after perimeters):

$$\text{Top}_i = R_i \setminus \bigcup_{k=1}^{n_t} R_{i+k} \qquad\qquad \text{Bottom}_i = R_i \setminus \bigcup_{k=1}^{n_b} R_{i-k}$$

Here $n_t$ and $n_b$ are the number of top and bottom skin layers and $\setminus$ is set difference. A region in layer $i$ that has no solid material in any of the next $n_t$ layers above is a top region and receives solid fill. Algorithms usually compute this for the immediately adjacent layer only, then **propagate** the solid region downward (for top skin) or upward (for bottom skin) through $n-1$ additional layers.

**Skin thickness and layer count.**

$$n = \left\lceil \frac{t_{\text{skin}}}{h} \right\rceil$$

Skin thickness is typically specified either as a layer count or as a thickness in mm. Specifying thickness keeps skin robust if layer height changes.

**Example**

Required top thickness 0.8 mm:

- $h = 0.2$ mm: $n = 4$
- $h = 0.1$ mm: $n = 8$
- $h = 0.28$ mm: $n = \lceil 2.86 \rceil = 3$ layers, giving 0.84 mm

**Skin fill patterns.**

- **Rectilinear / monotonic:** parallel lines, with the raster angle alternated between layers (commonly 45° and 135°, or 0° and 90°). *Monotonic* ordering draws adjacent lines in one sweep direction so that light reflects uniformly across the top.
- **Concentric:** loops following the contour inward. Avoids the directional look and handles circular tops well.
- **Archimedean chords, Hilbert curve, and similar:** used occasionally for cosmetic or mechanical reasons.

Line spacing for solid fill is $s \approx w(1 - \phi)$, so the line pitch is slightly less than the line width to eliminate voids.

**Top-surface issues and mitigations.**

- **Pillowing:** sparse infill beneath the top layers allows the skin to sag between infill lines. Remedies: more top layers, higher infill density, more cooling.
- **Gaps between skin and walls:** addressed by a small skin-to-perimeter overlap.
- **Ironing:** an additional pass over the top layer with a nozzle moving at low flow along tightly spaced lines to flatten the surface. The flow is typically about 10-15% of normal [Unverified: common default range, varies by slicer].
- **Bridging over infill:** when skin spans sparse infill, the skin's first layer behaves like a bridge. Some slicers insert an extra "infill support" or "bridge over infill" treatment, which adds a first layer with adjusted flow and speed to stabilize that span.

**Bottom skin and bridges.** If the bottom region is above empty space (not above the build plate), it is a **bridge**. Slicers detect the bridging direction from the anchoring edges and choose the lines to cross the shortest span, with higher fan speed, lower speed, and a reduced flow multiplier. Bridge flow is often adjusted so the bead keeps a near-circular cross-section while stretched:

$$A_{\text{bridge}} \approx \frac{\pi d_b^2}{4}, \qquad d_b \approx \text{nozzle diameter}\times\text{multiplier}$$

[Inference: the circular-bead approximation is a common modeling assumption for bridge extrusion; implementations vary by slicer.]

### Infill Generation

Infill fills the remaining sparse region. The process is the same for every pattern:

1. Generate a pattern **globally** across the whole build plate, in the XY plane, with the correct density.
2. **Clip** it to each layer's infill region using polygon intersection.
3. **Connect** line segments to reduce travel and starts/stops.
4. **Apply overlap** with the inner perimeter.
5. **Alternate** or **shift** the pattern per layer, depending on the pattern type.

**Infill density and line spacing.**

For a pattern of parallel lines (rectilinear), at fractional density $\rho$ and line width $w$:

$$s = \frac{w}{\rho}$$

For a grid (two perpendicular line sets in the same layer), the spacing for each direction is doubled for the same density:

$$s_{\text{grid}} = \frac{2w}{\rho}$$

For a triangular pattern (three line sets at 60°):

$$s_{\text{tri}} = \frac{3w}{\rho}$$

For a honeycomb with hexagon side length $a$, and wall thickness equal to line width, the area fraction is approximately:

$$\rho \approx \frac{2w}{\sqrt{3}\,a}\cdot\frac{?}{}$$

[Unverified: slicers define "density" slightly differently for non-line patterns, usually defining it by a target extruded volume fraction rather than a closed-form geometric one, so the spacing values above are the standard line-based approximation.]

**Example**

For $w = 0.45$ mm at $\rho = 20\%$:

- Rectilinear: $s = 0.45/0.20 = 2.25$ mm
- Grid: $s = 0.90/0.20 = 4.5$ mm per direction
- Triangular: $s = 1.35/0.20 = 6.75$ mm per direction

**Output**

```text
Rectilinear: 2.25 mm   Grid: 4.50 mm   Triangular: 6.75 mm
```

**Common infill patterns.**

| Pattern | Layer-to-layer structure | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Rectilinear / lines | Alternating 0°/90° (or ±45°) | Fast, simple, prints well | Strength is directional; uses crossings between layers |
| Grid | Two crossing sets in every layer | Isotropic in-plane stiffness | Nozzle crosses over previous lines, causing bumps and vibration |
| Triangles | Three sets at 60° | Good in-plane stiffness, strong shear resistance | Many crossings; slower |
| Honeycomb (hexagon) | Identical each layer | High strength to weight in-plane | Many turns; slower on some machines |
| Gyroid | Continuous 3D minimal-surface curve | Near-isotropic strength, no abrupt crossings, good for flexible parts | Slicing time is higher; very high densities can overextrude |
| Cubic / Tetrahedral | 3D-oriented lines forming tilted cells | Good all-direction strength, tilted lines | More complex path planning |
| Adaptive cubic / Octet-type | Density varies by distance to surface | Saves material and time | Needs per-layer octree lookups |
| Lightning | Tree-like branches that only support the skin | Very low material use | Poor general strength; for cosmetic parts |
| Concentric | Follows contour inward | Even material distribution | Poor for large sparse regions |

Names, availability, and details differ between slicers. A pattern called "cubic" in one slicer may be implemented differently from a similarly named pattern in another. [Unverified: verify against the specific slicer's documentation.]

**Gyroid geometry.** The gyroid is a triply periodic minimal surface, approximated by the implicit function:

$$\sin x \cos y + \sin y \cos z + \sin z \cos x = 0$$

At layer height $z$ this equation gives a family of curves in $(x, y)$. Slicers sample this curve with line segments at the desired scale, and the shape changes smoothly from layer to layer because $z$ enters continuously. The scale factor, $x \to 2\pi x/\lambda$, sets the cell size $\lambda$, which is linked to density.

```python
import numpy as np

def gyroid_layer(z, bounds, lam=8.0, n=400):
    """Return the gyroid field at height z on a grid; the zero level set is the path."""
    xs = np.linspace(bounds[0], bounds[1], n)
    ys = np.linspace(bounds[2], bounds[3], n)
    X, Y = np.meshgrid(xs, ys)
    k = 2 * np.pi / lam
    F = (np.sin(k*X) * np.cos(k*Y)
         + np.sin(k*Y) * np.cos(k*z)
         + np.sin(k*z) * np.cos(k*X))
    return X, Y, F   # use skimage.measure.find_contours(F, 0.0) to extract paths
```

**Infill region details.**

- **Infill/perimeter overlap:** a small percentage of line width, so infill bonds to walls.
- **Minimum infill area:** tiny regions are filled solid or left empty, because a few millimeters of sparse infill add little.
- **Infill-only-where-needed ("solid infill threshold area"):** regions below a set area are made fully solid.
- **Combining infill layers:** infill is extruded every $m$ layers at $m$ times the thickness to save time. Requires that the nozzle and flow can handle the thicker bead, and that skin layers above can bridge the thicker lines.
- **Infill angle:** the raster angle of line-based patterns. A non-axis-aligned angle, such as 45°, tends to distribute forces better across typical X/Y loads.
- **Directional infill and anchors:** short anchor segments connect infill lines to the perimeters for better adhesion.

**Infill volume and material estimate.**

Total deposited infill volume over the infill region of area $A_r$ at density $\rho$ and thickness $h$ per layer:

$$V_{\text{infill}} \approx \rho\,A_r\,h$$

**Example**

A 60 mm × 40 mm layer with 1.2 mm of perimeter on each side (walls inset 1.2 mm), 20% infill, $h = 0.2$ mm:

- Inner region: $(60 - 2.4)(40 - 2.4) = 57.6 \times 37.6 = 2165.8$ mm²
- Infill volume per layer: $0.20 \times 2165.8 \times 0.2 = 86.6$ mm³
- Filament length for 1.75 mm filament (area 2.405 mm²): $86.6 / 2.405 = 36.0$ mm

**Output**

```text
Infill region: 2165.8 mm^2   Volume/layer: 86.6 mm^3   Filament: 36.0 mm
```

### Strength Considerations

Strength is influenced by every path family:

- **Walls dominate bending and torsion strength.** For a hollow section with wall thickness $t$ and outer width $b$ and height $d$, the second moment of area is concentrated far from the neutral axis. Adding perimeters typically increases stiffness and strength more per gram than increasing infill density. [Inference: widely reported in practice, but magnitude depends on part geometry and loading.]
- **Skin controls surface-layer stiffness in bending**, where the outer layers carry the highest stress.
- **Infill supports the walls and skin** against buckling and compressive loads, carries shear between them, and affects crush strength. Gains diminish beyond a moderate density, and returns depend on pattern.
- **Anisotropy:** every path family is weaker across layers (Z direction) than within layers. Orientation, raster angle, and wall count should be chosen with the load direction in mind.

**Sandwich-panel analogy.** Walls and skin act as the faces, and infill as the core. Increasing the distance between the faces raises stiffness strongly, so structures benefit from thick, well-bonded outer shells with a light core.

### Quality Parameters and Their Effects

| Parameter | Increase tends to... | Cost |
| --- | --- | --- |
| Wall count | Raise strength, hide infill pattern, improve water-tightness | Time, material |
| Outer wall speed | Reduce print time | Surface finish worsens (ringing, artifacts) |
| Top layers | Close pillowing, improve surface | Time |
| Infill density | Improve top support, compressive strength | Time, material |
| Infill/wall overlap | Improve bonding | Risk of surface bulging if too high |
| Line width | Increase speed and bonding | Reduces detail at corners |
| Seam position control | Improve cosmetics | May lengthen travel |

Effects depend on material, machine, and tuning. [Unverified: general tendencies, not guarantees.]

### Path Ordering and Travel Optimization

The ordering of paths within a layer affects print time and quality.

1. **Island ordering:** a layer may contain several separate regions. Slicers choose the order to minimize travel, often with a nearest-neighbor heuristic or a 2-opt improvement on a traveling-salesman formulation.
2. **Within each island:** typical order is perimeters, then skin or infill (or infill first, depending on settings).
3. **Travel moves:** retraction is applied when travel crosses open space or exceeds a distance threshold. "Avoid crossing perimeters" and "combing" restrict the nozzle to stay inside the part, reducing stringing and visible blobs at the cost of longer paths.
4. **Minimum layer time:** if a layer prints faster than a threshold, speed is reduced or the nozzle pauses so the layer can cool.

Total toolpath time for a layer is approximately:

$$t_{\text{layer}} = \sum_j \frac{L_j}{v_j} + \sum_k \frac{L^{\text{travel}}_k}{v_{\text{travel}}} + t_{\text{retract}} + t_{\text{accel}}$$

where $L_j$ and $v_j$ are the length and speed of each extrusion segment. Acceleration and jerk or junction-deviation limits mean actual speeds on short segments fall below the commanded value.

### Extrusion Calculation Per Path Type

For any path of length $L$, width $w$, and layer height $h$:

$$E = \frac{A(w, h)\,L}{\pi d_f^2/4}\cdot m$$

where $d_f$ is the filament diameter and $m$ the flow multiplier. Slicers apply different values of $w$ and $m$ per path type:

| Path type | Typical width choice | Typical speed behavior |
| --- | --- | --- |
| External perimeter | Narrow to moderate | Slowest, for finish |
| Internal perimeter | Moderate to wide | Medium |
| Top skin | Moderate | Slow to medium |
| Solid infill | Wide | Medium |
| Sparse infill | Widest | Fastest, flow-limited |
| Bridge | Nozzle-diameter based | Slow, fan high |

Sparse infill is the most likely to hit the hotend's volumetric limit:

$$v_{\max} = \frac{Q_{\max}}{A}$$

**Example**

Sparse infill at $w = 0.5$ mm, $h = 0.3$ mm, with $Q_{\max} = 12$ mm³/s [illustrative]:

- $A = 0.3(0.2) + \pi(0.09)/4 = 0.0607 + \ldots = 0.06 + 0.0707 = 0.1307$ mm²
- $v_{\max} = 12/0.1307 \approx 92$ mm/s

### Other Processes

The same concepts apply, with adaptations.

- **Resin printing (MSLA/SLA/DLP):** each layer is rasterized into a bitmap or scan vectors rather than toolpaths. The "perimeter" analogue is an exposure contour with an XY compensation offset to account for light bloom. Infill is replaced by hollowing with drain holes, plus lattice support structures.
- **Powder bed fusion (laser):** scan strategy uses **contour** scans (perimeter) and **hatch** scans (fill) with different power and speed settings. Hatch spacing and island or stripe patterns, plus rotation between layers (commonly 67°), reduce residual stress. The upskin and downskin regions receive distinct parameters, matching the skin concept above.
- **Directed energy deposition / WAAM:** contour-parallel and zigzag paths with dwell-time control, to limit heat accumulation.
- **Continuous fiber and composite printing:** fiber placement paths are planned as additional "infill" families along load directions.

### Common Pitfalls

- **Over-extrusion in dense regions:** overlapping paths with spacing smaller than the area-preserving value cause bulging and rough surfaces.
- **Under-extrusion on sparse infill:** the hotend's flow limit is exceeded at the commanded speed.
- **Too few top layers:** pillowing and visible infill pattern through the surface.
- **Thin features lost:** features narrower than the minimum wall width disappear when walls collapse. Variable-width walls reduce this problem.
- **Gaps between walls and infill:** infill/perimeter overlap too small.
- **Visible seams:** poor seam strategy on smooth cylindrical surfaces.
- **Excessive travel:** poorly ordered islands, or aggressive combing around complex shapes.
- **Infill showing through walls ("ghosting"):** too few perimeters or too much overlap.
- **Interplay of settings:** changing layer height without re-checking skin layer counts or infill combine settings.

**Conclusion**

Perimeter, skin, and infill generation is a sequence of polygon operations applied to every layer: inset the contour for walls, subtract the walls to find the interior, compare neighboring layers to locate surfaces needing solid skin, and clip an infill pattern to what remains. Line width and spacing control how beads overlap, wall count and skin thickness control strength and finish, and infill pattern and density control weight, time, and internal support. Understanding the geometry behind each step makes it possible to predict and correct problems such as pillowing, gaps, over-extrusion, and flow-limited speed, regardless of the slicer used.

**Related Topics**

- Variable-width extrusion and medial-axis wall generation (Arachne)
- Polygon offsetting and clipping libraries (Clipper algorithms)
- Seam placement, scarf seams, and seam painting
- Bridge detection and bridge flow calibration
- Ironing, fuzzy skin, and surface texturing
- Gyroid, lightning, and adaptive infill algorithms
- Support generation and interface layers
- Pressure advance, linear advance, and input shaping
- Mechanical testing of FFF parts: wall count versus infill density
- Scan strategies in laser powder bed fusion