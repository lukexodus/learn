## Polymer Powder Bed Fusion Design Rules


### Scope and Process Context

Polymer powder bed fusion (PBF) is the ISO/ASTM 52900 additive manufacturing category in which thermal energy selectively fuses regions of a bed of polymer powder. Each layer of powder is spread over the previous one, a heat source fuses the cross-section, and the build platform lowers to receive the next layer. The main implementations are:

- **Selective Laser Sintering (SLS):** A CO₂ laser (wavelength about 10.6 µm) scans each cross-section and sinters or melts the powder. Fiber or diode lasers are used in some newer systems.
- **Multi Jet Fusion (MJF):** An inkjet array deposits a fusing agent (and a detailing agent at contours) onto the powder bed, and an infrared lamp sweeps across to fuse the printed regions. MJF is an HP trade name.
- **High Speed Sintering (HSS) and Selective Absorption Fusion (SAF):** Similar agent-and-lamp approaches that use an infrared absorber printed onto the powder.
- **Selective Laser Melting of polymers and related variants:** Include higher-temperature systems for PEEK, PEKK, and other high-performance polymers.

The dominant material is polyamide 12 (PA12, nylon 12), followed by PA11, glass-filled and carbon-filled polyamides, polypropylene (PP), TPU, and high-performance polymers such as PEEK and PEKK.

Design rules for polymer PBF follow from the physics of the process:

- **Powder-supported geometry:** Unfused powder surrounds and supports the part, so overhangs and complex internal geometry usually need no dedicated support structures.
- **Thermal management:** The powder bed is held just below the polymer's melting or crystallization onset. Nonuniform cooling causes warping, curling, and shrinkage.
- **Powder entrapment:** Unfused powder inside closed cavities cannot be removed, and fine channels clog.
- **Thermal bleed (sintering growth):** Heat conducts into adjacent powder, growing features and closing small gaps and holes.
- **Powder aging and reuse:** Powder exposed to heat degrades, which affects surface finish and properties. Machines are run with a blend of fresh and recycled powder (the refresh rate).
- **Layer thickness and particle size:** Typical layer thickness is about 0.08–0.12 mm, and typical powder particle size is about 50–60 µm for PA12. These set the lower limit of feature resolution.

> All numeric values below are typical starting points for commercial polyamide systems. Actual behavior varies with machine, material, powder condition, orientation, build packing, and post-processing. Validate critical features with test coupons and follow the manufacturer's design guide.

**Key Points**

- Powder acts as the support, so designers gain freedom, but must provide escape paths for powder and avoid features that warp or fuse shut.
- Wall thickness, hole size, and gap size are limited by thermal bleed and powder removal, not by nozzle or spot size alone.
- Orientation and part placement in the build volume affect accuracy, mechanical properties, and surface finish, though anisotropy is milder than in material extrusion.

---

### Governing Process Parameters

| Parameter | Symbol | Typical range (polyamide systems) |
| --- | --- | --- |
| Layer thickness | $h$ | 0.08 – 0.12 mm (some systems up to 0.15 mm) |
| Laser spot diameter (SLS) | $d_s$ | About 0.3 – 0.5 mm |
| Powder particle size (PA12) | $d_p$ | About 50 – 60 µm (mean) |
| Bed temperature | $T_b$ | Just below melt onset (about 160 – 180 °C for PA12) [Unverified: machine-specific] |
| Powder refresh rate | $r$ | Often 20 – 50% fresh powder per build [Unverified: varies by material and vendor] |

**Energy density.** For laser sintering, the volumetric energy density delivered to the powder is commonly expressed with the Andrew number:

$$E_A = \frac{P}{v \cdot s_h}$$

Here $P$ is laser power, $v$ is scan speed, and $s_h$ is the hatch spacing. The unit is energy per unit area, and some authors divide by layer thickness to obtain a volumetric energy density:

$$E_V = \frac{P}{v \cdot s_h \cdot h}$$

Too little energy leaves porous, weak parts with poor layer bonding. Too much energy produces thermal bleed, dimensional growth, degraded powder, and surface roughness.

**Layer count.** For a part of height $H$:

$$N = \frac{H}{h}$$

Print time in PBF is driven mostly by build height (number of layers and recoating) rather than by the volume of each part, so packing the build volume densely is economical.

**Stair-step error.** For a surface inclined at angle $\alpha$ from the horizontal, the maximum deviation from the ideal surface is approximately:

$$c = h\cos\alpha$$

With $h$ near 0.1 mm, stair-stepping is small compared with material extrusion but still contributes to the grainy, matte finish together with powder particle size.

**Thermal bleed (sintering growth).** Conduction into surrounding powder fuses a thin shell of powder to each surface, growing external dimensions and shrinking holes and gaps by a few tenths of a millimeter. A first-order estimate of the thermal diffusion length is:

$$\delta \approx \sqrt{\alpha_{th}\, t}$$

where $\alpha_{th}$ is the thermal diffusivity of the powder bed and $t$ is the time the region remains hot. Powder beds have low thermal diffusivity, so bleed is limited to a fraction of a millimeter, but it is large relative to fine features. This is an order-of-magnitude scaling argument only.

---

### Part Orientation and Build Placement

Orientation matters less than in extrusion or vat processes because no supports are needed, but it still affects accuracy, strength, surface finish, warping, and build height.

**Orientation rules**

- Minimize build height (Z) where possible, since recoating time per layer dominates print time. Lay long parts flat or tilt them to fit the footprint.
- Orient critical flat surfaces in the XY plane or vertical. Flat surfaces tilted at shallow angles show stair-stepping, and the downward-facing surface of an unsupported region is rougher because of powder sintering from below.
- Avoid large flat surfaces parallel to the recoater direction, which can cause recoating issues and curl. Tilting large flat plates by a few degrees helps some systems. [Inference: system-dependent]
- Place critical bores so their axes lie along the direction that gives the best roundness (typically vertical, Z).
- Mechanical properties in polyamide PBF are anisotropic, usually with lower elongation and strength in Z than in XY, and the difference depends on the material and machine. [Unverified as a universal number]
- Keep thin, tall features away from the edges of the build volume where thermal gradients are higher.
- Avoid placing parts directly above one another with small gaps. Maintain spacing so heat does not bridge between parts.
- Give each part enough spacing from its neighbors to avoid fusing. Typical spacing is about 3–5 mm or more, with vendor recommendations as the reference.

| Feature | Orientation consideration |
| --- | --- |
| Long thin part | Flat or at a low angle, to minimize height and reduce warping |
| Flat plate | Slight tilt where possible, or add ribs to resist curl |
| Critical bore | Axis along Z for roundness, with powder-removal access |
| Cosmetic surface | Vertical or upward-facing, and away from the downward face |
| Snap-fit or living hinge | Flex axis lying in the XY plane, so the loading direction is along the layers |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 280" width="560" height="280" role="img">
<title>Powder Bed Fusion Layer Cycle (svg_diagram)</title>
<rect x="0" y="0" width="560" height="280" fill="#ffffff" />
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Powder Bed Fusion Layer Cycle (svg_diagram)</text>
<rect x="150" y="90" width="200" height="130" fill="#eef1f4" stroke="#333333" />
<rect x="190" y="130" width="120" height="60" fill="#9aa5b1" stroke="#333333" />
<text x="210" y="165" font-family="sans-serif" font-size="12" fill="#111111">Fused part</text>
<text x="170" y="112" font-family="sans-serif" font-size="12" fill="#111111">Unfused powder (supports part)</text>
<rect x="70" y="80" width="60" height="140" fill="#cbd2d9" stroke="#333333" />
<text x="62" y="236" font-family="sans-serif" font-size="12" fill="#111111">Feed bed</text>
<rect x="370" y="80" width="60" height="140" fill="#cbd2d9" stroke="#333333" />
<text x="360" y="236" font-family="sans-serif" font-size="12" fill="#111111">Overflow</text>
<line x1="250" y1="40" x2="250" y2="88" stroke="#c0392b" stroke-width="2" />
<polygon points="250,92 244,80 256,80" fill="#c0392b" />
<text x="262" y="56" font-family="sans-serif" font-size="12" fill="#c0392b">Laser or lamp energy</text>
<line x1="150" y1="84" x2="350" y2="84" stroke="#333333" stroke-width="3" />
<text x="152" y="76" font-family="sans-serif" font-size="12" fill="#111111">Recoater</text>
<line x1="250" y1="232" x2="250" y2="262" stroke="#333333" stroke-width="1.5" />
<polygon points="250,266 245,254 255,254" fill="#333333" />
<text x="262" y="258" font-family="sans-serif" font-size="12" fill="#111111">Platform lowers one layer</text>
</svg>

---

### Wall Thickness and Minimum Feature Size

Minimum feature sizes in PBF are set by laser spot or agent resolution, powder particle size, and thermal bleed.

**Rules**

- **Supported walls** (attached along their length) can often be produced as thin as about 0.6–0.8 mm in PA12, and some vendors quote values near 0.5 mm for MJF. Below this, walls are fragile and may be incomplete.
- **Unsupported walls** (free-standing or attached on one edge) should be at least about 0.8–1.0 mm.
- **Structural walls** in functional parts should typically be at least 1.0–2.0 mm to survive depowdering and use.
- **Maximum recommended thickness** is often limited to avoid excessive heat retention. Very thick solid sections develop a hot core, which causes sink, warping, and powder degradation. Hollow or lattice interiors are preferred. [Inference: vendor guidance varies]
- Keep wall thickness as uniform as practical to balance cooling.
- Use ribs and gussets to stiffen thin walls and large flat plates instead of adding bulk.
- Free-standing pins and posts should be at least about 0.8–1.0 mm in diameter, with height-to-diameter ratios kept moderate so they survive cleaning.

| Feature | Typical minimum | Preferred |
| --- | --- | --- |
| Supported wall | 0.6 – 0.8 mm | 1.0 – 1.5 mm |
| Unsupported wall | 0.8 – 1.0 mm | 1.5 mm or more |
| Structural wall | 1.0 mm | 1.5 – 3.0 mm |
| Pin or post diameter | 0.8 mm | 1.0 – 1.5 mm |
| Embossed detail (height) | 0.3 – 0.5 mm | 0.5 – 1.0 mm |
| Engraved detail (depth) | 0.3 – 0.5 mm | 0.5 – 1.0 mm |
| Gap between features | 0.5 – 0.8 mm | 1.0 mm or more |

**Example: wall growth.** A designed 1.0 mm wall can print about 0.1–0.3 mm thicker because of thermal bleed. A designed 0.5 mm gap between two walls can close partially or completely. Calibrate with test coupons before committing to tight spacing.

---

### Powder Removal, Hollowing, and Escape Holes

Because the part is buried in loose powder, any closed cavity retains unfused powder. Hollowing reduces mass, material cost, and heat accumulation, but every hollow must be vented.

**Rules**

- Include at least **two escape holes** in any hollow or enclosed cavity so powder can pour out and air can enter. Two holes on opposite ends help flow, and a single hole can work poorly for fine powder.
- Typical escape hole diameter is about 3.5–5 mm or larger, with larger holes for more complex or larger cavities. Vendor minimums are commonly in the range of 3–5 mm. [Unverified: varies by vendor and powder]
- Place holes in non-cosmetic locations, and plan for plugging if the part must be sealed. A sealed part can retain residual powder, so confirm cleanliness first.
- Keep hollow wall thickness at least about 2–3 mm so the shell survives depowdering and use. [Inference: rule of thumb]
- Avoid long, narrow blind channels. Powder packs into them and is difficult to remove with compressed air.
- For internal channels, use diameters of at least about 3–5 mm for short straight paths, and larger for long or curved ones. Channels smaller than this risk blockage by sintered powder.
- Prefer smooth, large-radius bends in channels rather than sharp corners, which trap powder.
- Lattice and open-cell structures must have cell openings large enough for powder removal, typically at least about 3–5 mm, with all cells connected to an exit path.
- Captured or loose powder also affects weight and function. Measure trapped powder in functional assemblies where mass matters.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 260" width="560" height="260" role="img">
<title>Escape Hole Placement (svg_diagram)</title>
<rect x="0" y="0" width="560" height="260" fill="#ffffff" />
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Escape Hole Placement (svg_diagram)</text>
<rect x="60" y="60" width="160" height="150" fill="#cbd2d9" stroke="#333333" />
<rect x="85" y="85" width="110" height="100" fill="#eef1f4" stroke="#333333" />
<text x="97" y="140" font-family="sans-serif" font-size="12" fill="#111111">Trapped powder</text>
<text x="60" y="232" font-family="sans-serif" font-size="12" fill="#c0392b">Closed: powder cannot exit</text>
<rect x="330" y="60" width="160" height="150" fill="#cbd2d9" stroke="#333333" />
<rect x="355" y="85" width="110" height="100" fill="#eef1f4" stroke="#333333" />
<rect x="380" y="55" width="30" height="10" fill="#ffffff" stroke="#333333" />
<rect x="430" y="205" width="30" height="10" fill="#ffffff" stroke="#333333" />
<text x="365" y="140" font-family="sans-serif" font-size="12" fill="#111111">Powder can exit</text>
<text x="330" y="232" font-family="sans-serif" font-size="12" fill="#111111">Two holes, 3.5 mm or larger</text>
</svg>

---

### Holes, Channels, and Clearances

**Holes**

- Holes shrink because of thermal bleed and powder sintering inside them. A designed 1.0 mm hole may print at 0.7 mm or smaller. Minimum reliable hole diameters are usually about 1.0–1.5 mm for through holes, and larger for deep holes.
- Use a diameter compensation determined from a test coupon, and ream or drill critical holes after printing.
- Long holes are harder to clear. Limit the length-to-diameter ratio for small holes, and clear them with compressed air or media blasting.
- Horizontal holes do not need teardrop profiles, because powder supports the crown. Larger horizontal holes can still show slight sag or rougher downward-facing surfaces.

**Clearances**

| Fit type | Typical clearance (per side) | Notes |
| --- | --- | --- |
| Sliding / moving parts | 0.3 – 0.5 mm | Requires calibration |
| Snug location fit | 0.2 – 0.3 mm | Material and machine dependent |
| Press fit | −0.05 to −0.15 mm (interference) | Calibrate, material creeps |
| Print-in-place gap | 0.4 – 0.7 mm or more | Must exceed thermal bleed and allow powder exit |
| Captive / interlocked parts | 0.5 mm or more | Also need powder escape paths |

**Design rules**

- Minimum gap between moving parts should be larger than expected thermal bleed, typically at least 0.4–0.5 mm.
- Print-in-place mechanisms (chains, hinges, gears) are well suited to PBF because of powder support, but both clearance and powder removal must be designed in.
- Add generous lead-in chamfers to mating features.
- Do not rely on nominal CAD dimensions for fits. Print a graded-clearance coupon on the same machine and material.

---

### Dimensional Accuracy, Shrinkage, and Warping

Typical dimensional accuracy for polyamide PBF is on the order of ±0.2–0.3 mm or about ±0.3% of the dimension, whichever is greater, though high-quality machines and calibrated builds do better. [Unverified: vendor- and machine-specific]

**Sources of dimensional error**

- **Thermal shrinkage on cooling:** The part contracts as it cools from the bed temperature. Machine software applies scale factors per axis, because shrinkage differs between XY and Z.
- **Thermal bleed:** External features grow and holes shrink.
- **Crystallization shrinkage:** Semicrystalline polymers such as PA12 shrink as they crystallize, and nonuniform cooling causes distortion.
- **Position in the build volume:** Temperature and shrinkage vary across the bed, so edges and top regions differ from the center.
- **Powder condition:** Aged powder alters shrinkage and surface quality.

**Thermal strain estimate.** The thermal contraction strain from solidification temperature to room temperature is approximated by:

$$\varepsilon \approx \alpha\,\Delta T$$

where $\alpha$ is the coefficient of thermal expansion and $\Delta T$ is the temperature drop. Typical shrinkage for polyamide PBF parts is on the order of a few percent in total once crystallization is included, with the exact value dependent on material and process. [Unverified: material-specific]

**Design rules to limit warping**

- Keep wall thickness uniform. Thick-to-thin transitions cool at different rates and distort.
- Avoid large flat thin plates. They curl, particularly near the top of the build. Add ribs, curvature, or corrugation.
- Fillet internal and external corners with a radius of at least about 1–2 mm to relieve stress and reduce cracking and curl.
- Avoid very long, thin parts in the Z direction, which are prone to bending.
- Distribute mass evenly over the build volume and avoid isolated large solid blocks that retain heat.
- Compensate with scaling factors when tight tolerances apply across large dimensions. Many systems and software packages allow this.

---

### Overhangs, Unsupported Features, and Surface Quality

Powder supports overhangs, so unsupported angles are not limited as in extrusion. Some limits still apply.

- Downward-facing surfaces are rougher than upward-facing surfaces because powder sinters onto them from below and the thermal gradient is different.
- Large horizontal overhanging surfaces can show sink or curl because there is no underlying solid to dissipate heat. Avoid large flat undersides if cosmetics matter.
- Thin horizontal features at the top of the build are prone to warp.
- Thin features at shallow angles may be undersized or incomplete because of limited energy penetration.

**Typical surface roughness** for as-printed polyamide PBF parts is on the order of $R_a \approx$ 6–15 µm, with a grainy, matte finish. [Unverified: depends on machine, powder, orientation, and measurement method] Smoother surfaces need post-processing.

**Design implications**

- Orient cosmetic or tight-tolerance surfaces vertically or facing upward.
- Keep functional sliding or sealing surfaces away from downward-facing regions.
- Avoid very fine texture or text on downward faces.
- Allow extra material where post-process smoothing, machining, or dyeing will remove or alter the surface.

---

### Text, Embossing, and Surface Detail

- Use bold sans-serif fonts. Fine serifs fill in because of thermal bleed.
- Stroke width should be at least about 0.8–1.0 mm.
- Letter height of at least about 4–5 mm is generally legible, and larger is better on rough or downward faces.
- Raised (embossed) text of about 0.5–1.0 mm height reads better than engraved text, and engraved text should be at least about 0.5 mm deep and 0.8 mm wide.
- Orient text on vertical or upward-facing surfaces.
- Avoid very fine textures, knurling, and sharp V-grooves smaller than the laser spot or feature resolution.
- Dyed parts (common for PA12) increase contrast between raised text and background, but dye does not fill in unreadable detail.

---

### Fasteners, Threads, and Assembly Features

- **Printed threads:** Practical in larger sizes and coarse pitches (about M8 and above), with added clearance on the mating thread. Fine threads are poorly formed and fragile. Tap or use inserts for small fasteners.
- **Heat-set inserts and press-in inserts:** Well suited to PA12 and other polyamides. Follow the insert manufacturer's recommended hole size and depth, and provide at least 2 mm of surrounding wall.
- **Self-tapping screws:** Work reasonably in polyamide. Use pilot holes sized for the material, bosses with outer diameter at least about 2× hole diameter, and fillets at the base.
- **Snap-fits:** PA12 is tough and tolerates repeated flexing better than rigid vat resins. Use long beams with generous root fillets.
- **Living hinges:** Can be printed in PA12 and similar polyamides with thin hinge sections of about 0.3–0.6 mm. Fatigue life varies and should be validated. [Unverified]
- **Bonding:** Polyamides are difficult to glue. Use specialized adhesives, surface roughening, or mechanical fastening.
- **Alignment features:** Use pins and sockets with 0.2–0.3 mm clearance for locating features.

**Snap-fit strain check.** For a constant-section rectangular cantilever with thickness $t$, length $L$, and tip deflection $y$, the root strain is:

$$\varepsilon = \frac{3 t y}{2 L^2}$$

Example: $L = 20$ mm, $t = 1.5$ mm, $y = 2.0$ mm gives $\varepsilon = \frac{3 \times 1.5 \times 2.0}{2 \times 400} = 1.125\%$. [Inference: whether this is acceptable depends on the material's allowable strain, the number of assembly cycles, and the orientation of the beam relative to the layers.]

**Snap-fit rules**

- Orient the beam so bending acts in the XY plane, with layers running along the beam length.
- Use a taper or a larger root fillet (radius at least about 0.5 × $t$) to reduce strain concentration.
- Design for limited assembly cycles. Printed snap-fits fatigue and creep.

---

### Part Consolidation and Assemblies

Polymer PBF is well suited to consolidating assemblies into single parts because powder supports complex geometry and no support removal is required.

- Combine multiple components into one printed part where assembly features such as hinges, clips, or channels can be printed together.
- Design integrated features: conformal channels, springs, snap-fits, living hinges, and lattices.
- Use captured or interlocking parts only with adequate clearance and powder-escape paths.
- Split large parts that exceed the build volume, and add alignment features, lap joints, or mechanical fasteners.
- Increase bonding area using overlapping joints instead of butt joints.
- Mind thermal effects at split lines. Large flat mating faces may warp and prevent a tight fit.

---

### Lattices and Lightweighting

- Lattice struts should be at least about 1.0–1.5 mm in diameter for reliable printing and depowdering.
- Cell openings must allow powder to flow out, typically at least about 3–5 mm.
- Design lattices so every cell connects to an exit path. Closed-cell lattices trap powder.
- Use lattices or hollow shells to reduce mass and heat retention, but keep an outer skin of at least about 1.0–2.0 mm where stiffness or sealing is required.
- Gradient or conformal lattices can tune stiffness locally, such as in cushioning, footwear midsoles, and orthotics.
- Avoid abrupt transitions between lattice and solid regions, which concentrate stress. Use fillets or graded struts.

---

### Post-Processing Considerations

Post-processing affects dimensions, surface quality, and function, so it influences design decisions.

- **Depowdering:** Compressed air, brushing, and vibration remove loose powder. Design accessible paths for this step.
- **Media blasting or tumbling:** Smooths the surface and removes partially sintered powder. It also removes a small amount of material, so allow for it on tight-tolerance features.
- **Vapor smoothing:** Chemical or thermal smoothing improves surface finish and sealing but changes dimensions, so account for it in design.
- **Dyeing:** Immersion dyeing is common for polyamide, and thin or fine features can be affected. Dye uptake varies by powder.
- **Coating and infiltration:** Seals porosity. Needed for fluid-tight or hygienic applications. [Inference: depends on application]
- **Machining and tapping:** Add extra stock where machining is needed, and avoid clamping thin walls.
- **Sealing porosity:** Printed polyamide is slightly porous, so pressure-containing or fluid parts need verification and often sealing.

---

### Material-Specific Considerations

Values are approximate and vary by grade and system.

| Material | Typical character | Design considerations |
| --- | --- | --- |
| PA12 | Tough, versatile, good detail | Standard reference material, good for snap-fits and living hinges |
| PA11 | Higher ductility, bio-based | Better impact and elongation, often higher shrinkage and different surface |
| Glass-filled PA | Stiffer, higher heat deflection | Lower elongation, more brittle, abrasive to depowdering tools, higher anisotropy |
| Carbon-filled PA | High stiffness and strength | Lower elongation, less suitable for snap-fits |
| Polypropylene (PP) | Chemical resistant, low density | Higher shrinkage and warping, needs uniform walls |
| TPU / elastomeric | Flexible | Thicker minimum walls, difficult powder removal in fine lattices, lower accuracy |
| PEEK / PEKK | High temperature, high strength | Very high bed temperatures, strict process control, vendor guidelines |
| Flame-retardant PA | Meets flame ratings | Specific property trade-offs, consult vendor data |

---

### Variants of Polymer Powder Bed Fusion

- **Laser sintering (SLS):** Laser spot size and scan strategy set minimum feature size, and the thermal profile governs warping. Larger build volumes are common in industrial machines.
- **Multi Jet Fusion and similar agent-based processes:** Agent resolution and detailing agent can produce finer surface and tighter minimum features, with more uniform thermal conditions. Part color is typically gray or black because of the absorber, unless dyed.
- **High-temperature PBF (PEEK, PEKK):** Requires heated chambers, stricter warpage control, and vendor-specific design rules.
- **Large-format systems:** Larger parts accumulate more thermal stress. Rib and fillet rules become more important.
- **Research processes (such as selective inhibition sintering):** Use different physics and have process-specific rules. [Unverified]

---

### Design Rule Quick Reference

| Topic | Rule of thumb (polyamide) |
| --- | --- |
| Layer thickness | About 0.08 – 0.12 mm |
| Supported wall minimum | About 0.6 – 0.8 mm |
| Unsupported wall minimum | About 0.8 – 1.0 mm |
| Structural wall | About 1.0 – 2.0 mm or more |
| Pin diameter | At least 0.8 – 1.0 mm |
| Hollow parts | At least 2 escape holes, 3.5 – 5 mm each |
| Hollow wall thickness | At least 2 – 3 mm |
| Minimum through hole | About 1.0 – 1.5 mm, compensate for shrinkage |
| Internal channel | At least 3 – 5 mm diameter |
| Lattice cell opening | At least 3 – 5 mm |
| Corner fillet | At least 1 – 2 mm |
| Moving-part clearance | 0.3 – 0.5 mm per side |
| Print-in-place gap | At least 0.4 – 0.7 mm |
| Part spacing in build | About 3 – 5 mm or more |
| Printed threads | Coarse pitch, M8 and larger |
| Text stroke | At least 0.8 – 1.0 mm |

---

### Design Workflow

```mermaid
flowchart TD
    A["Define function, material, and tolerances"] --> B["Select machine and powder"]
    B --> C["Choose orientation: minimize height, protect critical faces"]
    C --> D{"Closed cavities or hollow shells?"}
    D -- Yes --> E["Add two or more escape holes of 3.5 mm or larger"]
    D -- No --> F{"Walls and features above minimum size?"}
    E --> F
    F -- No --> G["Thicken, add ribs, or change material or orientation"]
    F -- Yes --> H{"Large flat plates or thick masses?"}
    G --> H
    H -- Yes --> I["Add ribs, fillets, hollowing, or lattices"]
    H -- No --> J["Apply clearances and hole compensation"]
    I --> J
    J --> K["Print calibration coupon or prototype"]
    K --> L["Depowder, post-process, and measure"]
    L --> M{"Fit and strength acceptable?"}
    M -- No --> N["Adjust CAD, scaling, or orientation"]
    N --> C
    M -- Yes --> O["Release design"]
```

---

### Worked Example: Hollow Housing with Living Hinge and Snap-Fit

**Requirements:** A PA12 enclosure printed on a polymer PBF machine with $h = 0.1$ mm. It has a hollow body, a snap-fit latch, and screw bosses for heat-set inserts.

**Design decisions**

1. **Orientation:** Place the housing flat to minimize build height, with the cosmetic face upward and the latch beam lying in the XY plane so bending acts along the layers.
2. **Hollowing:** Use a 2.5 mm wall with two 4 mm escape holes on opposite ends, placed on a non-cosmetic face. Plug them after cleaning if sealing is needed.
3. **Walls:** Keep a uniform 2.5 mm wall and add 2 mm ribs to stiffen the large flat panel and resist curl.
4. **Snap-fit:** Use a 20 mm beam with 1.5 mm thickness and 0.75 mm root fillet. Strain is about 1.125% at 2.0 mm deflection, which is checked against the material datasheet.
5. **Screw bosses:** Size holes per the insert manufacturer's guidance, with boss outer diameter at least 2× hole diameter and a 1.0 mm base fillet.
6. **Clearances:** Use 0.3 mm lid clearance, validated with a graded-clearance coupon.
7. **Corners:** Fillet all corners at 2 mm to reduce warping.

**Verification calculations**

```python
import math

def layers(H, h):
    return H / h

def stair_step(h, alpha_deg):
    return h * math.cos(math.radians(alpha_deg))

def snap_strain(t, y, L):
    return 3 * t * y / (2 * L**2)

def energy_density(P, v, s_h, h=None):
    """Andrew number (J/mm^2) or volumetric (J/mm^3) if h is given."""
    e = P / (v * s_h)
    return e / h if h else e

h = 0.10          # mm
H = 60.0          # mm part height
P, v, s_h = 30.0, 5000.0, 0.25   # W, mm/s, mm (illustrative values)

print(f"Layers for 60 mm     : {layers(H, h):.0f}")
print(f"Stair step at 10 deg : {stair_step(h, 10)*1000:.1f} um")
print(f"Snap-fit strain      : {snap_strain(1.5, 2.0, 20.0)*100:.3f} %")
print(f"Andrew number        : {energy_density(P, v, s_h):.4f} J/mm^2")
print(f"Volumetric energy    : {energy_density(P, v, s_h, h):.3f} J/mm^3")
```

**Output**



```
Layers for 60 mm     : 600
Stair step at 10 deg : 98.5 um
Snap-fit strain      : 1.125 %
Andrew number        : 0.0240 J/mm^2
Volumetric energy    : 0.240 J/mm^3
```

The laser power, scan speed, and hatch spacing are illustrative, since real systems use manufacturer-calibrated parameter sets that are usually not user-adjustable on production machines. The 600 layers also show why print time is governed mainly by build height.

---

### Common Design Mistakes

- Creating closed hollow cavities with no escape holes, or with only one hole.
- Using escape holes or channels too small to depowder.
- Designing very thick solid sections that retain heat, sink, and degrade powder.
- Specifying large, flat, thin plates without ribs, which curl.
- Using sharp internal corners that concentrate stress and warp.
- Ignoring thermal bleed so that small holes close and small gaps fuse shut.
- Setting clearances for moving parts below about 0.3 mm.
- Using closed-cell lattices that trap powder.
- Specifying fine text, serifs, or textures below feature resolution.
- Relying on printed small threads instead of inserts or tapping.
- Placing tight-tolerance or cosmetic features on downward-facing surfaces.
- Skipping a calibration print before committing to tight tolerances.
- Ignoring post-processing effects such as media blasting, dyeing, and smoothing on final dimensions.

---

### Design Checklist

1. Material selected for function (toughness, stiffness, temperature, flexibility).
2. Orientation chosen to minimize height, protect critical faces, and align loads with layers.
3. Hollow parts include at least two escape holes of adequate diameter.
4. Walls, pins, ribs, and text above minimum feature size.
5. Wall thickness kept uniform, and thick masses hollowed or lattice-filled.
6. Large flat plates stiffened with ribs, and corners filleted.
7. Hole and gap compensation applied for thermal bleed.
8. Clearances and interference fits specified and validated by test coupons.
9. Channels and lattice cells large enough for powder removal and all connected to exits.
10. Fasteners chosen to suit the material (inserts, self-tapping bosses, or tapped holes).
11. Snap-fit strain checked against material properties, with the beam lying in the XY plane.
12. Part spacing, shrinkage scaling, and post-processing effects accounted for.

---

**Conclusion**

Effective polymer powder bed fusion design starts from the realities of the process: unfused powder that supports geometry but must be removed, thermal bleed that grows features and closes small gaps, nonuniform cooling that causes warping, and a powder bed whose condition affects results. Venting every cavity, keeping walls uniform and above minimum thickness, stiffening flat regions with ribs, filleting corners, sizing clearances above thermal bleed, and validating fits with test coupons convert a CAD model into a reliable printed part. Because behavior varies with machine, material, and powder condition, treat the figures here as starting points and validate critical features experimentally.

**Related Topics**

- Powder properties: particle size distribution, flowability, and aging and refresh strategies
- Process parameter optimization: energy density, scan strategy, and bed temperature control
- Build packing, nesting, and thermal management
- Mechanical properties and anisotropy of PBF polyamides
- Depowdering, surface finishing, dyeing, and vapor smoothing
- Dimensional compensation and calibration coupons
- Lattice design and generative design for PBF
- Part consolidation and design for additive assembly
- High-performance polymer PBF: PEEK and PEKK
- Design rules for other processes (metal powder bed fusion, binder jetting, material jetting)