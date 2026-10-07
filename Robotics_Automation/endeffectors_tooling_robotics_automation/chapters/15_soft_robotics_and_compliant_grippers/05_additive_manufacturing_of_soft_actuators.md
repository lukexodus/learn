## Additive Manufacturing of Soft Actuators


### Overview

Additive manufacturing (AM) builds soft actuators layer by layer directly from a digital model, replacing the mold-design, casting, degassing, and bonding steps of traditional fabrication. For soft robotics and compliant end-effectors, AM offers three main advantages:

- **Geometric freedom**: internal pneumatic channels, lattices, bellows, and graded structures that are difficult or impossible to mold.
- **Monolithic parts**: a finger, its chambers, its inlet fitting, and its mounting flange can be printed as one body, eliminating bonded seams (a common failure interface in cast actuators).
- **Rapid iteration and customization**: geometry can be revised and reprinted within hours, and fingers can be tailored to specific objects.

The trade-offs are limited material choice, anisotropic and lower-fatigue properties compared with cast silicone, process-dependent air-tightness, and post-processing needs (support removal, cleaning, curing).

**Key Points**

- No single AM process is best. Selection depends on required softness, air-tightness, resolution, durability, cost, and food, medical, or cleanroom compliance.
- Printed soft materials are typically stiffer (Shore 20A to 95A, and 00 scale only for a few specialty materials) than the softest casting silicones.
- Print orientation, layer adhesion, wall thickness, and infill/lattice design strongly affect leak tightness, burst pressure, and fatigue life.
- Properties in this reference are typical orders of magnitude. Confirm with manufacturer datasheets and coupon testing, since behavior varies with printer, batch, parameters, and aging.

---

### Additive Manufacturing Processes for Soft Actuators

| Process | Principle | Typical Materials | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Fused filament fabrication (FFF/FDM) | Melted thermoplastic extruded through a nozzle | TPU (85A to 98A), TPE, soft PLA blends | Low cost, accessible, large build volume | Layer-interface weakness, porosity and leaks, stringing, limited softness |
| Selective laser sintering (SLS) / Multi Jet Fusion (MJF) | Laser or heat fuses powder | TPU powder, TPE powder | Isotropic-like parts, no supports, good durability | Powder removal from internal channels, surface roughness, cost |
| Stereolithography (SLA) / DLP / LCD | Photopolymerization of liquid resin | Flexible or elastomeric photopolymer resins | High resolution, smooth surfaces, fine channels | Resin brittleness or creep in some grades, uncured resin removal, UV aging |
| Material jetting (PolyJet-type) | Droplets of photopolymer jetted and UV cured | Rubber-like digital materials, multi-material | Multi-material and gradient stiffness in one build, fine detail | Cost, limited fatigue life, support removal, material aging [Unverified: varies by resin] |
| Direct ink writing (DIW) | Extrusion of viscoelastic ink through a nozzle, then cure | Silicone inks, hydrogels, composite inks | True silicone printing, soft and functional inks | Slow, viscosity tuning, support strategy, air-tightness of interlayers |
| Embedded 3D printing (into a support bath) | Ink extruded into a yield-stress gel that supports it | Silicone, hydrogels | Complex free-form silicone parts | Bath removal, specialized materials |
| Digital light processing of silicone / hybrid resins | Photo-curable silicone-like resins | Silicone-urethane or silicone photopolymers | Better elasticity than generic resins | Emerging materials, properties vary by product |
| Inkjet printing of functional layers | Printed conductive or sensing inks | Conductive inks, liquid metals | Integrated sensors | Small volume, interface adhesion |
| Volumetric and multi-axis printing | Light-based or non-planar deposition | Photopolymers, elastomers | Support-free, reduced layer anisotropy | Emerging technologies [Unverified: availability and maturity] |

```mermaid
flowchart TD
    A[Requirements: softness, air-tightness, resolution, volume] --> B{Need true silicone?}
    B -- Yes --> C[DIW or embedded printing, or cast with printed molds]
    B -- No --> D{Need multi-material or gradient stiffness?}
    D -- Yes --> E[Material jetting]
    D -- No --> F{Need durable, isotropic, no supports?}
    F -- Yes --> G[SLS/MJF TPU]
    F -- No --> H{Need low cost and quick iteration?}
    H -- Yes --> I[FFF with TPU]
    H -- No --> J[SLA/DLP with elastomeric resin]
```

---

### Material Behavior in Printed Soft Parts

#### Thermoplastic Polyurethane (TPU)

TPU is the most widely used printable soft material. Its behavior includes:

- Shore hardness from about 60A to 98A. Softer grades (below about 85A) are harder to print by FFF because the filament buckles in the extruder.
- High abrasion and tear resistance and good fatigue behavior relative to other printable elastomers.
- Hysteresis and viscoelastic creep, particularly at elevated temperature.
- Moisture sensitivity: TPU absorbs water, and wet filament produces bubbles, poor surface finish, and weak layers. Dry filament before printing per the manufacturer recommendation.

#### Photopolymer Elastomers

- Print at high resolution but often show lower elongation at break and lower tear strength than cast silicone.
- Can exhibit **stress relaxation and creep** and change stiffness with UV exposure and time.
- Unreacted resin trapped in channels must be flushed and the part post-cured, otherwise stiffness and cytotoxicity vary. [Inference] Food-contact and medical suitability require verification for the specific resin and post-processing.

#### Printed Silicones

- DIW silicone inks retain the low modulus and high elongation of cast silicone, but interlayer bonding and void content depend on ink rheology and cure.
- Require shear-thinning behavior for extrusion and rapid shape retention after deposition.

#### Anisotropy

Printed parts are generally weaker between layers than within layers. For a part printed with layers stacked in the $z$ direction, the tensile strength ordering is typically:

$$\sigma_{xy} > \sigma_{z}$$

A pressurized wall carries hoop stress in the plane of the wall, so orienting layers so the primary stresses lie along deposited strands (not across layer interfaces) improves burst pressure. The thin-wall hoop stress for a cylindrical chamber of radius $r$ and wall thickness $t$ is:

$$\sigma_{hoop} = \frac{P\,r}{t}$$

The wall must meet:

$$\sigma_{hoop} \le \frac{\sigma_{allow}}{SF}$$

where $\sigma_{allow}$ is the allowable stress in the weakest direction for the print orientation and $SF$ is a safety factor. [Inference] Use coupon-derived values for $\sigma_{allow}$, since datasheet values usually reflect the best orientation.

---

### Design for Additive Manufacturing (DfAM) of Soft Actuators

#### Air-Tightness and Wall Design

- Use enough **perimeter (shell) count** in FFF so chamber walls are formed of continuous deposited lines rather than infill. A common starting point is at least three perimeters, plus a solid top and bottom skin. [Inference] Optimal values depend on nozzle diameter and material.
- Set slightly **over-extrusion** (higher flow) on chamber walls or use thicker walls to close pores, and verify with leak testing.
- Avoid single-line walls thinner than about two nozzle diameters for pressurized surfaces.
- **Seal after printing** where needed: coat with silicone, urethane, or thin elastomer layers, or insert a molded bladder inside a printed structure.

#### Minimum Feature Sizes

| Process | Approximate Minimum Wall | Approximate Minimum Channel |
| --- | --- | --- |
| FFF (0.4 mm nozzle) | 0.8 to 1.2 mm | 1.5 to 2 mm |
| SLS/MJF TPU | 0.8 to 1 mm | 1.5 to 2 mm (powder removal limits) |
| SLA/DLP flexible resin | 0.5 to 1 mm | 0.5 to 1 mm (resin drainage limits) |
| Material jetting | 0.5 to 1 mm | 0.5 to 1 mm (support removal limits) |
| DIW silicone | Depends on nozzle, often 0.4 to 1 mm | Depends on support strategy |

[Unverified] Minimum sizes vary by machine, material, and settings. Validate with a test artifact.

#### Support and Powder Removal

- Design internal channels so that support material (or powder, or uncured resin) can be removed. Use **self-supporting** angles (commonly a teardrop or diamond channel cross-section in FFF instead of a circle) to avoid internal supports.
- Provide drain and access holes for SLS/MJF powder and SLA resin, then plug or seal them afterward.
- Avoid long, narrow, tortuous channels that trap powder or uncured resin.

#### Print Orientation

| Objective | Orientation Guidance |
| --- | --- |
| Maximize burst pressure | Align layers so hoop stress lies within layers, not across interfaces |
| Maximize bending fatigue life | Keep flexure hinges' bending axis parallel to layer planes where possible |
| Minimize support | Orient so chamber ceilings are self-supporting |
| Best surface finish on contact faces | Orient contact faces upward or vertical rather than on supported surfaces |

#### Compliance Through Structure

Softness can be obtained geometrically rather than only by material choice:

- **Lattices and gyroids**: unit-cell architecture tunes effective modulus over a wide range. Effective modulus of a cellular solid roughly scales with relative density $\rho^*/\rho_s$:

$$\frac{E^*}{E_s} \propto \left(\frac{\rho^*}{\rho_s}\right)^n$$

with $n \approx 1$ for stretch-dominated lattices and $n \approx 2$ for bending-dominated lattices (Gibson-Ashby scaling). [Inference] Exponents and prefactors depend on the lattice topology and must be validated.

- **Bellows and corrugations** provide axial extension from a stiff base material.
- **Flexure hinges and living hinges** localize bending.
- **Kirigami and origami patterns** create programmed deformation from stiffer sheets.
- **Graded infill** gives locally softer or stiffer regions from a single material.

---

### Actuator Architectures Enabled by AM

#### Monolithic Pneumatic Finger

A finger with chambers, channel, strain-limiting base, and integrated inlet barb printed in one build (TPU by FFF or SLS, or multi-material jetting). Elimination of a bonded base layer removes delamination as a failure mode, but wall porosity and layer adhesion become the key concerns.

#### Bellows and Corrugated Actuators

Printed bellows in TPU extend or bend under pressure. Fold radius and wall thickness govern fatigue life, and fillets reduce stress concentration.

#### Multi-Material Actuators

- **Soft body with rigid backbone**: stiff polymer skeleton and soft skin printed together by material jetting or multi-nozzle FFF, yielding high stiffness plus conformity.
- **Stiffness gradients** along the finger to tune curvature profile.
- **Embedded strain-limiting layers** printed in a stiffer material rather than laminated fabric.

#### Printed Fin Ray and Compliant Mechanism Fingers

Lattice-like compliant fingers (such as Fin Ray-type structures) are ideal AM parts because ribs, hinges, and mounting features are printed together. TPU by FFF or SLS is common.

#### Lattice and Metamaterial Actuators

Fluid-driven actuators whose walls contain lattice or auxetic patterns, giving programmable expansion, twist, or contraction.

#### Integrated Sensing and Actuation

- Conductive TPU or carbon-loaded inks printed inside the body serve as strain sensors.
- Liquid-metal channels can be formed in printed grooves or embedded via molding.
- Internal air-path geometry can host pressure sensor ports.

#### Direct Silicone Printing

DIW and embedded printing allow silicone actuators with internal channels without molds, preserving the low modulus and large strain of silicone. Print speed and material development remain limiting factors.

#### Printed Molds and Cores for Casting (Hybrid Approach)

Where a printed material cannot meet the softness or life requirement, AM is used for tooling instead: printed molds, dissolvable cores (PVA, wax), and inserts, with silicone cast into them. Ensure printed tooling is inhibition-free for platinum-cure silicone (fully post-cured, sealed).

---

### Process Parameters (FFF TPU Example)

| Parameter | Typical Starting Point | Effect |
| --- | --- | --- |
| Nozzle diameter | 0.4 to 0.6 mm | Larger nozzles give stronger, faster walls |
| Layer height | 0.1 to 0.2 mm | Smaller layers give better bonding and finish |
| Nozzle temperature | Per filament (commonly 210 to 240 °C) | Higher temperature improves layer adhesion, too high causes stringing |
| Print speed | Slow (commonly 15 to 40 mm/s) | Prevents filament buckling and improves layer adhesion |
| Retraction | Minimal or off (direct drive) | Reduces jams |
| Extruder type | Direct drive preferred | Controls soft filament path |
| Perimeters | 3 or more | Air-tightness |
| Infill | Low for chambers, structural for bases | Compliance tuning |
| Flow / extrusion multiplier | Slightly above 100 percent if needed | Closes voids |
| Cooling fan | Reduced for layer bonding | Cooling too aggressively weakens interfaces |
| Bed adhesion | Textured PEI or glue stick | Prevents warping and lifting |

[Unverified] Values are general starting points. Optimize per material and machine using test coupons and leak tests.

---

### Post-Processing

| Step | Purpose |
| --- | --- |
| Support removal (manual, water-soluble, chemical) | Clear channels and surfaces |
| Powder removal (compressed air, bead blasting) | Clear SLS/MJF channels |
| Resin washing (isopropyl alcohol or process solvent) and flushing of channels | Remove uncured resin |
| UV and thermal post-cure | Complete polymerization, stabilize properties |
| Annealing (for some thermoplastics) | Improve interlayer bonding, relieve stress. [Unverified] Effective for some TPU grades only |
| Coating or sealing (silicone, urethane, parylene) | Close porosity, improve wear and air-tightness |
| Vapor smoothing (chemical) for some thermoplastics | Seal surface porosity. [Unverified] Material-specific and requires careful handling |
| Inlet fitting installation (barbs, adhesive, printed threads) | Connect to pneumatic supply |
| Drilling or plugging of drain holes | Restore sealed chambers |

---

### Worked Example: Wall Thickness and Burst Margin for a Printed TPU Finger

**Problem:** A printed TPU pneumatic finger has a cylindrical chamber section with inner radius $r = 5\ \text{mm}$. Coupon tests in the weakest print direction show a tensile strength of $\sigma_{allow} = 12\ \text{MPa}$ (assumed). Operating pressure is $P = 150\ \text{kPa}$ gauge, and a safety factor of $SF = 4$ is required against burst, with the design proof pressure equal to twice operating pressure. Find the minimum wall thickness by the thin-wall formula.

**Step 1: Design pressure** (proof condition):

$$P_{proof} = 2 \times 150 = 300\ \text{kPa}$$

**Step 2: Required wall thickness**

$$t \ge \frac{P_{proof}\,r\,SF}{\sigma_{allow}} = \frac{(300\times10^{3})(5\times10^{-3})(4)}{12\times10^{6}} = \frac{6000}{12\times10^{6}}\ \text{m} = 5\times10^{-4}\ \text{m} = 0.5\ \text{mm}$$

**Step 3: Process constraint check.** The stress-based minimum of 0.5 mm is below the FFF minimum practical wall of about 0.8 to 1.2 mm for air-tightness, so the process constraint governs. Choose $t = 1.2\ \text{mm}$ (three perimeters of 0.4 mm), which gives an effective stress-based safety factor at proof pressure of:

$$SF_{eff} = \frac{\sigma_{allow}\,t}{P_{proof}\,r} = \frac{(12\times10^{6})(1.2\times10^{-3})}{(300\times10^{3})(5\times10^{-3})} = \frac{14400}{1500} = 9.6$$

**Step 4: Air-tightness verification.** Because printed walls may leak even when strong, perform a pressure-decay test. Suppose a 20 mL closed volume is pressurized to 150 kPa gauge and pressure drops 3 kPa in 60 s. The leak rate is about:

$$\dot{P} = \frac{3}{60} = 0.05\ \text{kPa/s}$$

If this exceeds the allowable leak for the application, seal with a thin silicone or urethane coat or add perimeters. [Inference] The strength value, leak criterion, and safety factors are illustrative. Real values must come from coupon and part testing, since layer adhesion and porosity vary with printer, filament lot, and moisture content.

**Step 5: Bending compliance check.** A thicker wall raises actuation pressure. Because wall bending stiffness scales with $t^3$:

$$\frac{K_{1.2}}{K_{0.5}} = \left(\frac{1.2}{0.5}\right)^3 \approx 13.8$$

so the finger requires substantially higher pressure to reach the same curvature than a 0.5 mm wall would. Local thinning at hinge regions (where geometry allows) can recover compliance while thicker walls maintain sealing elsewhere.

---

### Sample Design Generation Script

The following illustrative Python snippet parameterizes a simple chamber array for a soft finger and computes basic quantities before exporting geometry to CAD.

```python
# Illustrative parametric sizing for a printed pneumatic finger (not a CAD kernel)
from dataclasses import dataclass

@dataclass
class FingerParams:
    n_chambers: int = 8
    chamber_width_mm: float = 6.0
    gap_mm: float = 2.0
    wall_mm: float = 1.2
    height_mm: float = 12.0
    depth_mm: float = 14.0
    base_mm: float = 1.6

def total_length(p: FingerParams) -> float:
    return p.n_chambers * (p.chamber_width_mm + p.gap_mm) + p.gap_mm

def chamber_volume_ml(p: FingerParams) -> float:
    inner_w = p.chamber_width_mm - 2 * p.wall_mm
    inner_h = p.height_mm - p.wall_mm
    inner_d = p.depth_mm - 2 * p.wall_mm
    v_mm3 = p.n_chambers * inner_w * inner_h * inner_d
    return v_mm3 / 1000.0

def min_wall_for_pressure(p_kpa, r_mm, sigma_allow_mpa, sf):
    return (p_kpa * 1e3) * (r_mm * 1e-3) * sf / (sigma_allow_mpa * 1e6) * 1e3  # mm

params = FingerParams()
print("Length (mm):", total_length(params))
print("Chamber volume (mL):", round(chamber_volume_ml(params), 2))
print("Min wall (mm):", round(min_wall_for_pressure(300, 5, 12, 4), 2))
```

[Inference] The geometry model is simplified. Final geometry should be verified with nonlinear hyperelastic FEA and physical prototypes.

---

### Illustration: Monolithic Printed Finger with Self-Supporting Channel

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 270" width="500" height="270" role="img" aria-label="Printed pneumatic finger and channel profiles (svg_diagram)">
<title>Monolithic Printed Finger and Self-Supporting Channel Profiles (svg_diagram)</title>
<rect x="0" y="0" width="500" height="270" fill="#ffffff" stroke="#333" />
<text x="250" y="22" font-size="14" text-anchor="middle" font-family="sans-serif">Monolithic Printed Finger and Self-Supporting Channel Profiles (svg_diagram)</text>
<text x="140" y="48" font-size="11" text-anchor="middle" font-family="sans-serif">Side section: printed as one body</text>
<rect x="30" y="70" width="220" height="50" fill="#bbdefb" stroke="#1565c0" />
<rect x="30" y="120" width="220" height="14" fill="#ffcc80" stroke="#ef6c00" />
<rect x="44" y="80" width="22" height="30" fill="#ffffff" stroke="#1565c0" />
<rect x="76" y="80" width="22" height="30" fill="#ffffff" stroke="#1565c0" />
<rect x="108" y="80" width="22" height="30" fill="#ffffff" stroke="#1565c0" />
<rect x="140" y="80" width="22" height="30" fill="#ffffff" stroke="#1565c0" />
<rect x="172" y="80" width="22" height="30" fill="#ffffff" stroke="#1565c0" />
<rect x="204" y="80" width="22" height="30" fill="#ffffff" stroke="#1565c0" />
<rect x="250" y="88" width="30" height="14" fill="#90a4ae" stroke="#455a64" />
<text x="265" y="120" font-size="10" text-anchor="middle" font-family="sans-serif">Inlet barb</text>
<text x="140" y="160" font-size="10" text-anchor="middle" font-family="sans-serif">Chambers + stiffer base printed together (no bonded seam)</text>
<text x="400" y="48" font-size="11" text-anchor="middle" font-family="sans-serif">Channel cross-sections (FFF)</text>
<circle cx="350" cy="100" r="22" fill="#ffffff" stroke="#c62828" stroke-width="3" />
<text x="350" y="145" font-size="10" text-anchor="middle" font-family="sans-serif">Circular: ceiling</text>
<text x="350" y="158" font-size="10" text-anchor="middle" font-family="sans-serif">needs support</text>
<polygon points="440,122 418,100 440,78 462,100" fill="#ffffff" stroke="#2e7d32" stroke-width="3" />
<text x="440" y="145" font-size="10" text-anchor="middle" font-family="sans-serif">Diamond: self-</text>
<text x="440" y="158" font-size="10" text-anchor="middle" font-family="sans-serif">supporting</text>
<text x="250" y="230" font-size="10" text-anchor="middle" font-family="sans-serif">Illustrative sketch only; not to scale</text>
</svg>

---

### Comparison: Additive Manufacturing vs. Silicone Casting

| Attribute | AM (TPU / resin / jetting) | AM (DIW silicone) | Silicone Casting |
| --- | --- | --- | --- |
| Softness range | Shore ~60A to 98A typical | Similar to silicone | Very soft (00-10) to hard |
| Elongation and tear resistance | Moderate | High | High |
| Geometric complexity | Very high | High | Moderate (mold-limited) |
| Seams / bonding | None (monolithic) | None | Frequently required |
| Air-tightness | Process dependent, may need sealing | Depends on interlayer bonding | Excellent |
| Fatigue life | Material and orientation dependent | Comparable to cast if well cured | Generally good |
| Iteration speed | Fast | Slow to moderate | Moderate (mold prep and cure) |
| Per-part cost at low volume | Low | Moderate to high | Low to moderate |
| Per-part cost at high volume | Moderate | High | Low with LSR molding |
| Food and medical compliance | Grade-specific, verify | Grade-specific, verify | Widely available grades |

---

### Testing and Qualification

- **Coupon testing**: print tensile and tear specimens in each orientation (for example, ASTM D412 or ISO 37 style dumbbells, scaled for AM) to capture anisotropy.
- **Leak testing**: pressure decay, submerged bubble test, or flow measurement at operating and proof pressure.
- **Burst testing**: incremental pressure to failure inside a shielded enclosure, recording failure location relative to layers and seams.
- **Actuation characterization**: pressure versus bend angle, blocked tip force, hysteresis, and response time.
- **Cycle-life testing**: repeated inflation with periodic leak and stiffness checks.
- **Environmental and aging tests**: temperature, humidity, UV (for photopolymers), and chemical exposure.
- **Batch traceability**: record printer, material lot, moisture handling, and settings.
- **Repeatability**: compare multiple prints of the same design, since printer calibration affects wall thickness and interlayer bonding.

---

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Leakage through walls | Porosity, under-extrusion, weak layer bonding | More perimeters, higher flow, thicker walls, annealing, sealing coat |
| Delamination at layer interfaces | Cold printing, fast cooling, wet filament | Dry filament, higher temperature, reduced cooling, orientation change |
| Fatigue cracking at hinges | Cyclic strain and layer-interface stress | Larger radii, fillets, orientation with layers parallel to bending plane |
| Blocked channels | Retained powder, resin, or supports | Access ports, flushing, self-supporting channel shapes |
| Creep and permanent set | Viscoelastic material under sustained pressure | Harder or creep-resistant material, lower pressure, replacement schedule |
| Stiffness drift over time | UV aging, post-cure changes, moisture | Stabilize with full post-cure, storage control, periodic recalibration |
| Inconsistent actuation between parts | Print variability | Process control, test artifacts, calibration per batch |
| Inlet fitting failure | Stress concentration at tube junction | Printed barbs with fillets, reinforced collars, strain relief |
| Print failures (stringing, jams) | Soft filament buckling | Direct drive extruder, slower speed, dry filament |
| Inhibition of cast silicone in printed molds | Residual resin or additives | Full post-cure, barrier coating, inhibition test |

---

### Design Workflow

```mermaid
flowchart TD
    A[Define load, stroke, pressure, environment, compliance needs] --> B[Choose AM process and material]
    B --> C[Design actuator geometry with DfAM rules]
    C --> D[Simulate: hyperelastic or elastic-plastic FEA]
    D --> E[Print test coupons and prototype]
    E --> F[Post-process: support removal, cure, seal]
    F --> G[Leak, burst, and actuation tests]
    G --> H{Meets force, sealing, life?}
    H -- No --> C
    H -- Yes --> I[Lock print settings and orientation]
    I --> J[Integrate sensors, pneumatics, and controls]
    J --> K[Validate on production batch and environment]
```

---

### Conclusion

Additive manufacturing broadens the soft actuator design space by making internal chambers, lattices, multi-material gradients, and monolithic fingers practical to produce without molds. Success depends on aligning the process and material with the required softness, air-tightness, and fatigue life, and on applying DfAM practices: adequate wall thickness and perimeter count, self-supporting channels, print orientation matched to stress direction, provisions for support and powder removal, and appropriate sealing and post-cure. Printed materials generally remain stiffer and less fatigue-tolerant than cast silicone, so hybrid strategies (printed molds and cores, printed skeletons with cast skins) remain valuable. Coupon-based characterization, leak and burst testing, and batch traceability turn printed prototypes into reliable, repeatable end-effector components.

---

**Related Topics**

- Direct ink writing of silicone and embedded 3D printing
- TPU printing parameter optimization and moisture control
- Lattice, gyroid, and metamaterial design for soft actuators
- Multi-material PolyJet and jetting of rubber-like actuators
- Printed molds, lost cores, and hybrid AM-casting workflows
- Air-tightness improvement, sealing coatings, and leak testing
- Fatigue and creep behavior of printed elastomers
- Printed compliant mechanisms and Fin Ray fingers
- Integrated soft sensing with conductive TPU and liquid metal
- Nonlinear FEA and material calibration for printed soft parts