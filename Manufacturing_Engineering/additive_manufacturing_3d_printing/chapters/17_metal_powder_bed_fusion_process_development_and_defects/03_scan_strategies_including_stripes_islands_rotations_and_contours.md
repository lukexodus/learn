## Scan Strategies Including Stripes, Islands, Rotations and Contours


### Overview

In Laser Powder Bed Fusion of metals (PBF-LB/M, also called Selective Laser Melting), a **scan strategy** is the complete rule set that turns each sliced cross-section into an ordered sequence of laser **scan vectors** (straight tracks where the laser is on). It specifies:

- **Where** vectors are placed: the hatch pattern within the part interior, plus border passes called contours.
- **In what direction** they run, and how that direction changes from layer to layer.
- **In what order** they are exposed: the sequence of stripes or islands, and whether contours come before or after the hatch.
- **With which parameters** each region is exposed, since core, up-skin, down-skin, and contour regions often use different power and speed values.

The strategy does not change the nominal inputs of any single track (power $P$, speed $v$, hatch spacing $h$, layer thickness $t$, spot size). It changes the **thermal history**: how long the powder and the previous track have to cool before the next track arrives, how long the heat-affected region is, and in which direction heat flows. Through that thermal history it influences:

- Residual stress and distortion
- Porosity and lack of fusion at pattern boundaries
- Surface roughness and dimensional accuracy
- Grain morphology, crystallographic texture, and mechanical anisotropy
- Spatter deposition and process stability
- Build time

Two refreshers are used throughout:

- **Hatch spacing $h$** is the centre-to-centre distance between adjacent parallel scan tracks inside one layer.
- **Melt track width $W$** is the width of the solidified track. Adjacent tracks must overlap, which requires $h < W$.

### Terminology and Scan-Path Anatomy

| Term | Meaning |
| --- | --- |
| Scan vector (hatch line) | One straight laser-on track of length $L$ |
| Hatch / fill | Parallel vectors that fill the interior of the part cross-section |
| Contour / border / outline | Vectors that follow the boundary of the cross-section |
| In-skin (core) | Interior region away from upward- or downward-facing surfaces |
| Up-skin | Region with no material above it in the next layers, forming an upward-facing surface |
| Down-skin | Region with powder (not solid) below it, such as overhangs |
| Stripe | A band of the layer in which vectors run across the band width, and the laser advances along the band |
| Island (chessboard, checkerboard) | A square or rectangular tile with its own parallel hatch; neighbouring tiles are scanned in sequence, often with orthogonal directions |
| Interlayer rotation $\Delta\theta$ | Increment applied to the hatch angle between consecutive layers |
| Jump | Laser-off repositioning move between vectors |
| Turnaround | The end of a vector, where the beam reverses or repositions |
| Skywriting | Extending the scanner path beyond the part so acceleration and deceleration occur with the laser off [vendor-specific implementation] |

### Why Scan Strategy Matters: Thermal Lag Between Adjacent Tracks

When a track is scanned next to a recently melted track, it starts on material that is still warm, so the new melt pool is larger and cools more slowly. The **time lag** between neighbouring tracks therefore controls local heat accumulation.

**Unidirectional scanning** (all vectors in the same direction, with a laser-off return jump $t_j$) gives a uniform lag between adjacent tracks:

$$\Delta t_{\text{adj}} = \frac{L}{v} + t_j$$

**Bidirectional scanning** (the beam reverses at each end, so successive vectors alternate direction) removes the return jump. The lag then varies along the track. For a point at distance $x$ from the start of the first track, with turnaround delay $t_t$ at the far end:

$$\Delta t(x) = \frac{2\,(L - x)}{v} + t_t$$

The lag is near $t_t$ at the turnaround end and near $2L/v + t_t$ at the opposite end. This means one end of each track is melted next to material still hot from the previous pass, while the other end is melted next to cooler material. Melt pool width and cooling rate can therefore vary along each track.

**Order-of-magnitude comparison:** A characteristic thermal diffusion time over a length $\ell$ is about

$$t_d \approx \frac{\ell^2}{\alpha}$$

For $\ell \approx 100\ \mu\text{m}$ (the order of hatch spacing) and a thermal diffusivity $\alpha \approx 4\times10^{-6}\ \text{m}^2/\text{s}$ (an approximate room-temperature value for austenitic steel), $t_d \approx 2.5$ ms. Adjacent-track lags in the millisecond range are therefore comparable to the diffusion time, so neighbouring tracks interact thermally. This is why vector length and scan order matter [Inference: order-of-magnitude estimate using approximate property values].

Vector length enters directly: for fixed speed, shorter vectors give shorter lags and more heat accumulation in that region, while longer vectors allow more cooling between neighbours but build up longer, more uniform thermal gradients along the scan direction.

### Hatch Patterns

| Pattern | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Unidirectional (raster) | All vectors point the same way; laser-off return jump between vectors | Uniform lag and melt pool behaviour | Jump time adds to the layer time |
| Bidirectional (meander, serpentine) | Direction alternates between vectors | No return jump; shorter layer time | Lag varies along each track; turnaround overheating if power is not managed |
| Contour-parallel (offset, concentric) | Vectors follow the part outline inward | Natural fit for thin walls and uniform edge behaviour | Many direction changes; corners and cusps need special handling |
| Space-filling curves (for example Hilbert-type) | Path follows a fractal curve | Short, spatially distributed vectors; research interest for crack-prone alloys | Complex to generate; not available on many commercial slicers [Unverified] |

### Stripe Strategy

**Definition:** The layer is divided into parallel bands of width $w_s$. Within a band, scan vectors run across the band (so vector length is approximately $w_s$), and the laser advances along the band's long axis. Bands are exposed one after another.

**Key parameters:**

- **Stripe width $w_s$:** sets the vector length. Typical values are a few millimetres to about 10 mm [Unverified: machine- and alloy-dependent].
- **Stripe overlap $o_s$:** adjacent stripes are made to overlap slightly so that the last vector of one stripe fuses with the first vector of the next. Without overlap, a seam of lack of fusion can form. With too much overlap the seam is over-melted.
- **Stripe direction and order:** the direction along which stripes advance and the sequence in which they are processed (sequential, alternating direction, or relative to gas flow).
- **Stripe offset between layers:** shifting the stripe grid layer to layer keeps seams from stacking vertically.

The number of stripes needed to cover a part of dimension $D$ perpendicular to the stripe axis is approximately

$$N_s \approx \left\lceil \frac{D}{w_s - o_s} \right\rceil$$

**Why use stripes:** They cap the maximum vector length, which limits scan-direction thermal build-up and reduces the effect of very long vectors on large parts. Compared with islands, they keep a simple continuous sweep with only one boundary orientation.

### Island (Chessboard) Strategy

**Definition:** The layer is divided into square or rectangular islands of side $a$. Each island is filled with parallel hatch, and neighbouring islands commonly use orthogonal hatch directions (a checkerboard pattern). Islands are exposed in sequence, and some systems randomize the order.

**Key parameters:**

- **Island size $a$:** vector length is at most $a$. Typical values are around 3–10 mm [Unverified: machine- and alloy-dependent].
- **Island overlap:** like stripe overlap, a small overlap or an equivalent boundary treatment is used so that island edges fuse.
- **Island order:** sequential, checkerboard-interleaved, or random. Interleaving or randomizing the order spreads heat input so that neighbouring islands are not exposed back to back.
- **Island shift between layers:** the island grid is offset from layer to layer so boundaries do not align in the build direction.
- **Hatch rotation inside islands:** adjacent islands rotated by 90°, and the whole pattern rotated further from layer to layer.

**Reported tendencies (not universal):**

- Short vectors and distributed exposure order are reported to reduce distortion and residual stress compared with long continuous raster vectors, in both experiments and thermo-mechanical simulations (Kruth et al., 2004; Parry et al., 2016) [Unverified: confirm in the cited studies, since results vary with alloy, geometry, and island size].
- Island boundaries can leave visible seams and a local density reduction if overlap is inadequate.
- Very small islands increase jump count and layer time and cause local heat accumulation, since adjacent islands scanned consecutively have short lags.

### Comparison of Stripe and Island Strategies

| Aspect | Long continuous raster | Stripes | Islands |
| --- | --- | --- | --- |
| Vector length | Up to the full part width | About $w_s$ | At most $a$ |
| Boundary features | None inside the part | Stripe seams (linear) | Island seams (grid) |
| Thermal lag between neighbouring vectors | Longest | Intermediate | Shortest within an island, but exposure order can spread heat |
| Residual-stress tendency | Often highest parallel to long vectors [Unverified] | Intermediate | Often lower with small islands [Unverified] |
| Jump overhead | Lowest | Intermediate | Highest |
| Typical use | Small parts, test coupons | General production | Large cross-sections, stress-sensitive parts |

### Interlayer Rotation

**Purpose:** If every layer used the same hatch direction, the same anisotropy and the same seam positions would accumulate through the build, giving strongly textured grains and pronounced directional properties. Rotating the hatch direction between layers averages these effects.

**Rotation law:**

$$\theta_n = \theta_0 + n\,\Delta\theta \pmod{360^\circ}$$

Common choices:

- **90°:** alternates between two orthogonal directions (a cross-hatch). It gives two orientations only, so a pronounced orthogonal texture can remain.
- **67°** (common in practice; vendor defaults vary) [Unverified: confirm the default for a given machine]: an increment sharing no common factor with 180, so the pattern takes many layers to repeat.
- **Other values** such as 45°, 60°, 33°, and 15° appear in research and slicers.

**Pattern repeat:** For integer degrees, the number of layers before the hatch orientation repeats is

$$N_{\text{rep}} = \frac{M}{\gcd(\Delta\theta,\,M)}$$

with $M = 180$ when only the line orientation matters (a hatch line at $\theta$ is the same orientation as at $\theta + 180^\circ$), or $M = 360$ if vector direction also matters (for unidirectional scanning, where direction determines the heat-flow sense).

| $\Delta\theta$ | $N_{\text{rep}}$ ($M=180$, orientation only) | $N_{\text{rep}}$ ($M=360$, direction included) |
| --- | --- | --- |
| 67° | 180 | 360 |
| 90° | 2 | 4 |
| 45° | 4 | 8 |
| 60° | 3 | 6 |

**Effects:**

- Rotation distributes residual-stress components over several in-plane directions, reducing a strong directional bias (Carter et al., 2014; Mercelis and Kruth, 2006) [Unverified: confirm in sources].
- Grains tend to grow along the local thermal gradient and across the melt pool boundaries. A fixed direction can give a strong crystallographic texture (Thijs et al., 2010, 2013), while rotation randomizes it partially [Unverified: degree of effect depends on alloy and parameters].
- Rotation prevents hatch-line defects (for example slightly under-lapped tracks) from stacking in the same position layer after layer.
- Rotation does not remove the build-direction anisotropy that arises from the layer structure and the columnar growth across layers.

### Contours

**Definition:** Contours are one or more scan passes along the boundary of each cross-section, exposed separately from the interior hatch with their own power, speed, and focus settings.

**Functions:**

- **Dimensional accuracy:** the contour defines the surface position of the part.
- **Surface finish:** a dedicated pass improves edge definition, reducing partially adhered particles and stair-step effects compared with letting the hatch define the edge.
- **Boundary densification:** a contour fuses the ends of the hatch vectors, where turnarounds make the hatch least reliable.

**Contour offset (beam compensation):** The laser path must be offset inward from the nominal surface so that the melt boundary lands on the nominal edge rather than outside it. A first estimate for the offset of the contour centreline from the nominal surface is

$$d_c \approx \frac{W_c}{2}$$

where $W_c$ is the contour melt track width. In practice the value is calibrated on test coupons, because the melt pool width changes with parameters and powder-bed effects.

**Contour–hatch relationship:**

- The hatch must stop at a distance $d_h$ from the nominal edge so that its track ends overlap the contour track. The gap between contour centreline and first hatch centreline is $g = d_h - d_c$.
- If $g$ is too large, an unmelted channel can remain between the contour and the hatch, giving sub-surface lack-of-fusion porosity just inside the edge.
- If $g$ is too small, excess remelting at the hatch ends causes over-heating, spatter, and edge bulging.

**Contour options:**

| Option | Description | Considerations |
| --- | --- | --- |
| Number of contour passes | One to three is common | More passes improve the surface and dimensional control but add time and heat input |
| Contour order | Contour before hatch, or after hatch | Both orders are used; the best choice is machine-, alloy-, and geometry-dependent [Unverified] |
| Contour parameters | Often lower power or faster speed than the hatch | Reduces edge over-melting; typically tuned by experiment |
| Contour direction | Outer contours and inner contours (holes) are often scanned in opposite rotational senses | Slicer conventions differ [Unverified] |
| Remelt contour | A second pass over the contour | Can improve the surface but increases heat accumulation and may shift dimensions |
| Skin-specific contours | Different contour settings for up-skin and down-skin boundaries | Helps control dross on overhangs |

### Skin Regions and Thin-Feature Handling

**Up-skin, down-skin, and in-skin** regions are identified by comparing each layer with those above and below it. A "skin depth" is set as a number of layers or a thickness [Unverified: typical values depend on the slicer].

- **In-skin (core):** exposed with the highest-productivity parameters, since the surface does not depend on it.
- **Down-skin:** powder lies below, which conducts heat poorly, so the melt pool can sink into the powder and form dross. Down-skin often uses reduced energy (lower power or higher speed) and special contour settings.
- **Up-skin:** parameters aimed at surface quality and at fusing the final layers over the core. Some systems use a different layer thickness or separate parameters for skin versus core [vendor-specific].

**Thin walls and fine features:** If the feature is narrower than the contour offsets and hatch spacing allow, hatch generation can fail or leave gaps. Slicers handle this with gap-fill vectors, single-track walls, or contour-only exposure. Lattice struts are commonly exposed with a few dedicated tracks rather than a full hatch.

### Turnarounds, Skywriting, and Jumps

**Turnaround overheating:** With a finite scanner acceleration, the beam decelerates at the end of a vector and accelerates at the start of the next. If the commanded power stays constant, the local linear energy density rises as speed drops:

$$E_l(x) = \frac{P}{v(x)}$$

This can produce excess melting, keyhole pores, or spatter at vector ends, which are also where the hatch meets stripe or island boundaries.

**Mitigations:**

- **Skywriting:** the scanner path is extended beyond the part boundary and the laser is switched off during acceleration and deceleration, so the part sees a more uniform speed [vendor-specific implementation].
- **Power ramping or modulation near ends** [vendor-specific].
- **Longer vectors with fewer turnarounds**, at the cost of the benefits of shorter vectors.
- **Contour passes** that remelt the boundary region.

**Jump overhead:** Each laser-off jump adds time $t_j$ (including scanner settling delay). The layer time is approximately

$$t_{\text{layer}} = \frac{\sum_i L_i}{v} + N_v\,t_j + t_{\text{recoat}}$$

For an area $A$ filled with hatch spacing $h$, the total hatch length is approximately $\sum_i L_i \approx A/h$, and the number of vectors is approximately $N_v \approx A/(h\,\bar L)$, where $\bar L$ is the mean vector length. Halving vector length therefore doubles $N_v$ and the jump contribution.

### Scan Direction Relative to Gas Flow

Shielding gas flows across the powder bed to carry away spatter and condensate. A laser scanning in the gas-flow direction pushes plume and spatter over the unscanned powder ahead of it, while scanning against it leaves the plume above the already-processed region behind it. Reports on aluminium and other alloys link scan direction, part placement, and gas velocity to density and tensile strength variation (Anwar and Pham, 2017; Ladewig et al., 2016) [Unverified: confirm quantitative results in sources].

[Inference: preferentially advancing stripes or islands so the plume is carried over already-exposed areas is a sensible design choice, but vendor recommendations differ, and the effect should be verified experimentally on the specific machine.]

### Multi-Laser Strategies

Systems with several lasers divide the build area into zones, with an **overlap (stitching) zone** where two lasers must share the work.

- Defects tend to concentrate in stitching zones, because calibration offsets between lasers produce misaligned tracks, different melt pool conditions, or lack of fusion [Inference].
- Common countermeasures: alternating which laser covers the overlap region from layer to layer, choosing overlap widths that exceed the maximum positional error, and avoiding placing critical features across stitching zones.
- Gas flow can carry spatter from one laser's region into another's working zone. Allocation of lasers to regions is therefore often coordinated with gas-flow direction [Inference].

### Effects on Defects and Properties

| Observation | Strategy-related cause | Typical corrective direction |
| --- | --- | --- |
| Linear seam of lack of fusion | Insufficient stripe overlap | Increase stripe overlap; shift stripe grid between layers |
| Checkerboard seams on the surface or in CT scans | Insufficient island overlap or aligned island boundaries | Increase overlap; shift island grid between layers; randomize order |
| Pores or bulges at vector ends | Turnaround overheating | Skywriting or end-of-vector power control; adjust hatch-contour gap |
| Porosity just inside the surface | Gap between contour and hatch ends | Reduce $d_h - d_c$; add a contour pass |
| Rough or oversized surface | Contour offset or parameters poorly calibrated | Calibrate $d_c$; tune contour power and speed |
| Dross on overhangs | Down-skin energy too high | Reduce down-skin energy; add supports |
| Distortion, warping, cracking | Long vectors, constant scan direction, large heat accumulation | Shorter vectors, islands, rotation, preheating (alloy-dependent) |
| Strong texture and anisotropy | Fixed hatch direction | Interlayer rotation; vary rotation increment |
| Property variation across the plate | Gas-flow interaction, multi-laser stitching | Review scan direction relative to gas flow; reposition parts |
| Local overheating on small cross-sections | Short interlayer time and short lag between neighbouring vectors | Add inter-vector or interlayer delay; adjust exposure order |

### Scan Hierarchy Diagram (Mermaid)

```mermaid
flowchart TD
    L["Layer slice (polygons)"] --> C["Classify regions"]
    L --> CT["Contours (border passes)"]
    C --> IN["In-skin (core)"]
    C --> UP["Up-skin"]
    C --> DN["Down-skin"]
    C --> TH["Thin walls and gap fill"]
    IN --> HP["Hatch pattern: stripes or islands"]
    UP --> HP2["Hatch with up-skin parameters"]
    DN --> HP3["Hatch with reduced-energy parameters"]
    HP --> ANG["Hatch angle = base angle + n x rotation increment"]
    HP2 --> ANG
    HP3 --> ANG
    CT --> ORD["Exposure order and direction"]
    TH --> ORD
    ANG --> ORD
    ORD --> OUT["Scan vectors sent to scanner and laser"]
```

### Layer Exposure Sequence Diagram (Mermaid)

```mermaid
flowchart LR
    R["Recoat powder layer"] --> A["Expose in-skin hatch: one stripe or island"]
    A --> B{"More stripes or islands?"}
    B -->|"yes"| A
    B -->|"no"| C["Expose up-skin and down-skin hatch"]
    C --> D["Expose contours"]
    D --> E["Lower platform by layer thickness"]
    E --> R
```

The exposure order shown is one common arrangement. Many systems allow the contour to be exposed before the hatch, and the best order depends on the machine and alloy.

### Stripe and Island Patterns (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 410" width="720" height="410" role="img" aria-label="(svg_diagram) Stripe and island scan patterns">
<title>(svg_diagram) Stripe and Island Scan Patterns (schematic)</title>
<rect width="720" height="410" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Stripe and Island Scan Patterns (schematic)</text>
<text x="180" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">Stripes: vectors span the stripe width</text>
<text x="540" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">Islands: orthogonal hatch in neighbours</text>
<g font-family="sans-serif" font-size="11" fill="#222222" text-anchor="middle">
<text x="75" y="74">1</text>
<text x="145" y="74">2</text>
<text x="215" y="74">3</text>
<text x="285" y="74">4</text>
</g>
<g stroke="#1f4e9c" stroke-width="1">
<rect x="40" y="80" width="70" height="280" fill="url(#hz)" />
<rect x="110" y="80" width="70" height="280" fill="url(#hz)" />
<rect x="180" y="80" width="70" height="280" fill="url(#hz)" />
<rect x="250" y="80" width="70" height="280" fill="url(#hz)" />
</g>
<g fill="#d9534f" fill-opacity="0.4">
<rect x="107" y="80" width="6" height="280" />
<rect x="177" y="80" width="6" height="280" />
<rect x="247" y="80" width="6" height="280" />
</g>
<line x1="75" y1="345" x2="75" y2="100" stroke="#111111" stroke-width="2" marker-end="url(#arr)" />
<g stroke="#555555" stroke-width="1">
<rect x="400" y="80" width="70" height="70" fill="url(#hz)" />
<rect x="470" y="80" width="70" height="70" fill="url(#vt)" />
<rect x="540" y="80" width="70" height="70" fill="url(#hz)" />
<rect x="610" y="80" width="70" height="70" fill="url(#vt)" />
<rect x="400" y="150" width="70" height="70" fill="url(#vt)" />
<rect x="470" y="150" width="70" height="70" fill="url(#hz)" />
<rect x="540" y="150" width="70" height="70" fill="url(#vt)" />
<rect x="610" y="150" width="70" height="70" fill="url(#hz)" />
<rect x="400" y="220" width="70" height="70" fill="url(#hz)" />
<rect x="470" y="220" width="70" height="70" fill="url(#vt)" />
<rect x="540" y="220" width="70" height="70" fill="url(#hz)" />
<rect x="610" y="220" width="70" height="70" fill="url(#vt)" />
<rect x="400" y="290" width="70" height="70" fill="url(#vt)" />
<rect x="470" y="290" width="70" height="70" fill="url(#hz)" />
<rect x="540" y="290" width="70" height="70" fill="url(#vt)" />
<rect x="610" y="290" width="70" height="70" fill="url(#hz)" />
</g>
<text x="360" y="384" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Blue and orange lines = scan vectors. Red bands = stripe overlap zones. Arrow = stripe advance direction.</text>
<text x="360" y="400" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">The stripe or island grid is usually offset between layers so seams do not stack vertically.</text>
</svg>

### Interlayer Rotation (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 440 210" width="440" height="210" role="img" aria-label="(svg_diagram) Interlayer hatch rotation">
<title>(svg_diagram) Interlayer Hatch Rotation by 67 Degrees (schematic)</title>
<rect width="440" height="210" fill="#ffffff" />
<text x="220" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">(svg_diagram) Interlayer Hatch Rotation (schematic)</text>
<g stroke="#1f4e9c" stroke-width="1">
<rect x="20" y="50" width="80" height="80" fill="url(#a0)" />
<rect x="120" y="50" width="80" height="80" fill="url(#a67)" />
<rect x="220" y="50" width="80" height="80" fill="url(#a134)" />
<rect x="320" y="50" width="80" height="80" fill="url(#a201)" />
</g>
<g stroke="#111111" stroke-width="1.5">
<line x1="102" y1="90" x2="118" y2="90" />
<line x1="202" y1="90" x2="218" y2="90" />
<line x1="302" y1="90" x2="318" y2="90" />
</g>
<g font-family="sans-serif" font-size="9" fill="#111111" text-anchor="middle">
<text x="110" y="84">+67</text>
<text x="210" y="84">+67</text>
<text x="310" y="84">+67</text>
</g>
<g font-family="sans-serif" font-size="10" fill="#111111" text-anchor="middle">
<text x="60" y="148">n=0: 0 deg</text>
<text x="160" y="148">n=1: 67 deg</text>
<text x="260" y="148">n=2: 134 deg</text>
<text x="360" y="148">n=3: 201 deg</text>
</g>
<text x="220" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Hatch angle: theta_n = n x 67 deg (mod 360 deg); 201 deg is the same line orientation as 21 deg.</text>
<text x="220" y="196" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Angles are drawn clockwise in this schematic; orientations repeat after 180 layers.</text>
</svg>

### Contour and Hatch Layout (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 470" width="640" height="470" role="img" aria-label="(svg_diagram) Contour and hatch layout, plan view">
<title>(svg_diagram) Contour and Hatch Layout, Plan View (schematic)</title>
<rect width="640" height="470" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">(svg_diagram) Contour and Hatch Layout, Plan View (schematic)</text>
<rect x="40" y="50" width="110" height="340" fill="#efe8d4" />
<text x="95" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555" transform="rotate(-90 95 225)">powder (outside part)</text>
<g fill="#4a78c2" fill-opacity="0.35" stroke="#1f4e9c" stroke-width="1.2">
<rect x="235" y="55" width="285" height="130" />
<rect x="235" y="155" width="285" height="130" />
<rect x="235" y="255" width="285" height="130" />
</g>
<rect x="150" y="50" width="120" height="340" fill="#c27a2e" fill-opacity="0.45" stroke="#8a4f10" stroke-width="1.2" />
<line x1="150" y1="45" x2="150" y2="395" stroke="#111111" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="205" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111" transform="rotate(-90 205 225)">contour track (W_c)</text>
<text x="395" y="124" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">hatch track (W_h)</text>
<text x="395" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">hatch track</text>
<text x="395" y="324" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">hatch track</text>
<g stroke="#111111" stroke-width="1.2">
<line x1="150" y1="44" x2="210" y2="44" />
<line x1="150" y1="40" x2="150" y2="48" />
<line x1="210" y1="40" x2="210" y2="48" />
<line x1="150" y1="410" x2="235" y2="410" />
<line x1="150" y1="406" x2="150" y2="414" />
<line x1="235" y1="406" x2="235" y2="414" />
<line x1="235" y1="424" x2="270" y2="424" />
<line x1="235" y1="420" x2="235" y2="428" />
<line x1="270" y1="420" x2="270" y2="428" />
<line x1="545" y1="55" x2="545" y2="185" />
<line x1="541" y1="55" x2="549" y2="55" />
<line x1="541" y1="185" x2="549" y2="185" />
<line x1="585" y1="120" x2="585" y2="220" />
<line x1="581" y1="120" x2="589" y2="120" />
<line x1="581" y1="220" x2="589" y2="220" />
</g>
<g font-family="sans-serif" font-size="11" fill="#111111">
<text x="180" y="36" text-anchor="middle">d_c = W_c / 2</text>
<text x="192" y="403" text-anchor="middle">d_h</text>
<text x="280" y="428">contour-hatch overlap</text>
<text x="552" y="124">W_h</text>
<text x="592" y="174">h</text>
</g>
<text x="320" y="462" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">1 px = 1 um; W_c = 120, W_h = 130, h = 100, d_h = 85, overlap = 35 (illustrative). Dashed line = nominal part edge.</text>
</svg>

### Worked Example: Vector Length, Jump Overhead, and Rotation

Consider a 20 mm × 20 mm cross-section filled with hatch spacing $h = 0.10$ mm at $v = 800$ mm/s with $t_j = 0.5$ ms per vector.

The total hatch length is $A/h = 400/0.10 = 4000$ mm for every strategy, so the pure scan time is $4000/800 = 5.0$ s. The strategies differ in vector length, and therefore in the number of jumps and in the adjacent-track lag:

| Vector length $L$ (mm) | Equivalent strategy | $N_v$ | Jump time (s) | Layer exposure time (s) | Unidirectional lag $L/v + t_j$ (ms) |
| --- | --- | --- | --- | --- | --- |
| 20 | Continuous raster | 200 | 0.10 | 5.10 | 25.50 |
| 5 | 5 mm stripes or 5 mm islands | 800 | 0.40 | 5.40 | 6.75 |
| 2 | 2 mm stripes | 2000 | 1.00 | 6.00 | 3.00 |

Shorter vectors cost more jump time and reduce the lag between neighbouring tracks (more heat accumulation in the local region). Whether the shorter lag helps or hurts depends on alloy, geometry, and parameters.

**Example:**

```python
import math

def rotation_cycle(delta_deg, undirected=True):
    """Layers until the hatch orientation repeats (integer-degree increments)."""
    modulus = 180 if undirected else 360
    return modulus // math.gcd(int(delta_deg), modulus)

def square_layer(side, h, v, vec_len, t_jump):
    """Vector count, total scan length, layer exposure time, and
    unidirectional adjacent-track lag for a square filled with equal-length vectors."""
    n_per_band = round(side / h)      # vectors stacked along one band
    n_bands = round(side / vec_len)   # bands (stripes or islands rows) needed
    n_vec = n_per_band * n_bands
    total_len = n_vec * vec_len       # mm
    t_exposure = total_len / v + n_vec * t_jump
    t_adjacent = vec_len / v + t_jump
    return n_vec, total_len, t_exposure, t_adjacent

def lag_bidirectional(x, L, v, t_turn):
    """Adjacent-track lag at distance x from the start of a bidirectional track."""
    return 2.0 * (L - x) / v + t_turn

# Rotation behaviour
angles = [(n * 67) % 180 for n in range(8)]
print("Hatch angles (mod 180) for 67 deg:", angles)
print("Layers until orientation repeats:",
      ", ".join(f"{d} deg -> {rotation_cycle(d)}" for d in (67, 90, 45, 60)))
print()

# Vector-length effect on a 20 x 20 mm layer
side, h, v, tj = 20.0, 0.10, 800.0, 0.0005
for vl in (20.0, 5.0, 2.0):
    n, L, t, d = square_layer(side, h, v, vl, tj)
    print(f"vec_len={vl:5.1f} mm: vectors={n:5d}, scan length={L:7.1f} mm, "
          f"layer time={t:5.2f} s, adjacent-track lag={d * 1000:5.2f} ms")
print()

# Unidirectional versus bidirectional lag for 5 mm vectors (turnaround delay assumed equal to t_j)
L = 5.0
print(f"Lag (L=5 mm): unidirectional={(L / v + tj) * 1e3:.2f} ms, "
      f"bidirectional far end={lag_bidirectional(0.0, L, v, tj) * 1e3:.2f} ms, "
      f"bidirectional turnaround end={lag_bidirectional(L, L, v, tj) * 1e3:.2f} ms")
```

**Output:**



```
Hatch angles (mod 180) for 67 deg: [0, 67, 134, 21, 88, 155, 42, 109]
Layers until orientation repeats: 67 deg -> 180, 90 deg -> 2, 45 deg -> 4, 60 deg -> 3

vec_len= 20.0 mm: vectors=  200, scan length=స4000.0 mm, layer time= 5.10 s, adjacent-track lag=25.50 ms
vec_len=  5.0 mm: vectors=  800, scan length= 4000.0 mm, layer time= 5.40 s, adjacent-track lag= 6.75 ms
vec_len=  2.0 mm: vectors= 2000, scan length= 4000.0 mm, layer time= 6.00 s, adjacent-track lag= 3.00 ms

Lag (L=5 mm): unidirectional=6.75 ms, bidirectional far end=13.00 ms, bidirectional turnaround end=0.50 ms
```

The values use idealized geometry (equal-length vectors, no contour, no acceleration time, no recoating) and are illustrative. Real layer times also include acceleration, contour exposure, skin passes, and recoating, and the jump delay depends on the scanner.

### Strategy Development Workflow

1. **Define the objective:** surface quality, dimensional accuracy, minimum distortion, texture control, or productivity. The best strategy depends on which dominates.
2. **Fix the core melting parameters first:** establish power, speed, hatch spacing, and layer thickness for stable, fully dense single-track and cube results before tuning strategy.
3. **Select a baseline hatch strategy:** stripes or islands with an interlayer rotation such as 67°.
4. **Tune the overlap:** vary stripe or island overlap and offset on coupons, and check seam density by metallography or computed tomography.
5. **Calibrate contours:** determine the offset $d_c$ from measured track width, then tune the contour–hatch gap $d_h - d_c$ and the contour power and speed to meet surface and density targets.
6. **Set skin parameters:** tune up-skin and down-skin parameters on overhang and horizontal-surface test geometries.
7. **Manage turnarounds:** enable skywriting or end-of-vector power control if available, and inspect vector-end regions.
8. **Check thermal-sensitive geometries:** build representative parts (large cross-sections, thin walls, sharp corners, overhangs) and measure distortion, for example with bridge or cantilever coupons.
9. **Evaluate anisotropy:** test mechanical properties in several orientations and check the texture, because rotation reduces but does not remove build-direction anisotropy.
10. **Verify position independence:** repeat across the plate, especially near gas inlets and outlets and in multi-laser stitching zones.

### Typical Parameter Ranges (Illustrative)

These are orientation values only. They depend on machine, vendor, alloy, and slicer, and must be re-derived experimentally [Unverified].

| Parameter | Typical range or choice |
| --- | --- |
| Stripe width $w_s$ | Roughly 2–10 mm |
| Stripe overlap | Of the order of 0.05–0.2 mm |
| Island size $a$ | Roughly 3–10 mm (5 mm is frequently quoted) |
| Island overlap | Of the order of 0.05–0.2 mm |
| Interlayer rotation | 67° (common), 90°, 45°, 60°, and other values |
| Contour passes | 1–3 |
| Contour offset $d_c$ | Of the order of half the contour melt track width (about 40–80 µm for a 100-µm-class track) |
| Skin depth | A few layers, around 0.1–0.5 mm |
| Scan speed range for hatch | Hundreds to about 2000 mm/s |

### Common Mistakes

- **Optimizing the strategy before the melting parameters:** poor core parameters produce porosity that no strategy fixes.
- **Treating the rotation angle as magic:** 67° avoids short repeat cycles but does not by itself guarantee isotropy or low stress.
- **Aligned seams:** using the same stripe or island grid each layer stacks seams vertically.
- **Ignoring vector-end behaviour:** most "random" pores near edges and turnarounds are caused by overheating at deceleration or by the hatch–contour gap.
- **Assuming strategy results transfer between machines:** scanner dynamics, gas flow, spot size, and slicer defaults differ.
- **Using a single measurement:** density by Archimedes alone can miss seams and near-surface porosity, so use metallography or computed tomography as well.

**Key Points:**

- A scan strategy controls the thermal history of each layer through hatch type, vector length, exposure order, direction, and contour handling, without changing the nominal melting parameters.
- Adjacent-track lag is $L/v + t_j$ for unidirectional scanning and $2(L-x)/v + t_t$ for bidirectional scanning. Millisecond-scale lags are comparable to local thermal diffusion times, so they affect melt pool size and cooling.
- Stripes cap vector length and rely on stripe overlap to fuse seams. Islands use short vectors in orthogonal tiles and rely on overlap, offset, and exposure order.
- Interlayer rotation (for example 67°) distributes directional effects. Orientation repeats after $M/\gcd(\Delta\theta, M)$ layers, with $M = 180$ for line orientation.
- Contours define the surface and dimensions. The offset $d_c \approx W_c/2$ is a first estimate, and the contour–hatch gap must be tuned to avoid sub-surface porosity and edge overheating.
- Up-skin, down-skin, and core regions usually need different parameters, and thin features need dedicated gap-fill or contour-only handling.
- Turnaround overheating ($E_l = P/v(x)$ rising as speed drops) is mitigated by skywriting or power control where available.
- Shorter vectors increase jump time, so strategy choice trades distortion control and surface quality against build time.
- Scan direction relative to gas flow and multi-laser stitching zones add position-dependent effects.
- All strategy settings must be validated experimentally on the target machine, alloy, and geometry.

**Conclusion:**

Scan strategy is the layer that connects the single-track melting physics to part-scale outcomes. Stripe and island patterns trade vector length against seams and jump overhead. Interlayer rotation breaks up directional accumulation of stress and texture. Contours and skin-specific parameters set surface quality and dimensional accuracy. Robust development establishes stable melting parameters first, then tunes overlap, contour offsets, skin handling, and turnaround control with coupons and representative geometries, using direct density, distortion, and microstructure measurements to confirm each choice.

**References (compiled from recall; confirm bibliographic details before citing) [Unverified]:**

- Kruth, J.-P., Froyen, L., Van Vaerenbergh, J., Mercelis, P., Rombouts, M., & Lauwers, B. (2004). Selective laser melting of iron-based powder. *Journal of Materials Processing Technology*.
- Mercelis, P., & Kruth, J.-P. (2006). Residual stresses in selective laser sintering and selective laser melting. *Rapid Prototyping Journal*.
- Jhabvala, J., Boillat, E., Antignac, T., & Glardon, R. (2010). On the effect of scanning strategies in the selective laser melting process. *Virtual and Physical Prototyping*.
- Thijs, L., Verhaeghe, F., Craeghs, T., Van Humbeeck, J., & Kruth, J.-P. (2010). A study of the microstructural evolution during selective laser melting of Ti–6Al–4V. *Acta Materialia*.
- Thijs, L., Sistiaga, M. L. M., Wauthle, R., Xie, Q., Kruth, J.-P., & Van Humbeeck, J. (2013). Strong morphological and crystallographic texture and resulting yield strength anisotropy in selective laser melting of tantalum. *Acta Materialia*.
- Carter, L. N., Martin, C., Withers, P. J., & Attallah, M. M. (2014). The influence of the laser scan strategy on grain structure and cracking behaviour in SLM powder-bed fabricated nickel superalloy. *Journal of Alloys and Compounds*.
- Parry, L., Ashcroft, I. A., & Wildman, R. D. (2016). Understanding the effect of laser scan strategy on residual stress in selective laser melting through thermo-mechanical simulation. *Additive Manufacturing*.
- Ladewig, A., Schlick, G., Fisser, M., Schulze, V., & Glatzel, U. (2016). Influence of the shielding gas flow on the removal of process by-products in the selective laser melting process. *Additive Manufacturing*.
- Anwar, A. B., & Pham, Q.-C. (2017). Selective laser melting of AlSi10Mg: Effects of scan direction, part placement and inert gas flow velocity on tensile strength. *Journal of Materials Processing Technology*.
- Catchpole-Smith, S., Aboulkhair, N., Parry, L., Tuck, C., Ashcroft, I. A., & Clare, A. (2017). Fractal scan strategies for selective laser melting of "unweldable" nickel superalloys. *Additive Manufacturing*.
- Dehoff, R. R., Kirka, M. M., Sames, W. J., et al. (2015). Site specific control of crystallographic grain orientation through electron beam additive manufacturing. *Materials Science and Technology*.

**Related Topics:**

- Residual stress, distortion, and preheating in powder bed fusion
- Crystallographic texture and anisotropy control through scan pattern design
- Melt pool dynamics at vector ends: turnarounds, skywriting, and keyhole pores
- Up-skin and down-skin parameter development and overhang quality
- Support structure design and thermal management
- Spatter, plume behaviour, and shielding gas flow design
- Multi-laser zoning, stitching, and synchronization
- Thin-wall and lattice-strut exposure strategies
- Variable layer thickness and core/skin parameter splitting
- In-situ monitoring of vector-end and seam defects
- X-ray computed tomography for seam and near-surface porosity assessment