## Forging and Casting Preforms with Additive Features


### Overview

A **preform** (also called a blank, substrate, or semi-finished shape) is a conventionally produced component that serves as the starting body of a part. In a **hybrid preform strategy**, the bulk of the part is made by a high-throughput, high-integrity conventional process (forging, casting, rolling, or machining from bar or plate), and additive manufacturing (AM) adds only the features that are complex, low-volume, or design-specific.

The conventional process contributes:

- Low cost per kilogram for bulk volume
- Refined, wrought microstructure (forgings) or a proven casting pedigree
- Established qualification data, supply chains, and specifications

The AM process contributes:

- Geometry that is impractical to forge or cast (ribs, bosses, brackets, lattices, internal channels)
- Local customization without part-specific tooling
- Repair, remanufacturing, and feature addition on existing hardware
- Functional grading, such as a wear-resistant or corrosion-resistant layer on a tough core

Directed energy deposition (DED), including wire arc additive manufacturing (WAAM) and laser wire or powder DED, is the usual route for building on large preforms, because it deposits at high rates onto an existing surface. Powder bed fusion (PBF) can also build on a preform, but the preform must fit the build chamber and be held flat and precisely located on the machine.

This is a distinct strategy from building a part on a sacrificial build plate. Here the substrate becomes a permanent part of the finished component, so the **interface** between preform and deposit is a structural and metallurgical feature that must be designed, qualified, and inspected.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| Preform / substrate | The conventionally made body on which AM material is deposited and which remains in the finished part |
| Additive feature | Geometry deposited onto the preform: rib, boss, flange, lug, pad, cladding layer, or local thickening |
| Directed energy deposition (DED) | AM process in which focused thermal energy (laser, electron beam, or arc) fuses material, supplied as wire or powder, as it is deposited (ISO/ASTM 52900) |
| Wire arc additive manufacturing (WAAM) | DED variant using an electric arc as the heat source and wire as feedstock |
| Dilution | Fraction of the deposit that originates from melted substrate, expressed as a percentage |
| Heat-affected zone (HAZ) | Region of the substrate whose microstructure or properties changed because of the deposition heat, without melting |
| Fusion zone / interface | Region where deposit and substrate were melted together |
| Near net shape | Part produced close to final geometry so only selected surfaces need finishing |
| Machining allowance | Extra stock on surfaces that will be finished by cutting, absorbing roughness, distortion, and setup error |
| Hot isostatic pressing (HIP) | Heat treatment under high isostatic gas pressure that closes internal pores not connected to the surface |

### Why Combine Preforms with Additive Features

| Driver | Explanation |
| --- | --- |
| Deposit only what is unique | A forged or cast body supplies the high-volume portion, while AM adds only the complex features, cutting build time and feedstock |
| Buy-to-fly ratio | The **buy-to-fly (BTF) ratio** compares purchased mass with finished mass. A near net preform plus small additive features can have a much lower BTF than machining a full billet |
| Tooling economics | Adding features to a standard forging or casting avoids part-specific die or pattern changes, so variants can share one preform |
| Variant and customization | One standard preform can be turned into many configurations by changing only the deposited features |
| Property targeting | A wrought forging core keeps fatigue and toughness where they matter, and AM adds geometry elsewhere |
| Repair and life extension | Worn, damaged, or out-of-tolerance surfaces can be rebuilt instead of scrapping the component |
| Large size | A preform can exceed the build volume of any PBF machine, and DED can still add features to it |

The buy-to-fly ratio and utilization are:

$$BTF=\frac{m_{raw}}{m_{final}},\qquad \eta=\frac{1}{BTF}$$

For a hybrid part, the raw mass is the sum of the purchased preform and the deposited feedstock, divided by the finished mass. Deposited feedstock includes the machining allowance and any deposition losses (for powder DED, powder not captured in the melt pool).

**Limits and trade-offs:**

- The preform-deposit interface is a potential weak point and needs qualification.
- Heat input can alter the preform's microstructure locally (HAZ), which matters most for heat-treated forgings.
- Differences in thermal expansion and stiffness between preform and deposit create residual stress and distortion.
- Process specifications for critical parts may not cover hybrid construction, so qualification effort can be significant.
- Hybrid parts add interfaces for inspection that are less standard than for monolithic parts.

### Hybrid Configurations

| Configuration | Description | Typical use |
| --- | --- | --- |
| Feature addition on forged preform | Ribs, bosses, brackets, or lugs deposited on a forged blank | Aerospace structural fittings, landing gear and engine hardware |
| Feature addition on cast preform | Local features deposited on a casting that cannot be cast economically | Housings and manifolds with variant-specific attachment features |
| Cladding / surface overlay | A wear-, corrosion-, or heat-resistant layer deposited on a tough substrate | Valve seats, shafts, dies, drill and mining components |
| Repair and remanufacture | Worn or damaged regions machined to a clean groove, then rebuilt and finished | Turbine blades and blisks, dies and molds, shafts, rails |
| Dissimilar-material joining | Deposit of a different alloy on a preform, or graded transition layers between them | Bimetallic components, transitions between alloys |
| Variant tailoring | Standard preform inventory with customer-specific additive features | Low-volume or custom components |
| Local reinforcement | Added thickness or ribs where analysis shows peak stress | Load-path optimization of existing designs |

```mermaid
flowchart TD
    A["Part requirement"] --> Q1{"Bulk volume large and simple, with few complex features?"}
    Q1 -->|"No, geometry mostly complex"| R1["Full AM or conventional machining, not a preform strategy"]
    Q1 -->|"Yes"| Q2{"Part exceeds PBF build volume or needs high deposition rate?"}
    Q2 -->|"Yes"| R2["Forged or cast preform with DED or WAAM features"]
    Q2 -->|"No"| Q3{"Features small and fine, with high accuracy needed?"}
    Q3 -->|"Yes"| R3["Preform with PBF features on a precision-machined interface"]
    Q3 -->|"No"| R2
    R2 --> Q4{"Fatigue- or safety-critical interface?"}
    R3 --> Q4
    Q4 -->|"Yes"| R4["Plan full interface qualification, post-deposition heat treatment, and NDT"]
    Q4 -->|"No"| R5["Standard process control and sampling inspection"]
```

### Preform Technologies and Their Implications

| Preform | Microstructure | Strengths | Considerations for additive features |
| --- | --- | --- | --- |
| Open-die forging | Refined, directional grain flow | High toughness and fatigue; large sizes | Surface scale and roughness need removal; HAZ may soften heat-treated condition |
| Closed-die / precision forging | Refined, near net shape | Good property control; low machining | Die cost, so best for volumes that justify it; limited surface access in deep cavities |
| Rolled plate, bar, ring | Wrought, directional | Low cost, widely available | Property anisotropy; flat or simple geometry |
| Sand casting | Cast, coarse, possible porosity | Large complex shapes, low cost | Porosity and inclusions near the surface can migrate into the deposit as gas or defects |
| Investment casting | Cast, finer than sand | Complex shapes and fine detail | Thin walls are vulnerable to distortion and burn-through |
| Machined billet | Wrought | Fully controlled geometry and surface | Higher material waste in preform stage |
| Additively built preform | AM microstructure | Can be tailored | Not a conventional preform, but the same interface logic applies |

### Metallurgical Compatibility

The deposit and the preform must be compatible in chemistry, thermal behavior, and mechanical properties. Key aspects:

- **Chemical compatibility:** deposit and substrate should metallurgically bond without forming brittle intermetallic phases or other harmful constituents.
- **Thermal expansion:** a mismatch in the coefficient of thermal expansion (CTE) between deposit and substrate produces residual stress on cooling.
- **Melting range and thermal conductivity:** a large difference changes melt pool behavior, dilution, and the heat-affected zone.
- **Heat treatment response:** deposit and substrate may require different heat treatments, which can conflict.
- **Corrosion behavior:** dissimilar metals form galvanic couples in service.

| Combination | Typical outcome | Note |
| --- | --- | --- |
| Ti-6Al-4V on Ti-6Al-4V (forging or plate) | Metallurgically similar; the standard hybrid combination | Requires inert atmosphere shielding; alpha case risk in contaminated atmosphere |
| Inconel 718 on Inconel 718 | Similar chemistry; mind precipitation and heat treatment sequence | Segregation and Laves phase in the deposit can be addressed by heat treatment [Unverified: parameter-dependent] |
| Low-alloy or carbon steel substrate with steel deposit | Common for repair and cladding; HAZ hardening and cracking risk in high-carbon-equivalent substrates | Preheat and post-weld heat treatment are often needed |
| Stainless steel cladding on carbon steel | Common corrosion-resistant overlay | Dilution controls cladding chemistry; multiple layers may be required |
| Hardfacing alloy (cobalt, nickel, or carbide-reinforced) on steel | Wear-resistant layer | Cracking tendency; preheat, slow cooling, and thermal management |
| Nickel alloy on steel | Often used as a ductile buffer or corrosion barrier | Dilution and iron pickup change deposit properties |
| Aluminum alloy on aluminum alloy | Same chemistry, but high conductivity and oxide film complicate deposition | Porosity from hydrogen and oxide films needs control |
| Copper alloy on steel | Possible but prone to defects such as copper penetration into steel grain boundaries [Inference: process- and grade-dependent] | Buffer layers and low-heat-input processes are used |

For dissimilar combinations, **graded transition layers** or buffer interlayers can step composition from one alloy to the other and reduce abrupt property and CTE changes. Compatibility must be checked with phase diagrams and verified by test, because the equilibrium picture does not capture rapid solidification.

#### Dilution

Dilution describes how much substrate material mixes into the deposit. In terms of areas in a cross-section of a single bead, with $A_s$ the area of melted substrate and $A_d$ the area of added deposit above the original surface:

$$D=\frac{A_s}{A_s+A_d}\times100\,\%$$

Dilution changes the chemistry of the first deposit layer. If $w_d$ is the weight fraction of an element in the deposit and $w_s$ in the substrate, the resulting concentration in the first layer is approximately:

$$w_1\approx(1-D)\,w_d+D\,w_s$$

where $D$ is expressed as a fraction here. This is a mixing-rule estimate and ignores evaporation, segregation, and incomplete mixing.

```python
w_deposit = 18.0     # wt% Cr in stainless deposit (illustrative)
w_substrate = 0.0    # wt% Cr in carbon steel substrate (illustrative)

for dilution in (0.05, 0.10, 0.20, 0.30):
    w1 = (1 - dilution) * w_deposit + dilution * w_substrate
    print(f"Dilution {dilution * 100:4.0f} % -> first-layer Cr: {w1:5.2f} wt%")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Dilution    5 % -> first-layer Cr: 17.10 wt%
Dilution   10 % -> first-layer Cr: 16.20 wt%
Dilution   20 % -> first-layer Cr: 14.40 wt%
Dilution   30 % -> first-layer Cr: 12.60 wt%
```

This calculation shows why cladding often needs several layers: only after the diluted first layer is covered does the surface reach the intended chemistry. Dilution is controlled mainly by energy input per unit length and deposition geometry, with lower-dilution processes (laser DED) typically giving less dilution than arc-based processes, though actual values depend on parameters [Unverified].

### Design of the Interface

The interface carries load between preform and feature. Design principles:

| Principle | Explanation |
| --- | --- |
| Place interfaces away from peak stress | Move the preform-deposit interface to lower-stress or compressive regions of the part where possible |
| Use gradual stiffness transitions | Fillets, tapers, and blended sections avoid stress concentration at the interface |
| Prefer deposition onto machined surfaces | A freshly machined, clean, flat surface gives repeatable fusion; forging scale, cast skin, and oxide impair bonding |
| Consider interface geometry | Grooves, dovetails, stepped or sloped surfaces can improve mechanical interlock and reduce interface shear |
| Allow access for the tool | DED nozzles and WAAM torches need clearance; avoid deep narrow pockets |
| Keep thin preform sections away from deposits | Heat input can distort or burn through thin walls |
| Plan heat sinking | Deposition near thin or isolated regions overheats them; add thermal mass or sequence deposition to spread heat |
| Define the interface as an inspected feature | The interface zone should be identified in drawings, with inspection method and acceptance criteria |

The deposited feature should be designed for the **as-deposited and post-processed** material properties, not for wrought properties, unless a qualified process demonstrates equivalence.

### Process Chain

```mermaid
flowchart TD
    A["Final part CAD with functional datums"] --> B["Split part into preform region and additive region"]
    B --> C["Design preform: near net, with allowance and datum features"]
    C --> D["Source or manufacture preform: forge or cast"]
    D --> E["Inspect preform: dimensions, NDT, hardness, chemistry"]
    E --> F["Machine and clean deposition surface"]
    F --> G["Fixture and register preform to AM machine"]
    G --> H["Preheat if required"]
    H --> I["Deposit features with controlled interpass temperature"]
    I --> J["Stress relief or post-deposition heat treatment"]
    J --> K["Scan as-built geometry, align to CAD for stock margin"]
    K --> L["Machine to final dimensions"]
    L --> M["NDT and verification of interface and features"]
```

**Key sequencing rules:**

- **Inspect the preform first.** Defects in a casting or forging surface or subsurface (porosity, laps, inclusions) can be carried into the deposit or cause cracking.
- **Machine the deposition surface immediately before deposition.** Removes scale, oxide, and contamination; a fresh surface reduces lack-of-fusion risk.
- **Heat treat after deposition when specified.** The preform's own condition (for example, a quenched and tempered forging) may be altered by deposition heat and by the post-deposition heat treatment, so the sequence must be planned together.
- **Scan before final machining.** The deposit's actual shape and the preform's distortion determine the true stock margin.

### Preform Preparation

1. **Remove scale and skin.** Forging scale, casting skin (including sand and burned-on layers), and heat-treat oxide must be machined or ground away over the deposition area.
2. **Provide clean geometry.** Machine a flat, level surface or a controlled groove. For repair, blend damage out to sound metal with generous radii so the deposit can fill without trapping voids.
3. **Degrease and clean.** Remove cutting fluid, oil, and fingerprints with solvent; residues cause porosity and hydrogen pickup.
4. **Inspect the prepared surface.** Dye penetrant or magnetic particle inspection of the machined surface shows cracks and laps before they are buried.
5. **Control moisture and hydrogen.** For steels and nickel or titanium alloys, hydrogen from moisture can cause cracking or porosity; dry the preform and feedstock. [Inference] Preheating also drives off surface moisture, which helps both hydrogen control and thermal stress.
6. **Check chemistry and condition.** Confirm the preform's alloy, heat-treatment state, and certification against the qualified combination.

For **cast preforms** specifically, near-surface porosity opened up by machining is a recognized risk: pores can release gas into the melt pool, and inclusions can become defects in the fusion zone. Surface-connected casting porosity may need to be removed by machining deeper or sealed by a pre-deposition remelt or HIP, according to the qualified procedure. Pre-deposition HIP of a casting can close internal porosity not connected to the surface, but it does not close surface-connected pores.

### Process Selection for the Additive Features

| Process | Deposition rate (indicative) | Feature accuracy | Heat input | Best for |
| --- | --- | --- | --- | --- |
| WAAM (arc, wire) | High, on the order of several tenths of a kg/h to several kg/h [Unverified: material- and system-dependent] | Low; large waviness, needs generous machining allowance | High | Large ribs, flanges, bosses on big preforms; high deposit volume |
| Laser DED (wire) | Moderate | Moderate | Moderate | Medium-size features with better accuracy than WAAM |
| Laser DED (powder) | Moderate to low | Moderate to good | Lower and well controlled | Cladding, repair, medium features; lower dilution |
| Electron beam DED (wire) | High | Low to moderate | High; in vacuum | Reactive metals (titanium), large features |
| Laser powder bed fusion | Low | High | Low, local | Small, fine features on a preform fitted into the build chamber |
| Cold spray | Moderate | Low | Very low, solid-state | Heat-sensitive substrates, aluminum and copper repair; no melting, so no HAZ, but properties differ [Unverified] |

Selection is driven by feature size, accuracy, substrate sensitivity to heat, material, and available qualification data. Hybrid machines that integrate DED with CNC milling allow deposition and machining in one setup, so the datum stays in the machine and no transfer error accumulates between systems.

### Thermal Effects: Heat-Affected Zone, Preheat, and Interpass Temperature

#### Heat input

For arc and laser processes, the heat input per unit length of deposit is:

$$Q=\frac{\eta_a\,P}{v}$$

where $P$ is the power (for an arc, $P=VI$ with voltage $V$ and current $I$), $v$ is the travel speed, and $\eta_a$ is the process thermal efficiency (fraction of power absorbed by the workpiece).

The heat input governs the size of the melt pool, the width of the HAZ, the dilution, and the cooling rate. Higher heat input gives deeper dilution, a wider HAZ, and slower cooling. Slower cooling can soften quenched-and-tempered or age-hardened substrates, and faster cooling raises hardening and cracking risk in hardenable steels.

```python
voltage = 24.0       # V (illustrative, arc process)
current = 180.0      # A
speed_mm_s = 6.0     # travel speed, mm/s
eta = 0.80           # arc thermal efficiency (illustrative)

q_j_per_mm = eta * voltage * current / speed_mm_s
print(f"Heat input: {q_j_per_mm:.0f} J/mm = {q_j_per_mm / 1000:.2f} kJ/mm")

# Laser DED comparison
p_laser = 2000.0     # W
v_laser = 8.0        # mm/s
eta_l = 0.40         # absorptivity-dependent efficiency (illustrative)
q_laser = eta_l * p_laser / v_laser
print(f"Laser heat input: {q_laser:.0f} J/mm = {q_laser / 1000:.2f} kJ/mm")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Heat input: 576 J/mm = 0.58 kJ/mm
Laser heat input: 100 J/mm = 0.10 kJ/mm
```

The efficiency values are illustrative. Real efficiency depends on process, material, surface condition, and shielding, so measure or use published values for your equipment. The result shows why arc processes impose far more heat on the preform than laser DED at typical parameters, which matters for heat-sensitive substrates.

#### Preheat and interpass control

- **Preheat** raises the preform temperature before deposition. It reduces the thermal gradient, lowers cooling rate, drives off moisture, and reduces cracking in hardenable steels and hardfacing alloys.
- **Interpass temperature** is the preform and deposit temperature measured between layers or passes. A **maximum** interpass temperature avoids overheating (coarsening, softening, excess distortion), and a **minimum** keeps the preheat benefit.
- Steel preheat requirements are commonly assessed from the **carbon equivalent**. One widely used form (IIW) is:

$$CE_{IIW}=C+\frac{Mn}{6}+\frac{Cr+Mo+V}{5}+\frac{Ni+Cu}{15}$$

with each element in weight percent. Higher $CE$ means greater hardenability and cold-cracking susceptibility, so a higher preheat is typically needed. Specific preheat temperatures depend on thickness, hydrogen level, and restraint, so consult the applicable standard or qualified procedure.

```python
def ce_iiw(c, mn, cr, mo, v, ni, cu):
    return c + mn / 6 + (cr + mo + v) / 5 + (ni + cu) / 15

# Illustrative low-alloy steel composition, wt%
ce = ce_iiw(c=0.40, mn=0.80, cr=1.0, mo=0.25, v=0.0, ni=0.0, cu=0.0)
print(f"Carbon equivalent (IIW): {ce:.3f}")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Carbon equivalent (IIW): 0.783
```

A carbon equivalent of this magnitude indicates a hardenable steel that would generally require preheat and slow cooling. The composition above is illustrative, not a specific grade.

#### Heat-affected zone effects by preform condition

| Preform condition | HAZ effect | Mitigation |
| --- | --- | --- |
| Quenched and tempered steel forging | Tempering or softening zone; possible hard untempered martensite near the fusion line | Low heat input, preheat, post-deposition tempering or re-heat treatment |
| Age-hardened alloy (titanium, nickel, aluminum) | Local over-aging or re-solutionizing | Re-heat treat the complete component after deposition if allowed |
| Annealed or normalized steel | Smaller property change | Standard preheat and stress relief |
| Cast alloy | Cracking near fusion line from residual stress; gas release from porosity | Preheat, slow cooling, preform HIP or surface sealing |
| Work-hardened wrought material | Local recrystallization and softening | Account for lost strength in the design allowable |

### Residual Stress and Distortion

Preform and deposit shrink differently on cooling, and the constrained deposit develops tensile residual stress. A first-order estimate for a deposit fully constrained by a rigid, cool substrate is:

$$\sigma_{res}\approx E_d\,\alpha_d\,\Delta T$$

where $E_d$ is the deposit modulus (at the relevant temperature), $\alpha_d$ its CTE, and $\Delta T$ the cooling range over which it becomes rigid. This is an upper bound and is usually limited in practice by yielding, so residual stress in the deposit is bounded roughly by the yield strength at elevated temperature.

For a bi-material mismatch, the differential thermal strain on cooling is:

$$\varepsilon_{mis}=(\alpha_d-\alpha_p)\,\Delta T$$

where $\alpha_p$ is the preform CTE.

```python
E_d = 200e3          # MPa, deposit modulus (illustrative steel)
alpha_d = 12e-6      # 1/K
alpha_p = 12e-6      # 1/K, same-material preform
alpha_p_mis = 17e-6  # 1/K, mismatched (illustrative stainless preform)
dT = 600.0           # K effective cooling range

sigma_fully = E_d * alpha_d * dT
eps_same = (alpha_d - alpha_p) * dT
eps_mis = (alpha_d - alpha_p_mis) * dT

print(f"Fully constrained stress bound: {sigma_fully:.0f} MPa (capped by yield in practice)")
print(f"Mismatch strain, matched CTE:   {eps_same * 100:.3f} %")
print(f"Mismatch strain, mismatched CTE:{eps_mis * 100:.3f} %")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Fully constrained stress bound: 1440 MPa (capped by yield in practice)
Mismatch strain, matched CTE:   0.000 %
Mismatch strain, mismatched CTE:-0.300 %
```

The bound of 1440 MPa exceeds any realistic yield strength, which shows that the fully constrained deposit would yield in tension; real residual stress is therefore set by the elevated-temperature yield strength instead. The mismatch term shows why matched or graded CTE is favored in dissimilar combinations.

**Distortion control:**

- Balance deposition about the preform's neutral axis, for example alternating sides.
- Use skip or back-step deposition sequences to spread heat.
- Clamp the preform for deposition, but plan for spring-back when released.
- Use thicker or stiffer preform sections near deposits, or add sacrificial stiffeners.
- Preheat and keep interpass temperatures uniform to reduce gradients.
- Apply stress relief before releasing from fixtures and before final machining.
- Predict distortion with thermo-mechanical simulation and compensate the toolpath or preform pre-set, then validate by measurement.

### Machining Allowance and Datum Strategy

The additive feature is near net shape, and the finished geometry is achieved by machining. Allowance is set by the deposit's surface condition, accuracy, and distortion:

| Process | Indicative allowance on deposited surfaces |
| --- | --- |
| WAAM | Commonly a few millimeters per surface, driven by waviness [Unverified: bead- and path-dependent] |
| DED (wire or powder) | Around 1 to 3 mm [Unverified: system-dependent] |
| PBF on preform | Around 0.3 to 1 mm [Unverified: system-dependent] |

Hybrid parts have two distinct error sources: the **preform tolerance** (forging and casting tolerances are comparatively loose) and the **additive deposit tolerance**. The deposit must be registered to the *actual* preform, not to its nominal CAD.

**Datum strategy:**

- **Machine datum features on the preform before deposition,** and use them to register the preform in the AM machine and in later machining setups.
- **Scan the preform** (structured light or probing) and adapt the deposition toolpath to the actual surface, so the feature lands in the correct position despite forging or casting variation.
- **Keep datum features outside the heat-affected region** so thermal distortion does not move them.
- **Re-measure datums after deposition and heat treatment** and update work offsets before final machining.
- **Use permanent datum features** (reamed holes or machined pads in functional areas) so datums survive to final inspection.
- Where the interface is hidden, use **computed tomography (CT)** or ultrasonic scanning to register and inspect.

#### Stack-up of tolerances

For $n$ independent contributors $\varepsilon_j$ (preform tolerance, scan alignment, deposition positioning, distortion, machining setup), the worst case and root-sum-square stack-ups are:

$$\varepsilon^{worst}=\sum_{j=1}^{n}|\varepsilon_j|,\qquad \varepsilon^{RSS}=\sqrt{\sum_{j=1}^{n}\varepsilon_j^2}$$

Then the additive allowance is set so that the minimum stock margin over the entire surface remains positive after best-fit alignment.

```python
import math

contributors_mm = {
    "Preform tolerance (forging/casting)": 0.80,
    "Scan-to-CAD alignment":               0.10,
    "Deposition positioning":              0.30,
    "Residual-stress distortion":          0.50,
    "Machining setup":                     0.05,
}

worst = sum(contributors_mm.values())
rss = math.sqrt(sum(v**2 for v in contributors_mm.values()))
print(f"Worst-case stack-up: {worst:.2f} mm")
print(f"RSS stack-up:        {rss:.2f} mm")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Worst-case stack-up: 1.75 mm
RSS stack-up:        1.00 mm
```

The values are illustrative. The dominant term, preform tolerance, can be removed by scanning the preform and adapting the toolpath, which reduces the effective stack-up. [Inference] Distortion and thermal effects are often correlated across steps, so RSS may under-predict; validate by measurement.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 440" width="700" height="440" role="img" aria-label="Cross-section of a forged preform with a deposited rib showing interface, heat-affected zone, and machining allowance">
<rect width="700" height="440" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Forged Preform with Deposited Rib (svg_diagram)</text>
<rect x="100" y="250" width="500" height="110" fill="#cfd8dc" stroke="#455a64" stroke-width="2" />
<rect x="100" y="228" width="500" height="22" fill="#b0bec5" stroke="#455a64" stroke-width="1" stroke-dasharray="6,4" />
<rect x="290" y="236" width="120" height="14" fill="#ffcc80" stroke="#e65100" stroke-width="1.5" />
<rect x="300" y="90" width="100" height="146" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="285" y="75" width="130" height="15" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="300" y1="236" x2="400" y2="236" stroke="#222222" stroke-width="2" />
<circle cx="150" cy="150" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="150" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">A</text>
<line x1="160" y1="150" x2="285" y2="82" stroke="#222222" stroke-width="1" />
<circle cx="540" cy="150" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="540" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">B</text>
<line x1="530" y1="150" x2="402" y2="160" stroke="#222222" stroke-width="1" />
<circle cx="540" cy="215" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="540" y="219" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">C</text>
<line x1="530" y1="215" x2="412" y2="238" stroke="#222222" stroke-width="1" />
<circle cx="150" cy="215" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="150" y="219" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">D</text>
<line x1="160" y1="215" x2="288" y2="242" stroke="#222222" stroke-width="1" />
<circle cx="150" cy="310" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="150" y="314" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">E</text>
<line x1="160" y1="310" x2="260" y2="310" stroke="#222222" stroke-width="1" />
<text x="100" y="392" font-family="sans-serif" font-size="12" fill="#222222">A: Machining allowance on the deposited rib (removed by finishing)</text>
<text x="100" y="410" font-family="sans-serif" font-size="12" fill="#222222">B: Additive feature (deposited rib), near net shape</text>
<text x="100" y="428" font-family="sans-serif" font-size="12" fill="#222222">C: Fusion zone and interface (design, qualify, and inspect as a feature) | D: Heat-affected zone in preform | E: Forged preform</text>
</svg>

### Post-Deposition Heat Treatment and HIP

| Treatment | Purpose | Considerations for hybrid parts |
| --- | --- | --- |
| Stress relief | Reduce residual stress and distortion | Before releasing fixtures and before final machining; temperature must not damage the preform's condition |
| Post-weld or post-deposition heat treatment (PWHT) | Temper hard HAZ, homogenize deposit | Must be compatible with both deposit and preform |
| Solution treatment and aging (precipitation-hardened alloys) | Restore strength in age-hardened materials | The whole component sees the same cycle, so preform and deposit both change |
| Hot isostatic pressing (HIP) | Close internal pores and lack-of-fusion defects in the deposit | Does not close surface-connected defects; can also alter preform properties or distort the part |
| Normalizing or full re-heat-treatment (steels) | Refine microstructure across both materials | Large distortion risk; plan machining allowance accordingly |

For critical hybrid parts, the preferred approach is to qualify a heat treatment that is valid for **both** the preform and the deposit, and then to machine to final size. Where the preform was heat-treated before deposition and must not be re-processed, localized post-deposition tempering may be needed instead, with its own qualification. Dimensional change from heat treatment varies by alloy and geometry, so measure after treatment rather than assuming none.

### Quality Assurance and Inspection

#### Process control

- **Preform certification:** material certificate, heat-treatment records, and incoming inspection of chemistry, hardness, and dimensions.
- **Surface inspection before deposition:** penetrant or magnetic particle inspection on the prepared surface.
- **In-process monitoring:** melt pool monitoring, thermal cameras, interpass pyrometry, arc voltage and current logging, and shielding gas or oxygen monitoring.
- **Parameter traceability:** record deposition parameters, feedstock lot, and preform serial number per part.

#### Verification of the interface and deposit

| Method | What it finds | Notes |
| --- | --- | --- |
| Visual and dimensional scanning | Geometry, stock margin | Structured light or CMM |
| Dye penetrant / magnetic particle | Surface-breaking cracks | Final surfaces and machined interface edges |
| Ultrasonic testing | Lack of fusion and bond-line defects at the interface | Interface geometry and grain structure affect interpretability |
| Radiography / computed tomography | Porosity, lack of fusion, inclusions | CT resolution depends on part size and density |
| Macro- and micro-section | Dilution, HAZ extent, fusion-line quality | Destructive, used for qualification and witness coupons |
| Hardness traverse across interface | HAZ softening or hardening | Compare against specification limits |
| Tensile, fatigue, and fracture tests across the interface | Mechanical capability of the hybrid joint | Witness coupons or cut-ups; orientation relative to the interface matters |

**Witness coupons:** deposit identical features on small preform coupons alongside every part (or batch) and test them, so each production lot has traceable evidence of interface quality.

### Qualification and Certification

[Inference] Qualification requirements depend on the industry, the part's criticality, and the governing specification, and many existing standards were written for monolithic parts, so hybrid constructions often need program-specific qualification.

Typical steps:

1. Define the qualified combination: preform alloy, product form, and condition; deposit alloy and feedstock specification; process and machine; parameter set.
2. Establish allowable property data for the deposit, the HAZ, and the interface, using statistically meaningful test counts.
3. Define the critical process variables and their allowable windows (power, speed, interpass temperature, shielding).
4. Establish the NDT plan, including detectability of defects at the interface.
5. Run a first-article build with full destructive evaluation.
6. Maintain change control: any change in preform source, heat treatment, feedstock, or machine requires assessment and possibly requalification.

Relevant frameworks include ISO/ASTM and ASTM standards for AM terminology and process categories, and sector-specific qualification guidance. Applicable standards vary, so consult those governing your industry.

### Application Examples

| Application | Preform | Additive feature | Rationale |
| --- | --- | --- | --- |
| Aerospace structural fitting | Titanium forging or plate | WAAM or DED ribs and bosses | Large part; lower BTF; fewer machining hours |
| Turbine component repair | Existing blade or blisk | Rebuilt tip or edge by DED | Extends life of high-value hardware |
| Wear-resistant tooling | Steel body | Hardfacing or carbide-reinforced layer | Hard surface on a tough core |
| Valve or pump component | Cast housing | Corrosion-resistant cladding in wetted region | Alloy only where needed |
| Mold or die | Tool steel block | Conformal or repair deposition | Local geometry or damage rebuild |
| Oil and gas component | Forged body | Overlay of corrosion-resistant alloy | Cladding thickness driven by corrosion allowance |
| Custom hardware variants | Standard forging stock | Variant-specific brackets and interfaces | Shared preform, low tooling cost |

### Common Defects and Mitigation

| Defect | Likely cause | Mitigation |
| --- | --- | --- |
| Lack of fusion at the interface | Contaminated or oxidized surface; low heat input; poor toolpath registration | Fresh machining, cleaning, higher energy at first layer, scan-adaptive toolpath |
| Cracking in the HAZ or fusion zone | Hardenable substrate, high restraint, hydrogen | Preheat, controlled cooling, dry feedstock and surface, PWHT |
| Porosity in the deposit | Contamination, moisture, shielding failure, porous cast substrate | Cleaning, drying, gas coverage, preform sealing or HIP |
| Excess dilution | High heat input or low deposition per unit length | Reduce energy, adjust speed and feed, add buffer layers |
| Distortion of the preform | Asymmetric heat, thin sections, unrelieved stress | Balanced sequencing, stiffening, stress relief, simulation-based compensation |
| Softening of heat-treated preform | HAZ tempering or over-aging | Lower heat input, local cooling, re-heat treatment or redesign of location |
| Interface weakness in service | Brittle intermetallic, residual stress, defects | Compatibility check, graded interlayers, qualification testing |
| Feature misplacement | Preform tolerance not accounted for | Scan preform, adapt toolpath, register on datum features |
| Insufficient stock after machining | Underestimated waviness or distortion | Scan before machining, increase allowance, best-fit alignment |
| Oxidation or alpha case (reactive metals) | Poor shielding atmosphere | Inert chamber or trailing shield, oxygen monitoring |
| Galvanic corrosion in service | Dissimilar metals in an electrolyte | Compatible pair selection, coatings, isolation |

### Safety and Environmental Notes

- Arc, laser, and electron beam processes produce intense light and radiation. Use appropriate eye and skin protection and enclosures.
- Metal powders and fumes can be inhalation hazards; reactive powders (titanium, aluminum, magnesium) present fire and explosion risk. Use proper handling, extraction, and inert atmosphere practice.
- Hot preforms and fixtures carry burn hazards.
- Large preforms need rated lifting equipment and secure fixturing.
- Hydrogen and inert gas supply systems require leak checking and ventilation.

Procedures and hazards vary by process, material, and equipment, so follow supplier, regulatory, and site safety documentation.

### Workflow Checklist

1. Define the part, functional datums, and the split between preform and additive features.
2. Select the preform process (forging, casting, plate, billet) and the deposition process based on size, accuracy, and heat sensitivity.
3. Check metallurgical compatibility, dilution, CTE, and heat-treatment compatibility.
4. Design the preform with allowance, datum features, and interface geometry away from peak stress.
5. Inspect the preform; machine and clean the deposition surface.
6. Scan the preform, register it, and adapt the toolpath to its actual geometry.
7. Deposit with controlled preheat, interpass temperature, and sequencing; monitor in process.
8. Stress relieve or heat treat, validated for both materials.
9. Scan, align for stock margin, and machine to final dimensions.
10. Inspect the interface and features; test witness coupons; record and update process parameters.

**Key Points**

- A preform strategy builds only the unique features additively onto a forged, cast, or machined body that stays in the finished part, which lowers buy-to-fly ratio, deposition time, and tooling cost.
- The preform-deposit interface is a designed, qualified, and inspected feature. Place it away from peak stress and deposit onto freshly machined, clean surfaces.
- Dilution follows $D=A_s/(A_s+A_d)$ and the first-layer chemistry is approximately $(1-D)w_d+Dw_s$, so cladding often needs multiple layers.
- Heat input $Q=\eta_aP/v$ drives HAZ width, dilution, and cooling rate. Arc processes impose much more heat than laser DED, which matters for quenched and tempered or age-hardened preforms.
- Steel preheat is guided by carbon equivalent, for example $CE_{IIW}=C+Mn/6+(Cr+Mo+V)/5+(Ni+Cu)/15$, with interpass temperature controlled between minimum and maximum limits.
- Residual stress and distortion arise from constraint and CTE mismatch; balanced deposition sequences, stress relief, and simulation-based compensation control them.
- Preform tolerance is usually the largest error contributor. Scan the preform, register on machined datum features, and adapt the toolpath to the actual surface.
- Cast preforms carry porosity and inclusion risk into the deposit; forgings carry scale and HAZ-softening risk. Machine to sound metal and consider preform HIP or sealing for castings.
- Heat treatment must be valid for both preform and deposit; HIP closes internal but not surface-connected defects.
- Qualification needs interface-specific testing, witness coupons, and change control, because standards written for monolithic parts may not cover hybrid construction.

**Related Topics**

- Near net shape strategy and machining allowance sizing
- Datum transfer and fixturing for additive parts
- Directed energy deposition process physics and parameter control
- Wire arc additive manufacturing path planning and thermal management
- Cladding, hardfacing, and surface overlay by DED
- Repair and remanufacturing workflows with scan-adaptive toolpaths
- Dissimilar metal joining and functionally graded materials
- Residual stress modeling and inherent-strain distortion simulation
- Hybrid additive-subtractive machines and in-process machining
- Qualification and certification of hybrid additive components