## Dissimilar Metal Joining in Additive Processes


### Definition and Scope

**Dissimilar metal joining in additive manufacturing (AM)** is the creation of metallurgical or mechanical bonds between two or more metals or alloys of different chemical composition, either inside a single build or between an AM part and a conventionally made part. It underpins **multimaterial AM** and **functionally graded additive manufacturing (FGAM)**, the deliberate spatial variation of composition or microstructure through a part.

Four situations fall under this topic:

- **In-build bimetallic or multimetallic parts:** one metal is deposited directly on, or beside, another during the same build (for example, a copper alloy liner and a nickel-alloy jacket).
- **Compositionally graded transitions:** the feed composition changes gradually or in steps from one alloy to another.
- **AM-on-substrate joints:** AM material is built onto a wrought, cast, or previously printed substrate of a different alloy (cladding, repair, hybrid manufacturing).
- **Post-AM joining:** welding, brazing, or diffusion bonding of AM parts of different metals.

The central question is the same in each case. Can the two metals be brought into intimate contact, at a useful interface, without forming brittle phases, cracks, voids, or unacceptable residual stress?

**Key Points**

- A dissimilar joint combines two sets of physical properties (melting point, conductivity, thermal expansion, laser absorptivity) with one shared thermal history, so the process window is narrower than for either metal alone.
- The decisive factor is usually the **phase equilibria of the metal pair**: whether they form solid solutions, brittle intermetallic compounds (IMCs), or separate liquids.
- Joint design therefore combines thermodynamics (phase diagrams, CALPHAD), thermomechanics (expansion mismatch, residual stress), and process control (dilution, mixing, heat input).

### Motivation and Value

| Driver | Example |
| --- | --- |
| Local property optimization | High-conductivity copper alloy for heat extraction, high-strength nickel alloy for structure |
| Mass and cost reduction | Expensive alloy only where needed (wear surface, corrosion layer, hot face) |
| Part consolidation | Removes bolted, brazed, or explosion-welded transition joints |
| Thermal management | Conformal cooling in tooling, regenerative cooling in rocket combustion chambers |
| Corrosion or wear resistance | Corrosion-resistant overlay on a low-alloy substrate |
| Reduced thermal-stress failure | Graded transition between metals of different expansion |
| Repair and remanufacture | Depositing a compatible alloy on a worn component |

Representative applications include:

- **Liquid rocket engines:** NASA Marshall Space Flight Center has published work on bimetallic combustion chamber and nozzle structures, combining copper-alloy liners (GRCop family) with nickel-alloy (Inconel 625) outer structures made by directed energy deposition (DED).
- **Injection and die-casting tooling:** hard tool steel with copper-alloy inserts for conformal, high-conductivity cooling.
- **Transition joints:** aluminum-to-steel or aluminum-to-copper transitions in cryogenic, marine, and electrical systems.
- **Nuclear fusion components:** tungsten or refractory plasma-facing materials joined to steel or copper heat sinks through graded interlayers (research stage).
- **Electrical conductors:** aluminum-copper busbars and terminals.

### Fundamental Challenges

#### Physical Property Mismatch

| Property (approximate, room temperature unless noted) | Copper | Aluminum alloys | 316L stainless | Inconel 625 | Ti-6Al-4V |
| --- | --- | --- | --- | --- | --- |
| Density (g/cm³) | 8.96 | about 2.7 | about 7.9–8.0 | about 8.44 | about 4.43 |
| Melting point or range (°C) | about 1085 (pure) | about 570–660 | about 1375–1400 | about 1290–1350 | about 1600–1660 |
| Thermal conductivity (W/m·K) | about 390 (pure) | about 100–240 | about 14–16 | about 10 | about 7 |
| CTE (µm/m·K) | about 17 | about 21–24 | about 16 | about 13 | about 8.6–9 |
| Laser absorptivity at ~1 µm (bulk, qualitative) | very low | low | moderate | moderate | moderate |

These are representative handbook-order values. Actual values depend on alloy, temperature, and AM microstructure.

Consequences of the mismatch:

- **Different melt-pool behavior:** a high-conductivity metal draws heat away from the melt pool, while a low-conductivity metal retains it. One parameter set rarely suits both.
- **Reflectivity:** copper and aluminum reflect most near-infrared (about 1 µm) laser light when solid. Green (about 515 nm) and blue (about 450 nm) lasers raise copper absorption considerably, and green-laser powder-bed systems for copper are commercially offered.
- **Expansion mismatch:** differential contraction on cooling loads the interface (quantified in a later section).
- **Density mismatch:** it changes the relation between volume-based feed rates and mass-based composition, and drives segregation in melt pools.
- **Volatile elements:** zinc, magnesium, and some alloying elements evaporate preferentially in high-energy melt pools, shifting composition.

#### Metallurgical Mismatch

Mixing in the melt pool, diffusion during reheating, and repeated thermal cycles all place the two metals in contact at high temperature. The outcomes depend on the system.

| Equilibrium Behavior | Effect on the Joint | Examples |
| --- | --- | --- |
| Continuous solid solution | Favorable; gradients are metallurgically simple | Ni–Cu, Fe–Ni (austenite), Cu–Ni–Fe over wide ranges |
| Limited solubility with ductile phases | Acceptable if phase fractions are controlled | Many Cu alloys on Ni alloys |
| Brittle intermetallic compounds | Cracking, low ductility, poor fatigue | Fe–Ti, Fe–Al, Cu–Al, Ni–Ti, Ti–Al |
| Liquid miscibility gap | Liquid separates into two phases, causing segregation and hot cracking | Fe–Cu |
| Eutectics with low melting point | Liquation, hot cracking | Several Ti–Fe, Al–Cu, Al–Fe combinations |
| Embrittling secondary phases | Embrittlement during heat treatment or service | σ phase in Fe–Cr rich zones; Laves phases in Ni–Nb, Fe–Nb systems |

#### Representative Intermetallic Systems

| System | Representative Phases | Typical Consequence |
| --- | --- | --- |
| Fe–Ti | FeTi, Fe₂Ti (plus ternary and σ-type phases when Cr, Ni, or Mo are present) | Hard, brittle layers; severe cracking in direct Ti-alloy-to-steel joints |
| Fe–Al | Fe₃Al, FeAl, Fe₂Al₅, FeAl₃ | Al-rich phases are very brittle; thin layers can be tolerated |
| Cu–Al | Al₂Cu, AlCu, Al₄Cu₉ | Brittle, higher electrical resistivity, Kirkendall voids |
| Ni–Ti | Ni₃Ti, NiTi, NiTi₂ | Brittle layers; cracking in direct joints |
| Ti–Al | Ti₃Al, TiAl, TiAl₃ | TiAl₃ is brittle |
| Fe–Cu | No stable IMC; liquid miscibility gap | Fe-rich and Cu-rich segregation, hot cracking, copper penetration into steel grain boundaries |
| Ni–Cu | None; complete solid solution | Favorable; widely used as a bridge |

Phase names and formation temperatures should be confirmed against current phase diagram assessments for the exact composition.

**Key Points**

- Always inspect the binary and ternary phase diagrams, and then multicomponent calculations, for the metals and their alloying elements. Commercial alloys contain minor elements (Cr, Mo, Nb, V) that open additional phase fields.
- An interface that is sound in a binary diagram can fail in practice because of ternary or higher-order phases.

### Interface Architectures

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 370" width="100%" role="img">
<title>Interface Architectures for Dissimilar Metal Joints (svg_diagram)</title>
<rect width="700" height="370" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Interface Architectures for Dissimilar Metal Joints (svg_diagram)</text>
<text x="100" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">1. Abrupt</text>
<text x="265" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">2. Stepped</text>
<text x="430" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">3. Continuous gradient</text>
<text x="595" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">4. Buffer interlayer</text>
<line x1="40" y1="60" x2="40" y2="260" stroke="#555555" stroke-width="1.5" />
<line x1="40" y1="260" x2="160" y2="260" stroke="#555555" stroke-width="1.5" />
<polyline points="40,260 40,160 160,160 160,60" fill="none" stroke="#2874a6" stroke-width="3" stroke-linejoin="round" />
<line x1="205" y1="60" x2="205" y2="260" stroke="#555555" stroke-width="1.5" />
<line x1="205" y1="260" x2="325" y2="260" stroke="#555555" stroke-width="1.5" />
<polyline points="205,260 205,210 245,210 245,160 285,160 285,110 325,110 325,60" fill="none" stroke="#2874a6" stroke-width="3" stroke-linejoin="round" />
<line x1="370" y1="60" x2="370" y2="260" stroke="#555555" stroke-width="1.5" />
<line x1="370" y1="260" x2="490" y2="260" stroke="#555555" stroke-width="1.5" />
<polyline points="370,260 370,200 490,100 490,60" fill="none" stroke="#2874a6" stroke-width="3" stroke-linejoin="round" />
<rect x="535" y="60" width="120" height="70" fill="#aed6f1" stroke="#555555" />
<rect x="535" y="130" width="120" height="40" fill="#f5b041" stroke="#555555" />
<rect x="535" y="170" width="120" height="90" fill="#d9d9d9" stroke="#555555" />
<text x="595" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">B</text>
<text x="595" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">C</text>
<text x="595" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">A</text>
<text x="22" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222" transform="rotate(-90 22 165)">build height z</text>
<text x="40" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">0</text>
<text x="160" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">1</text>
<text x="100" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">fraction of B</text>
<text x="205" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">0</text>
<text x="325" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">1</text>
<text x="265" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">fraction of B</text>
<text x="370" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">0</text>
<text x="490" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">1</text>
<text x="430" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">fraction of B</text>
<text x="595" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">layer stack</text>
<text x="40" y="318" font-family="Arial, sans-serif" font-size="12" fill="#222222">1 - Sharp composition step: all mismatch (CTE, phases) is concentrated at one plane</text>
<text x="40" y="336" font-family="Arial, sans-serif" font-size="12" fill="#222222">2 - Discrete steps: mismatch is spread over several interfaces, each needing its own parameters</text>
<text x="40" y="354" font-family="Arial, sans-serif" font-size="12" fill="#222222">3 - Continuous gradient: smoothest change; needs multi-feeder control and a verified phase path. 4 - Buffer C blocks direct A-B reaction but adds two interfaces</text>
</svg>

| Architecture | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Abrupt interface | Metal B deposited directly on metal A | Simple; short transition; no special feeders | Highest stress and IMC risk for incompatible pairs |
| Stepped gradient | Several layers with fixed intermediate compositions | Works with premixed powders or wires; mismatch is spread out | Each step adds an interface; parameters need retuning |
| Continuous gradient | Composition varies smoothly with build height or position | Gentlest property change; supports CALPHAD-designed paths | Needs multi-hopper feeding, mixing control, and calibration |
| Buffer interlayer | A third metal compatible with both A and B | Blocks direct A–B reactions; adds ductility | Two new interfaces; the buffer must fit the service environment |
| Mechanical interlock | Dovetails, lattices, or re-entrant features lock the metals together | Works where metallurgical bonding fails | Does not provide a hermetic or thermally efficient bond by itself |
| Solid-state bond | Bond formed below the melting point | Avoids melt-pool IMCs | Limited geometry and metal combinations; bond quality depends on surface condition |

The **interlayer** concept is often combined with a gradient: a thin buffer is introduced and the composition ramps into it from both sides.

### Process Routes

| Process Route | Joint Formation | Melting? | Notes |
| --- | --- | --- | --- |
| Laser-powder DED (LENS, laser cladding) | Powder streams from several hoppers into one melt pool | Yes | Most developed route for graded and bimetallic parts; layers about 0.2–1 mm |
| Wire-arc / twin-wire DED (WAAM) | One or two wires fed into an arc | Yes | Large parts; in-situ alloying possible; high heat input |
| Electron-beam wire DED | Wire fed into a vacuum electron-beam melt pool | Yes | Vacuum helps with reactive metals; larger meltpool |
| Laser powder bed fusion (L-PBF) | Two or more powders deposited in each layer | Yes | Needs special recoater or selective powder deposition; lateral and vertical interfaces possible |
| Electron-beam powder bed fusion | As above, in vacuum at elevated temperature | Yes | Multimaterial capability is rare [Unverified: varies by machine] |
| Ultrasonic additive manufacturing (UAM) | Foils bonded by ultrasonic vibration under pressure | No | Typically near room to moderately elevated temperature; bonding occurs by plastic deformation |
| Cold spray additive manufacturing | Particles accelerated at supersonic speed deform on impact | No | Gas, particle velocity, and substrate determine bonding |
| Additive friction stir deposition (AFSD) | A consumable rod is forged by a rotating tool | No (solid state) | Large deposits; thermomechanical bond |
| Binder jetting, metal extrusion (bound metal), metal injection co-sintering | Green parts of two feedstocks are sintered together | No (solid-state sintering) | Shrinkage and CTE mismatch are dominant problems |
| Post-AM joining | Welding, brazing, diffusion bonding of printed parts | Varies | Allows use of mature joining practice; interface may need AM-compatible surface preparation |

#### Directed Energy Deposition

DED is the most flexible route for dissimilar metals because composition can be changed continuously by metering the powder feeders. Practical points:

- **Composition control:** independent hoppers with mass-flow sensors feed a mixer or coaxial nozzle. Powder transport through tubes causes a time delay between the commanded and delivered composition (see composition control below).
- **Dilution:** the melt pool of each new layer remelts a fraction of the layer beneath, which sets how fast composition can change.
- **Deposition strategy:** interface perpendicular to the build direction (horizontal layers) is the common case. Vertical or inclined interfaces need path planning with a material change along the track.
- **Preheating and interpass control:** reduce thermal gradients and cracking in brittle compositions, at the cost of coarser microstructure.

#### Powder Bed Fusion

Powder bed multimaterial builds face three issues:

1. **Powder delivery:** a standard recoater spreads a single powder. Multimaterial systems use segmented hoppers, ultrasonic or vibrating nozzle depositors, vacuum-based pick-up, or other selective deposition, and each approach has a limited resolution.
2. **Cross-contamination:** loose powder at the interface mixes. Mixed powder is difficult to recover and usually not reusable as virgin feedstock.
3. **Parameter conflict:** one layer may contain two metals that need different energy densities. A common compromise is to run each region with its own parameters, using separate scan vectors per material.

The volumetric energy density is:

$$E_v=\frac{P}{v\,h\,t}$$

where $P$ is laser power, $v$ scan speed, $h$ hatch spacing, and $t$ layer thickness. Optimal $E_v$ values differ strongly between copper, steel, and titanium alloys because of absorptivity and conductivity differences, so each region needs its own validated window.

#### Solid-State Routes

**Ultrasonic additive manufacturing (UAM)** bonds metal foils (often 100–150 µm thick) with an ultrasonic sonotrode (typically 20 kHz). Oscillatory shear disrupts surface oxide films and creates metal-to-metal contact, so no bulk melting occurs. The process can join metals that form brittle IMCs during fusion (for example aluminum to copper, titanium, or steel), and it is also used to embed fibers and sensors. Typical constraints are limited geometry (foil-based, followed by machining) and bond quality that depends on surface roughness, foil hardness, and process pressure.

**Cold spray** accelerates particles to several hundred m/s (up to about 1000 m/s depending on gas and conditions), and bonding occurs when particles exceed a **critical velocity** at which adiabatic shear instability disrupts oxide films. The critical velocity depends on material density, strength, melting point, and particle temperature, so a hard metal on a soft metal typically bonds differently from the reverse. Cold spray gives a low-heat-input route for dissimilar metals, but deposits often need post-process heat treatment or hot isostatic pressing for full density and ductility [Unverified: depends on material and spray conditions].

**Additive friction stir deposition (AFSD)** feeds a solid rod through a rotating tool, which softens and forges the material onto the substrate. It reaches high deposition rates in aluminum, copper, and steels, and joint formation depends on frictional heating and severe plastic deformation rather than melting.

#### Sintering-Based Routes

In binder jetting and bound-metal extrusion, two green materials are co-sintered. The linear sintering shrinkage for isotropic densification is approximately:

$$\varepsilon_s=1-\left(\frac{\rho_g}{\rho_s}\right)^{1/3}$$

where $\rho_g$ and $\rho_s$ are the relative densities (fractions of theoretical density) in the green and sintered states.

**Example**

Material A has a green relative density of 0.55 and Material B 0.62, and both sinter to 0.99.

$$\varepsilon_A=1-\left(\frac{0.55}{0.99}\right)^{1/3}\approx0.178,\qquad \varepsilon_B=1-\left(\frac{0.62}{0.99}\right)^{1/3}\approx0.144$$

For a 50 mm green dimension, the sintered sizes are about 41.1 mm (A) and 42.8 mm (B), a mismatch near 1.7 mm. A mismatch of this size warps, cracks, or debonds the joint, so co-sintered pairs need shrinkage matching. Matching is done by adjusting powder size, solids loading, and sintering profile so both materials densify over similar temperature ranges. Thermal expansion mismatch during cooling adds a second source of stress.

### Selecting a Joining Strategy

```mermaid
flowchart TD
    A["Define metal pair A and B and service requirements"] --> B["Check binary and ternary phase diagrams"]
    B --> C{"Brittle IMCs or miscibility gap?"}
    C -- "No: solid solution or ductile phases" --> D["Direct joint or short stepped gradient"]
    C -- "Yes" --> E{"Can melting be avoided?"}
    E -- "Yes" --> F["Solid-state route: UAM, cold spray, AFSD, diffusion bonding"]
    E -- "No" --> G{"Compatible buffer metal available?"}
    G -- "Yes" --> H["Buffer interlayer, e.g. Ni, V, Nb, Cu"]
    G -- "No" --> I["CALPHAD-designed gradient path avoiding brittle phase fields"]
    D --> J["Select AM process and parameter windows"]
    F --> J
    H --> J
    I --> J
    J --> K["Coupon trials: walls, cubes, tensile blocks across interface"]
    K --> L{"Meets bond strength, crack, and corrosion criteria?"}
    L -- "No" --> B
    L -- "Yes" --> M["Freeze process and define monitoring and inspection plan"]
```

### Compatibility of Common Metal Pairs

| Pair | Main Metallurgical Issue | Typical Mitigation | Typical Process |
| --- | --- | --- | --- |
| Copper alloy / nickel alloy (e.g., GRCop / Inconel 625) | Ni–Cu is fully soluble, so metallurgy is favorable; challenges are copper's reflectivity and conductivity, and dissolution of strengthening phases | Parameter tuning; copper deposited with high-absorption wavelength or higher power; graded Ni–Cu transition | DED, L-PBF with green laser |
| Copper alloy / stainless steel | Fe–Cu liquid miscibility gap; copper penetration into steel grain boundaries; hot cracking | Nickel interlayer or Ni-rich gradient; low heat input; deposit sequence chosen by trial | DED, L-PBF |
| Ti-6Al-4V / stainless steel | Fe–Ti and Fe–Ti–Cr IMCs; severe cracking in direct joints | Interlayers or gradient paths through elements such as V, Nb, Cu, or Ni, selected from phase calculations; solid-state alternatives | DED, UAM, diffusion bonding |
| Ti-6Al-4V / nickel superalloy | Ni–Ti IMCs (Ni₃Ti, NiTi₂) | Gradient or interlayer design (e.g., Nb, V); experimental trials | DED |
| Aluminum alloy / steel | Fe–Al IMCs (Fe₂Al₅, FeAl₃); wide melting-point gap | Solid-state routes; low heat input; Ni or Zn interlayers in conventional welding | UAM, cold spray, AFSD, WAAM with control |
| Aluminum alloy / copper | Al–Cu IMCs, Kirkendall voids, galvanic corrosion | Solid-state bonding; thin controlled interface | UAM, cold spray, AFSD |
| 316L stainless / nickel superalloy (e.g., Inconel 718) | Generally compatible; Nb segregation and Laves phase in superalloy | Control of dilution and heat treatment | DED, L-PBF |
| Tool steel / maraging or precipitation-hardening steel | Compatible metallurgy; differences in martensite transformation and hardening response | Matched heat treatment; control of interface carbon and nickel content | DED, L-PBF |
| Tungsten or refractory metal / steel or copper | Large CTE and melting-point mismatch; W–Cu immiscibility | Graded interlayers (e.g., V, Ta, Ni) and solid-state methods; research stage | DED, powder-based sintering, cold spray |

Examples of mitigation come from published case studies and vary with exact composition, so every pair must be qualified experimentally.

### Gradient Path Design

A compositional gradient is a path through a composition space. In a binary system the path is a line, but in practice it crosses ternary or higher-order sections because commercial alloys and interlayers contain several elements. The goal is to choose a path that avoids brittle phase fields.

```mermaid
flowchart LR
    A["Select end-member alloys A and B"] --> B["Compute equilibrium and Scheil phase maps with CALPHAD"]
    B --> C["Identify brittle phases and low-melting regions"]
    C --> D["Choose path: direct, via interlayer, or around forbidden regions"]
    D --> E["Convert composition path to feed ratios and layer plan"]
    E --> F["Build gradient coupons"]
    F --> G["Characterize: SEM/EDS, XRD, hardness, tensile across interface"]
    G --> H{"Matches predicted phases and properties?"}
    H -- "No" --> I["Update thermodynamic model or path"]
    I --> D
    H -- "Yes" --> J["Scale to part geometry"]
```

Key design steps:

1. **Compute phase maps.** Use CALPHAD software (such as Thermo-Calc, Pandat, FactSage, or the open-source pycalphad with a suitable thermodynamic database) to calculate equilibrium phases along candidate paths. Scheil-Gulliver solidification calculations approximate the as-solidified phases of a rapidly cooled melt pool better than equilibrium does, though neither captures every non-equilibrium effect.
2. **Mark forbidden regions.** Identify compositions that contain brittle IMCs, form low-melting liquid, or lie in miscibility gaps.
3. **Select the path.** Route around these regions using intermediate elements or alloys, using as few steps and as short a gradient as the stress analysis allows.
4. **Convert to feed settings.** Translate composition to feed ratios, accounting for powder density and melt pool dilution.
5. **Validate.** Build test walls, characterize phases, and compare with predictions.

Thermodynamic databases are accurate only within the composition and temperature range for which they were assessed, and predictions for multicomponent, non-equilibrium AM conditions are approximate [Inference: based on the known limits of CALPHAD databases outside their assessed ranges].

#### Converting Volume Feed to Mass Composition

When two powders are fed by volumetric feeders, the mass fraction of component B in the deposit (assuming full capture efficiency of both) is:

$$w_B=\frac{f_B\rho_B}{f_B\rho_B+(1-f_B)\rho_A}$$

with $f_B$ the volume fraction of B and $\rho$ the density. Capture efficiency differs between powders (particle size, density, and flow behavior differ), so the actual deposit composition must be measured and the feed schedule corrected.

**Example**

A gradient from 316L ($\rho_A=7.99\ \text{g/cm}^3$) to Ti-6Al-4V ($\rho_B=4.43\ \text{g/cm}^3$) is planned in six volumetric steps.

```python
rho_a, rho_b = 7.99, 4.43   # g/cm^3: 316L, Ti-6Al-4V

def mass_fraction_b(f_b):
    num = f_b * rho_b
    return num / (num + (1.0 - f_b) * rho_a)

for i in range(6):
    f = i / 5
    w = mass_fraction_b(f)
    print(f"f_Ti64={f:.1f} -> w_Ti64={w*100:5.1f} wt%")
```

**Output**

```plaintext
f_Ti64=0.0 -> w_Ti64=  0.0 wt%
f_Ti64=0.2 -> w_Ti64= 12.2 wt%
f_Ti64=0.4 -> w_Ti64= 27.0 wt%
f_Ti64=0.6 -> w_Ti64= 45.4 wt%
f_Ti64=0.8 -> w_Ti64= 68.9 wt%
f_Ti64=1.0 -> w_Ti64=100.0 wt%
```

Equal volume steps give unequal mass steps because titanium is much less dense. The gradient is therefore not linear in mass, and equal phase-field spacing needs a schedule defined in mass or atomic fraction.

### Mixing, Dilution, and Composition Control

#### Dilution

The dilution of a deposited layer by the material beneath it can be estimated from composition measurements of a marker element. With $C_{meas}$ the measured concentration in the deposit, $C_{clad}$ the nominal concentration in the feedstock, and $C_{sub}$ the concentration in the substrate:

$$D=\frac{C_{meas}-C_{clad}}{C_{sub}-C_{clad}}$$

**Example**

A nickel-based first layer (nominally 0 wt% Fe) is deposited on 316L (about 65 wt% Fe). EDS measures 13 wt% Fe in the first layer.

```python
def dilution(c_meas, c_clad, c_sub):
    return (c_meas - c_clad) / (c_sub - c_clad)

print(f"{dilution(13.0, 0.0, 65.0):.2f}")
```

**Output**

```plaintext
0.20
```

The first layer is therefore about 20% substrate-derived. Layer-by-layer dilution accumulates, which means that the composition of the third or fourth layer differs from the feed composition, and a planned gradient must account for this by measuring each layer in a calibration build. Lower heat input generally lowers dilution but raises the risk of lack of fusion.

#### Powder Transport Delay and Gradient Lag

In multi-hopper DED, powder travels through tubing to the nozzle. If the effective transport time is $t_d$ and the scan speed is $v$, the composition arriving at the melt pool corresponds to a command issued earlier, so the deposited gradient lags the programmed one by the distance:

$$\Delta x=v\,t_d$$

**Example**

A 3 m delivery line with an effective powder transport velocity of 2 m/s gives $t_d=1.5\ \text{s}$. At a scan speed of 10 mm/s the lag is $\Delta x=15\ \text{mm}$. Powder travels more slowly than the carrier gas in practice, so real delays can be longer [Inference: based on typical gas-solid transport behavior]. The practical remedies are:

- start the feed change earlier by $t_d$ (delay compensation);
- shorten feed lines and keep carrier-gas flow constant;
- calibrate by depositing a step change and measuring the transition length by EDS.

```mermaid
flowchart LR
    P["Gradient recipe: composition vs height"] --> F["Multi-hopper feeder: independent mass flow"]
    F --> T["Transport line and carrier gas (delay)"]
    T --> N["Coaxial nozzle: powder mixing"]
    N --> M["Melt pool: mixing and solidification"]
    M --> S["Sensors: pyrometer, camera, optical emission"]
    S --> C["Controller: feed and power correction with delay compensation"]
    C --> F
    M --> D["Deposited graded layer"]
```

#### Melt Pool Mixing

Marangoni convection, driven by surface tension gradients, mixes the melt pool within milliseconds to seconds. Complete mixing is not guaranteed. Large density or viscosity differences, partially melted powder particles, and incomplete mixing leave compositional heterogeneity, such as unmelted particles of the higher-melting metal. Residual unmelted particles of the higher-melting component act as stress concentrators and nucleation sites for cracks.

### Thermal and Mechanical Mismatch

When two bonded metals cool through a temperature change $\Delta T$, the differential contraction produces a thermal mismatch strain $\varepsilon=\Delta\alpha\,\Delta T$. For a thin biaxially constrained layer, the elastic stress is approximately:

$$\sigma=\frac{E\,\Delta\alpha\,\Delta T}{1-\nu}$$

where $E$ is Young's modulus, $\nu$ is Poisson's ratio, and $\Delta\alpha$ is the CTE difference.

**Example**

Ti-6Al-4V ($\alpha\approx8.6\ \mu\text{m/m·K}$) bonded to 316L ($\alpha\approx16.0\ \mu\text{m/m·K}$), with $E=110\ \text{GPa}$, $\nu=0.3$, and $\Delta T=500\ \text{K}$:

```python
def mismatch_stress_mpa(e_gpa, nu, alpha1, alpha2, d_t):
    return e_gpa * 1e3 * abs(alpha1 - alpha2) * 1e-6 * d_t / (1 - nu)

print(round(mismatch_stress_mpa(110, 0.3, 8.6, 16.0, 500)))
```

**Output**

```plaintext
581
```

The 581 MPa figure is an elastic upper bound. Real stresses are lower because of yielding, creep, and stress relaxation during the build, but it shows that expansion mismatch alone can approach the yield strength of many alloys. The residual stress in AM parts also includes the process-induced stress from steep thermal gradients, which adds to the mismatch term.

Ways to reduce mismatch stress:

- **Graded transitions:** distribute $\Delta\alpha$ over a longer distance so strain per unit length falls.
- **Interlayers with intermediate CTE:** for example, nickel-based or iron-nickel alloys between titanium and austenitic steel.
- **Preheating and controlled cooling:** lower the effective $\Delta T$ and thermal gradients.
- **Stress-relief heat treatment:** needs a temperature suitable for both metals, which is often a compromise.
- **Geometry:** fillets and tapered transitions instead of sharp internal corners at the interface.

### Defects and Failure Mechanisms

| Defect / Failure | Typical Cause | Mitigation |
| --- | --- | --- |
| Cracking at or near the interface | Brittle IMCs, CTE mismatch, solidification stress | Re-route gradient path; use ductile buffer; preheat; reduce gradient steepness |
| Solidification (hot) cracking | Wide freezing range, low-melting eutectics, segregation | Modify composition; reduce heat input; control cooling rate |
| Liquation cracking | Partial melting of low-melting phases in the heat-affected zone | Avoid compositions with low-melting constituents; lower thermal load |
| Delamination | Weak or oxidized interface; large residual stress | Clean surfaces; inert atmosphere; improve fusion at first layer |
| Lack of fusion | High reflectivity or conductivity (Cu, Al); low energy input | Raise power or use shorter-wavelength laser; adjust scan strategy |
| Keyhole porosity | Excess energy, volatile elements | Reduce power or increase speed; correct for volatile loss |
| Kirkendall voids | Unequal diffusion rates across the interface (e.g., Cu–Al) | Limit time at temperature; use diffusion barrier |
| Composition error | Feed instability, transport lag, capture efficiency mismatch | Calibration builds, closed-loop feeders, EDS verification |
| Unmelted particles | Large melting-point gap, low energy | Adjust particle size, energy density, and mixing |
| Distortion | Mismatched shrinkage or CTE | Support design, symmetric build, stress relief |
| Liquid metal embrittlement | Molten or near-molten metal penetrating the grain boundaries of another (e.g., Cu in steel) | Avoid prolonged contact at high temperature; Ni interlayer |
| Galvanic corrosion in service | Electrochemical potential difference in electrolyte | Select compatible pair; coatings; avoid exposed interface |
| Embrittlement during heat treatment | IMC or σ phase growth | Choose heat treatment conditions compatible with both alloys |

Solidification cracking tendency can be compared across compositions using Kou's criterion, which uses the steepness of the temperature-versus-solid-fraction curve near the end of solidification:

$$\text{CSC}=\left|\frac{dT}{d\left(f_s^{1/2}\right)}\right|_{f_s^{1/2}\to1}$$

A larger value indicates higher cracking susceptibility. It is a screening indicator computed from thermodynamic solidification curves and does not replace experiment [Inference: criterion is a semi-empirical ranking tool].

### Interfacial Reaction Growth

For solid-state growth of an interfacial reaction layer (during heat treatment, hot isostatic pressing, service exposure, or solid-state bonding), the layer thickness commonly follows parabolic kinetics:

$$x^2=k\,t,\qquad k=k_0\exp\left(-\frac{Q}{RT}\right)$$

with $k_0$ a pre-exponential factor, $Q$ the activation energy, $R$ the gas constant, and $T$ the absolute temperature.

**Example**

Assume (as an illustrative value only) $k=1\times10^{-14}\ \text{m}^2/\text{s}$ at the exposure temperature and $t=10\ \text{s}$:

$$x=\sqrt{kt}=\sqrt{1\times10^{-13}\ \text{m}^2}\approx3.2\times10^{-7}\ \text{m}\approx0.32\ \mu\text{m}$$

Growth is strongly temperature dependent because of the exponential term, so an extended post-build heat treatment can thicken a brittle layer far more than the build itself did. In the melt pool, brittle phases form by solidification rather than by solid-state growth, so the parabolic law applies to later thermal exposure rather than to the initial deposition.

### Process Parameter Strategy

| Variable | Effect at a Dissimilar Interface | Strategy |
| --- | --- | --- |
| Laser power / energy density | Sets melt depth and dilution; each metal has a different optimum | Per-material windows; ramp or compromise at the first layers of the second metal |
| Scan speed / travel speed | Controls cooling rate and melt pool size | Faster travel lowers dilution and IMC time at temperature |
| Hatch spacing and overlap | Controls remelting and mixing at the lateral boundary | Increase overlap at interfaces to ensure bonding; verify with sections |
| Layer thickness | Sets thermal cycle count and dilution scale | Thinner layers give finer gradient resolution but more thermal cycles |
| Beam wavelength (copper, aluminum) | Absorptivity differs by orders of magnitude | Use shorter wavelengths or higher power; surface preparation |
| Substrate or powder bed preheat | Reduces thermal gradients and cracking | Balance against coarsening and IMC growth |
| Interpass temperature / dwell | Controls heat accumulation | Longer dwell reduces overheating, shorter dwell raises throughput |
| Shielding atmosphere | Oxidation of reactive metals (Ti, Al) | Argon with low oxygen; vacuum for EB processes |
| Build orientation | Interface plane relative to build direction changes loading and thermal path | Avoid interfaces in the plane of highest tensile loading |
| Scan strategy | Residual stress and texture | Rotating or island strategies; verify for each material |

In powder bed systems, the interface region needs special attention at three points: the first layer of the second powder over the first (fusion into the previous layer), the lateral boundary within a layer (overlap and cross-contamination), and the cleanup between layers (vacuum or brush removal of residual powder).

### Post-Processing

- **Stress relief:** each metal has its own ideal stress-relief temperature. Choose a cycle that does not trigger IMC growth, sensitization, or over-aging.
- **Hot isostatic pressing (HIP):** closes pores and may improve interface bonding through diffusion, but can also thicken brittle reaction layers and soften one of the alloys. Qualify the HIP cycle on interface coupons.
- **Solution and aging treatments:** a precipitation-hardening alloy may need a heat treatment that is harmful to its partner (for example, sensitizing a stainless steel or over-tempering a martensitic steel).
- **Machining:** differences in hardness and machinability across the interface lead to tool wear and surface-finish variation.
- **Surface treatment:** shot peening or laser peening introduces compressive stress near the surface but may not penetrate to the interface.
- **Coatings:** protective coatings can isolate the interface from corrosive media.

### Characterization and Testing

| Method | Information Obtained |
| --- | --- |
| Optical and scanning electron microscopy | Interface morphology, cracks, pores, unmelted particles |
| EDS / WDS line scans and maps; EPMA | Composition profile, interface width, dilution |
| X-ray diffraction | Phase identification, residual stress (surface) |
| EBSD | Grain structure, texture, phase maps |
| TEM | Nanoscale IMC identification and thickness |
| Microhardness traverse (e.g., Vickers) | Hardness profile; spikes indicate brittle phases |
| Nanoindentation | Local modulus and hardness across narrow graded zones |
| Tensile, shear, and bend tests across the interface | Bond strength, ductility, failure location |
| Digital image correlation | Strain distribution across the gradient during loading |
| Fatigue and fracture toughness tests | Service-relevant durability |
| X-ray or neutron diffraction, contour method, hole drilling | Residual stress distribution |
| Computed tomography | Internal cracks and voids |
| Thermal conductivity (laser flash), electrical resistivity | Functional performance of the joint |
| Corrosion testing (galvanic couple, immersion) | Service environment compatibility |

Useful quality indicators are interface width, maximum hardness jump, IMC layer thickness, crack density, and **joint efficiency**, the ratio of the interface strength to the strength of the weaker parent material.

No widely adopted standard specific to qualifying multimaterial metal AM interfaces is known [Inference: based on the lack of an established, dedicated standard]. Practice adapts conventional standards, for example ISO/ASTM 52900 for terminology, ASTM E8/E8M or ISO 6892-1 for tensile testing, and ASTM E384 or ISO 6507 for hardness testing, together with customer or program-specific requirements.

### In-Process Monitoring

- **Melt pool imaging and pyrometry:** detect instability from changing absorptivity or conductivity when the material changes.
- **Optical emission or laser-induced breakdown spectroscopy:** can track composition of the melt pool in DED [Unverified: calibration needed for each material system].
- **Thermography:** monitors interpass temperature and heat accumulation.
- **Powder mass-flow sensors:** closed-loop control of feeder output.
- **Acoustic emission:** may detect cracking events during the build [Unverified: reliability depends on setup].
- **Layer-wise imaging in powder bed systems:** identifies contamination and recoating defects.

### Modeling and Simulation

| Method | Purpose |
| --- | --- |
| CALPHAD (equilibrium and Scheil) | Phase prediction, gradient path design, solidification range |
| Diffusion modeling (e.g., DICTRA-type, finite-difference) | Interdiffusion and IMC growth during thermal exposure |
| Melt pool CFD | Mixing, Marangoni flow, dilution, porosity |
| Thermomechanical finite element analysis | Temperature history, residual stress, distortion |
| Phase-field modeling | Microstructure and interface evolution |
| Machine learning surrogates | Parameter optimization and defect prediction from process data [Inference: effectiveness depends on data volume and quality] |

These methods are often combined in an integrated computational materials engineering (ICME) workflow in which thermodynamic predictions set the gradient path, thermal models set the process window, and mechanical models check residual stress.

### Corrosion and Service Considerations

- **Galvanic coupling:** in the presence of an electrolyte, the less noble metal of a pair corrodes preferentially. A graded zone is a series of microscopic galvanic couples. Porosity and surface-connected defects raise the risk.
- **High-temperature exposure:** continued diffusion thickens reaction layers in service. Thermal cycling adds fatigue loading from the expansion mismatch.
- **Hydrogen and environmental embrittlement:** titanium–steel and similar joints can be susceptible depending on environment [Unverified: depends on alloy pair and conditions].
- **Thermal conductivity paths:** an IMC layer or pores at the interface can add thermal resistance, which matters for heat exchangers and cooled liners.

### Design Guidelines

- Choose the pair, interface location, and architecture early, because they determine which processes are feasible.
- Place interfaces away from stress concentrations and from the highest-load regions where possible.
- Use graded or tapered transitions and fillets in place of sharp steps.
- Add mechanical interlocking features (dovetails, re-entrant geometry) as a redundant mechanism if a metallurgical bond alone is not reliable.
- Keep the transition zone as short as stress allows, because long gradients take time and cost more and increase the number of interfaces.
- Design for inspection access: embedded interfaces are difficult to examine non-destructively.
- Specify heat treatment compatibility for both alloys at the start.
- Include witness coupons (tensile and hardness) built alongside each part, covering the interface.
- Qualify the process for each pair and machine: results do not transfer reliably between machines or feedstock lots.

### Safety Considerations

- **Powder hazards:** fine metal powders (especially aluminum, titanium, magnesium) are combustible and can form explosive dust clouds. Use grounding, inert handling, and class D fire protection.
- **Mixed-powder reactivity:** avoid combining fine reactive powders (such as aluminum) with metal oxides or contaminated powders in ways that could create thermite-type reactions. Control cross-contamination and static discharge.
- **Beryllium-containing copper alloys:** beryllium dust and fume are toxic and require dedicated controls.
- **Fume and particulates:** welding-type fumes from chromium, nickel, manganese, and copper alloys need extraction and respiratory protection as indicated by the hazard assessment.
- **Laser radiation:** industrial lasers are Class 4, so use enclosures, interlocks, and rated eyewear. High-reflectivity metals can create hazardous specular reflections.
- **Cold spray:** high-pressure gas and supersonic particle streams need pressure and noise safeguards.
- **Ultrasonic equipment (UAM):** hearing protection and guarding against pinch points.
- **Inert gas asphyxiation:** argon and helium displace oxygen. Use oxygen monitoring in enclosed spaces.

### Limitations and Research Directions

- Multimaterial powder bed systems remain limited by powder delivery resolution, cross-contamination, and reuse of mixed powder.
- Thermodynamic databases for multicomponent, rapidly solidified, non-equilibrium conditions are incomplete, so gradient paths still require extensive experiments.
- Metal pairs with strong IMC formation (titanium–steel, aluminum–steel) lack universally reliable fusion-based gradient solutions, so solid-state routes remain important.
- Non-destructive evaluation of buried interfaces is difficult.
- Qualification standards for multimaterial metal parts are limited.
- Active research areas include:
  - machine-learning-guided gradient path design with CALPHAD;
  - high-throughput combinatorial gradient builds for alloy screening;
  - multi-laser and multi-wavelength systems for reflective metals;
  - closed-loop composition control with in-situ spectroscopy;
  - multi-axis and non-planar deposition for graded interfaces;
  - hybrid solid-state and fusion processes;
  - graded refractory and high-entropy alloy transitions.

**Conclusion**

Dissimilar metal joining in additive manufacturing is limited by thermodynamics as much as by hardware. Success starts with the phase equilibria of the metal pair, followed by the choice of architecture (direct, stepped, graded, or buffered) and a process that matches the interface to the metals' differences in absorptivity, conductivity, melting point, and expansion. Reliable parts need a verified composition path, measured dilution and feed delay, controlled residual stress, post-processing that does not damage the interface, and systematic characterization across the joint. Where fusion produces brittle phases that no practical path avoids, solid-state processes provide an alternative.

**Related Topics**

- CALPHAD thermodynamic modeling and gradient path planning
- Functionally graded materials by directed energy deposition
- Multimaterial laser powder bed fusion and selective powder deposition
- Ultrasonic additive manufacturing and solid-state bonding mechanisms
- Cold spray and additive friction stir deposition of dissimilar metals
- Intermetallic compound formation and control in welding and AM
- Residual stress and distortion in multimaterial metal builds
- Copper and copper-alloy additive manufacturing (green and blue laser processing)
- Bimetallic structures for regeneratively cooled rocket engines
- Co-sintering of multimaterial binder jetting and bound-metal parts
- Galvanic corrosion and environmental durability of bimetallic joints
- Non-destructive evaluation of buried interfaces in additively manufactured parts