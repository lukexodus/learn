## Additive Features on Conventional Substrates


### Overview

A **substrate** is a conventionally produced body (plate, bar, tube, forging, casting, extrusion, or fully machined component) on which additive manufacturing (AM) deposits new material. An **additive feature** is the geometry built on that substrate: a rib, boss, lug, flange, fin, lattice, local thickening, cladding layer, or repaired region.

Unlike a sacrificial build plate that is cut away after printing, the substrate here **stays in the finished part**. The bond between substrate and deposit is therefore a structural and metallurgical feature that must be designed, controlled, and inspected.

The strategy rests on a division of labor:

- The conventional body supplies bulk volume cheaply, with a known microstructure, certification, and supply chain.
- AM supplies only what is unique: complex geometry, local customization, repair, or functional surface layers.
- Machining finishes functional surfaces and the interface region to final size.

Processes used to build on substrates include:

- Directed energy deposition (DED), including wire arc additive manufacturing (WAAM)
- Laser powder bed fusion (LPBF), with the substrate fixtured in the build chamber
- Cold spray and ultrasonic additive manufacturing (UAM), which bond in the solid state
- Additive friction stir deposition (AFSD)
- Polymer extrusion or jetting onto conventional polymer or metal parts

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| Substrate | Conventionally made body on which material is deposited and that remains in the finished part |
| Additive feature | Geometry deposited onto the substrate |
| Interface / bond line | Boundary region where deposit and substrate join; includes the fusion zone for melting processes |
| Fusion zone | Region where deposit and substrate were both melted and mixed |
| Partially melted zone (PMZ) | Thin region next to the fusion line where the substrate partly melted (for example at grain boundaries) |
| Heat-affected zone (HAZ) | Substrate region whose microstructure or properties changed from deposition heat without melting |
| Dilution | Fraction of the deposit (usually the first layer) that originates from melted substrate |
| Heat input | Energy delivered per unit length of deposit, $Q=\eta_aP/v$ (absorbed power over travel speed) |
| Interpass temperature | Temperature of the substrate and deposit measured between passes or layers |
| Standoff | Distance between the deposition head (nozzle or torch) and the work surface |
| Deposition efficiency | Fraction of supplied feedstock that ends up in the deposit |
| Buy-to-fly (BTF) ratio | Mass of raw material purchased divided by mass of the finished part |
| Near net shape | Part produced close to final geometry so only selected surfaces need finishing |
| Machining allowance | Extra stock left on surfaces to be finished by cutting, absorbing roughness, waviness, distortion, and setup error |
| Datum | Theoretically exact reference (plane, axis, point) from which positions are located and measured |

### Motivation

| Driver | Explanation |
| --- | --- |
| Lower material use | Only feature volume is deposited. A near net substrate plus localized deposits typically has a far lower BTF than a part machined from a solid billet |
| Shorter build time | Building a rib on an existing plate takes less machine time than building the plate and the rib |
| Established base material | Forged, rolled, or cast substrates come with certification and property databases |
| Size beyond the build chamber | DED and WAAM can add features to substrates larger than any powder bed |
| Variant tailoring | One standard substrate can serve many configurations by changing only the deposited features |
| Repair and life extension | Worn or damaged regions can be machined clean and rebuilt |
| Graded function | A tough core can carry a wear-, corrosion-, or heat-resistant deposited surface |
| Better conductivity or properties locally | For example a copper alloy feature on a steel body, where the interface allows it |

**Trade-offs:**

- The interface adds a failure mode that monolithic parts do not have.
- Deposition heat alters the substrate locally.
- Thermal expansion and stiffness mismatch drive residual stress and distortion.
- Specifications written for monolithic parts may not cover hybrid construction, so qualification effort rises.

### Substrate Forms and Their Roles

| Substrate form | Typical use | Implications for deposition |
| --- | --- | --- |
| Plate | Base for ribs, bosses, stiffeners, cladding | Flat and easy to fixture and scan; thin plates distort strongly under asymmetric heat |
| Bar / rod / shaft | Journals, flanges, wear layers, repair of worn shafts | Rotary axis deposition; circumferential residual stress; heat sinks differ along the length |
| Tube / pipe | Flanges, nozzles, internal or external cladding | Thin wall limits heat sinking and risks burn-through; internal access limits tooling |
| Sheet | Panels with local stiffening | Very low stiffness; distortion dominates, so fixturing and low heat input are essential |
| Extrusion profile | Heat sinks, structural sections | Directional properties; section geometry sets heat flow |
| Forging | High-integrity structural parts | Refined grain flow; surface scale to remove; HAZ may soften a heat-treated condition |
| Casting | Housings, manifolds | Surface-connected porosity and inclusions can release gas into the melt pool |
| Machined component | Finished interface with added features | Clean, datum-referenced surface; best for repeatable registration |
| In-service or worn part | Repair and remanufacture | Unknown condition, contamination, and fatigue damage; needs inspection and blend-out of damage |
| Substrate with prior coating or plating | Corroded or treated parts | Coatings (zinc, chromium, cadmium, paint) must be removed before deposition |

### Feature Classes

| Feature class | Description | Typical process |
| --- | --- | --- |
| Ribs and stiffeners | Thin walls rising from a plate | WAAM, laser DED, LPBF |
| Bosses and lugs | Local thickening for fasteners or attachments | DED, WAAM |
| Flanges and rings on tubes or shafts | Circumferential deposits | DED or WAAM with rotary axis |
| Fins and pin arrays | Thermal management features | LPBF on a fixtured baseplate, cold spray |
| Lattices and conformal structures | Lightweight or flow-optimized volumes | LPBF |
| Cladding and overlays | Surface layers for wear, corrosion, or heat | Laser DED, WAAM, cold spray |
| Repair deposits | Rebuild of removed or damaged regions | DED, cold spray |
| Local reinforcement | Added thickness at peak-stress regions | DED, WAAM |

### Process Families for Building on Substrates

Values in the table are indicative and [Unverified: system-, material-, and parameter-dependent], so qualify them on your own equipment.

| Process | Bonding mechanism | Heat load on substrate | Feature accuracy | Notes |
| --- | --- | --- | --- | --- |
| LPBF | Fusion | Low and local, repeated per layer | High (tens of micrometers to about 0.1 mm) | Substrate must fit the chamber, sit flush with the build plane, and be fixtured and registered to the scan field |
| Electron beam melting (EBM) | Fusion | Substrate sits in a hot, preheated bed | Moderate | Vacuum; substrate must be electrically conductive and tolerate the bed temperature |
| Laser DED, powder | Fusion | Moderate and well controlled | Moderate | Common for cladding and repair; powder capture efficiency below 100% |
| Laser DED, wire | Fusion | Moderate | Moderate | Near-complete feedstock use; good for medium features |
| WAAM (arc, wire) | Fusion | High | Low (large bead waviness) | Highest rates; large features; generous allowance needed |
| Electron beam DED, wire | Fusion | High, in vacuum | Low to moderate | Suited to reactive metals such as titanium |
| Cold spray | Solid-state: particle impact above a critical velocity | Very low; no HAZ | Low to moderate | Rough surface; as-sprayed deposits can be porous and low in ductility |
| UAM | Solid-state ultrasonic welding of foils | Low | High when combined with in-process milling | Limited to foil-compatible metals and geometries |
| AFSD | Solid-state friction stir plastic flow | Frictional heating of substrate | Low | Large deposits; substrate must be clamped against high forces |
| Polymer extrusion or jetting | Adhesion, interdiffusion, or mechanical interlock | Low, but temperature-sensitive polymers can distort | Moderate to high | Interface strength depends on surface treatment |

```mermaid
flowchart TD
    A["Feature to add on substrate"] --> Q1{"Substrate sensitive to heat or distortion?"}
    Q1 -->|"Yes"| Q2{"Feature mainly a surface layer or repair?"}
    Q1 -->|"No"| Q3{"Feature scale and accuracy?"}
    Q2 -->|"Yes"| R1["Cold spray, low-heat laser DED, or UAM"]
    Q2 -->|"No"| R2["Fine PBF features or low-heat wire DED with strict thermal control"]
    Q3 -->|"Large, coarse, high volume"| R3["WAAM or electron beam wire DED"]
    Q3 -->|"Medium size"| R4["Laser DED, wire or powder"]
    Q3 -->|"Small, fine detail, fits build chamber"| R5["LPBF on fixtured substrate"]
```

### Process Chain

```mermaid
flowchart TD
    A["Final part CAD with functional datums"] --> B["Split into substrate region and additive region"]
    B --> C["Select substrate: form, alloy, condition, certification"]
    C --> D["Machine datum features and deposition surface on substrate"]
    D --> E["Clean, degrease, remove oxide or coatings"]
    E --> F["Scan substrate and adapt toolpath or build file"]
    F --> G["Fixture and register in AM machine"]
    G --> H["Preheat if required"]
    H --> I["Deposit features, controlling interpass temperature"]
    I --> J["Stress relief or post-deposition heat treatment"]
    J --> K["Scan, align for stock margin, machine to final size"]
    K --> L["NDT, interface verification, and records"]
```

**Key sequencing rules:**

- **Inspect the substrate before depositing.** Cracks, laps, and porosity under the deposit are hard to find afterward and can propagate into the new material.
- **Prepare the surface immediately before deposition.** Fresh machining and cleaning minimize oxide regrowth and contamination.
- **Scan before depositing.** The deposit must be registered to the *actual* substrate, not its nominal CAD.
- **Stress relieve before releasing fixtures and before final machining.** Releasing clamps on an unrelieved part lets it spring.
- **Check heat treatment compatibility before choosing the sequence.** The substrate's existing heat-treated condition may not survive the post-deposition cycle.

### Substrate Selection and Metallurgical Compatibility

The deposit and substrate must bond without forming brittle phases, and they must tolerate each other's thermal behavior.

| Aspect | Why it matters |
| --- | --- |
| Chemical compatibility | Incompatible pairs form brittle intermetallics or low-melting constituents at the interface |
| Coefficient of thermal expansion (CTE) | A mismatch generates residual stress on cooling and drives thermal fatigue in service |
| Melting range and thermal conductivity | A large difference changes melt pool shape, dilution, and HAZ size |
| Heat treatment response | Substrate and deposit may need conflicting treatments |
| Hardenability (steels) | High-carbon-equivalent substrates form hard martensite in the HAZ and are prone to cold cracking |
| Hydrogen susceptibility | Hydrogen from moisture or contamination can cause cracking in steels and porosity in aluminum |
| Galvanic behavior | Dissimilar metals in an electrolyte corrode preferentially |

Carbon equivalent is a standard screening index for hardenability in steels. One widely used form (IIW) is:

$$CE_{IIW}=C+\frac{Mn}{6}+\frac{Cr+Mo+V}{5}+\frac{Ni+Cu}{15}$$

with each element in weight percent. Higher values indicate greater hardenability and cold-cracking susceptibility, so a higher preheat and slower cooling are typically needed. Exact preheat levels depend on thickness, hydrogen, and restraint, so use the applicable standard or a qualified procedure.

| Substrate / deposit combination | Typical outcome | Note |
| --- | --- | --- |
| Ti-6Al-4V on Ti-6Al-4V | Similar chemistry; the standard hybrid combination | Needs inert shielding; oxygen pickup forms a brittle alpha case |
| Nickel superalloy on the same alloy | Similar chemistry | Precipitation and segregation behavior depend on heat treatment sequence |
| Steel deposit on steel substrate | Common for repair and cladding | Preheat and post-weld heat treatment often needed for hardenable grades |
| Stainless steel overlay on carbon steel | Common corrosion-resistant layer | Dilution lowers alloy content in the first layer; multiple layers may be needed |
| Hardfacing alloy (cobalt, nickel, or carbide-reinforced) on steel | Hard, wear-resistant layer | Cracking tendency; preheat and slow cooling are used |
| Nickel alloy on steel | Often used as a ductile buffer or corrosion barrier | Iron pickup changes deposit chemistry |
| Aluminum deposit on aluminum substrate | Same chemistry, but oxide film and high conductivity complicate fusion | Hydrogen porosity and lack of fusion are common |
| Titanium on steel | Forms brittle Fe-Ti intermetallics | Direct fusion is generally avoided; interlayers are explored [Unverified: system-specific] |
| Aluminum on steel | Forms brittle Fe-Al intermetallics | Solid-state routes or interlayers are preferred |
| Copper alloy on steel | Prone to copper penetration into steel grain boundaries [Inference: grade- and process-dependent] | Buffer layers and low-heat-input processes are used |

For dissimilar pairs, **graded transition layers** or **buffer interlayers** step composition from one alloy to the other and soften abrupt changes in CTE and properties. Equilibrium phase diagrams guide the choice but do not capture rapid solidification, so verify by metallography and mechanical testing.

### Surface Preparation

The interface can only be as good as the surface it forms on.

1. **Remove scale, skin, and damaged layers.** Forging scale, casting skin, heat-treat oxide, and decarburized or case-hardened layers must be machined or ground off over the deposition area.
2. **Remove coatings and platings.** Paint, zinc, cadmium, chromium, and anodic layers cause porosity, fumes, and embrittlement.
3. **Machine the deposition surface.** A flat surface, or a groove with generous radii and an open included angle (commonly 60° or more [Unverified: process-specific]), gives repeatable fusion and lets the deposit fill without trapping voids.
4. **Degrease.** Remove cutting fluid, oil, and fingerprints with a compatible solvent. Residues produce porosity and hydrogen pickup.
5. **Remove oxide.** For titanium and aluminum, mechanically or chemically remove oxide shortly before deposition. Oxide regrows quickly, so minimize delay [Unverified: alloy-specific time limits].
6. **Inspect the prepared surface.** Dye penetrant or magnetic particle inspection reveals cracks and laps before they are buried.
7. **Dry the substrate.** Moisture is a hydrogen source. Gentle preheating drives off surface moisture.
8. **Prepare for solid-state processes.** Cold spray commonly uses grit blasting or fresh machining to give a clean, active surface. UAM and AFSD need clean, flat, tightly clamped surfaces.

| Contaminant | Typical effect | Remedy |
| --- | --- | --- |
| Oil, grease | Porosity, hydrogen | Solvent clean, preheat |
| Oxide scale | Lack of fusion, inclusions | Machine or grind, clean immediately before |
| Zinc (galvanized) | Porosity and toxic fume | Remove coating completely |
| Paint, rust | Gas, inclusions | Abrade and clean |
| Cast skin with sand | Inclusions, gas from pores | Machine to sound metal |
| Case-hardened or nitrided layer | Brittle, crack-prone fusion zone | Machine below the treated depth |

### Interface Metallurgy and Bonding

Melting processes create a graded interface with distinct zones. Solid-state processes (cold spray, UAM, AFSD) bond by plastic deformation and local atomic contact, with no fusion zone and little or no HAZ.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 500" width="700" height="500" role="img" aria-label="Zones across the interface between a deposited feature and a conventional substrate">
<rect width="700" height="500" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Interface Zones of a Fusion-Bonded Deposit (svg_diagram)</text>
<rect x="120" y="70" width="460" height="106" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="120" y="70" width="460" height="24" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="6,4" />
<path d="M120,176 L580,176 L580,200 Q550,212 520,200 Q490,212 460,200 Q430,212 400,200 Q370,212 340,200 Q310,212 280,200 Q250,212 220,200 Q190,212 160,200 Q140,206 120,200 Z" fill="#ffcc80" stroke="#e65100" stroke-width="2" />
<rect x="120" y="214" width="460" height="8" fill="#ffe082" stroke="#f9a825" stroke-width="1" />
<rect x="120" y="222" width="460" height="58" fill="#fff9c4" stroke="#f9a825" stroke-width="1.5" stroke-dasharray="6,4" />
<rect x="120" y="280" width="460" height="90" fill="#cfd8dc" stroke="#455a64" stroke-width="2" />
<text x="350" y="138" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Deposited feature</text>
<text x="350" y="196" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Fusion zone (deposit mixed with substrate)</text>
<text x="350" y="256" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Heat-affected zone</text>
<text x="350" y="330" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Unaffected substrate</text>
<line x1="94" y1="82" x2="120" y2="82" stroke="#222222" stroke-width="1" />
<circle cx="80" cy="82" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="80" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">A</text>
<line x1="94" y1="135" x2="120" y2="135" stroke="#222222" stroke-width="1" />
<circle cx="80" cy="135" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="80" y="139" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">B</text>
<line x1="94" y1="190" x2="120" y2="190" stroke="#222222" stroke-width="1" />
<circle cx="80" cy="190" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="80" y="194" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">C</text>
<line x1="94" y1="218" x2="120" y2="218" stroke="#222222" stroke-width="1" />
<circle cx="80" cy="218" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="80" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">D</text>
<line x1="94" y1="252" x2="120" y2="252" stroke="#222222" stroke-width="1" />
<circle cx="80" cy="252" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="80" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">E</text>
<line x1="94" y1="325" x2="120" y2="325" stroke="#222222" stroke-width="1" />
<circle cx="80" cy="325" r="10" fill="#ffffff" stroke="#222222" stroke-width="1.5" />
<text x="80" y="329" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">F</text>
<text x="120" y="392" font-family="sans-serif" font-size="12" fill="#222222">A: Machining allowance on the deposit surface (removed by finishing)</text>
<text x="120" y="410" font-family="sans-serif" font-size="12" fill="#222222">B: Additive feature (deposit), near net shape</text>
<text x="120" y="428" font-family="sans-serif" font-size="12" fill="#222222">C: Fusion zone, first layer diluted by substrate material</text>
<text x="120" y="446" font-family="sans-serif" font-size="12" fill="#222222">D: Partially melted zone next to the fusion line</text>
<text x="120" y="464" font-family="sans-serif" font-size="12" fill="#222222">E: Heat-affected zone (hardened, tempered, or over-aged, depending on substrate)</text>
<text x="120" y="482" font-family="sans-serif" font-size="12" fill="#222222">F: Unaffected conventional substrate</text>
</svg>

#### Dilution

Dilution describes how much substrate material mixes into the deposit. In terms of cross-sectional areas of a single bead, with $A_s$ the area of melted substrate and $A_d$ the area of deposit above the original surface:

$$D=\frac{A_s}{A_s+A_d}\times100\,\%$$

Dilution can also be found from composition. For an element with weight fraction $w_d$ in the deposit, $w_s$ in the substrate, and $w_m$ measured in the first layer (for example by energy-dispersive spectroscopy):

$$D=\frac{w_m-w_d}{w_s-w_d}$$

If a second layer dilutes into the layer below at the same fraction $D$, its composition is $w_{n+1}\approx(1-D)\,w_d+D\,w_n$. This mixing-rule estimate ignores evaporation, segregation, and incomplete mixing.

```python
w_deposit = 2.0       # wt% Fe in nickel-alloy deposit (illustrative)
w_substrate = 98.0    # wt% Fe in carbon steel substrate (illustrative)
w_measured = 14.0     # wt% Fe measured in the first layer (illustrative)

d = (w_measured - w_deposit) / (w_substrate - w_deposit)
print(f"Dilution from composition: {d * 100:.1f} %")

w = w_substrate
for layer in range(1, 5):
    w = (1 - d) * w_deposit + d * w
    print(f"Layer {layer}: {w:.2f} wt% Fe")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Dilution from composition: 12.5 %
Layer 1: 14.00 wt% Fe
Layer 2: 3.50 wt% Fe
Layer 3: 2.19 wt% Fe
Layer 4: 2.02 wt% Fe
```

The result shows why overlays often need several layers: the first layer carries substantial substrate chemistry, and the surface only reaches its intended composition after the diluted layers are covered. Dilution is governed mainly by energy input per unit length, deposition rate, and bead geometry. Lower-heat-input processes generally dilute less, though actual values depend on parameters [Unverified].

#### Interface design principles

| Principle | Explanation |
| --- | --- |
| Place interfaces away from peak stress | Locate the bond line in lower-stress or compressive regions where the design allows |
| Blend with fillets and tapers | Gradual stiffness transitions avoid stress concentration at the bond line |
| Deposit on freshly machined surfaces | Clean, flat surfaces give repeatable fusion |
| Use mechanical interlock where useful | Grooves, steps, dovetails, or perforations raise interface shear capacity, and are essential for polymer-on-metal joints |
| Keep access for the tool | Nozzles and torches need clearance; avoid deep narrow pockets |
| Keep thin sections away from heat | Thin substrate edges can distort or burn through |
| Define the interface as an inspected feature | Mark it on the drawing with inspection method and acceptance criteria |

Design the deposited feature for its **as-deposited and post-processed** properties, not for wrought properties, unless a qualified process demonstrates equivalence.

### Thermal Behavior of the Substrate

#### Heat input

For arc and laser processes, heat input per unit length is:

$$Q=\frac{\eta_a\,P}{v}$$

where $P$ is power (for an arc, $P=VI$), $v$ is travel speed, and $\eta_a$ is the fraction of power absorbed by the workpiece. Higher $Q$ gives deeper dilution, a wider HAZ, and slower cooling. Slow cooling can soften quenched-and-tempered or age-hardened substrates, and fast cooling raises hardening and cracking risk in hardenable steels.

#### Cooling time for hardenable steel substrates

For a moving point source on a thick plate (three-dimensional heat flow), the time to cool from 800 °C to 500 °C along the centerline, a common indicator of HAZ hardness in steels, is:

$$t_{8/5}=\frac{Q}{2\pi\lambda}\left(\frac{1}{500-T_0}-\frac{1}{800-T_0}\right)$$

where $\lambda$ is thermal conductivity and $T_0$ is the starting (preheat or interpass) temperature in °C. The equation applies to thick substrates only. Thin plates, thin walls, and multilayer builds in which the substrate has heated up follow different (two-dimensional or transient) behavior, so use it as a screening estimate.

```python
import math

lam = 0.040  # thermal conductivity, W/(mm K) (about 40 W/(m K), illustrative steel)

def t85(q_j_per_mm, t0_c):
    return q_j_per_mm / (2 * math.pi * lam) * (1 / (500 - t0_c) - 1 / (800 - t0_c))

print("Q (J/mm)  T0 (C)  t8/5 (s)")
for q in (500.0, 1000.0):
    for t0 in (20.0, 200.0, 300.0):
        print(f"{q:8.0f}  {t0:6.0f}  {t85(q, t0):8.2f}")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Q (J/mm)  T0 (C)  t8/5 (s)
     500      20      1.59
     500     200      3.32
     500     300      5.97
    1000      20      3.19
    1000     200      6.63
    1000     300     11.94
```

Doubling heat input doubles $t_{8/5}$, and preheating to 300 °C lengthens it by roughly a factor of 3.7 compared with room temperature. [Inference] A cooling time near 1.6 s on a hardenable steel would likely produce hard martensite in the HAZ, whereas the preheated cases would reduce that risk. Acceptable $t_{8/5}$ windows depend on the steel composition and are set by qualified procedures [Unverified: grade-specific].

#### Preheat and interpass control

- **Preheat** reduces the thermal gradient and cooling rate, drives off moisture, and lowers cracking risk.
- **Maximum interpass temperature** avoids overheating, softening, grain coarsening, and excess distortion.
- **Minimum interpass temperature** preserves the preheat benefit.

| Substrate condition | HAZ effect | Mitigation |
| --- | --- | --- |
| Quenched and tempered steel | Tempered (softened) zone, possible hard untempered martensite near the fusion line | Low heat input, preheat, post-deposition tempering |
| Age-hardened alloy (titanium, nickel, aluminum) | Local over-aging or re-solutionizing | Re-heat treat the full component if permitted |
| Annealed or normalized steel | Small property change | Standard preheat and stress relief |
| Cast alloy | Cracking near the fusion line; gas from porosity | Preheat, slow cooling, sealing or HIP of the casting |
| Work-hardened wrought material | Local recrystallization and softening | Reduce allowables in the HAZ |

#### Substrate as a heat sink

A thick substrate pulls heat out of the first layers rapidly, which can cause lack of fusion at the bond line. As the build grows, the substrate heats up and the later layers are hotter. Parameters (power, speed, dwell) therefore usually need adjustment from the first layers to steady state. Thin or isolated substrate regions overheat quickly, so add thermal mass or sequence deposition to spread heat.

### Residual Stress and Distortion

A deposit that is constrained by a cooler substrate develops tensile residual stress as it cools. For a thin deposit of thickness $h_f$ on a much thicker, uniform substrate of thickness $h_s$, the Stoney relation estimates the curvature $\kappa$ caused by a mean through-thickness deposit stress $\sigma_f$:

$$\kappa=\frac{6\,\sigma_f\,h_f\,(1-\nu_s)}{E_s\,h_s^{2}}$$

where $E_s$ and $\nu_s$ are the substrate modulus and Poisson ratio. For a substrate of length $L$, the mid-span deflection of the resulting circular arc is approximately $\delta\approx\kappa L^2/8$.

The relation assumes $h_f\ll h_s$, small deflection, and an equibiaxial stress state. Real deposits are anisotropic (higher stress along the bead) and not thin relative to the substrate for large features, so treat the result as a first screen.

```python
sigma = 300.0    # MPa, average deposit stress (illustrative)
h_f = 0.5        # mm, deposit thickness
E_s = 200e3      # MPa
nu = 0.30
L = 300.0        # mm, substrate length

for h_s in (10.0, 20.0, 40.0):
    kappa = 6 * sigma * h_f * (1 - nu) / (E_s * h_s**2)   # 1/mm
    radius_m = 1 / kappa / 1000.0
    sag_mm = kappa * L**2 / 8.0
    print(f"h_s = {h_s:4.0f} mm: R = {radius_m:6.1f} m, sag over {L:.0f} mm = {sag_mm:.3f} mm")
```

**Output** (formatting may vary slightly by platform):

```plaintext
h_s =   10 mm: R =   31.7 m, sag over 300 mm = 0.354 mm
h_s =   20 mm: R =  127.0 m, sag over 300 mm = 0.089 mm
h_s =   40 mm: R =  507.9 m, sag over 300 mm = 0.022 mm
```

Curvature scales with $1/h_s^2$, so doubling the substrate thickness cuts distortion by a factor of four. For the same one-sided deposit, a thin plate warps visibly while a thick one barely moves. A bimaterial CTE mismatch adds a differential strain on cooling, $\varepsilon_{mis}=(\alpha_d-\alpha_s)\Delta T$, on top of this effect.

**Distortion control:**

- Balance deposition about the substrate's neutral axis, for example by alternating sides or depositing symmetric features.
- Use skip or back-step sequences to spread heat.
- Clamp the substrate for deposition, but plan for springback when released.
- Choose thicker substrates, or add temporary stiffeners, near deposits.
- Preheat and hold uniform interpass temperatures to reduce gradients.
- Apply interlayer cold work (rolling or peening) where qualified; it relieves tensile stress in the deposit.
- Stress relieve before releasing fixtures and before final machining.
- Pre-bend the substrate in the opposite direction, using simulation-based or measured compensation.

### Registration, Toolpath Adaptation, and Datums

Conventional substrates carry manufacturing tolerances much looser than the AM process (forgings and castings especially), and they move under heat. The deposit must land on the **actual** surface, so registration and adaptive toolpaths matter as much as process parameters.

| Measure | Purpose |
| --- | --- |
| Machine datum features on the substrate before deposition | Provide stable references for registration, later setups, and final inspection |
| Probe or scan the substrate surface | Capture actual height, tilt, and position |
| Adapt the toolpath or build start height | First layers follow the real surface instead of nominal CAD |
| Keep datum features outside the heat-affected region | Prevent datum drift from thermal distortion |
| Re-measure after deposition and heat treatment | Update work offsets before final machining |
| Use permanent datum features | Datums that survive to final inspection avoid transfer error |

#### Scan-based plane fit

A least-squares plane fitted to probed heights gives the tilt and offset that the first layer must follow. The remaining non-planar residual sets the lower bound on first-layer height variation.

```python
import numpy as np

# Probed substrate height (mm) at four corners of a 100 x 60 mm deposition pad
x = np.array([0.0, 100.0, 0.0, 100.0])
y = np.array([0.0, 0.0, 60.0, 60.0])
z = np.array([0.10, 0.24, 0.06, 0.30])

A = np.column_stack([x, y, np.ones_like(x)])
(a, b, c), *_ = np.linalg.lstsq(A, z, rcond=None)
res = z - A @ np.array([a, b, c])

print(f"Plane: z = {a:.6f} x + {b:.6f} y + {c:.3f}")
print(f"Raw height range:         {np.ptp(z):.3f} mm")
print(f"Residual after plane fit: {np.ptp(res):.3f} mm")
print("Residuals (mm):", np.round(res, 3))
```

**Output** (formatting may vary slightly by platform):

```plaintext
Plane: z = 0.001900 x + 0.000167 y + 0.075
Raw height range:         0.240 mm
Residual after plane fit: 0.050 mm
Residuals (mm): [ 0.025 -0.025 -0.025  0.025]
```

Following the fitted plane reduces the height error that the first layer must absorb from 0.24 mm to 0.05 mm. The remaining ±0.025 mm is a twist term that a plane cannot follow, so use a non-planar slice (offset surface) if the first layer is thinner than this.

#### Powder bed fusion on a fixtured substrate

LPBF adds registration constraints because the substrate must sit in the powder bed:

- **Height and flush position.** The substrate top must sit at the build plane, with the substrate secured in a fixture or adapter plate so the recoater passes over it freely.
- **Flatness and parallelism.** For a substrate tilt $\theta$ (mm per mm) across length $L$ in the recoater plane, and flatness error $f$, the first-layer thickness varies by about:

$$\Delta t_1\approx\theta L+f$$

For example, 0.02 mm of tilt across 100 mm on a 0.04 mm nominal layer is a 50 % thickness variation. Machine substrate top faces parallel to the plate and level them in the fixture.

- **Scan-field alignment.** Position the build file relative to the substrate using fiducials, pins, or machine vision. Positioning accuracy is machine-dependent, typically in the range of about 0.05 to 0.2 mm [Unverified: system-specific].
- **Powder containment and consumption.** An adapter plate or frame limits powder wasted in gaps around the substrate.
- **Recoater clearance.** Clamps, bolts, and fixture features must stay below the powder bed surface and clear of the recoater blade.
- **Substrate surface.** A clean machined finish with controlled roughness supports consistent first-layer fusion. Substrates with high reflectivity at the laser wavelength, such as copper and aluminum, absorb little energy and need adjusted first-layer parameters.
- **Substrate outgassing and cleanliness.** Oils, coolants, and trapped fluids in blind holes can outgas during the build, so clean and dry the substrate thoroughly.

#### Tolerance stack-up

For $n$ independent contributors $\varepsilon_j$ (substrate tolerance, scan alignment, deposition positioning, distortion, machining setup):

$$\varepsilon^{worst}=\sum_{j=1}^{n}|\varepsilon_j|,\qquad \varepsilon^{RSS}=\sqrt{\sum_{j=1}^{n}\varepsilon_j^2}$$

The root-sum-square form assumes independence. [Inference] Distortion and thermal effects are often correlated between steps, so RSS may under-predict. Validate by measurement. Scanning the substrate and adapting the toolpath removes the largest term (substrate tolerance) from the stack.

### Feature Design Rules

Ranges below are indicative and [Unverified: system-, material-, and parameter-dependent].

| Item | LPBF | Laser DED (wire or powder) | WAAM | Cold spray |
| --- | --- | --- | --- | --- |
| Minimum wall or feature width | About 0.3 to 0.5 mm | About 1 to 3 mm | About 3 to 10 mm | Set by masking and nozzle spot size |
| Typical layer height | About 20 to 100 µm | About 0.2 to 1 mm | About 1 to 3 mm | Pass thickness in the tens of micrometers |
| Overhang capability | Limited; supports needed at low angles | Vertical or near-vertical walls preferred | Vertical walls preferred | Not applicable (line-of-sight) |
| Surface waviness | Low | Moderate | High | Rough as-sprayed |
| Machining allowance per finished surface | About 0.3 to 1 mm | About 1 to 3 mm | A few millimeters | Typically a fraction of a millimeter to about 1 mm |

General rules for features on substrates:

- Add **fillets** at the feature base and at corners to reduce stress concentration at the bond line.
- Avoid starting and stopping at the same location on every layer (this stacks defects and humps), so stagger start and stop positions.
- Keep features away from substrate edges and thin sections.
- Keep the substrate thick enough to take clamp loads and limit distortion, or add sacrificial stiffeners.
- Provide **cast-in or machined datum features** on the substrate, and keep them clear of the heat-affected region.
- Avoid placing fastener holes or sealing faces in the substrate within the HAZ unless their properties are verified.
- Provide clearance for the head or torch angle, and avoid deep narrow pockets between features.
- Prefer **vertical or low-angle build direction** relative to the substrate over steep overhangs, because unsupported overhangs on DED degrade quickly.
- For LPBF features that extend beyond the substrate edge, anchor supports to the substrate or build plate, and plan their removal.

### Mechanical Interface Concepts and Solid-State Bonding

| Method | How the bond forms | Substrate preparation | Considerations |
| --- | --- | --- | --- |
| Cold spray | Particles above a critical velocity deform and bond on impact | Fresh machined or grit-blasted, clean, dry surface | No melting, so no HAZ and little distortion; deposits may be porous and low in ductility as sprayed, and heat treatment or HIP can improve them [Unverified: material-dependent] |
| UAM | Ultrasonic vibration breaks oxide films and solid-state welds foil to substrate or prior layer | Clean flat surface; substrate clamped rigidly | Interfaces can be weak if oxide or contamination remains; combines with in-process milling |
| AFSD | Rotating tool plasticizes consumable rod against the substrate | Clean, flat, rigidly clamped substrate | High forces; substrate must resist deflection; large heated zone |
| Polymer-on-metal interlock | Polymer flows into holes, grooves, or knurls and solidifies | Machined undercuts, perforations, or texture | Strength depends on interlock geometry more than chemical bonding |

### Polymer and Composite Substrates

Features can also be printed on conventional polymer parts, composites, textiles, and even metal bodies.

| Aspect | Guidance |
| --- | --- |
| Adhesion mechanisms | Interdiffusion of polymer chains (same or compatible polymer), chemical bonding, and mechanical interlock |
| Surface treatment | Abrasion, plasma or corona treatment, primers, and cleaning to remove mold-release agents |
| Thermal limits | Deposition temperature must stay below the substrate's heat deflection temperature to avoid warping |
| CTE mismatch | Differential contraction on cooling causes peel stresses and warping |
| Orientation | Peel strength is much lower than shear strength, so design joints to load in shear |
| Moisture | Hygroscopic polymers should be dried before printing or bonding |

Interface strength between polymer layers and conventional substrates varies widely with material pair and processing, so test it on your own materials.

### Post-Deposition Treatment

| Treatment | Purpose | Considerations |
| --- | --- | --- |
| Stress relief | Reduce residual stress and distortion | Perform before releasing fixtures and before final machining; temperature must not damage the substrate condition |
| Post-weld or post-deposition heat treatment | Temper a hard HAZ, homogenize the deposit | Must be compatible with both materials |
| Solution treatment and aging | Restore strength in precipitation-hardened alloys | The whole component sees the cycle, so substrate and deposit both change |
| Hot isostatic pressing (HIP) | Close internal pores and lack-of-fusion defects in the deposit | Closes only defects not connected to the surface; may alter or distort the substrate; temperature may exceed the substrate's tempering temperature |
| Interlayer or post-deposit cold work | Lower tensile residual stress | Needs qualification; access and geometry limit its use |
| Machining | Reach final size and surface | Plan allowance and avoid undercutting the fusion line |

Whenever possible, qualify one heat treatment cycle valid for both substrate and deposit and then machine to final size. If the substrate was heat treated before deposition and must not be reprocessed, local post-deposition tempering is an alternative that needs its own qualification. Dimensional change from heat treatment varies by alloy and geometry, so measure after treatment instead of assuming none.

### Machining Allowance and Finishing

Machining allowance must cover the deposit's waviness, the substrate's variation, and distortion. Scan the as-deposited part and align it to the finished CAD with a **max-min stock alignment** (an alignment that maximizes the smallest remaining stock over all surfaces to be finished), so no surface is left with unmachined as-deposited material.

Finishing guidelines:

- Machine the interface region with a smooth transition. Avoid creating undercuts or sharp steps at the fusion line.
- Rough symmetrically and release clamps before finish passes, so locked-in stress does not spring the part after unclamping.
- Remove sacrificial clamping tabs and stiffeners last.
- Where internal passages inside features are unreachable by tools, specify as-built tolerances or use abrasive flow, chemical, or electrochemical finishing.

### Inspection and Qualification

#### Process control

- **Substrate certification:** material certificate, heat-treatment records, and incoming inspection of chemistry, hardness, and dimensions.
- **Surface inspection before deposition:** penetrant or magnetic particle inspection of the prepared surface.
- **In-process monitoring:** melt pool monitoring, thermal imaging, interpass pyrometry, arc voltage and current logging, and shielding gas oxygen monitoring.
- **Parameter traceability:** record deposition parameters, feedstock lot, and substrate serial number for each part.

#### Verification of the interface and deposit

| Method | What it finds | Notes |
| --- | --- | --- |
| Scanning (structured light) or coordinate measuring machine (CMM) | Geometry and stock margin | Before and after machining |
| Dye penetrant / magnetic particle | Surface-breaking cracks | Final surfaces and machined interface edges |
| Ultrasonic testing | Lack of fusion and bond-line defects | Interface geometry and grain structure affect interpretation |
| Radiography / computed tomography | Porosity, lack of fusion, inclusions | Resolution depends on part size and density |
| Macro- and micro-section | Dilution, HAZ extent, fusion-line quality | Destructive; for qualification and witness coupons |
| Hardness traverse across the interface | HAZ softening or hardening | Compare against specification limits |
| Tensile adhesion or transverse tensile test | Interface strength | Standard coating tests such as ASTM C633 are used for sprayed deposits; orientation relative to the interface matters |
| Shear, bend, and fatigue tests across the interface | Capability of the hybrid joint | Use witness coupons or cut-ups |

**Witness coupons:** deposit identical features on small substrate coupons alongside every part or batch and test them, so each production lot has traceable evidence of interface quality.

#### Qualification

[Inference] Qualification requirements depend on industry, part criticality, and the governing specification, and many existing standards were written for monolithic parts, so hybrid construction often needs program-specific qualification.

1. Define the qualified combination: substrate alloy, product form and condition; deposit alloy and feedstock specification; process, machine, and parameter set.
2. Identify the critical process variables (power, speed, interpass temperature, shielding, standoff) and their allowable windows.
3. Establish property data for the deposit, the HAZ, and the interface, with statistically meaningful test counts.
4. Define the NDT plan, including detectability of defects at the interface.
5. Run a first-article build with full destructive evaluation.
6. Maintain change control: any change in substrate source, heat treatment, feedstock, or machine requires assessment and possibly requalification.

Relevant references include ISO/ASTM 52900 (AM terminology) and ISO/ASTM 52921 (coordinate systems and part orientation), and process-qualification documents such as AWS D20.1 and ISO/ASTM 52904 for certain process types [Unverified: confirm scope and current editions for your application].

### Economics and Material Utilization

Buy-to-fly ratio and utilization are:

$$BTF=\frac{m_{raw}}{m_{final}},\qquad \eta=\frac{1}{BTF}$$

For a hybrid part, $m_{raw}$ is the purchased substrate mass plus the feedstock mass. Feedstock mass is the deposited mass (finished features plus machining allowance) divided by the deposition efficiency.

```python
m_final = 8.0           # kg, finished part
m_billet = 60.0         # kg, solid billet route (illustrative)
m_substrate = 7.0       # kg, purchased substrate plate (illustrative)
m_deposit = 3.5         # kg, deposited mass including machining allowance
eta_dep = 0.95          # fraction of feedstock that ends up in the deposit

feedstock = m_deposit / eta_dep
raw_hybrid = m_substrate + feedstock

btf_hybrid = raw_hybrid / m_final
btf_billet = m_billet / m_final
print(f"Feedstock consumed: {feedstock:.2f} kg")
print(f"BTF hybrid: {btf_hybrid:.2f}  (utilization {100 / btf_hybrid:.1f} %)")
print(f"BTF billet: {btf_billet:.2f}  (utilization {100 / btf_billet:.1f} %)")
```

**Output** (formatting may vary slightly by platform):

```plaintext
Feedstock consumed: 3.68 kg
BTF hybrid: 1.34  (utilization 74.9 %)
BTF billet: 7.50  (utilization 13.3 %)
```

The inputs are illustrative. Real comparisons must also include machine time, substrate preparation, heat treatment, inspection, and qualification cost. Powder DED has lower deposition efficiency than wire processes, so feedstock use is higher for the same deposited mass. The hybrid route usually pays off when the feature volume is small compared with the substrate volume and when the part geometry makes a full billet route wasteful. It loses its advantage when the features dominate the volume, because the interface and qualification costs are then paid without saving much material.

### Application Examples

| Application | Substrate | Additive feature | Rationale |
| --- | --- | --- | --- |
| Aerospace structural fitting | Titanium plate or forging | WAAM or DED ribs and bosses | Large part, lower BTF, fewer machining hours |
| Worn shaft repair | Steel shaft | Cladding on the journal | Restores dimension and adds a wear-resistant surface |
| Turbine component repair | Existing blade or blisk | Rebuilt tip or edge | Extends life of high-value hardware |
| Heat exchanger baseplate | Copper or aluminum plate | LPBF fin or lattice arrays | Complex thermal geometry on a standard plate |
| Mold or die | Tool steel block | Conformal features or local repair | Local geometry or damage rebuild |
| Valve or pump housing | Cast body | Corrosion-resistant overlay in the wetted region | Alloy only where needed |
| Marine or oil and gas component | Forged steel body | Corrosion-resistant overlay | Thickness driven by corrosion allowance |
| Custom hardware variants | Standard plate or forging | Variant-specific brackets and interfaces | Shared substrate, low tooling cost |
| Plastic part with printed insert | Injection-molded part | Printed clip, boss, or lattice | Adds variant features without a new mold |

### Common Defects and Mitigation

| Defect | Likely cause | Mitigation |
| --- | --- | --- |
| Lack of fusion at the interface | Contaminated or oxidized surface; low first-layer energy; substrate heat sink; poor registration | Fresh machining and cleaning, higher energy on first layers, preheat, scan-adaptive toolpath |
| Cracking in the HAZ or fusion zone | Hardenable substrate, high restraint, hydrogen | Preheat, controlled cooling, dry feedstock and surface, post-deposition heat treatment |
| Porosity in the deposit | Contamination, moisture, shielding failure, porous cast substrate | Cleaning, drying, gas coverage, substrate sealing or HIP |
| Excess dilution | High heat input or low deposition per unit length | Reduce energy, adjust speed and feed, add buffer layers |
| Brittle interface phase | Incompatible alloy pair | Choose a compatible pair, use graded interlayers or a solid-state process |
| Substrate distortion | Asymmetric heat, thin section, unrelieved stress | Balanced sequencing, stiffening, stress relief, simulation-based compensation |
| Softening of heat-treated substrate | HAZ tempering or over-aging | Lower heat input, local cooling, re-heat treatment or relocate the feature |
| Feature misplacement | Substrate tolerance not accounted for | Scan the substrate, adapt toolpath, register on datum features |
| Recoater collision or uneven first layer (LPBF) | Substrate not flush, tilted, or distorted | Flatness and parallelism control, fixture design, height check before the build |
| Insufficient stock after machining | Underestimated waviness or distortion | Scan before machining, increase allowance, best-fit alignment |
| Oxidation or alpha case (reactive metals) | Poor shielding atmosphere | Inert chamber or trailing shield, oxygen monitoring |
| Weak solid-state bond | Oxide or contamination at the interface; insufficient impact velocity or pressure | Cleaner surface preparation, parameter qualification, adhesion testing |
| Galvanic corrosion in service | Dissimilar metals in an electrolyte | Compatible pair selection, coatings, isolation |
| Polymer interface peel | Low surface energy, contamination, CTE mismatch | Surface treatment, interlock geometry, shear-loaded joint design |

### Safety and Environmental Notes

- **Coated substrates:** heating galvanized, cadmium-plated, chromium-plated, or painted surfaces releases toxic fumes. Remove coatings completely before deposition.
- **Reactive and fine powders:** titanium, aluminum, and magnesium powders carry fire and explosion risk. Use proper handling, extraction, and inert-atmosphere practice.
- **Radiation and arc flash:** arc, laser, and electron beam processes need appropriate eye and skin protection and enclosures.
- **Inert gas hazards:** argon and other shielding gases displace oxygen in enclosed spaces. Ensure ventilation and oxygen monitoring.
- **Hydrogen and gas systems:** leak check supply lines and ventilate.
- **Hot substrates and fixtures:** burn hazards persist long after deposition ends.
- **Heavy substrates:** use rated lifting equipment and secure fixturing.
- **Polymer materials:** printing heated polymers and cleaning solvents release fumes, so ventilate.

Procedures and hazards vary by process, material, and equipment, so follow supplier, regulatory, and site safety documentation.

### Workflow Checklist

1. Define the finished part, functional datums, and the split between substrate and additive features.
2. Select substrate form, alloy, and condition, and check metallurgical compatibility with the deposit.
3. Choose a deposition process based on feature size, accuracy, substrate heat sensitivity, and chamber or reach limits.
4. Design interface geometry (fillets, steps, grooves) and place it away from peak stress.
5. Machine datum features and the deposition surface; remove coatings, scale, and damaged layers.
6. Clean, degrease, remove oxide, dry, and inspect the prepared surface.
7. Scan the substrate; fit the surface and adapt the toolpath or build file.
8. Fixture, register, and preheat as required; deposit with controlled interpass temperature and sequencing.
9. Stress relieve or heat treat with a cycle valid for both materials.
10. Scan, align for stock margin, and machine to final size.
11. Inspect the interface and features, test witness coupons, and update parameters from measured results.

**Key Points**

- Building features on a permanent conventional substrate lowers buy-to-fly ratio and build time, but makes the interface a designed, inspected, and qualified feature.
- Compatibility between substrate and deposit (chemistry, CTE, heat treatment response, hardenability) decides whether a pair is viable. Incompatible pairs need interlayers, graded transitions, or solid-state processes.
- Surface preparation controls bond quality: remove scale, coatings, and damaged layers, clean immediately before deposition, and deposit onto fresh machined surfaces.
- Dilution follows $D=A_s/(A_s+A_d)$ or $D=(w_m-w_d)/(w_s-w_d)$, and overlays often need several layers to reach intended chemistry.
- Heat input $Q=\eta_aP/v$ sets HAZ width and cooling rate. For hardenable steels, $t_{8/5}$ is a useful screen, and preheat lengthens it substantially.
- Distortion from a one-sided deposit scales as $1/h_s^2$ (Stoney relation), so substrate thickness, balanced deposition, and stress relief are the main controls.
- Register the deposit to the actual substrate: machine datum features, scan, and adapt the toolpath. In LPBF, substrate flatness, parallelism, flush height, and scan-field alignment are first-order constraints.
- Heat treatment must be valid for both substrate and deposit. HIP closes internal but not surface-connected defects.
- Solid-state processes (cold spray, UAM, AFSD) avoid HAZ and dilution but depend on clean surfaces, adequate bonding parameters, and adhesion testing.
- Qualification requires interface-specific testing, witness coupons, and change control, because standards written for monolithic parts may not cover hybrid construction.

**Related Topics**

- Near net shape strategy and machining allowance sizing
- Datum transfer and fixturing for additive parts
- Directed energy deposition process physics and parameter control
- Wire arc additive manufacturing path planning and thermal management
- Laser powder bed fusion on pre-existing components
- Cold spray, ultrasonic additive manufacturing, and friction-based deposition
- Cladding, hardfacing, and surface overlay design
- Repair and remanufacturing with scan-adaptive toolpaths
- Dissimilar metal joining and functionally graded materials
- Residual stress modeling and distortion compensation
- Hybrid additive-subtractive machines and in-process machining
- Qualification and certification of hybrid additive components