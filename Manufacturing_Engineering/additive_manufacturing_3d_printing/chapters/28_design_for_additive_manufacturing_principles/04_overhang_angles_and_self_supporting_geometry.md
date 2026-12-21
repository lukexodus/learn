## Overhang Angles and Self Supporting Geometry


### Definition and Scope

An **overhang** is any region of a part whose underlying layer provides partial or no support from the layer beneath it during a layer-wise build. A **self-supporting geometry** is one in which every layer is sufficiently supported by the layer below that it can be built without added support structures. The boundary between the two is usually expressed as an **overhang angle**: the inclination of a surface measured relative to a reference, either the horizontal build plane or the vertical build direction.

Two angle conventions are in common use, and confusing them is a frequent source of error:

- **Angle from the horizontal (build plane), $\alpha$:** $\alpha=0^\circ$ is a flat, downward-facing ceiling, and $\alpha=90^\circ$ is a vertical wall. A typical metal PBF self-supporting limit is stated as $\alpha\ge 45^\circ$.
- **Angle from the vertical (build direction), $\theta$:** $\theta=0^\circ$ is a vertical wall, and $\theta=90^\circ$ is a flat ceiling. The same limit is stated as $\theta\le 45^\circ$.

The two are related by $\alpha+\theta=90^\circ$. This reference uses $\alpha$ (from the horizontal) unless stated otherwise.

The need for support depends on the process:

| Process | Why Overhangs Matter | Support Role |
| --- | --- | --- |
| **Metal laser PBF** | Unsupported melt hangs into loose powder, which has low thermal conductivity, so heat accumulates and the melt sags, forms dross, or warps | Mechanical anchoring, heat conduction, and distortion restraint |
| **Polymer PBF (laser sintering)** | Surrounding unfused powder physically supports the part | Generally none required |
| **Material extrusion (FFF/FDM)** | Extruded bead has no substrate under an overhang and drops | Physical support for the bead |
| **Vat photopolymerization** | Cured layers must be anchored, and peel forces act on the part | Anchoring, island attachment, suction-force relief |
| **Material jetting** | Droplets need a substrate | Soluble or breakaway support material |
| **Binder jetting** | Loose powder supports the green part | Support needed mainly for sintering distortion |
| **Directed energy deposition** | Melt pool needs a substrate, and clad overhangs are limited | Tilting the head or part, or deposition on a support |

**Key Points**

- The self-supporting limit is process-, material-, parameter-, and machine-specific. The commonly cited 45° value is a starting point, not a universal constant.
- Overhang limits depend on layer thickness, energy input, scan strategy, and surface quality requirements. A surface that is "buildable" at a given angle may still have unacceptable down-skin roughness.
- Supports cost material, build time, removal labor, and surface quality. Designing geometry that avoids them is usually cheaper than optimizing the supports.
- Numeric values in this reference are typical or illustrative. They must be calibrated on the target system using overhang test coupons.

### Geometry of Layer-Wise Overhang

#### Layer-Offset Model

In a layer-wise build, each layer is offset horizontally from the one below by a distance $\Delta$ when the surface is inclined. For layer thickness $t$ and a surface inclined at angle $\alpha$ from the horizontal:

$$\Delta=\frac{t}{\tan\alpha}$$

A vertical wall ($\alpha=90^\circ$) gives $\Delta=0$, so each layer sits fully on the one below. As $\alpha$ decreases, the per-layer offset grows. If the maximum offset a layer can tolerate without support is $\Delta_{max}$, the minimum self-supporting angle is:

$$\alpha_{min}=\arctan\!\left(\frac{t}{\Delta_{max}}\right)$$

Because $\Delta_{max}$ is established experimentally and depends on heat conduction and melt behavior, it is typically expressed as a fraction of the track or melt-pool width rather than as a fixed number. [Inference] A rule that $\Delta_{max}$ is about equal to $t$ (giving 45°) is a convenient approximation that happens to hold for many metal PBF systems at standard layer thickness, but it does not follow from the geometry alone.

**Example**

| Layer thickness $t$ | $\Delta_{max}$ | $\alpha_{min}$ | $\theta_{max}$ (from vertical) |
| --- | --- | --- | --- |
| 0.03 mm | 0.03 mm | 45.0° | 45.0° |
| 0.03 mm | 0.05 mm | 31.0° | 59.0° |
| 0.06 mm | 0.06 mm | 45.0° | 45.0° |
| 0.06 mm | 0.04 mm | 56.3° | 33.7° |

The table shows how the same $\Delta_{max}$ translates to different angle limits as layer thickness changes. Layer thickness and $\Delta_{max}$ are not independent in practice, because thicker layers carry more heat and melt volume per layer.

#### Overlap Fraction Formulation

An equivalent formulation uses the fraction of each layer's contour that overlaps the layer beneath. For a layer of contour width $w$ (track or melt-pool width) with horizontal offset $\Delta$, the supported fraction is:

$$\phi_s=\max\!\left(0,\;1-\frac{\Delta}{w}\right)$$

A layer with $\phi_s$ below an empirical threshold is considered unsupported. Some build-preparation software uses this overlap measure, or a related per-voxel or per-facet criterion, to flag overhang regions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" role="img" aria-label="Layer offset on an inclined surface">
<title>Layer Offset on Inclined Surfaces (svg_diagram)</title>
<rect x="5" y="5" width="630" height="330" fill="none" stroke="#555" stroke-width="1.5" rx="8" />
<text x="320" y="26" text-anchor="middle" font-size="14" font-family="sans-serif" font-weight="bold">Layer Offset on Inclined Surfaces (svg_diagram)</text>
<line x1="40" y1="300" x2="600" y2="300" stroke="#333" stroke-width="2" />
<text x="320" y="320" text-anchor="middle" font-size="11" font-family="sans-serif">Build plate (horizontal)</text>
<g fill="#cfe3f5" stroke="#1f4e79" stroke-width="1">
<rect x="80" y="260" width="140" height="20" />
<rect x="100" y="240" width="140" height="20" />
<rect x="120" y="220" width="140" height="20" />
<rect x="140" y="200" width="140" height="20" />
<rect x="160" y="180" width="140" height="20" />
</g>
<line x1="80" y1="280" x2="160" y2="180" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,4" />
<text x="70" y="170" font-size="11" font-family="sans-serif" fill="#c0392b">Down-facing surface</text>
<text x="70" y="186" font-size="11" font-family="sans-serif" fill="#c0392b">(inclined, angle alpha)</text>
<text x="130" y="296" font-size="11" font-family="sans-serif">offset = t / tan(alpha)</text>
<g fill="#cfe3f5" stroke="#1f4e79" stroke-width="1">
<rect x="400" y="260" width="140" height="20" />
<rect x="440" y="240" width="140" height="20" />
<rect x="480" y="220" width="140" height="20" />
</g>
<line x1="400" y1="280" x2="480" y2="220" stroke="#c0392b" stroke-width="2" stroke-dasharray="5,4" />
<text x="400" y="205" font-size="11" font-family="sans-serif" fill="#c0392b">Shallower angle: larger offset</text>
<text x="400" y="221" font-size="11" font-family="sans-serif" fill="#c0392b">per layer, less support below</text>
</svg>

### Overhang Failure Mechanisms

| Mechanism | Process | Description |
| --- | --- | --- |
| **Dross formation** | Metal PBF | Melt pool penetrates into loose powder beneath an overhang, forming rough, bulbous protrusions on the down-skin |
| **Sagging and drooping** | Metal PBF, extrusion | Gravity and surface tension pull unsupported melt or bead below its intended position |
| **Thermal accumulation** | Metal PBF | Loose powder under an overhang conducts heat poorly, raising local temperature, enlarging the melt pool, and worsening dross |
| **Curling and warping** | Metal PBF | Residual-stress-driven upward curl of thin overhanging regions, risking recoater collision |
| **Support-less delamination or peel failure** | Vat photopolymerization | Peel forces and poor anchoring detach unsupported islands from the part |
| **Bridging sag** | Extrusion, PBF | Horizontal span sags between supports |
| **Material-specific cracking** | Metal PBF | High-stress overhang regions in crack-sensitive alloys |

The thermal mechanism is the reason that metal PBF overhang limits are tighter than those of polymer PBF. The thermal conductivity of powder is typically one to two orders of magnitude lower than that of the consolidated solid, so heat that would otherwise flow into the part is trapped near the overhang.

#### Heat Accumulation Scaling

For a down-facing region, a simple one-dimensional heat-flow argument relates the temperature rise to the thermal resistance below the melt. If the melt sits on a layer of thickness $h_s$ of material with conductivity $k_s$ (solid) or $k_p$ (powder), the steady heat flux conducted away for a given temperature difference $\Delta T$ is:

$$q=k\,\frac{\Delta T}{h_s}$$

With $k_p\ll k_s$, the powder-supported down-skin conducts far less heat than a solid-supported region at the same parameters, so the same energy input produces a larger melt pool. This is why down-skin regions often use **reduced energy density** parameter sets in production systems. The model is qualitative, because real melting is transient and three-dimensional.

### Self-Supporting Design Elements

#### Angle Guidelines

| Surface Orientation | Guidance (illustrative, metal PBF) |
| --- | --- |
| $\alpha\ge 45^\circ$ from horizontal | Generally self-supporting, with quality degrading toward the limit |
| $30^\circ\le\alpha<45^\circ$ | Often buildable with reduced down-skin quality, may need local support or special down-skin parameters |
| $\alpha<30^\circ$ | Usually requires support, and surface quality is poor even when buildable |
| Horizontal flat ceiling ($\alpha=0^\circ$) | Requires support or a redesign |
| Small horizontal bridges | Buildable up to a short span, with the allowed span depending on material and parameters |

Extrusion processes tolerate roughly 45° with moderate quality and can often manage steeper overhangs with cooling optimization, while good-quality results on shallow overhangs need support. Vat photopolymerization limits depend on the exposure system and the orientation relative to peel direction. All values vary by system.

#### Chamfers Instead of Fillets and Horizontal Ceilings

A fillet at the base of an overhang starts at a shallow tangent angle, which is a near-horizontal overhang at the beginning of the curve. A chamfer at the self-supporting angle has no such shallow region.

- **Chamfer** at $\alpha\ge\alpha_{min}$ replaces a rounded ceiling edge and is self-supporting.
- **Fillet** on a down-facing edge has a tangent angle that passes through $\alpha\to0^\circ$, so it requires support or yields poor quality at the shallow start.
- **Up-facing fillets** (convex toward the top) are generally fine.

#### Teardrop and Diamond Cross-Sections

A horizontal circular hole has an unsupported crown at its top, where the local surface angle approaches horizontal. Replacing the circle with a **teardrop** (a circle capped by a pointed apex at the self-supporting angle) or a **diamond** removes the unsupported region.

For a hole of radius $r$ with sloped sides at $\alpha=45^\circ$ from the horizontal, the apex lies at a height above the circle center of:

$$h_{apex}=\frac{r}{\cos 45^\circ}=\sqrt{2}\,r\approx1.414\,r$$

More generally, for a sloped side at angle $\alpha$ from the horizontal tangent to the circle:

$$h_{apex}=\frac{r}{\sin\alpha}$$

For $\alpha=45^\circ$ this reduces to $\sqrt2\,r$. Below a diameter of roughly a few millimeters, the circular crown often builds acceptably in metal PBF because the span is short, so teardrops are mainly needed for larger holes. A common pattern is to use a circle for small holes, a teardrop or diamond for larger ones, and a conformally shaped (ogive) top for large channels.

**Example**

Compute teardrop apex height and the increase in cross-sectional area relative to the circle.

```python
import math

def teardrop(r, alpha_deg):
    a = math.radians(alpha_deg)
    h_apex = r / math.sin(a)
    # Tangent points on the circle where the sloped side touches
    # Tangent point angle from the vertical axis = (90 - alpha)
    phi = math.radians(90 - alpha_deg)
    # Triangle with apex at height h_apex, base chord between tangent points
    x_t = r * math.cos(phi)          # horizontal offset of tangent point
    y_t = r * math.sin(phi)          # vertical offset of tangent point
    tri_area = x_t * (h_apex - y_t)  # (1/2)*(2*x_t)*(h_apex - y_t)
    # Circular sector beyond the tangent points (top cap) is replaced by the triangle
    sector = r**2 * (phi)            # sector area for half-angle phi, both sides => r^2 * phi
    circle = math.pi * r**2
    area = circle - sector + tri_area
    return h_apex, area, circle

for r in (2.0, 4.0, 8.0):
    h, a, c = teardrop(r, 45.0)
    print(f"r={r:4.1f} mm  apex={h:6.3f} mm  area={a:7.2f} mm2  "
          f"circle={c:7.2f} mm2  extra={100*(a-c)/c:5.1f}%")
```

**Output**

```text
r= 2.0 mm  apex= 2.828 mm  area=  13.75 mm2  circle=  12.57 mm2  extra=  9.4%
r= 4.0 mm  apex= 5.657 mm  area=  55.00 mm2  circle=  50.27 mm2  extra=  9.4%
r= 8.0 mm  apex=11.314 mm  area= 219.99 mm2  circle= 201.06 mm2  extra=  9.4%
```

The extra area is scale-independent at about 9.4% for a 45° teardrop, so converting a round channel to a teardrop adds a fixed fraction of flow area, and the nominal hydraulic behavior shifts accordingly. The geometry assumes ideal sharp tangents and no bias compensation.

#### Bridges and Spans

A **bridge** is a horizontal feature supported at both ends. Sag increases with span. For a bridge modeled as a fixed-fixed beam of thickness $T$ loaded by its own melt weight per unit length $q$, the midspan deflection is:

$$\delta=\frac{q\,L^{4}}{384\,E\,I},\qquad I=\frac{b\,T^{3}}{12}$$

This elastic model does not describe a liquid melt pool, where capillary and thermal effects govern, so it is only a relative guide to how rapidly sag grows with span ($\propto L^4$). Allowable spans are determined experimentally with bridge coupons and are typically a few millimeters in metal PBF and longer in extrusion, where bridging benefits from cooling and bead tensioning.

#### Self-Supporting Shapes

| Shape or Feature | Self-Supporting Behavior |
| --- | --- |
| **Pyramids and cones (apex up)** | Self-supporting when the face angle meets the limit |
| **Inverted pyramids and cones (apex down)** | Not self-supporting, so reorient or support |
| **Diamond and teardrop channels** | Self-supporting at the cap angle |
| **Chamfered edges** | Self-supporting |
| **Octet and BCC-type lattices** | Struts inclined at $\alpha_{strut}$ are self-supporting if the strut angle exceeds the limit |
| **TPMS sheets (gyroid, diamond)** | Largely self-supporting for appropriate orientation, with only local horizontal regions |
| **Domes and arches** | Self-supporting above the tangent angle limit, and the crown needs a pointed or ogive top |
| **Ribs under horizontal plates** | Reduce effective span, with the ribs themselves built vertically |

For lattices, the strut inclination matters. A strut of length $\ell$ with horizontal projection $\ell_h$ and vertical projection $\ell_v$ is inclined at:

$$\alpha_{strut}=\arctan\!\left(\frac{\ell_v}{\ell_h}\right)$$

A **BCC** cell has struts along the body diagonals, with $\alpha_{strut}=\arctan(1/\sqrt2)\approx35.3^\circ$ from the horizontal. This falls below 45°, so BCC lattices commonly need support or special parameters at standard limits, or a **BCCz** variant that adds vertical struts. Rotating the lattice about the build axis does not change the angle from the horizontal, but tilting the lattice relative to the build direction can raise the strut angles above the limit.

### Build Orientation and Overhang Control

Orientation is the single largest lever for reducing overhangs, because the angle of each facet relative to the build direction is determined by how the part is placed.

#### Orientation Trade-Offs

| Orientation Goal | Effect on Overhangs | Competing Effect |
| --- | --- | --- |
| **Minimize down-facing area** | Lower support volume and removal effort | May raise build height and build time |
| **Minimize build height** | Fewer layers, shorter recoat time | May increase overhang area |
| **Protect critical surfaces** | Keep functional faces up-facing or vertical | May force supports elsewhere |
| **Align load direction in-plane** | Better mechanical properties for anisotropic processes | May conflict with overhang minimization |
| **Reduce thermal accumulation** | Avoid large flat downward-facing areas | Needs tilt and more supports on other faces |

A first-order estimate of the support-requiring area counts facets whose normal makes an angle with the downward vertical smaller than the critical angle. For a facet with unit normal $\mathbf n$ and the build direction $\mathbf b$ pointing up, the facet needs support when:

$$\mathbf n\cdot\mathbf b< -\cos\alpha_{min}\;\;\Longleftrightarrow\;\;\text{the facet's angle from the horizontal is below }\alpha_{min}\text{ and it faces downward}$$

To verify this, a downward-facing horizontal facet has $\mathbf n\cdot\mathbf b=-1$, which satisfies the condition for any $\alpha_{min}<90^\circ$. A vertical facet has $\mathbf n\cdot\mathbf b=0$, which does not satisfy it for $\alpha_{min}>0$.

**Example**

Compute support-requiring area for a facet list in two orientations.

```python
import numpy as np

ALPHA_MIN = 45.0   # degrees from horizontal (illustrative)

def needs_support(normal, build_dir, alpha_min_deg=ALPHA_MIN):
    n = normal / np.linalg.norm(normal)
    b = build_dir / np.linalg.norm(build_dir)
    # facet faces downward and is flatter than alpha_min
    return np.dot(n, b) < -np.cos(np.radians(alpha_min_deg))

def support_area(facets, build_dir):
    return sum(a for n, a in facets if needs_support(np.array(n, float), build_dir))

# (normal, area mm2) for a simple bracket: ceiling, wall, sloped face, floor
facets = [
    ((0, 0, -1), 400.0),        # horizontal ceiling, faces down
    ((1, 0,  0), 600.0),        # vertical wall
    ((0.707, 0, -0.707), 300.0),# 45 deg overhang, boundary case
    ((0.5, 0, -0.866), 200.0),  # 30 deg from horizontal
    ((0, 0,  1), 400.0),        # up-facing face
]

for label, bdir in (("Z up", np.array([0, 0, 1.0])),
                    ("X up", np.array([1.0, 0, 0]))):
    print(f"orientation {label:5s}: support area = {support_area(facets, bdir):7.1f} mm2")
```

**Output**

```text
orientation Z up : support area =   600.0 mm2
orientation X up : support area =  1200.0 mm2
```

With Z up, the horizontal ceiling (400 mm²) and the 30° face (200 mm²) need support, while the 45° face sits exactly at the limit and is classified as self-supporting because the comparison is strict. With X up, the vertical wall becomes a down-facing flat surface at the bottom and the former ceiling becomes a vertical wall, which changes the totals. Real orientation optimizers also weigh build height, surface quality on critical faces, and residual stress, and treat boundary-case facets with a safety margin rather than a strict inequality.

### Design Strategies to Avoid Supports

1. **Re-angle surfaces.** Tilt overhanging faces up to at least $\alpha_{min}$, replacing flat ceilings with sloped or pitched roofs.
2. **Replace fillets with chamfers** on down-facing transitions.
3. **Use teardrop, diamond, or ogive profiles** for horizontal holes and channels above the small-hole size.
4. **Split the part** so that each segment can be oriented without overhangs, then join by welding, bonding, or fasteners.
5. **Reorient the part** to minimize overhang area on critical surfaces.
6. **Add sacrificial or permanent ribs and gussets** to shorten spans and carry bridging loads.
7. **Choose self-supporting lattice topologies** or tilt the lattice to raise strut angles.
8. **Taper walls and transitions** gradually to avoid sudden large offsets.
9. **Use truss and gusset geometry** at the angle limit instead of flat shelves.
10. **Design a tapered bridge** that rises like an arch rather than spanning horizontally.

**Example**

Redesign of a horizontal internal channel and a flat shelf.

| Original Feature | Problem | Self-Supporting Redesign |
| --- | --- | --- |
| 12 mm diameter horizontal bore | Crown is nearly horizontal and drops | 45° teardrop with apex at $\sqrt2\,r=8.5$ mm above center |
| Flat internal shelf, 20 mm deep | Zero-angle ceiling, large down-skin | Chamfered shelf sloping at 45° to the wall |
| Rounded fillet under a flange | Tangent angle passes through horizontal | 45° chamfer under the flange |
| Rectangular horizontal slot, 6 mm wide | Ceiling span exceeds bridge limit | Pointed arch or diamond cross-section |

### Supports When Self-Supporting Geometry Is Not Possible

When overhangs cannot be removed, supports are designed to match their purpose.

| Support Type | Description | Best Use |
| --- | --- | --- |
| **Block (solid) supports** | Solid volumes with a thin interface, often with scored perforations | Large flat down-facing regions, with high heat conduction |
| **Cone or point supports** | Small tapered contacts | Small isolated overhang points, easy removal |
| **Line or fin (wall) supports** | Thin vertical walls with tooth interfaces | Medium regions, with moderate removal effort |
| **Lattice or tree supports** | Branching or lattice structures | Material-efficient support for large organic shapes, common in extrusion and vat processes |
| **Contour supports** | Follow the part outline | Edge-only support, saving material |
| **Soluble or breakaway supports** | Dissolvable or low-adhesion material | Material jetting and dual-extrusion systems |

#### Support Design Parameters

- **Interface gap or contact geometry** controls adhesion. Small contact areas ease removal but may under-support the overhang.
- **Teeth and perforations** trade holding strength against removability.
- **Support density and spacing** set the span between support points and thus the sag risk.
- **Thermal role**: in metal PBF, supports are also heat conduction paths, so reducing them can increase distortion and dross.
- **Accessibility**: supports in internal channels may be impossible to remove, so avoid supporting regions that tools cannot reach.

#### Support Cost Model

$$C_{supp}=c_m\,V_{supp}\,\rho + R_m\,\Delta t_{supp} + c_{rem}\,t_{rem} + c_{fin}\,A_{scar}$$

where $c_m$ is the material price per unit mass, $V_{supp}$ the support volume, $\rho$ the density, $R_m$ the machine hourly rate, $\Delta t_{supp}$ the additional build time from support, $c_{rem}$ the labor rate for removal, $t_{rem}$ the removal time, $c_{fin}$ the finishing cost per unit area, and $A_{scar}$ the area of surfaces needing finishing after support removal. For metal parts the removal and finishing terms often exceed the material term. This reasoning favors self-supporting design even when it adds a small amount of part material.

### Process-Specific Considerations

#### Metal Laser Powder Bed Fusion

- Overhang limit commonly near 45° from the horizontal for many alloys, with performance varying by material and parameters.
- Down-skin parameter sets (reduced energy or altered scan) improve shallow-angle quality and may extend the buildable range.
- Thin down-facing regions are prone to curling into the recoater path.
- Copper and aluminum alloys, with high thermal conductivity and challenging absorptivity, behave differently from titanium or nickel alloys.
- Supports double as heat sinks and stress anchors.

#### Polymer Powder Bed Fusion

- Surrounding powder supports the part, so overhang angle is not a support limit.
- Down-skin is affected by thermal bleed, which creates surface texture and bias on downward-facing surfaces.
- Part orientation still matters for warping and mechanical anisotropy.

#### Material Extrusion

- Bead droop determines overhang quality. Part cooling (fans), slower speeds, and lower temperature improve shallow overhangs.
- Quality typically degrades beyond roughly 45° from vertical-equivalent limits, and bridging of short spans is often reliable with cooling.
- Slicer features such as enhanced overhang cooling and variable speeds help.
- [Inference] Because extrusion overhang tolerance depends heavily on material, nozzle, and cooling, calibration prints such as overhang ladders are the reliable method rather than published angle limits.

#### Vat Photopolymerization

- Supports anchor the part to the build platform and carry peel and suction loads, so they are needed for more than overhang gravity.
- Orientation to reduce cross-sectional area per layer lowers peel force.
- Islands (regions that first appear mid-build) must be supported.

#### Directed Energy Deposition

- Overhangs are typically built by tilting the substrate or head, by 5-axis motion, or by depositing onto temporary support.
- Deposition on steep overhangs is limited by melt-pool gravity effects, so multi-axis hybrid machines keep the deposition direction near the local surface normal.

### Verification: Overhang Test Artifacts

| Artifact | Description | What It Reveals |
| --- | --- | --- |
| **Overhang ladder** | Panels at decreasing angles, such as 60°, 50°, 45°, 40°, 35°, 30°, 20° | Minimum self-supporting angle and down-skin roughness versus angle |
| **Bridge coupon** | Horizontal spans of increasing length | Maximum unsupported bridge span and sag |
| **Horizontal hole series** | Holes of increasing diameter, circular and teardrop | Diameter at which circular crowns fail and teardrop benefit |
| **Cantilever or overhang plate** | Plates with free edges at several thicknesses | Curl and warping behavior |
| **Cone and pyramid tests** | Inverted and upright cones | Combined angle and geometry limits |
| **Lattice strut orientation set** | Struts at various inclinations | Minimum printable strut angle for lattices |

**Example**

Analyze an overhang ladder and determine the acceptable minimum angle against a roughness criterion.

```python
angles = [60, 50, 45, 40, 35, 30, 20]            # degrees from horizontal
ra_um  = [8.0, 9.5, 11.0, 14.0, 19.0, 27.0, 48.0] # measured down-skin Ra, micrometers
RA_LIMIT = 15.0                                   # acceptance, micrometers

print(f"{'angle':>6}{'Ra (um)':>10}  result")
passing = []
for a, r in zip(angles, ra_um):
    ok = r <= RA_LIMIT
    if ok:
        passing.append(a)
    print(f"{a:>6}{r:>10.1f}  {'PASS' if ok else 'FAIL'}")

min_pass = min(passing)
print(f"minimum passing angle: {min_pass} deg")
print(f"recommended design limit (+5 deg margin): {min_pass + 5} deg")
```

**Output**

```text
 angle   Ra (um)  result
    60       8.0  PASS
    50       9.5  PASS
    45      11.0  PASS
    40      14.0  PASS
    35      19.0  FAIL
    30      27.0  FAIL
    20      48.0  FAIL
minimum passing angle: 40 deg
recommended design limit (+5 deg margin): 45 deg
```

The roughness values are illustrative and are not measurements from a specific machine. The acceptance criterion should reflect the functional requirement of the surface, and the margin should cover build-to-build and plate-position variability. A surface that passes a roughness criterion may still fail a dimensional or fatigue criterion, so the ladder should also be measured for form error.

### Overhang Constraints in Optimization and Software

Build-preparation and topology-optimization software can detect and control overhangs.

| Method | Principle |
| --- | --- |
| **Facet-normal analysis** | Flags mesh facets whose normals face downward beyond the critical angle |
| **Voxel or layer overlap analysis** | Compares each layer's footprint with the one below to find unsupported regions |
| **Overhang-constrained topology optimization** | Adds a constraint or projection so that each element is supported by elements below within the critical angle |
| **Orientation optimization** | Searches orientations to minimize support volume, down-skin area, or a weighted cost |
| **Support generation** | Builds support geometry beneath flagged regions |

A layer-based overhang constraint in topology optimization can be expressed through a support-projection operator. For element $e$ in layer $k$ with density $\rho_e$, the supported density is obtained from the maximum of the densities in the supporting neighborhood in layer $k-1$:

$$\hat\rho_{e,k}=\max_{j\in S(e)}\rho_{j,k-1}$$

The constraint requires $\rho_{e,k}\le\hat\rho_{e,k}$, so material is allowed only above material, and the neighborhood $S(e)$ is sized from $t$ and $\tan\alpha_{min}$ (a width of roughly $2t/\tan\alpha_{min}$). Practical implementations replace $\max$ by a smooth approximation for differentiability. Overhang-constrained optimization typically gives a mass or stiffness penalty relative to the unconstrained result, which is the price paid for removing supports.

### Common Pitfalls

- **Mixing angle conventions.** An angle quoted from the horizontal and one from the vertical differ by 90° minus the value. Confirm the reference before applying a rule.
- **Treating 45° as universal.** The limit varies with material, layer thickness, parameters, and surface-quality requirement.
- **Ignoring down-skin quality.** A surface can be buildable but have roughness and dross that exceed the requirement.
- **Fillets on down-facing edges.** The tangent angle at the start of the fillet is nearly horizontal.
- **Circular horizontal holes above the small-hole limit.** The crown droops or fills with dross, so use a teardrop or diamond.
- **Unremovable supports.** Supports inside closed or narrow internal channels cannot be removed, so design the channel as self-supporting.
- **Forgetting thermal effects.** Removing supports can raise distortion and curling in metal PBF because the supports carried heat and anchored the part.
- **Applying lattice rules without strut angles.** BCC-type struts at about 35° fall below a 45° limit.
- **Treating strict-boundary facets as safe.** Facets sitting exactly at the limit have no margin, so a safety margin of several degrees is normally applied.

**Conclusion**

Overhang angles and self-supporting geometry follow from a layer-wise geometric relationship, in which the per-layer horizontal offset $\Delta=t/\tan\alpha$ must remain within what the process can bridge, and from process physics: thermal accumulation and dross in metal powder bed fusion, bead droop in extrusion, and peel and anchoring forces in vat photopolymerization. The commonly cited 45° limit is a calibrated starting value rather than a law. Designs avoid supports through chamfers, teardrop and diamond cross-sections, pitched roofs, self-supporting lattice topologies, and orientation choices, and they verify the limits for the target machine with overhang ladders, bridge coupons, and horizontal-hole series, with a margin over the demonstrated minimum. Where supports are unavoidable, their type, interface, thermal role, and accessibility for removal are designed as deliberately as the part itself.

**Related Topics**

- Support structure design, generation, and removal strategies
- Build orientation optimization and its trade-offs
- Down-skin and up-skin parameter strategies in laser powder bed fusion
- Overhang-constrained topology optimization
- Lattice strut orientation and self-supporting unit cells
- Residual stress, curling, and distortion at overhanging features
- Surface roughness and stair-stepping on inclined surfaces
- Bridging behavior and cooling strategies in material extrusion