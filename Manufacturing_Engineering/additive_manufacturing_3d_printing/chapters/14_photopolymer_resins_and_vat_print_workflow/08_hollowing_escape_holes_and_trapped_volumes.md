## Hollowing, Escape Holes and Trapped Volumes


### Prerequisites

Each prerequisite below is a concept this reference builds on.

- **Vat photopolymerization (SLA, DLP, MSLA/LCD):** A build plate dips into a vat of liquid photopolymer resin. Light cures one thin layer at a time against a transparent film at the bottom of the vat, usually FEP or nFEP. The plate lifts, peeling the new layer off the film, and the model hangs upside down from the plate.
- **Uncured resin:** Liquid resin that has not been exposed to enough light to gel. It stays liquid inside any cavity that light cannot reach and will not drain unless a path exists.
- **Peel force:** The force needed to separate a freshly cured layer from the film. It grows with the cross-sectional area of the layer.
- **Suction cup effect:** A concave region facing the film that traps resin or air against it. When the plate lifts, the enclosed volume resists refilling and pulls on the print.
- **Viscosity ($\mu$):** A liquid's resistance to flow. Higher viscosity resins drain slowly and need larger openings.
- **Slicer:** Software that converts a 3D model into layer images. Many slicers also provide hollowing and hole-punching tools.
- **Post-cure:** Exposure of the washed part to UV light, often with mild heat, to complete polymerization.

We need these first because hollowing, escape holes and trapped volumes are all consequences of one fact: liquid resin cannot be allowed to remain sealed in, or pressed against, a surface it cannot flow around.

### Core Concepts

#### What a Trapped Volume Is

A **trapped volume** is any region where liquid (uncured resin, air, or wash solvent) cannot enter or leave freely during printing, washing or curing. There are two distinct types, and they fail differently.

| Type | Where it occurs | Failure mechanism |
| --- | --- | --- |
| **Suction cup (print-time)** | A cavity open toward the build film as the model hangs | Seals against the film, resists refill during lift, causing peel stress and print failure |
| **Sealed void (post-print)** | A fully enclosed internal cavity, or one with openings too small to wash | Uncured resin or solvent remains inside, can leak later, or expand during post-cure |

A single part can have both. A hollow shell with a downward-facing opening can form a suction cup during printing, and the same shell with no holes will retain liquid afterward.

#### Why Hollowing Is Done

Hollowing removes interior material from a solid model, leaving a shell of defined wall thickness.

- **Saves resin:** Interior volume is not cured and not consumed. For a bulky solid, the saving can be large.
- **Reduces weight:** Lighter parts load supports less.
- **Lowers peel area:** Interior layers contribute a ring instead of a solid disc, so peak cross-sectional area drops.
- **Can reduce internal shrinkage stress and curing heat:** Thick solid sections of some resins build heat and stress during cure. [Inference] Hollowing may reduce these effects, but the benefit depends on resin and geometry.

Hollowing is not free. It introduces the need for escape holes, adds thin walls that can be fragile, and can leave the interior visible or weak if poorly designed.

#### Escape Holes

An **escape hole** (also called a drain hole or vent hole) is an opening that connects an internal cavity to the outside so liquid can leave and air can enter.

**The two-opening principle.** Think of emptying a bottle with one small mouth: liquid glugs because air cannot enter as liquid leaves. A cavity behaves the same way. A cavity needs **at least two openings**, one where liquid exits and one where air enters.

### Volume and Resin Savings

For a solid of volume $V_s$ hollowed to a shell, the retained volume is approximately:

$$V_{shell} \approx A_{surface} \cdot t_{wall}$$

where $A_{surface}$ is the surface area and $t_{wall}$ is the wall thickness. This approximation holds when the wall is thin relative to the part's radius of curvature, so it is a first estimate, not an exact value.

**Worked example: solid sphere.** Take a sphere of diameter 40 mm ($r = 20$ mm) hollowed with a 2 mm wall.

- Solid volume: $V_s = \frac{4}{3}\pi r^3 = \frac{4}{3}\pi (20)^3 \approx 33{,}510\ \text{mm}^3$
- Interior radius: $r_i = 20 - 2 = 18$ mm
- Cavity volume: $V_c = \frac{4}{3}\pi (18)^3 \approx 24{,}429\ \text{mm}^3$
- Shell volume: $V_{shell} = V_s - V_c \approx 9{,}081\ \text{mm}^3$
- Fraction retained: $9{,}081 / 33{,}510 \approx 27\%$

The hollowed sphere uses roughly 27% of the resin volume of the solid, a saving of about 73%. Supports, rafts and any resin lost in washing are extra.

Check with the surface-area approximation: $A_{surface} = 4\pi r^2 \approx 5{,}027\ \text{mm}^2$, so $V_{shell} \approx 5{,}027 \times 2 \approx 10{,}053\ \text{mm}^3$. This slightly overestimates (about 11% high) because it ignores the wall's curvature, which illustrates why it is only a first estimate.

### Suction Force from Trapped Volumes

A sealed cavity facing the film has a theoretical upper bound on the extra pulling force given by atmospheric pressure acting over the enclosed area:

$$F_{max} \approx P_{atm} \cdot A$$

**Worked example.** A cup-shaped region with an inner diameter of 30 mm has $A = \pi \cdot 15^2 \approx 707\ \text{mm}^2 = 7.07 \times 10^{-4}\ \text{m}^2$.

$$F_{max} \approx 101{,}325 \times 7.07 \times 10^{-4} \approx 72\ \text{N}$$

This is a ceiling that assumes a perfect vacuum and a perfect seal. In practice, resin flow and seal leakage make the value lower, but the number shows why even modest cavities can overwhelm supports designed only for ordinary peel force.

### Hole Design

#### Number of Holes

- **Minimum:** two per independent cavity (one drain, one vent).
- **Complex cavities:** each separate chamber needs its own pair. Chambers connected by large internal passages can share holes.
- **Multiple low points:** a cavity with several pockets needs a drain at each pocket's lowest point, or resin pools there.

#### Sizing

[Unverified] Community and slicer guidance commonly suggests hole diameters of roughly 2–5 mm for standard-viscosity resins, with larger holes for thick, high-viscosity or filled resins. Required size depends on resin viscosity, wall thickness and cavity volume, so check your resin datasheet and test.

For laminar flow through a long narrow channel, the Hagen–Poiseuille relation shows flow rate depends strongly on radius:

$$Q = \frac{\pi r^4 \Delta P}{8 \mu L}$$

where $Q$ is volumetric flow rate, $r$ is channel radius, $\Delta P$ is pressure difference, $\mu$ is viscosity and $L$ is channel length.

[Inference] A hole through a thin wall behaves more like an orifice than a long channel, so flow scales closer to hole area than to $r^4$. The relation is useful only for the trend: larger holes and lower viscosity both speed drainage.

**Worked comparison (trend only).** Under the Hagen–Poiseuille assumptions with fixed $\Delta P$, $\mu$ and $L$, doubling the radius multiplies flow by $2^4 = 16$. Under the orifice trend, it multiplies flow by roughly $2^2 = 4$. The true value for a thin wall lies nearer the orifice case, but either way, a small increase in diameter buys a large improvement in drainage.

#### Placement

Placement matters as much as size. Consider the model **as it hangs from the plate**, since that determines which direction is "down" for draining during the print's lift and during post-print draining.

| Hole role | Preferred location | Reason |
| --- | --- | --- |
| **Drain** | Lowest point of the cavity as the model hangs and as it will be held for draining | Gravity pulls liquid out |
| **Vent** | Highest point of the cavity, or opposite side from the drain | Lets air replace outgoing liquid |
| **Both** | Hidden faces, undersides, bases, or areas that will be sanded or capped | Reduces visible blemishes |

Additional placement rules:

1. **Avoid fine detail.** Do not punch holes through faces with delicate texture or text.
2. **Keep holes away from thin walls.** Holes weaken the wall around them; leave margin.
3. **Place holes so that no pocket remains below the drain.** Any region lower than the drain holds resin.
4. **Orient the hole axis to avoid overhangs.** A horizontal circular hole has a top edge that is an overhang. Teardrop or diamond-shaped profiles, or holes angled steeper than the overhang limit, print more cleanly.
5. **Consider two orientations.** A part drained in its print orientation may need a different drain location than one drained while handheld. Add a third hole if both matter.

```mermaid
flowchart TD
    A[Identify cavity] --> B{Open toward film?}
    B -- Yes --> C[Suction cup risk: reorient or vent]
    B -- No --> D{Fully enclosed?}
    D -- Yes --> E[Add drain + vent holes]
    D -- No --> F[Check opening size vs viscosity]
    C --> E
    E --> G[Place drain at lowest point]
    G --> H[Place vent at highest or opposite point]
    H --> I[Verify in layer preview]
    F --> I
```

#### Hole Shape and Print Quality

- **Circular:** simplest and easiest to plug, but a horizontal circular hole prints a stepped, slightly oval opening.
- **Teardrop or diamond:** reduces the overhang at the top of horizontal holes.
- **Slot:** useful for long cavities, but weakens thin walls more than a round hole of similar area.
- **Chamfered or funneled edges:** help drain and make plugging easier, but add geometry to the surface.

### Wall Thickness

Wall thickness is a balance between strength, resin savings and print reliability.

| Consideration | Thin wall | Thick wall |
| --- | --- | --- |
| Resin savings | High | Lower |
| Strength and handling | Low, fragile | Higher |
| Risk of warping or deformation | Higher for large flat areas | Lower |
| Risk of light bleed into cavity | Higher at very thin walls | Lower |

[Unverified] Wall thicknesses of about 1.5–3 mm are often used for miniatures and small decorative parts, with thicker walls for functional or large parts. The best value depends on part size, resin toughness and intended use.

**Light bleed.** Cured walls are not perfectly opaque to scattered light, so interior resin near thin walls can partially gel, forming a soft film or skin on the inside surface. This is one reason cavity resin should always be drained and rinsed rather than assumed to remain liquid.

### Hollowing Methods

#### Slicer-Based Hollowing

Most slicers can hollow a model automatically by offsetting the surface inward by the wall thickness. For example, Chitubox, Lychee Slicer and PrusaSlicer (SLA mode) provide hollowing and hole-punching tools. [Unverified] Interface names, options and default values change between versions, so consult the current documentation for your slicer.

Typical steps:

1. Import the model and orient it.
2. Enable hollowing and choose the wall thickness.
3. Place drain holes manually, or use automatic placement and review the result.
4. Confirm that hole diameter suits the resin.
5. Generate supports, accounting for the hole geometry.
6. Inspect the layer preview.

#### Modeling-Software Hollowing

In CAD or mesh tools, you can model the cavity directly, for example with a shell operation, an inward offset or a Boolean subtraction of a smaller copy. This gives precise control over wall thickness, hole shapes and internal ribs, and is preferable for functional parts.

#### Internal Structure Options

Some slicers and CAD workflows add internal features inside the cavity, such as ribs, lattices or infill structures, to stiffen thin walls.

- [Unverified] Internal lattices are sometimes used on large hollowed parts to reduce deformation, but they can trap resin in small pockets and complicate cleaning.
- If a lattice is used, ensure all lattice cells connect to the drain path so no sealed pockets remain.

### Detecting Trapped Volumes

Detection is a pre-print checklist item. Tools and methods:

- **Layer preview scrubbing:** Step through slices. A cavity appears as an inner ring or void that closes off, and a closed ring with no openings indicates a sealed volume. Look for rings that appear to have no escape path in any slice.
- **Slicer analysis tools:** Some slicers highlight enclosed cavities or suction cup regions automatically. [Unverified] Availability and accuracy differ by software and version, so do not rely on them alone.
- **Cross-section views in CAD or mesh tools:** Slice the model along multiple planes and confirm each cavity connects to the outside.
- **Visual orientation check:** Imagine pouring water into the model as it hangs. Anywhere water would be held is a trapped volume.

**Common trapped-volume geometries**

| Geometry | Why it traps liquid | Typical remedy |
| --- | --- | --- |
| Cup or bowl facing the film | Suction cup during lift | Tilt, or add vent hole |
| Sealed hollow shell | No openings for resin or air | Add two or more holes |
| Hollow with single hole | Glug effect, poor flow | Add second hole |
| Hollow with undersized holes | High-viscosity resin cannot drain | Enlarge holes |
| Internal pocket below drain | Liquid pools below exit | Move or add drain at lowest point |
| Internal lattice with closed cells | Sealed micro-pockets | Open cells or remove lattice |

### The Print-to-Cure Workflow for Hollow Parts

#### Draining

After printing, let the part drip over the vat for a short time with holes oriented downward, so unspent resin returns to the vat.

#### Washing and Flushing

1. Wash externally in isopropyl alcohol (IPA) or the solvent the resin requires.
2. **Flush the cavity.** Use a syringe, squeeze bottle or pipette to push clean IPA through one hole and out the other.
3. Repeat with fresh solvent until the outflow is clear.
4. Avoid long solvent soaks of hollowed parts. [Unverified] Prolonged immersion can swell or soften some resins, and solvent can remain in cavities. Follow resin manufacturer guidance.

#### Drying

Allow the part to dry thoroughly before any further processing. Compressed air through the holes, gentle shaking and a rest period with holes facing down all help. Dryness matters because trapped solvent can expand or vaporize during post-cure heating.

#### Post-Cure

Post-cure only after the cavity is clean and dry. [Unverified] Some users post-cure hollowed parts with holes open and facing a gap or ventilated position to let any residual vapor escape, although exact practice varies.

#### Plugging Holes

If a sealed finish is needed, plug the holes after cleaning and drying.

| Plugging method | Notes |
| --- | --- |
| Small drop of resin, spot-cured | Simple, color-matched, but cure only after cavity is verified dry and clean |
| Printed plugs | Precise fit, can be glued or press-fit |
| Epoxy or filler | Strong, can be sanded flush |
| Leave open | Safest option when sealing is not required |

**Warning:** Never seal a cavity that still contains uncured resin or solvent.

```mermaid
flowchart TD
    A[Print complete] --> B[Drip-drain over vat]
    B --> C[Wash exterior in IPA]
    C --> D[Flush cavity through holes]
    D --> E{Outflow clear?}
    E -- No --> D
    E -- Yes --> F[Dry thoroughly]
    F --> G[Post-cure]
    G --> H{Seal required?}
    H -- Yes --> I[Plug holes after verified dry]
    H -- No --> J[Leave holes open]
```

### Failure Modes and Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| Print pulled off plate mid-print | Suction cup from cavity facing film | Reorient, add vent holes, add supports |
| Part fails only in the layers where a cavity closes | Cavity forming a sealed pocket | Add a hole at that region |
| Hollow part cracks during post-cure | Trapped solvent or resin expanding | Ensure two holes, flush and dry thoroughly |
| Liquid weeps from a finished part days later | Residual uncured resin in cavity | Reopen holes, flush, dry, re-cure |
| Soft or tacky interior | Light bleed or incomplete cure inside the shell | Flush cavity, then post-cure with holes open |
| Clogged hole | Hole too small for viscosity, or cured skin across it | Enlarge holes, clear with a needle before curing |
| Visible holes on cosmetic faces | Poor hole placement | Re-place on hidden faces, fill and sand |
| Walls deform or sag | Wall too thin for part size | Increase wall thickness or add internal ribs |
| Slow draining, long wash times | Viscous resin, small holes | Larger holes, warm the resin, or add more holes |

### Safety

- Uncured resin can cause skin sensitization. Wear nitrile gloves, and avoid skin contact when flushing cavities.
- Wear eye protection when flushing with a syringe, since solvent can spray, and when clearing blocked holes.
- IPA is flammable. Keep it away from ignition sources and ensure ventilation.
- Do not UV-cure or heat a part with liquid sealed inside. Expanding liquid or vapor can cause the part to burst, and fragments may fly.
- Dispose of uncured resin, contaminated IPA and cleaning materials following the resin's safety data sheet (SDS) and local regulations.

### Practical Worked Example: Hollow Figurine

A figurine 80 mm tall is hollowed and printed tilted back roughly 35°.

1. **Hollow** to a wall thickness of about 2 mm.
2. **Identify cavities:** a torso cavity, a head cavity connected by a neck passage, and a base cavity.
3. **Check connectivity:** the neck passage is wide, so the head and torso share one chamber. The base is separate and needs its own holes.
4. **Place holes:**
   - Torso/head chamber: a drain hole at the lower rear of the torso, a vent hole at the top rear of the head.
   - Base chamber: a drain and a vent on the underside of the base, away from the visible edge.
5. **Size holes** at about 3 mm for a standard resin; enlarge if the resin is thick.
6. **Shape holes** as teardrops where axes are near-horizontal.
7. **Add supports** under overhangs, keeping contact points off the face.
8. **Inspect layers:** confirm each ring opens to the outside through a hole in the slices where the cavities end.
9. **After printing:** drip-drain, wash, flush each chamber through its holes, dry, post-cure, and fill and sand the holes if a smooth finish is needed.

**Key Points**

- A trapped volume is any region where liquid cannot enter or leave freely. It appears as a suction cup during printing, and as a sealed void after printing.
- Hollowing saves resin and lowers weight and peel area, but it creates the need for escape holes.
- Every cavity needs at least two openings, one to drain and one to vent.
- Drain holes go at the lowest point and vent holes at the highest or opposite point, ideally on hidden faces.
- Hole size depends strongly on resin viscosity, and small increases in diameter greatly improve drainage.
- Flush, dry and verify the cavity before post-curing, and never seal a cavity containing liquid.
- Numeric guidance for wall thickness and hole diameter is a starting range, not a rule.

**Conclusion**

Hollowing, escape holes and trapped volumes form one design problem: removing material for efficiency without leaving liquid stranded or sealed against the film. Plan holes at the same time as hollowing, verify cavity connectivity in the layer preview, and finish with thorough flushing and drying before post-cure.

**Related Topics**

- Orientation, supports and drain holes
- Resin viscosity, temperature and flow behavior
- Washing, IPA handling and solvent compatibility
- Post-curing, thermal effects and dimensional shrinkage
- FEP/nFEP film condition and peel force management
- Internal lattices and lightweight structures in resin printing
- Light bleed, over-cure and thin-wall exposure tuning
- Filling, sanding and finishing plugged holes