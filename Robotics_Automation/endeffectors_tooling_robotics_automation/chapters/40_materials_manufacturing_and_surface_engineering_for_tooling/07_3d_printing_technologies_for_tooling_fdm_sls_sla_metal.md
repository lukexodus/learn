## 3D Printing Technologies for Tooling (FDM, SLS, SLA, Metal)


### Overview

Additive manufacturing (AM) builds parts layer by layer directly from a CAD model. For robotic end-effectors, it is mainly used to make gripper fingers and jaws, suction-cup adapters, vacuum manifolds, sensor brackets, cable guides, check fixtures, compliant mechanisms, and molds or masters for cast soft-gripper components.

AM suits end-effector work for four reasons:

- **Lead time:** a custom finger can be designed, printed, and tested within a day or two, versus days to weeks for machined parts.
- **Geometric freedom:** internal air channels, conformal contact surfaces, lattice lightweighting, and flexure hinges can be produced in one piece.
- **Part consolidation:** a finger, its mounting interface, and its pneumatic path can be merged into one body, which removes fasteners and fittings.
- **Low-volume economics:** there is no tooling or fixture cost, so one-off and small-batch parts are cheap.

Its main limitations are:

- Anisotropic strength.
- Lower stiffness and creep resistance in polymers.
- Looser tolerances than machining.
- Process-dependent surface finish.
- High cost and post-processing burden for metals.

Behavior and properties vary by printer, material lot, settings, and orientation, so the values below are typical starting points, not guarantees.

**Key Points**

- Four process families dominate tooling: material extrusion (FDM/FFF), polymer powder bed fusion (SLS/MJF), vat photopolymerization (SLA/DLP), and metal AM (mainly laser powder bed fusion).
- Printed polymers are roughly 20 to 40 times less stiff than aluminum or steel, so polymer fingers need deeper sections, ribs, or metal inserts to avoid excessive deflection.
- Orientation controls strength. Load paths should run along the layers (in the XY plane), not across layer interfaces.
- Print precision interfaces (tool-changer faces, dowel bores, ISO 9409-1 flange patterns) in metal or machine them afterwards. Do not rely on printed polymer faces for location.
- Metal AM is justified by internal channels, topology-optimized lightweighting, or part consolidation. For simple geometry, machining or welding is usually cheaper.

### Process Taxonomy

ISO/ASTM 52900 groups AM into process categories. Four matter most for tooling.

| Common Name | ISO/ASTM 52900 Category | Mechanism | Typical Tooling Materials |
| --- | --- | --- | --- |
| FDM / FFF | Material extrusion (MEX) | Molten thermoplastic filament is extruded through a nozzle | PLA, PETG, ABS, ASA, PA, PC, carbon-fiber-filled nylon, TPU, PEI, PEEK |
| SLS | Powder bed fusion of polymers (PBF-LB/P) | A laser sinters polymer powder in a heated bed | PA12, PA11, glass- or carbon-filled PA, TPU powder |
| MJF | Powder bed fusion with fusing and detailing agents | An infrared lamp fuses powder where agent is jetted | PA12, PA11, TPU |
| SLA / DLP / LCD | Vat photopolymerization (VPP) | UV light cures liquid resin layer by layer | Standard, tough, durable, high-temperature, rigid filled, elastomeric, ESD resins |
| LPBF (SLM / DMLS) | Powder bed fusion of metals (PBF-LB/M) | A laser melts metal powder layer by layer | AlSi10Mg, 316L, 17-4PH, maraging steel, Ti-6Al-4V |
| Bound metal / binder jetting | Material extrusion or binder jetting, then sintering | Metal-polymer feedstock or binder-bonded powder is printed, debound, and sintered | 17-4PH, 316L, tool steels |

### Process Comparison

| Attribute | FDM / FFF | SLS / MJF | SLA / DLP / LCD | Metal LPBF |
| --- | --- | --- | --- | --- |
| Typical layer thickness | 0.1–0.3 mm | 0.08–0.12 mm | 0.025–0.1 mm | 0.02–0.06 mm |
| Typical accuracy | About ±0.2–0.5 mm or ±0.5% | About ±0.3% (with a floor of roughly ±0.2–0.3 mm) | About ±0.1–0.2 mm | About ±0.1–0.2 mm |
| As-printed surface | Visible layer lines | Grainy, matte | Smooth | Rough, especially on downward-facing surfaces |
| Support structures | Needed for overhangs | None (powder supports the part) | Needed | Needed for overhangs and heat flow |
| Isotropy | Low | Moderate to high (MJF is generally more uniform) | Moderate (improves with post-cure) | Moderate |
| Relative cost | Low | Medium | Medium | High |
| Strengths for tooling | Cheap, large parts, wide material choice, fiber reinforcement | Tough nylon parts, complex geometry, batch production | Fine features, smooth surfaces, mold masters | Strength, stiffness, temperature, lightweight metal parts |
| Main weaknesses | Anisotropy, creep, coarse finish | Porosity, surface roughness, powder removal | Brittleness, UV aging, resin handling | Cost, residual stress, post-processing |

The numbers above are vendor- and machine-dependent. Confirm them against your printer or service bureau datasheet.

### FDM / FFF

**How it works.** A heated nozzle deposits thermoplastic in tracks. Perimeters (outer shells) and infill (internal pattern) are laid down per layer, and the build plate or gantry steps in Z.

**Materials for tooling**

| Material | Typical Strengths | Typical Limits | Tooling Use |
| --- | --- | --- | --- |
| PLA | Easy to print, stiff, cheap | Glass transition near 55–60 °C; brittle; creeps under load | Prototypes and short-term fit checks only |
| PETG | Tougher than PLA; chemical resistance | Softens near 70–80 °C | General brackets and light-duty fingers |
| ABS / ASA | Higher temperature tolerance; ASA resists UV | Warps; needs an enclosure | Fixtures and brackets in warmer cells |
| PA6 / PA12 (nylon) | Tough, wear-resistant, good fatigue behavior | Absorbs moisture (dimensions and stiffness change); warps | Gripper fingers and wear parts |
| PA with chopped carbon or glass fiber | Higher stiffness and heat resistance than unfilled nylon | Abrasive to brass nozzles; more anisotropic | Structural brackets and stiffer fingers |
| Continuous-fiber composite (carbon, glass, aramid) | In-plane stiffness and strength in the tens of GPa along fibers (vendor-specific) | Needs specialized printers; fiber placement must follow the load path | Lightweight frames and high-stiffness fingers |
| PC | High strength and heat resistance | Needs high nozzle temperature; warps | Fixtures in hot environments |
| PEI (ULTEM) / PEEK / PEKK | High temperature, chemical resistance, strength | Requires a high-temperature printer with a heated chamber; expensive | Hot-environment tooling, such as molding take-out |
| TPU (about 85A–95A) | Flexible, high elongation, grippy | Hard to print precisely; low stiffness | Fingertips, compliant pads, soft pneumatic actuators |

**Key process parameters**

- **Nozzle diameter:** 0.4 mm is the default. Larger nozzles print faster and give stronger layer bonding per track, at lower detail.
- **Layer height:** typically 25–75% of nozzle diameter. Thinner layers improve surface quality, and thicker layers print faster.
- **Perimeter (wall) count:** for bending and torsion, perimeters matter more than infill percentage, because the outer material sits farthest from the neutral axis and dominates the second moment of area.
- **Infill density and pattern:** 20–40% gyroid or cubic is a common structural starting point. Solid infill is rarely needed if walls are adequate.
- **Print and chamber temperature:** affects interlayer bonding. Cold layers bond poorly and weaken Z strength.
- **Build orientation:** the biggest single factor for strength (see below).

**Anisotropy and orientation.** Layers are fused to each other more weakly than the extruded tracks are internally strong. Tensile strength across layers (Z) is commonly lower than along the layers, often by a substantial margin that depends on material, temperature, and settings. A single knockdown factor cannot be assumed, so measure it for your material and printer.

Design implications:

1. Orient parts so the principal tensile stress runs along the layers (XY plane).
2. Avoid loading thin features such as pegs and tabs across layer lines. A peg printed standing up is weak in bending.
3. Add fillets at changes of section to reduce stress concentration.
4. Use test coupons printed in each orientation to derive allowable stresses.

**FDM design rules.** These are starting values, so verify them on your machine.

| Feature | Guideline |
| --- | --- |
| Minimum wall thickness | At least 2× nozzle diameter (0.8 mm for 0.4 mm); 1.2–2.0 mm or more for structural walls |
| Holes | Print undersized by about 0.1–0.3 mm, then ream or drill to final size |
| Overhangs | About 45° from vertical without supports |
| Moving-fit clearance | About 0.3–0.5 mm between printed mating parts |
| Fasteners | Use heat-set or press-in brass inserts for repeated assembly; follow the insert manufacturer's hole and boss-wall guidance |
| Bolted joints | Add metal washers or compression sleeves to prevent creep and relaxation of preload |

**Post-processing.** Support removal, sanding, vapor smoothing (for example, ABS), annealing (PLA, PETG, and PA can gain heat resistance and strength but may shrink or warp), epoxy coating for sealing or wear, and machining of datum faces. Nylon should be dried before printing and stored dry, because moisture degrades print quality and changes final properties.

### SLS and MJF

**How it works.** A thin layer of polymer powder is spread over a heated bed. A laser (SLS) or a fusing agent plus an infrared lamp (MJF) fuses the cross-section. The surrounding unfused powder supports the part, so supports are unnecessary and many parts can be nested in a single build.

**Materials.** PA12 is the workhorse, offering good toughness, chemical resistance, and fatigue behavior. PA11 is more ductile and impact-resistant. Glass- or carbon-filled grades are stiffer. TPU powders produce flexible parts.

**Typical PA12 properties** (vendor-dependent, orientation-dependent):

- Tensile strength about 45–50 MPa.
- Elastic modulus about 1.5–1.8 GPa.
- Elongation at break about 15–25% in XY, lower in Z.
- Heat deflection temperature (HDT, the temperature at which a loaded bar deflects a set amount) about 150–180 °C at 0.45 MPa and about 80–100 °C at 1.8 MPa.
- Water absorption on the order of 0.5–1%.

**Why SLS and MJF suit end-effectors**

- Complex geometry without supports, including internal passages and assemblies printed in one piece.
- Nearly isotropic strength compared with FDM (MJF is generally reported as more uniform than laser SLS).
- Tough, wear-resistant parts that tolerate repeated snap-fits and living hinges.
- Good batch economics when many parts are nested in one build.

**Design rules** (confirm with your provider):

| Feature | Guideline |
| --- | --- |
| Minimum wall | About 0.7–1.0 mm; use 2 mm or more for structural parts |
| Minimum hole | About 1–1.5 mm; undersize slightly if a precision bore is needed, then ream |
| Powder escape holes | At least two holes, roughly 4 mm or larger, for any hollow cavity |
| Assembly clearance | About 0.5 mm for moving parts printed in place |
| Threads | Tapped threads can work for light-duty, low-cycle use; use inserts for repeated assembly |

**Limitations and cautions**

- **Porosity:** as-printed parts have a rough, slightly porous surface. Vacuum manifolds printed in SLS PA12 can leak or have permeation losses unless walls are thick and surfaces are sealed. Always leak-test.
- **Surface roughness:** typically Ra around 10–15 µm as-printed. Bead blasting, tumbling, dyeing, and vapor smoothing improve appearance and cleanability.
- **Powder aging:** reused powder degrades. Fresh-to-recycled blending (refresh rate) affects surface quality and mechanical consistency.
- **Moisture and dimensions:** nylon absorbs water, which changes stiffness and slightly changes dimensions.
- **Shrinkage:** powder-bed polymer parts shrink on cooling, and machine software applies compensation. Large, flat parts can still warp.

### SLA / DLP / LCD

**How it works.** A UV light source (laser, projector, or LCD mask) cures liquid photopolymer resin one layer at a time. Parts are washed in solvent (commonly isopropyl alcohol) and then post-cured with UV and sometimes heat to reach final properties.

**Resin families**

| Resin Type | Characteristics | Tooling Use |
| --- | --- | --- |
| Standard | Smooth, detailed, brittle | Visual prototypes, fit checks |
| Tough / ABS-like | Better impact resistance, moderate stiffness | Fixtures and fingers with light loads |
| Durable / PP-like | Higher elongation, good wear | Snap-fits, compliant features |
| High-temperature | HDT can exceed 200 °C at low load after post-cure (vendor claims, process-dependent) | Heat-exposed fixtures, mold inserts |
| Rigid filled (glass or ceramic) | High modulus (up to roughly 10 GPa, vendor-dependent), brittle | Stiff jigs and check fixtures |
| Elastomeric | Shore A hardness roughly 50A–80A | Soft pads, seals, grippy fingertips |
| ESD | Static-dissipative | Handling electronics |

**Strengths.** Excellent surface finish, fine features (sub-millimeter details), and tight dimensional accuracy for small parts. These make SLA ideal for masters and molds, small precision fingers, and detailed fixtures.

**Weaknesses.**

- Resin parts are often brittle and can crack suddenly under impact.
- Long-term creep, humidity, and UV exposure can degrade properties, so verify with your resin datasheet and test for your environment.
- Support marks and strong dependence on post-cure.
- Uncured resin is a skin sensitizer. Use gloves, ventilation, and proper waste handling.

**Soft-gripper mold workflow.** SLA is widely used to print molds and masters for cast silicone or urethane gripper components, such as soft pneumatic fingers.

1. Print the mold halves in a rigid or high-temperature resin.
2. Wash and fully post-cure, because residual uncured resin and photoinitiators can inhibit platinum-cure silicone and leave tacky surfaces. This is a commonly reported issue, so confirm with a test cast.
3. Optionally bake the mold or apply a barrier coating or release agent.
4. Cast, degas, and cure the elastomer, then demold.

**Design rules** (typical starting points):

| Feature | Guideline |
| --- | --- |
| Minimum wall | About 0.4–1.0 mm, depending on resin and part size |
| Hollow parts | At least two drain holes (roughly 3–4 mm or larger) to release uncured resin and avoid suction cupping |
| Orientation | Tilt parts so there are no large flat faces parallel to the build plate, which reduces peel forces and suction |
| Clearance for moving parts | About 0.3–0.5 mm |

### Metal AM

**Laser powder bed fusion (LPBF, also called SLM or DMLS).** A high-power laser selectively melts thin layers of metal powder in an inert atmosphere (argon or nitrogen). Parts are built on a metal plate with support structures that anchor the part and conduct heat.

**Materials and typical properties** (as-built or heat-treated values vary widely, so use the datasheet for your machine and parameter set):

| Material | Approx. Density | Approx. E | Typical Strength Range | Tooling Use |
| --- | --- | --- | --- | --- |
| AlSi10Mg | 2.67 g/cm³ | ~70 GPa | UTS about 350–470 MPa as-built; lower after stress relief | Lightweight fingers, manifolds, brackets |
| 316L stainless | ~7.99 g/cm³ | ~190 GPa | UTS about 550–650 MPa; high ductility | Corrosion-resistant and washdown tooling |
| 17-4PH | ~7.8 g/cm³ | ~190 GPa | UTS about 1000–1300 MPa depending on heat treatment | High-strength fingers and wear parts |
| Maraging steel (1.2709 / MS1) | ~8.1 g/cm³ | ~180 GPa | UTS about 1100 MPa as-built; about 1900–2000 MPa after aging | Mold inserts, high-load fingers |
| Ti-6Al-4V | 4.43 g/cm³ | ~110 GPa | UTS about 1000–1250 MPa | High-strength, corrosion-resistant lightweight parts |

**Key process characteristics**

- **Residual stress:** rapid melting and cooling lock in stress. Stress-relief heat treatment is typically done before the part is cut from the build plate, to prevent warping.
- **Support removal:** supports are removed by band saw, wire EDM, or machining.
- **Surface finish:** as-built roughness is commonly Ra around 6–15 µm on vertical and upward faces, and rougher on downward-facing surfaces.
- **Density and defects:** well-tuned builds reach above 99% density, but porosity or lack-of-fusion defects can remain. These matter for fatigue. Hot isostatic pressing (HIP) can close internal pores.

**Design rules for LPBF** (starting values; confirm with your machine or provider):

| Feature | Guideline |
| --- | --- |
| Self-supporting overhang | About 45° from the horizontal |
| Minimum wall | About 0.4–0.6 mm |
| Round holes | Small holes print well; use teardrop or diamond shapes for larger horizontal holes to avoid support |
| Powder removal | Provide escape holes and avoid trapped cavities; internal channels need enough diameter and gentle bends so powder can be cleared |
| Threads and sealing faces | Machine after printing |
| Datum and interface faces | Add machining stock and finish-machine |

**Other metal routes**

- **Binder jetting and bound metal deposition:** parts are printed from powder-binder or metal-polymer feedstock, then debound and sintered. They shrink roughly 15–20% linearly (vendor-dependent), which software compensates for. Sintered density and mechanical properties are generally below LPBF, but cost per part can be lower, especially for batches.
- **Directed energy deposition (DED) and wire-arc AM:** deposit metal onto a substrate for large features or repair. They are rough, usually need heavy machining, and are rarely used for end-effector parts.

**Sinter shrinkage compensation.** For a linear shrinkage fraction $\varepsilon$, the green part must be scaled by:

$$s = \frac{1}{1-\varepsilon}$$

For $\varepsilon = 0.16$, $s \approx 1.19$, so a 100 mm sintered dimension requires about 119 mm in the green state.

**Post-processing for metal**

1. Stress relief on the build plate.
2. Part removal from the plate (wire EDM or saw).
3. Support removal and machining of datum faces, bores, and threads.
4. Heat treatment (aging for maraging and 17-4PH, T6-type or direct aging for AlSi10Mg, solution and aging for titanium, as applicable).
5. HIP for fatigue-critical parts.
6. Surface finishing: shot or bead blasting, vibratory finishing, electropolishing, or machining.
7. Optional coatings, such as electroless nickel, or anodizing (note that the silicon in AlSi10Mg changes anodized appearance).

**Fatigue.** As-built surface roughness and subsurface defects reduce fatigue life. Machining or polishing critical surfaces, HIP, and avoiding sharp internal corners improve fatigue performance. Validate fatigue-critical parts by test.

### Stiffness-to-Mass Selection

Printed polymers have far lower modulus than metals, so material choice should be driven by the stiffness-per-mass requirement for the specific part geometry.

For a cantilever with tip load $F$, length $L$, rectangular section of width $b$ and depth $h$, the tip stiffness is:

$$k = \frac{3EI}{L^3} = \frac{E\,b\,h^3}{4L^3}$$

The mass is $m = \rho\,b\,h\,L$. If $b$ and $L$ are fixed and $h$ is free to meet a stiffness target $k$, then $h \propto E^{-1/3}$ and $m \propto \rho\,E^{-1/3}$. The stiffness-limited material index to maximize is therefore:

$$M = \frac{E^{1/3}}{\rho}$$

If both section dimensions scale together (geometrically similar sections), the index becomes $E^{1/2}/\rho$.

Using $E$ in GPa and $\rho$ in g/cm³:

| Material | E (GPa) | ρ (g/cm³) | $E^{1/3}/\rho$ |
| --- | --- | --- | --- |
| Aluminum (6061 or AlSi10Mg) | 70 | 2.70 | 1.53 |
| PA12 (SLS) | 1.7 | 1.01 | 1.18 |
| Ti-6Al-4V | 110 | 4.43 | 1.08 |
| 316L | 190 | 7.99 | 0.72 |

Because the section can grow deeper, polymer parts can compete on mass, but only if the larger envelope fits and creep and temperature are acceptable. Hollow, ribbed, or lattice sections, which AM can produce directly, improve this further.

**Example**

A parallel-gripper finger is modeled as a cantilever with $L = 80$ mm, width $b = 12$ mm, baseline depth $h_0 = 8$ mm, and a tip load $F = 20$ N (an assumed value, including a dynamic allowance).

For the baseline section:

$$I = \frac{b\,h_0^3}{12} = \frac{12\times 8^3}{12} = 512\ \text{mm}^4$$

Tip deflection for a given modulus $E$ in MPa:

$$\delta = \frac{F\,L^3}{3EI} = \frac{20\times 80^3}{3\times E\times 512} = \frac{6666.7}{E}\ \text{mm}$$

- Aluminum ($E = 70{,}000$ MPa): $\delta \approx 0.095$ mm.
- PA12 SLS ($E = 1{,}700$ MPa): $\delta \approx 3.92$ mm.

The bending stress is the same for both because the geometry and load are the same:

$$\sigma = \frac{M c}{I} = \frac{(20\times 80)(4)}{512} = 12.5\ \text{MPa}$$

This is low compared with aluminum yield but already a meaningful fraction of PA12's tensile strength once knockdown factors, creep, and fatigue are considered. To match the aluminum finger's stiffness with PA12, the depth must grow to $h = 8\,(70000/1700)^{1/3} \approx 27.6$ mm, roughly 3.5 times deeper.

**Output** (calculated by the script below)

| Material | Baseline deflection (mm) | Equal-stiffness depth (mm) | Mass (g) | Mass vs. aluminum |
| --- | --- | --- | --- | --- |
| Aluminum 6061 | 0.095 | 8.00 | 20.74 | 1.00 |
| AlSi10Mg (LPBF) | 0.095 | 8.00 | 20.51 | 0.99 |
| Ti-6Al-4V (LPBF) | 0.061 | 6.88 | 29.26 | 1.41 |
| 316L (LPBF) | 0.035 | 5.74 | 43.99 | 2.12 |
| PA12 (SLS) | 3.92 | 27.63 | 26.79 | 1.29 |

**Conclusion**

For a solid rectangular finger, PA12 is only about 29% heavier than aluminum at equal stiffness, but it needs a deep, bulky section. In practice, a printed polymer finger is best used when some compliance is acceptable, or reinforced with a metal spine, ribs, or a hollow section. When positional accuracy matters, use metal.

### Grip Force Sizing

For a friction grip lifting a part of mass $m$ with acceleration $a$, safety factor $SF$, friction coefficient $\mu$, and $n$ contacting fingers, the required normal force per finger is:

$$F = \frac{m\,(g + a)\,SF}{\mu\,n}$$

**Example**

For $m = 0.5$ kg, $a = 10$ m/s², $SF = 2$, $n = 2$:

- Bare printed finger on the part with $\mu = 0.3$: $F = \dfrac{0.5\times(9.81+10)\times 2}{0.3\times 2} \approx 33.0$ N.
- Elastomer pad with $\mu = 0.8$: $F = \dfrac{0.5\times(9.81+10)\times 2}{0.8\times 2} \approx 12.4$ N.

Both $\mu$ values are assumed for illustration. Measure real friction on the actual part surface. Grippy pads cut the required force by more than half, which also reduces load on the printed finger.

### Design Strategies for End-Effectors

**Fingers and jaws**

- Print the finger body and the contact geometry together, shaped to the part (conformal pockets, V-grooves, locating features).
- Use ribs, hollow sections, and I-shaped cross-sections to gain stiffness per mass, and add fillets at the root.
- Consider a metal spine (steel or aluminum bar) embedded or bolted to the printed finger when stiffness or accuracy is critical.
- Add replaceable fingertips so wear or damage affects a cheap printed part, not the whole finger.

**Vacuum manifolds and suction gripper bodies**

- Internal channels route vacuum without hoses, but print orientation and surface roughness affect flow and sealing.
- Use generous wall thickness for polymer manifolds, seal or vapor-smooth surfaces, and leak-test by pressure decay.
- Metal AM can produce sealed, high-strength manifolds with integrated ejector (Venturi) features. Design for powder removal and inspect internal channels.
- Rough internal surfaces raise pressure drop [Inference], so validate flow performance for demanding cycle times.

**Compliant mechanisms and soft fingers**

- Flexure hinges and fin-ray-style structures can be printed from TPU (FDM, SLS) or elastomer resin.
- Air-tightness of printed pneumatic actuators depends on wall thickness, orientation, and process. Test for leaks and fatigue.
- Cast silicone fingers from printed molds when printed elastomers do not meet durability or sealing requirements.

**Interfaces and fasteners**

- Mount printed tools to the robot through a machined metal adapter plate with dowel pins, so the printed part does not define the robot-to-tool location (ISO 9409-1 flange patterns).
- Use heat-set or press-in inserts in polymers, and tapped threads in metals after machining.
- Add compression sleeves or washers to maintain bolt preload in polymer joints, because polymers creep and relax.
- Avoid placing bolts near free edges. Printed parts crack more readily from stress concentrations.

**Collision protection**

- Printed breakaway features can protect the robot, but their strength scatters with orientation and process. Test a statistically meaningful sample, or use calibrated shear screws or a commercial breakaway coupling instead.

**Lightweighting**

- Reduce mass at the end of the tool first, since distal mass dominates the effect on robot inertia and payload margin.
- Use topology optimization and lattice structures (metal AM and SLS), with a minimum feature size above the process limits.
- Check the load chart: the robot's payload rating is reduced as the center of gravity moves away from the flange.

**Electrostatic and cleanliness requirements**

- Use ESD-safe filaments, resins, or powders when handling electronics. Dissipative materials typically fall in a surface-resistivity band defined by the applicable ESD standard, so verify against your standard.
- For food, pharmaceutical, or cleanroom use, rough or porous printed surfaces can trap contamination and shed particles. Use certified materials, sealing coatings, polished metal, and verify compliance with the relevant regulation for the specific material and process.

### Strength, Creep, Temperature, and Fatigue

**Creep and relaxation.** Polymers deform slowly under sustained load. A finger holding a part for hours may drift open, and a bolted joint may lose preload. Use creep (isochronous) data for the design life if available, and keep sustained stresses well below short-term strength.

**Temperature.** Compare material glass transition temperature ($T_g$) and HDT with the real operating temperature, including heat from nearby hot parts or processes such as molding take-out. PLA softens in a warm vehicle or cell. PETG, PC, PA-CF, PEI, or high-temperature resins extend the range.

**Moisture.** Nylon stiffness drops and dimensions change as it absorbs water. Resins and SLS parts also respond to humidity. Condition test specimens the same way the part will be used.

**Fatigue.** Robot end-effectors experience millions of cycles. For printed polymers, a conservative planning heuristic is to keep cyclic stress to a small fraction of static strength [Inference]. Validate by testing on the actual part, because orientation, surface condition, and process settings change fatigue life strongly. For metals, see the fatigue notes above.

**Anisotropy knockdown.** Derive allowable stress from the weakest orientation of the part's loaded region:

$$\sigma_{allow} = \frac{\sigma_{test,\,weakest\ orientation}}{SF}$$

where $SF$ accounts for scatter, creep, temperature, and load uncertainty.

### Accuracy, Tolerances, and Compensation

- Printed dimensions depend on shrinkage, thermal history, orientation, and machine calibration. Different builds can differ even on the same machine.
- Use **scale and offset compensation** derived from a test build, such as a witness cube or calibration part printed alongside production parts.
- Plan **machining stock** on critical faces and bores for metal, and ream or drill polymer holes after printing.
- Specify **datums** on machined or metal interface features, and make printed features secondary.
- Measure with calipers, CMM, or 3D scanning, and keep the inspection report with the tool's serial number.

### Economics and Lead Time

AM wins when setup cost dominates, the geometry is complex, or a part is needed quickly. A simple break-even model compares the fixed cost of a conventional route with the per-part cost premium of AM:

$$N_{BE} = \frac{S_{conv} - S_{AM}}{c_{AM} - c_{conv}}$$

where $S$ is setup or tooling cost and $c$ is unit cost.

**Example**

Assume (illustrative currency units, CU): CNC setup $S_{conv} = 300$ CU, CNC unit cost $c_{conv} = 40$ CU, AM setup $S_{AM} = 0$, AM unit cost $c_{AM} = 75$ CU.

$$N_{BE} = \frac{300 - 0}{75 - 40} \approx 8.6$$

Below roughly nine parts, AM is cheaper under these assumed costs. Above that, machining wins on cost, though AM may still win on lead time or capability. Real numbers depend on geometry, material, and shop rates. Part consolidation and eliminating assembly can shift the break-even point in favor of AM.

### Post-Processing and Surface Engineering

| Technique | Applies To | Effect | Notes |
| --- | --- | --- | --- |
| Bead, media, or shot blasting | SLS, MJF, metal | Uniform matte surface, removes loose powder | Slightly rounds fine features |
| Vapor smoothing | PA12 (SLS/MJF), ABS, TPU | Seals the surface, improves wipeability, reduces porosity | Can change dimensions by a few tenths of a millimeter |
| Dyeing | Nylon | Cosmetic color and some UV protection | Mask sensitive mating faces |
| Annealing | FDM PLA, PETG, PA | Can raise heat resistance and strength | May cause shrinkage or warping; test first |
| Sealing and impregnation | SLS, metal manifolds | Reduces leaks and permeation | Verify by leak test |
| Elastomer pads and coatings | All polymer and metal fingers | Raises friction, protects parts | Use cast, bonded, or sprayed urethane or silicone pads |
| Surface texture for grip | All | Knurls, pyramids, or ridges (about 0.5–1 mm pitch) printed or machined | Match the texture to part surface and damage tolerance |
| Machining | Metal and polymer | Datum faces, bores, threads | Plan machining stock |
| Heat treatment | Metal | Stress relief, aging, HIP | Follow the alloy's specification |
| Plating and coating | Metal (electroless nickel), polymer (specialty metallization) | Wear and corrosion protection | Check dimensional change and masking |
| Anodizing | AlSi10Mg | Hard surface | Silicon content affects appearance and finish quality |

### Safety

- **Metal powders:** fine aluminum and titanium powders are combustible and can form explosive dust clouds. Follow the machine manufacturer's procedures and applicable combustible-dust standards such as NFPA 484 and NFPA 652. Use inert-gas handling and appropriate PPE.
- **Polymer powders:** avoid inhalation. Use dust control and depowdering stations.
- **Resins:** uncured photopolymer is a skin sensitizer and irritant. Use nitrile gloves, ventilation, and proper disposal of washing solvent and waste.
- **FDM emissions:** heated filament, especially ABS and some high-temperature materials, can emit particles and volatile compounds. Ventilate or enclose the printer with filtration.
- **Robot safety:** a printed tool that fails can eject a workpiece or shed fragments. Include the tool in the risk assessment, and test with safe margins before production use.

### Quality and Qualification

- **Terminology and process qualification:** ISO/ASTM 52900 (terminology), ISO/ASTM 52920 (qualification principles for industrial AM), ISO/ASTM 52921 (coordinate systems and test orientations).
- **Metal property evaluation:** ASTM F3122 gives a guide for evaluating mechanical properties of metal AM materials.
- **Mechanical testing of polymers:** tensile coupons (ISO 527 or ASTM D638), printed in the same orientation and build as the part.
- **Traceability:** record the printer, material lot, powder or resin batch, parameters, orientation, build ID, and post-processing steps.
- **Inspection:** dimensional check of datums and bores, visual check of surfaces, leak test of manifolds, and CT scan or sectioning of critical metal parts where justified.
- **Acceptance test:** mount the tool on the robot, run the production program at speed, and check deflection, grip retention, vibration, and any payload alarms.

### Practical Code: Equal-Stiffness Comparison

```python
B, H0, L, F = 12.0, 8.0, 80.0, 20.0  # width, base depth, length [mm]; tip load [N]
E_REF = 70_000.0                     # aluminum reference modulus [MPa]

# name: (E [MPa], density [g/cm^3]) -- illustrative handbook values
MATERIALS = {
    "Aluminum 6061 (machined)": (70_000.0, 2.70),
    "AlSi10Mg (LPBF)": (70_000.0, 2.67),
    "Ti-6Al-4V (LPBF)": (110_000.0, 4.43),
    "316L (LPBF)": (190_000.0, 7.99),
    "PA12 (SLS)": (1_700.0, 1.01),
}


def inertia(b: float, h: float) -> float:
    """Second moment of area of a solid rectangle [mm^4]."""
    return b * h**3 / 12.0


def tip_deflection(f: float, length: float, e: float, i: float) -> float:
    """Cantilever tip deflection [mm]."""
    return f * length**3 / (3.0 * e * i)


def equal_stiffness_depth(h_ref: float, e_ref: float, e: float) -> float:
    """Depth giving the same tip stiffness as the reference at fixed width."""
    return h_ref * (e_ref / e) ** (1.0 / 3.0)


def mass_g(b: float, h: float, length: float, rho: float) -> float:
    return b * h * length / 1000.0 * rho  # mm^3 -> cm^3, times g/cm^3


if __name__ == "__main__":
    i0 = inertia(B, H0)
    m_ref = mass_g(B, H0, L, MATERIALS["Aluminum 6061 (machined)"][1])
    print(f"{'Material':26s} {'delta0 [mm]':>11s} {'h_eq [mm]':>10s} {'mass [g]':>9s} {'vs Al':>6s}")
    for name, (e, rho) in MATERIALS.items():
        d0 = tip_deflection(F, L, e, i0)
        h_eq = equal_stiffness_depth(H0, E_REF, e)
        m = mass_g(B, h_eq, L, rho)
        print(f"{name:26s} {d0:11.4f} {h_eq:10.2f} {m:9.2f} {m / m_ref:6.2f}")
```

**Output**

```text
Material                   delta0 [mm]  h_eq [mm]  mass [g]  vs Al
Aluminum 6061 (machined)        0.0952       8.00     20.74   1.00
AlSi10Mg (LPBF)                 0.0952       8.00     20.51   0.99
Ti-6Al-4V (LPBF)                0.0606       6.88     29.26   1.41
316L (LPBF)                     0.0351       5.74     43.99   2.12
PA12 (SLS)                      3.9216      27.63     26.79   1.29
```

The model assumes a solid rectangular cantilever with Euler-Bernoulli bending and ignores shear deformation, stress concentrations, creep, and anisotropy. Treat it as a first-pass screening tool and verify with FEA or testing.

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img">
<title>Print Orientation and Load Path (svg_diagram)</title>
<rect width="640" height="320" fill="#f8f9fa" stroke="#999999" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Print Orientation and Load Path (svg_diagram)</text>
<line x1="320" y1="40" x2="320" y2="300" stroke="#999999" stroke-dasharray="5,4" />

<text x="160" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#1a1a1a`">Printed flat</text>

<rect x="40" y="110" width="20" height="70" fill="`#cccccc`" stroke="`#555555`" />

<rect x="60" y="130" width="200" height="36" fill="`#dfe6ee`" stroke="`#1f3a5f`" />

<line x1="60" y1="139" x2="260" y2="139" stroke="`#7b8da6`" />

<line x1="60" y1="148" x2="260" y2="148" stroke="`#7b8da6`" />

<line x1="60" y1="157" x2="260" y2="157" stroke="`#7b8da6`" />

<line x1="250" y1="80" x2="250" y2="128" stroke="`#b03a2e`" stroke-width="2" marker-end="url(#arrowhead)" />

<text x="262" y="95" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Tip load</text>

<text x="60" y="205" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Tension runs along layers: stronger</text>

<text x="60" y="222" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Layer interfaces carry mainly shear</text>

<line x1="300" y1="270" x2="300" y2="225" stroke="`#b03a2e`" stroke-width="2" marker-end="url(#arrowhead)" />

<text x="292" y="250" text-anchor="end" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Z (build)</text>

<text x="480" y="48" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#1a1a1a`">Printed upright</text>

<rect x="410" y="250" width="100" height="18" fill="`#cccccc`" stroke="`#555555`" />

<rect x="440" y="60" width="40" height="190" fill="`#dfe6ee`" stroke="`#1f3a5f`" />

<line x1="440" y1="80" x2="480" y2="80" stroke="`#7b8da6`" />

<line x1="440" y1="100" x2="480" y2="100" stroke="`#7b8da6`" />

<line x1="440" y1="120" x2="480" y2="120" stroke="`#7b8da6`" />

<line x1="440" y1="140" x2="480" y2="140" stroke="`#7b8da6`" />

<line x1="440" y1="160" x2="480" y2="160" stroke="`#7b8da6`" />

<line x1="440" y1="180" x2="480" y2="180" stroke="`#7b8da6`" />

<line x1="440" y1="200" x2="480" y2="200" stroke="`#7b8da6`" />

<line x1="440" y1="220" x2="480" y2="220" stroke="`#7b8da6`" />

<line x1="440" y1="240" x2="480" y2="240" stroke="`#7b8da6`" />

<line x1="395" y1="75" x2="438" y2="75" stroke="`#b03a2e`" stroke-width="2" marker-end="url(#arrowhead)" />

<text x="335" y="70" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Tip load</text>

<text x="500" y="130" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Tension across</text>

<text x="500" y="146" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">layers: weaker</text>

<line x1="600" y1="270" x2="600" y2="225" stroke="`#b03a2e`" stroke-width="2" marker-end="url(#arrowhead)" />

<text x="592" y="250" text-anchor="end" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Z (build)</text>

<text x="320" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Thin lines mark layer interfaces; red arrows show the applied tip load</text>

</svg>

### Process Selection Workflow

```mermaid
flowchart TD
    A["Define loads, temperature, accuracy, environment, quantity"] --> B{"Is metal-level stiffness, strength, or fatigue life critical?"}
    B -->|Yes| C{"Are internal channels, lattices, or consolidation needed?"}
    C -->|Yes| D["Metal LPBF, then machine datums and threads"]
    C -->|No| E["Machine from billet or weld a frame"]
    B -->|No| F{"Need smooth fine features or molds and masters?"}
    F -->|Yes| G["SLA, DLP, or LCD resin"]
    F -->|No| H{"Need tough, near-isotropic parts, complex geometry, or batches?"}
    H -->|Yes| I["SLS or MJF in PA12 or PA11"]
    H -->|No| J["FDM or FFF in PETG, PA, PA-CF, or TPU"]
    D --> K["Post-process, inspect, and test on the robot"]
    E --> K
    G --> K
    I --> K
    J --> K
```

### Common Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Finger snaps along a layer line after few cycles | Tensile load across layer interfaces (Z-oriented) | Reorient the part, add fillets, switch to SLS PA12, or add a metal spine |
| Finger slowly opens under a steady grip | Polymer creep, especially at elevated temperature | Deepen the section, choose a higher-$T_g$ material, reduce sustained stress, add a metal insert |
| Printed hole too small for a dowel or bolt | Holes print undersized | Design oversize and ream or drill to final size |
| Long frame warps (ABS, nylon) | Thermal contraction without a heated chamber | Enclose the printer, use brims, split the part, or change material |
| Cast silicone surface stays tacky on an SLA mold | Cure inhibition from residual resin | Extend wash and post-cure, bake the mold, apply a barrier coating, and test-cast first |
| SLS vacuum manifold leaks | Porosity or thin walls | Thicken walls, vapor-smooth or seal, consider MJF, and leak-test |
| Metal part warps or cracks during removal from the plate | Residual stress | Stress-relieve before cutting, adjust orientation and supports |
| Threads strip in a printed boss | Direct threads in polymer under cyclic load | Use heat-set or press-in inserts and add boss wall thickness |
| Dimensions drift between builds | Powder aging, calibration, thermal history | Print witness cubes, update scale factors, control powder refresh |
| Resin part becomes brittle over months | UV, moisture, or over-curing | Change resin, coat, reduce exposure, and retest |
| Metal channel is rough or partially blocked | Trapped powder or rough as-built surface | Design for powder escape, flush, and finish channels as needed |

### Design Checklist

- Load path, orientation, and weakest-direction allowable stress defined.
- Operating temperature, humidity, chemicals, and ESD or cleanliness needs checked against the material.
- Stiffness and tip deflection verified (or a metal spine or insert added).
- Creep and preload loss addressed for sustained-load and bolted joints.
- Precision interfaces (tool-changer face, dowel bores, flange pattern) on machined metal.
- Machining stock and datum scheme defined for metal parts.
- Powder or resin escape holes included.
- Vacuum features leak-tested, and surfaces sealed where required.
- Friction pads or texture specified and grip force verified on the real part.
- Test coupons and witness parts printed in the same build, with inspection and traceability records kept.
- Safety review completed for printing, post-processing, and robot operation.

**Conclusion**

FDM, SLS, SLA, and metal AM each fill a different niche for end-effectors. FDM offers low cost and reinforced options, SLS offers tough near-isotropic nylon parts, SLA offers fine detail and mold masters, and metal AM offers high stiffness, strength, and integrated channels. Successful designs respect anisotropy, creep, and temperature limits, keep precision interfaces in metal or machined, and validate on the robot.

**Related Topics**

- Material extrusion process tuning and fiber-reinforced printing
- Design for additive manufacturing (DfAM) and topology optimization
- Lattice structures and lightweighting for end-effectors
- Soft robotics: molding, casting, and printed elastomer actuators
- Vacuum gripper manifold design and leak testing
- Heat treatment, HIP, and surface finishing of metal AM parts
- Hybrid manufacturing: printed bodies with machined interfaces
- Friction pads, grip surface engineering, and wear coatings
- Finite element analysis and test validation of printed tooling
- GD&T and inspection of additively manufactured parts