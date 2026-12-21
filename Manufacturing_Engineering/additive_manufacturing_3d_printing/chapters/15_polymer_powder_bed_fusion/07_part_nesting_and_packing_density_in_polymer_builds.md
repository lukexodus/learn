## Part Nesting and Packing Density in Polymer Builds

### Overview

In Polymer Powder Bed Fusion (PBF), a thin layer of powder (typically 80-120 µm) is spread, selectively fused by a laser or by an infrared-absorbing agent plus a lamp, and the cycle repeats. Unfused powder supports the parts, so no support structures are needed and parts can be arranged freely in all three dimensions. **Nesting** is the act of arranging many parts inside the build volume. **Packing density** measures how much of that volume the parts occupy.

Nesting decides how many parts one build yields and how long and costly the build is. It also affects the thermal history of each part, so it influences part quality as well as economics.

**Key Points**

- Build time depends mainly on the number of layers (the used build height), because every layer needs recoating and heating. Filling the XY plane first and keeping the height low is usually the cheapest strategy.
- High packing density lowers cost per part, reduces powder waste, and improves machine utilization.
- Packing density is limited by process constraints: minimum gaps between parts, wall margins, powder removal, thermal behavior, orientation requirements, and quality coupons.
- Position in the build (XY location and Z height) changes thermal history, so properties can vary across the build volume. Critical parts should be placed in qualified zones.
- Numeric guidance below (gaps, margins, densities) is indicative. Machine software defaults and supplier guidelines are the authoritative references.

---

### Terminology and Definitions

| Term | Definition |
| --- | --- |
| Nesting | Arranging parts inside the build volume subject to spacing and process constraints |
| Packing density | Fraction of a reference volume occupied by part volume |
| Chamber packing density $\rho_{ch}$ | Part volume divided by the full chamber volume |
| Effective packing density $\rho_{eff}$ | Part volume divided by the volume actually used (footprint times used height) |
| Bounding-box fill | Part volume divided by the volume of its bounding box, a measure of how "compact" one geometry is |
| Layer fill fraction $\phi(z)$ | Fused cross-section area in one layer divided by the bed area |
| Used height $H_{used}$ | Height of the build from the first to the last layer containing parts, plus any required base and top cover |
| Part cake | The block of parts and surrounding unfused powder removed from the machine after the build |
| Witness coupons | Test specimens (for example tensile bars) built alongside parts to verify quality |
| Powder bulk density | Mass of loose powder per unit volume. This is a property of the powder and is **not** the same as part packing density |
| Refresh rate $f$ | Fraction of virgin powder in the powder charge for a build. Used powder is blended with virgin powder because it ages (viscosity and color drift) during the hours it spends just below its melting point |
| Sintering window | Gap between the melting onset on heating and the crystallization onset on cooling, measured by Differential Scanning Calorimetry (DSC). The powder bed is held inside this gap |
| Thermal bleed | Heat conducted from fused regions into neighboring powder, which sinters an unwanted shell onto parts (growth) |

---

### Packing Density Metrics

For a build chamber with footprint $X \times Y$ and maximum height $Z_{max}$:

$$\rho_{ch} = \frac{\sum_i V_i}{X\,Y\,Z_{max}}$$



$$\rho_{eff} = \frac{\sum_i V_i}{X\,Y\,H_{used}}$$



$$\rho_{ch} = \rho_{eff}\,\frac{H_{used}}{Z_{max}}$$

where $V_i$ is the volume of part $i$. A build can have a high effective density and a low chamber density if it uses only part of the available height. The effective density is the better indicator of nesting quality, and the chamber density is the better indicator of machine utilization.

A third metric describes individual geometries:

$$\rho_{bb,i} = \frac{V_i}{V_{bb,i}}$$

where $V_{bb,i}$ is the bounding-box volume. Low bounding-box fill (hollow, branched, or lattice parts) limits the achievable build density unless parts can interlock or nest inside one another.

#### Typical Magnitudes

| Geometry class | Typical bounding-box fill (indicative) |
| --- | --- |
| Solid blocks, cubes, plates | High, approaching 100 % |
| Housings, brackets, clips | Moderate, roughly 10-40 % [Inference] |
| Thin-walled shells, hollow parts | Low, often below ~15 % [Inference] |
| Lattices, open structures | Very low |

Production builds commonly reach an effective density in the low tens of percent, and well-optimized builds of small parts can exceed that [Unverified: results depend on part geometry mix, machine, and spacing rules]. The achievable density is largely a property of the part mix, so comparing densities between different part families is misleading.

#### Effect of Spacing on Achievable Density

For identical cubes of side $a$ on a regular grid with gap $g$ between neighbors, the density cannot exceed:

$$\rho_{grid} = \left(\frac{a}{a+g}\right)^3$$

| Cube side $a$ | $g=3$ mm | $g=5$ mm |
| --- | --- | --- |
| 10 mm | 45.5 % | 29.6 % |
| 20 mm | 65.8 % | 51.2 % |
| 50 mm | 84.0 % | 75.1 % |

Spacing therefore costs small parts far more density than large ones. Real parts are irregular, so cubes represent an optimistic upper bound for gap-driven loss. Wall margins add a further loss. With margin $m$ on each side of the footprint:

$$f_{usable} = \frac{(X-2m)(Y-2m)}{X\,Y}$$

For $X=Y=340$ mm and $m=10$ mm, $f_{usable} = 102400/115600 \approx 0.886$.

---

### Illustration: Build Volume Utilization

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" role="img" aria-labelledby="bvTitle">
<title id="bvTitle">Build Volume Utilization (svg_diagram)</title>
<rect x="0" y="0" width="640" height="350" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Build Volume Utilization (svg_diagram)</text>
<rect x="80" y="50" width="300" height="240" fill="#f4f6f7" stroke="#333" stroke-width="2" />
<rect x="80" y="110" width="300" height="180" fill="#fdf2e9" stroke="#e67e22" stroke-width="1.5" stroke-dasharray="6,4" />
<rect x="80" y="110" width="20" height="180" fill="#d5d8dc" />
<rect x="360" y="110" width="20" height="180" fill="#d5d8dc" />
<rect x="100" y="110" width="260" height="20" fill="#fae5d3" />
<rect x="100" y="270" width="260" height="20" fill="#fae5d3" />
<rect x="110" y="140" width="60" height="50" fill="#2e86c1" fill-opacity="0.8" />
<rect x="178" y="140" width="50" height="50" fill="#2e86c1" fill-opacity="0.8" />
<rect x="236" y="140" width="40" height="50" fill="#2e86c1" fill-opacity="0.8" />
<rect x="284" y="140" width="66" height="50" fill="#2e86c1" fill-opacity="0.8" />
<rect x="110" y="198" width="45" height="64" fill="#2e86c1" fill-opacity="0.8" />
<rect x="163" y="198" width="70" height="30" fill="#2e86c1" fill-opacity="0.8" />
<rect x="163" y="234" width="70" height="28" fill="#2e86c1" fill-opacity="0.8" />
<rect x="241" y="198" width="40" height="64" fill="#2e86c1" fill-opacity="0.8" />
<rect x="289" y="198" width="61" height="64" fill="#2e86c1" fill-opacity="0.8" />
<text x="230" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555">Unused chamber height</text>
<text x="230" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7e5109">Top powder cover</text>
<text x="230" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7e5109">Base powder layers</text>
<text x="90" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333" transform="rotate(-90 90 205)">Wall margin</text>
<text x="370" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333" transform="rotate(-90 370 205)">Wall margin</text>
<line x1="410" y1="50" x2="410" y2="290" stroke="#333" stroke-width="1.5" />
<line x1="404" y1="50" x2="416" y2="50" stroke="#333" stroke-width="1.5" />
<line x1="404" y1="290" x2="416" y2="290" stroke="#333" stroke-width="1.5" />
<text x="422" y="174" font-family="Arial, sans-serif" font-size="12" fill="#111">Z_max</text>
<line x1="520" y1="110" x2="520" y2="290" stroke="#e67e22" stroke-width="1.5" />
<line x1="514" y1="110" x2="526" y2="110" stroke="#e67e22" stroke-width="1.5" />
<line x1="514" y1="290" x2="526" y2="290" stroke="#e67e22" stroke-width="1.5" />
<text x="532" y="204" font-family="Arial, sans-serif" font-size="12" fill="#a04000">H_used</text>
<rect x="110" y="318" width="14" height="10" fill="#2e86c1" fill-opacity="0.8" />
<text x="130" y="327" font-family="Arial, sans-serif" font-size="11" fill="#111">Parts</text>
<rect x="190" y="318" width="14" height="10" fill="#fae5d3" stroke="#e67e22" />
<text x="210" y="327" font-family="Arial, sans-serif" font-size="11" fill="#111">Powder-only buffer zones</text>
<rect x="370" y="318" width="14" height="10" fill="#d5d8dc" />
<text x="390" y="327" font-family="Arial, sans-serif" font-size="11" fill="#111">Margins</text>
</svg>

The diagram shows a side view of the part cake. Parts occupy only the middle of the used height. Margins at the sides, powder cover at the top, and base layers at the bottom reduce the usable volume. Height above $H_{used}$ is chamber volume that the build does not use.

---

### Why Packing Density Matters: Economics

#### Build Time Model

Total build time is the sum of layer times over all layers:

$$t_{build} = \sum_{k=1}^{N_L} t_{layer,k} \qquad N_L = \frac{H_{used}}{t}$$

where $t$ is the layer thickness.

**Laser-based systems (Selective Laser Sintering, SLS):** each layer needs recoating, heating dwell, and laser scanning. The scan time grows with the fused area in that layer. Approximating the scan length as fused area divided by hatch spacing:

$$t_{layer} \approx t_{recoat} + \frac{A_{fused}(z)}{h\,v} + t_{jump}$$

where $h$ is hatch spacing, $v$ is scan speed, and $t_{jump}$ lumps non-exposure moves and contours. More parts in a layer lengthen that layer, but the recoating time is fixed per layer.

**Agent-based systems (for example Multi Jet Fusion, High Speed Sintering):** a carriage prints agent over the layer and a lamp passes over it. The layer time is largely independent of how much of the layer is fused [Unverified: depends on the system and print mode]. Build time is then almost proportional to the number of layers, so minimizing $H_{used}$ matters most.

**Consequence:** in both families, fill the XY plane before adding height. In SLS, scan time grows with area, but the per-layer overhead (recoat and heating) usually dominates for small parts, so filling the plane remains the cheaper option.

#### Cost per Part

$$C_{part} = \frac{c_m\left(t_{warm}+t_{print}+t_{cool}\right) + c_p\,m_{virgin} + C_{handling} + N\,c_{post}}{N}$$

| Symbol | Meaning |
| --- | --- |
| $c_m$ | Machine cost per hour (depreciation, energy, maintenance) |
| $t_{warm}$, $t_{print}$, $t_{cool}$ | Warm-up, printing, and cool-down time |
| $c_p$ | Price per unit mass of virgin powder |
| $m_{virgin}$ | Virgin powder consumed per build |
| $C_{handling}$ | Per-build labor (setup, unpacking, sieving, blending) |
| $c_{post}$ | Post-processing cost per part |
| $N$ | Number of parts in the build |

Warm-up, cool-down, and handling costs are nearly fixed per build, so a fuller build spreads them over more parts.

#### Powder Mass Balance

Powder that becomes parts, plus losses (dust extraction, sieve rejects, spills, test samples), must be replaced. With the refresh fraction $f$ applied to a powder charge $m_{charge}$, the virgin powder per build is set by whichever of two limits is larger:

$$m_{virgin} = \max\left(m_{parts}+m_{loss},\; f\,m_{charge}\right)$$



$$\eta_{mat} = \frac{m_{parts}}{m_{virgin}}$$

If $f\,m_{charge}$ exceeds $m_{parts}+m_{loss}$, the surplus is discarded or downcycled as waste. Sparse builds age a large powder charge but convert little of it to parts, so a high quality-driven refresh rate generates waste. Dense builds convert more of the refreshed powder into parts, which raises $\eta_{mat}$. The charge is approximated here as the powder mass in the occupied build volume, which is a simplification [Inference].

#### Partial Builds Versus Waiting

Running a partly filled build spreads fixed costs over few parts. The break-even decision is to compare the extra cost per part from running now, $C_{fixed}/N_{now} - C_{fixed}/N_{full}$, with the cost of delaying delivery while waiting for more parts. Many operations set a minimum fill threshold and a maximum waiting time.

---

### Process Constraints on Placement

| Constraint | Reason | Typical guidance (indicative) |
| --- | --- | --- |
| Minimum gap between parts | Heat from fused regions conducts into adjacent powder and sinters a shell, which can fuse neighbors | A few millimetres for polyamides, larger for thick parts and for processes prone to thermal bleed [Unverified: follow machine software and supplier rules] |
| Margin from chamber walls | Edge zones are cooler and can have less uniform exposure | Roughly several millimetres to a centimetre or more [Unverified] |
| Powder buffer at the bottom | Early layers need a thermally stable bed and the base region is influenced by the build platform | Set by machine software, often tens of millimetres [Unverified] |
| Powder cover at the top | Top layers of the cake still cool relatively quickly | Set by machine software [Unverified] |
| Powder escape openings | Trapped powder in hollow parts is hard to remove and may sinter into a solid mass | Several millimetres per hole (often quoted around 3-5 mm), more or larger holes for large cavities [Unverified] |
| Clearance for assemblies printed in place or nested inside cavities | Moving parts must not fuse | Sub-millimetre to about a millimetre, grade and process dependent [Unverified] |
| Coupon positions | Quality verification needs representative locations | Defined by the quality plan |
| Identification features | Parts must be traceable after depowdering | Embossed or engraved IDs, tags, or numbered layouts |

#### Thermal Reach of Fused Regions

Heat spreads into the surrounding powder over a distance on the order of:

$$\ell \approx \sqrt{\alpha\,t}$$

where $\alpha = k/(\rho c_p)$ is the thermal diffusivity of the powder. Loose polymer powder is a poor conductor. Taking $\alpha \approx 1.3\times10^{-7}$ m²/s as an illustrative value, heat penetrates about $\sqrt{1.3\times10^{-7}\times 600} \approx 8.8$ mm in 10 minutes and about $\sqrt{1.3\times10^{-7}\times 3600} \approx 21.6$ mm in one hour. This is an order-of-magnitude estimate [Inference], but it shows why neighbors within a few millimetres interact thermally, and why very hot or very large parts need extra spacing.

---

### Orientation Versus Packing

Orientation and nesting pull in different directions. Dense packing favors orientations that minimize bounding volume. Quality favors orientations that protect critical features. A practical sequence is to **orient for function first, then nest**.

| Factor | Effect of orientation | Consequence for nesting |
| --- | --- | --- |
| Mechanical anisotropy | Layer-to-layer (Z) strength and elongation are usually lower than in-plane values | Load-bearing directions should lie in the XY plane, which may add height |
| Stair-stepping | Sloped surfaces show layer steps | See formula below |
| Dimensional accuracy | Shrinkage and growth differ between XY and Z | Critical dimensions should be oriented where machine scaling factors are well known |
| Warpage | Large flat sections can curl when they cool unevenly | Tilt large plates or place them in thermally stable zones |
| Build height | Tall orientations increase layer count | Prefer low, wide orientations when function permits |
| Feature resolution | Thin walls and small holes resolve differently in different directions | Orient thin features consistently |
| Powder removal | Cavities need drainage paths | Orient hollow parts so openings face accessible directions |

For a surface inclined at angle $\alpha$ from the horizontal, the maximum cusp deviation of the stair-step profile is approximately:

$$h_{c} \approx t\cos\alpha$$

where $t$ is layer thickness. The deviation vanishes for vertical walls ($\alpha=90°$) and is largest for near-horizontal slopes, though in those cases the steps become very wide and shallow. Powder particle size and adhesion partially mask the effect in practice [Inference].

---

### Thermal Effects of Nesting

#### Layer Fill and Heat Load

The layer fill fraction $\phi(z)$ is the fused area in a layer divided by the bed area. Its variation along Z determines how much the thermal load changes during the build.

$$\phi(z) = \frac{A_{fused}(z)}{X\,Y} \qquad CV_\phi = \frac{\sigma_\phi}{\bar{\phi}}$$

where $\sigma_\phi$ and $\bar{\phi}$ are the standard deviation and mean of $\phi$ over all layers. A low coefficient of variation means a steady thermal load. Targets depend on machine and material [Unverified].

| Situation | Thermal consequence |
| --- | --- |
| Very small fused area in a layer (short layer time) | Heat accumulates locally because the surface is re-exposed before it cools, causing growth and surface defects |
| Very large fused area in a layer (long layer time) | The surface cools toward the crystallization onset before re-exposure, raising curl risk and weakening interlayer bonding |
| Sudden changes in $\phi(z)$ | Temperature transients and visible property or dimension steps at the transition height |
| Large solid part directly above a small part | Heat conducted downward can cause growth on downward-facing surfaces [Inference] |

Staggering large cross-sections in Z, and avoiding stacking massive parts directly above delicate ones, tends to smooth the load.

#### Position-Dependent Thermal History

| Position | Thermal difference | Result |
| --- | --- | --- |
| Center of the bed | Most uniform, shielded by surrounding powder | Often the preferred zone for critical parts |
| Edges and corners | Cooler, more heat loss. In galvanometer-scanned laser systems the beam also strikes at a more oblique angle [Unverified: depends on optics and calibration] | Higher curl and property variation risk |
| Bottom of the cake (built first) | Sits at bed temperature for the entire build plus the cool-down | Longer thermal exposure, more powder aging in that region |
| Top of the cake | Short time at bed temperature | Faster cooling, possibly different crystallinity |

The time that powder at layer $k$ spends hot during the build is approximately:

$$t_{exp}(k) \approx \left(N_L - k\right) t_{layer}$$

Parts built first accumulate the longest exposure. This explains why properties and powder condition can differ between the top and bottom of a build.

#### Mass and Cool-Down

A dense, tall cake has more thermal mass and cools slowly, because loose powder is a poor conductor. The characteristic cooling time of a slab of half-thickness $L$ scales as:

$$\tau \approx \frac{4L^2}{\pi^2\alpha}$$

Reducing the build height reduces cooling time strongly because of the squared dependence. This is an idealized estimate, and active cooling and machine design change real values [Inference].

#### Material Notes

| Material | Nesting-relevant behavior (indicative) |
| --- | --- |
| PA12 | Forgiving thermal behavior. Standard spacing rules work well and dense nesting is common |
| PA11 | Similar to PA12, with slightly higher process temperatures. Ductility depends on good thermal stability across the build |
| TPU | Soft parts are damaged by aggressive depowdering. Sticky powder encourages fusing of close neighbors, so generous gaps and gentle access help |
| PP | Strong crystallization shrinkage raises warpage risk. Avoid large flat sections and unstable thermal zones |
| PEEK | Very high bed temperatures. Powder reuse is conservative and expensive, so high packing density strongly improves economics, but thermal uniformity limits where parts may be placed [Inference] |

---

### Nesting Algorithms and Software

#### Problem Formulation

Optimal 3D irregular packing is an NP-hard problem, so practical tools use heuristics. A typical objective and constraint set is:

$$\min\; w_1 H_{used} + w_2 N_{builds} + w_3\,CV_\phi + w_4\,\Phi_{pen}$$

subject to

$$d\left(P_i, P_j\right) \ge d_{min}\quad\forall\, i\neq j$$

and each part $P_i$ lying entirely inside the allowed volume (chamber minus margins). Here $\Phi_{pen}$ lumps penalty terms such as parts outside qualified zones or violating orientation limits. The distance constraint is commonly implemented by growing each part by half the gap and testing for overlap, which is a Minkowski sum with a ball $B_r$ of radius $r=d_{min}/2$:

$$\left(P_i \oplus B_{r}\right)\cap\left(P_j \oplus B_{r}\right)=\emptyset$$

#### Common Approaches

| Method | Idea | Strength | Weakness |
| --- | --- | --- | --- |
| Bounding-box packing | Treat each part as a box and pack boxes | Very fast, simple | Wastes space for non-compact parts |
| Oriented bounding box (OBB) | Rotate to the tightest box before packing | Better than axis-aligned boxes | Still ignores concavity |
| Voxel-based placement | Rasterize parts and the chamber into a grid and test occupancy | Handles complex shapes and nested placement | Memory and time scale with resolution |
| Extreme-point and bottom-left heuristics | Place each part at the lowest feasible corner or position | Fast, widely used | Quality depends on sorting order |
| No-fit polyhedron methods | Compute exact positions where two parts touch | Exact contact | Computationally heavy in 3D |
| Genetic algorithms or simulated annealing | Search over orders and orientations | Can escape poor local optima | Slow, parameter sensitive |
| Physics or gravity-based settling | Simulate parts falling and settling | Good for irregular mixes | Needs careful constraint handling |

The voxel grid size grows quickly with resolution. For a 340 × 340 × 600 mm chamber, a 2 mm voxel gives $170\times170\times300 = 8.67$ million voxels, and a 1 mm voxel gives 69.36 million.

Commercial tools that provide nesting or auto-packing include Materialise Magics, Autodesk Netfabb, HP 3D Build Manager, EOS EOSPRINT, and Formlabs PreForm, among others [Unverified: feature sets vary by version and licensing].

#### Typical Workflow

```mermaid
flowchart TD
    A[Import parts and print list] --> B[Group by material, parameter set and layer height]
    B --> C[Choose orientation per part for critical surfaces and anisotropy]
    C --> D[Define constraints for spacing, margins, coupons and qualified zones]
    D --> E[Run automated nesting to minimize height and number of builds]
    E --> F{Checks pass for collisions, layer fill profile and powder escape}
    F -- No --> G[Adjust orientation, spacing, add fillers or split the build]
    G --> E
    F -- Yes --> H[Slice and export the job]
    H --> I[Build, cool and depowder]
    I --> J[Inspect parts and coupons and log the layout]
    J --> K[Update nesting rules]
    K --> D
```

---

### Special Nesting Strategies

#### Parts Inside Parts

Hollow parts such as housings, tubes, and shells have volume that can host smaller parts. This can raise density substantially, but it adds risks:

- The inner part must be separated from the cavity wall by the minimum gap, and tolerance for growth on the cavity-facing surfaces must be included.
- Both the inner part and the cavity must be reachable for powder removal through openings.
- A failure of the outer part (warpage, crack) can ruin the nested part.
- Inner parts experience a different thermal environment than free-standing parts [Inference].

#### Batch Grouping

Group parts with similar properties in the same build:

- Same material, powder batch, layer thickness, and parameter set.
- Similar heights, so the used height is set by many parts and not one tall outlier.
- Similar cross-section profiles, to keep $\phi(z)$ smooth.
- Similar post-processing paths (dyeing, smoothing, coating) to simplify batch handling.

#### Filler and Dummy Parts

When a build has too few production parts, low-cost filler geometry can stabilize the thermal load or fill the footprint. Fillers increase fused area and powder usage, so they are only worthwhile when they prevent a quality problem rather than just raising the density figure [Inference].

#### Qualified Zones and Coupons

For quality-critical work, define zones inside the chamber where properties have been verified, and place critical parts only there. Include witness coupons at fixed positions (for example center, corners, bottom, and top) and orientations (XY, XZ, and ZX tensile bars) so that variation across the build can be monitored over time.

---

### Depowdering, Handling, and Post-Processing

Nesting affects everything downstream of the build:

| Issue | Cause | Mitigation |
| --- | --- | --- |
| Parts fused together at contact points | Gaps too small or heat accumulation | Increase spacing, avoid very thick parts near each other |
| Damage during unpacking | Dense or interlocked arrangement, delicate features | Leave tool access, avoid stacking fragile parts below heavy ones |
| Trapped powder | Cavities without escape paths | Add and orient openings, check cavity connectivity before placement |
| Lost parts or mix-ups | Many similar parts in one cake | Emboss IDs, keep a numbered layout, use tags |
| Long depowdering time | High density with small gaps | Balance density against labor cost |
| Heavy part cake | Large powder mass | Use handling equipment (cake mass can reach tens of kilograms) |
| Batch post-processing problems | Mixed sizes | Group similar parts for dyeing, tumbling, and smoothing |

---

### Quality Control and Qualification

- **Position studies:** build coupons across the volume and map mechanical properties and dimensions to position. Use the results to define qualified zones.
- **Layout traceability:** store the nesting layout, orientations, and coupon positions with each build record.
- **Representative qualification builds:** qualification builds should have a packing density and layer fill profile similar to production builds, because thermal mass and heat load change with density. A significant change in nesting strategy may need re-qualification [Inference].
- **Control charts:** track dimensions and coupon properties by position to detect drift in thermal behavior.

---

### Design for Nesting

- Consolidate small assemblies into one part to avoid many tiny parts that nest poorly.
- Orient designs so that flat sections can sit at a modest angle and critical surfaces avoid downward-facing and near-horizontal slopes.
- Add powder escape holes in the design stage, not at nesting time.
- Replace solid masses with lattice or hollowed regions, taking care that powder can be removed.
- Standardize part families (similar heights and wall thickness) to simplify batching.
- Include handling features such as small tabs, chamfers, or flats where they do not harm function.

---

### Example

A cost model compares a loosely nested build with a dense one for the same 200 parts, using a simplified single-chamber model.

```python
AREA_MM2 = 340 * 340        # build footprint
LAYER_MM = 0.1
LAYER_TIME_S = 14.0         # constant per-layer time (recoat, heat, scan)
WARMUP_H = 1.5
MACHINE_RATE = 25.0         # USD per machine hour
POWDER_PRICE = 60.0         # USD per kg of virgin powder
BULK_DENSITY = 0.45         # g/cm^3 (loose powder)
PART_DENSITY = 1.0          # g/cm^3 (fused part)
REFRESH = 0.5               # quality-driven virgin fraction of the charge
LOSS_G = 400.0              # powder lost per build
HANDLING_COST = 60.0        # USD per build
POST_COST_PER_PART = 2.0    # USD per part

N_PARTS = 200
PART_VOL_CM3 = 25.0

def evaluate(name, height_mm, cooldown_h):
    total_vol = N_PARTS * PART_VOL_CM3                         # cm^3
    rho_eff = total_vol * 1000.0 / (AREA_MM2 * height_mm)
    layers = round(height_mm / LAYER_MM)
    print_h = layers * LAYER_TIME_S / 3600.0
    machine_h = WARMUP_H + print_h + cooldown_h
    consumed_g = total_vol * PART_DENSITY + LOSS_G
    charge_g = AREA_MM2 * height_mm / 1000.0 * BULK_DENSITY    # powder in occupied volume
    virgin_g = max(consumed_g, REFRESH * charge_g)
    waste_g = virgin_g - consumed_g
    cost = (machine_h * MACHINE_RATE
            + virgin_g / 1000.0 * POWDER_PRICE
            + HANDLING_COST
            + POST_COST_PER_PART * N_PARTS)
    per_part = cost / N_PARTS
    print(f"{name}: rho_eff={rho_eff:.1%}, layers={layers}, "
          f"machine_h={machine_h:.2f}, virgin_kg={virgin_g/1000:.2f}, "
          f"waste_kg={waste_g/1000:.2f}, cost/part={per_part:.2f}")
    return per_part

loose = evaluate("Loose nesting", height_mm=300, cooldown_h=12.0)
dense = evaluate("Dense nesting", height_mm=200, cooldown_h=8.0)
print(f"Cost reduction per part: {1 - dense / loose:.1%}")
```

**Output**

```text
Loose nesting: rho_eff=14.4%, layers=3000, machine_h=25.17, virgin_kg=7.80, waste_kg=2.40, cost/part=7.79
Dense nesting: rho_eff=21.6%, layers=2000, machine_h=17.28, virgin_kg=5.40, waste_kg=0.00, cost/part=6.08
Cost reduction per part: 21.9%
```

In the loose build, the quality-driven refresh quantity (7.80 kg) exceeds the mass-balance minimum (5.40 kg), so about 2.4 kg of powder becomes waste. In the dense build, the mass balance sets the virgin demand and no refresh surplus arises. All inputs are illustrative and do not form a validated parameter set.

A second script packs rectangular part footprints in one layer with a minimum gap, using a first-fit shelf heuristic.

```python
def shelf_pack(parts, bed_w, bed_d, gap):
    """First-fit shelf packing of rectangles (name, w, d) with a minimum gap."""
    shelves = []   # each shelf: {"y": start, "h": height, "x": next free x}
    placed = []
    for name, w, d in sorted(parts, key=lambda p: (-p[2], -p[1])):
        spot = None
        for s in shelves:
            if d <= s["h"] and s["x"] + w <= bed_w:
                spot = (s["x"], s["y"])
                s["x"] += w + gap
                break
        if spot is None:
            y = shelves[-1]["y"] + shelves[-1]["h"] + gap if shelves else 0.0
            if y + d > bed_d or w > bed_w:
                placed.append((name, None))
                continue
            shelves.append({"y": y, "h": d, "x": w + gap})
            spot = (0.0, y)
        placed.append((name, spot))
    used_d = max(s["y"] + s["h"] for s in shelves)
    return placed, used_d

parts = [("A", 60, 40), ("B", 50, 30), ("C", 40, 40),
         ("D", 30, 30), ("E", 30, 20), ("F", 20, 20)]
BED_W, BED_D, GAP = 110, 110, 5

placed, used_d = shelf_pack(parts, BED_W, BED_D, GAP)
for name, spot in placed:
    print(f"{name}: x={spot[0]:.0f}, y={spot[1]:.0f}")

total_area = sum(w * d for _, w, d in parts)
print(f"Used depth: {used_d:.0f} mm of {BED_D} mm")
print(f"Layer area fill (used strip): {total_area / (BED_W * used_d):.1%}")
print(f"Layer area fill (whole bed): {total_area / (BED_W * BED_D):.1%}")
```

**Output**

```text
A: x=0, y=0
C: x=65, y=0
B: x=0, y=45
D: x=55, y=45
E: x=0, y=80
F: x=90, y=45
Used depth: 100 mm of 110 mm
Layer area fill (used strip): 67.3%
Layer area fill (whole bed): 61.2%
```

This toy example uses bounding rectangles, a single layer, and an already margin-reduced bed. Real nesting software works on full 3D meshes or voxel models and adds orientation search, Z stacking, and thermal checks.

---

### Troubleshooting

| Observation | Possible cause | Typical response |
| --- | --- | --- |
| Neighboring parts fused together | Gap too small, heat accumulation | Increase spacing or reduce the thickness of adjacent massive sections |
| Parts at the edges curl or are less accurate | Cold edge zones | Move critical parts inward, increase wall margin |
| Property differences between top and bottom of the build | Different thermal exposure ($t_{exp}$ varies with $k$) | Define qualified Z ranges and place critical parts there |
| Dimensional growth on downward-facing surfaces | Heat accumulation under large overlying sections | Stagger large cross-sections, add spacing, adjust scaling or compensation |
| High powder waste | Sparse builds with a high quality-driven refresh rate | Raise effective density, pool jobs, or refresh policy review |
| Build takes longer than predicted | Used height higher than planned, or scan time under-estimated | Reduce height, rebalance layers, update the time model |
| Recoater streaks near tall thin parts | Curl or protrusions | Reorient, add stabilizing geometry, correct thermal cause |
| Depowdering damage | Delicate parts packed tightly | Increase gaps for access, place fragile parts in accessible positions |
| Trapped powder | No or poorly oriented escape openings | Add openings and re-check cavity connectivity |

---

### Safety Notes

- Fine polymer powders are combustible dusts. Follow machine manufacturer guidance and applicable standards (for example NFPA 652 and NFPA 660 in the United States or ATEX in the European Union).
- Part cakes can be heavy and warm, so use handling equipment and allow adequate cool-down.
- Use respiratory protection, gloves, and ventilation or extraction during unpacking and depowdering.

**Conclusion**

Nesting converts a collection of parts into a productive build. Because layer overhead dominates build time, the main economic goal is to fill the XY footprint and keep the used height low, while the main quality goals are to keep gaps adequate, keep layer fill smooth along Z, and place critical parts in qualified zones. Packing density is limited by spacing, margins, powder removal needs, orientation requirements, and thermal behavior, and each of these trades density against quality or labor cost. Effective practice combines orientation for function, automated nesting with explicit constraints, consistent layouts for qualification, and measured feedback from coupons and inspection. Numeric guidance in this reference is indicative, and the validated rules for the specific machine, powder, and part family are the authoritative reference.

**Related Topics**

- Build orientation and its effect on anisotropy, surface finish, and accuracy
- Sintering window and thermal management in polymer PBF
- Powder aging, refresh rates, and reuse strategies
- Thermal bleed and growth compensation in agent-based fusion
- 3D irregular packing algorithms and optimization heuristics
- Depowdering, media blasting, and automated powder removal
- Witness coupons, qualified build zones, and statistical process control
- Design for powder removal: escape holes, lattices, and hollowing
- Build time estimation and production scheduling for polymer PBF
- Cost modeling for additive manufacturing production