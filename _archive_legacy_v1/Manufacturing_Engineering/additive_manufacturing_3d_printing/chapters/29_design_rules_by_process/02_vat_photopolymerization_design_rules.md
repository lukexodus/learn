## Vat Photopolymerization Design Rules


### Scope and Process Context

Vat photopolymerization (VPP) is the ISO/ASTM 52900 additive manufacturing category in which liquid photopolymer resin in a vat is selectively cured by light-activated polymerization. The main implementations are:

- **Stereolithography (SLA):** A laser (typically UV, around 355–405 nm) scans each layer's cross-section point by point.
- **Digital Light Processing (DLP):** A projector cures an entire layer image at once, using a pixel matrix.
- **Masked SLA (mSLA / LCD):** An LCD mask in front of a UV LED array shapes each layer image, widely used in desktop machines.
- **Continuous methods (CLIP and similar):** An oxygen-permeable window creates a "dead zone" that lets the part be drawn continuously rather than layer by layer.
- **Two-photon polymerization (2PP):** A focused femtosecond laser cures voxels inside the resin volume for micro- and nano-scale features.

Design rules for VPP follow from the physics of the process:

- **Photopolymerization kinetics:** Cure depth and lateral cure width depend on exposure dose, resin absorbance, and light-source optics.
- **Resin polymerization shrinkage:** Typical volumetric shrinkage is a few percent and creates internal stress and distortion. [Unverified: varies by resin chemistry]
- **Peel forces:** In bottom-up systems, each cured layer must be separated from the vat window, loading the part and its supports.
- **Liquid resin entrapment:** Uncured resin trapped in cavities cannot drain and can cause suction effects and incomplete cleaning.
- **Post-cure dependence:** Final mechanical properties and dimensions develop during UV and thermal post-curing.

> All numeric values below are typical starting points for desktop and professional VPP systems. Actual behavior varies with machine, resin, layer thickness, orientation, and post-processing. Validate critical features with test coupons and follow the resin and machine manufacturer's guidelines.

**Key Points**

- Design for liquid drainage, peel forces, support access, and post-cure shrinkage, not only for the final CAD shape.
- VPP achieves fine detail and smooth surfaces, but parts are often brittle or sensitive to aging, so wall thickness and stress concentrations matter.
- Most VPP failures come from trapped resin, unsupported islands, large flat cross-sections, and thin features that break during peeling or cleaning.

---

### Governing Process Parameters

| Parameter | Symbol | Typical range |
| --- | --- | --- |
| Layer thickness | $h$ | 25 – 100 µm (SLA/DLP/mSLA); thinner for 2PP |
| XY pixel size or laser spot | $p$ | 25 – 100 µm (DLP/mSLA); about 50 – 150 µm spot (SLA) |
| Critical exposure | $E_c$ | Resin-specific (mJ/cm²) |
| Penetration depth | $D_p$ | Resin-specific (typically 50 – 300 µm) [Unverified: varies widely] |
| Exposure dose | $E_0$ | Set by light intensity and exposure time |

**Jacobs working curve.** For a single-photon resin, cure depth $C_d$ is described by:

$$C_d = D_p \ln\left(\frac{E_0}{E_c}\right)$$

Here $D_p$ is the resin's penetration depth, $E_0$ is the surface exposure dose, and $E_c$ is the critical exposure below which the resin does not gel. The cure depth must exceed the layer thickness (usually by a margin) so each layer bonds to the previous one:

$$C_d \ge h + \text{overcure margin}$$

Excess exposure improves adhesion but widens features and reduces detail, which is why the working curve is calibrated per resin.

**Lateral cure width.** The same working-curve logic applies in the lateral direction, so cured lines and pixels grow slightly beyond their nominal size ("overcure" or "dot gain"). This produces small features that are wider than designed and holes or gaps that are narrower than designed.

**Layer count.** For a part of height $H$:

$$N = \frac{H}{h}$$

Smaller layers reduce stair-stepping and improve vertical resolution but increase print time.

**Stair-step error.** For a surface inclined at angle $\alpha$ from the horizontal, the maximum deviation from the ideal surface is approximately:

$$c = h\cos\alpha$$

Because layer thickness in VPP is typically 25–100 µm, stair-stepping is far less visible than in material extrusion. It is still noticeable on shallow slopes and shows as banding.

---

### Part Orientation

Orientation has a larger effect in VPP than in most other processes because it affects supports, peel force, drainage, surface quality, and distortion all at once.

**Orientation rules**

- Tilt flat parts, typically about 30–45° from the build plate, to reduce peel force per layer and reduce suction. Large cross-sections printed flat produce the highest peel loads in bottom-up systems.
- Orient cup-shaped or hollow parts so the open side faces down (tilted) or so that drain paths exist. Opening facing upward at 0° can trap resin and cause suction cups.
- Place cosmetic or critical faces so they face away from supports. The downward-facing surface of an overhang receives supports and shows contact marks.
- Orient long, thin parts at an angle rather than perfectly vertical to improve stability and reduce peel loads.
- Minimize the maximum cross-sectional area per layer, since peel force scales with cured area.
- Consider anisotropy. Mechanical properties are often slightly different in XY versus Z because of layer bonding, though VPP parts are generally closer to isotropic than FFF parts. [Unverified: depends on resin and post-cure]

| Feature | Orientation consideration |
| --- | --- |
| Large flat plate | Tilt to reduce peel area; avoid printing perfectly flat |
| Hollow cup / enclosure | Open end angled down, with drain holes |
| Thin pin or post | Tilt slightly; add supports along its length |
| Critical cylindrical bore | Axis near vertical gives the roundest shape, but check for trapped resin |
| Cosmetic face | Angle away from supports, ideally facing up or sideways |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 280" width="560" height="280" role="img">
<title>Part Orientation and Peel Area (svg_diagram)</title>
<rect x="0" y="0" width="560" height="280" fill="#ffffff" />
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Part Orientation and Peel Area (svg_diagram)</text>
<line x1="30" y1="60" x2="250" y2="60" stroke="#333333" stroke-width="3" />
<text x="30" y="50" font-family="sans-serif" font-size="12" fill="#111111">Build plate</text>
<rect x="70" y="60" width="140" height="14" fill="#cbd2d9" stroke="#333333" />
<rect x="70" y="74" width="140" height="14" fill="#cbd2d9" stroke="#333333" />
<rect x="70" y="88" width="140" height="14" fill="#cbd2d9" stroke="#333333" />
<line x1="30" y1="230" x2="250" y2="230" stroke="#c0392b" stroke-width="3" />
<text x="30" y="250" font-family="sans-serif" font-size="12" fill="#c0392b">Vat window</text>
<text x="30" y="150" font-family="sans-serif" font-size="12" fill="#111111">Flat: large area per layer</text>
<text x="30" y="166" font-family="sans-serif" font-size="12" fill="#111111">= high peel force</text>
<line x1="300" y1="60" x2="530" y2="60" stroke="#333333" stroke-width="3" />
<text x="300" y="50" font-family="sans-serif" font-size="12" fill="#111111">Build plate</text>
<polygon points="350,60 400,60 470,160 420,160" fill="#cbd2d9" stroke="#333333" />
<line x1="300" y1="230" x2="530" y2="230" stroke="#c0392b" stroke-width="3" />
<text x="300" y="250" font-family="sans-serif" font-size="12" fill="#c0392b">Vat window</text>
<text x="300" y="196" font-family="sans-serif" font-size="12" fill="#111111">Tilted: smaller area per layer</text>
<text x="300" y="212" font-family="sans-serif" font-size="12" fill="#111111">= lower peel force</text>
</svg>

---

### Wall Thickness and Minimum Feature Size

VPP supports fine features, but resin properties and the printing, cleaning, and post-curing sequence set practical limits.

**Rules**

- **Supported walls** (attached along their length) can often be printed as thin as about 0.4–0.6 mm in standard resins. Pixel size and layer thickness set the absolute lower limit.
- **Unsupported walls** (free-standing, attached on one edge only) should be at least about 0.8–1.0 mm.
- **Structural walls** in functional parts should typically be at least 1.0–2.0 mm, depending on resin toughness.
- Avoid abrupt changes in thickness. Thick-to-thin transitions concentrate stress and distort differently during shrinkage.
- Hollow thick sections reduce resin use, print time, and shrinkage stress. See the hollowing rules below.
- Wall thickness for brittle resins should be higher than for tough or engineering resins. [Inference: rule of thumb, not a standard]
- Tall thin walls are fragile during cleaning and support removal. Add ribs or gussets, and keep the height-to-thickness ratio moderate.

| Feature | Typical minimum | Preferred |
| --- | --- | --- |
| Supported wall | 0.4 – 0.6 mm | 0.8 – 1.0 mm |
| Unsupported wall | 0.8 mm | 1.0 – 1.5 mm |
| Structural wall | 1.0 mm | 1.5 – 3.0 mm |
| Embossed detail (height) | 0.1 – 0.2 mm | 0.3 – 0.5 mm |
| Engraved detail (depth) | 0.2 mm | 0.3 – 0.5 mm |
| Pin or post diameter | 0.5 – 0.8 mm | 1.0 mm or more |
| Gap between features | 0.2 – 0.4 mm | 0.5 mm or more |

Engraved gaps are narrower than designed and embossed features are wider than designed because of overcure, so scale small features according to a calibration print.

---

### Hollowing, Drain Holes, and Trapped Resin

Hollowing is widely used in VPP to save resin, reduce weight, and reduce shrinkage-related stress. A closed hollow, however, traps liquid resin that cannot be removed, and during printing it can create suction or pressure differences. In bottom-up systems, closed cavities can also cause print failure or cracking during post-cure as trapped resin expands.

**Rules**

- Always include at least **two drain holes** in any hollowed or closed cavity. One acts as an inlet for air and the other as an outlet for resin. A single hole creates a vacuum lock.
- Typical drain hole diameter is about 2–5 mm for desktop parts. Larger holes drain faster, and highly viscous resin needs larger holes. [Inference: depends on resin viscosity]
- Place holes at the lowest point of the cavity in the print orientation, and a second hole at the highest point, so liquid drains and air enters.
- Place holes in non-cosmetic locations, and plan to plug them if a sealed part is required.
- Keep wall thickness of hollowed parts at least about 1.5–2.5 mm so the shell resists deformation.
- Avoid internal cavities with no escape path. Even small trapped volumes can lead to residual uncured resin and cracking after post-cure.
- Avoid cup shapes that open upward (relative to the build direction) at a low angle, since these trap resin and cause a suction cup effect during peel.
- Consider internal lattices or ribbing for structural stiffness inside hollowed shells, but design the lattice so every cell connects to a drain path.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 260" width="560" height="260" role="img">
<title>Drain Hole Placement (svg_diagram)</title>
<rect x="0" y="0" width="560" height="260" fill="#ffffff" />
<text x="20" y="24" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Drain Hole Placement (svg_diagram)</text>
<rect x="60" y="60" width="160" height="150" fill="#cbd2d9" stroke="#333333" />
<rect x="85" y="85" width="110" height="100" fill="#ffffff" stroke="#333333" />
<text x="95" y="140" font-family="sans-serif" font-size="12" fill="#111111">Closed cavity</text>
<text x="60" y="230" font-family="sans-serif" font-size="12" fill="#c0392b">Closed: traps resin</text>
<rect x="330" y="60" width="160" height="150" fill="#cbd2d9" stroke="#333333" />
<rect x="355" y="85" width="110" height="100" fill="#ffffff" stroke="#333333" />
<rect x="395" y="55" width="30" height="10" fill="#ffffff" stroke="#333333" />
<rect x="395" y="205" width="30" height="10" fill="#ffffff" stroke="#333333" />
<text x="365" y="140" font-family="sans-serif" font-size="12" fill="#111111">Vented cavity</text>
<text x="330" y="230" font-family="sans-serif" font-size="12" fill="#111111">Two holes: inlet + outlet</text>
</svg>

**Example: drain hole sizing check**

A rough estimate of drain time for a Newtonian resin through a circular hole can use Poiseuille flow, with volumetric flow rate:

$$Q = \frac{\pi r^4 \Delta P}{8 \mu L}$$

Here $r$ is the hole radius, $\Delta P$ the driving pressure, $\mu$ the dynamic viscosity, and $L$ the hole length (wall thickness). Flow rate scales with the fourth power of radius, so doubling a drain hole's diameter increases throughput by about 16×. This estimate assumes a long, narrow channel and laminar flow, so real drainage through short holes will differ. Treat it as a scaling argument, not a design calculation.

---

### Supports

VPP parts are printed on a build plate, and overhangs and islands need supports. Because the part is pulled up out of the resin (bottom-up) or hangs downward (top-down), support strategy depends on the machine.

**Island rule.** Any region that appears on a layer without a connection to the layer below, such as the lowest point of an arch or the tip of a downward-pointing feature, is an island and must be supported or it will not attach to the part.

**Support design rules**

- Support all local minima (lowest points) of the model, including interior features such as the bottoms of hollow cavities.
- Overhang angles of less than about 30–45° from the horizontal generally need supports. [Unverified: depends on resin, machine, and exposure]
- Use supports with contact points about 0.2–0.6 mm in diameter. Thinner contacts are easy to remove but may fail in peel. Thicker contacts hold better but leave marks.
- Distribute supports evenly, with enough spacing to carry the part weight and peel loads, usually a few millimeters apart.
- Add extra supports to heavy regions and to the leading edges of features that experience the largest peel forces.
- Avoid placing supports on critical or cosmetic faces. Support marks require sanding.
- Use a **raft** (a base layer of supports) to compensate for plate leveling imperfections and to carry the part's initial layers. Typical raft thickness is about 1–2 mm.
- Minimize supports by using self-supporting angles, teardrop-shaped channels, and chamfers where possible.
- Allow support removal access. Supports on internal surfaces are difficult to remove, so internal channels should be designed to be self-supporting or large enough for access.
- Remove supports carefully. Removal after post-cure is more difficult in many resins because they become hard and brittle, and removal before final cure can leave soft marks. [Inference: depends on resin and workflow]

| Support parameter | Typical value |
| --- | --- |
| Light (tip) contact diameter | 0.2 – 0.4 mm |
| Medium contact diameter | 0.4 – 0.6 mm |
| Heavy contact diameter | 0.6 – 1.0 mm |
| Raft thickness | 1 – 2 mm |
| Support spacing | 2 – 5 mm |
| Standoff / lift above plate | 2 – 5 mm |

---

### Holes, Channels, and Internal Geometry

**Holes**

- Small holes shrink because of overcure, since light scatter polymerizes resin inside the hole. A designed 1.0 mm hole may print at 0.8 mm or smaller. Compensate using calibration. [Inference: magnitude depends on resin and exposure]
- Holes with axes parallel to the build plate are self-supporting if they use a teardrop or diamond profile with the apex up (in the build direction for a top-up print). Circular crowns need supports.
- Minimum reliable hole diameter is typically about 0.5–1.0 mm. Anything smaller risks being blocked by cured resin and difficult to clear.
- Clear small holes with solvent flushing, a syringe, or compressed air before post-curing. Resin cures inside the hole and blocks it during post-cure.

**Channels**

- Use channel diameters of at least about 1.5–2.0 mm for channels that must be cleaned reliably. Smaller channels need low-viscosity resin and active flushing.
- Prefer straight or gently curved channels. Sharp bends trap resin.
- Design channels with an inlet and outlet that are both accessible for solvent flushing.
- Avoid long, thin blind channels. They fill with resin that cannot be removed.
- In microfluidics, design channel height around the layer thickness and note that overcure shrinks channels. Channels with heights below a few hundred microns can be blocked by overcure. [Unverified: depends on machine, resin, and absorber dye]

**Lattices and perforations**

- Lattice struts should be at least about 0.5–0.8 mm in diameter for reliable printing, with 1.0 mm or more for functional parts.
- Cell openings must be large enough for resin drainage and cleaning, typically at least 1.5–2.0 mm. Closed-cell lattices trap resin.

---

### Overcure, Dimensional Accuracy, and Tolerances

Typical accuracy ranges from about ±0.05 to ±0.2 mm for desktop machines (or ±0.1–0.2% of the dimension) and can be tighter on industrial machines. [Unverified: vendor-specific]

**Sources of dimensional error**

- **Overcure or dot gain:** External features grow, internal features shrink.
- **Polymerization shrinkage:** The part shrinks during printing and post-cure. Many slicers or resin profiles apply scale compensation.
- **Layer thickness quantization:** Z dimensions snap to multiples of $h$.
- **Peel and suction distortion:** Forces during peeling deform thin and unsupported features.
- **Post-cure shrinkage:** Additional shrinkage occurs during UV and thermal cure.
- **Thermal and hygroscopic effects:** Some resins absorb moisture or creep after printing.

**Clearance guidance (per side)**

| Fit type | Typical clearance | Notes |
| --- | --- | --- |
| Sliding fit | 0.1 – 0.2 mm | Resin and machine dependent |
| Snug / locating fit | 0.05 – 0.15 mm | Requires calibration |
| Press fit | −0.05 to −0.1 mm (interference) | Brittle resins may crack |
| Print-in-place gap | 0.2 – 0.5 mm | Must exceed overcure growth and allow resin drainage |
| Snap-fit clearance | 0.1 – 0.2 mm | Tough resins recommended |

**Design rules**

- Calibrate with a test coupon that includes holes, pins, gaps, and walls at several sizes. Update CAD or slicer compensation accordingly.
- Specify external features slightly smaller and internal features slightly larger to cancel the overcure bias.
- Dimension critical features in XY where resolution is set by the pixel or laser spot. Use multiples of $h$ for critical Z dimensions.
- Keep post-processing consistent. Washing time, post-cure time, and temperature all alter final dimensions.
- Allow extra stock for features that will be machined, drilled, or sanded.

---

### Warping, Distortion, and Shrinkage Management

Because VPP parts shrink during polymerization, geometry that restrains shrinkage unevenly distorts.

**Design rules**

- Keep thickness reasonably uniform to balance shrinkage stress.
- Avoid large flat thin plates. They warp and curl, particularly after support removal. Add ribs, curve the plate, or reduce its span.
- Add fillets to inside corners (typically at least 0.5–1.0 mm radius) to reduce stress concentration and cracking.
- Avoid very thin unsupported features adjacent to thick masses. Different cure and shrinkage rates distort them.
- Remove supports gently and avoid placing heavy supports on thin features that will spring when released.
- Post-cure parts while supported where distortion matters, and avoid over-curing, which increases brittleness and shrinkage.
- Allow for the delay between printing and final dimensions. Some resins continue to creep or shrink after post-cure. [Unverified: resin-dependent]

---

### Fasteners, Threads, and Assembly Features

- **Printed threads** are feasible in larger sizes and coarse pitches (approximately M6 and above, with a 0.2–0.3 mm clearance on mating threads). Smaller threads are fragile and commonly require tapping or inserts.
- **Heat-set and press-in inserts:** Check compatibility with the resin. Many standard resins are brittle and thermally sensitive, and heat-set insertion can crack the part or cause deformation. Follow the resin supplier's guidance.
- **Self-tapping screws** can crack brittle resins. Use pilot holes sized for the resin, thick bosses (at least about 2× the hole diameter), and fillets at the boss base.
- **Snap-fits:** Use tough or flexible resins. Standard rigid resins fracture at low strain. Use generous root fillets and long beams.
- **Bonding:** Parts can be joined with cyanoacrylate, UV-curing resin, or epoxy. Design lap joints and alignment features to increase bonding area.
- **Alignment features:** Use pins and sockets with 0.1–0.2 mm clearance on locating features.

**Snap-fit strain check.** For a constant-section rectangular cantilever with thickness $t$, length $L$, and tip deflection $y$, the root strain is:

$$\varepsilon = \frac{3 t y}{2 L^2}$$

Example: $L = 12$ mm, $t = 1.2$ mm, $y = 1.0$ mm gives $\varepsilon = \frac{3 \times 1.2 \times 1.0}{2 \times 144} = 1.25\%$. [Inference: whether this is acceptable depends on the resin's yield or break strain after post-cure, which varies widely. Rigid standard resins often fail at lower strains than tough resins.]

---

### Surface Finish and Post-Processing Considerations

VPP is known for smooth surfaces, but the finish depends on orientation, supports, and cleaning.

- Surfaces facing the build plate (supported surfaces) show support marks and are rougher.
- Upward-facing surfaces are smoother, while surfaces tilted at shallow angles show visible banding.
- Vertical surfaces show fine layer lines.
- Washing in isopropyl alcohol (IPA) or another resin-compatible solvent is required to remove uncured resin. Over-washing can cause cracking, surface whitening, or swelling in some resins, so follow resin guidance on wash time. [Unverified: resin-specific]
- Post-cure with UV light, and in some resins with heat, to reach the specified mechanical properties.
- Sanding, polishing, and priming give high-quality cosmetic surfaces.

**Design implications**

- Design cosmetic faces to avoid support contact.
- Add small allowances for sanding where tight tolerances are needed.
- Avoid features that are difficult to wash, such as deep narrow pockets.
- Use rounded edges where possible, since sharp edges chip and are fragile before post-cure.
- Consider the wash and cure equipment's chamber size when sizing parts and assemblies.

---

### Material-Specific Considerations

Values are approximate and vary by formulation.

| Resin family | Typical character | Design considerations |
| --- | --- | --- |
| Standard (acrylate-based) | Stiff, brittle, high detail | Thicker walls, avoid snap-fits and thin cantilevers |
| Tough / ABS-like | Higher impact resistance | Better for snap-fits and functional parts, slightly lower detail |
| Flexible / elastomeric | Low modulus, high elongation | Needs support for thin features, slower peel, lower dimensional accuracy |
| Castable / burnout | Low ash, wax-like | Thin walls and sprues designed for investment casting, avoid solid mass |
| High-temperature | High heat deflection after post-cure | Brittle in many cases, follow thermal post-cure guidance |
| Dental / biocompatible | Regulated formulations | Follow the manufacturer's validated workflow strictly, including wash and cure |
| Ceramic-filled / composite | Stiff, abrasive, high viscosity | Requires special debinding and sintering for ceramic parts, large shrinkage |
| Clear resins | Transparent after finishing | Orientation and supports affect clarity, sanding and coating are needed |

**Ceramic and metal-filled VPP:** The printed part is a polymer "green" body that undergoes debinding and sintering with substantial linear shrinkage (often in the range of 15–25% for ceramics, anisotropic and powder-load dependent). [Unverified: material- and vendor-specific] Keep walls uniform, avoid large solid sections that crack during debinding, and follow the vendor's design guide for minimum thickness and support strategy.

---

### Variants of Vat Photopolymerization

- **Laser SLA (top-down or bottom-up):** Large build volumes and high accuracy. Laser spot size sets minimum feature size, and scan strategy affects local cure. Parts sit in a deep vat, so support and drainage matter.
- **DLP and mSLA (bottom-up):** Pixel pitch sets XY resolution, with layer area driving peel forces. Pixel-edge staircase can show on curved XY outlines unless anti-aliasing or grayscale is used.
- **Continuous liquid interface production (CLIP and similar):** Continuous movement reduces layer lines and can use more viscous resins. Design rules emphasize drainage, thermal management of exotherm, and the need for dual-cure resins in some systems.
- **Two-photon polymerization (2PP):** Voxels are sub-micron to a few microns. Design rules are scale-specific. Structures need to be mechanically stable during development and drying, and slender structures may collapse from capillary forces. [Unverified: structure-specific]
- **Volumetric additive manufacturing (tomographic):** Light patterns from multiple angles cure a volume at once without layers. Supports are often unnecessary, but resin transparency, absorption, and viscosity limit part size and geometry.

---

### Design Rule Quick Reference

| Topic | Rule of thumb |
| --- | --- |
| Layer thickness | 25 – 100 µm typical |
| Supported wall minimum | 0.4 – 0.6 mm |
| Unsupported wall minimum | About 0.8 mm or more |
| Structural wall | About 1.0 – 2.0 mm or more |
| Pin diameter | At least 0.5 – 1.0 mm |
| Hollow parts | At least 2 drain holes, 2 – 5 mm each |
| Hollow wall thickness | At least 1.5 – 2.5 mm |
| Overhang | Support below about 30 – 45° from horizontal |
| Support contact | 0.2 – 0.6 mm tips |
| Orientation | Tilt large flats about 30 – 45° |
| Internal corners | Fillet at least 0.5 – 1.0 mm |
| Small holes | Compensate for shrinkage, flush before post-cure |
| Sliding clearance | 0.1 – 0.2 mm per side |
| Press-fit interference | 0.05 – 0.1 mm (calibrate) |
| Printed threads | Coarse pitch, M6 and larger |
| Snap-fits | Tough resin, long beam, generous root fillet |

---

### Design Workflow

```mermaid
flowchart TD
    A["Define function, resin, and tolerances"] --> B["Choose layer thickness and machine"]
    B --> C["Select orientation: tilt flats, avoid suction cups"]
    C --> D{"Closed cavities or hollow shells?"}
    D -- Yes --> E["Add two or more drain holes and vents"]
    D -- No --> F{"Islands or overhangs below limit?"}
    E --> F
    F -- Yes --> G["Add supports and raft, keep off cosmetic faces"]
    F -- No --> H{"Walls and features above minimum size?"}
    G --> H
    H -- No --> I["Thicken, add ribs, or change resin or orientation"]
    H -- Yes --> J["Apply overcure compensation and clearances"]
    I --> J
    J --> K["Print calibration coupon or prototype"]
    K --> L["Wash, post-cure, and measure"]
    L --> M{"Fit and strength acceptable?"}
    M -- No --> N["Adjust CAD, exposure, or orientation"]
    N --> C
    M -- Yes --> O["Release design"]
```

---

### Worked Example: Hollow Housing with Snap-Fit Lid

**Requirements:** A housing printed in tough resin on a bottom-up mSLA machine with $h = 50$ µm. It has a snap-fit lid, two screw bosses, and a cosmetic outer face.

**Design decisions**

1. **Orientation:** Tilt the housing about 35° so peel area per layer is reduced and the cosmetic face points away from supports.
2. **Hollowing:** Use a 2.0 mm wall, with a lower drain hole and an upper vent hole of 3.5 mm each, placed on a non-cosmetic face. Plug them after cleaning if sealing is needed.
3. **Supports:** Use medium 0.5 mm contacts on the underside and light 0.3 mm contacts near fine details. Add a 1.5 mm raft.
4. **Snap-fit:** Use a 12 mm beam with 1.2 mm thickness and 0.5 mm root fillet. Strain is about 1.25% at 1.0 mm deflection, which is checked against the resin datasheet.
5. **Screw bosses:** Use pilot holes sized per resin guidance, boss outer diameter at least about 2× hole diameter, and a 1.0 mm base fillet.
6. **Clearances:** Use 0.15 mm lid clearance, validated with a calibration coupon.
7. **Internal corners:** Fillet at 1.0 mm to reduce cracking.

**Verification calculations**

```python
import math

def cure_depth(Dp, E0, Ec):
    """Jacobs working curve: Cd = Dp * ln(E0 / Ec). Units follow Dp."""
    return Dp * math.log(E0 / Ec)

def layers(H, h):
    return H / h

def stair_step(h, alpha_deg):
    return h * math.cos(math.radians(alpha_deg))

def snap_strain(t, y, L):
    return 3 * t * y / (2 * L**2)

Dp, Ec, E0 = 150.0, 8.0, 40.0     # um, mJ/cm^2, mJ/cm^2 (illustrative values)
h_um = 50.0

print(f"Cure depth          : {cure_depth(Dp, E0, Ec):.0f} um")
print(f"Layers for 40 mm    : {layers(40.0, h_um/1000):.0f}")
print(f"Stair step at 10 deg: {stair_step(h_um, 10):.1f} um")
print(f"Snap-fit strain     : {snap_strain(1.2, 1.0, 12.0)*100:.2f} %")
```

**Output**



```
Cure depth          : 241 um
Layers for 40 mm    : 800
Stair step at 10 deg: 49.2 um
Snap-fit strain     : 1.25 %
```

The values for $D_p$, $E_c$, and $E_0$ are illustrative, since real resins and machines require measured working-curve parameters. A cure depth of about 241 µm against a 50 µm layer provides an overcure margin, so layer adhesion is strong, and the exposure may be reduced if dimensional growth is excessive.

---

### Common Design Mistakes

- Creating closed hollow shells with no drain holes, or with only one hole.
- Printing large flat plates flat on the build plate, producing high peel forces and distortion.
- Orienting cup shapes upward so that they trap resin and create suction.
- Placing supports on cosmetic or functionally critical faces.
- Using thin unsupported walls or tall thin pins without ribs.
- Ignoring overcure so that small holes close and small pins grow.
- Using rigid standard resin for snap-fits, living hinges, or thin cantilevers.
- Using small printed threads or heat-set inserts without checking resin compatibility.
- Over-washing or over-curing parts, causing cracking and brittleness.
- Leaving resin in small channels and holes before post-cure.
- Skipping a calibration print before committing to tight tolerances.

---

### Design Checklist

1. Resin selected for the function (stiff, tough, flexible, castable, or other).
2. Orientation chosen to minimize peel area, avoid suction, and protect cosmetic faces.
3. All islands and overhangs supported, with supports kept off critical surfaces.
4. Hollow parts include at least two drain or vent holes.
5. Walls, pins, ribs, and text above minimum feature size.
6. Internal corners filleted, with wall thickness transitions smoothed.
7. Overcure compensation applied to small holes, gaps, and pins.
8. Clearances and interference fits specified and validated by test coupons.
9. Fasteners chosen to suit the resin (inserts, larger threads, or tapped holes).
10. Snap-fit strain checked against the resin's post-cure properties.
11. Wash and post-cure workflow defined and kept consistent.
12. Material-specific shrinkage and post-processing (such as sintering) accounted for.

---

**Conclusion**

Effective vat photopolymerization design starts from the realities of the process: light-driven curing with overcure, polymerization shrinkage, peel forces, liquid resin that must drain, and properties that develop in post-cure. Tilting large cross-sections, venting every cavity, supporting every island, keeping features above resin-specific minimum sizes, and compensating for overcure convert a CAD model into a reliable printed part. Because behavior varies with machine, resin, and workflow, treat the figures here as starting points and validate critical features experimentally.

**Related Topics**

- Resin chemistry: acrylates, epoxies, photoinitiators, and absorbers
- Exposure calibration and working-curve measurement
- Support generation and tuning in slicer software
- Peel mechanics, FEP and PFA films, and oxygen-permeable windows
- Post-processing: washing, UV and thermal post-cure, sanding, and coating
- Dimensional compensation and calibration coupons
- Ceramic and metal-filled VPP: debinding and sintering design rules
- Dental, medical, and microfluidic applications of VPP
- Two-photon polymerization and volumetric additive manufacturing
- Design rules for other processes (powder bed fusion, material jetting, binder jetting)