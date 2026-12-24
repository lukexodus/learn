## Assemblies, Clearances and Print in Place Design


### Overview

Multi-part assemblies in additive manufacturing (AM) can be produced in two fundamentally different ways: **discrete assembly**, where parts are printed separately and joined afterward, and **print-in-place (PIP)**, where an assembly with moving or interlocking components is printed as a single build, with functional gaps already built in. In both cases, the digital model must account for the physical behavior of the process: material shrinkage, extrusion or laser spot width, layer-wise stair-stepping, thermal bonding, and support removal. Assembly design in AM is therefore a tolerance and process-capability problem as much as a geometric one.

**Key Points**

- A CAD model is an ideal geometry. The printed part deviates from it, so clearances must be chosen from process capability, not from nominal dimensions alone.
- Clearance requirements depend on technology (FDM, SLA/DLP, SLS, MJF, binder jetting, PBF-LB metal), material, machine calibration, feature orientation, and feature size.
- Print-in-place design works only if the gap is large enough to prevent fusion between surfaces and small enough to retain function. Both limits are process specific.
- Generic numeric values in this reference are starting points. Calibrate with a test print on the specific machine and material before committing to a design.
- Orientation on the build plate is part of the assembly design, because gap accuracy differs between XY and Z directions.

### Fundamentals of Fit and Tolerance

#### Nominal, Actual, and Allowance

Standard engineering fit terminology applies to AM assemblies:

- **Clearance fit**: the hole is always larger than the shaft, so parts move freely or slide.
- **Transition fit**: the result may be slight clearance or slight interference depending on actual dimensions.
- **Interference (press) fit**: the shaft is larger than the hole, so assembly requires force or heat.

The radial clearance between a shaft and a bore is:

$$c_r = \frac{D_{\text{hole}} - D_{\text{shaft}}}{2}$$

and the diametral clearance is $c_d = D_{\text{hole}} - D_{\text{shaft}}$.

#### Sources of Dimensional Error in AM

| Source | Effect on assemblies | Typical mitigation |
| --- | --- | --- |
| Material shrinkage (thermal contraction, cure shrinkage, sintering shrinkage) | Parts end up smaller than nominal; holes shrink and shafts shrink | Apply scale compensation or per-feature offsets |
| Process width (nozzle bead, laser spot, UV spot) | External features grow, internal features (holes) shrink | Apply kerf-style compensation (bead or spot offset) |
| Over-extrusion / under-extrusion (FDM) | Positive or negative offset of all walls | Calibrate flow rate and verify with test coupons |
| Stair-stepping | Surface deviation on sloped faces; affects sliding fits | Orient critical surfaces vertically or use thinner layers |
| Elephant's foot | First layers flare outward and spoil bottom fits | Chamfer the bottom edge, tune first-layer settings |
| Hole undersize (small circular holes print smaller than designed) | Pins fail to enter holes | Oversize holes, or ream or drill after printing |
| Warping and thermal distortion | Mating faces become non-planar | Orientation, brims, heated chamber, geometry changes |
| Support interface roughness | Rough surface where supports were removed | Design supportless or accept post-processing |

The standard way to combine the contributing errors in a tolerance stack-up (worst case) is:

$$T_{\text{total}} = \sum_{i=1}^{n} T_i$$

and the statistical (root-sum-square) version, which assumes independent, roughly normal errors:

$$T_{\text{total}} \approx \sqrt{\sum_{i=1}^{n} T_i^2}$$

For AM assemblies with few parts, worst-case stacking is the safer choice for functional gaps.

### Clearance Design by Process

The values below are **representative starting points** for first test prints. They vary substantially by machine, material, calibration, and geometry, so treat them as unverified for any specific system and validate with a clearance test coupon.

| Technology | Typical use of clearance | Representative starting clearance per side [Inference] | Notes |
| --- | --- | --- | --- |
| FDM / FFF | Sliding or rotating fits, print-in-place hinges | About 0.2 to 0.5 mm, scaled with nozzle diameter and layer height | Gaps smaller than roughly one nozzle width tend to fuse; vertical gaps also depend on layer height |
| SLA / DLP resin | Tight functional fits, small gaps | About 0.1 to 0.3 mm | Trapped uncured resin must be drained; light bleed can close very small gaps |
| SLS (nylon powder) | Print-in-place articulated parts | About 0.3 to 0.6 mm | Loose powder must be removable through access paths; powder can sinter into gaps if too narrow |
| MJF (powder + fusing agent) | Articulated assemblies | About 0.3 to 0.5 mm | Thermal bleed from fusing agent can close narrow gaps |
| PBF-LB metal (SLM/DMLS) | Moving joints, captured components | About 0.2 to 0.5 mm, often larger for vertical gaps | Powder removal and support strategy dominate design; post-machining is common for tight fits |
| Material jetting (PolyJet class) | Very fine gaps, multi-material | About 0.1 to 0.3 mm | Support material fills the gap and must be dissolved or removed |
| Binder jetting | Assemblies in ceramic or sand | Varies widely with material and sintering shrinkage | Account for large, anisotropic sinter shrinkage |

A generic first-pass rule for FDM is to scale the gap with the process resolution:

$$c_{\min} \approx k \cdot w_{\text{nozzle}}, \qquad k \in [0.5, 1.0]$$

where $w_{\text{nozzle}}$ is the effective extrusion width. [Speculation] The constant $k$ is an empirical heuristic and not a standard. Replace it with measured values from a calibration print.

#### Direction-Dependent Clearance

Clearance behaves differently along each axis:

- **XY (in-plane) gaps** are controlled by the extrusion or laser path accuracy.
- **Z (vertical) gaps** are governed by layer thickness and layer adhesion. A vertical gap smaller than about one to two layer heights may not resolve or may bridge.
- Horizontal gaps that sit **above** a surface (bridging) need extra clearance because the layer over the gap droops.

For a vertical gap between two stacked surfaces, a common design heuristic is to make the gap at least a few layer heights:

$$g_z \ge n \cdot h_{\text{layer}}, \qquad n \approx 2 \text{ to } 4$$

[Inference] This range is a rule of thumb, and the right $n$ depends on material, cooling, and the slicer's handling of the top-surface layer.

### Types of Assemblies

#### Discrete (Post-Print) Assembly

Parts are printed separately and joined afterward. This permits optimal orientation per part, multiple materials, and post-processing of mating surfaces, at the cost of assembly labor.

Common joining methods:

| Method | Design considerations |
| --- | --- |
| Snap fits (cantilever, annular, torsional) | Strain limit of the material governs deflection; orient layer lines along the beam so they do not delaminate |
| Press fits / interference | Needs consistent dimensional control; usually tuned by test prints |
| Threaded fasteners and heat-set inserts | Plastic threads are coarse; heat-set or embedded metal inserts give durable threads |
| Adhesive bonding | Provide surface area, glue channels, and locating features |
| Dovetails and keyed joints | Align with printing direction for strength |
| Welding (ultrasonic, solvent, hot plate) | Add energy directors or weld lips |
| Captive nut pockets | Include a slot sized for the nut across flats plus clearance |

**Snap-fit strain check.** For a rectangular cantilever snap of length $L$, thickness $t$, and tip deflection $y$, the maximum outer-fiber strain is:

$$\varepsilon = \frac{3 t y}{2 L^2}$$

The design is acceptable if $\varepsilon$ stays below the allowable strain of the printed material. Printed materials are anisotropic, so allowable strain should come from tests in the actual build orientation. [Unverified] Datasheet strain limits are often for molded specimens and may overestimate printed-part capability.

#### Print-in-Place Assemblies

A PIP assembly is a single print containing multiple bodies separated by clearance gaps. Typical examples are hinges, chains, ball joints, gears, bearings, and compliant mechanisms. Benefits include no assembly labor and the ability to produce mechanisms that cannot be assembled by hand (captured balls, nested rings).

Requirements:

1. Parts must **not fuse** to one another across the gaps.
2. Parts must be **free to move** after any support and loose powder or resin is removed.
3. Supports (if any) must be **removable** from within the gaps, or the design must be self-supporting.
4. The mechanism must **function with the real, as-printed gap**, not the nominal gap.

### Print-in-Place Mechanisms

#### Hinges and Pin Joints

A basic PIP hinge consists of a pin captured in a knuckle with radial clearance on all sides and axial clearance at the ends.

Design guidelines:

- Print the hinge axis **horizontal in the build plane** only if the pin can be supported or if its cross-section is self-supporting. Otherwise, align the axis vertically so the pin and bore print as concentric circles with no overhang.
- Use a **conical or chamfered pin end** and a matching cone seat to create a self-supporting, self-centering bearing surface with a controlled axial gap.
- Provide radial clearance as described in the process table. Add axial end gaps of similar size.
- Break first-layer fusion: after printing, a small twist or a few cycles by hand usually frees slightly bonded joints. Design so that bond strength across the gap is low (small contact area, adequate clearance).

#### Ball Joints and Captured Spheres

A sphere in a socket needs spherical clearance and a retention lip narrower than the ball's diameter so the ball cannot escape. The lower hemisphere of the socket and ball may need support, or the geometry can be adapted to a self-supporting angle:

- Use cone-shaped (approximately 45 degree) transitions in place of true spherical undersides in FDM.
- Leave an opening for support or powder removal in SLS, MJF, and metal PBF.

The retention condition is:

$$d_{\text{opening}} < d_{\text{ball}}$$

with a spherical gap of $c$ between ball and socket surfaces.

#### Chains and Links

Chain links print as interlocking rings with clearance on all contact surfaces. Orient the chain so every link prints with self-supporting cross-sections, often at a 45-degree twist, or lay links flat with alternating orientations and clearance in Z.

#### Gears and Bearings

For PIP gear trains and planetary systems, the **backlash** between meshing teeth takes the role of clearance. An equivalent change to tooth thickness gives a backlash $j$ at the pitch circle:

$$j \approx 2 \cdot \Delta s \cdot \cos \alpha$$

where $\Delta s$ is the tooth thinning per flank and $\alpha$ is the pressure angle (a simplified relation; consult gear design references for exact definitions). Typical PIP gear designs add backlash well above conventional gear practice because printed tooth profiles are less accurate.

PIP ball bearings use captured spheres between inner and outer races. Cage-less designs with printed balls are common for demonstration and low-load applications. Rolling-element PIP bearings generally have lower precision than purchased bearings. [Inference] They are best suited to light-duty or prototype use.

#### Compliant Mechanisms and Living Hinges

Compliant mechanisms transfer motion through elastic deformation, with no clearance gap required. They sidestep many PIP gap issues but are limited by fatigue and layer adhesion. In FDM, orient flexure layers so the bending axis does not coincide with layer interfaces.

### Orientation and Support Strategy for Assemblies

Orientation drives gap quality, support needs, and surface finish of mating faces.

```mermaid
flowchart TD
    A[Define mechanism and motion] --> B[Identify critical mating surfaces]
    B --> C[Choose build orientation]
    C --> D{Overhangs in gaps?}
    D -- Yes --> E[Redesign to self-supporting angles, or plan support removal path]
    D -- No --> F[Select clearance per process and axis]
    E --> F
    F --> G[Add access paths: powder or resin escape and support removal tools]
    G --> H[Print clearance test coupon on target machine]
    H --> I{Fits and moves as intended?}
    I -- No --> J[Adjust clearance, orientation or geometry]
    J --> F
    I -- Yes --> K[Freeze design and document process settings]
```

Key orientation considerations:

- **Cylindrical bores and pins**: A vertical axis (Z) generally gives the roundest holes and pins in FDM and avoids overhang. A horizontal axis gives teardrop or diamond-shaped holes as the standard overhang workaround.
- **Teardrop and diamond holes**: Horizontal round holes in FDM need an upward-pointing peak so the top of the hole stays within a self-supporting angle (commonly about 45 degrees from vertical, though machines vary).
- **Gap surfaces facing downward** (the roof of a gap) experience bridging and dross, so give them more clearance than the sides.
- **Support in gaps** is typically very hard to remove. Avoid designs that need supports inside narrow clearances. Where unavoidable, use soluble supports (dual-extrusion FDM, material jetting) or add access slots.

### Powder and Resin Removal

For powder bed and vat processes, internal gaps and cavities trap material:

| Process | Concern | Design response |
| --- | --- | --- |
| SLS / MJF | Loose powder trapped in cavities and gaps | Provide escape holes, generally larger than the gap and located at low points; avoid fully enclosed voids |
| Metal PBF | Trapped powder adds mass and can sinter | Escape holes plus planned cleaning (compressed air, vibration, ultrasonic) |
| SLA / DLP | Uncured liquid resin traps inside cavities and cures later, causing damage or leakage | Drain holes (commonly at least two, to avoid vacuum lock), rinse with solvent |
| Material jetting | Support gel or wax fills gaps | Make sure the removal method (water jet, dissolving bath, heat) can reach the gap |

A general rule is to supply **at least two openings** per enclosed cavity so one admits air while the other drains material. Exact opening diameters depend on powder particle size and flowability, so follow the machine vendor's guidance.

### Tolerance Compensation Strategies in CAD

Because the printed gap differs from the nominal gap, CAD workflows often use one of these strategies:

1. **Parametric clearance variable**: Define a global parameter (for example, `clearance = 0.3 mm`) and drive every mating feature from it, including offsets of holes, pins, slots, and gaps. This enables rapid recalibration per machine.
2. **Feature-level offsets**: Offset hole diameters by a measured amount (for example, add 0.1 to 0.2 mm to small holes in FDM) and leave external dimensions nominal. [Inference] The exact amount depends on the printer and slicer settings.
3. **Process-scale compensation**: Apply uniform or axis-specific scaling to the whole model to counter known shrinkage. Powder-bed polymer and sintered metal or ceramic workflows rely on this.
4. **Slicer-side compensation**: Use horizontal expansion or "XY size compensation" settings. This changes all features by the same amount and can conflict with feature-level offsets, so avoid applying both without a calibration.
5. **Calibration coupon library**: Maintain a standard set of test prints (clearance ladder, hole-size ladder, pin-and-hole fits) and record results per machine, material, and parameter profile.

A **clearance ladder** is a coupon with the same joint repeated at stepped gap values, for example 0.1, 0.2, 0.3, 0.4, 0.5 mm. After printing, the smallest gap at which parts separate and move freely defines the practical minimum for that setup.

The following sketch shows how a parametric clearance feeds a pin-and-hole pair in Python-style pseudocode. The structure is generic and does not assume a specific CAD library.

```python
# Parametric clearance driving a pin-in-bore joint (pseudocode)
clearance      = 0.30      # mm per side, calibrated on target machine
hole_comp      = 0.10      # mm added to small-hole diameter, calibrated
pin_diameter   = 6.0       # nominal functional pin diameter, mm

bore_diameter  = pin_diameter + 2 * clearance + hole_comp
axial_gap      = 0.30      # mm at pin ends

print("Bore diameter (mm):", bore_diameter)   # 6.7
```

**Output**

The script prints `Bore diameter (mm): 6.7`, giving a diametral clearance of 0.7 mm including the hole compensation. This is a deliberately large demonstration value, and a real design should pick values from a calibration print.

### Designing Specific Assembly Features

#### Alignment and Locating Features

- **Pins and sockets**: Use a slightly tapered or chamfered pin tip and a lead-in chamfer on the hole for self-alignment.
- **Tongue-and-groove and dovetails**: Add clearance on the sliding faces and a locating stop.
- **Magnet pockets**: Make the pocket slightly oversized and glue or press-fit the magnet. Leave a thin cover layer if the magnet should be hidden, but account for magnetic holding force dropping with distance.
- **Registration keys**: Asymmetric features prevent wrong-orientation assembly.

#### Fastening Features

- **Screw bosses**: For self-tapping screws into plastic, the pilot hole is typically smaller than the screw major diameter. Check the screw manufacturer's guidance and test in the printed material.
- **Heat-set inserts**: The hole must match the insert's recommended diameter and depth, with room for displaced plastic to flow. Compensate for printer-specific hole shrinkage.
- **Nut traps**: The across-flats dimension of the nut plus clearance sets the pocket width. Orient the pocket so it prints without supports, or add a sacrificial bridging layer.
- **Through-holes for bolts**: Add clearance above the nominal bolt diameter to account for hole undersize.

#### Living Hinges and Flexures

Thin, flexible sections allow repeated bending when printed from suitable materials (for example, polypropylene or TPU, or nylon in powder processes). Orient so bending does not open layer boundaries. Fatigue life is highly process and material dependent and should be tested.

### Assembly Modeling in CAD

#### Part-Level and Assembly-Level Workflow

1. **Top-down layout**: Start with a skeleton sketch or master model that defines mounting interfaces, motion axes, and envelopes, so all parts derive from shared references.
2. **Mates and constraints**: Use constraints that represent the intended motion (revolute, prismatic, cylindrical) to verify range of motion before printing.
3. **Interference and clearance analysis**: Most CAD systems offer a minimum-distance or interference-detection tool. Run it over the full range of motion and confirm the minimum gap is at least the design clearance.
4. **Exploded views and BOM**: For discrete assemblies, document assembly order and fastener count.
5. **Export strategy**: Export each part as its own mesh (STL or 3MF object) for discrete assembly. For PIP, keep all bodies in a single build with their relative positions intact. The 3MF format supports multiple objects and per-object properties in one file.

#### Checking Minimum Gap

For two bodies $A$ and $B$ with surfaces $\partial A$ and $\partial B$, the minimum gap is:

$$g_{\min} = \min_{\mathbf{a} \in \partial A,\ \mathbf{b} \in \partial B} \lVert \mathbf{a} - \mathbf{b} \rVert$$

A gap analysis should confirm $g_{\min} \ge c_{\text{required}}$ at every pose in the motion range, and not just in the assembled rest position.

#### Mesh Considerations

STL exports tessellate curved surfaces, so a coarse tessellation can push a gap smaller than designed on the concave side of a curve. Use a chord tolerance well below the clearance (a common practice is a tolerance of a small fraction of the gap) and re-run the interference check on the exported mesh. Overlapping or touching shells in the mesh will be merged by slicers, which fuses PIP parts. Confirm that no shells intersect.

### Multi-Material and Multi-Color Assemblies

Multi-material printing can add soft seals, flexible hinges, and support interfaces:

- **Soluble support interfaces** (for example, in dual-extrusion FDM) make PIP gaps reliably clean. Compatibility between build and support materials is machine specific.
- **Soft/hard combinations** can produce overmolded-like grips or gaskets in one print, with adhesion between materials depending on the pair used. [Unverified] Adhesion strength across material interfaces varies, so test it for the specific material pair.
- **Material jetting** can print gradient or blended materials in a single build, enabling assemblies with integrated flexible joints.

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| PIP parts fused solid | Gap too small, over-extrusion, thermal bleed | Increase clearance, reduce flow, orient to open the gap, pre-test with a clearance ladder |
| Joint too loose or wobbly | Clearance too large, under-extrusion | Reduce clearance, recalibrate flow |
| Joint binds only at some angles | Anisotropic gap, stair-stepping, tessellation | Reorient, increase clearance, refine the mesh |
| Pin will not enter hole | Hole undersize, elephant's foot | Increase hole diameter, add a chamfer, ream |
| Support trapped in gap | Supports generated inside narrow clearance | Redesign to self-supporting geometry or use soluble support |
| Trapped powder or resin | No escape paths | Add drain/escape holes and cleaning procedure |
| Snap fit cracks | Strain exceeded or layer lines aligned with bending stress | Lower strain, increase fillet radius, reorient layers |
| Parts print with different shrinkage | Different orientations or masses | Normalize orientation, apply per-part compensation |

### Design Checklist

1. Choose the AM process and material first, since all clearance values depend on them.
2. Define a global parametric clearance and per-feature compensation.
3. Select a build orientation that gives the best gap accuracy on critical mating features.
4. Make gaps self-supporting or provide a removal path for supports.
5. Add powder and resin escape openings (minimum two per enclosed cavity).
6. Run a gap and interference check over the full motion range, on the exported mesh.
7. Print a clearance coupon on the target machine and calibrate.
8. Print a prototype, test function and cycle life, and iterate.
9. Document the process parameters alongside the design so results are reproducible.

**Conclusion**

Assemblies and print-in-place designs succeed in AM when the digital model encodes the process, not just the nominal geometry. Clearance values, orientation, support strategy, and removal paths must all be chosen together. Parametric clearance variables, calibration coupons, and mesh-level gap checks turn what is otherwise trial and error into a repeatable workflow. Because machine, material, and parameter differences can shift results significantly, the numbers given here are only starting points, and every new setup should be calibrated through test prints and validated functionally.

**Related Topics**

- Geometric dimensioning and tolerancing (GD&T) applied to AM parts
- Snap-fit and living hinge design calculations for printed polymers
- Support structure design and removal strategies
- Design for Additive Manufacturing (DfAM) rules by process
- Heat-set inserts, threaded features, and fastener design in printed parts
- Compliant mechanism design and flexure optimization
- Calibration test prints: clearance ladders, tolerance towers, and fit coupons
- Powder removal and depowdering procedures for SLS, MJF, and metal PBF
- Gear and bearing design for print-in-place mechanisms
- Mesh export settings, tessellation tolerance, and 3MF multi-object builds