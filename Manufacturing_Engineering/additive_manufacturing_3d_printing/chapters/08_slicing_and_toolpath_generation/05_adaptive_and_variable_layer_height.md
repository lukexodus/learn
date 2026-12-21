## Adaptive and Variable Layer Height

Layer height (layer thickness) is the vertical distance $t$ between consecutive build planes in a layer-based additive process. A **uniform** stack uses one $t$ for the whole part. **Variable layer height** lets $t$ change along the build axis, so $t = t(z)$. **Adaptive layer height** (adaptive slicing) is the automatic version: the slicer chooses $t(z)$ from the part geometry, process limits, and a user-set quality target. Its goal is to spend thin layers only where geometry needs them (curved or shallow-sloped surfaces, fine features) and thick layers where it does not (vertical walls, internal bulk), which shortens print time without a matching loss in surface fidelity.

### Core Concepts

| Term | Meaning |
| --- | --- |
| Uniform layer height | One constant $t$ for every layer after the first layer |
| Variable layer height | Any stack where $t$ differs between layers, whether set by a person or an algorithm |
| Height-range (Z-range) modifier | The user assigns a $t$ (and often other settings) to a Z interval |
| Manual layer-height painting/profile | The user edits a curve of $t$ versus $z$ in a slicer tool |
| Adaptive slicing | An algorithm derives $t(z)$ from a geometric error criterion, usually cusp height |
| Local adaptive slicing | Thickness is adapted per feature or per region, not only per layer |
| Non-planar slicing | Layers are curved surfaces instead of planes; related, but a separate topic |

**Key Points**

- Staircase error (stair-stepping) appears on surfaces that are neither vertical nor exactly horizontal. It is worst on shallow slopes (surface normal close to the build axis).
- Thin layers reduce staircase error but increase layer count and overhead.
- The usable range $[t_{min}, t_{max}]$ is bounded by nozzle or process physics, the Z-axis mechanics, and extrusion flow capacity.
- Adaptive algorithms map a quality target (for example, a maximum cusp height $c_{max}$) to a thickness profile, then regularize it (clamp, smooth, quantize, snap to features).
- Gains depend on geometry: nearly prismatic parts gain little, while organic, domed, or sculpted parts gain the most.

### Stair-Stepping Geometry

Slicing replaces a smooth surface with a stack of constant-section slabs. For a layer of thickness $t$ on a surface whose unit outward normal is $\mathbf{n}$, let $\alpha$ be the angle between $\mathbf{n}$ and the build direction $+z$. Modeling each layer as a rectangular slab, the largest perpendicular deviation between the staircase and the true surface is the **cusp height**:

$$c = t\,|\cos\alpha| = t\,|n_z|$$

Derivation: for a surface tangent inclined $\theta$ from vertical, each layer produces a right triangle with vertical leg $t$ and horizontal leg $t\tan\theta$. The perpendicular distance from the right-angle corner to the hypotenuse is $t\sin\theta$. Since $\sin\theta = |n_z|$, this gives the formula above.

Solving for the largest thickness that keeps the cusp within tolerance $c_{max}$:

$$t_{req} = \frac{c_{max}}{|n_z|}$$

**Cusp height for a 0.2 mm layer, and the thickness required for $c_{max}=0.05$ mm**

| Angle $\alpha$ between normal and Z | $\lvert n_z\rvert$ | Cusp at $t=0.2$ mm | Required $t$ for $c_{max}=0.05$ mm |
| --- | --- | --- | --- |
| 0° (top-facing, near flat) | 1.000 | 0.200 mm | 0.050 mm |
| 30° | 0.866 | 0.173 mm | 0.058 mm |
| 45° | 0.707 | 0.141 mm | 0.071 mm |
| 60° | 0.500 | 0.100 mm | 0.100 mm |
| 75° | 0.259 | 0.052 mm | 0.193 mm |
| 80° | 0.174 | 0.035 mm | 0.288 mm |
| 90° (vertical wall) | 0.000 | 0.000 mm | unbounded (clamp to $t_{max}$) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 440" width="700" height="440" role="img" aria-labelledby="dome-title">
<title id="dome-title">Adaptive Layer Stack on a Dome Profile (svg_diagram)</title>
<text x="20" y="28" font-size="16" font-weight="bold" fill="currentColor">Adaptive Layer Stack on a Dome Profile (svg_diagram)</text>
<path d="M80,380 L320,380 L320,320 A240,240 0 0 0 80,80 Z" fill="#6ea8fe" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<g clip-path="url(#part)" stroke="currentColor" stroke-width="1" opacity="0.75">
<line x1="80" y1="360" x2="320" y2="360" />
<line x1="80" y1="340" x2="320" y2="340" />
<line x1="80" y1="320" x2="320" y2="320" />
<line x1="80" y1="300" x2="320" y2="300" />
<line x1="80" y1="280" x2="320" y2="280" />
<line x1="80" y1="260" x2="320" y2="260" />
<line x1="80" y1="240" x2="320" y2="240" />
<line x1="80" y1="222" x2="320" y2="222" />
<line x1="80" y1="207.3" x2="320" y2="207.3" />
<line x1="80" y1="194.5" x2="320" y2="194.5" />
<line x1="80" y1="183" x2="320" y2="183" />
<line x1="80" y1="172.5" x2="320" y2="172.5" />
<line x1="80" y1="162.7" x2="320" y2="162.7" />
<line x1="80" y1="153.6" x2="320" y2="153.6" />
<line x1="80" y1="144.9" x2="320" y2="144.9" />
<line x1="80" y1="136.7" x2="320" y2="136.7" />
<line x1="80" y1="128.8" x2="320" y2="128.8" />
<line x1="80" y1="121.3" x2="320" y2="121.3" />
<line x1="80" y1="114" x2="320" y2="114" />
<line x1="80" y1="107" x2="320" y2="107" />
<line x1="80" y1="100.2" x2="320" y2="100.2" />
<line x1="80" y1="93.7" x2="320" y2="93.7" />
<line x1="80" y1="87.3" x2="320" y2="87.3" />
<line x1="80" y1="81.1" x2="320" y2="81.1" />
</g>
<line x1="80" y1="60" x2="80" y2="400" stroke="currentColor" stroke-width="1" stroke-dasharray="6 4" />
<line x1="48" y1="380" x2="48" y2="84" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="30" y="240" font-size="12" fill="currentColor" transform="rotate(-90 30 240)" text-anchor="middle">Z (build direction)</text>
<line x1="324" y1="350" x2="352" y2="350" stroke="currentColor" stroke-width="1" />
<text x="358" y="354" font-size="13" fill="currentColor">Vertical wall: n_z ≈ 0, so t = t_max</text>
<line x1="312" y1="250" x2="352" y2="250" stroke="currentColor" stroke-width="1" />
<text x="358" y="254" font-size="13" fill="currentColor">Steep flank: t = c_max / n_z (moderate)</text>
<line x1="234" y1="130" x2="352" y2="130" stroke="currentColor" stroke-width="1" />
<text x="358" y="134" font-size="13" fill="currentColor">Shallow crown: n_z → 1, so t → t_min</text>
<text x="20" y="425" font-size="12" fill="currentColor">Horizontal lines are layer boundaries; they densify where the surface normal approaches the build axis.</text>
</svg>

**Surface roughness estimate.** The staircase deviation from the nominal surface forms a sawtooth between $0$ and $c$. For an idealized triangular profile, the arithmetic mean roughness is

$$R_a \approx \frac{c}{4}$$

[Inference] This is an idealized geometric estimate. Real FDM roughness also depends on bead shape, flow, cooling, and measurement method, and it often deviates from this value.

**Model limitations**

- Extruded beads have rounded edges, so the real stair profile is smoother than a rectangular slab. The rectangular model is conservative for FDM and closer to the truth for projection-based processes (SLA/DLP), where layers are cured flat.
- A truly horizontal facet has $|n_z| = 1$, so the formula demands $t = c_{max}$. In practice the better strategy is to make a layer boundary coincide with the flat face's Z (see Forced Planes below), which removes its stair error entirely.
- Facet normals of a coarsely tessellated mesh are quantized estimates of the true surface normal. Normal-based methods inherit the mesh's chord error.

### Process Constraints on the Layer Height Range

#### Nozzle and Bead Geometry

For material extrusion, a common rule of thumb places usable layer height between roughly 25% and 75–80% of the nozzle diameter (for a 0.4 mm nozzle, about 0.10–0.30 mm). Below the lower bound, extrusion pressure and over-squish problems appear. Above the upper bound, the bead no longer bonds well to the layer below. These are heuristics, and the real limits depend on the hotend, material, and machine.

A widely used bead cross-section model is a rectangle with semicircular ends (a stadium shape). With extrusion width $w$ and layer height $h$:

$$A = h\left(w - h\left(1 - \frac{\pi}{4}\right)\right)$$

Filament feed per unit path length, with filament diameter $d_f$:

$$\frac{E}{L} = \frac{A}{\pi d_f^2/4}$$

Volumetric flow at print speed $v$:

$$Q = A\,v$$

**Example** (0.4 mm nozzle, $w = 0.45$ mm, $d_f = 1.75$ mm, $v = 60$ mm/s)

| Layer height $h$ | $A$ (mm²) | $E/L$ (mm filament per mm path) | $Q$ at 60 mm/s | $v$ at $Q_{max}=11$ mm³/s |
| --- | --- | --- | --- | --- |
| 0.28 mm | 0.1092 | 0.0454 | 6.55 mm³/s | about 101 mm/s |
| 0.12 mm | 0.0509 | 0.0212 | 3.05 mm³/s | about 216 mm/s |

The $Q_{max}$ of 11 mm³/s is an illustrative hotend limit. Real hotends vary widely by heater power, melt-zone length, filament, and temperature. Thin layers rarely become flow-limited. They become limited by machine acceleration, cooling, and minimum layer time instead.

#### Z-Axis Quantization

Z positions are realized by stepper motors driving a lead screw or belt. The smallest distance per full step is

$$\Delta z_{step} = \frac{\text{lead}}{360^\circ / \text{step angle}}$$

For a lead screw with an 8 mm lead and a 1.8° motor (200 full steps per revolution), $\Delta z_{step} = 8/200 = 0.04$ mm. Layer heights that are multiples of this value (0.04, 0.08, 0.12, 0.16, 0.20, 0.24, 0.28 mm) avoid fractional full-step positions. Community guidance favors such "magic number" layer heights to reduce Z-banding on lead-screw machines. [Unverified] How much microstepping, firmware, or motor-driver behavior makes non-multiples visible differs between machines, so test on your own hardware. Adaptive slicers that output arbitrary $t$ values can introduce banding on machines where this matters, so quantizing the profile to $\Delta z_{step}$ multiples is a sensible regularization step.

#### Overhang Offset Constraint

On a downward-facing surface whose tangent is inclined $\beta$ from vertical, each layer is displaced horizontally by

$$\delta = t\tan\beta$$

If a layer needs at least a fraction of its width supported by the layer below (the 50% overlap rule of thumb gives $\delta_{max} \approx w/2$), then thinner layers allow steeper overhangs:

| Layer height $t$ | Max overhang angle $\beta_{max}=\arctan(\delta_{max}/t)$, $\delta_{max}=0.225$ mm |
| --- | --- |
| 0.28 mm | about 38.8° |
| 0.20 mm | about 48.4° |
| 0.12 mm | about 61.9° |
| 0.06 mm | about 75.1° |

[Inference] This is a geometric heuristic that ignores cooling, flow, and material. Real overhang limits are usually lower and are tuned empirically. Even so, it explains why an overhang-aware adaptive profile reduces thickness near sloped undersides.

### Algorithms

#### Facet-Normal Cusp-Height Adaptive Slicing

The classical approach (representative literature includes Dolenc and Mäkelä, 1994; Suh and Wozny, 1994; Sabourin, Houser and Bøhn, 1996; Tyberg and Bøhn, 1998 — verify bibliographic details before citing) works on a triangle mesh.

1. For every facet $f$, compute the unit normal and take $|n_z^{(f)}|$. Compute the facet's $[z_{min}, z_{max}]$ extent.
2. For each $z$, define the set $F(z)$ of facets crossing that height.
3. Build the error envelope: $\nu(z) = \max_{f \in F(z)} |n_z^{(f)}|$.
4. Compute the required thickness: $t_{req}(z) = c_{max} / \nu(z)$, taking $t_{req} = t_{max}$ where $\nu \approx 0$.
5. Clamp: $t(z) = \operatorname{clip}\big(t_{req}(z),\, t_{min},\, t_{max}\big)$.
6. Construct the stack with look-ahead: a layer from $z_k$ with thickness $t$ spans $[z_k, z_k + t]$, so $t$ must not exceed the minimum of $t(z)$ over that whole span:

$$t_k = \min_{z \in [z_k,\, z_k + t_k]} t(z), \qquad z_{k+1} = z_k + t_k$$

Without look-ahead, a layer that starts on a vertical wall and ends inside a dome would exceed the tolerance.

The total layer count for a continuous profile is

$$N = \int_0^H \frac{dz}{t(z)}$$

#### Lipschitz Smoothing

A raw $t_{req}(z)$ can jump sharply, for example between a vertical wall and a shallow dome. Large jumps in layer height produce visible banding and make cooling and pressure behavior uneven. Smoothing enforces a bounded slope:

$$\left|\frac{dt}{dz}\right| \le s$$

Because a smoothed profile must never exceed the required thickness anywhere (otherwise tolerance is violated), use a **lower-envelope** (min-based) smoothing pass, not an averaging filter. A forward pass then a backward pass over the discretized profile gives the tightest Lipschitz-bounded function below $t_{req}$:

$$t_i \leftarrow \min(t_i,\, t_{i-1} + s\,\Delta z), \qquad t_i \leftarrow \min(t_i,\, t_{i+1} + s\,\Delta z)$$

Slicers that expose a "smooth" operation on a manually painted profile typically use averaging or radius-based blending, which trades strict tolerance guarantees for visual uniformity. [Unverified] The exact kernel varies by slicer and version.

#### Forced Planes (Feature Snapping)

Some Z levels should be hit exactly:

- the top of the part (the final layer should land on $H$),
- horizontal faces such as flat tops, step shoulders, and ledges,
- the base of a height-range modifier,
- the boundary where support interface or a pause/filament-change command must occur.

Let $z_f$ be the next forced plane and $g = z_f - z_k$ the remaining gap. A gap-closing rule:

1. If $t_{min} \le g \le t_{max}$, use a single layer of thickness $g$.
2. If $g > t_{max}$, split into $n = \lceil g / t_{max} \rceil$ equal layers of thickness $g/n$.
3. If $g < t_{min}$, absorb the remainder into the previous layer (if that stays within $t_{max}$) or distribute it across the last few layers.

Snapping and Z-step quantization compete: a forced plane at an arbitrary Z cannot always be a multiple of $\Delta z_{step}$. Decide which constraint has priority and document it.

#### Dynamic Programming for an Optimal Stack

If the goal is the fewest layers subject to a hard cusp tolerance, discretize $z$ on a fine grid $z_j = j\,\Delta$ and treat each layer as an edge from grid node $i$ to node $j$ with thickness $(j - i)\Delta \in [t_{min}, t_{max}]$. The edge error is

$$e(i,j) = (j - i)\Delta \cdot \max_{i \le m < j} \nu_m$$

The layer-count recurrence is

$$f(j) = \min_{\substack{i < j \\ e(i,j) \le c_{max}}} \big( f(i) + 1 \big), \qquad f(0) = 0$$

This is a shortest path on a directed acyclic graph. With a sparse-table or sliding-window maximum for $\nu$, it runs in about $O(M K)$ for $M$ grid nodes and $K$ allowed thickness values. The cost can be generalized from "1 per layer" to an estimated time per layer, a smoothness penalty, or a penalty for non-quantized thicknesses.

#### Contour-Based and Curvature-Based Alternatives

| Method | Error measure | Strength | Weakness |
| --- | --- | --- | --- |
| Facet-normal cusp height | $t\,\lvert n_z\rvert$ | Fast, simple, mesh-only | Sensitive to tessellation; ignores in-layer geometry |
| Contour offset / Hausdorff | Distance between consecutive slice contours | Directly measures stair width | Needs repeated slicing; costlier |
| Volumetric / area deviation | $\lvert A(z)\,\triangle\,A(z+t)\rvert$ or staircase volume | Robust to tessellation | Needs a choice of how to normalize across part size |
| Curvature-based | Local principal curvature and slope | Good for freeform surfaces | Needs curvature estimation on meshes |
| Feature-based / region-based | User-defined or recognized features | Predictable, controllable | Not fully automatic |
| Hybrid constraint set | Cusp + overhang + feature + flow limits | Closest to real process needs | More parameters to tune |

#### Overhang-Aware Extension

For downward-facing facets, add the overhang offset constraint $\delta = t\,\lvert n_z\rvert / \sqrt{1 - n_z^2} \le \delta_{max}$, giving

$$t_{req}^{ovh} = \delta_{max}\,\frac{\sqrt{1 - n_z^2}}{|n_z|}$$

and use $t_{req} = \min(t_{req}^{cusp},\, t_{req}^{ovh})$ on those facets. Facets approaching a flat underside ($n_z \to -1$) drive $t_{req}^{ovh}$ toward zero, so those regions are normally handled by supports or bridging logic instead of ever-thinner layers.

### Worked Example: Dome

**Example**

A part is a hemispherical dome of radius $R = 30$ mm. Take $c_{max} = 0.06$ mm, $t_{min} = 0.06$ mm, $t_{max} = 0.28$ mm. On a sphere the unit normal at height $z$ above the equator is $n_z = z/R$, so

$$t_{req}(z) = \frac{c_{max}}{z/R} = \frac{c_{max}R}{z} = \frac{1.8}{z}$$

This hits $t_{max}$ at $z = 1.8/0.28 \approx 6.43$ mm and falls to $t_{min} = 0.06$ mm at the pole ($z = 30$ mm), so it is never clamped from below. Layer count by integration:

$$N = \frac{6.43}{0.28} + \int_{6.43}^{30} \frac{z}{1.8}\,dz \approx 22.96 + \frac{30^2 - 6.43^2}{3.6} \approx 22.96 + 238.5 \approx 261$$

| Strategy | Layers | Maximum cusp |
| --- | --- | --- |
| Uniform $t = 0.28$ mm | about 107 | 0.28 mm (at the pole) |
| Uniform $t = 0.06$ mm | 500 | 0.06 mm (at the pole) |
| Adaptive, $c_{max} = 0.06$ mm | about 261 | 0.06 mm everywhere |

The adaptive stack meets the same worst-case tolerance as the uniform 0.06 mm stack with about 48% fewer layers. The slope of the profile, $|dt/dz| = 1.8/z^2$, is at most about 0.044 at $z = 6.43$ mm, so Lipschitz smoothing with a typical bound barely changes it.

[Inference] This is an idealized estimate. It ignores the first layer, forced planes, Z-step quantization, and per-layer overhead. It also assumes the cusp model describes the real surface error.

### Reference Implementation

**Example**

The following Python (NumPy only) implements the facet-normal pipeline for a triangle mesh given as `vertices` (N×3) and `faces` (M×3 integer indices). It is a teaching implementation and is not optimized.

```python
import numpy as np

def facet_data(vertices, faces):
    v0, v1, v2 = (vertices[faces[:, i]] for i in range(3))
    n = np.cross(v1 - v0, v2 - v0)
    area2 = np.linalg.norm(n, axis=1)
    nz = np.zeros(len(faces))
    ok = area2 > 1e-12
    nz[ok] = np.abs(n[ok, 2]) / area2[ok]
    zmin = np.minimum(np.minimum(v0[:, 2], v1[:, 2]), v2[:, 2])
    zmax = np.maximum(np.maximum(v0[:, 2], v1[:, 2]), v2[:, 2])
    return nz, zmin, zmax

def required_thickness(nz, zmin, zmax, z_top, c_max, t_min, t_max, dz=0.01):
    zs = np.arange(0.0, z_top + dz, dz)
    env = np.zeros_like(zs)                      # max |n_z| of facets crossing each sample
    for a, b, n in zip(zmin, zmax, nz):
        if b - a < 1e-9:                         # exactly horizontal: use forced planes instead
            continue
        i0 = max(int(np.floor(a / dz)), 0)
        i1 = min(int(np.ceil(b / dz)), len(zs) - 1)
        env[i0:i1 + 1] = np.maximum(env[i0:i1 + 1], n)
    t_req = np.where(env > 1e-9, c_max / np.maximum(env, 1e-9), t_max)
    return zs, np.clip(t_req, t_min, t_max)

def smooth_lipschitz(zs, t, slope):
    t = t.copy()
    dz = zs[1] - zs[0]
    for i in range(1, len(t)):                   # forward pass (lower envelope)
        t[i] = min(t[i], t[i - 1] + slope * dz)
    for i in range(len(t) - 2, -1, -1):          # backward pass
        t[i] = min(t[i], t[i + 1] + slope * dz)
    return t

def build_layers(zs, t_prof, z_top, first_layer=0.2, step=0.04):
    dz = zs[1] - zs[0]
    z, layers = first_layer, [first_layer]
    while z < z_top - 1e-6:
        i = int(z / dz)
        t = t_prof[min(i, len(t_prof) - 1)]
        while True:                              # look-ahead over the whole layer span
            j = min(int((z + t) / dz) + 1, len(zs) - 1)
            t_new = t_prof[i:j + 1].min()
            if t_new >= t - 1e-9:
                break
            t = t_new
        t = max(np.floor(t / step + 1e-9) * step, step)   # quantize downward to Z-step multiples
        z = min(z + t, z_top)
        layers.append(round(float(z), 4))
    return layers
```

**Optimal stack via dynamic programming** (assumes `nz_env[i]` is the envelope on grid cell `i`, and the first layer is handled separately):

```python
def optimal_layers(nz_env, dz, c_max, t_min, t_max, z_top):
    M = int(round(z_top / dz))
    kmin = int(np.ceil(t_min / dz - 1e-9))
    kmax = int(np.floor(t_max / dz + 1e-9))
    INF = 10**9
    f = np.full(M + 1, INF)
    prev = np.full(M + 1, -1)
    f[0] = 0
    for j in range(1, M + 1):
        for k in range(kmin, kmax + 1):
            i = j - k
            if i < 0:
                break
            e = k * dz * nz_env[i:j].max()
            # t_min is always allowed even if it exceeds c_max (every larger k would too)
            if (e <= c_max + 1e-12 or k == kmin) and f[i] + 1 < f[j]:
                f[j], prev[j] = f[i] + 1, i
    zs, j = [], M
    while j > 0 and prev[j] >= 0:
        zs.append(j * dz)
        j = prev[j]
    return zs[::-1]
```

**Output**

`build_layers` returns a monotonically increasing list of print-Z values (for example, `[0.2, 0.48, 0.76, ...]` on the vertical section of a part, then progressively smaller increments on a dome). Pass those Z values to the slicing stage as the planes at which the mesh is intersected.

### Slicer Workflows

[Unverified] Menu names, defaults, and algorithms differ between slicers and versions. Treat the table as a starting map and confirm against your installed version's documentation.

| Slicer | Typical mechanism |
| --- | --- |
| PrusaSlicer (and forks such as SuperSlicer) | A "Variable layer height" tool in the 3D scene with an adaptive quality slider, a smoothing operation (radius and "keep min" option), manual painting of the profile, and "Reset". Layer range (height range) modifiers assign settings to Z intervals. Printer Settings define the minimum and maximum layer height under the extruder section. |
| OrcaSlicer / Bambu Studio | Similar variable-layer-height tool with adaptive and smooth operations, plus layer-range modifiers. |
| Cura | Experimental "Use adaptive layers" with variation (maximum deviation from the base layer height), variation step size, and a slope threshold. It does not paint a free-form profile. |
| Simplify3D | A variable-settings wizard that applies different process settings, including layer height, over chosen Z ranges. |
| ideaMaker and others | Layer-height editing by range or per-layer, depending on version. |

**Practical workflow**

1. Set the printer's $t_{min}$ and $t_{max}$ from nozzle size and machine capability.
2. Choose a base layer height and the first-layer height.
3. Run adaptive generation at a moderate quality setting, then inspect the layer preview to see where thin layers were placed.
4. Smooth the profile if banding appears.
5. Add manual refinements: thin layers around text, threads, or fine detail; thick layers through bulk sections.
6. Check Z-step compatibility for your machine and re-slice.
7. Print a test piece, and compare the print time estimate against a uniform baseline before committing to a long print.

### G-code Output

Each layer carries its own Z and its own extrusion scaling. A fragment with illustrative values, assuming relative extrusion (`M83`) and the stadium model for a 0.45 mm line width:

```gcode
;LAYER_CHANGE
;Z:0.48
;HEIGHT:0.28
G1 Z0.48 F720
G1 X110 Y100 E0.4539 F3600     ; 10 mm line at h = 0.28 mm -> E/L = 0.0454
;LAYER_CHANGE
;Z:0.54
;HEIGHT:0.06
G1 Z0.54 F720
G1 X100 Y100 E0.1058 F3600     ; 10 mm line at h = 0.06 mm -> E/L = about 0.0106
```

Layer-change comments such as `;LAYER_CHANGE`, `;Z:`, and `;HEIGHT:` are slicer-specific conventions that preview and post-processing tools use. Different slicers emit different comment formats.

### Effects on Quality, Strength, and Time

**Surface quality.** Thin layers on slanted and curved surfaces reduce cusp height and visible stepping. Thick layers on vertical walls cost nothing in cusp terms ($|n_z| \approx 0$ gives $c \approx 0$), so they do not degrade the visual result there.

**Mechanical behavior.** Layer thickness influences interlayer bonding, void geometry, and stress concentration at the stair notches. Published results vary by material, process, and test setup, so avoid assuming that thinner is always stronger or thicker is always weaker. For load-bearing parts, validate with representative coupons printed with the same variable profile. For fatigue-loaded surfaces, the stair notches are potential initiation sites, which supports using thin layers where fatigue-critical curved surfaces exist. [Inference]

**Print time.** Time is approximately

$$T \approx \sum_k \left( \frac{L_k}{v_k} + \tau_k \right)$$

where $L_k$ is the toolpath length on layer $k$, $v_k$ the effective speed, and $\tau_k$ the per-layer overhead (layer change, travel, retraction, minimum-layer-time cooling pauses). Two regimes matter:

- **Flow-limited:** time per layer scales with the layer's extruded volume ($\propto A_{slice}\,t$), so total time depends mainly on total volume and $Q_{max}$, and changing layer height saves less than expected.
- **Overhead/acceleration-limited** (small parts, many perimeters, fast hotends): fewer layers means fewer overheads, so adaptive stacks save more.

### Interaction with Other Slicing Features

| Feature | Interaction |
| --- | --- |
| Top/bottom solid shells | A fixed number of solid layers gives variable physical thickness. Use a minimum shell thickness (in mm) setting where available so the top skin stays adequately thick under thin layers. |
| Infill | Infill combination ("print infill every N layers") assumes uniform spacing. Behavior with variable stacks is slicer-specific. |
| Supports | The support-to-part Z gap is usually rounded to layer boundaries, so the effective gap changes with local layer height. Check support interface quality near transitions. |
| Cooling | Thin layers on small cross-sections shorten layer time, which can trigger minimum-layer-time slowdowns. Re-tune fan curves for the thinnest regions. |
| Pressure advance / linear advance | Extrusion width and speed matter more than layer height, but a changed $A$ changes the pressure dynamics, so tune on a representative thickness. |
| Seams | More layer changes mean more seam events on thin-layer regions. |
| First layer | The first layer is almost always excluded from adaptation to protect bed adhesion. |
| Multi-object plates | Objects with different profiles are merged by Z. Sequential ("one at a time") printing and collision clearance need extra care. |
| Variable line width | Adaptive line-width engines (such as Arachne-type perimeter generators) address in-layer width variation, which complements, but does not replace, variation along $z$. |

### Applicability Across AM Processes

| Process | Notes |
| --- | --- |
| Material extrusion (FDM/FFF) | Primary beneficiary; layer height is a free parameter within nozzle limits. |
| Vat photopolymerization (SLA/DLP/MSLA) | Layer thickness is typically tens of micrometers and often a free parameter. Variable thickness can shorten time on tall, mostly vertical parts, though tool support varies by vendor. [Unverified] |
| Powder bed fusion (SLS/SLM/EBM) | Thickness is tied to recoater and powder-bed mechanics and is commonly fixed per job. Dual-thickness or core/skin strategies exist in some systems and research. [Unverified] |
| Directed energy deposition / WAAM | Bead height is set by process parameters, so adaptive layer height is usually coupled to bead-geometry models and is an active research area. |
| Binder jetting and sheet lamination | Layer thickness is largely fixed by material or powder constraints. |

### Validation and Metrics

- **Layer count** and **estimated time** versus a uniform baseline at the same worst-case error.
- **Maximum and mean cusp height** computed over all facets and layers.
- **Staircase volume:** the volume between the sliced stack and the original solid. It can be estimated by comparing slab volumes against the mesh volume.
- **Profile smoothness:** maximum $|dt/dz|$ and the number of distinct layer heights.
- **Physical checks:** profilometry or microscope inspection of a test curve, plus dimensional checks on key features.
- **Preview inspection:** verify that forced planes (tops, ledges) coincide with layer boundaries.

### Common Pitfalls

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Visible horizontal banding at thickness transitions | Steep $dt/dz$ | Increase smoothing, lower slope bound $s$ |
| Ripples or inconsistent layer thickness on a lead-screw machine | Layer heights not on Z full-step multiples | Quantize to $\Delta z_{step}$ multiples |
| Top surface not flush or thin top skin | No forced plane at top; shell counted in layers | Snap final layers to $H$; use minimum shell thickness |
| Over-extrusion at thin layers | Flow model mismatch or too wide a line | Verify $A$ model and flow calibration at each thickness |
| Weak bonding in thick regions | Layer height near the nozzle-limit upper bound | Lower $t_{max}$, raise temperature, validate with test coupons |
| Little or no time saved | Part nearly prismatic, or flow-limited printing | Use thick uniform layers; focus effort on needed fine regions |
| Slow, noisy preview or over-fine output | Fine $c_{max}$ plus coarse mesh normals | Remesh or smooth normals; raise $c_{max}$ |
| Support scars around transitions | Z gap rounding to varying layers | Fix the support Z distance as a multiple of the local height or add transition layers |

### Pipeline Diagram

```mermaid
flowchart TD
    A["Input mesh (STL or 3MF)"] --> B["Compute facet normals and z-extents"]
    B --> C["Build error envelope: max abs(n_z) per z sample"]
    C --> D["Required thickness: t_req = c_max / envelope"]
    D --> E["Clamp to the range t_min to t_max"]
    E --> F["Lipschitz smoothing: slope of t at most s"]
    F --> G["Insert forced planes: flat faces, top, user ranges"]
    G --> H["Quantize to Z-step multiples"]
    H --> I["Generate layer stack z_k with look-ahead"]
    I --> J["Slice mesh at each layer plane"]
    J --> K["Generate perimeters, infill, supports per layer height"]
    K --> L["Emit G-code with per-layer Z and extrusion scaling"]
```

**Conclusion**

Adaptive and variable layer height turns the slicer's single global thickness into a profile $t(z)$ driven by a quality criterion, most commonly the cusp-height relation $c = t\,|n_z|$. A robust implementation does more than apply that formula: it clamps to process limits, looks ahead across each layer's full span, enforces a smooth profile with a lower-envelope filter, snaps to flat features and the part top, and quantizes to the machine's Z resolution. Gains are largest on organic, domed, or sculpted parts where large regions are near-vertical and a smaller region needs fine layers. They shrink on prismatic or flow-limited prints. Always validate the resulting profile with a time estimate and a test print, since mechanical and surface outcomes depend on material and machine.

**Related Topics**

- Cusp height, scallop height, and surface roughness modeling
- Non-planar and conical slicing
- Variable line width and perimeter generation engines
- Infill layer combination and heterogeneous infill thickness
- Support generation and Z-gap tuning
- Extrusion flow modeling, pressure advance, and volumetric speed limits
- Z-axis mechanics, lead-screw quantization, and Z-banding
- Cooling strategy and minimum layer time
- Mesh quality, tessellation, and normal estimation for slicing
- Multi-object plate layout and sequential printing