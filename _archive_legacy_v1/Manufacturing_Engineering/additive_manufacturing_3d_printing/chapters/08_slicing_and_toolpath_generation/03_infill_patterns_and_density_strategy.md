## Infill Patterns and Density Strategy


### Overview

After a slicer cuts a model into layers, each layer is a set of 2D polygons. The slicer insets those polygons to create **perimeters** (concentric wall loops) and identifies **skin** (solid top and bottom layers). What remains is the **infill region**: the interior volume that is usually filled sparsely rather than solidly. **Infill** is the pattern of deposited material in that region. **Density strategy** is the set of decisions about how much material to place there, where, and in what geometry.

Infill matters because it typically accounts for a large share of print time and material in medium and large parts, while contributing less to stiffness and strength per gram than walls do.

**Key Points**

- Every infill pattern is characterized by its **path length per unit area** $\ell_A$, and nominal density is $\rho \approx w\,\ell_A$ for line width $w$.
- Patterns fall into families with different behavior: layer-repeating 2.5D patterns, layer-alternating line patterns, true 3D patterns, density-graded patterns, and space-filling curves.
- Infill has three jobs: **support the top skin**, **stabilize the walls** against buckling and carry shear between them, and **provide bulk stiffness** for compressive loads.
- Walls and skin usually give more stiffness per gram than infill density, so set walls and skin first and choose infill second.
- Pattern names, defaults, density definitions, and implementations differ between slicers and versions. Treat the formulas here as the shared underlying geometry and verify specifics against the slicer in use.

### Core Definitions and Relationships

**Definitions**

- $w$: extrusion line width (mm). $h$: layer height (mm).
- $A_r$: area of the infill region in one layer (mm²), after perimeters and skin are removed.
- $\rho$: nominal infill density, the fraction of the infill region volume filled by material.
- $L$: total extruded path length of infill in one layer (mm).

This article uses the rectangular bead approximation $A \approx w\,h$ to relate path length to density. Slicers that model the bead as a rectangle with semicircular ends deposit about 9-10% less volume per unit length at typical widths, so exact values differ.

**Unifying relationship.** For any pattern, the deposited area fraction in a layer is the path length times the line width divided by the region area:

$$\rho \approx \frac{w\,L}{A_r} \quad\Longleftrightarrow\quad L \approx \frac{\rho\,A_r}{w}$$

The deposited volume per layer and the filament length ($d_f$ is filament diameter) are:

$$V_{\text{layer}} \approx \rho\,A_r\,h \qquad\qquad L_f = \frac{V_{\text{layer}}}{\pi d_f^2/4}$$

**Whole-part effective density.** If the shell (walls plus skin) occupies a volume fraction $f_s$ of the part, the effective solid fraction is:

$$\rho_{\text{part}} = f_s + (1 - f_s)\,\rho$$

**Example**

A layer has an infill region of 57.6 mm × 37.6 mm (60 × 40 mm outline with 1.2 mm of wall on each side), line width 0.45 mm, layer height 0.2 mm, density 20%, 1.75 mm filament.

- $A_r = 57.6 \times 37.6 = 2165.76$ mm²
- $L = 0.20 \times 2165.76 / 0.45 = 962.6$ mm
- $V_{\text{layer}} = 0.45 \times 0.2 \times 962.6 = 86.6$ mm³
- $L_f = 86.6 / 2.405 = 36.0$ mm

**Output**

```text
Path length: 962.6 mm   Volume/layer: 86.6 mm^3   Filament: 36.0 mm
```

**Example (why density matters less for small parts)**

A small part has $f_s = 0.4$.

- At 10% infill: $\rho_{\text{part}} = 0.4 + 0.6(0.10) = 0.46$
- At 30% infill: $\rho_{\text{part}} = 0.4 + 0.6(0.30) = 0.58$

Tripling infill density raises part mass by only about 26%, so on small parts the walls and skin dominate mass and strength.

### Pattern Generation Pipeline

All slicers generate infill in broadly the same way.

```mermaid
flowchart TD
    A["Infill region polygon per layer"] --> B["Generate global pattern at target density"]
    B --> C["Align to global origin and layer angle or z phase"]
    C --> D["Clip pattern to region with polygon intersection"]
    D --> E["Discard tiny fragments below minimum length or area"]
    E --> F["Connect segments and add anchors to inner perimeter"]
    F --> G["Apply perimeter overlap"]
    G --> H["Order paths and plan travel"]
    H --> I["Compute extrusion from width, layer height and flow multiplier"]
```

Key implementation ideas:

- **Global pattern.** The pattern is defined across the whole build plate and then clipped to each region. This makes lines in neighboring islands and in stacked layers line up predictably.
- **Alternation or z-dependence.** Line patterns rotate between layers (for example 0°/90° or 45°/135°). 3D patterns such as gyroid instead change continuously with $z$.
- **Connection.** Short segments are chained into longer polylines (zigzag connections or perimeter-attached anchors) to cut the number of travel moves and retractions.
- **Overlap.** Infill ends are pushed slightly into the innermost perimeter to improve bonding, at the cost of possible surface bulging if overdone.

**Example**

A minimal rectilinear generator using the Shapely polygon library. Lines are anchored to a global origin, so the same angle and spacing give aligned lines across layers and islands.

```python
import numpy as np
from shapely.geometry import Polygon, LineString
from shapely import affinity

def line_infill(region, w, density, angle_deg):
    s = w / density                                     # line spacing
    rot = affinity.rotate(region, -angle_deg, origin=(0, 0))
    minx, miny, maxx, maxy = rot.bounds
    segs = []
    for k in range(int(np.floor(miny / s)), int(np.ceil(maxy / s)) + 1):
        y = k * s                                       # global-origin-anchored rows
        clipped = LineString([(minx - 1, y), (maxx + 1, y)]).intersection(rot)
        if clipped.is_empty:
            continue
        for g in getattr(clipped, "geoms", [clipped]):
            if g.geom_type == "LineString":
                segs.append(affinity.rotate(g, angle_deg, origin=(0, 0)))
    return segs

region = Polygon([(1, 1), (41, 1), (41, 41), (1, 41)])
segs = line_infill(region, w=0.45, density=0.20, angle_deg=0)
L = sum(g.length for g in segs)
print(len(segs), round(L, 1), round(0.45 * L / region.area, 4))
```

**Output**

```text
18 720.0 0.2025
```

Eighteen lines at 2.25 mm spacing give 720 mm of path. The achieved density is 20.25% rather than exactly 20% because the number of lines is an integer. The quantization error shrinks as the region grows relative to the spacing.

### Pattern Geometry and Density Formulas

For line-based patterns, density follows from spacing, because the length density is the number of line families divided by the spacing.

| Pattern | Length density $\ell_A$ | Spacing for density $\rho$ |
| --- | --- | --- |
| Rectilinear (one line family) | $1/s$ | $s = w/\rho$ |
| Grid (two perpendicular families) | $2/s$ | $s = 2w/\rho$ per direction |
| Triangles (three families at 60°) | $3/p$ | $p = 3w/\rho$ (perpendicular spacing per family) |
| Honeycomb (hexagon side $a$) | $2/(\sqrt{3}\,a)$ | $a = 2w/(\sqrt{3}\,\rho)$ |
| Gyroid (cell size $\lambda$) | $\approx \kappa/\lambda$ | $\lambda \approx \kappa w/\rho$ |

**Honeycomb derivation.** A hexagon of side $a$ has area $\tfrac{3\sqrt{3}}{2}a^2$. Each hexagon owns three edges' worth of wall (six edges, each shared by two cells), so its wall length is $3a$. Then:

$$\ell_A = \frac{3a}{\tfrac{3\sqrt{3}}{2}a^2} = \frac{2}{\sqrt{3}\,a} \quad\Rightarrow\quad \rho \approx \frac{2w}{\sqrt{3}\,a}$$

The flat-to-flat distance of a cell is $\sqrt{3}\,a = 2w/\rho$.

**Gyroid.** The gyroid is a triply periodic minimal surface approximated by the implicit function below. The slicer traces the zero level set at each layer height $z$, with $k = 2\pi/\lambda$:

$$\sin(kx)\cos(ky) + \sin(ky)\cos(kz) + \sin(kz)\cos(kx) = 0$$

The constant $\kappa$ depends on how the surface's orientations are distributed. Under an isotropic-orientation approximation it is on the order of 2.4. [Inference: slicers calibrate the cell size to density numerically, so measure the constant for the implementation in use.] The sketch below measures it for the idealized surface.

```python
import numpy as np
from skimage import measure

def gyroid_length_density(lam=10.0, n=400, nz=16):
    k = 2 * np.pi / lam
    xs = np.linspace(0, lam, n + 1)                    # include endpoint: one full period
    X, Y = np.meshgrid(xs, xs, indexing="ij")
    dx = lam / n
    total = 0.0
    for z in np.linspace(0, lam, nz, endpoint=False):
        F = (np.sin(k*X)*np.cos(k*Y) + np.sin(k*Y)*np.cos(k*z)
             + np.sin(k*z)*np.cos(k*X))
        for c in measure.find_contours(F, 0.0):
            total += np.sum(np.hypot(*np.diff(c, axis=0).T)) * dx
    return total / nz / lam**2                         # path length per unit area; times lam gives kappa
```

**Example**

Nominal 20% density at $w = 0.45$ mm:

- Rectilinear: $s = 0.45/0.20 = 2.25$ mm
- Grid: $s = 0.90/0.20 = 4.50$ mm per direction
- Triangles: $p = 1.35/0.20 = 6.75$ mm per direction
- Honeycomb: flat-to-flat $= 2(0.45)/0.20 = 4.50$ mm, so $a = 2.60$ mm

**Output**

```text
Rectilinear 2.25 mm | Grid 4.50 mm | Triangles 6.75 mm | Honeycomb flat-to-flat 4.50 mm
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 240" width="680" height="240" role="img" aria-label="Four infill pattern geometries drawn at equal nominal density">
<title>Infill Pattern Geometries at Equal Nominal Density (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Infill Pattern Geometries at Equal Nominal Density (svg_diagram)</text>
<g transform="translate(20,40)">
<rect width="130" height="130" fill="url(#pL45)" />
<rect width="130" height="130" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="65" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Rectilinear</text>
<text x="65" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">spacing s = w/ρ</text>
</g>
<g transform="translate(180,40)">
<rect width="130" height="130" fill="url(#pG0)" />
<rect width="130" height="130" fill="url(#pG90)" />
<rect width="130" height="130" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="65" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Grid</text>
<text x="65" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">spacing 2w/ρ per direction</text>
</g>
<g transform="translate(340,40)">
<rect width="130" height="130" fill="url(#pT0)" />
<rect width="130" height="130" fill="url(#pT60)" />
<rect width="130" height="130" fill="url(#pT120)" />
<rect width="130" height="130" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="65" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Triangles</text>
<text x="65" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">spacing 3w/ρ per direction</text>
</g>
<g transform="translate(500,40)">
<rect width="130" height="130" fill="url(#pHex)" />
<rect width="130" height="130" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="65" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Honeycomb</text>
<text x="65" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">flat-to-flat 2w/ρ</text>
</g>
<text x="340" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Same nominal density: line spacing ratio 1 : 2 : 3 for rectilinear : grid : triangles</text>
</svg>

### Infill Pattern Families

Patterns are easiest to compare by how they vary from layer to layer.

| Family | Layer behavior | Examples | Consequence |
| --- | --- | --- | --- |
| 2.5D (extruded) | Identical layout every layer | Grid, triangles, honeycomb, stars | Vertical, planar walls stack into columns |
| Alternating line | Line angle rotates between layers | Rectilinear, zigzag, cross-hatch variants | Simple, fast, directional bias |
| 3D | Path shifts with $z$ | Gyroid, cubic, quarter cubic, octet, 3D honeycomb | Shorter effective buckling lengths, more uniform properties |
| Density-graded | Density varies in space | Adaptive cubic, support cubic, lightning, gradual infill | Material where it is needed |
| Space-filling curve | Single continuous curve | Concentric, Hilbert curve, Archimedean chords, octagram spiral | Mostly cosmetic, flexible parts, or uniform top-surface support |

#### Rectilinear (Lines, Zigzag)

Parallel lines whose angle alternates between layers. Zigzag variants join adjacent lines at the ends, producing a continuous path with fewer retractions.

- **Strengths:** Fastest to slice and print, minimal crossings (each layer crosses the previous at an angle, so crossings are layer-to-layer, not within a layer), robust for most materials.
- **Weaknesses:** Strongly directional within a layer. Lines run in one direction per layer, so in-plane stiffness depends on the load direction. Long straight lines can chatter or show ringing at high speeds.
- **Use:** General prototypes, draft prints, and parts where speed matters.

#### Grid

Two perpendicular line sets in every layer. In-plane stiffness is more uniform than for rectilinear, but every layer contains crossing points where the nozzle deposits material twice.

**Crossing over-deposition.** At crossings, the overlapping bead area is counted twice by the extrusion math but occupies the area only once. For a grid at nominal density $\rho$, the overlapped area fraction is $(w/s)^2$ with $s = 2w/\rho$, so the relative over-deposition is:

$$\frac{(w/s)^2}{\rho} = \frac{\rho}{4}$$

**Example**

At $\rho = 0.50$ and $w = 0.45$ mm, $s = 1.8$ mm, the overlap fraction is $(0.25)^2 = 0.0625$, which is 12.5% of the nominal material.

**Output**

```text
Grid crossing over-deposition at 50% nominal density: 12.5%
```

At low density the effect is small (5% at 20% density). At high density the extra material can cause bumps, nozzle drag, and vibration. [Unverified: the exact magnitude of the practical effect varies with slicer flow compensation and material.]

#### Triangles

Three line sets at 60°. Triangulated structures resist shear because loads are carried by axial force in the members rather than bending.

- **Strengths:** High in-plane stiffness and shear resistance, nearly isotropic in-plane.
- **Weaknesses:** Three-way crossings, many short segments, and slower printing. Because the layout repeats each layer, vertical planes stack and the walls are tall and thin.
- **Use:** Parts loaded in the XY plane where shear and torsion matter.

#### Honeycomb and 3D Honeycomb

Hexagonal cells. The honeycomb is a classic efficient core material for loads **along the cell axis**, and the 2D version repeats each layer, so the cell axis is the build direction.

- **Strengths:** High stiffness-to-weight under compression along $z$, no line crossings.
- **Weaknesses:** Many direction changes, so acceleration limits slow the print. At equal density, cells have larger open spans than a line pattern: the clear flat-to-flat opening is $2w/\rho - w$, which is 4.05 mm at 20% and $w = 0.45$ mm, compared with a 1.8 mm gap between lines of a rectilinear pattern. In-plane stiffness of a hexagonal cell is bending-dominated (see mechanics section).
- **3D honeycomb** variants vary the cell shape with $z$ to shorten the vertical walls. [Unverified: implementation and naming vary by slicer.]

#### Gyroid and Other TPMS Patterns

The gyroid is a continuous, smooth, non-self-intersecting minimal surface that divides space into two interpenetrating channels. In a layer, the slice is a set of wavy curves that change shape smoothly with height.

- **Strengths:** Near-isotropic behavior, no systematic crossings within a layer (curves meet only where the structure reconnects between layers), continuous curved paths that suit high speeds and flexible materials, good stiffness-to-weight, and open channels that let air or powder drain in non-FFF processes. [Inference: crossing behavior in a given slicer depends on its curve sampling.]
- **Weaknesses:** Heavier slicing computation, large G-code files from many short segments, and, at high densities, tightly packed curves can overextrude.
- **Related TPMS surfaces** (Schwarz diamond, Schwarz primitive) follow different implicit functions, but they are less commonly offered in slicers and are more common in lattice-design tools.

#### Cubic, Quarter Cubic, Tetrahedral and Octet

These are 3D strut lattices sliced into lines whose position changes with height. In the cubic family, the lattice is oriented so that struts are inclined and printable without support. The per-layer offset of an inclined strut at angle $\theta$ from vertical is:

$$\Delta = h\,\tan\theta$$

For the offset to stay well-supported by the layer below, $\Delta$ must stay within a fraction of the bead width, as is the case for 45° struts at typical layer heights ($\Delta = h = 0.2$ mm versus $w = 0.45$ mm).

- **Strengths:** Fairly uniform stiffness in three dimensions and fewer abrupt crossings than 2.5D grids. Octet-type lattices are among the stiffest for their weight because every member is loaded axially. [Inference: stiffness depends on how faithfully the slicer reproduces the idealized lattice.]
- **Weaknesses:** Path planning is more complex and the exact layouts differ between slicers even when the names match.

#### Adaptive Cubic

Adaptive cubic subdivides the cubic lattice with an octree: cells are small near the part surface and large deep in the core. Density therefore falls with distance from the walls, where material is mechanically most useful and where the top skin needs support.

The refinement level $k$ at a location roughly follows the distance $d$ to the surface relative to the base cell size $c_0$:

$$k \approx \max\!\big(0,\; \lfloor \log_2 (d_{\text{max}} / d) \rfloor\big)$$

so each halving of the distance to the surface doubles the lattice resolution. [Inference: this is a schematic of the octree behavior, not the exact rule of any slicer.]

#### Lightning

Lightning infill grows tree-like branches downward from the regions that need to support top skin and ends where the supported area ends. It adds almost nothing under regions with no skin above them.

- **Strengths:** Very low material use and short print time, with top surfaces still supported.
- **Weaknesses:** Little bulk strength. The structure supports the skin but does not carry compressive or bending load well, so it suits display and cosmetic parts rather than structural ones.
- Availability and tuning options depend on slicer version. [Unverified]

#### Concentric and Space-Filling Curves

Concentric infill follows the contour inward, producing even material distribution and a continuous path. Hilbert curve, Archimedean chords, and octagram spiral are single continuous paths used mainly for cosmetic top surfaces, uniform ironing-friendly surfaces, or flexible-material parts. They are generally poor choices for load-bearing cores.

### General Characteristics of Patterns

Use this table as a qualitative starting point. [Unverified: these are general tendencies, not guarantees, and depend on the slicer implementation, material, and machine.]

| Pattern | In-plane isotropy | Out-of-plane (z) behavior | Print speed tendency | Typical use |
| --- | --- | --- | --- | --- |
| Rectilinear / zigzag | Low | Moderate | Fastest | Drafts, general parts |
| Grid | Medium | Column-like | Fast, crossing bumps | General parts, low density |
| Triangles | High | Column-like | Medium | In-plane shear and torsion |
| Honeycomb | Medium | Column-like, strong in compression | Slower (many turns) | Compression along $z$ |
| Gyroid | High | Good, varies with $z$ | Medium, many short segments | Functional parts, flexible materials |
| Cubic / octet | High | Good | Medium | 3D loading |
| Adaptive cubic | High near surface | Good near surface | Fast to medium | Large parts, material savings |
| Lightning | Not load-bearing | Supports skin only | Fastest | Display and cosmetic parts |

### Mechanics: Density, Stiffness and Strength

**Scaling laws.** For cellular solids, effective modulus $E^*$ relative to the solid material modulus $E_s$ follows a power law in relative density:

$$\frac{E^*}{E_s} \propto \left(\frac{\rho^*}{\rho_s}\right)^n$$

- **Stretching-dominated** structures (triangulated, octet-type lattices) have $n \approx 1$: stiffness scales linearly with density.
- **Bending-dominated** structures have higher exponents. An open-cell foam has $n \approx 2$. A regular hexagonal honeycomb loaded **in plane** has $n \approx 3$ for thin walls, but loaded **along the cell axis** it behaves stretching-dominated with $n \approx 1$.

[Inference: these are idealized results for perfect cellular solids. FFF infill has imperfect bonding, voids, and anisotropy, so real exponents and absolute values will differ.]

**What the scaling implies.**

- Triangulated patterns gain stiffness efficiently with density in the plane. Honeycomb in-plane gains stiffness slowly at low density but quickly as density rises.
- Doubling the density of a bending-dominated pattern raises stiffness by much more than 2×, so low-density hexagonal infill can be very compliant in-plane.

**Wall buckling.** A thin cell wall of thickness $t$ and unsupported width $b$ buckles at a stress that scales approximately as:

$$\sigma_{cr} \propto E\left(\frac{t}{b}\right)^2$$

At fixed line width, $t = w$ and the density scales as $\rho \propto w/b$, so $\sigma_{cr} \propto E\,\rho^2$. Tall, vertical, extruded walls (2.5D patterns) have the full part height as unsupported length, whereas patterns that shift with $z$ shorten the effective buckling length. [Inference: simplified plate-buckling reasoning, not a design formula.]

**Practical consequences.**

- **Diminishing returns.** Beyond a moderate density, additional infill typically adds less stiffness per gram than adding walls or increasing wall thickness. [Unverified: widely observed in practice, magnitude is geometry- and load-dependent.]
- **Weak interfaces.** Strength across layers (along $z$) is typically lower than within layers regardless of pattern, so orientation and raster direction matter at least as much as density.
- **Specific stiffness.** The relevant comparison metric is stiffness per unit mass, $E/\rho$, not stiffness alone.
- **Load alignment.** Line-based patterns are strongest along the line direction. For a known load direction, the infill angle can be chosen so lines align with it.

### Density Strategy

#### Wall-First Rule

Walls sit far from the neutral axis in bending and torsion, so they carry most of the stress. A sound sequence is:

1. Choose wall count and top/bottom skin thickness.
2. Choose the pattern family.
3. Choose the lowest density that meets the support, strength, and fastening requirements.

#### Supporting the Top Skin

The first solid layer above sparse infill is, in effect, a bridge across the gaps. For a line-based pattern, the free gap between adjacent beads is:

$$g = s - w = w\,\frac{1-\rho}{\rho}$$

**Example**

For rectilinear infill with $w = 0.45$ mm:

| Density $\rho$ | Spacing $s$ (mm) | Free gap $g$ (mm) |
| --- | --- | --- |
| 5% | 9.00 | 8.55 |
| 10% | 4.50 | 4.05 |
| 15% | 3.00 | 2.55 |
| 20% | 2.25 | 1.80 |
| 30% | 1.50 | 1.05 |
| 50% | 0.90 | 0.45 |

Larger gaps and fewer top layers increase **pillowing**, where the skin sags or bulges between infill lines. A common heuristic is to keep gaps to a few millimeters with several top layers. [Unverified heuristic: the acceptable gap depends on material, cooling, speed, and top-layer count.] Other remedies include extra top layers, more cooling, a pattern with shorter unsupported spans, or a slicer's bridge-over-infill treatment.

#### Matching Density to Function

These ranges are starting points only. [Unverified: general practice, not tested limits.]

| Goal | Pattern suggestion | Density suggestion | Additional levers |
| --- | --- | --- | --- |
| Visual model, no load | Lightning, rectilinear | 0-10% | Enough top layers for the skin |
| General functional part | Gyroid, cubic, triangles | 15-25% | 3-4 walls |
| Compression along $z$ | Honeycomb, gyroid | 25-40% | More walls, solid regions at load points |
| Bending or torsion | Triangles, gyroid | 20-30% | Wall count and orientation dominate |
| Flexible material (TPU-type) | Gyroid, concentric | Lower, tuned for compliance | Slower speed, pattern controls feel |
| Thermal or acoustic insulation | Any low-density 3D pattern | 5-15% | Wall count controls conduction paths |
| Fastener or thread engagement | Local modifier | 100% locally | Extra perimeters around holes |

#### Variable and Graded Density

1. **Modifier regions.** Per-volume or per-height settings assign higher density or solid fill around screw bosses, hinges, and load points, and lower density elsewhere.
2. **Gradual infill.** Density increases stepwise toward the top, so deep layers are sparse while layers just under the skin are denser. A common form halves density for each step downward: $\rho_k = \rho_{\text{top}}/2^k$. [Unverified: behavior and parameter names vary by slicer.]
3. **Adaptive cubic and support cubic.** Octree refinement concentrates material near the surface or only where support is needed.
4. **Lightning.** Material is placed only under skin.
5. **Field-driven infill.** External tools can vary density from a simulated stress field and export graded lattices or modifier meshes. This is not standard in most slicers. [Inference]

#### Infill Layer Combining

Infill is hidden, so it can be printed in thicker layers than the walls. With a combining factor $m$, infill is extruded every $m$ layers at thickness $m\,h$. Time falls because fewer passes are needed, but each path now demands more flow:

$$v_{\max} = \frac{Q_{\max}}{w\,(m\,h)}$$

**Example**

For $w = 0.5$ mm, $h = 0.2$ mm, $m = 2$, and an assumed hotend limit $Q_{\max} = 12$ mm³/s (illustrative, varies with hotend and material):

- Cross-section: $0.5 \times 0.4 = 0.20$ mm²
- $v_{\max} = 12/0.20 = 60$ mm/s

**Output**

```text
Combined infill layer 0.40 mm: v_max = 60 mm/s
```

Check that the combined thickness stays within the nozzle's workable layer range, and that top skin can bridge the thicker lines.

#### Mass and Time Budgeting

Estimate before printing:

1. Compute the infill region area $A_r$ per layer or from the slicer's feature breakdown.
2. Use $L = \rho A_r / w$ for path length and $V = \rho A_r h$ for volume.
3. Combine with shell volume using $\rho_{\text{part}} = f_s + (1-f_s)\rho$.
4. Compare the estimate with the slicer's material report, then with a weighed print to calibrate flow and density definitions.

### Print Behavior: Flow, Acceleration and Crossings

**Flow limit.** Sparse infill is usually printed at the highest speeds, so it is the feature most likely to hit the hotend's volumetric limit:

$$v_{\max} = \frac{Q_{\max}}{w\,h}$$

For $w = 0.5$ mm and $h = 0.3$ mm, with an assumed $Q_{\max} = 12$ mm³/s, $v_{\max} = 12/0.15 = 80$ mm/s. Commanding more than this risks under-extrusion and weak infill.

**Acceleration penalty.** Patterns with many direction changes (honeycomb, small gyroid cells) rarely reach commanded speed. For a segment of length $L_s$ that reaches speed $v$ with acceleration $a$ and full stops at both ends, an upper-bound estimate of the time is:

$$t \approx \frac{L_s}{v} + \frac{v}{a}$$

**Example**

For $L_s = 5$ mm, $v = 80$ mm/s, $a = 2000$ mm/s²:

- Ideal time: $5/80 = 0.0625$ s
- Estimated time: $0.0625 + 0.04 = 0.1025$ s, about 64% longer

Firmware junction-deviation or jerk settings let motion carry through shallow corners without full stops, so real penalties are smaller for smooth curves such as gyroid than for sharp-cornered patterns. [Inference: depends on firmware planner settings.]

**Crossings and vibration.** Grid and triangle patterns cross previously deposited lines, which can cause nozzle strikes or ringing at high speed. Slowing infill, lowering density, or switching to a pattern with fewer crossings reduces the effect.

**Travel.** Infill involves many short travels between segments. Connected or zigzag lines, "avoid crossing perimeters," and retraction thresholds reduce stringing and print time.

### Pattern and Density Selection Workflow

```mermaid
flowchart TD
    A["Define function and load case"] --> B{"Load-bearing?"}
    B -- No --> C["Lightning or low-density rectilinear"]
    B -- Yes --> D{"Load direction known?"}
    D -- "Mainly along z" --> E["Honeycomb or gyroid"]
    D -- "In-plane, shear or torsion" --> F["Triangles or gyroid"]
    D -- "Mixed or unknown" --> G["Gyroid, cubic or octet"]
    C --> H["Set walls and skin first"]
    E --> H
    F --> H
    G --> H
    H --> I["Choose lowest density that meets strength and top-skin gap limit"]
    I --> J{"Local reinforcement needed?"}
    J -- Yes --> K["Add modifier regions or gradual infill"]
    J -- No --> L["Check flow limit and print time"]
    K --> L
    L --> M{"Within flow and time limits?"}
    M -- No --> N["Adjust speed, density or combine infill layers"]
    N --> L
    M -- Yes --> O["Slice, preview layers, print and verify by weighing or testing"]
```

### Other Processes

The concepts transfer, with adaptations.

- **Resin printing (MSLA/SLA/DLP):** parts are usually hollowed with a wall thickness and drain holes. Internal lattices are added as support structures or modeled geometry rather than toolpath infill.
- **Laser powder bed fusion:** internal lattices, including TPMS sheets such as gyroid, are typically designed in CAD or lattice software and imported as geometry. Hatch scan strategies (stripe or island patterns with layer-to-layer rotation) serve a different purpose, controlling residual stress.
- **Directed energy deposition and robotic extrusion:** contour-parallel and zigzag fills control heat accumulation as well as density.
- **Continuous fiber printing:** fiber paths act as an additional infill family, planned along load directions.

### Common Pitfalls

- **Using density to compensate for too few walls.** Adding infill is a poor substitute for adding walls in bending-loaded parts.
- **Sparse infill under thin top skin.** Large gaps with too few top layers cause pillowing and visible pattern through the surface.
- **High-density grid or triangles.** Crossing over-deposition causes bumps, nozzle drag, and rough surfaces. A 3D pattern or a lower density often works better.
- **High-density gyroid.** Tightly packed curves can overextrude and slow printing, and G-code size grows.
- **Flow-limited infill speed.** Commanding speeds above $Q_{\max}/(w h)$ leads to under-extrusion and weak cores.
- **Lightning in structural parts.** It supports the skin but offers little bulk strength.
- **Ignoring orientation.** Layer interfaces are weak regardless of pattern, and a 2.5D pattern's tall vertical walls may buckle under compression.
- **Infill showing through the walls** (ghosting): too few perimeters or too much infill overlap.
- **Changing layer height or line width without rechecking** combining factor, top-layer count, and infill gap.
- **Trusting nominal density.** Slicers define density differently, and quantization, overlap, and flow multipliers shift real material fractions. Weigh test prints to calibrate.

### Verification and Calibration

1. **Weigh a print** and compare it to the predicted mass from the slicer's material estimate.
2. **Inspect layer previews** for gaps, over-dense regions, and unsupported spans under the skin.
3. **Run a controlled comparison.** Print specimens that vary one factor (pattern, density, or wall count) and test them in the loading mode of interest. Compare stiffness and strength per unit mass.
4. **Cut a sample** or print a sectioned part to see the real internal structure.

Behavior differs between slicers, versions, firmware, materials, and machines, so confirm settings with test prints before committing to a production configuration.

**Conclusion**

Infill generation clips a pattern with a known path-length density to each layer's interior, and density is set by the line width and spacing through $\rho \approx w\,L/A_r$. Patterns differ in how isotropic they are, how they behave along $z$, how many crossings and direction changes they impose on the printer, and how stiffness scales with density. A sound strategy sets walls and skin first, then picks the pattern family from the load case, chooses the lowest density that keeps the top-skin gap and strength within limits, and grades or localizes density only where it pays off. Flow limits, acceleration, and measured mass and strength then validate the choice.

**Related Topics**

- Perimeter, skin, and wall-count strategy
- Variable-width extrusion and gap fill
- Bridge detection and bridge-over-infill handling
- Cellular solid mechanics and Gibson-Ashby scaling
- TPMS lattices and implicit-surface modeling
- Topology optimization and stress-field-driven infill
- Volumetric flow limits, pressure advance, and input shaping
- Anisotropy and build orientation in FFF parts
- Lattice design for powder bed fusion and resin printing
- Mechanical testing methods for printed specimens