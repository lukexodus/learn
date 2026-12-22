## Finger Materials and Pad Coatings


### Purpose and Scope

A gripper finger is a layered system. A structural body carries load and sets stiffness and mass. A surface layer (plating, anodize, hard coating or heat-treated case) sets wear and corrosion behavior. A contact pad or insert, which may itself be coated, sets friction, compliance and surface damage. Each layer interacts with the workpiece, the environment and the gripper's own limits.

This reference covers mechanical parallel and angular grippers (jaws on linear guides or pivots). It covers:

- Structural finger materials and their selection indices
- Surface treatments and thin-film coatings
- Contact pad material classes, including elastomers, polymers, metals and grit surfaces
- Friction, wear, creep and contamination behavior
- Environmental, regulatory and thermal constraints
- Joining pads to fingers, testing, and failure analysis

**Key Points**

- Finger structures are usually stiffness-limited rather than strength-limited. Aluminum and steel have nearly the same specific stiffness $E/\rho$, so the real difference is whether the section can grow deeper (favors light materials) or must stay slim (favors steel).
- Polymers are 20 to 40 times more flexible than metals for the same section. They suit pads, inserts and non-marking tips, not long load-bearing fingers.
- A pad's friction coefficient is a property of the pairing (pad, part surface, contaminant, pressure, temperature), not of the pad alone. Measure it with real parts.
- Required grip force scales as $1/\mu$, so a pad that halves friction doubles the force, the guide moment and the contact pressure.
- Thin, wide elastomer layers are much stiffer than thick, narrow ones. Pad thickness directly affects position repeatability.
- Coatings change dimensions. Hard anodize grows about half its thickness per surface, plating grows its full thickness. Datum faces must be masked or machined after coating.
- High-hardness, low-friction coatings (PVD, DLC, PTFE) protect fingers but can reduce grip. Use them where wear or sticking, not friction, is the problem.
- Environmental constraints (food contact, cleanroom, ESD, silicone-free paint shops, hot parts) often decide the material before mechanics do.
- Datasheet limits of the gripper (finger length, finger mass, combined jaw-guide loads) still govern. Material choice changes finger mass and therefore inertial moments.

### Terminology

| Term | Meaning |
| --- | --- |
| Finger body | Structural element between the jaw interface and the contact surface |
| Contact pad / insert | Replaceable element at the part contact that sets friction, hardness and wear |
| Substrate | Base material under a coating |
| Surface layer | Plating, anodic oxide, case-hardened zone or thin film on the substrate |
| Specific stiffness | $E/\rho$, stiffness per unit mass |
| Shore A / Shore D | Indentation hardness scales for elastomers and plastics |
| Shape factor $S_f$ | For a bonded elastomer layer, loaded area divided by free (bulging) area |
| CTE ($\alpha$) | Coefficient of thermal expansion |
| Compression set | Permanent deformation of an elastomer after sustained compression |
| Specific wear rate $k_s$ | Wear volume per unit normal load and sliding distance, in mm³/(N·m) |
| Contamination factor $\kappa$ | Ratio of real friction to clean dry friction, $\kappa = \mu_{real}/\mu_{dry}$ |
| PWIS | Paint-wetting-impairment substances. Silicone is the best-known example, and paint shops often prohibit it |

### Finger Material System

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" role="img" aria-label="Finger Material Stack (svg_diagram)" font-family="sans-serif" font-size="12">
<title>Finger Material Stack (svg_diagram)</title>
<text x="20" y="24" font-size="14" font-weight="bold" fill="currentColor">Finger Material Stack (svg_diagram)</text>
<rect x="30" y="60" width="96" height="90" fill="#888" fill-opacity="0.25" stroke="currentColor" stroke-width="1.5" />
<rect x="134" y="60" width="96" height="90" fill="#888" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<rect x="238" y="60" width="96" height="90" fill="#3d8fe8" fill-opacity="0.3" stroke="currentColor" stroke-width="1.5" />
<rect x="342" y="60" width="96" height="90" fill="#8a3de8" fill-opacity="0.3" stroke="currentColor" stroke-width="1.5" />
<rect x="446" y="60" width="96" height="90" fill="#3dbb6e" fill-opacity="0.3" stroke="currentColor" stroke-width="1.5" />
<rect x="550" y="60" width="96" height="90" fill="#e8a33d" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<text x="78" y="108" text-anchor="middle" fill="currentColor">Jaw &amp; guide</text>
<text x="182" y="100" text-anchor="middle" fill="currentColor">Interface</text>
<text x="182" y="116" text-anchor="middle" fill="currentColor">joint</text>
<text x="286" y="108" text-anchor="middle" fill="currentColor">Finger body</text>
<text x="390" y="108" text-anchor="middle" fill="currentColor">Surface layer</text>
<text x="494" y="100" text-anchor="middle" fill="currentColor">Contact pad</text>
<text x="494" y="116" text-anchor="middle" fill="currentColor">/ insert</text>
<text x="598" y="108" text-anchor="middle" fill="currentColor">Workpiece</text>
<text x="78" y="172" text-anchor="middle" font-size="11" fill="currentColor">Rated limits</text>
<text x="78" y="188" text-anchor="middle" font-size="11" fill="currentColor">F, M, mass</text>
<text x="182" y="172" text-anchor="middle" font-size="11" fill="currentColor">Screws, pins</text>
<text x="182" y="188" text-anchor="middle" font-size="11" fill="currentColor">Preload, datum</text>
<text x="286" y="172" text-anchor="middle" font-size="11" fill="currentColor">Stiffness, mass</text>
<text x="286" y="188" text-anchor="middle" font-size="11" fill="currentColor">CTE, damping</text>
<text x="390" y="172" text-anchor="middle" font-size="11" fill="currentColor">Wear, corrosion</text>
<text x="390" y="188" text-anchor="middle" font-size="11" fill="currentColor">Plating, PVD</text>
<text x="494" y="172" text-anchor="middle" font-size="11" fill="currentColor">Friction, Shore</text>
<text x="494" y="188" text-anchor="middle" font-size="11" fill="currentColor">Compliance</text>
<text x="598" y="172" text-anchor="middle" font-size="11" fill="currentColor">Surface finish</text>
<text x="598" y="188" text-anchor="middle" font-size="11" fill="currentColor">Damage limit</text>
<line x1="40" y1="230" x2="636" y2="230" stroke="currentColor" stroke-width="1.5" marker-start="url(#ma)" marker-end="url(#ma)" />
<text x="340" y="250" text-anchor="middle" font-size="11" fill="currentColor">Grip force and inertial load path (workpiece to jaw guide)</text>
<line x1="238" y1="282" x2="542" y2="282" stroke="currentColor" stroke-width="1.5" />
<line x1="238" y1="276" x2="238" y2="288" stroke="currentColor" stroke-width="1.5" />
<line x1="542" y1="276" x2="542" y2="288" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="304" text-anchor="middle" font-size="11" fill="currentColor">Finger material system covered here: body, surface layer, pad</text>
<text x="20" y="326" font-size="11" fill="currentColor">Each added layer or joint adds mass and compliance and changes friction, wear and chemistry</text>
</svg>

```mermaid
flowchart TD
    A["Define load, part surface, environment, cycle life"] --> B["Choose finger body material: stiffness, mass, thermal, environment"]
    B --> C["Choose pad class: friction need and surface damage limit"]
    C --> D["Choose surface treatment or coating: wear and corrosion"]
    D --> E["Check compatibility: chemistry, galvanic, temperature, regulation"]
    E --> F["Compute grip force with contamination factor"]
    F --> G{"Contact pressure and pad deflection acceptable?"}
    G -- "No" --> C
    G -- "Yes" --> H["Check gripper finger length, finger mass and jaw-guide limits"]
    H --> I{"All limits pass?"}
    I -- "No" --> B
    I -- "Yes" --> J["Prototype: measure friction, slip at max acceleration, wear"]
    J --> K["Release drawing with replacement interval"]
```

### Requirements Capture

Collect these inputs before choosing any material:

- **Part:** mass, surface material and finish, hardness, coating or paint, damage limit (allowable contact pressure or marking), cleanliness requirements.
- **Process:** maximum robot acceleration including emergency stop, gripping orientation, process forces, cycle rate and required life.
- **Environment:** temperature range, coolant, oil, solvents, washdown chemicals, dust, humidity, UV, vacuum, magnetic fields.
- **Regulatory and cleanliness:** food contact, medical or pharmaceutical use, cleanroom class, outgassing limits, ESD control, silicone-free requirements.
- **Gripper data:** maximum finger length and mass, jaw-guide force and moment limits, interface screw size and torque.
- **Maintenance:** changeover frequency, spare pad strategy, inspection access.

### Finger Body Materials

#### Selection Principles

Treat the finger as a cantilever of overhang $\ell$, width $w$ and depth $t$ in the force direction. The tip stiffness and deflection are:

$$k = \frac{3EI}{\ell^3}, \qquad I = \frac{w\,t^3}{12}, \qquad \delta = \frac{F}{k}$$

Which material is best depends on which dimensions are free:

| Design condition | Merit index (maximize) | Meaning |
| --- | --- | --- |
| Fixed section, stiffness only | $E$ | Steel wins on stiffness |
| Fixed section, minimum mass for a given natural frequency | $E/\rho$ | Steel, aluminum and titanium are nearly equal |
| Width fixed, depth free, minimum mass for a given stiffness | $E^{1/3}/\rho$ | Light materials win if the envelope permits a deeper section |

The third index follows from stiffness scaling as $E\,t^3$ while mass scales as $\rho\,t$. It assumes the depth can actually grow. In practice the envelope, the interface footprint and part clearance limit depth, so the real optimum often lies between the indices.

Natural frequency of a finger with tip mass $m_{tip}$ and beam mass $m_{beam}$ is approximately:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m_{tip} + \frac{33}{140}\,m_{beam}}}$$

This single-degree-of-freedom model neglects interface compliance, which lowers real frequencies. Confirm critical designs by modal analysis or an impact test.

Finger mass also loads the jaw guide. A finger of mass $m_f$ with its center of gravity at distance $z_f$ from the guide adds an inertial moment of roughly $m_f\,a\,z_f$. Lighter fingers reduce this moment and permit faster cycles. The gripper's finger-mass and combined-load limits apply regardless of material.

#### Structural Material Properties

All values are indicative. Use the datasheet of the specific grade, temper and process.

| Material | $E$ (GPa) | Density (kg/m³) | CTE ($10^{-6}$/K) | Strength (MPa, indicative) | Strengths | Cautions |
| --- | --- | --- | --- | --- | --- | --- |
| Aluminum 6061-T6 | 69 | 2700 | 23.6 | about 275 yield | Light, easy to machine, widely available | Soft surface; no true fatigue limit |
| Aluminum 7075-T6 | 72 | 2810 | 23.6 | about 500 yield | High strength | Lower corrosion resistance; stress-corrosion sensitivity |
| Alloy steel (for example 4140, heat-treated) | 210 | 7850 | 12 | roughly 650 to 1000 yield | Stiff, strong, fatigue limit exists | Heavy; needs corrosion protection |
| Tool steel (hardened, for example 58 to 62 HRC) | 203 to 210 | about 7700 to 7850 | 10 to 12 | very high | Wear-resistant contact zones | Distortion in heat treatment; brittle at sharp corners |
| Stainless 316L | 193 | 8000 | 16 | about 170 to 300 yield | Corrosion resistance, washdown | Lower strength; thread galling |
| Stainless 17-4PH (aged) | 197 | about 7800 | 10.8 | roughly 1000 to 1200 yield | Corrosion resistance with high strength | Cost; check aging condition |
| Titanium Ti-6Al-4V | 114 | 4430 | 8.6 | about 880 yield | Strength-to-weight, corrosion, non-magnetic | Cost; machining difficulty; galling |
| Invar 36 | 141 | 8050 | 1.3 | about 280 yield | Dimensional stability over temperature | Heavy; soft; cost |
| CFRP (quasi-isotropic laminate) | 45 to 70 | 1550 to 1600 | about 0 to 5 | layup dependent | Very light, damped, low thermal growth | Directional stiffness; needs metal inserts; edge damage |
| Alumina ceramic (about 96 percent) | about 370 | about 3800 to 3900 | 7 to 8 | brittle | Hard, hot, insulating, clean | Brittle; fracture under impact |
| POM (acetal) | 2.8 to 3.1 | 1410 | about 110 | about 60 to 70 | Easy to machine, low friction, non-marking | Low stiffness; creep; high CTE |
| PA6 / PA66 | 1.5 to 3 (moisture dependent) | about 1140 | 80 to 100 | about 60 to 80 | Tough, wear-resistant | Absorbs water, changing dimensions and stiffness |
| PEEK | about 3.6 | about 1320 | about 47 | about 100 | Temperature, chemicals, cleanroom | Cost; still flexible |
| Carbon-filled PEEK | roughly 10 to 20 | about 1400 | lower than unfilled | higher | Stiffer polymer finger | Cost; anisotropy from processing |
| PA12 (SLS or MJF) | 1.5 to 1.8 | about 1010 | about 100 | about 45 | Prototypes, complex shapes | Creep; anisotropy; moisture |

Magnesium alloys are lighter than aluminum but are rarely used on gripper fingers because of corrosion and machining-chip fire risk.

#### Material Behavior to Check

- **Fatigue.** Steel has a fatigue limit, so stresses below it support very long life. Aluminum alloys have no clear fatigue limit, so design for finite life or low stress. Fatigue cracks start at notches, sharp internal corners and holes near highly stressed edges.
- **Damping.** Polymers and CFRP damp vibration better than metals. This helps settling time after closing but does not replace stiffness.
- **Thermal growth.** $\Delta L = \alpha\,L\,\Delta T$. A 100 mm finger heated by 40 K grows by about 0.094 mm in aluminum, 0.048 mm in steel and 0.44 mm in POM. Differential growth between finger and jaw can shift dowel-pinned interfaces or change screw preload. Use a pin and slot arrangement where temperature swings are large.
- **Thermal isolation.** For hot parts, use low-conductivity spacers (stainless steel, PEEK, ceramic) and heat shields to protect seals, grease and electronics in the gripper body.
- **Galvanic coupling.** Aluminum is anodic to steel and stainless steel. In the presence of an electrolyte (coolant, washdown water), unprotected aluminum corrodes at the contact. Anodize, isolate or seal the joint.
- **Thread behavior.** Stainless-on-stainless threads gall. Use dissimilar grades, anti-seize (adjust torque for the lower friction) or coated screws. Repeated assembly into aluminum needs thread inserts.
- **Moisture uptake.** Polyamides swell and soften as they absorb water. Re-check dimensions and stiffness in humid conditions.
- **Creep.** Polymers under steady load flow over time. A finger or pad held at constant force loses thickness and clamp force. Metal inserts at screw seats prevent preload loss.
- **Magnetic and electrical properties.** Aluminum, titanium, polymers and fully annealed austenitic stainless are non-magnetic in most cases. Cold work can raise the permeability of austenitic stainless, so verify when magnetic neutrality matters. Dissipative or conductive grades are needed for ESD control.
- **Cleanliness.** Soft or porous materials shed particles. In cleanrooms, use dense, smooth, low-particle materials and verify them against the applicable cleanroom standard.

#### High-Temperature Fingers

| Material | Typical use | Note |
| --- | --- | --- |
| Stainless steels, tool steels | Hot forging and casting handling | Check hardness loss above tempering temperature |
| Nickel superalloys (for example Inconel 718) | Very hot parts | Cost; difficult machining |
| Ceramics (alumina, zirconia, machinable glass-ceramic) | Insulating tips, glass handling | Brittle; thermal shock |
| High-temperature polymers (PEEK, polyimide types) | Insulating pads and spacers up to roughly 250 to 300 °C | [Inference] Grade dependent; verify continuous and peak ratings |

#### Additive Manufacturing Materials

Polymer printing (PA12, PA11, glass- or carbon-filled nylons) is fast for prototypes and lightweight tips. Metal printing (AlSi10Mg, 316L, 17-4PH, Ti-6Al-4V, maraging steel) supports lattice-lightened fingers and integrated air channels. Rules for both:

- Machine datum faces and locating bores on printed metal parts.
- Use metal inserts or a machined plate at screw interfaces on polymer parts.
- Orient layers so main tensile stress runs along them, not across layer boundaries.
- Expect anisotropy, creep and moisture sensitivity in polymers, and verify stiffness on conditioned samples.

### Surface Treatments and Coatings on Finger Bodies

| Treatment | Typical thickness | Hardness (indicative) | Dimensional effect | Use | Cautions |
| --- | --- | --- | --- | --- | --- |
| Hard anodize (Type III) on aluminum | 25 to 75 µm | several hundred HV | About half of thickness grows outward per surface | Wear and corrosion of aluminum fingers | Brittle edges; reduced fatigue strength; mask datums |
| Anodize (Type II) | 5 to 25 µm | lower than Type III | Small growth | Corrosion protection, color coding | Limited wear resistance |
| Electroless nickel | 5 to 25 µm | about 500 to 600 HV as plated; up to roughly 900 to 1000 HV after heat treatment | Full thickness, uniform | Corrosion, wear, complex shapes | Heat treatment may soften aluminum substrates; PTFE co-deposit lowers friction |
| Hard chrome | 10 to 50 µm | about 800 to 1000 HV | Full thickness | Wear on steel contact areas | Hexavalent chromium processes face regulatory restrictions in some regions |
| Black oxide | about 1 µm | substrate | Negligible | Light corrosion protection of steel | Requires oil; little wear protection |
| Nitriding or nitrocarburizing | 0.05 to 0.5 mm case | roughly 600 to 1100 HV depending on steel | Small growth, low distortion | Wear zones, fine-tolerance fingers | Needs nitridable steel; case can be brittle |
| Through or case hardening | n/a | 58 to 62 HRC | Distortion | Tool-steel inserts, serrated pads | Finish grind after heat treatment |
| PVD (TiN, TiCN, CrN) | 1 to 5 µm | TiN about 2300 HV [Inference] | Very small | Wear and anti-galling on hardened substrates | Thin film fails on soft substrates; friction can drop |
| DLC | 1 to 5 µm | roughly 1500 to above 3000 HV depending on type [Inference] | Very small | Wear and low friction | Lower friction reduces grip; use where sticking or wear dominates |
| Thermal-spray WC-Co | 50 to 300 µm | about 1100 to 1400 HV | Large; grind to size | Heavy abrasive wear | Cost; roughness unless finished |
| Passivation, electropolish (stainless) | negligible | substrate | None | Corrosion and hygiene | No wear benefit |
| PTFE or fluoropolymer coating | 10 to 25 µm | soft | Small | Anti-stick, release of sticky parts | Very low friction; wears away |

Practical rules:

- Hard thin films need a hard, stiff substrate. On soft aluminum a thin PVD film cracks under point load (the "eggshell" effect).
- Control dimensions explicitly. Mask datum faces and bores, or machine them after coating. For a 40 mm gap, a 50 µm hard anodize adds 0.05 mm over both faces, and 20 µm of electroless nickel adds 0.04 mm.
- Specify coating thickness, hardness, adhesion test and sealing on the drawing. Coating callouts without thickness are ambiguous.
- Check coating compatibility with sterilization, solvents and wash chemicals.

### Contact Pad Materials

#### Pad Classes

| Class | Examples | Typical role |
| --- | --- | --- |
| Hard serrated or grit | Hardened steel serrations, tungsten carbide grit, diamond-coated inserts | Raw, forged, oily or smooth hard parts; bite into the surface |
| Soft metals | Aluminum, brass, copper | Non-marking on harder parts; sacrificial |
| Engineering thermoplastics | POM, PA, PEEK, UHMW-PE, PET-P | Non-marking, chemical resistance, cleanroom, low mass |
| Elastomers | Polyurethane, silicone, NBR, EPDM, FKM, neoprene, natural rubber | High friction, surface protection, compliance |
| Thermoplastic elastomers | TPU, TPE | Printed or injection-molded compliant pads |
| Foams and cellular materials | PU, EPDM, neoprene or silicone foam | Large, irregular or fragile parts |
| Textiles, felt, leather, cork | Specialty finishes | Delicate, polished or decorative surfaces |
| Micro-structured dry adhesives | Specialty microstructured films | Low-force handling of smooth parts; limited load capacity |
| Dissipative or conductive grades | Carbon-filled polymers and elastomers | ESD control |

#### Friction Behavior

Indicative dry friction coefficients against steel or comparable hard surfaces:

| Pad pairing | Indicative $\mu$ (dry) |
| --- | --- |
| Smooth steel or ground metal | 0.10 to 0.20 |
| Aluminum, brass | 0.15 to 0.30 |
| POM, PA, UHMW-PE | 0.15 to 0.30 |
| Serrated hardened steel (with surface deformation) | 0.25 to 0.50 |
| Polyurethane 60A to 90A | 0.40 to 0.80 |
| Silicone or soft rubber | 0.80 or higher |
| PTFE, DLC | roughly 0.05 to 0.20 |

These ranges are indicative only. Real values depend on part surface, roughness, pressure, temperature and contamination.

Friction mechanisms:

- **Adhesion** between pad and part dominates for clean, smooth elastomer contacts.
- **Hysteresis** (energy loss in the deforming elastomer) adds to friction and is temperature and speed dependent.
- **Mechanical interlocking or plowing** dominates for serrated and grit surfaces.
- For elastomers, friction often decreases as contact pressure increases, so $\mu$ is not constant over a wide pressure range [Inference: typical behavior, compound dependent].

**Contamination.** Oil, coolant, release agents and dust form a boundary film that reduces friction by a factor of two to five. Define the contamination factor $\kappa$, so the usable friction is $\kappa\,\mu_{dry}$. The required total grip force, summed over all fingers, for friction gripping is:

$$F_{G,req} = \frac{S \cdot m \cdot (g + a_{max})}{\kappa\,\mu_{eff}}$$

with safety factor $S$, part mass $m$, gravity $g = 9.81\ \mathrm{m/s^2}$, maximum acceleration $a_{max}$ (including emergency stop) and effective friction coefficient $\mu_{eff}$ of the contact geometry. This is a conservative scalar form. A refined analysis uses only the load component tangential to the contact surfaces.

#### Elastomer Properties

Approximate Young's modulus from Shore A hardness (Gent-type empirical relation, compound dependent [Inference]):

| Shore A | Approximate $E_0$ |
| --- | --- |
| 60A | about 3.6 MPa |
| 70A | about 5.5 MPa |
| 80A | about 9.4 MPa |
| 90A | about 21 MPa |

For a bonded rectangular layer of length $L_p$, width $W_p$ and thickness $t_p$, the shape factor and approximate compression modulus are:

$$S_f = \frac{L_p\,W_p}{2\,(L_p + W_p)\,t_p}, \qquad E_c \approx E_0\,(1 + 2\,S_f^2), \qquad \delta_{pad} \approx \frac{F\,t_p}{E_c\,L_p\,W_p}$$

The $E_c$ estimate is approximate and ignores compressibility limits at high $S_f$ [Inference]. The lesson is robust: a thin, wide pad is much stiffer than a thick, narrow one, and pad thickness controls position repeatability.

| Elastomer | Indicative continuous temperature range | Oil and fuel resistance | Notes |
| --- | --- | --- | --- |
| Polyurethane (polyether) | about −30 to 80 °C | Fair to good | Good abrasion and tear resistance; better hydrolysis resistance than polyester grades |
| Polyurethane (polyester) | about −30 to 100 °C | Good | Susceptible to hydrolysis in hot, humid conditions |
| Silicone | about −50 to 200 °C | Poor to fair | High friction, low tear strength; silicone transfer can contaminate paint processes |
| NBR (nitrile) | about −30 to 100 °C | Good | Common in oily machining environments |
| EPDM | about −40 to 120 °C | Poor with oils | Good with water, steam and many cleaning agents |
| FKM | about −20 to 200 °C | Very good | Chemical and heat resistant; cost |
| Neoprene | about −30 to 100 °C | Moderate | General purpose |
| Natural rubber | about −40 to 70 °C | Poor | Highest friction on many surfaces; ages with UV and ozone |

Temperature ranges are indicative. Check the compound datasheet.

#### Elastomer Aging

- **Compression set:** permanent thinning under sustained load. For a pad held under constant force, this reduces the force actually delivered.
- **Stress relaxation:** a position-controlled gripper loses grip force as the pad relaxes.
- **Hydrolysis, oxidation, ozone and UV:** harden or soften and crack the pad.
- **Swelling:** incompatible fluids swell the pad and change its thickness and friction.

#### Pad Surface Texture

| Texture | Effect |
| --- | --- |
| Smooth | Maximum real contact area on clean smooth parts; poor in oil |
| Diamond or grooved pattern | Channels fluid away, improves grip on wet or oily surfaces |
| Pyramids or pimples | Concentrates pressure, bites into soft surfaces; may mark |
| Fine serrations on hardened steel | Penetrate surface for high friction; leave marks |
| Cross-hatch grit | High friction on hard surfaces; abrasive to the part |

#### Polymer Pads

POM, PA, PEEK and UHMW-PE give clean, non-marking contact with modest friction. They suit finished, painted or soft parts where a metal pad would scratch and an elastomer would transfer residue.

- Keep them thin, and support them with a stiff metal backing.
- Account for creep under constant force and for high thermal expansion.
- Check moisture uptake for polyamides.

### Pad Coatings and Surface Layers on the Contact

| Coating or surface | Purpose | Notes |
| --- | --- | --- |
| Liquid-applied rubber or polymer dip | Quick, low-cost friction layer | Thin and soft; short life; poor bonding under shear |
| Cast or overmolded polyurethane | Durable high-friction face | Needs primer and mechanical retention |
| Overmolded silicone (for example liquid silicone) | High friction, wide temperature range | Silicone-free environments prohibit it |
| Electroplated diamond or carbide grit in a nickel matrix | Very high friction on hard, smooth surfaces | Marks the part; abrasive |
| Brazed or sintered tungsten carbide grit | Heavy-duty gripping of forged or oily steel | Marks the part; costly |
| Hard coating (PVD, DLC, hard chrome, thermal spray) | Wear and anti-galling on the finger | Can reduce friction; use on non-gripping surfaces or sliders |
| Fluoropolymer or PTFE coating | Release of sticky parts (adhesives, labels, sealants) | Low friction; wears quickly |
| Hydrophobic or oleophobic coating | Reduced fluid adhesion | Thin; wears; verify friction effect |
| Antimicrobial coating | Hygiene (for example silver-ion types) | Check regulatory status and lifetime |
| Dissipative or conductive coating | ESD control | Check surface resistance after wear and cleaning |

### Environment and Compliance Constraints

| Environment | Material guidance |
| --- | --- |
| Machine tending (coolant, chips) | Hardened serrated or carbide-grit inserts, NBR or polyether-PU pads, corrosion-protected steel; plan for chip clearance and drainage |
| Food and beverage | Stainless 316L, polymers and elastomers compliant with the applicable food-contact regulation (for example EU 1935/2004 and EU 10/2011, or 21 CFR 177 in the US), detectable polymers where metal detection is used, smooth and cleanable surfaces |
| Medical and pharmaceutical | 316L, PEEK, materials with relevant biocompatibility or USP Class VI documentation where required, cleanable and sterilization-compatible finishes |
| Cleanroom and semiconductor | Dense, low-particle materials (PEEK, PEEK ESD grades, ceramics), low outgassing (for example screened per ASTM E595) for vacuum |
| Electronics handling | Dissipative polymers and elastomers; check surface resistance per the applicable ESD standard (for example ANSI/ESD STM11.11 or IEC 61340 series; verify current edition) |
| Automotive paint shop | Silicone-free (PWIS-free) pads and lubricants |
| Hot parts | Stainless, ceramics, high-temperature polymers, insulating spacers, heat shields |
| Washdown | Stainless, sealed or coated aluminum, hydrolysis-resistant elastomers, no crevices |
| Magnetic or MRI-adjacent | Aluminum, titanium, polymers; verify magnetic permeability of stainless |

Regulatory and standard references vary by region and edition. Confirm them for the project.

### Joining Pads to Fingers

| Method | Strengths | Cautions |
| --- | --- | --- |
| Screw-retained plate | Replaceable, strong in shear | Added mass; screw heads can contact the part |
| Dovetail or slide-in pad | Tool-free replacement | Needs retention against sliding |
| Press-fit or snap-in | Quick | Creep loosens polymer joints |
| Adhesive bond (epoxy, PU adhesives, structural acrylics) | Smooth contact face | Needs surface preparation, primer and controlled bond line; fails in peel |
| Vulcanized rubber-to-metal bond | Very strong elastomer bond | Needs process capability and bonding agent |
| Cast or overmolded | Integrated pad | Mold and primer required |

Design so pads load in compression and shear, not in peel. Add a mechanical lip or a retaining shoulder when adhesive alone carries a significant shear load. Define bonding surface preparation (degrease, abrade, primer) and the pad replacement procedure on the drawing.

### Friction and Wear Mechanics

**Contact pressure.** The nominal pressure on the part is $p = F_f/A_c$ with closing force $F_f$ per finger and real contact area $A_c$. Compare it with the allowable pressure of the part surface (paint, anodize, polished metal, glass, plastic). Line or point contacts concentrate pressure far above the nominal value.

**Pad wear.** For sliding contact, wear volume is approximately:

$$V = k_s\,F\,s, \qquad h = k_s\,p\,s$$

with specific wear rate $k_s$ (mm³/(N·m)), normal load $F$ (N), sliding distance $s$ (m), contact pressure $p$ (MPa) and wear depth $h$ (mm). Sliding in a gripper cycle includes closing slide and micro-slip under load. Dust and chips act as abrasives and often dominate real wear, so estimate wear from tests with representative contamination rather than from clean laboratory values.

**Other wear and degradation modes:**

- Edge chipping of serrations and hard coatings.
- Coating delamination from poor substrate preparation or a soft substrate.
- Smearing or transfer of soft pad material onto the part.
- Cold flow and creep of polymers, and compression set in elastomers.
- Embedded debris that polishes teeth and lowers friction.

**Stick-slip.** Soft pads on smooth parts can alternate between sticking and slipping under changing load. Check for audible chatter or position jitter at closing.

### Interaction with Gripper Limits

- **Grip force and guide load.** A pad with lower friction demands more force. Grip force at lever arm $L$ produces a jaw-guide moment of about $F_f\,L$. The gripper datasheet limits for axial force and moments are checked with a combined-load criterion, $U = |F_z|/F_{z,max} + |M_x|/M_{x,max} + |M_y|/M_{y,max} + |M_z|/M_{z,max} \le U_{target}$, where $U_{target} \le 1$ and a lower target such as 0.7 to 0.8 is common practice [Inference].
- **Finger mass.** Heavier materials increase inertial moments and cycle time, and may exceed the datasheet maximum finger mass.
- **Finger length.** Flexible materials need larger sections, which can exceed the allowed finger length or mass at the operating pressure or current.
- **Stroke.** Pad thickness and coating growth change the closed gap and the usable stroke.
- **Collaborative operation.** Soft pads reduce contact pressure but do not by themselves satisfy collaborative safety requirements. Assess force, pressure and pinch points against the applicable requirements (for example ISO/TS 15066 content, now largely incorporated into the current revision of ISO 10218; verify the edition for the project).

### Worked Calculation

**Example**

Problem: compare finger body materials for a cantilever finger, then select a pad for a painted aluminum housing, and check coating growth.

Given:

- Finger body: width 25 mm, overhang 80 mm, tip force 150 N, tip hardware 40 g, reference section 12 mm deep in aluminum 6061
- Comparison A: same 12 mm section for all materials
- Comparison B: equal mass to the reference by scaling depth as $t = 12 \cdot \rho_{Al}/\rho$ at fixed width
- Workpiece: mass 1.2 kg, gripped on two flat faces, pad area 25 mm × 20 mm per finger, maximum acceleration 8 m/s², $S = 2.5$
- Assumed allowable contact pressure on the painted surface: 0.30 MPa
- Assumed dry friction values: POM 0.20, polyurethane 80A 0.50, polyurethane 70A 0.55, silicone 60A 0.80
- Oily condition: friction halved ($\kappa = 0.5$)

```python
import math

G = 9.81

# ---------- Part A: finger body material comparison ----------
w, ell, F = 25.0, 80.0, 150.0          # mm, mm, N
t_ref, m_tip = 12.0, 0.040             # mm, kg tip hardware
rho_ref = 2700.0
mats = {                               # E (GPa), density (kg/m^3), CTE (1e-6/K)
    "Aluminum 6061": (69.0, 2700.0, 23.6),
    "Aluminum 7075": (71.7, 2810.0, 23.6),
    "Steel (4140)":  (210.0, 7850.0, 12.0),
    "Stainless 316L": (193.0, 8000.0, 16.0),
    "Ti-6Al-4V":     (114.0, 4430.0, 8.6),
    "CFRP (quasi-iso)": (55.0, 1550.0, 2.0),
    "PEEK":          (3.6, 1320.0, 47.0),
    "POM":           (3.0, 1410.0, 110.0),
    "PA12 (printed)": (1.7, 1010.0, 100.0),
}

def beam(E_gpa, rho, t):
    E = E_gpa * 1e3                    # N/mm^2
    I = w * t**3 / 12.0                # mm^4
    k = 3 * E * I / ell**3             # N/mm
    d = F / k                          # mm
    m_beam = rho * (w * t * ell) * 1e-9
    m_eff = 33 / 140 * m_beam + m_tip
    fn = math.sqrt(k * 1e3 / m_eff) / (2 * math.pi)
    return d, m_beam, fn

print("Indices and same-section comparison (t = 12 mm)")
print(f"{'Material':<18s} {'E/rho':>6s} {'E^1/3/rho':>10s} {'mass g':>7s} {'defl mm':>8s} {'fn Hz':>6s}")
for n, (E, rho, a) in mats.items():
    d, mb, fn = beam(E, rho, t_ref)
    print(f"{n:<18s} {E*1e9/rho/1e6:6.1f} {E**(1/3)/(rho/1000):10.2f} {mb*1000:7.1f} {d:8.3f} {fn:6.0f}")

print("\nEqual-mass comparison (width fixed, depth scaled by 1/density; mass = 6061 at 12 mm)")
print(f"{'Material':<18s} {'t mm':>6s} {'defl mm':>8s} {'fn Hz':>6s}")
for n, (E, rho, a) in mats.items():
    t = t_ref * rho_ref / rho
    d, mb, fn = beam(E, rho, t)
    print(f"{n:<18s} {t:6.2f} {d:8.3f} {fn:6.0f}")

print("\nThermal growth, 100 mm finger, dT = 40 K")
for n, (E, rho, a) in mats.items():
    print(f"{n:<18s} {a*1e-6*100*40:6.3f} mm")

# ---------- Part B: pad selection ----------
m, a_max, S = 1.2, 8.0, 2.5
A_pad = 25.0 * 20.0                    # mm^2 per finger
load = m * (G + a_max)
p_allow = 0.30                         # MPa, assumed allowable on painted surface
pads = [                               # name, mu dry, E0 MPa
    ("POM",              0.20, 3000.0),
    ("Polyurethane 80A", 0.50, 9.4),
    ("Polyurethane 70A", 0.55, 5.5),
    ("Silicone 60A",     0.80, 3.6),
]
print(f"\nWeight and inertia load m(g+a) = {load:.2f} N; S*load = {S*load:.1f} N")
print(f"{'Pad':<18s} {'mu':>4s} {'F dry N':>8s} {'p dry MPa':>10s} {'F oily N':>9s} {'p oily MPa':>11s}")
for n, mu, E0 in pads:
    Fd = S * load / mu
    Fo = S * load / (mu / 2.0)
    print(f"{n:<18s} {mu:4.2f} {Fd:8.1f} {Fd/2/A_pad:10.3f} {Fo:9.1f} {Fo/2/A_pad:11.3f}")

print("\nElastomer pad deflection at dry grip force (per finger)")
for n, mu, E0 in pads[1:]:
    Fd = S * load / mu
    Ff = Fd / 2
    for tp in (2.0, 6.0):
        Sf = A_pad / (2 * (25.0 + 20.0) * tp)
        Ec = E0 * (1 + 2 * Sf**2)
        d = Ff * tp / (Ec * A_pad)
        print(f"{n:<18s} t={tp:3.0f} mm  S_f={Sf:4.2f}  E_c={Ec:6.1f} MPa  delta={d:.4f} mm")

# ---------- Coating growth ----------
print("\nCoating dimensional growth on a 40 mm gap (both faces)")
for name, thk, frac in (("Hard anodize 50 um (half builds out)", 50.0, 0.5),
                        ("Electroless nickel 20 um", 20.0, 1.0),
                        ("PVD TiN 3 um", 3.0, 1.0)):
    print(f"{name:<38s} gap change = {2*thk*frac/1000:.3f} mm")
```

**Output**

```plaintext
Indices and same-section comparison (t = 12 mm)
Material            E/rho E^1/3/rho  mass g  defl mm  fn Hz
Aluminum 6061        25.6       1.52    64.8    0.103    817
Aluminum 7075        25.5       1.48    67.4    0.099    828
Steel (4140)         26.8       0.76   188.4    0.034   1153
Stainless 316L       24.1       0.72   192.0    0.037   1100
Ti-6Al-4V            25.7       1.09   106.3    0.062    968
CFRP (quasi-iso)     35.5       2.45    37.2    0.129    776
PEEK                  2.7       1.16    31.7    1.975    201
POM                   2.1       1.02    33.8    2.370    183
PA12 (printed)        1.7       1.18    24.2    4.183    141

Equal-mass comparison (width fixed, depth scaled by 1/density; mass = 6061 at 12 mm)
Material             t mm  defl mm  fn Hz
Aluminum 6061       12.00    0.103    817
Aluminum 7075       11.53    0.112    784
Steel (4140)         4.13    0.832    287
Stainless 316L       4.05    0.958    268
Ti-6Al-4V            7.31    0.276    499
CFRP (quasi-iso)    20.90    0.024   1676
PEEK                24.55    0.231    546
POM                 22.98    0.338    451
PA12 (printed)      32.08    0.219    560

Thermal growth, 100 mm finger, dT = 40 K
Aluminum 6061        0.094 mm
Aluminum 7075        0.094 mm
Steel (4140)         0.048 mm
Stainless 316L       0.064 mm
Ti-6Al-4V            0.034 mm
CFRP (quasi-iso)     0.008 mm
PEEK                 0.188 mm
POM                  0.440 mm
PA12 (printed)       0.400 mm

Weight and inertia load m(g+a) = 21.37 N; S*load = 53.4 N
Pad                  mu  F dry N  p dry MPa  F oily N  p oily MPa
POM                0.20    267.2      0.267     534.3       0.534
Polyurethane 80A   0.50    106.9      0.107     213.7       0.214
Polyurethane 70A   0.55     97.1      0.097     194.3       0.194
Silicone 60A       0.80     66.8      0.067     133.6       0.134

Elastomer pad deflection at dry grip force (per finger)
Polyurethane 80A   t=  2 mm  S_f=2.78  E_c= 154.5 MPa  delta=0.0014 mm
Polyurethane 80A   t=  6 mm  S_f=0.93  E_c=  25.5 MPa  delta=0.0251 mm
Polyurethane 70A   t=  2 mm  S_f=2.78  E_c=  90.4 MPa  delta=0.0021 mm
Polyurethane 70A   t=  6 mm  S_f=0.93  E_c=  14.9 MPa  delta=0.0390 mm
Silicone 60A       t=  2 mm  S_f=2.78  E_c=  59.2 MPa  delta=0.0023 mm
Silicone 60A       t=  6 mm  S_f=0.93  E_c=   9.8 MPa  delta=0.0410 mm

Coating dimensional growth on a 40 mm gap (both faces)
Hard anodize 50 um (half builds out)   gap change = 0.050 mm
Electroless nickel 20 um               gap change = 0.040 mm
PVD TiN 3 um                           gap change = 0.006 mm
```

Interpretation:

- **Same section.** Steel deflects 0.034 mm against 0.103 mm for aluminum 6061, so it is about three times stiffer, but it is also about 2.9 times heavier (188 g against 65 g). Because $E/\rho$ is nearly equal (26.8 and 25.6), the natural frequency differs only moderately (1153 Hz against 817 Hz).
- **Equal mass.** When depth can grow, light materials win. CFRP at 20.9 mm depth deflects 0.024 mm, while steel limited to 4.1 mm deflects 0.832 mm. The result assumes the envelope permits the deeper section. Polymers need 23 to 32 mm of depth to approach metal performance, which rarely fits.
- **Polymers.** At the same 12 mm section, PEEK, POM and PA12 deflect 2 to 4 mm, which is 20 to 40 times the aluminum value. Use them for pads, tips and light inserts, supported by a metal body.
- **Thermal growth.** POM grows 0.44 mm over 100 mm at 40 K, nearly five times aluminum's 0.094 mm. Hot or temperature-cycled applications need either low-CTE materials or a joint that accommodates differential expansion.
- **Pad force.** With a weight and inertia load of 21.4 N, POM at $\mu = 0.20$ needs 267 N total (0.267 MPa), while polyurethane 80A at $\mu = 0.50$ needs 107 N (0.107 MPa). With oil halving friction, POM needs 534 N and reaches 0.534 MPa, which exceeds the assumed 0.30 MPa allowable. Both polyurethane grades stay below it. Silicone 60A gives the lowest force, but silicone transfer can contaminate paint processes, so the application may prohibit it.
- **Pad stiffness.** A 2 mm pad deflects about 0.002 mm, while a 6 mm pad deflects 0.025 to 0.041 mm, roughly 17 times more. Thin pads preserve position repeatability. The $E_c$ estimate is approximate [Inference], and the friction values are assumed. Measure the real pairing.
- **Coating growth.** A 50 µm hard anodize changes a 40 mm gap by 0.050 mm and 20 µm of electroless nickel by 0.040 mm. A 3 µm PVD film changes it by 0.006 mm. Datum faces and the closed gap must account for these changes.
- **Gripper limits still apply.** The higher grip force required by a low-friction pad raises the jaw-guide moment, and a heavier finger raises the inertial moment. Both must pass the gripper's finger-mass, finger-length and combined-load limits.

### Testing and Qualification

1. **Friction.** Measure with the real part, real pad and expected contamination. Use a pull test with a force gauge ($\mu = F_{pull}/N$) or a tilting-plane test ($\mu = \tan\theta$ at the onset of sliding). Test dry, oily and worn conditions.
2. **Hardness and modulus.** Check Shore hardness of elastomers (for example ASTM D2240 or ISO 48-4) and coating hardness by microhardness (for example ISO 6507).
3. **Abrasion and wear.** Use standard abrasion tests (for example ISO 4649) or pin-on-disk tribometry (for example ASTM G99) as screening, then run application-representative cycle tests.
4. **Compression set and creep.** Test elastomers (for example ASTM D395) and polymers under the real load and temperature.
5. **Coating adhesion and corrosion.** Use indentation or scratch adhesion tests (for example VDI 3198 for hard coatings) and corrosion tests (for example ASTM B117 salt spray) where relevant.
6. **Cleanliness and electrical properties.** Check particle shedding, outgassing (for example ASTM E595) and surface resistance (for example ANSI/ESD STM11.11) where required.
7. **Application validation.** Run the robot at maximum acceleration and at emergency stop with a real or dummy part, and confirm no slip, marking or residue. Inspect after a defined cycle count.

Standards and editions vary. Verify the applicable ones for the project.

### Failure Modes and Diagnostics

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Part slips | Contaminated or worn pad; friction lower than assumed | Measure friction; clean or replace; raise $S$ or change pad |
| Part marked or dented | Serration, grit or pressure too high | Increase contact area; use softer pad; reduce force |
| Residue on part | Pad transfer, silicone, release agent, incompatible elastomer | Change material; check regulatory and process constraints |
| Pad peels | Adhesive-only bond; peel loading; solvent attack | Add mechanical retention; revise bonding process |
| Pad thins or loses force over time | Creep or compression set | Check material; use thinner pad; apply force control |
| Position error varies | Thick or soft pad; thermal growth | Reduce thickness; use stiffer pad; control temperature |
| Finger bends or vibrates | Low stiffness; polymer body; long overhang | Deeper section; stiffer material; shorter finger |
| Coating flakes or cracks | Soft substrate; poor adhesion; edge brittleness | Change coating or substrate; add edge radii |
| Corrosion at joint | Galvanic coupling; crevice | Isolate; coat; seal; change material pairing |
| Finger loosens | Polymer creep at screw seat; thermal cycling | Use metal inserts; locking method; check CTE mismatch |
| Particle or contamination issues | Pad shedding; porous material | Use dense low-particle material; clean or seal |
| Static discharge damage | Insulating pad | Use dissipative grade; verify resistance after wear |

### Common Mistakes

- Taking catalog friction values for the pad and ignoring contamination, wear and the real part surface.
- Choosing a polymer finger body because it is light and then finding it too flexible.
- Choosing a thick elastomer pad and expecting repeatable position.
- Adding a hard, low-friction coating to a gripping surface and losing grip.
- Forgetting that coating growth changes the closed gap and datum dimensions.
- Using silicone, or silicone-based lubricants, in a paint-shop environment.
- Relying on adhesive alone to hold a pad against shear and peel loads.
- Using polyester-based polyurethane in hot, humid conditions where hydrolysis can occur.
- Mixing aluminum and stainless without addressing galvanic and galling effects.
- Ignoring thermal expansion of polymer fingers and pads on hot parts.
- Specifying "hard coating" on the drawing without thickness, hardness, adhesion and masking requirements.
- Overlooking the gripper's finger-mass, finger-length and combined-load limits when changing to a heavier material.

**Conclusion**

Finger material selection is a layered engineering decision. The body is chosen for stiffness, mass, thermal behavior and environment, and its merit index depends on whether section depth can grow. The surface treatment protects the finger from wear and corrosion, with dimensional consequences that must be controlled. The pad sets friction, compliance and surface safety, and its effective friction depends on the whole pairing and on contamination, so grip force and contact pressure must be calculated with a realistic contamination factor. Thin, wide pads preserve position, while thick, soft ones trade repeatability for conformity. Environmental and regulatory constraints often decide the material class before mechanics do. The gripper's own limits, together with measured friction, wear and slip tests on real parts, take precedence over generic values.

**Related Topics**

- Gripper size selection and finger load limits
- Custom finger design and jaw interfaces
- Soft jaws, form-fitting inserts, and V-groove fingers
- Friction measurement methods and contamination testing
- Contact stress and allowable pressure on finished and painted surfaces
- Elastomer selection: compression set, hydrolysis and chemical compatibility
- Surface engineering: PVD, DLC, thermal spray and plating processes
- Additive manufacturing of fingers: polymer and metal processes
- Cleanroom, ESD and food-grade gripper design
- High-temperature gripping and thermal isolation
- Quick-change finger systems and pad replacement planning
- Wear monitoring and preventive maintenance of gripper fingers