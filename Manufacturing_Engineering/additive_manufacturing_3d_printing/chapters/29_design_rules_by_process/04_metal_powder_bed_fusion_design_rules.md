## Metal Powder Bed Fusion Design Rules


### Overview

Metal Powder Bed Fusion (PBF-LB/M, also called Selective Laser Melting, SLM, or Direct Metal Laser Sintering, DMLS, and PBF-EB/M, Electron Beam Melting, EBM) builds parts layer by layer by selectively melting thin layers of metal powder with a laser or electron beam. A recoater spreads a new powder layer (typically 20–60 µm for laser systems, 50–100 µm for electron beam systems) across the build plate, the energy source scans the cross-section, the build platform lowers, and the cycle repeats.

Design rules for metal PBF exist because the process is governed by thermal physics rather than only by geometry:

- Rapid localized melting and solidification creates steep thermal gradients and residual stress.
- Unsupported overhangs and downskin surfaces sag, dross, or warp because loose powder is a poor heat conductor compared with solid metal.
- Powder must be removable from internal cavities after the build.
- Support structures serve as both mechanical anchors and heat-conduction paths, and they must be removed afterward.

> All numeric values in this reference are **typical starting values** for common alloys (e.g., AlSi10Mg, Ti-6Al-4V, 316L, Inconel 718/625, maraging steel, CoCr). Actual limits vary with machine, laser spot size, layer thickness, alloy, parameter set, orientation, and post-processing. Always validate against the machine/material supplier's design guide and a qualification build.

**Key Points**

- Design rules for PBF fall into five groups: geometry limits (walls, holes, overhangs), orientation, support strategy, thermal/stress management, and post-processing allowances.
- Most rules originate from either **thermal** causes (overhang, distortion) or **powder-handling** causes (trapped powder, minimum channel size).
- Design for Additive Manufacturing (DfAM) aims to remove supports by redesign rather than to optimize supports after the fact.

---

### Process Fundamentals That Drive the Rules

#### Energy Input and Melt Pool

Volumetric energy density is a common first-order descriptor of the process window:

$$E_v = \frac{P}{v \cdot h \cdot t}$$

where $P$ is laser power (W), $v$ is scan speed (mm/s), $h$ is hatch spacing (mm), and $t$ is layer thickness (mm). Too low $E_v$ produces lack-of-fusion porosity; too high produces keyhole porosity, balling, and excess residual stress. Note that $E_v$ is a simplified metric and does not capture all melt-pool physics, so it should be treated as a rough guide only.

#### Why Overhangs Fail

When a layer is melted over loose powder instead of solid metal, heat dissipates slowly into the surrounding powder. The melt pool penetrates deeper than the layer thickness, sinking into the powder bed and producing rough, dross-laden downskin surfaces. In severe cases the overhang curls upward due to thermal contraction and may strike the recoater.

#### Residual Stress Origin

Each melted track cools rapidly and contracts while constrained by previously solidified material underneath. The result is tensile stress in upper layers and compressive stress below. A simplified estimate of thermally induced stress is:

$$\sigma \approx E \cdot \alpha \cdot \Delta T$$

where $E$ is Young's modulus, $\alpha$ is the coefficient of thermal expansion, and $\Delta T$ is the temperature difference across the affected region. Actual stress is typically capped by the material yield strength at temperature.

---

### Geometry Design Rules

#### Minimum Wall Thickness

Thin walls are limited by the laser spot size, melt pool width, and thermal stability.

| Feature | Typical Laser PBF (PBF-LB/M) | Typical Electron Beam (PBF-EB/M) |
| --- | --- | --- |
| Minimum self-supporting wall | 0.3–0.5 mm | 0.6–1.0 mm |
| Recommended wall (robust) | ≥ 0.8–1.0 mm | ≥ 1.0–1.5 mm |
| Thin wall, supported/short | 0.2–0.3 mm possible | Not typical |

Walls thinner than the recommendation may be built but tend to show dimensional inaccuracy, surface roughness dominating the cross-section, and distortion. Tall thin walls (high aspect ratio) can vibrate or be deflected by the recoater.

**Rule of thumb:** keep wall height-to-thickness ratio below roughly 10:1 to 20:1 for unsupported thin walls [Inference — depends strongly on alloy and orientation].

#### Minimum Feature Size

- **Pins and posts:** typical minimum diameter ~0.5–1.0 mm; tall slender pins need supports or a larger base.
- **Embossed/engraved text:** raised text ≥ 0.5 mm line width and ≥ 0.5 mm height; engraved text ≥ 0.5 mm depth and wider than minimum slot width.
- **Fine lattices:** strut diameters of 0.3–0.5 mm are commonly achievable in laser PBF; below that, strut diameter variation becomes a large fraction of nominal.

#### Holes and Channels

Hole orientation relative to the build direction determines whether it needs support.

| Hole Axis Orientation | Behavior | Guidance |
| --- | --- | --- |
| Vertical (parallel to Z) | Built as stacked circles, no overhang | Minimum ~0.3–0.5 mm; ≥ 1 mm recommended for cleaning |
| Horizontal (perpendicular to Z) | Top of hole is an overhang | Dia. > ~8 mm usually needs reshaping or support |
| Inclined | Partial overhang | Keep ≥ 45° from the build plate where possible |

**Self-supporting hole shapes:**

- **Teardrop (drop) profile:** the apex of the hole is shaped to a 45° point so no flat ceiling exists.
- **Diamond profile:** a 45° rotated square.
- **Elliptical profile:** a vertically elongated ellipse with peak angle near 45°.

```mermaid
flowchart TD
    A[Horizontal hole in part] --> B{Diameter greater than about 6-8 mm?}
    B -- No --> C[Circular hole usually acceptable, expect rough crown]
    B -- Yes --> D{Can the geometry be changed?}
    D -- Yes --> E[Use teardrop or diamond profile]
    D -- No --> F[Add internal support and plan removal access]
    E --> G[Optional: drill or ream to final size]
    C --> G
    F --> G
```

#### Internal Channels

- **Minimum channel diameter for powder removal:** typically ≥ 1.0–1.5 mm for short, straight channels; longer or tortuous channels require larger diameters. Powder removal feasibility depends on length-to-diameter ratio and bends.
- **Self-supporting cross-sections:** teardrop, diamond, or rounded-square shapes instead of circles for horizontal channels.
- **Conformal cooling channels:** typical practice is channel diameters of 3–8 mm with wall thickness to the surface of at least 1–2 mm.
- **Powder escape ports:** every enclosed volume needs at least two openings (one for powder exit, one for air entry). Hollow sealed cavities will trap powder, which adds mass, and in the worst case trapped powder can be sintered or stressed during heat treatment.

#### Overhangs and Downskin

The most widely cited rule is the **45° rule**: surfaces inclined at least 45° from the horizontal build plate generally build without support.

| Overhang Angle (from horizontal) | Typical Outcome |
| --- | --- |
| ≥ 45° | Generally self-supporting, acceptable surface |
| 30°–45° | Possible with degraded downskin roughness, may need parameter tuning |
| < 30° | Usually requires support |
| 0° (flat horizontal) | Always requires support (except very short spans) |

Short horizontal bridges (typically < 1–2 mm for laser PBF) can sometimes be built unsupported, but this depends on material and parameters [Inference].

The effective self-supporting angle varies by material. For example, Ti-6Al-4V and AlSi10Mg commonly tolerate lower angles than high-stress alloys, but this should be verified per machine.

#### Edges, Corners, and Fillets

- **Add fillets at internal corners** (radius ≥ 0.5–1 mm typical) to reduce stress concentration and improve laser scanning continuity. Sharp internal corners concentrate residual stress and can initiate cracks, particularly in crack-susceptible alloys.
- **Chamfer rather than flat-bottom** lower edges of features that overhang. A 45° chamfer replaces a horizontal ceiling with a self-supporting inclined surface.
- **Avoid sharp thin edges and knife edges:** they overheat because heat has less material to flow into, causing swelling and edge deformation.
- **Radii on external corners** of 0.3–0.5 mm reduce edge-initiated defects and improve powder-bed contact.

#### Thickness Transitions and Mass Distribution

Abrupt changes in cross-section produce uneven thermal histories and distortion. Preferred practice:

- Blend thick and thin sections with gradual tapers.
- Avoid isolated massive blocks atop thin necks.
- Where possible, topology-optimize or hollow thick regions using lattice infill or internal voids (with powder escape ports).

#### Large Flat Surfaces

Large flat areas parallel to the build plate accumulate stress and tend to warp. Tilting the part so flat faces are inclined (often 30°–45° to the plate) reduces the cross-sectional area per layer and reduces recoater contact load.

---

### Orientation Rules

Orientation is arguably the single most influential design decision because it simultaneously affects support volume, surface quality, mechanical anisotropy, build time, and distortion.

**Factors to evaluate:**

1. **Support volume and location**: minimize supports on critical, hard-to-finish surfaces.
2. **Surface quality**: upskin surfaces (facing up) are generally smoother than downskin surfaces (facing down). Vertical walls show a typical stair-step effect that is minimal; inclined surfaces show visible stair-stepping.
3. **Anisotropy**: mechanical properties (particularly fatigue and elongation) can differ between XY and Z orientations. Fatigue-critical load paths should ideally not sit across layer interfaces [Inference — depends on alloy and heat treatment].
4. **Build height**: taller builds take longer because recoating and layer count scale with Z height.
5. **Residual stress and distortion**: long thin features lying flat on the plate often show more distortion than the same feature built vertically.
6. **Recoater interaction**: orient long flat surfaces so the recoater blade meets them at an angle rather than edge-on, which reduces blade impact.
7. **Packing density**: multiple parts per build reduce per-part cost but require adequate spacing.

```mermaid
flowchart LR
    A[Candidate orientations] --> B[Estimate support volume]
    A --> C[Check critical surface finish]
    A --> D[Check height and build time]
    A --> E[Check distortion risk]
    B --> F[Weighted scoring]
    C --> F
    D --> F
    E --> F
    F --> G[Select orientation]
    G --> H[Run build simulation if available]
```

---

### Support Structure Design

Supports in metal PBF serve three purposes: **anchoring** the part to the build plate against warping, **supporting overhangs** mechanically, and **conducting heat** away from the melt zone.

#### Support Types

| Type | Description | Typical Use |
| --- | --- | --- |
| Block (solid) supports | Perforated or fragmented solid walls | Large downskin areas, heat sinking |
| Cone / point supports | Small-tip pillars | Easy removal, light overhangs |
| Line / web supports | Thin walls | Edge and rim support |
| Lattice supports | Open lattice structures | Reduced material and scan time |
| Tree supports | Branching structures | Reduced contact points, mostly for polymer but used in some metal software |
| Volume/solid supports | Dense block | High-stress, crack-prone geometries |

#### Support Design Guidelines

- **Tip contact geometry:** smaller contact tips ease removal but may provide less heat conduction. Typical tip diameters are 0.2–0.5 mm; teeth or perforations at the part interface allow breaking away.
- **Offset gap:** a small gap or weakened interface (typically 0.05–0.2 mm in the slicing software) between support and part reduces fusing strength at the contact [Inference — exact values are software- and machine-specific].
- **Support angle:** support walls themselves should be near-vertical.
- **Accessibility:** supports must be reachable by hand tools, wire EDM, or milling. Internal supports in closed cavities are usually unremovable, so design should avoid them.
- **Supports on functional surfaces:** avoid placing supports on sealing faces, bearing surfaces, and fine threads. Add machining stock to these surfaces instead.
- **Thermal supports:** areas where heat accumulation occurs (e.g., sharp downward-pointing corners) may need dedicated heat-sink supports even if geometry alone is self-supporting.

#### Support Removal Methods

- Manual breaking or cutting with pliers
- Band saw or wire EDM (also used to detach the part from the build plate)
- CNC milling for high-precision interfaces
- Chemical or electrochemical removal for some lattice supports [Unverified for general use; depends on alloy]

**Example:** A part with a 20 mm horizontal flange could be redesigned with a 45° chamfer along its underside instead of a flat bottom. The chamfer eliminates the need for continuous block support under the flange, reducing both post-processing time and downskin roughness.

---

### Thermal and Residual Stress Management

#### Part-Level Rules

- **Avoid large solid cross-sections** where possible. Use lattice infill, hollowing, or topology optimization to reduce heat accumulation.
- **Distribute mass evenly** across the build plate and within the part.
- **Add stress-relief features** such as small slots or compliant geometry to long constrained regions [Inference].
- **Use anchor supports** at edges and corners of large flat parts to resist curling.
- **Build plate heating:** laser systems often preheat the plate to 80–200 °C for steels and aluminum alloys; electron beam systems preheat to 600–1000 °C depending on alloy, which dramatically reduces residual stress compared with laser systems. These are typical ranges and system-dependent.

#### Stress Relief Heat Treatment

Stress relief should generally be performed **before** removing parts from the build plate, because releasing parts from a stressed plate can cause immediate distortion. Typical cycles (illustrative only; confirm with material specification):

| Alloy | Typical Stress Relief | Note |
| --- | --- | --- |
| AlSi10Mg | ~300 °C, 2 h | Reduces stress; reduces strength relative to as-built |
| 316L | ~650 °C or higher, 1–2 h | Varies with sensitization concerns |
| Ti-6Al-4V | ~600–800 °C, 2–4 h in vacuum/inert | Alpha-case avoidance requires protective atmosphere |
| Inconel 718 | Solution plus aging per AMS-style cycles | Stress relief step often before HIP/aging |
| Maraging steel | Age hardening ~490 °C, ~6 h | Hardening and relief combined |

#### Crack-Prone Alloys

Some alloys (certain high-strength aluminum alloys, some nickel superalloys with high γ' content) are susceptible to solidification or strain-age cracking. Design implications include: avoiding sharp transitions, keeping sections thin and uniform, and following supplier-qualified parameter sets rather than generic geometry rules.

---

### Surface Finish and Dimensional Accuracy

#### Typical As-Built Surface Roughness

| Surface | Typical Ra (laser PBF) |
| --- | --- |
| Vertical walls | ~5–10 µm |
| Upskin (top) | ~5–10 µm |
| Inclined (45°) | ~10–15 µm |
| Downskin (unsupported) | ~15–30+ µm |
| Support contact areas | Often > 20 µm, with witness marks |

Values vary strongly by powder size distribution, layer thickness, and parameters. Electron beam PBF generally produces rougher surfaces (Ra often > 20 µm) than laser PBF.

#### Dimensional Tolerances

- Typical as-built tolerance for laser PBF: approximately ±0.1 mm for small features, or ±0.1–0.2% of dimension for larger features, whichever is greater. Larger parts see more variation.
- Critical tolerances should be achieved by **machining allowance**.

#### Machining Allowance

Add stock to surfaces requiring tight tolerance or fine finish:

- Typical allowance: **0.3–1.0 mm per surface**, larger for surfaces with support contact or high distortion risk.
- Add datum features (fixturing pads) that can be used for machining setup.
- Provide **tool access** for threads, bores, and sealing surfaces.

#### Threads

- Build small threads (< M6) as undersized holes and tap or thread-mill after printing.
- Larger threads may be printed if vertical, but should be post-machined for quality.
- Self-supporting horizontal threads are poorly formed; avoid them.

---

### Lattices and Lightweighting Rules

Lattice structures, including strut-based, TPMS (triply periodic minimal surface), and honeycomb, are a signature application of PBF, but they introduce their own design constraints.

- **Strut diameter:** typically ≥ 0.3–0.5 mm; strut angle ≥ 45° from horizontal to remain self-supporting.
- **Cell size:** large enough to allow powder removal; typical minimum pore size ≥ ~1 mm.
- **TPMS lattices** (gyroid, Schwarz-P, diamond) are generally self-supporting at moderate relative density and have no sharp strut junctions, and their continuous curvature aids powder removal.
- **Transition zones:** grade lattice density gradually into solid regions to avoid stress concentrations.
- **Lattice effective stiffness** follows approximate scaling laws, such as the Gibson–Ashby relation for stretch- vs bending-dominated cellular solids:

$$\frac{E^*}{E_s} \approx C \left(\frac{\rho^*}{\rho_s}\right)^n$$

where $E^*$ is effective modulus, $E_s$ is solid material modulus, $\rho^*/\rho_s$ is relative density, $C$ is a geometry constant, and $n \approx 1$ for stretch-dominated and $n \approx 2$ for bending-dominated lattices. As-built strut geometry deviates from CAD, so measured properties are usually lower than ideal predictions.

**Example:** For a bracket with a 4 mm × 4 mm gyroid unit cell, a wall thickness of 0.4–0.6 mm is a common starting range. Powder removal is aided by orienting the part so that cell channels align with exits, and by adding drainage holes at low points.

---

### Powder Removal and Cleaning Rules

- Provide **at least two openings** per enclosed cavity; ideally larger than 3–5 mm for complex cavities.
- Avoid **dead-end blind pockets** that trap powder; if unavoidable, orient them so gravity or vibration helps removal.
- Use smooth, rounded internal transitions to avoid powder retention in corners.
- Account for **post-build methods:** compressed air, vibration, ultrasonic cleaning, and vacuum extraction. Trapped powder in lattices can be difficult to verify; CT scanning is sometimes used for validation.
- For parts later subjected to **hot isostatic pressing (HIP)**, any internal porosity must be fully enclosed (not surface-connected) to close; surface-connected pores will not close under HIP.

---

### Part Consolidation and DfAM Strategy

Metal PBF offers economic advantage when multiple components can be integrated into one printed part.

- **Consolidate assemblies** to remove fasteners, brazed joints, and seals.
- **Integrate features** such as conformal cooling channels, manifolds, and internal flow paths.
- **Topology optimization** is typically followed by a **manufacturability pass**, where overhang constraints (for example, an overhang-angle constraint) are applied, minimum member size is enforced, and enclosed voids are opened.
- **Avoid designs that mimic subtractive or casting geometry** unless the geometry also suits the layer-wise process.

---

### Design Checklist

**Example:** Pre-release design review checklist for a metal PBF part.

1. Material and machine selected, supplier design guide consulted.
2. Orientation chosen with documented rationale.
3. Minimum wall thickness ≥ supplier minimum (and ≥ 0.8–1.0 mm for robust features).
4. All overhangs ≥ 45° or supported; flat ceilings eliminated via chamfers or teardrops.
5. Holes: vertical where possible, horizontal holes reshaped or flagged for support.
6. All cavities have powder escape holes (≥ 2) of adequate diameter.
7. Internal corners filleted; sharp edges relieved.
8. Thickness transitions gradual; massive solid blocks minimized.
9. Machining stock added to critical surfaces, with fixturing datums.
10. Support strategy defined with accessibility confirmed.
11. Stress relief and heat treatment planned before plate removal.
12. Inspection plan (CMM, CT, surface roughness, density) defined.
13. Build simulation run if distortion risk is high.

---

### Worked Example: Redesigning a Bracket

**Original design (CNC mindset):**

- Flat horizontal ceiling over a 30 mm × 20 mm pocket
- 90° internal corners
- Solid 25 mm block section
- Horizontal 12 mm circular bore

**Problems identified for PBF:**

- Flat ceiling needs dense support, leaving rough downskin that is hard to access.
- Sharp corners concentrate residual stress.
- Solid block accumulates heat and may distort.
- Large horizontal circular bore has a poor crown.

**Redesign:**

- Replace the flat pocket ceiling with a 45° chamfered (pyramidal) roof.
- Add 1 mm internal fillets.
- Hollow the block with a gyroid infill (0.5 mm wall) plus two 4 mm powder escape holes.
- Change the horizontal bore to a teardrop profile, leaving 0.5 mm stock for reaming to 12 mm.
- Tilt the part so that its largest flat face sits at roughly 30–45° to the build plate.

**Output:** Reduced support volume, improved downskin quality, lower distortion risk, and shorter post-processing time. Quantitative savings depend on machine, material, and geometry and should be confirmed by build trial.

---

### SVG Reference Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, sans-serif" font-size="12">
<title>Overhang Angle and Self-Supporting Geometry (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Overhang Angle and Self-Supporting Geometry (svg_diagram)</text>

<rect x="30" y="260" width="580" height="12" fill="#888888" />
<text x="320" y="288" text-anchor="middle" fill="#444444">Build plate (build direction is upward)</text>

<polygon points="60,260 60,160 140,160 200,260" fill="#cfe8cf" stroke="#2e7d32" stroke-width="2" />
<text x="120" y="130" text-anchor="middle" fill="#2e7d32">45° and above</text>
<text x="120" y="146" text-anchor="middle" fill="#2e7d32">Self-supporting</text>

<polygon points="260,260 260,160 340,160 400,200 400,260" fill="#f8d7d7" stroke="#c62828" stroke-width="2" />
<line x1="340" y1="168" x2="340" y2="260" stroke="#c62828" stroke-dasharray="4,3" />
<line x1="365" y1="184" x2="365" y2="260" stroke="#c62828" stroke-dasharray="4,3" />
<text x="330" y="130" text-anchor="middle" fill="#c62828">Below about 30°</text>
<text x="330" y="146" text-anchor="middle" fill="#c62828">Support required</text>

<rect x="470" y="160" width="120" height="100" fill="#e3e8f5" stroke="#1a237e" stroke-width="2" />
<polygon points="530,185 510,215 530,240 550,215" fill="#ffffff" stroke="#1a237e" stroke-width="2" />
<polygon points="530,185 510,215 550,215" fill="#ffffff" stroke="#1a237e" stroke-width="2" />
<text x="530" y="130" text-anchor="middle" fill="#1a237e">Teardrop/diamond hole</text>
<text x="530" y="146" text-anchor="middle" fill="#1a237e">45° apex, no flat ceiling</text>
</svg>

---

### Conclusion

Metal PBF design rules translate underlying thermal and powder-handling physics into geometric constraints: respect the roughly 45° overhang limit, maintain adequate wall and feature sizes, give powder an escape path, manage mass distribution and residual stress, and plan machining allowance for functional surfaces. The most effective approach combines early orientation planning, redesign to eliminate supports, and validation with simulation and test builds. Numeric limits in this reference are starting points; the controlling data are the machine and material qualification results.

---

**Related Topics**

- Build orientation optimization and scoring methods
- Support generation algorithms and removal strategies
- Process simulation for distortion and residual stress compensation
- Topology optimization with additive manufacturing constraints
- TPMS and lattice design for powder removal
- Hot isostatic pressing (HIP) and heat treatment design considerations
- Surface finishing: machining, abrasive flow, electropolishing, and shot peening
- Material-specific design rules (AlSi10Mg, Ti-6Al-4V, Inconel, 316L)
- Design rules for other processes (polymer PBF, binder jetting, directed energy deposition)
- Qualification, inspection, and CT-based validation of PBF parts