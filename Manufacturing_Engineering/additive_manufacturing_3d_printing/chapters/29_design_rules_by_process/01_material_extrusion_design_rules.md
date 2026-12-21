## Material Extrusion Design Rules


### Scope and Process Context

Material extrusion (MEX) is the ISO/ASTM 52900 additive manufacturing category in which a feedstock (filament, pellet, or paste) is heated or pressurized, pushed through a nozzle, and deposited as a continuous bead. Beads are laid side by side to form a layer, and layers are stacked to form a part. The most common implementation is Fused Filament Fabrication (FFF), also called Fused Deposition Modeling (FDM, a Stratasys trademark).

Design rules for MEX exist because the process has distinct physical characteristics:

- **Bead-based geometry:** Features are built from beads of finite width, so feature sizes are quantized by nozzle diameter and extrusion width.
- **Layer-based stair-stepping:** Sloped and curved surfaces are approximated by steps whose height equals the layer height.
- **Anisotropy:** Bonding between layers (Z direction) is usually weaker than bonding along the bead (XY direction).
- **Thermal gradients:** Hot material deposited on cooler material shrinks unevenly, causing warping, curling, and residual stress.
- **Gravity and unsupported deposition:** Molten or semi-molten beads sag if there is nothing beneath them.

> All numeric values below are typical starting points for desktop and professional FFF with a 0.4 mm nozzle. Actual behavior varies with machine, material, nozzle size, slicer settings, and ambient conditions. Validate critical dimensions with test coupons.

**Key Points**

- Design for the bead, the layer, and the load direction, not just the CAD shape.
- Most MEX failures trace back to overhangs, thin features, warping geometry, or loads applied across layers.
- Rules are expressed as ratios of nozzle diameter and layer height, so they scale with the hardware.

---

### Governing Process Parameters

Three parameters set the limits for every design rule in this reference.

| Parameter | Symbol | Typical range (0.4 mm nozzle) |
| --- | --- | --- |
| Nozzle diameter | $d_n$ | 0.2 – 1.0 mm (0.4 mm is the default) |
| Extrusion width | $w$ | 100% – 150% of $d_n$ (about 0.4 – 0.6 mm) |
| Layer height | $h$ | 25% – 80% of $d_n$ (about 0.1 – 0.32 mm) |

**Volumetric flow rate** limits how fast a feature can be printed. It is the product of bead cross-section and travel speed $v$:

$$Q = w \cdot h \cdot v$$

For $w = 0.45$ mm, $h = 0.2$ mm, and $v = 60$ mm/s, $Q = 5.4$ mm³/s. Standard hot ends commonly cap out somewhere around 10–15 mm³/s for PLA, and high-flow hot ends exceed that. Exact limits depend on hardware and material.

**Bead-to-bead spacing.** Many slicers model a deposited bead as a rounded rectangle, so adjacent beads overlap slightly. The center-to-center spacing is:

$$s = w - h\left(1 - \frac{\pi}{4}\right)$$

The thickness of a wall made of $n$ perimeters (concentric outer bead loops) is then:

$$t_{wall} = w + (n-1)s$$

Slicers differ in their spacing models, so treat this as an approximation.

**Stair-step error.** For a surface inclined at angle $\alpha$ from the horizontal, with rectangular layer profiles, the maximum deviation from the ideal surface is approximately:

$$c = h \cos\alpha$$

Vertical walls ($\alpha = 90°$) have no stair-stepping, and near-horizontal slopes show the largest steps. This is why shallow domes and gentle slopes look rough at coarse layer heights.

---

### Anisotropy and Part Orientation

Filament along a bead is well fused and carries load efficiently. Layer interfaces are fused by residual heat and are typically weaker. Z-direction strength is commonly reported as a fraction of in-plane strength, with the fraction varying widely by material, temperature, and cooling [Unverified as a universal number].

**Orientation rules**

- Align the primary tensile or bending load path with the bead direction (in the XY plane), not across layers.
- Avoid loading features in tension across layer lines. Examples are thin tabs, hooks, and clips that are printed standing up.
- Compressive loads along Z are generally tolerated better than tensile or bending loads along Z.
- Place the largest flat face on the build plate for adhesion and dimensional accuracy.
- Orient critical cylindrical features with the cylinder axis along Z for best roundness. Roundness comes from the XY motion system rather than stacking.
- Orient cosmetic faces vertically (best finish) or flat on the plate (smooth first-layer finish). Avoid shallow-angle faces.

| Load case | Preferred orientation |
| --- | --- |
| Cantilever hook or clip | Print lying flat so layers run along the beam |
| Axial tension rod | Print lying flat, not standing up |
| Bracket with bolt hole under tension | Flat, with hole axis along Z |
| Shaft or pin in compression | Standing up is acceptable |
| Snap-fit arm | Layers parallel to beam length |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 270" width="520" height="270" role="img">
<title>Overhang Geometry (svg_diagram)</title>
<rect x="0" y="0" width="520" height="270" fill="#ffffff" />
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Overhang Geometry (svg_diagram)</text>
<rect x="40" y="200" width="160" height="30" fill="#9aa5b1" stroke="#333333" />
<rect x="40" y="180" width="172" height="20" fill="#cbd2d9" stroke="#333333" />
<rect x="40" y="160" width="184" height="20" fill="#cbd2d9" stroke="#333333" />
<rect x="40" y="140" width="196" height="20" fill="#cbd2d9" stroke="#333333" />
<rect x="40" y="120" width="208" height="20" fill="#cbd2d9" stroke="#333333" />
<rect x="40" y="100" width="220" height="20" fill="#cbd2d9" stroke="#333333" />
<rect x="40" y="80" width="232" height="20" fill="#cbd2d9" stroke="#333333" />
<line x1="200" y1="200" x2="200" y2="62" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="200" y1="200" x2="272" y2="80" stroke="#c0392b" stroke-width="2" />
<text x="206" y="165" font-family="sans-serif" font-size="13" fill="#c0392b">θ</text>
<text x="285" y="94" font-family="sans-serif" font-size="12" fill="#111111">h = layer height</text>
<text x="285" y="112" font-family="sans-serif" font-size="12" fill="#111111">δ = lateral offset per layer</text>
<text x="285" y="150" font-family="sans-serif" font-size="12" fill="#111111">tan θ = δ / h</text>
<text x="285" y="168" font-family="sans-serif" font-size="12" fill="#111111">δ ≈ 0.5 w → θ ≈ 45°</text>
<text x="40" y="250" font-family="sans-serif" font-size="12" fill="#111111">Base layers (gray) support each successive offset layer</text>
</svg>

---

### Wall Thickness and Minimum Feature Size

Walls are made of perimeters, so thickness should be designed as a function of extrusion width, not as an arbitrary number.

**Rules**

- **Single-bead walls** (thickness ≈ $w$, about 0.4–0.5 mm) are possible but fragile. Use them only for non-structural features such as vase-mode shells and thin decorative fins.
- **Structural walls** should be at least 2 perimeters, about 0.8–1.0 mm. Preferred values are 3–4 perimeters, about 1.2–1.7 mm.
- Choose wall thickness to match $t_{wall} = w + (n-1)s$. Otherwise the slicer must fill the leftover gap with thin "gap-fill" beads, which are weak, or drop the fractional bead entirely.
- Ribs and gussets should be at least 2 beads wide, and their height should be no more than about 3–5 times their thickness for upright printing. [Inference: rule of thumb, not a standard]
- Free-standing pins should be at least about 1.5–2 mm in diameter.
- Thick sections increase print time, material use, and internal stress. Prefer ribs and shells with infill to solid masses.

| Feature | Minimum (0.4 mm nozzle) | Preferred |
| --- | --- | --- |
| Wall (non-structural) | 0.4 – 0.5 mm | 0.8 mm |
| Wall (structural) | 0.8 mm | 1.2 – 1.7 mm |
| Rib thickness | 0.8 mm | 1.2 mm |
| Pin diameter | 1.5 mm | 2.0 mm or more |
| Gap between features | 0.4 mm | 0.8 mm or more |
| Floor/ceiling (top and bottom skins) | 0.6 mm (3 layers at 0.2 mm) | 0.8 – 1.2 mm |

**Example: wall thickness matching**

For $w = 0.45$ mm and $h = 0.2$ mm, $s = 0.45 - 0.2(1 - \pi/4) \approx 0.407$ mm.

| Perimeters ($n$) | Wall thickness |
| --- | --- |
| 1 | 0.45 mm |
| 2 | 0.86 mm |
| 3 | 1.26 mm |
| 4 | 1.66 mm |

A designer needing roughly 1.2 mm should specify 1.26 mm so that three perimeters fill the wall completely.

---

### Overhangs, Bridges, and Supports

**Overhang angle.** Each layer can shift sideways relative to the one below by a fraction $f$ of the bead width and still be adequately supported. The maximum overhang angle $\theta$ measured from vertical is:

$$\theta = \arctan\left(\frac{f \cdot w}{h}\right)$$

With $f = 0.5$, $w = 0.45$ mm, and $h = 0.2$ mm, $\theta \approx 48°$. This is the origin of the common 45° rule. Cooling, material, and speed shift the practical limit, and well-cooled PLA often manages 55–60° with some quality loss.

**Design rules**

- Keep overhangs at or below 45° from vertical wherever possible.
- Replace horizontal ledges with 45° chamfers instead of right-angle corners.
- Replace large undercuts with sloped transitions or redesign the part as multiple pieces.
- Use fillets and chamfers on the bottom edges of horizontal features, not on top edges only.

**Bridges** are horizontal spans printed across a gap with no material below. The bead is stretched between two anchor points and sags under its own weight until it cools.

- Typical reliable bridge length is roughly 5–10 mm for well-cooled PLA, and tuned machines achieve more. [Unverified: depends on cooling, speed, and material]
- Shorten bridges by adding intermediate posts or ribs.
- Keep bridged surfaces away from cosmetic faces. The underside will be rougher.

**Supports** are sacrificial structures that hold up overhangs.

| Support type | Strength | Weakness |
| --- | --- | --- |
| Normal (grid or lines) | Robust, predictable | Marks surfaces, heavy removal |
| Tree / organic | Less material, easier removal | Variable results on large flat overhangs |
| Breakaway interface | Clean separation with a dedicated interface layer | Needs a Z gap tuned per material |
| Soluble (e.g., PVA, BVOH, HIPS) | Complex internal geometry becomes possible | Dual-extruder required, slower, costlier |

**Support-related design rules**

- Where supports contact the part, expect a rougher surface. Keep functional and cosmetic faces off support-contact zones.
- Allow tool access to remove supports. Avoid enclosed voids for breakaway supports.
- For internal cavities with soluble support, include drain or access holes (typically 3–5 mm or larger) so solvent reaches and flushes the support.
- Set a Z gap between support and part, typically 0.1–0.3 mm (about one layer height). Tune per material.

---

### Holes, Cylinders, and Round Features

**Vertical holes** (axis along Z) print undersize, often by about 0.1–0.3 mm in diameter. This comes from bead overlap into the hole, polygonal approximation, and plastic shrinkage. [Inference: magnitude depends on slicer and material]

- Add a compensation to the nominal diameter: $D_{design} = D_{nominal} + \Delta$, where $\Delta$ is determined from a test coupon.
- Use a high-resolution mesh export (many segments per circle) so holes are not visibly faceted.
- Ream or drill critical holes after printing.

**Horizontal holes** (axis along X or Y) have an unsupported crown. The top of a circular hole is a near-horizontal overhang and tends to sag.

- Use a **teardrop** profile with the apex pointing up (build direction). The sides are at 45°, and the apex is at distance $\sqrt{2}\,r$ from the circle center.
- Alternatively, use a diamond profile, or print a sacrificial one-layer bridge across the hole that is drilled out afterwards.
- For large-diameter horizontal holes, supports or splitting the part is usually better.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 240" width="520" height="240" role="img">
<title>Horizontal Hole Profiles (svg_diagram)</title>
<rect x="0" y="0" width="520" height="240" fill="#ffffff" />
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Horizontal Hole Profiles (svg_diagram)</text>
<rect x="60" y="50" width="120" height="120" fill="#cbd2d9" stroke="#333333" />
<circle cx="120" cy="110" r="30" fill="#ffffff" stroke="#333333" />
<path d="M 98.8 88.8 A 17 17 0 0 1 141.2 88.8" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="3,3" />
<text x="60" y="190" font-family="sans-serif" font-size="12" fill="#111111">Round hole: crown sags</text>
<rect x="280" y="50" width="120" height="120" fill="#cbd2d9" stroke="#333333" />
<path d="M 318.8 88.8 A 30 30 0 1 0 361.2 88.8 L 340 67.6 Z" fill="#ffffff" stroke="#333333" />
<text x="280" y="190" font-family="sans-serif" font-size="12" fill="#111111">Teardrop hole: 45° sides, apex up</text>
<line x1="450" y1="170" x2="450" y2="60" stroke="#333333" stroke-width="1.5" />
<polygon points="450,52 445,64 455,64" fill="#333333" />
<text x="458" y="58" font-family="sans-serif" font-size="12" fill="#111111">Z (build)</text>
</svg>

**Example: teardrop hole in OpenSCAD**

```openscad
// Horizontal hole along X axis, apex toward +Z (build direction)
module teardrop_hole(r, len) {
    rotate([90, 0, 90])
        linear_extrude(height = len, center = true)
            union() {
                circle(r = r, $fn = 64);
                rotate(45) square(r);   // 45-degree sides tangent to circle
            }
}

difference() {
    cube([30, 30, 20], center = true);
    teardrop_hole(r = 3.1, len = 40);   // nominal 6 mm + clearance
}
```

---

### Corners, Fillets, and Warping

Warping happens when upper layers cool and contract while lower layers are already restrained, lifting corners off the build plate. Thermal strain is approximated by:

$$\varepsilon \approx \alpha \,\Delta T$$

where $\alpha$ is the coefficient of thermal expansion and $\Delta T$ is the temperature drop from the solidification point to ambient. For ABS with $\alpha \approx 90 \times 10^{-6}$ K⁻¹ and $\Delta T \approx 80$ K, $\varepsilon \approx 0.7\%$. This is the right order of magnitude for reported ABS shrinkage, but the value is approximate.

**Design rules**

- Fillet sharp vertical corners with a radius of at least about 1–3 mm. Sharp corners concentrate stress and lift first.
- Round the outline of large flat footprints, especially for ABS, ASA, PC, and nylon.
- Avoid long, thin, flat parts. They curl easily. Add ribs, or split the part.
- Add a small **bottom-edge chamfer** (about 0.3–0.5 mm) to counteract "elephant foot" (first-layer flare caused by squish and heat).
- Use **brim**, **mouse ears** (small sacrificial discs at corners), or a raft where a large contact area is not possible.
- Keep wall thickness as uniform as practical to balance cooling.
- For high-warp materials, an enclosed, heated chamber is a process measure that complements geometric design.

---

### Tolerances, Clearances, and Fits

Typical dimensional accuracy for desktop FFF is on the order of ±0.2 mm or ±0.5%, whichever is greater. Industrial machines can achieve tighter figures. For example, some vendors quote ±0.2 mm or ±0.002 in/in. [Unverified: vendor- and machine-specific]

**Clearance guidance (per side, 0.4 mm nozzle)**

| Fit type | Typical clearance | Notes |
| --- | --- | --- |
| Sliding / moving parts | 0.3 – 0.5 mm | Tune per printer |
| Snug location fit | 0.15 – 0.25 mm | Requires calibration |
| Press fit | −0.05 to −0.15 mm (interference) | Material-dependent, creep prone |
| Print-in-place gap | 0.3 – 0.5 mm or larger | Must exceed bead-fusion tolerance |
| Lid / box fit | 0.2 – 0.3 mm | Include lead-in chamfer |

**Design rules**

- Never rely on nominal CAD dimensions for functional fits. Print a calibration coupon with graded clearances, then update the CAD.
- Dimension critical features in the XY plane. Z resolution is limited by layer height, so use multiples of $h$ for Z dimensions where it matters.
- Add lead-in chamfers (0.5 mm or more) to mating features.
- Allow material removal for critical surfaces: design extra stock and machine, sand, or ream.
- Compensate shrinkage when a material has a noticeable shrinkage factor (see the materials table below).

---

### Fasteners, Threads, and Inserts

- **Screw holes for self-tapping screws:** Hole diameter is slightly less than the screw core diameter. Surround with at least 2 perimeters of material. Boss outer diameter is typically at least about 2× hole diameter.
- **Heat-set threaded inserts:** Currently one of the most reliable options for repeated assembly. Follow the insert manufacturer's recommended hole diameter and depth. Make the hole slightly deeper than the insert length so melted plastic can displace, and keep the surrounding wall thick enough that the insert does not bulge the surface.
- **Captive nut pockets:** Add 0.2–0.3 mm clearance per side. Include an access slot, or pause the print to insert the nut.
- **Printed threads:** Practical for larger sizes, roughly M8 and above or coarse pitch, with clearance applied to the female thread. Small threads such as M3 are generally poor. Orient the thread axis vertically so thread profiles are round.
- **Counterbores and countersinks:** Avoid horizontal flat undersides on counterbores. Use a conical or stepped design the printer can bridge.
- **Screw direction:** Avoid designs where screw pull-out loads the layer interface in tension.

---

### Snap Fits and Living Hinges

**Cantilever snap-fits** deflect a beam to engage a catch. The strain at the root of a constant-section rectangular cantilever with thickness $t$, length $L$, and end deflection $y$ is:

$$\varepsilon = \frac{3 t y}{2 L^2}$$

**Example:** $L = 15$ mm, $t = 1.6$ mm, $y = 1.5$ mm gives $\varepsilon = \frac{3 \times 1.6 \times 1.5}{2 \times 225} \approx 1.6\%$. [Inference: whether this is acceptable depends on the printed material's yield strain, which is process-dependent and should be tested on coupons.]

**Rules**

- Print the beam flat so its layers run along its length and bending stresses act along the beads.
- Use a long, tapered beam and a generous root fillet (radius at least about 0.5 × $t$) to reduce strain concentration.
- Prefer tougher materials (PETG, nylon, TPU for soft clips) over brittle ones (standard PLA) where repeated flexing is required.
- Design for a limited number of assembly cycles. Printed snap-fits fatigue and creep.

**Living hinges** are thin flexible sections that fold repeatedly.

- Best suited to tough, flexible materials (nylon, TPU, and some polypropylene-like filaments).
- Typical hinge thickness is about 0.3–0.6 mm, a small number of layers, with wide fillets at both ends.
- Print flat so the beads cross the hinge line, and avoid orienting the hinge with the fold across layer interfaces.
- Fatigue life is highly variable and should be validated experimentally. [Unverified]

---

### Text, Embossing, and Surface Detail

- Use bold sans-serif fonts. Fine serifs vanish at nozzle scale.
- Stroke width should be at least 1–2× $w$ (about 0.8 mm or more for a 0.4 mm nozzle).
- Letter height of at least about 4–5 mm is generally legible on vertical faces. Smaller text needs smaller nozzles or finer layers.
- Raised (embossed) text of about 0.5–1.0 mm height reads better than engraved text. Engraved text should be at least about 0.5 mm deep.
- Avoid very fine textures, knurling, and sharp V-grooves smaller than bead width. They merge or disappear.
- Orient text on vertical faces, or on the top face with fine layer height. Text on shallow slopes will be visibly stair-stepped.
- Prefer a color change at a specific layer or multi-material printing if contrast is needed.

---

### Assemblies and Part Splitting

Split a model when it exceeds build volume, needs excessive support, or has mixed orientation requirements.

**Rules**

- Cut along planes that give the largest flat face on the build plate.
- Add alignment features: pins and sockets, dovetails, tongue-and-groove, or interlocking steps. Allow a clearance of about 0.1–0.2 mm on locating features.
- Increase the bonding area with overlapping lap joints rather than butt joints.
- Choose joining methods per material. Adhesives, solvent welding (for example for ABS), or mechanical fasteners.
- Keep seams away from high-stress regions and cosmetic faces.
- For large assemblies, consider thermal expansion and print-tolerance stack-up.

---

### Print-in-Place Mechanisms

Print-in-place designs (hinges, chains, bearings, captured parts) rely on printed clearances so moving parts separate after printing.

- Use clearances of 0.3–0.5 mm or more per side, depending on the machine.
- Avoid features with large overhangs in the clearance gap. Use 45° geometry in gaps.
- Add a thin lead-in chamfer so moving parts do not fuse at corners.
- Use a first layer that does not merge parts: leave clearance at the plate level as well, or use elevated starting geometry.
- Orient the part so that moving faces are vertical (best dimensional accuracy).
- Use a small test print of the mechanism to validate before printing a large version.

---

### Material-Specific Considerations

Values are approximate and vary by grade, color, and process settings.

| Material | Typical shrinkage / warp | Design considerations |
| --- | --- | --- |
| PLA | Low (about 0.2 – 0.3%) | Easy printing, brittle, softens near 55–65 °C (glass transition), good fine detail |
| PETG | Low to moderate (about 0.3 – 0.5%) | Tougher than PLA, tends to string, strong layer adhesion, good for snap-fits |
| ABS / ASA | High (about 0.4 – 0.9%) | Needs enclosure, round corners, avoid large flat bases, weather-resistant (ASA) |
| Nylon (PA6 / PA12) | Moderate to high | Absorbs moisture (dry before printing and expect property changes), tough, wear resistant, warp-prone |
| Polycarbonate (PC) | High | High-temperature, enclosed chamber required, strong |
| TPU / flexible | Low | Minimum wall at least 2 perimeters, avoid fine unsupported features, bridging poor, slower speeds |
| Carbon / glass fiber filled | Lower warp, stiffer | Needs hardened nozzle, lower elongation, strong anisotropy along beads, less forgiving on snap-fits |

---

### Variants of Material Extrusion

Design rules shift with the specific MEX variant.

- **Industrial FDM (soluble support):** Soluble support permits complex internal channels and tighter gaps. Minimum features and tolerances are set by the machine's tip sizes and vendor design guides.
- **Large-format pellet extrusion:** Bead widths of several millimeters to tens of millimeters and layer heights of millimeters. Minimum wall thickness roughly equals bead width. Fine detail is limited, and surfaces typically require machining. Overhang angle limits are tighter because of heavy, hot beads.
- **Continuous fiber reinforcement:** Fiber paths have minimum turning radii and require layer-aligned toolpaths. Design for fiber routing around holes, and consult vendor guidelines for fiber placement and minimum feature sizes.
- **Metal FFF (bound metal / sinter-based):** The part prints as a polymer-bound "green" part, is debound, then sintered with substantial shrinkage (commonly on the order of 15–20% linear, often anisotropic). [Unverified: vendor- and material-specific.] Keep wall thickness uniform, avoid long unsupported spans that sag during sintering, and design with the vendor's scaling and support-interface rules.
- **Paste / construction extrusion:** Beads are very large, and geometry is constrained by material slump, curing time, and nozzle geometry. Overhang and layer-bonding limits are material-specific.

---

### Design Rule Quick Reference

| Topic | Rule of thumb (0.4 mm nozzle) |
| --- | --- |
| Layer height | 25 – 80% of nozzle diameter |
| Extrusion width | 100 – 150% of nozzle diameter |
| Min structural wall | At least 2 perimeters (about 0.8 mm) |
| Wall thickness | $t = w + (n-1)s$ (integer perimeters) |
| Overhang | At or below 45° from vertical |
| Bridge span | About 5 – 10 mm without tuning |
| Horizontal holes | Teardrop or diamond, apex up |
| Vertical hole compensation | Add about 0.1 – 0.3 mm (calibrate) |
| Corner fillet | At least 1 – 3 mm on large footprints |
| Bottom edge | 0.3 – 0.5 mm chamfer |
| Moving-part clearance | 0.3 – 0.5 mm per side |
| Press-fit interference | 0.05 – 0.15 mm (calibrate) |
| Pin diameter | At least 1.5 – 2 mm |
| Text stroke | At least 0.8 mm, bold sans-serif |
| Snap-fit orientation | Layers parallel to beam length |

---

### Design Workflow

```mermaid
flowchart TD
    A["Define function and load paths"] --> B["Choose material and nozzle"]
    B --> C["Select print orientation"]
    C --> D{"Overhangs above 45 degrees?"}
    D -- Yes --> E["Add chamfers, teardrop holes, split part, or plan supports"]
    D -- No --> F{"Features below minimum size?"}
    E --> F
    F -- Yes --> G["Thicken walls to whole perimeters or use smaller nozzle"]
    F -- No --> H{"Large flat or sharp-cornered footprint?"}
    G --> H
    H -- Yes --> I["Add fillets, brim or mouse ears, bottom chamfer"]
    H -- No --> J["Apply clearances and hole compensation"]
    I --> J
    J --> K["Print test coupon or small prototype"]
    K --> L{"Fit and strength acceptable?"}
    L -- No --> M["Adjust CAD tolerances and orientation"]
    M --> C
    L -- Yes --> N["Release design"]
```

---

### Worked Example: Bracket with Heat-Set Inserts

**Requirements:** A PETG motor bracket, printed on a 0.4 mm nozzle machine with $w = 0.45$ mm and $h = 0.2$ mm. It carries a bending load at the arm and uses M3 heat-set inserts for mounting.

**Design decisions**

1. **Orientation:** Lay the bracket flat so layers run along the arm and the bending load is carried along the beads rather than across layer interfaces.
2. **Walls:** Use 3 perimeters, so the wall is 1.26 mm. Design the arm wall at 1.26 mm and avoid gap-fill.
3. **Inserts:** Use the insert manufacturer's recommended hole diameter and depth, add a small allowance for hole undersize, and surround each boss with at least 2 perimeters.
4. **Horizontal hole:** The shaft hole runs along X, so use a teardrop profile with the apex up.
5. **Corners:** Fillet the base footprint corners at 3 mm and add a 0.4 mm bottom chamfer.
6. **Clearance:** Add 0.25 mm clearance on the locating spigot, validated with a test coupon.

**Verification calculations**

```python
import math

def spacing(w, h):
    return w - h * (1 - math.pi / 4)

def wall_thickness(n, w, h):
    return w + (n - 1) * spacing(w, h)

def max_overhang_deg(w, h, f=0.5):
    return math.degrees(math.atan(f * w / h))

def volumetric_flow(w, h, v):
    return w * h * v

w, h = 0.45, 0.20
print(f"Bead spacing        : {spacing(w, h):.3f} mm")
print(f"Wall, 3 perimeters  : {wall_thickness(3, w, h):.3f} mm")
print(f"Max overhang angle  : {max_overhang_deg(w, h):.1f} deg from vertical")
print(f"Flow at 60 mm/s     : {volumetric_flow(w, h, 60):.2f} mm^3/s")
```

**Output**



```
Bead spacing        : 0.407 mm
Wall, 3 perimeters  : 1.264 mm
Max overhang angle  : 48.4 deg from vertical
Flow at 60 mm/s     : 5.40 mm^3/s
```

The flow of 5.4 mm³/s is within the range commonly supported by standard hot ends, though actual limits vary by hardware and material.

---

### Common Design Mistakes

- Designing walls at arbitrary thicknesses that leave unfillable gaps (for example, 1.0 mm on a 0.45 mm extrusion width).
- Loading thin tabs or hooks across layer lines.
- Using right-angle ledges instead of 45° chamfers.
- Using circular horizontal holes without teardrop or bridging strategies.
- Using nominal CAD dimensions for fits without printing calibration coupons.
- Printing large, flat, sharp-cornered parts in high-shrink materials without brim or enclosure.
- Including small threads (M3 and below) directly in the print.
- Enclosing breakaway support inside cavities with no access.
- Using fine text or textures below bead scale.

---

### Design Checklist

1. Primary load direction aligned with beads, not across layers.
2. Orientation chosen to minimize supports and give the best surface on critical faces.
3. All overhangs at or below 45°, or deliberately supported.
4. Walls sized to whole perimeters, with a structural minimum of 2 perimeters.
5. Pins, ribs, and text above minimum feature size.
6. Horizontal holes use teardrop or diamond profiles.
7. Vertical holes compensated for undersize and validated.
8. Corners filleted and bottom edges chamfered.
9. Clearances and interference fits specified and tested.
10. Fasteners use inserts, self-tapping bosses, or captive nuts rather than small printed threads.
11. Part splitting uses alignment features and adequate bonding area.
12. Material-specific shrinkage and warping addressed.

---

**Conclusion**

Effective material extrusion design starts from the physical realities of the process: beads of finite width, stacked layers, directional strength, and thermal contraction. Expressing features as multiples of extrusion width and layer height, keeping overhangs at or below roughly 45°, orienting load paths along the beads, and verifying fits with calibration coupons reliably converts a CAD model into a printable, functional part. Because behavior varies with machine, material, and slicer, treat the figures here as starting points and validate critical features experimentally.

**Related Topics**

- Slicer settings: perimeters, infill patterns, seam placement, and gap fill
- Support strategy and support-interface tuning
- Thermal management: bed adhesion, enclosures, and cooling
- Mechanical properties and anisotropy testing of printed parts
- Tolerance calibration and compensation workflows
- Design for assembly: inserts, snap-fits, and joints
- Large-format and pellet extrusion design
- Continuous fiber composite design
- Metal FFF: debinding and sintering design rules
- Post-processing: sanding, vapor smoothing, annealing, and machining
- Design rules for other processes (vat photopolymerization, powder bed fusion)