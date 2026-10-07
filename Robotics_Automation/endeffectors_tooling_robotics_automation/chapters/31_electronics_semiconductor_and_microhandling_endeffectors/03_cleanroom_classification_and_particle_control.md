## Cleanroom Classification and Particle Control


### Purpose and Scope

Cleanroom classification defines how much airborne particulate contamination a controlled space may contain. Particle control is the set of design, material, motion, airflow, cleaning, and monitoring practices that keep a process within that limit. For robotic end-effectors and tooling, both matter because the tool is usually the particle source closest to the product.

Grippers, vacuum nozzles, wafer blades, tool changers, cable carriers, and actuator joints generate particles through wear, friction, impact, lubricant migration, and pneumatic exhaust. In a wafer fab, a camera-module line, a hard-disk assembly cell, a medical-device cleanroom, or an aseptic filling isolator, a single particle landing on an active area can cause a defect.

This topic covers:

- The ISO 14644-1 classification system and related classification schemes
- Cleanroom airflow and filtration fundamentals
- Particle physics relevant to handling equipment
- Particle emission mechanisms of end-effectors and how to design them out
- Qualification methods, cleaning, introduction procedures, and monitoring
- Worked calculations, code, and a procurement specification template

Static-charge control is a separate discipline. In this context it matters only because charged surfaces attract particles. ESD-safe tooling (end-effectors engineered to prevent charge generation and provide controlled dissipation) is therefore a companion requirement rather than an optional extra.

### Cleanroom Fundamentals

#### What a Cleanroom Controls

| Domain | Controlled quantity | Relevance to end-effectors |
| --- | --- | --- |
| Airborne particles | Concentration by size (particles/m³) | Emission from tool wear and motion |
| Surface particles | Particles per unit area | Deposition on devices, nests, and tool surfaces |
| Airborne molecular contamination (AMC) | Acids, bases, condensables, dopants, metals | Outgassing from elastomers, lubricants, adhesives |
| Temperature and humidity | Setpoint and tolerance | Dimensional stability, charge generation, material behavior |
| Pressure cascade | Differential pressure between zones | Keeps contamination flowing from clean to less clean areas |
| Vibration and noise | Amplitude and spectrum | Affects precision handling and lithography |
| Electrostatic conditions | Surface voltage, ionization | Particle attraction and device damage |

#### Airflow Regimes

| Regime | Description | Typical use | Notes |
| --- | --- | --- | --- |
| Unidirectional (laminar) | Parallel, uniform-velocity flow, typically vertical downward through a HEPA/ULPA ceiling | ISO 5 and cleaner zones | Particles are swept away from the product. Flow velocity is commonly in the range of about 0.2–0.5 m/s depending on specification |
| Non-unidirectional (turbulent/mixed) | Filtered air supplied through diffusers, cleanliness achieved by dilution | ISO 6–9 rooms | Cleanliness depends on air change rate and source strength |
| Mixed | Unidirectional zones inside a non-unidirectional room | ISO 4–5 work zones in an ISO 7 room | Common for tool bays and assembly cells |
| Separative device / mini-environment | Enclosure that isolates the process (isolator, EFEM, SMIF pod, FOUP, glovebox) | Wafer transfer, aseptic processing | Defined in the ISO 14644-7 context |

Indicative air-change-rate ranges for non-unidirectional rooms are often quoted as roughly 5–48 ACH for ISO 8, 60–90 ACH for ISO 7, and 150–240 ACH for ISO 6. [Inference] These are rules of thumb. Actual design values come from source-strength calculations and are confirmed by testing.

#### Filtration

| Filter class | Standard | Minimum efficiency at the most penetrating particle size (MPPS) | Typical use |
| --- | --- | --- | --- |
| H13 | EN 1822 / ISO 29463 | ≥ 99.95 % (integral) | Pharma, general cleanrooms |
| H14 | EN 1822 / ISO 29463 | ≥ 99.995 % (integral) | ISO 5 ceilings, isolators |
| U15 | EN 1822 / ISO 29463 | ≥ 99.9995 % | Semiconductor, ISO 3–4 |
| U16 / U17 | EN 1822 / ISO 29463 | ≥ 99.99995 % / ≥ 99.999995 % | Ultra-critical zones |

The MPPS of a fibrous filter is typically around 0.1–0.3 µm, where diffusion capture (dominant for smaller particles) and interception/impaction capture (dominant for larger particles) are both weakest. Filter penetration is $P = 1 - \eta$, so a U15 filter passes at most about $5\times10^{-6}$ of MPPS particles. Edition numbers and class definitions are version-dependent, so confirm against the current standard.

### Classification Standards

#### ISO 14644-1 Airborne Particle Classes

ISO 14644-1 classifies cleanliness by the maximum permitted concentration of particles at or above a considered size. The class limit for ISO class $N$ and considered particle size $D$ (in µm) is:

$$C_n = 10^{N} \times \left(\frac{0.1}{D}\right)^{2.08}$$

where $C_n$ is the maximum permitted concentration in particles per m³ for particles equal to or larger than $D$. The class number $N$ ranges from 1 to 9. Intermediate classes are permitted with a smallest increment of 0.1 (for example, ISO Class 5.5). Published table values are rounded to no more than three significant figures.

**Maximum concentration limits (particles/m³), ISO 14644-1:2015 basis**

| ISO class | ≥0.1 µm | ≥0.2 µm | ≥0.3 µm | ≥0.5 µm | ≥1 µm | ≥5 µm |
| --- | --- | --- | --- | --- | --- | --- |
| ISO 1 | 10 | 2 | n/a | n/a | n/a | n/a |
| ISO 2 | 100 | 24 | 10 | 4 | n/a | n/a |
| ISO 3 | 1,000 | 237 | 102 | 35 | 8 | n/a |
| ISO 4 | 10,000 | 2,370 | 1,020 | 352 | 83 | n/a |
| ISO 5 | 100,000 | 23,700 | 10,200 | 3,520 | 832 | see note |
| ISO 6 | 1,000,000 | 237,000 | 102,000 | 35,200 | 8,320 | 293 |
| ISO 7 | n/a | n/a | n/a | 352,000 | 83,200 | 2,930 |
| ISO 8 | n/a | n/a | n/a | 3,520,000 | 832,000 | 29,300 |
| ISO 9 | n/a | n/a | n/a | 35,200,000 | 8,320,000 | 293,000 |

*Note:* For ISO 5 and cleaner classes, the 2015 edition restricts use of the ≥5 µm size because of sampling losses and the statistical limits of very low counts. Macroparticles are instead handled with the **M descriptor**. Verify exact table entries and applicability in the current edition. The "n/a" cells indicate sizes not specified for that class.

The following SVG shows how the permitted concentration at ≥0.5 µm rises by a factor of 10 for each ISO class step.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="800" height="430" role="img" aria-label="ISO class limits at 0.5 micrometer on a logarithmic scale">
<title>ISO 14644-1 Class Limits at 0.5 µm, Log Scale (svg_diagram)</title>
<rect width="800" height="430" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">ISO 14644-1 Class Limits at ≥0.5 µm, Log Scale (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="220" y1="55" x2="220" y2="372" />
<line x1="290" y1="55" x2="290" y2="372" />
<line x1="360" y1="55" x2="360" y2="372" />
<line x1="430" y1="55" x2="430" y2="372" />
<line x1="500" y1="55" x2="500" y2="372" />
<line x1="570" y1="55" x2="570" y2="372" />
<line x1="640" y1="55" x2="640" y2="372" />
</g>
<line x1="150" y1="55" x2="150" y2="372" stroke="#333333" stroke-width="2" />
<line x1="150" y1="372" x2="720" y2="372" stroke="#333333" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<text x="140" y="89" text-anchor="end">ISO 3</text>
<text x="140" y="133" text-anchor="end">ISO 4</text>
<text x="140" y="177" text-anchor="end">ISO 5</text>
<text x="140" y="221" text-anchor="end">ISO 6</text>
<text x="140" y="265" text-anchor="end">ISO 7</text>
<text x="140" y="309" text-anchor="end">ISO 8</text>
<text x="140" y="353" text-anchor="end">ISO 9</text>
</g>
<rect x="150" y="70" width="108" height="28" fill="#bfdbfe" stroke="#1e3a8a" />
<rect x="150" y="114" width="178" height="28" fill="#93c5fd" stroke="#1e3a8a" />
<rect x="150" y="158" width="248" height="28" fill="#60a5fa" stroke="#1e3a8a" />
<rect x="150" y="202" width="318" height="28" fill="#3b82f6" stroke="#1e3a8a" />
<rect x="150" y="246" width="388" height="28" fill="#2563eb" stroke="#1e3a8a" />
<rect x="150" y="290" width="458" height="28" fill="#1d4ed8" stroke="#1e3a8a" />
<rect x="150" y="334" width="528" height="28" fill="#1e3a8a" stroke="#1e3a8a" />
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<text x="266" y="89">35</text>
<text x="336" y="133">352</text>
<text x="406" y="177">3,520</text>
<text x="476" y="221">35,200</text>
<text x="546" y="265">352,000</text>
<text x="616" y="309">3,520,000</text>
<text x="686" y="353" fill="#111111">35,200,000</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="150" y="390">1</text>
<text x="220" y="390">10</text>
<text x="290" y="390">10²</text>
<text x="360" y="390">10³</text>
<text x="430" y="390">10⁴</text>
<text x="500" y="390">10⁵</text>
<text x="570" y="390">10⁶</text>
<text x="640" y="390">10⁷</text>
</g>
<text x="435" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Maximum particles/m³ at ≥0.5 µm (logarithmic scale)</text>
</svg>

#### Class Designation

A complete ISO 14644-1 classification statement includes more than the class number:

1. The ISO class number (for example, ISO Class 5)
2. The **occupancy state**
3. The considered particle size or sizes (for example, ≥0.1 µm and ≥0.5 µm)
4. Descriptors for non-tabulated populations where applicable: **U** for ultrafine particles (<0.1 µm) and **M** for macroparticles (>5 µm)

| Occupancy state | Definition |
| --- | --- |
| As-built | Installation complete, all services connected, no equipment or personnel |
| At-rest | Equipment installed and operating (or available to operate) as agreed, no personnel |
| Operational | Installation functioning in the specified manner, with the agreed number of personnel and equipment running |

A cleanroom may meet ISO 5 at-rest and only ISO 7 operational. For tooling, **operational** classification is the one that includes the robot's own emissions, so tool qualification should be evaluated under production motion profiles.

#### Legacy and Sector-Specific Systems

| System | Status and structure | Approximate ISO equivalence |
| --- | --- | --- |
| US Federal Standard 209E | Cancelled in 2001 but still referenced in older specifications and tool manuals. Classes named by count of ≥0.5 µm particles per cubic foot | Class 1 ≈ ISO 3, Class 10 ≈ ISO 4, Class 100 ≈ ISO 5, Class 1,000 ≈ ISO 6, Class 10,000 ≈ ISO 7, Class 100,000 ≈ ISO 8 |
| EU GMP Annex 1 (sterile manufacturing) | Grades A–D with at-rest and in-operation limits and additional microbial limits | Grade A ≈ ISO 5 (operational); Grade B ≈ ISO 5 at-rest / ISO 7 operational; Grade C ≈ ISO 7 at-rest / ISO 8 operational; Grade D ≈ ISO 8 at-rest |
| JIS B 9920 | Japanese cleanroom standard aligned with ISO 14644-1 | Aligned |
| VDI 2083 series | German cleanroom technology guidelines, including part 9.1 on compatibility of materials and surfaces with required cleanliness | Used for material and equipment suitability |

Legacy equivalences are approximate and may not be exact at every particle size. Confirm any contractual class definition against its originating document.

#### Related ISO 14644 Parts and Standards

| Document | Subject | Relevance to tooling |
| --- | --- | --- |
| ISO 14644-1 | Classification of air cleanliness by particle concentration | Defines classes |
| ISO 14644-2 | Monitoring to provide evidence of cleanroom performance | Ongoing monitoring plans |
| ISO 14644-3 | Test methods | Recovery, airflow visualization, leak tests |
| ISO 14644-4 | Design, construction, start-up | Room design |
| ISO 14644-5 | Operations | Gowning, cleaning, entry |
| ISO 14644-7 | Separative devices | Isolators and mini-environments |
| ISO 14644-8 | Classification of air cleanliness by chemical concentration (ACC) | AMC classes |
| ISO 14644-9 | Classification of surface cleanliness by particle concentration | Tool and product surface classes |
| ISO 14644-10 | Classification of surface cleanliness by chemical concentration | Surface chemistry |
| ISO 14644-12 | Monitoring air cleanliness by nanoscale particle concentration | Ultrafine particles |
| ISO 14644-13 | Cleaning of surfaces to achieve defined levels of cleanliness | Cleaning of tools |
| ISO 14644-14 | Assessment of suitability of equipment by airborne particle concentration | Equipment emission assessment |
| ISO 14644-17 | Particle deposition rate applications | Deposition on surfaces |
| ISO 14644-18 | Assessment of suitability of consumables | Wipes, gloves, bags |
| ISO 21501-4 | Light-scattering airborne particle counters for clean spaces | Counter calibration |
| ISO 8573-1 | Compressed air purity classes | Pneumatic supply to grippers |
| IEST-STD-CC1246 | Product cleanliness levels | Surface and liquid-extraction particle levels |
| SEMI E47.1 / E15.1 | FOUP and load port mechanical interfaces | Wafer transfer hardware |

Part numbers, titles, and editions change over time. Verify against the current catalog before citing them in a specification.

### Classification and Monitoring Procedure

#### Sampling Fundamentals

**Minimum single-sample volume.** To get a statistically meaningful count at the class limit, the volume per sample location at the largest considered particle size is:

$$V_s = \frac{20}{C_{n,m}} \times 1000\ \text{L}$$

where $C_{n,m}$ is the class limit (particles/m³) for the largest considered particle size, and 20 is the number of particles that would be counted if the concentration were at the class limit. The minimum single sample volume is 2 L, and the minimum sample time is 1 minute.

**Number of sampling locations.** The 2015 edition of ISO 14644-1 uses a tabulated value based on cleanroom area. The earlier 1999 edition used the approximation $N_L = \sqrt{A}$ with $A$ in m². [Inference] The square-root form remains a useful estimate when planning, but use the table in the current standard for classification.

**Statistics.** When between 2 and 9 locations are required, the standard calls for a 95 % upper confidence limit on the mean of the location averages to be at or below the class limit. All individual location averages must also meet the limit.

**Sampling practice relevant to robotic cells:**

- Use a particle counter calibrated according to ISO 21501-4. Typical lower detection limits are 0.1–0.5 µm for optical counters. Condensation particle counters extend to ultrafine sizes.
- Use isokinetic sampling probes in unidirectional flow, with the probe inlet facing the flow.
- Keep sample tubing short and smooth (on the order of 1 m or less where large particles matter), with gentle bends and conductive or dissipative tubing, to limit particle losses and charge effects.
- Sample at the **critical location**, such as the pick/place point, in addition to the room-level grid. Room-level compliance does not prove that the process zone is clean.
- For robotic cells, sample while the robot runs its production motion profile.

#### Additional Tests

| Test | Purpose |
| --- | --- |
| Airflow velocity and uniformity | Confirms unidirectional flow is within specification |
| Airflow visualization (smoke) | Shows wake turbulence and flow disruption around the robot and end-effector |
| HEPA/ULPA filter integrity (leak scan) | Detects leaks in filters, frames, and seals |
| Pressure differential | Verifies the pressure cascade |
| Recovery test | Measures time for the room to return to its class after a particle challenge |
| Containment leak test | Applies to separative devices |

### Particle Physics for Tooling

#### Particle Sizes and Why They Matter

Typical contamination particles span from nanometers to hundreds of micrometers. For reference, a human hair is about 50–100 µm in diameter. Killer-defect size in semiconductors scales with feature size, and for advanced nodes sub-50 nm particles may matter on critical surfaces. Larger particles (≥5 µm) from tool wear matter for optics, MEMS, and sealing surfaces.

#### Settling and Airflow Dominance

For a small spherical particle in still air, Stokes' law gives the terminal settling velocity:

$$v_s = \frac{\rho_p\, g\, d^{2}\, C_c}{18\, \mu}$$

where $\rho_p$ is particle density, $g$ gravitational acceleration, $d$ diameter, $\mu$ air dynamic viscosity (about $1.81\times10^{-5}$ Pa·s at room temperature), and $C_c$ the Cunningham slip correction (close to 1 for particles above a few micrometers).

Because $v_s \propto d^2$, small particles essentially follow the airflow, which is why airflow design controls the transport of sub-micrometer contamination. Larger particles settle and deposit on upward-facing surfaces.

#### Deposition Mechanisms

| Mechanism | Dominant size range | Tooling relevance |
| --- | --- | --- |
| Gravitational settling | Large (several µm and up) | Particles falling onto horizontal surfaces and devices below moving parts |
| Inertial impaction | Large and fast-moving | Particles hitting edges and leading faces of end-effector features |
| Interception | Intermediate | Particles passing close to a surface or fiber |
| Brownian diffusion | Very small (<0.1 µm) | Deposition on surfaces in low-velocity boundary layers |
| Electrostatic attraction | All charged particles | Charged surfaces collect particles at higher rates |
| Thermophoresis | Sub-micrometer | Particles migrate from hot toward cold surfaces |

Electrostatic attraction is the link between particle control and ESD control. A charged insulator or a surface at a different potential from a charged particle can pull particles from the airflow onto the surface. Controlled grounding and ionization therefore reduce particle deposition as well as electrostatic discharge risk.

### Particle Sources in Robotic Cells

```mermaid
flowchart LR
    S["Sources: joints, belts, cables, pads, people, pneumatics"] --> G["Generation and release"]
    G --> T["Transport: airflow, wake turbulence, handling motion"]
    T --> D["Deposition: settling, impaction, diffusion, electrostatic attraction"]
    D --> P["Product impact: defects, yield loss, reliability"]
    C1["Source control: sealing, materials, low wear"] -.-> G
    C2["Removal: local exhaust, HEPA and ULPA, unidirectional flow"] -.-> T
    C3["Surface control: ionization, grounding, cleaning"] -.-> D
```

| Source | Mechanism | Typical particle character | Mitigation |
| --- | --- | --- | --- |
| Joint bearings and gears | Rolling and sliding wear, lubricant migration | Metal debris, grease droplets | Sealed bearings, labyrinth seals, joint-cavity suction, low-vapor-pressure grease |
| Harmonic and cycloidal gearing | Tooth contact wear | Metal and lubricant | Enclosure, internal exhaust, sealed lubricant |
| Belts and pulleys | Flexing and friction | Rubber and polymer fragments | Steel belts or direct drive, enclosure |
| Linear guides | Ball recirculation, rail wear | Metal, grease | Shielded guides, ribbon seals, vacuum extraction ports |
| Cable carriers and cables | Flexing, jacket abrasion | Polymer dust | Cleanroom-rated continuous-flex cable, enclosed carriers, internal routing |
| Tool changers | Locking balls, pistons, and jaws sliding | Metal and coating debris | Shielded design, local exhaust, limited use over open product |
| Gripper fingers and pads | Abrasive contact with parts | Pad material, device material | Hard, wear-resistant contact materials, small contact area, soft landing |
| Vacuum cups and nozzles | Elastomer wear, seal drag | Polymer particles, silicone transfer | Wear-resistant grade, correct hardness, replacement schedule |
| Pneumatic exhaust | Compressed air expansion | Oil mist, water, particles, valve wear debris | Filtered supply, ducted or vacuum-collected exhaust |
| Vacuum ejectors | High-velocity jet | Entrained particles | Filtered supply and exhaust, exhaust routed away from the process zone |
| Coatings and paint | Flaking, chipping | Large flakes | Avoid paint, use bonded metal finishes or plated surfaces |
| Fasteners and threads | Thread friction on assembly and service | Metal fines | Captive or sealed fasteners, vented screws for blind holes |
| Operators and garments | Skin, fibers, droplets | Skin flakes, fibers | Garments, gloves, procedures, minimal manual intervention |
| Packaging and consumables | Shedding of paper, cardboard, wipes | Fibers | Cleanroom-grade consumables per ISO 14644-18 guidance |

Emission depends strongly on speed, acceleration, load, duty cycle, and component age. [Inference] Emission rates generally rise with acceleration and wear, so a tool qualified at slow commissioning speeds can exceed its budget at production speed. Always qualify at the production motion profile.

### Design Rules for Cleanroom-Compatible End-Effectors

#### Source Reduction

1. **Minimize rubbing contact.** Use rolling or flexure mechanisms in place of sliding where possible. Hold parts with normal force rather than dragging them.
2. **Use soft landing and slow separation.** Lower impact velocity reduces fretting and fracture at the contact patch.
3. **Choose wear-resistant contact materials** that do not crumble (see the material table).
4. **Remove sharp edges and hard-edged chips.** Rounded edges reduce chipping of ceramics and shedding of coatings.
5. **Avoid porous, fibrous, or friable materials** such as paper, cotton, untreated wood, graphite, and standard paints.
6. **Reduce moving parts in the clean zone.** Mount motors, gear trains, belts, and pneumatic valves outside the critical airflow path or below the work plane.

#### Material Selection

| Material | Typical role | Cleanroom considerations |
| --- | --- | --- |
| Electropolished 316L stainless steel | Fingers, frames, fasteners | Low shedding, cleanable. Passivate after fabrication |
| Anodized aluminum (sealed) | Structural parts, brackets | Lightweight. Hard-coat anodize can micro-crack at edges and is electrically insulating, so provide masked bonding lands when ESD control is needed |
| Electroless nickel plating | Wear and corrosion protection | Check adhesion. Confirm that metal contamination limits allow nickel and phosphorus |
| PEEK (unfilled or ESD grade) | Contact pads, nozzle tips | Low outgassing and good wear resistance. Carbon-filled grades can shed carbon dust under abrasion |
| Polyimide (for example, Vespel-type) | High-temperature pads | Very low outgassing, good thermal stability. Can be brittle at edges |
| PTFE | Low-friction bushings | Soft and creeps. Fibrils and particles can be shed under sliding load, so avoid in wear zones |
| PFA / PVDF | Fluid and gas wetted parts | Chemically resistant, relatively clean |
| Alumina, SiC, quartz | Wafer blades, nozzles | Hard and low shedding but brittle. Polish and radius edges to avoid chipping. SiC is semi-conductive, and alumina is insulative |
| Silicone elastomer | Vacuum cups | Good compliance and sealing, but siloxane transfer or outgassing can contaminate lithography, optics, and bonding surfaces |
| Fluoroelastomer (FKM) / perfluoroelastomer (FFKM) | Seals, some cups | Low outgassing, chemical resistance. FFKM is costly |
| Polyurethane | Wear-resistant cups and pads | Good abrasion resistance. Select a grade that does not outgas plasticizers |
| Paper, cardboard, cotton, wood, graphite | Not recommended | Shed fibers or dust |

Material suitability depends on the process step, contamination sensitivity, and temperature. Treat the table as a starting list, not an approval.

#### Surface and Geometry Design

- Use smooth, non-porous surfaces. Electropolished stainless steel with a low roughness average (often specified at or below about 0.4 µm Ra) resists particle adhesion and cleans well. [Inference] Exact roughness targets vary by application.
- Eliminate crevices, blind pockets, and sharp internal corners that trap particles and cleaning residue. Provide radiused internal corners.
- Use continuous welds with smooth finishes in place of spot welds or open seams.
- Slope horizontal surfaces or perforate them where airflow must pass through. Avoid flat ledges that collect particles above the product.
- Avoid placing large flat or bluff surfaces directly in a unidirectional airstream. They create wake turbulence that can bring particles back toward the product.

#### Lubrication

- Use low-vapor-pressure lubricants. Perfluoropolyether (PFPE) greases and oils are common in semiconductor equipment because of their low volatility and chemical inertness.
- Avoid silicone-based lubricants in areas sensitive to siloxanes.
- Apply the minimum quantity specified by the lubricant supplier and the tool manufacturer. Over-lubrication increases migration and misting.
- Contain lubricant inside sealed or magnetic-fluid-sealed housings.

#### Containment and Local Exhaust

- Enclose joints with seals and route a **negative-pressure exhaust** to draw leaking particles away from the clean zone and into a filtered or externally exhausted line. This approach is standard in cleanroom robots.
- Route exhaust outside the critical zone (below the work plane or out of the cleanroom). Filter it if recirculated.
- Pull cables and hoses inside the arm structure or into an enclosed carrier.
- Seal cable penetrations and seams.

#### Pneumatic and Vacuum Supply

- Specify the compressed-air purity class for particles, water, and oil per ISO 8573-1. A commonly used reference for demanding applications is Class 1 for particles (limits of 20,000 particles/m³ for 0.1–0.5 µm, 400 for 0.5–1 µm, and 10 for 1–5 µm) and total oil of 0.01 mg/m³ or less. Verify the current edition and choose the class from process risk.
- Add point-of-use filters rated for sub-0.1 µm retention on blow-off and purge lines.
- Use clean dry air or nitrogen for blow-off, with ionization where charge control is also needed.
- Place filters in vacuum lines near the nozzle to prevent backflow of particles into the device zone.
- Duct vacuum-generator and ejector exhaust away from the clean zone.
- Use clean tubing (for example, FEP, PFA, or conductive polyurethane tubing, as appropriate) and avoid hoses that shed during flexing.

#### Interaction with Airflow

- Keep particle-generating components downstream of the critical zone so that unidirectional airflow carries emissions away from the product.
- Minimize the projected area of the end-effector perpendicular to airflow, and use thin, perforated, or streamlined profiles.
- Avoid reaching over exposed product with the arm. Park the robot out of the flow path when idle.
- Check wake effects with smoke visualization during commissioning.
- Choose motion paths that avoid abrupt stops above the product, because rapid deceleration releases particles and creates turbulence.

#### ESD and Particle Control Together

Grounded, dissipative contact surfaces and ionized air reduce both electrostatic discharge risk and electrostatic particle deposition. Be aware of the trade-offs:

- Carbon-filled ESD polymers can shed carbon particles, so choose grades with good wear resistance and verify particle behavior.
- Insulating anodized finishes reduce metal contact and sealing but isolate conductors, so mask bonding lands.
- Ionizer emitter points can contribute particles unless cleaned or replaced on schedule, and soft X-ray ionizers avoid this issue at the cost of radiation-safety management.

### Mini-Environments and Wafer Handling Interfaces

In semiconductor and similar processes, the cleanest conditions are often maintained inside a **mini-environment** rather than across the whole room. The end-effector operates inside this volume.

| Component | Function |
| --- | --- |
| FOUP (front opening unified pod) | Sealed carrier for 300 mm wafers, with mechanical interface governed by SEMI E47.1 |
| Load port | Opens the FOUP and mates it to the tool, with interface defined by SEMI E15.1 |
| EFEM (equipment front-end module) | Enclosure containing the atmospheric wafer-handling robot, fed by a fan filter unit (FFU) |
| FFU | Fan plus HEPA or ULPA filter that provides downward unidirectional airflow inside the EFEM |
| SMIF pod | Older sealed-pod standard, still found in some wafer and reticle handling |
| Isolator / glovebox | Separative device for aseptic or highly sensitive processing |

**Design implications for the robot and end-effector inside an EFEM:**

- The robot and blade work in a defined downward flow from the FFU, so particle emission from the robot is swept toward the floor grating and away from the wafer path.
- The end-effector (blade) typically touches only the wafer backside or edge exclusion zone. Contact pad material, wear, and geometry determine backside particle adders.
- Pressure is typically kept slightly positive inside the EFEM relative to the surrounding cleanroom so that leaks go outward.
- Minimize vibration and abrupt moves that stir up settled particles on the floor or wall surfaces.

[Inference] Reference interface standards, pressure setpoints, and flow velocities differ by tool maker, so use the specification of the specific tool platform.

### Qualification and Particle Emission Testing

#### Equipment Emission Testing

Component and robot suitability is commonly assessed by running the device in a reference environment, such as a downward-flow test chamber with a very clean background (for example, ISO Class 1–3 air), and measuring particles downstream with an optical particle counter. The standardized framework is ISO 14644-14, and tooling vendors may also reference VDI 2083 part 9.1 methods or third-party certification programs. A vendor classification such as "suitable for ISO Class 4" describes emission under defined test conditions. It does not guarantee the same result in your application.

The airborne emission rate follows from a mass balance on the chamber:

$$E = Q\,(C_{meas} - C_{bg})$$

where $E$ is the emission rate in particles per second, $Q$ the volumetric airflow through the test chamber in m³/s, $C_{meas}$ the measured downstream concentration with the device running, and $C_{bg}$ the background concentration (particles/m³) with the device idle or off. Report the emission for each particle size band, for each motion profile tested.

#### Particle Adders on Product (Witness Wafer and Witness Surface Testing)

Airborne counts do not capture particles that transfer by direct contact. Surface scans on test substrates measure the handling contribution:

1. Scan a clean test wafer or witness substrate to establish a pre-handling baseline.
2. Run the substrate through the robot and end-effector sequence for a defined number of passes.
3. Rescan with a surface inspection system and count light point defects (LPDs) above the target size.
4. Compute adders as post-handling count minus baseline count.
5. Repeat for statistics, and include control substrates that never touch the tool.

Particles-per-pass adder limits are set by the process. Typical requirements are very low counts per wafer pass at the critical size. Applicable limits vary by node and device type.

```mermaid
flowchart TD
    A["Design review: materials, lubricants, surfaces, exhaust provisions"] --> B["Manufacture and precision cleaning"]
    B --> C["Emission or adder test in reference environment"]
    C --> D{"Within allocated emission budget?"}
    D -->|"No"| E["Corrective action: seals, exhaust, materials, motion profile"]
    E --> B
    D -->|"Yes"| F["Double-bag in cleanroom-grade film"]
    F --> G["Entry: unpack in anteroom, wipe-down, vacuum bake if required"]
    G --> H["Install, purge, and run in at production motion profile"]
    H --> I["In-situ qualification: airborne counts and witness substrates"]
    I --> J{"Meets room or mini-environment class?"}
    J -->|"No"| K["Investigate sources, adjust airflow or tool"]
    K --> H
    J -->|"Yes"| L["Release to production and schedule periodic monitoring"]
```

### Cleaning, Packaging, and Introduction Procedures

#### Cleaning Methods

| Method | Use | Notes |
| --- | --- | --- |
| Wipe with low-shedding wipes and compatible solvent (for example, isopropyl alcohol) | Routine cleaning of tool surfaces | Use cleanroom-grade wipes, fold and wipe in one direction, and replace the wipe surface frequently |
| Ultrasonic cleaning in DI water with detergent | Precision cleaning of metal and ceramic parts | Check material compatibility. Ultrasonic cavitation can damage delicate coatings |
| Rinse with ultrapure water and dry with filtered gas | Final cleaning step | Verify residue and particle counts |
| Vacuum bake | Removes volatiles from polymers and lubricants | Respect material temperature limits |
| CO₂ snow or dry-ice cleaning | Dry cleaning of sensitive surfaces | Requires grounding and dry gas to avoid charge and condensation |
| Plasma cleaning | Organic residue removal | Material compatibility must be checked |

Cleaning with ISO 14644-13 guidance and verification against ISO 14644-9 or IEST-STD-CC1246 levels provides documented, repeatable results. Avoid topical antistatic sprays on tooling because they wear off and can contaminate devices.

#### Packaging and Entry

- After cleaning, package tools in cleanroom-grade bags, often double-bagged, so the outer bag is removed in the anteroom.
- Unpack and wipe down in a controlled anteroom or material airlock.
- Introduce only the materials that are approved for the class. Cardboard and paper are typically prohibited inside higher-class zones.
- Use cleanroom paper and pens where written records are permitted.
- Purge or run in the new tool before it handles product, since fresh lubricants, residues, and break-in wear can produce temporary emission spikes.

### Airborne Molecular Contamination and Outgassing

Particle count is only part of the story. Chemical contamination from outgassing or sorption on surfaces affects yield in lithography, optics, and bonding processes.

| AMC category | Examples | Typical effect |
| --- | --- | --- |
| Acids | HF, HCl, SOx | Corrosion of metal and optics |
| Bases | NH₃, amines | Resist poisoning and hazing in lithography |
| Condensables | Siloxanes, plasticizers (phthalates), hydrocarbons | Film deposition and haze on optics and wafers |
| Dopants | Boron, phosphorus compounds | Unintended doping of silicon |
| Metals | Na, K, Cu, Fe | Device degradation through mobile ions |

ISO 14644-8 defines classification of air cleanliness by chemical concentration. For tooling:

- Select low-outgassing polymers and elastomers and consider a vacuum bake before installation.
- Avoid silicone and phthalate-containing materials in sensitive areas.
- Limit adhesives and sealants, and choose approved low-outgassing grades.
- Avoid copper-bearing alloys such as brass at wafer-contact surfaces where metal contamination is a concern.
- Use chemical filtration and recirculation design at the room level, in coordination with tooling materials.

### Worked Calculations

**1. ISO limit from the class formula.**

For ISO Class 5 at ≥0.5 µm:

$$C_5 = 10^{5}\times\left(\frac{0.1}{0.5}\right)^{2.08} = 10^{5}\times 0.2^{2.08} \approx 3.52\times10^{3}\ \text{particles/m}^3$$

This matches the tabulated 3,520 particles/m³.

**2. Minimum sample volume.**

For ISO Class 5 at ≥0.5 µm:

$$V_s = \frac{20}{3520}\times 1000 \approx 5.68\ \text{L}$$

The minimum single sample volume of 2 L is exceeded, and the 1 minute minimum sample time applies. At a counter flow rate of 28.3 L/min (1 ft³/min), a 1 minute sample draws 28.3 L, which comfortably satisfies the requirement.

**3. Well-mixed room steady-state concentration.**

For a room of volume $V$ supplied with filtered air at volumetric flow $Q$, with a particle source of strength $G$ (particles/s) and ideal filtration, the mass balance is:

$$V\frac{dC}{dt} = G - QC$$

At steady state:

$$C_{ss} = \frac{G}{Q}$$

The approximation assumes perfect mixing and ideal filter efficiency. Real rooms deviate, especially in unidirectional flow where local concentration depends on the source location.

**4. Emission budget for a robot in a mini-environment.**

A mini-environment has downward airflow with $Q=0.4\ \text{m}^3/\text{s}$ and must stay below ISO Class 5 at ≥0.5 µm ($3520\ \text{particles/m}^3$). The total allowable emission under the well-mixed approximation is:

$$G_{max} = C\,Q = 3520\times0.4 \approx 1408\ \text{particles/s}$$

If the robot is allocated 10 % of the budget, to leave margin for other sources:

$$G_{robot} \le 0.1\times1408 \approx 141\ \text{particles/s}$$

This is an illustrative budgeting method. A local-concentration or computational fluid dynamics analysis is more representative when the source sits in or near the product path.

**5. Measured emission rate from a test chamber.**

With $Q=0.10\ \text{m}^3/\text{s}$, $C_{meas}=1500\ \text{particles/m}^3$, and $C_{bg}=100\ \text{particles/m}^3$:

$$E = 0.10\times(1500-100) = 140\ \text{particles/s}$$

Against the budget of 141 particles/s from the previous calculation, this tool would be right at the limit, so a design improvement or a tighter allocation would be warranted.

**6. Room recovery time.**

For a room volume of 90 m³ and 60 air changes per hour:

$$Q = \frac{90\times60}{3600} = 1.5\ \text{m}^3/\text{s},\qquad \tau = \frac{V}{Q} = 60\ \text{s}$$

Concentration after an upset decays as $C(t)=C_0e^{-t/\tau}$, so the time to reach a 100:1 reduction is:

$$t_{100} = \tau\ln(100) \approx 60\times4.605 \approx 276\ \text{s} \approx 4.6\ \text{min}$$

**7. Settling velocity.**

For a 1 µm particle of density 1000 kg/m³, ignoring the slip correction:

$$v_s = \frac{1000\times9.81\times(1\times10^{-6})^2}{18\times1.81\times10^{-5}} \approx 3.0\times10^{-5}\ \text{m/s}$$

That is about 0.03 mm/s. Falling through 3 m of still air would take roughly a day, so airflow dominates transport for particles of this size. A 10 µm particle settles 100 times faster, at about 3 mm/s.

### Example Code

The following Python script computes ISO class limits from the standard formula, classifies zone measurements, computes the minimum sample volume, and calculates a robot emission budget. It uses only the standard library. The measurement values are illustrative.

**Example**

```python
def iso_limit(n: float, d_um: float) -> float:
    """Max particles/m^3 >= d_um for ISO class n (ISO 14644-1 formula), 3 sig. figs."""
    raw = 10 ** n * (0.1 / d_um) ** 2.08
    return float(f"{raw:.3g}")


def lowest_iso_class(conc: float, d_um: float):
    """Smallest integer ISO class whose limit at d_um is >= measured concentration."""
    for n in range(1, 10):
        if conc <= iso_limit(n, d_um):
            return n
    return None


def sample_volume_l(n: float, d_um: float) -> float:
    """Minimum single-sample volume in litres (20 particles at the class limit, min 2 L)."""
    return max(2.0, 20.0 / iso_limit(n, d_um) * 1000.0)


def emission_budget(n: float, d_um: float, q_m3_s: float, share: float = 0.1) -> float:
    """Allowed emission (particles/s) for one source under a well-mixed approximation."""
    return iso_limit(n, d_um) * q_m3_s * share


print("ISO class limits, particles/m^3")
print(f"{'class':<8}{'>=0.5 um':>12}{'>=1.0 um':>12}")
for n in range(5, 9):
    print(f"ISO {n:<4}{iso_limit(n, 0.5):>12,.0f}{iso_limit(n, 1.0):>12,.0f}")

zones = [("EFEM interior", 2900), ("Load port zone", 31000), ("Tool bay", 120000)]
print("\nZone classification at >=0.5 um")
for name, conc in zones:
    n = lowest_iso_class(conc, 0.5)
    print(f"{name:<16}{conc:>10,}  -> ISO {n}")

print("\nMinimum single-sample volume at >=0.5 um")
for n in (4, 5, 7):
    print(f"ISO {n}: {sample_volume_l(n, 0.5):.2f} L")

print("\nRobot emission budget, ISO 5, 0.5 um, Q = 0.4 m^3/s, 10% share")
print(f"{emission_budget(5, 0.5, 0.4):.0f} particles/s")
```

**Output**

```plaintext
ISO class limits, particles/m^3
class       >=0.5 um    >=1.0 um
ISO 5          3,520         832
ISO 6         35,200       8,320
ISO 7        352,000      83,200
ISO 8      3,520,000     832,000

Zone classification at >=0.5 um
EFEM interior        2,900  -> ISO 5
Load port zone      31,000  -> ISO 6
Tool bay           120,000  -> ISO 7

Minimum single-sample volume at >=0.5 um
ISO 4: 56.82 L
ISO 5: 5.68 L
ISO 7: 2.00 L

Robot emission budget, ISO 5, 0.5 um, Q = 0.4 m^3/s, 10% share
141 particles/s
```

The zone classification here uses a single particle size for illustration. A formal classification applies the standard's complete procedure, including sampling locations, statistics, and occupancy state.

### Procurement Specification Template

```yaml
cleanroom_tooling_spec:
  item: wafer_handling_end_effector_assembly
  application: 300mm_wafer_transfer_in_efem
  cleanliness_requirements:
    environment_class: iso_5_operational
    considered_particle_sizes_um: [0.1, 0.5]
    max_particle_adders_per_pass:
      size_um: 0.12
      value: per_process_specification
    emission_test:
      method: iso_14644_14_aligned_chamber_test
      motion_profile: production_profile
      report_per_size_band: true
  materials:
    structure: electropolished_316L_or_sealed_anodized_aluminum
    contact_pads: esd_grade_peek_or_polyimide
    elastomers: ffkm_or_low_outgassing_grade
    prohibited: [paper, cotton, wood, graphite, standard_paint, silicone_in_litho_zones]
  surfaces:
    roughness_ra_um_max: 0.4
    internal_corners: radiused
    crevices: none
    fasteners: captive_or_sealed
  lubrication:
    type: pfpe_low_vapor_pressure
    containment: sealed_housings_with_joint_cavity_exhaust
  pneumatics:
    air_purity_iso_8573_1:
      particles_class: per_site
      oil_class: per_site
    point_of_use_filter_um: sub_0_1
    exhaust: ducted_away_from_critical_zone
  esd_integration:
    contact_resistance_to_ground_ohm: {min: 1.0e6, max: 1.0e9}
    ionized_blow_off: required
  cleaning_and_packaging:
    final_cleaning: ultrasonic_di_water_plus_filtered_dry
    verification: iso_14644_9_or_iest_std_cc1246
    packaging: double_bagged_cleanroom_film
  documentation:
    certificate_of_conformance: required
    emission_test_report: required
    material_certificates: required
    lubricant_data_sheets: required
    cleaning_records: required
```

Numerical values in this template are placeholders. Replace them with the limits from the site's contamination-control plan.

### Common Pitfalls and Corrective Actions

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Room meets class but product shows particle defects | Local emission at the pick/place point, not captured by room-level sampling | Sample at the critical location, run witness-substrate tests |
| Tool passes at commissioning, fails later | Wear-related emission growth | Trend counts, replace pads, seals, and cups on a schedule |
| Particle spikes after maintenance | Fresh lubricant, new seals, handling | Clean, run in, and re-verify before releasing to production |
| Particles concentrated downstream of the robot | Wake turbulence redirecting flow | Smoke test, reduce projected area, change robot parking and motion path |
| Haze or film on optics and wafers | Siloxane or plasticizer outgassing | Remove silicone and plasticized materials, bake parts, check AMC |
| Black dust on contact surfaces | Carbon-filled ESD polymer wear | Use a wear-resistant grade, reduce contact force or sliding, validate cleanliness |
| Particles from tool changer area | Locking mechanism wear | Add shielding and local exhaust, limit use over open product |
| Contamination from compressed air | Inadequate filtration or oil carryover | Upgrade filtration to the specified ISO 8573-1 class, add point-of-use filters |
| High particle counts after cleaning | Wipe shedding, residue, recontamination | Change wipes or solvent, verify rinse, protect parts after cleaning |
| Inconsistent counts between operators | Sampling technique, tube length, probe orientation | Standardize procedure, use isokinetic probes, calibrate counters |

Behavior varies with the specific tool, material lot, motion profile, airflow pattern, and measurement method. Validate each tool and process combination rather than relying on generic values.

**Key Points**

- ISO 14644-1 classifies air cleanliness by maximum particle concentration, using $C_n = 10^{N}(0.1/D)^{2.08}$. A valid classification states the ISO class, occupancy state, and considered particle sizes.
- Each ISO class step represents a tenfold change in permitted concentration. Operational classification is the one that includes tool and robot emissions.
- End-effectors and robots are often the particle source closest to the product, so source control (sealing, materials, lubricants, local exhaust) is the primary strategy.
- Small particles follow airflow rather than settling, so unidirectional flow and keeping sources downstream of the critical zone are central design principles.
- Qualification combines airborne emission testing (for example, in an ISO 14644-14-aligned chamber), witness-substrate adder testing, and in-situ monitoring at the process point.
- Particle control, AMC control, and ESD control interact. Ionization and grounding reduce particle deposition, while carbon-filled ESD materials and silicone elastomers can introduce their own contamination risks.
- Standards, editions, and numerical limits are version-dependent. Confirm them against current publications and the site's contamination-control plan.

**Conclusion**

Cleanroom classification gives a measurable target, and particle control is the engineering that meets it. A cleanroom-compatible end-effector is designed as a low-emission system. It has sealed and exhausted joints, wear-resistant and low-outgassing materials, smooth and cleanable geometry, filtered pneumatics, and motion profiles chosen to limit friction and turbulence. It is verified by measurement, both in the air and on witness surfaces, at the production motion profile and at the point of use. Maintaining that performance depends on disciplined cleaning, introduction, and monitoring procedures throughout the tool's life.

**Related Topics**

- Electrostatic Discharge (ESD) Safe Tooling
- Vacuum Gripper and Nozzle Design for Micro-Components
- Wafer Handling End-Effectors and Edge-Grip Design
- EFEM, FOUP, and Load Port Interfaces
- Non-Contact Handling (Bernoulli and Acoustic Levitation)
- Airborne Molecular Contamination Control and Outgassing Testing
- Gowning, Cleaning, and Contamination Control Procedures
- Particle Measurement: Optical Particle Counters and Surface Scanners
- Compressed Air and Gas Purity for Pneumatic End-Effectors
- Vacuum-Compatible Materials and Lubricants for Robotics