## Slicing Fundamentals and Layer Height Selection


### Overview

**Slicing** converts a 3D geometric model into the ordered, layer-by-layer instructions an additive manufacturing machine executes. A slicer takes a tessellated mesh (STL, 3MF, OBJ), cuts it with a stack of parallel planes, turns each cross-section into closed 2D contours, fills those contours with toolpaths (perimeters, infill, skins, supports), and emits machine code (G-code for most FFF/FDM printers, vendor formats for resin and powder-bed machines).

**Layer height** is the thickness of each slice along the build axis (Z). It is the most influential slicing parameter because it affects:

- Surface quality (the staircase effect)
- Print time and number of layers
- Dimensional accuracy in Z
- Overhang capability
- Interlayer bonding
- Volumetric flow demands on the hotend

**Key Points**

- Slicing is a geometric operation (plane–mesh intersection) followed by a path-planning operation (offsetting and filling polygons).
- Layer height trades surface resolution against time and process robustness.
- Layer height must respect physical limits: nozzle diameter, Z-axis resolution, and hotend flow capacity.
- Adaptive (variable) layer height applies fine layers only where the geometry needs them.

### The Slicing Pipeline

```mermaid
flowchart LR
    A["CAD model"] --> B["Tessellation to mesh (STL / 3MF / OBJ)"]
    B --> C["Mesh repair and orientation"]
    C --> D["Layer stack generation"]
    D --> E["Plane-mesh intersection"]
    E --> F["Contour chaining and polygon clipping"]
    F --> G["Toolpath generation: perimeters, infill, skins, supports"]
    G --> H["G-code emission with extrusion math"]
    H --> I["Printer firmware"]
```

### Mesh Requirements

Slicers assume the input mesh defines a solid volume. Typical requirements:

- **Watertight (closed):** every edge is shared by exactly two triangles. Holes cause open contours.
- **Manifold:** no edges shared by more than two faces, and no vertices pinching two separate surfaces.
- **Consistent normals:** outward-facing, so the slicer can tell inside from outside.
- **Correct units:** STL carries no unit metadata, so slicers usually assume millimeters. A model exported in inches will appear 25.4× too small.
- **Adequate tessellation:** the chord error of curved surfaces should be small relative to the layer height. Otherwise facets, not layers, dominate the surface error. A common heuristic is a chord tolerance at or below the layer height.

Part orientation on the build plate fixes which surfaces are steep, which are nearly horizontal, and which need support. Orientation is therefore a precondition for layer height selection.

### Layer Stack Geometry

Let $H$ be the model height, $h_0$ the first layer thickness, and $h$ the nominal layer thickness. The top Z of layer $i$ is:

$$z_i = h_0 + (i-1)\,h,\quad i = 1,\dots,N$$

with the layer count:

$$N = 1 + \operatorname{round}\!\left(\frac{H - h_0}{h}\right)$$

Because the layer count is an integer, the printed height is $h_0 + (N-1)h$, which can differ from $H$ by up to $h/2$.

**Slice plane position.** Each layer is represented by one horizontal plane, and the choice of where that plane sits matters:

$$z_i^{\text{slice}} = z_i - \frac{t_i}{2}$$

where $t_i$ is the thickness of layer $i$. Sampling at mid-layer is common (the Slic3r/PrusaSlicer lineage does this) because it minimizes the average volumetric error. Other slicers expose this as an option. Cura, for example, has a "slicing tolerance" setting with middle, inclusive, and exclusive modes. [Unverified: exact defaults vary by slicer and version.]

**Example**

A 10.05 mm tall part is printed with $h_0 = 0.2$ mm and $h = 0.2$ mm.

- $(10.05 - 0.2)/0.2 = 49.25$, which rounds to 49 additional layers.
- Printed height: $0.2 + 49(0.2) = 10.0$ mm.
- Error in Z: $-0.05$ mm, within the $\pm h/2 = \pm 0.1$ mm bound.

**Output**

```text
Layers: 50    Top Z: 10.000 mm    Z error: -0.050 mm
```

### Plane–Mesh Intersection

For each slice plane at height $z$, every triangle either misses the plane or is cut by it along a line segment. A robust procedure:

1. **Classify vertices** as above or below the plane. Vertices exactly on the plane are treated consistently as "above" to avoid duplicated or missing segments (a degenerate-case rule).
2. **Intersect edges** that cross the plane by linear interpolation.
3. **Collect segments**, two points per cut triangle.
4. **Chain segments** into closed loops by matching endpoints, usually with a quantized hash.
5. **Classify loops** as outer boundaries or holes by signed area (counter-clockwise positive, clockwise negative) or by nesting depth.
6. **Resolve overlaps** with polygon clipping (union, difference) using a robust integer-coordinate library such as Clipper.

**Example**

```python
from collections import defaultdict
import numpy as np

def slice_triangle(tri, z):
    """tri: (3,3) array of vertices. Returns ((x1,y1),(x2,y2)) or None."""
    pts = []
    for i in range(3):
        a, b = tri[i], tri[(i + 1) % 3]
        a_above, b_above = a[2] >= z, b[2] >= z   # on-plane counts as "above"
        if a_above != b_above:
            t = (z - a[2]) / (b[2] - a[2])
            p = a + t * (b - a)
            pts.append((p[0], p[1]))
    return (pts[0], pts[1]) if len(pts) == 2 else None

def chain_segments(segments, ndigits=5):
    key = lambda p: (round(p[0], ndigits), round(p[1], ndigits))
    ends = defaultdict(list)
    for idx, (p, q) in enumerate(segments):
        ends[key(p)].append((idx, 0))
        ends[key(q)].append((idx, 1))
    used, loops = [False] * len(segments), []
    for s in range(len(segments)):
        if used[s]:
            continue
        used[s] = True
        loop = [segments[s][0], segments[s][1]]
        while key(loop[-1]) != key(loop[0]):
            nxt = next(((i, e) for i, e in ends[key(loop[-1])] if not used[i]), None)
            if nxt is None:
                break                      # open contour: gap or non-manifold mesh
            i, e = nxt
            used[i] = True
            loop.append(segments[i][1 - e])
        loops.append(loop)
    return loops

def signed_area(loop):
    return 0.5 * sum(x1 * y2 - x2 * y1
                     for (x1, y1), (x2, y2) in zip(loop, loop[1:] + loop[:1]))

def layer_tops(H, h0, h):
    n_extra = round((H - h0) / h)
    return [h0 + i * h for i in range(n_extra + 1)]
```

**Output**

An open loop (one that never returns to its start) signals a hole or non-manifold edge in the mesh. Slicers typically respond by auto-repairing the mesh or warning the user.

### What Each Layer Produces

After contours exist, the slicer derives features whose sizes depend on layer height:

- **Perimeters (walls):** inward offsets of the contour by multiples of the line width $w$.
- **Top and bottom skins:** solid layers where the region above or below is empty. The count is $n = \lceil t_{\text{skin}}/h \rceil$, so a 0.8 mm skin needs 4 layers at 0.2 mm but 8 layers at 0.1 mm.
- **Infill:** sparse fill of the interior region. Many slicers can print infill in thicker layers than the perimeters, as in the "infill layer thickness" option in Cura. This saves time without affecting the visible surface.
- **Support:** generated where overhang angles exceed a threshold. The vertical gap between support and part is normally set as a multiple of the layer height.
- **Adhesion features:** skirt, brim, or raft. The first layer is typically thicker and wider for bed adhesion.

### Extrusion Mathematics

For FFF, layer height directly sets the extruded cross-section and therefore the filament feed per move.

A commonly used cross-section model treats a bead as a rectangle with semicircular ends. Some slicers use the simpler rectangle $A = w\,h$.

$$A = h\,(w - h) + \frac{\pi h^2}{4}$$

The filament length required for a move of length $L$, with filament diameter $d_f$, is:

$$L_f = \frac{A\,L}{\pi d_f^2 / 4}$$

The volumetric flow rate at travel speed $v$, and the maximum speed allowed by the hotend's melt capacity $Q_{\max}$, are:

$$Q = A\,v \qquad\qquad v_{\max} = \frac{Q_{\max}}{A}$$

**Example**

A 0.4 mm nozzle with $w = 0.45$ mm and $h = 0.2$ mm, printing a 10 mm line with 1.75 mm filament:

- $A = 0.2(0.45 - 0.2) + \pi(0.2)^2/4 = 0.05 + 0.0314 = 0.0814$ mm²
- Filament cross-section: $\pi(1.75)^2/4 = 2.405$ mm²
- $L_f = 0.0814 \times 10 / 2.405 = 0.3385$ mm

If the hotend sustains roughly $Q_{\max} = 12$ mm³/s [typical for standard PLA setups; varies widely by hotend, material, and temperature]:

- At $h = 0.2$ mm: $v_{\max} = 12/0.0814 \approx 147$ mm/s
- At $h = 0.3$ mm: $A = 0.3(0.15) + \pi(0.09)/4 = 0.1157$ mm², so $v_{\max} \approx 104$ mm/s

**Output (G-code fragment, absolute extrusion, Marlin-style dialect)**

```gcode
M82                       ; absolute extrusion
; LAYER_CHANGE  Z:0.4  HEIGHT:0.2
G1 Z0.400 F600
G1 X50.000 Y50.000 F7800
G1 X60.000 Y50.000 E0.3385 F3600   ; 10 mm line at h=0.2, w=0.45
G1 X60.000 Y60.000 E0.6770         ; next 10 mm line
```

Comment conventions and Z-hop or retraction behavior differ by slicer and firmware.

### The Staircase Effect and Cusp Height

Layered manufacturing approximates sloped surfaces with steps. The maximum normal deviation between the printed step profile and the ideal surface is the **cusp height** $c$.

For a surface inclined at angle $\theta$ from the vertical build axis (vertical wall: $\theta = 0$; flat top: $\theta = 90°$), each step is $h$ tall and $h\tan\theta$ wide, so:

$$c = h\sin\theta = h\,|n_z|$$

where $n_z$ is the Z-component of the unit surface normal. The corner of each step lies at distance $c$ from the ideal surface.

**Consequences**

- Vertical walls ($|n_z| \approx 0$) show essentially no staircase regardless of $h$.
- Surfaces approaching horizontal ($|n_z| \to 1$) have cusp heights approaching $h$.
- Halving $h$ halves the cusp height at every inclination.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Staircase effect for thick and thin layers">
<title>Staircase Effect and Cusp Height (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Staircase Effect and Cusp Height (svg_diagram)</text>

<path d="M40,220 L40,180 L90,180 L90,140 L140,140 L140,100 L190,100 L190,60 L240,60 L240,220 Z" fill="#4a90d9" fill-opacity="0.25" stroke="#4a90d9" stroke-width="2" />
<line x1="40" y1="220" x2="240" y2="60" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="40" y1="180" x2="59.5" y2="204.4" stroke="#d94a4a" stroke-width="2.5" />
<text x="14" y="196" font-family="sans-serif" font-size="14" font-weight="bold" fill="#d94a4a">c</text>
<text x="140" y="248" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Thick layers: h = 0.30 mm</text>
<text x="140" y="266" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Larger cusp height</text>

<path d="M360,220 L360,200 L385,200 L385,180 L410,180 L410,160 L435,160 L435,140 L460,140 L460,120 L485,120 L485,100 L510,100 L510,80 L535,80 L535,60 L560,60 L560,220 Z" fill="#4a90d9" fill-opacity="0.25" stroke="#4a90d9" stroke-width="2" />
<line x1="360" y1="220" x2="560" y2="60" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="360" y1="200" x2="369.8" y2="212.2" stroke="#d94a4a" stroke-width="2.5" />
<text x="340" y="204" font-family="sans-serif" font-size="14" font-weight="bold" fill="#d94a4a">c</text>
<text x="460" y="248" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Thin layers: h = 0.10 mm</text>
<text x="460" y="266" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Smaller cusp height</text>

<line x1="190" y1="284" x2="220" y2="284" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="226" y="288" font-family="sans-serif" font-size="12" fill="currentColor">ideal surface</text>
<line x1="330" y1="284" x2="360" y2="284" stroke="#4a90d9" stroke-width="2" />
<text x="366" y="288" font-family="sans-serif" font-size="12" fill="currentColor">printed profile</text>
</svg>

**Example**

With $h = 0.2$ mm:

| Surface inclination from vertical | $|n_z|$ | Cusp height $c$ |

|---|---|---|

| 0° (vertical wall) | 0 | 0 mm |

| 30° | 0.50 | 0.100 mm |

| 45° | 0.707 | 0.141 mm |

| 80° | 0.985 | 0.197 mm |

At $h = 0.1$ mm every value is halved, giving $c \approx 0.071$ mm at 45°.

### Layer Height Constraints

**Nozzle diameter ($d_n$).** A widely used rule of thumb keeps layer height between roughly 25% and 75–80% of the nozzle diameter.

- Too thin: the bead is squeezed against the previous layer. This raises back-pressure and under-extrusion risk and amplifies Z-axis imperfections.
- Too thick: the bead is not pressed sufficiently into the layer below, reducing bonding and surface quality.

**Z-axis resolution.** For a stepper-driven leadscrew, the full-step distance is:

$$h_{fs} = \frac{P}{S}$$

where $P$ is the lead (mm per revolution) and $S$ the number of full steps per revolution. A leadscrew of 8 mm lead with a 200-step motor gives $h_{fs} = 0.04$ mm, so layer heights of 0.04, 0.08, 0.12, 0.16, 0.20, 0.24, 0.28 mm are integer multiples of a full step. Choosing these is a traditional way to avoid microstepping-related Z inconsistencies. Microstepping, finer pitch screws, and modern drivers reduce but do not always eliminate the benefit. [Inference: the practical effect depends on the machine's mechanics and firmware.]

**Hotend flow.** As shown above, thicker layers require more flow per unit of travel, so $v_{\max}$ falls as $h$ rises.

**Feature size.** Features thinner than one layer, or those that fall between slice planes, can be lost or distorted. Fine vertical details such as embossed text benefit from layer heights at least 2–3× smaller than the feature height.

**Mesh and printer limits.** Layer heights far below the mesh chord error provide no visible benefit. Very thin layers also increase the total number of Z moves and cooling pauses.

### Layer Height Versus Print Time

If a part's total extruded path length per layer is roughly constant and the printer is speed-limited (small features, acceleration-bound motion), then:

$$t \propto N \propto \frac{1}{h}$$

If the printer is instead flow-limited (large, simple geometry printed at $v_{\max} = Q_{\max}/A$), the total time approaches:

$$t \approx \frac{V}{Q_{\max}}$$

where $V$ is the total extruded volume. In that regime layer height has comparatively little effect on time, because thicker layers need fewer passes but each pass must run slower.

**Example**

A 30 mm tall part, 1200 mm of extrusion path per layer, 60 mm/s effective speed, so 20 s per layer (overheads such as travel, retraction, and layer-time cooling ignored):

| Layer height | Layers | Estimated time |
| --- | --- | --- |
| 0.10 mm | 300 | ≈ 100 min |
| 0.20 mm | 150 | ≈ 50 min |
| 0.30 mm | 100 | ≈ 33 min |

At $h = 0.3$ mm and $w = 0.45$ mm, the demand is $0.1157 \times 60 \approx 6.9$ mm³/s, within the assumed 12 mm³/s limit. Real prints will deviate because of acceleration, travel moves, and minimum layer time for cooling.

### Overhangs and Layer Height

Each layer in an overhang shifts outward by $\Delta = h\tan\theta$ relative to the layer below. For the new bead to remain adequately supported, a rule of thumb requires the offset to stay within a fraction $\kappa$ of the bead width:

$$h\tan\theta \le \kappa\,w \quad\Rightarrow\quad \theta_{\max} = \arctan\!\left(\frac{\kappa w}{h}\right)$$

[Inference: this is a geometric rule of thumb with $\kappa \approx 0.5$. Real limits also depend on cooling, material, and speed.]

**Example**

With $w = 0.45$ mm and $\kappa = 0.5$:

- $h = 0.20$ mm: $\theta_{\max} = \arctan(1.125) \approx 48°$
- $h = 0.10$ mm: $\theta_{\max} = \arctan(2.25) \approx 66°$

Thinner layers therefore tolerate steeper overhangs.

### Interlayer Bonding and Strength

Layer height affects the thermal history and contact geometry of each interface, and so the strength along Z.

- Thicker layers carry more heat and give a larger bead cross-section per interface. Thinner layers add more interfaces per unit height and cool faster.
- Published studies report mixed results because of differences in material, temperature, cooling, and test method. [Unverified: no universal "thicker is stronger" or "thinner is stronger" rule should be assumed.]
- Z-direction (interlayer) strength is typically lower than in-plane strength regardless of layer height, so orientation matters more than layer height for load-bearing parts.

### First Layer Height

The first layer is usually configured separately from the remaining layers:

- Typical value: 0.2–0.3 mm for a 0.4 mm nozzle. [Machine-dependent.]
- Benefits: tolerance to small bed-leveling errors, stronger bed adhesion through squish, and fewer small-gap failures.
- It is usually printed slower and with a wider line width than the layers above it.
- The first layer thickness $h_0$ shifts every $z_i$ in the layer stack, so it affects the final height rounding.

### Typical Layer Height Ranges

| Process | Typical layer thickness | Notes |
| --- | --- | --- |
| FFF/FDM (0.4 mm nozzle) | 0.08–0.32 mm | About 20–80% of nozzle diameter |
| Resin MSLA/SLA/DLP | 0.025–0.1 mm | Constrained by cure depth and peel forces |
| Polymer powder bed (SLS) | ≈ 0.1–0.12 mm | Often fixed by machine and material |
| Metal laser powder bed fusion | ≈ 0.02–0.06 mm | Depends on powder size distribution |

These are indicative ranges. Always consult the machine and material documentation.

**FFF layer height guide (0.4 mm nozzle)**

| Layer height | % of nozzle | Typical use |
| --- | --- | --- |
| 0.08 mm | 20% | Miniatures, fine text, smooth curves; slow |
| 0.12 mm | 30% | High-detail display parts |
| 0.16 mm | 40% | Good quality with moderate time |
| 0.20 mm | 50% | General-purpose default |
| 0.28 mm | 70% | Draft and functional parts |
| 0.32 mm | 80% | Fast prototypes; visible layer lines |

**Resin printing note.** Layer thickness must be smaller than the cure depth so each layer bonds to the one below. The Jacobs working curve models cure depth as:

$$C_d = D_p \ln\!\left(\frac{E}{E_c}\right)$$

where $D_p$ is the resin's penetration depth, $E$ the exposure energy per area, and $E_c$ the critical exposure. Exposure settings are normally tuned so that $C_d$ exceeds the layer thickness by a safety margin.

### Variable (Adaptive) Layer Height

Adaptive slicing varies $h$ along Z so that the cusp height stays below a tolerance $c_{\max}$:

$$h(z) = \operatorname{clamp}\!\left(\frac{c_{\max}}{\max |n_z|},\; h_{\min},\; h_{\max}\right)$$

where the maximum is taken over the non-horizontal facets near height $z$. Regions with steep walls use thick layers, while curved or shallow-angled regions use fine layers.

**Example**

```python
import numpy as np

def adaptive_layers(zmin, zmax, nz, H, h0=0.2,
                    h_min=0.08, h_max=0.28, c_max=0.05):
    """Per-facet arrays zmin, zmax, nz. Returns a list of layer thicknesses."""
    nz = np.abs(nz)
    steep = nz < 0.999            # flat faces are handled by snapping layers to their Z
    heights, z = [h0], h0
    while z < H - 1e-9:
        window = steep & (zmax >= z) & (zmin <= z + h_max)
        s = nz[window].max() if window.any() else 0.0
        h = h_max if s < 1e-6 else float(np.clip(c_max / s, h_min, h_max))
        heights.append(h)
        z += h
    return heights
```

**Output**

With $c_{\max} = 0.05$ mm, $h_{\min} = 0.08$ mm, $h_{\max} = 0.28$ mm:

| Local surface | $|n_z|$ | Chosen $h$ |

|---|---|---|

| Vertical wall | ≈ 0 | 0.28 mm |

| Steep curve | 0.25 | 0.20 mm |

| 30° from vertical | 0.50 | 0.10 mm |

| Shallow dome top | 0.90 | 0.08 mm (clamped) |

Practical slicers add further steps this sketch omits:

- Smoothing so adjacent layers do not change thickness abruptly
- Snapping layer boundaries to flat horizontal faces
- Handling the final layer so no tiny remainder layer is created
- Manual painting or brush tools, as in PrusaSlicer's variable layer height tool and the adaptive layers options in Cura and OrcaSlicer

Note that variable layer height changes the extrusion cross-section per layer, so the slicer must recompute flow, speed limits, and cooling for each layer.

### Selecting a Layer Height

```mermaid
flowchart TD
    A["Define part requirements"] --> B{"Fine detail or smooth curved surfaces?"}
    B -- Yes --> C["Choose 25-40% of nozzle diameter"]
    B -- No --> D{"Functional or draft part?"}
    D -- "Draft or speed priority" --> E["Choose 60-75% of nozzle diameter"]
    D -- Functional --> F["Choose about 40-60% of nozzle diameter"]
    C --> G["Snap to a Z full-step multiple"]
    E --> G
    F --> G
    G --> H["Check flow limit: v_max = Q_max / A"]
    H --> I{"Overhangs and steep features acceptable?"}
    I -- No --> J["Reduce layer height or enable adaptive layers"]
    J --> G
    I -- Yes --> K["Slice, preview layers, and verify"]
```

**Worked procedure**

1. Fix orientation to place critical surfaces on vertical walls or minimize near-horizontal curved surfaces.
2. Pick a cusp tolerance $c_{\max}$ for the most visible surface, for example 0.05 mm.
3. Compute the layer height required: $h \le c_{\max}/|n_z|$ for the worst-case slope.
4. Clamp to nozzle limits (for a 0.4 mm nozzle, 0.08–0.32 mm).
5. Snap to a Z full-step multiple.
6. Verify the flow limit: $A\,v \le Q_{\max}$.
7. Confirm top and bottom skin thickness: $n = \lceil t_{\text{skin}}/h \rceil$.
8. Check overhang angle: $\theta_{\max} = \arctan(\kappa w/h)$.
9. Preview the sliced layers and inspect thin walls, overhangs, and top surfaces.

### Common Pitfalls

- **Open contours** from non-manifold or gapped meshes lead to missing walls or infill.
- **Features smaller than the layer height** vanish or become distorted.
- **Height rounding:** a part whose height is not an integer number of layers prints up to $h/2$ short or tall.
- **Layer height too close to the nozzle diameter** weakens bonding.
- **Extremely thin layers** raise the risk of under-extrusion, clogging, and visible Z artifacts.
- **Ignoring flow limits** at thick layers leads to under-extrusion and weak walls when the slicer's speed exceeds what the hotend can melt.
- **Skin thickness left in layer counts** after changing layer height leaves top surfaces too thin.
- **Over-tessellated or under-tessellated meshes:** coarse facets produce faceted curves regardless of layer height, while excessive facets only slow slicing.

**Conclusion**

Slicing reduces a 3D solid to a stack of 2D problems, and layer height defines how coarsely that stack samples the geometry. The staircase error scales with $h\,|n_z|$, print time scales roughly with $1/h$ when speed-limited, and physical constraints (nozzle diameter, Z resolution, hotend flow) bound the usable range. Good selection starts from part requirements and orientation, applies the cusp tolerance, and verifies the result against flow, overhang, and skin constraints, with adaptive layer height as the tool for parts that mix steep and shallow regions.

**Related Topics**

- Line width, flow multiplier, and extrusion calibration
- Perimeter ordering, seam placement, and gap fill
- Infill patterns, density, and infill layer combining
- Support generation, support interface gaps, and tree supports
- Adaptive slicing algorithms and cusp-height optimization
- Non-planar and conical slicing
- Resin cure depth, exposure calibration, and peel forces
- G-code dialects, firmware features, and pressure/linear advance
- Mesh repair, tessellation tolerance, and 3MF versus STL