## Material Jetting Design Rules


### Overview

Material Jetting (MJ), defined in ISO/ASTM 52900 as an additive process in which droplets of feedstock material are selectively deposited, builds parts by jetting tiny droplets of liquid photopolymer (or, in other variants, wax or nanoparticle suspensions) from inkjet-style print heads onto a build platform. Each deposited layer is immediately cured by UV lamps that travel with the print head. Because the print head array contains many nozzles and can jet more than one material, the process can mix model materials, support materials, colors, and elastomeric and rigid resins within a single part.

Common commercial implementations and variants include:

| Variant | Description | Typical Examples |
| --- | --- | --- |
| **PolyJet-type photopolymer jetting** | UV-curable acrylic photopolymers jetted and cured layer by layer, with a separate soluble or removable support material | Rigid, rubber-like, transparent, and full-color resins; multi-material digital composites |
| **MultiJet-type (MJP) wax/photopolymer** | Photopolymer model material with wax-like support melted away after printing | High-resolution parts, patterns for investment casting |
| **Drop-on-demand (DOD) wax jetting** | Molten wax droplets deposited and solidified by cooling | Investment casting patterns, jewelry masters |
| **Nanoparticle jetting (NPJ)** | Liquid carrying metal or ceramic nanoparticles jetted, followed by thermal removal of the carrier and sintering | Small dense metal or ceramic parts [Inference — availability and maturity vary by vendor] |

This reference focuses mainly on photopolymer material jetting, which is the dominant form, and notes where wax and nanoparticle variants differ.

Design rules for material jetting are shaped by four physical realities:

1. **Overhangs need support.** Liquid droplets cannot be deposited over empty space, so every downward-facing surface requires sacrificial support material, unlike binder jetting where the powder bed carries the part.
2. **Droplet size and UV cure define resolution.** Layer thickness is very thin (typically about 14–50 µm), which produces smooth surfaces and fine detail, but each droplet spreads slightly before curing.
3. **Photopolymers are polymers with limited thermal and mechanical performance.** Parts are sensitive to heat, humidity, long-term UV exposure, and creep, so design intent usually favors visual, fit-check, and functional prototype use rather than structural end-use.
4. **Multi-material capability changes the design space.** Geometry, color, stiffness, and transparency can vary voxel by voxel, so design rules include material-assignment rules as well as geometric ones.

> All numeric values in this reference are **typical starting values** drawn from common photopolymer systems. Actual limits vary with machine, resin, layer thickness, print mode (glossy or matte), orientation, and software version. Validate against the manufacturer's design guide and a test build.

**Key Points**

- Material jetting offers the **highest surface quality and resolution** among common polymer processes, along with native multi-material and full-color capability.
- Design rules divide into **geometric limits** (walls, holes, features), **support rules** (orientation, support removal), **material-assignment rules** (digital materials, color, transparency), and **post-processing rules** (cleaning, finishing).
- The main drawbacks driving design decisions are **support removal effort**, **material cost**, and **limited thermal and long-term mechanical performance**.

---

### Process Fundamentals That Drive the Rules

#### Process Cycle

```mermaid
flowchart TD
    A[Slice model into layers and assign materials per voxel] --> B[Print head jets model and support droplets]
    B --> C[UV lamps cure the deposited layer]
    C --> D[Roller or planarizer levels layer, if used]
    D --> E{More layers?}
    E -- Yes --> A
    E -- No --> F[Remove part from build tray]
    F --> G[Remove support: water jet, soak, or dissolve]
    G --> H[Optional sanding, polishing, coating, painting]
    H --> I[Finished part]
```

#### Droplet and Layer Parameters

Typical photopolymer droplet volumes are on the order of picoliters, with layer thicknesses of roughly **14–32 µm** for high-resolution modes and up to about **50 µm** or more for fast modes. Resolution in the XY plane is set by the nozzle spacing and droplet spread, and typically falls around 600–1700 dpi equivalent depending on the system, while Z resolution equals the layer thickness. A simple relation links layer thickness, droplet volume, and coverage:

$$t_{layer} \approx \frac{V_{drop} \cdot n_{drops}}{A_{cell}}$$

where $V_{drop}$ is the volume of an individual droplet, $n_{drops}$ is the number of droplets deposited per pixel cell, and $A_{cell}$ is the cell area. This is a simplified volume-balance model that ignores droplet spreading and cure shrinkage, so real systems rely on calibrated process parameters.

#### Cure Shrinkage

Photopolymers shrink as monomers convert to polymer, typically by a few percent by volume. Material jetting minimizes accumulated error because each thin layer cures immediately, but residual stress can still cause **curl** and slight warping in large flat parts, particularly with rigid resins. The volumetric shrinkage and the related linear approximation are:

$$\varepsilon_{lin} \approx \frac{1}{3}\,\varepsilon_{vol}$$

For example, with $\varepsilon_{vol} = 3\%$, the linear shrinkage is approximately $1\%$. This isotropic approximation is a screening estimate, and measured shrinkage in jetted parts can be anisotropic [Inference].

#### Why Supports Are Mandatory

Droplets deposited over unsupported space would fall, merge, or sag before curing. The printer therefore jets a second, sacrificial material in every region beneath overhangs, inside internal voids that open to the build tray, and around delicate features. Support materials fall into two main categories:

| Support Type | Removal Method | Typical Use |
| --- | --- | --- |
| **Gel-like or soft photopolymer support** | Water jet, manual removal, brushing | Fast removal, common on rigid and flexible parts |
| **Soluble support** | Dissolved in a bath (often caustic or specialized solution) | Complex internal geometry, delicate features |
| **Wax support** | Melted in an oven or heated bath | Wax-based MultiJet and DOD systems |

---

### Geometry Design Rules

#### Minimum Wall Thickness

Wall thickness limits depend on whether the wall is self-supporting and on the stiffness of the resin. Flexible and rubber-like materials need thicker walls to avoid tearing during support removal.

| Feature | Typical Rigid Photopolymer | Typical Flexible/Rubber-like |
| --- | --- | --- |
| Minimum supported wall | 0.3–0.6 mm | 0.5–1.0 mm |
| Recommended robust wall | ≥ 1.0–1.5 mm | ≥ 1.5–2.0 mm |
| Minimum unsupported wall (free-standing) | ≥ 0.6–1.0 mm | ≥ 1.0–2.0 mm |
| Maximum recommended solid section | Avoid > ~25–50 mm solid blocks without need | Same |

Thin walls survive printing because of the support material around them, but may break during water jetting or manual support removal. Large thick solid sections increase material cost and can build up heat from UV curing, which may cause slight warping, so hollowing is often preferred when function allows [Inference — depends on resin and cure settings].

#### Minimum Feature Size

- **Pins and posts:** minimum diameter ≈ 0.5–1.0 mm; aspect ratio (height to diameter) ideally ≤ 5:1 to 10:1 for rigid resins to survive support removal.
- **Embossed text:** line width ≥ 0.3–0.5 mm and height ≥ 0.2–0.5 mm.
- **Engraved text:** line width ≥ 0.4–0.6 mm and depth ≥ 0.3–0.5 mm.
- **Fine details and textures:** features down to ~0.1–0.2 mm are visible in the best modes, but should not be relied on for function.
- **Sharp edges:** very sharp tips are possible but fragile, so a small radius (≥ 0.1–0.2 mm) is advisable.

#### Holes and Channels

Because support is jetted into every void, hole size is governed mostly by **support removal access** rather than overhang geometry.

| Feature | Typical Guidance |
| --- | --- |
| Minimum through hole diameter | ≥ 0.5–1.0 mm for rigid resins (smaller possible but support may not clear) |
| Minimum channel for reliable support removal | ≥ 1.5–3.0 mm for straight, short channels |
| Long channels | Increase diameter with length; avoid length-to-diameter > ~10:1 where support is hard to flush |
| Escape openings for enclosed cavities | At least two openings so support material can be flushed out |

Wax and soft gel supports can be flushed with a water jet, but narrow, tortuous channels hold residue. Soluble supports can dissolve in a bath, which helps for internal geometry, at the cost of longer cycle time.

#### Enclosed Voids

Fully enclosed cavities cannot be cleared of support material and will remain filled with sacrificial material, adding mass and sometimes causing later dimensional change if the support absorbs moisture or leaches [Inference]. Always include **at least two openings** (an entry and an exit) of adequate size, ideally ≥ 3–5 mm for complex cavities.

#### Overhangs and Support Interfaces

All overhangs print with support. The design implications are about **surface quality and removal**:

- Surfaces in direct contact with support material typically print **matte** and slightly rougher than surfaces exposed to the air (often glossy), so critical visible faces should be oriented to avoid support contact.
- Shallow overhang angles produce larger support-contact areas and more visible texture. Steeper angles reduce contact area.
- Interlocked supports in complex internal geometry (such as chain links or articulated joints) can be printed in place, but require **adequate clearance** to allow support removal (see the clearance section below).

#### Clearances for Moving and Assembled Parts

Material jetting can print assemblies with moving parts in a single build, because support fills the gaps.

| Feature | Typical Minimum Clearance |
| --- | --- |
| Gap between parts that must move (rigid) | 0.2–0.5 mm |
| Gap for easy support flushing | ≥ 0.5–1.0 mm |
| Hinge, pin-in-hole clearance | ≥ 0.3–0.6 mm radial |
| Press or snap-fit tolerance | Test iteratively, as parts may absorb or release moisture |

Gaps smaller than about 0.2 mm risk fusing parts together because support residues cure or droplets spread across the gap. Larger clearances ease cleaning but loosen fit.

#### Edges, Corners, and Fillets

- Add **fillets of ≥ 0.3–0.5 mm** at internal corners to reduce stress concentrations during support removal.
- Avoid knife edges and extremely thin tapers in rigid materials as they chip easily.
- Use **gradual thickness transitions** to limit curl and warping in large flat parts.

#### Large Flat Surfaces and Warp

Large flat parts, especially in rigid resins, can curl as layers cure. Mitigations:

- Orient large flat surfaces **vertically or at an angle** rather than flat on the tray when dimensional accuracy is critical [Inference].
- Add stiffening ribs, curved geometry, or break up large planar regions.
- Keep thickness uniform to avoid differential shrinkage.

---

### Orientation Rules

Orientation affects surface finish, support volume, accuracy, build time, and warping.

| Factor | Effect |
| --- | --- |
| **Surface finish** | Faces exposed to air generally print glossy (or matte if a matte mode is selected), while support-contact faces are matte and rougher. Orient cosmetic faces up or sideways |
| **Support volume and cost** | More overhang means more support material, which adds cost, cleaning effort, and print time |
| **Build time** | Total Z height strongly affects print time since each layer is a full pass of the print head. Lower height with larger footprint can be faster for small parts but uses more tray area |
| **Dimensional accuracy** | Accuracy can vary between X, Y, and Z axes. Orient critical dimensions along the axis with the best accuracy [Inference — machine-specific] |
| **Warping** | Large flat faces parallel to the tray are most prone to curl |
| **Mechanical anisotropy** | Jetted parts are less anisotropic than extrusion parts, but layer-interface strength may still differ slightly from in-layer strength, depending on resin |
| **Tray packing** | Multiple parts can be nested with small gaps, since there is no powder to separate. Spacing is set by support removal needs |

```mermaid
flowchart LR
    A[Identify cosmetic and functional faces] --> B[Avoid support contact on critical faces]
    B --> C[Minimize overhang area]
    C --> D[Check large flat surfaces for curl risk]
    D --> E[Evaluate Z height and build time]
    E --> F[Select orientation and print mode glossy or matte]
```

---

### Multi-Material and Color Design Rules

One of the strongest advantages of material jetting is voxel-level control of material and color. This introduces design rules not found in single-material processes.

#### Digital Materials

By mixing droplets of two or more base resins in controlled ratios, the printer creates **digital materials** with intermediate properties.

| Property Range | Example Use |
| --- | --- |
| Rigid to rubber-like graded stiffness (Shore hardness gradient) | Overmolded grips, soft-touch surfaces, gaskets, seals |
| Opaque to transparent | Lenses, light guides, anatomical models with visible internal structures |
| Different colors within one part | Full-color prototypes, medical models, packaging mockups |
| Heat-deflection variations | Mixed rigid materials with improved temperature resistance [Inference — vendor-specific] |

#### Rules for Multi-Material Parts

- **Interface design:** gradual transitions between hard and soft zones reduce stress concentration. Abrupt rigid-to-flexible boundaries can delaminate under repeated loading, particularly if the contact area is small.
- **Minimum feature size per material:** each material region should be larger than the droplet spread, typically ≥ 0.3–0.5 mm, otherwise the materials blend.
- **Overmold thickness:** soft layers over a rigid core are commonly ≥ 0.5–1.0 mm for durability.
- **Use separate shells or bodies** in the CAD export so the slicer can assign a different material to each. Typical workflows rely on multi-body files (such as 3MF or VRML for color) rather than a single STL.
- **Color:** full-color workflows use texture-mapped or per-face colored files. Color is typically added by CMYK-like resin droplets plus white, and colors near thin walls can appear different because light transmission varies with thickness [Inference].
- **Transparent parts:** orient transparent surfaces to avoid support contact, and plan clear-coating or polishing because the as-printed surface is hazy where it touched support.

#### Material Selection Summary

| Material Class | Typical Strength | Typical Use | Design Note |
| --- | --- | --- | --- |
| Rigid opaque | Moderate tensile strength, low impact | Form and fit prototypes, cosmetic models | Brittle compared with engineering thermoplastics |
| Transparent rigid | Moderate | Lenses, fluid-flow visualization | Needs polishing to achieve clarity |
| Rubber-like (Shore 27–95A range) | Low modulus, high elongation | Seals, grips, wearables | Thicker walls, tear risk during cleaning |
| High-temperature | Higher heat deflection | Hot-water testing, light thermal use | Still limited versus metals or engineering plastics |
| Dental/biocompatible | Certified for specific uses | Surgical guides, dental models | Subject to regulatory and sterilization limits [Unverified for any specific application] |
| Wax / castable | Low-ash, burns out cleanly | Investment casting patterns | Design for burnout and gating |

---

### Support Removal and Post-Processing Rules

#### Support Removal Methods

| Method | Used For | Design Implication |
| --- | --- | --- |
| **Water jetting** | Gel-like supports on most photopolymer parts | Needs access for water jet, avoid deep narrow cavities |
| **Manual picking and brushing** | Remaining residue | Leave tool access, avoid fragile thin features near supports |
| **Soluble bath (agitated or heated)** | Soluble supports for complex geometries | Fine internal channels are feasible but cycle time is longer |
| **Oven or hot-bath melting** | Wax supports | Part must tolerate the melt temperature without softening |
| **Ultrasonic cleaning** | Fine residue | Avoid for fragile features |

#### Surface Finishing

As-printed surface roughness is generally very good, with typical Ra around **0.5–5 µm** depending on mode and orientation (values indicative only). Support-contact faces are rougher.

- **Sanding and polishing:** works on rigid resins, allowing near-transparent finishes on clear parts.
- **Coating and painting:** UV-stable clear coats improve color retention and reduce moisture uptake.
- **Priming and painting:** common for appearance models and presentation prototypes.
- **Machining:** rarely needed, but drilling and tapping of rigid photopolymers is possible with care.

#### Dimensional Accuracy

Typical accuracy for photopolymer material jetting is around **±0.1 mm for small features, or ±0.1–0.2% of the dimension for larger features, whichever is greater** [Inference — machine and material dependent]. Accuracy for flexible materials is generally lower than for rigid ones. For critical dimensions, print test coupons and compensate in CAD.

#### Environmental and Aging Considerations

- **UV exposure:** many photopolymers yellow or become brittle with prolonged UV light.
- **Humidity and moisture:** parts can absorb water, changing dimensions and mechanical properties. Soak or store accordingly.
- **Heat and creep:** heat deflection temperatures are relatively low, typically in the range of roughly 45–100 °C depending on resin, so parts near heat sources can deform or creep.
- **Chemical exposure:** solvents and oils may swell or crack parts.

These properties limit functional end-use, and design verification should include relevant environmental testing [Inference].

---

### Design for Wax and Investment Casting

Wax and castable photopolymer jetting is widely used for casting patterns.

- **Burnout behavior:** castable materials are designed to burn out with minimal ash, but thick solid sections can expand during heating and crack the investment shell. Hollow or lattice interior designs with drain paths reduce this risk [Inference — depends on the specific castable material].
- **Gating and sprues:** design or add sprue attachments to the pattern, and consider casting flow direction when positioning thin features.
- **Wall thickness:** typical minimum pattern wall of ~0.3–0.5 mm for jewelry-scale parts, thicker for engineering-scale castings.
- **Surface quality:** because the cast replicates pattern surface, support contact marks should be oriented away from critical faces.
- **Shrinkage allowance:** account for both pattern material expansion and metal casting shrinkage, usually handled through scaling factors derived empirically.

---

### Lightweighting, Lattices, and Hollowing

Material jetting can print lattices, but support removal and cost constrain their use.

- **Hollow bodies** reduce cost and mass but need **two or more drain holes** (≥ 3–5 mm) for support removal.
- **Lattice struts:** minimum strut diameter ≈ 0.5–1.0 mm for rigid resins, thicker for flexible ones.
- **Cell size:** open enough for support flushing, typically ≥ 2–4 mm, with larger cells for deep lattices.
- **Soluble support** is preferable for dense lattices.
- **Flexible lattices** (rubber-like) can create tunable cushioning structures. Compression behavior is nonlinear, so test iteratively. A common first-order lattice stiffness scaling is:

$$\frac{E^*}{E_s} \approx C \left(\frac{\rho^*}{\rho_s}\right)^n$$

where $E^*$ is effective modulus, $E_s$ is solid material modulus, $\rho^*/\rho_s$ is relative density, $C$ is a geometric constant, and $n \approx 1$ for stretch-dominated and $n \approx 2$ for bending-dominated lattices. Elastomer lattices deform nonlinearly and viscoelastically, so this relation is only a rough guide [Inference].

---

### Design Checklist

**Example:** Pre-release review for a photopolymer material jetting part.

1. Material, machine, and print mode (glossy or matte, resolution) selected and the supplier design guide consulted.
2. Orientation chosen to keep cosmetic and transparent faces free of support contact.
3. Wall thickness ≥ supplier minimum, and ≥ 1.0–1.5 mm for robust rigid features (thicker for flexible).
4. Pins, posts, and thin features assessed for survival during support removal.
5. All enclosed cavities have at least two openings sized for support flushing.
6. Channel diameters sized to allow support removal, with long channels enlarged.
7. Moving-part clearances ≥ 0.3–0.6 mm and checked against fusing risk.
8. Internal corners filleted, with knife edges avoided.
9. Large flat surfaces checked for curl, and ribs or reorientation added if needed.
10. Multi-material regions defined as separate bodies, with gradual transitions and adequate feature size.
11. Environmental exposure (UV, heat, moisture, chemicals) compared with resin limits.
12. Post-processing defined: support removal method, sanding, polishing, coating, painting.
13. Inspection plan defined: dimensional check, visual inspection, and functional test as appropriate.

---

### Worked Example: Redesigning a Handheld Device Prototype

**Original design (injection-molding mindset):**

- Two-piece shell with 1.2 mm walls and snap-fit tabs
- Sealed internal cavity for a battery mock-up
- A rigid button and a separately molded rubber grip
- 0.1 mm clearance between the button and housing opening
- Large flat 120 mm × 60 mm top face

**Problems identified for material jetting:**

- A sealed cavity will stay filled with support material.
- The 0.1 mm button clearance is below the typical minimum, so the button will fuse to the housing.
- Separate grip and housing would require assembly and may not represent the final feel.
- The large flat top face may curl and the support-contact surface (if printed flat on the tray) will be matte.
- Thin snap-fit tabs in rigid photopolymer are brittle and may break during support removal.

**Redesign:**

- Add two 5 mm drain ports to the battery cavity, with plugs designed as separate parts.
- Increase button clearance to 0.4 mm radial and add a small chamfer to ease flushing.
- Print the grip as a **rubber-like overmold of 1.0 mm thickness** in a multi-body file, with a graded transition to the rigid housing.
- Orient the housing so the top face is inclined at about 30–45° to the tray, placing the cosmetic face upward and reducing curl risk.
- Thicken snap tabs to 1.5 mm with 0.5 mm fillets and test iteratively with the actual material.
- Select glossy mode for the cosmetic shell, and plan UV-stable clear coating.

**Output:** A single-build prototype that includes a soft-touch grip, functional button clearance, clean internal cavities, and a high-quality cosmetic surface. Quantitative accuracy and fit depend on the printer, resin, and finishing, and should be confirmed by a trial print.

---

### SVG Reference Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="Arial, sans-serif" font-size="12">
<title>Material Jetting Support Interface and Surface Finish (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Material Jetting Support Interface and Surface Finish (svg_diagram)</text>

<rect x="40" y="270" width="560" height="12" fill="#888888" />
<text x="320" y="300" text-anchor="middle" fill="#444444">Build tray (build direction is upward)</text>

<rect x="120" y="200" width="200" height="70" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="220" y="240" text-anchor="middle" fill="#6a1b9a">Support material</text>

<rect x="80" y="120" width="320" height="80" fill="#bbdefb" stroke="#0d47a1" stroke-width="2" />
<rect x="80" y="120" width="60" height="150" fill="#bbdefb" stroke="#0d47a1" stroke-width="2" />
<text x="260" y="165" text-anchor="middle" fill="#0d47a1">Model material</text>

<line x1="240" y1="120" x2="240" y2="90" stroke="#2e7d32" stroke-width="1.5" />
<text x="240" y="82" text-anchor="middle" fill="#2e7d32">Air-exposed face: glossy, smoother</text>
<line x1="300" y1="200" x2="470" y2="215" stroke="#c62828" stroke-width="1.5" />
<text x="470" y="212" fill="#c62828">Support-contact face:</text>
<text x="470" y="228" fill="#c62828">matte, rougher</text>

<rect x="470" y="130" width="130" height="90" fill="#e8f5e9" stroke="#1b5e20" stroke-width="2" />
<circle cx="535" cy="175" r="22" fill="#f3e5f5" stroke="#6a1b9a" stroke-dasharray="4,3" />
<line x1="535" y1="153" x2="535" y2="130" stroke="#1b5e20" stroke-width="3" stroke-dasharray="3,2" />
<text x="535" y="118" text-anchor="middle" fill="#1b5e20">Drain port clears support</text>
</svg>

---

### Conclusion

Material jetting design rules center on the fact that the process trades **supportless freedom** for **supported precision**. Every overhang and void is filled with sacrificial material, so designs must keep that support removable: provide generous openings, adequate clearances, and orientation that keeps cosmetic and transparent faces away from support contact. In exchange, the process offers fine resolution, smooth surfaces, and voxel-level multi-material and color control, which enable overmolded soft-touch features, graded stiffness, and realistic appearance models in a single build. Designers should respect the limits of photopolymers (heat, UV, moisture, creep), choose wall thickness and fillets to survive support removal, and rely on trial prints and supplier guidelines for tolerances and fit. The numeric values here are starting points, and the controlling data are the manufacturer's design guide and qualification builds.

---

**Related Topics**

- Photopolymer chemistry and cure kinetics in inkjet-based processes
- Support material formulations and removal optimization
- Multi-material and graded-property design (digital materials, voxel-level control)
- Full-color 3D printing workflows (3MF, VRML, texture mapping)
- Wax and castable resin patterns for investment casting
- Nanoparticle jetting and sintering of metals and ceramics
- Design for transparency and optical-quality printed parts
- Medical and dental models: biocompatibility and regulatory considerations
- Surface finishing: sanding, polishing, coating, and painting of photopolymers
- Design rules for other processes (vat photopolymerization, material extrusion, sheet lamination)