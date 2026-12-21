## Binder Jetting Design Rules


### Overview

Binder Jetting (BJ), standardized by ISO/ASTM 52900 as **binder jetting**, is an additive process in which a print head selectively deposits a liquid binding agent onto a bed of powder, bonding particles layer by layer. Unlike powder bed fusion, no energy source melts the material during printing. The part is formed as a **"green" part** held together by binder alone, and its final properties are developed in downstream steps such as curing, depowdering, infiltration, sintering, or other post-processing.

Binder jetting is used with several material families, each with different design implications:

| Material Family | Typical Examples | Post-Processing Route |
| --- | --- | --- |
| Metals | 316L, 17-4PH, Inconel 625/718, copper, tool steels | Cure, depowder, debind, sinter (sometimes HIP or infiltration) |
| Ceramics | Alumina, silica, zirconia, silicon carbide | Cure, depowder, sinter or infiltrate |
| Sand (foundry) | Silica, chromite, zircon sand with furan or phenolic binder | Cure, used as molds and cores for casting |
| Full-color polymer/gypsum | Gypsum-based powders | Infiltrate with cyanoacrylate, wax, or epoxy |

Design rules for binder jetting are shaped by three physical realities:

1. **Green parts are fragile.** Before sintering, strength comes only from the binder, so handling and depowdering loads constrain thin and delicate features.
2. **The powder bed itself supports the part.** Overhangs, internal channels, and complex geometry generally need no support structures, which is the process's major DfAM advantage.
3. **Sintering causes large shrinkage and distortion** (metal and ceramic routes). The sintered part is typically 12–25% smaller linearly than the green part, and gravity, friction, and density gradients during sintering can warp it.

> All numeric values in this reference are **typical starting values**. Actual limits vary with the machine, powder (particle size distribution, morphology), binder system, layer thickness, saturation, sintering furnace, and supplier. Validate with the equipment manufacturer's design guide and a qualification build.

**Key Points**

- Binder jetting design rules split into **print-stage** rules (green strength, depowdering, feature size) and **sintering-stage** rules (shrinkage, distortion, support/setter strategy).
- The main distinction from powder bed fusion is the **absence of printed supports**, replaced by the need for **sintering supports and setters**.
- Compensation for anisotropic shrinkage is typically handled by scaling the CAD or print file, and the scale factors must be derived empirically for each material and furnace cycle.

---

### Process Fundamentals That Drive the Rules

#### Process Cycle

```mermaid
flowchart TD
    A[Spread powder layer] --> B[Inkjet print binder on cross-section]
    B --> C[Optional heating/drying of layer]
    C --> D{More layers?}
    D -- Yes --> A
    D -- No --> E[Cure build box in oven]
    E --> F[Depowder green parts]
    F --> G{Material route}
    G -- Metal --> H[Debind and sinter]
    G -- Ceramic --> I[Sinter or infiltrate]
    G -- Sand --> J[Assemble mold or core for casting]
    G -- Gypsum/polymer --> K[Infiltrate with resin or wax]
    H --> L[Optional HIP, machining, finishing]
    I --> L
```

#### Layer and Resolution Parameters

Typical layer thickness is **30–100 µm** for metal systems (finer for fine powders, coarser for sand, often 200–500 µm). Typical metal powder median particle size (D50) is roughly 5–50 µm, with finer powders giving better resolution and sinter densification at the cost of flowability and spreading. Resolution in the XY plane is limited by droplet size and spreading of binder through the powder (binder bleed), while Z resolution is limited by layer thickness.

#### Binder Saturation

Binder saturation is the fraction of the void volume between particles that is filled with binder. It can be approximated as:

$$S = \frac{V_{binder}}{V_{void}} = \frac{V_{binder}}{V_{bed}\,(1-\phi)}$$

where $V_{binder}$ is the deposited binder volume, $V_{bed}$ is the bulk volume of the powder region, and $\phi$ is the relative packing density of the powder bed (typically about 0.4–0.6 for loose powder). Too low a saturation yields weak green parts that crumble. Too high a saturation causes binder bleed, dimensional growth, and loss of fine features. This is a simplified model, and real systems use tuned process parameters rather than a single computed value.

#### Sintering Shrinkage

Linear shrinkage is tied to the density change from the green state to the sintered state. Assuming isotropic shrinkage and constant mass:

$$\frac{L_{sintered}}{L_{green}} = \left(\frac{\rho_{green}}{\rho_{sintered}}\right)^{1/3}$$

where $\rho_{green}$ is the green relative density (commonly 50–65% for metal binder jetting) and $\rho_{sintered}$ is the sintered relative density (commonly 95–99%). For example, with $\rho_{green} = 0.55$ and $\rho_{sintered} = 0.98$:

$$\frac{L_{sintered}}{L_{green}} = \left(\frac{0.55}{0.98}\right)^{1/3} \approx 0.825$$

This corresponds to roughly **17.5% linear shrinkage**. Actual shrinkage is typically **anisotropic**, and the Z-axis (build direction) often differs from the XY plane due to layer-wise density gradients and gravity [Inference — direction and magnitude depend on powder, binder, and furnace cycle].

---

### Print-Stage (Green Part) Design Rules

#### Minimum Wall Thickness

Walls must survive depowdering and handling in the green state and remain stable during sintering.

| Feature | Typical Metal BJ | Typical Sand BJ | Typical Gypsum/Full-Color |
| --- | --- | --- | --- |
| Minimum wall (supported/short) | 0.5–1.0 mm | 3–5 mm | 1–2 mm |
| Recommended robust wall | ≥ 1.5–2.0 mm | ≥ 5–8 mm | ≥ 2–3 mm |
| Preferred maximum wall | Avoid > ~15–25 mm solid sections | N/A | N/A |

Excessively thick solid sections slow binder burnout (debinding) and can trap gases, creating blisters or cracks [Inference — depends on binder system]. Thin walls are limited primarily by green strength, whereas thick sections are limited by debinding and thermal uniformity during sintering.

#### Minimum Feature Size

- **Pins and posts:** typical minimum diameter ~1.0 mm; aspect ratio (height to diameter) generally ≤ 5:1 to 8:1 for handling robustness.
- **Embossed and engraved text:** line width ≥ 0.5–1.0 mm, relief or depth ≥ 0.5 mm.
- **Fine lattices:** strut diameters of 0.5–1.0 mm are typical for metal; thinner struts may be printable but risk breakage during depowdering.
- **Sharp edges and fine details:** edges tend to round slightly due to binder spreading and powder particle size, so corner radii of 0.2–0.5 mm should be expected.

#### Holes and Channels

Because the powder bed supports everything, hole orientation does not require teardrop profiles as in powder bed fusion. Rules instead concern **powder removal** and **sinter stability**.

| Feature | Typical Guidance |
| --- | --- |
| Minimum hole diameter (through, short) | ≥ 0.5–1.0 mm |
| Minimum channel for reliable depowdering | ≥ 2–3 mm for straight channels; larger for long or tortuous paths |
| Length-to-diameter ratio for blind holes | Keep low (≲ 5:1) unless they can be cleaned with air or brushes |
| Powder escape openings per enclosed cavity | At least two, preferably larger than 3–5 mm |

Loose powder in the printed bed is not caked, but **binder bleed** can partially consolidate powder in small channels, making removal harder than in loose-powder processes. Trapped powder will also sinter into the part and add mass, so enclosed voids must always have drain holes.

#### Overhangs and Unsupported Features

Binder jetting does **not need print supports** because the surrounding powder bed carries all overhangs. The relevant constraints are instead:

- **Green-state overhang strength:** long unsupported horizontal spans in the finished part can crack when lifted from the powder, even though they were supported during printing.
- **Sinter-stage sag:** large overhangs and cantilevers will deform under gravity at sintering temperature, so they need setter supports, ceramic support structures, or geometry redesign (see the sintering section).

#### Internal Corners, Fillets, and Edges

- Add **fillets of ≥ 0.5–1.0 mm** at internal corners to reduce stress concentrations during depowdering and sintering.
- Avoid **knife edges** and extremely sharp tips, which are fragile in the green state and tend to round during sintering.
- Use **gradual thickness transitions** because abrupt section changes cause differential shrinkage and cracking at junctions.

#### Part Size and Build Box Utilization

- Maximum part size is limited by build box dimensions and, more practically, by **furnace dimensions** and sintering distortion, which grows with part size.
- **Nesting and spacing:** parts should be separated by roughly 5–10 mm or more in the powder bed so that binder bleed does not fuse neighbors [Inference — depends on machine]. Vertical stacking is allowed because there are no supports, which gives binder jetting a build-volume packing advantage.
- Tall parts and heavy stacking can cause **compaction of lower powder layers**, slightly changing density and shrinkage. Z-height should be considered when defining scale compensation.

---

### Sintering-Stage Design Rules (Metal and Ceramic)

#### Why Sintering Dominates Design

During sintering, particles bond through diffusion, pores close, and the part shrinks. At sintering temperature the material is soft enough that it can deform under its own weight. The part therefore must be designed with:

1. **Shrinkage compensation** (scaling).
2. **Distortion control** (sag, warp, friction).
3. **Support or setter strategy**.
4. **Uniform thermal mass** for even densification.

#### Shrinkage Compensation

Compensation scales the CAD model up so the sintered part reaches nominal dimensions:

$$s_i = \frac{1}{1 - \varepsilon_i}$$

where $\varepsilon_i$ is the measured linear shrinkage along axis $i$ (for example, $\varepsilon = 0.175$ gives $s \approx 1.212$). Because shrinkage is typically anisotropic, separate $s_x$, $s_y$, and $s_z$ factors are applied. Many software tools apply this automatically from supplier-provided material profiles, but critical tolerances should be verified with qualification builds.

**Example:** A 100 mm sintered target dimension with $\varepsilon_{xy} = 0.17$ and $\varepsilon_z = 0.20$:

- XY print size: $100 / (1 - 0.17) \approx 120.5$ mm
- Z print size: $100 / (1 - 0.20) = 125.0$ mm

**Output:** The green part is printed 20–25% larger than nominal, which has implications for build volume use (a part that appears to fit in the sintered state may not fit in the green state).

#### Typical Achievable Tolerances

| Condition | Typical Tolerance (metal BJ) |
| --- | --- |
| Sintered, with good compensation, small parts | ±0.5% of dimension or ±0.1–0.3 mm, whichever is larger |
| Sintered, larger parts or complex geometry | ±1% or worse |
| After machining/sizing | Per machining process |

These values are indicative [Inference — highly dependent on geometry, material, and process control]. Tight-tolerance features should be machined after sintering.

#### Gravity Sag and Support Strategy

Features that extend horizontally without support can sag at sintering temperature. Mitigation options:

| Strategy | Description |
| --- | --- |
| **Printed sinter supports** | Features printed alongside the part that act as ceramic or same-material props, removed after sintering |
| **Ceramic setters** | Shaped ceramic plates or cradles (alumina, zirconia) that match the part profile and hold it during sintering |
| **Orientation choice** | Place long, flat, thin features so they rest on a flat setter rather than hang as cantilevers |
| **Redesign** | Add ribs, gussets, or reduce span so that gravity deflection is acceptable |
| **Release layer** | A ceramic powder or coated plate to reduce friction between part and setter |

A simplified cantilever deflection estimate helps screen risky features:

$$\delta = \frac{w L^4}{8 E I}$$

where $w$ is the distributed load (self-weight per unit length), $L$ is the cantilever length, $E$ is the effective modulus at sintering temperature, and $I$ is the second moment of area. The effective modulus at sintering temperature is difficult to know precisely and the material is porous, so this estimate is only a qualitative screen. The strong $L^4$ dependence shows why doubling a cantilever length increases sag by a factor of 16 in this model.

#### Friction and Sliding

During shrinkage, the part must slide over the setter. If friction is high, the base can lock while the top shrinks, causing **base-locking distortion** (a bowed or "elephant-foot" shape). Design and process measures:

- Keep the **contact area with the setter small** or use a low-friction release layer.
- Avoid large flat bases wider than the rest of the part.
- Where feasible, build parts with features that shrink uniformly in all directions without being constrained.

#### Uniform Section Thickness

Thick-to-thin transitions densify at different rates because heat penetration and debinding gas escape differ. Guidelines:

- Keep **wall thickness variations within roughly 2:1 to 3:1** where possible [Inference].
- Hollow out thick bosses and use internal lattice or ribbed cores, **provided powder drainage holes are included**.
- Avoid isolated massive masses connected by thin necks, which tend to distort or crack.

#### Debinding Considerations

Binder must burn out or decompose without cracking or leaving carbon residue. Design implications:

- **Gas escape paths:** thick, dense sections slow binder removal. Internal channels or reduced section thickness aid debinding.
- **Closed cavities** can trap gas. Cavities should always have openings.
- **Carbon control:** residual carbon can change alloy chemistry (notably in stainless steels and titanium), so the debinding atmosphere and cycle are part of the process specification rather than the geometry rules.

#### Density and Porosity Expectations

Typical sintered relative densities for metal BJ are around **95–99%** depending on alloy, powder, and cycle. Residual porosity affects mechanical properties, especially fatigue and ductility, so fatigue-critical parts may require **HIP** or other densification. HIP only closes pores that are not connected to the surface, so densities and surface-connected porosity should be verified before relying on HIP.

---

### Infiltration and Alternative Post-Processing Routes

Not all binder jetting routes use full sintering. Design rules differ by route.

| Route | Description | Design Impact |
| --- | --- | --- |
| **Sinter and infiltrate (metal)** | Partially sinter a skeleton, then infiltrate with a lower-melting metal such as bronze into stainless steel | Reduced shrinkage, higher density; requires an open, connected pore network |
| **Polymer infiltration** | Cyanoacrylate, epoxy, or wax infiltration of green parts | Minimal shrinkage; limited temperature and strength |
| **Sand mold/core** | Printed cores and molds cured and used in casting | Design for gas venting, pouring, wall thickness for sand strength |
| **Ceramic sintering** | Fires parts to densify ceramics | Large shrinkage, risk of cracking in thick sections, slower heating rates |

#### Sand Mold and Core Design Notes

Binder jet sand printing is widely used for casting patterns and cores, with distinct rules:

- **Minimum wall thickness:** ~3–5 mm for self-supporting sand features.
- **Venting:** include vent channels so gases from molten metal can escape.
- **Core prints and locators:** features that anchor cores in the mold must be designed with adequate bearing area.
- **Draft angles are not required** for printing (no pattern withdrawal), allowing geometry that would be impossible for conventional molds.
- **Consolidation:** several mold components can be combined into one printed unit, reducing assembly error.

---

### Orientation Rules

Orientation affects green strength, shrinkage, surface finish, and sinter distortion.

| Factor | Effect |
| --- | --- |
| **Layer interface strength** | Green parts are typically weaker across layers (Z direction) than within them, so orient thin features to reduce loading across layers during handling [Inference — depends on binder and powder] |
| **Surface finish** | Upward-facing surfaces and vertical walls are typically smoother than downward-facing surfaces, which sit on powder and can show a rougher texture |
| **Shrinkage anisotropy** | Z shrinkage can differ from XY, so critical dimensions should align with the axes that have the best-characterized compensation |
| **Sinter support** | Orient so that the largest flat face rests on the setter rather than hanging |
| **Packing** | Vertical stacking is permissible, though orientation changes the effective footprint and compaction |
| **Depowdering access** | Orient channels so powder drains by gravity, and openings are accessible to air or brushes |

---

### Surface Finish and Post-Machining

#### Typical As-Sintered Surface Roughness

| Surface | Typical Ra (metal BJ) |
| --- | --- |
| Top surfaces | ~4–8 µm |
| Vertical walls | ~5–10 µm |
| Bottom/setter-contact surfaces | Often higher, with witness marks |

Metal binder jetting typically gives surface finishes comparable to or somewhat rougher than laser powder bed fusion, with variability linked to powder size and sintering conditions. Treat these as indicative values [Inference].

#### Machining Allowance

- Add **0.3–0.5 mm or more of stock** per surface requiring tight tolerance, fine finish, or flat sealing faces.
- Include **fixturing features** and datums since sintered parts may be slightly distorted.
- Plan **sizing or coining** operations for small parts when allowed by the alloy.
- Threads and precision bores are normally machined after sintering.

---

### Lattices and Lightweighting

Binder jetting suits complex lattices because no supports must be removed from internal structures.

- **Strut diameter:** ≥ 0.5–1.0 mm for metal; thinner struts are delicate in the green state.
- **Cell size and pore size:** open enough to allow depowdering, typically ≥ 2–3 mm for metal, with larger sizes for long lattice depths.
- **Strut orientation:** because supports are not required, any angle is printable, but long, slender horizontal struts may sag during sintering.
- **Powder escape:** lattice-filled enclosed volumes still need external drainage holes.
- **TPMS structures** (gyroid, Schwarz-P) have continuous surfaces with good depowdering behavior and uniform shrinkage, making them well suited to this process.

---

### Depowdering Rules

Depowdering is a critical and sometimes limiting step.

- Provide **at least two openings** for enclosed cavities, with sizes consistent with the channel guidance above.
- Avoid **long thin dead-end channels** since cured binder and bled powder can make them very difficult to clear.
- Design **smooth internal transitions** and avoid sharp pockets where powder can pack.
- Account for the available methods: **compressed air, brushing, vibration, vacuum extraction**, and in some systems ultrasonic or media cleaning for sintered parts.
- Verify clearance of complex internal geometry with **CT scanning** where critical [Inference — typically used for high-value parts].
- Parts are **cured before depowdering** to raise green strength, but some depowdering may occur between cure and handling depending on the system.

---

### Design Checklist

**Example:** Pre-release review for a metal binder jetting part.

1. Material, machine, and sintering route selected, and supplier design guide consulted.
2. Shrinkage compensation factors available for the exact material and furnace cycle (anisotropic if needed).
3. Wall thickness ≥ supplier minimum, ≥ 1.5–2.0 mm for robust features, and thickness variation limited.
4. Thin features, pins, and lattices assessed for green-state handling survival.
5. All enclosed cavities have at least two drainage and powder-escape openings.
6. Internal channels sized for depowdering (≥ 2–3 mm, larger when long or curved).
7. Cantilevers, long spans, and overhangs assessed for sinter sag, with setter or support strategy defined.
8. Contact area with setter minimized, and friction or base-locking risk considered.
9. Fillets added to internal corners, and knife edges avoided.
10. Machining stock and fixturing datums included on critical surfaces.
11. Thick solid sections hollowed or relieved to aid debinding and uniform densification.
12. Inspection plan defined: dimensional check (CMM), density, CT, and mechanical testing as appropriate.

---

### Worked Example: Redesigning a Manifold Bracket

**Original design (cast or CNC mindset):**

- Solid 30 mm thick body
- A 120 mm long thin horizontal flange (3 mm thick) cantilevered from the body
- Three 1.5 mm cross-drilled passages, each 80 mm long, dead-ended
- Sharp 90° internal corners

**Problems identified for binder jetting:**

- Thick solid body slows debinding and densifies unevenly.
- The long thin flange will sag under gravity during sintering.
- Long, narrow dead-end passages will be difficult to depowder, and powder bled into them may sinter in place.
- Sharp corners concentrate stress during depowdering and sintering.

**Redesign:**

- Hollow the body with a 2 mm wall and a gyroid infill, adding two 5 mm drainage ports.
- Shorten the flange to 60 mm, add a 3 mm rib along its underside, and orient the part so the flange rests on a flat ceramic setter.
- Replace dead-end passages with through-passages enlarged to 3 mm diameter, connected to open ports at both ends.
- Add 1 mm fillets at all internal corners.
- Apply measured anisotropic shrinkage factors (for example $s_{xy} \approx 1.21$, $s_z \approx 1.25$ for illustrative values) and add 0.4 mm machining stock to the mounting faces.

**Output:** More uniform thermal mass, reliable depowdering, reduced sag risk, and better final tolerance after finish machining. Quantitative improvement depends on the material, furnace, and geometry and should be confirmed by a trial build.

---

### SVG Reference Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="Arial, sans-serif" font-size="12">
<title>Green Part vs Sintered Part Shrinkage (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Green Part vs Sintered Part Shrinkage (svg_diagram)</text>


<text x="150" y="60" text-anchor="middle" fill="`#37474f`">Green part (as printed)</text>

<rect x="50" y="80" width="200" height="140" fill="`#ffe0b2`" stroke="`#e65100`" stroke-width="2" />

<circle cx="150" cy="150" r="30" fill="`#ffffff`" stroke="`#e65100`" stroke-width="2" />

<text x="150" y="240" text-anchor="middle" fill="`#e65100`">100% scale, about 50-65% dense</text>


<line x1="270" y1="150" x2="370" y2="150" stroke="#444444" stroke-width="2" />
<polygon points="370,144 382,150 370,156" fill="#444444" />
<text x="320" y="138" text-anchor="middle" fill="#444444">Debind + sinter</text>


<text x="500" y="60" text-anchor="middle" fill="`#37474f`">Sintered part</text>

<rect x="425" y="100" width="150" height="105" fill="`#cfd8dc`" stroke="`#263238`" stroke-width="2" />

<circle cx="500" cy="152" r="22.5" fill="`#ffffff`" stroke="`#263238`" stroke-width="2" />

<text x="500" y="240" text-anchor="middle" fill="`#263238`">About 80-88% linear scale, 95-99% dense</text>

<text x="320" y="290" text-anchor="middle" fill="`#555555`">Scale factors are illustrative; real shrinkage is measured per material and furnace cycle</text>

</svg>

---

### Conclusion

Binder jetting design rules center on the fact that the process separates **forming** from **densification**. The print stage rewards freedom of geometry because powder supports everything, but demands attention to green strength, depowdering access, and feature size. The sintering stage then imposes the real constraints: large and often anisotropic shrinkage, gravity sag, friction against setters, and thickness-dependent densification. Successful designs hollow thick sections, keep thickness uniform, provide generous drainage and gas escape paths, plan setter-based support rather than printed supports, and rely on measured compensation factors and machining stock for critical tolerances. The numbers given here are starting points, and the controlling data are the equipment supplier's guidelines and qualification builds.

---

**Related Topics**

- Shrinkage prediction and compensation modeling (simulation-based scaling and distortion prediction)
- Sintering furnace cycles, atmospheres, and setter materials
- Debinding chemistry and carbon control in metal binder jetting
- Powder characterization for binder jetting (particle size distribution, flowability, packing density)
- Binder jet sand casting: mold and core design, gating, venting
- Ceramic binder jetting: densification and crack avoidance
- HIP and secondary densification for binder jetted metals
- Infiltration processes for metal and polymer binder jet parts
- Design rules for other processes (polymer PBF, material extrusion, vat photopolymerization)
- Inspection and qualification of sintered binder jet parts (CT, density, mechanical testing)