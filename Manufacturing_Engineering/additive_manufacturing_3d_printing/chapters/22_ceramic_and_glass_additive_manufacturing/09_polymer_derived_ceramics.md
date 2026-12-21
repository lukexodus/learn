## Polymer Derived Ceramics


### Overview

Polymer derived ceramics (PDCs) are ceramics made by thermally converting (pyrolyzing) a silicon-based **preceramic polymer** in a controlled atmosphere, instead of sintering ceramic powder. The polymer is first shaped and crosslinked into a solid "green" body, then heated, typically to 800-1400 °C, where the organic groups decompose and the polymer becomes an amorphous inorganic network. Further heating can crystallize it into nanocomposite or polycrystalline phases.

This route suits additive manufacturing (AM) because the shaping step happens while the material is still a polymer. Equipment developed for polymer AM can therefore build complex ceramic geometries that are hard or impossible to reach by powder processing, machining, or casting. Examples are fine lattices, thin-walled cellular structures, and micro-architectures.

| Aspect | Powder-based ceramic AM | Polymer derived ceramic AM |
| --- | --- | --- |
| Feedstock | Ceramic powder in binder, slurry, or bed | Liquid or solid preceramic polymer, often with fillers |
| Shaping step | Ceramic-loaded material is shaped | Polymer is shaped and crosslinked |
| Densification | Binder burnout, then sintering (often above 1400 °C) | Pyrolysis (800-1400 °C), no sintering aid needed |
| Shrinkage | Often about 15-25% linear (solids-loading dependent) | Often about 20-30% linear for unfilled polymers |
| Composition | Mostly oxides, carbides, nitrides in conventional phases | Si-O-C, Si-C-N, Si-B-C-N, and related amorphous networks |
| Feature scale | Limited by particle size and light scattering | Fine features possible, down to micrometer scale with photopolymerization |
| Main weakness | Light scattering, sintering distortion | Gas evolution, high shrinkage, crack risk in thick sections |

**Key Points**

- A PDC is defined by its processing route (polymer to ceramic), not by one fixed composition.
- Because the part shrinks 20-30% linearly (often more for organic-rich formulations), dimensional compensation and slow, controlled pyrolysis are central to every PDC AM workflow.
- Dense, crack-free parts are easiest to make as thin-walled, open, or lattice geometries. Thick monolithic sections need fillers, slow heating, or repeated infiltration.

---

### Preceramic Polymer Chemistry

#### General Backbone

Most preceramic polymers have a silicon-based backbone with organic side groups:

$$[\,R_1R_2\mathrm{Si}\text{-}X\,]_n$$

where $R_1$ and $R_2$ are organic substituents (H, CH₃, vinyl, phenyl) and $X$ is the linking group that determines the ceramic family.

| Polymer class | Linking group $X$ | Typical ceramic (inert pyrolysis) | Example commercial or research precursors |
| --- | --- | --- | --- |
| Polysiloxane / polysilsesquioxane | O | Silicon oxycarbide (SiOC) | Polymethylsilsesquioxane (e.g., Silres MK), methyl- and vinyl-functional silicones |
| Polycarbosilane | CH₂ (or similar carbon bridge) | Silicon carbide (SiC), often with excess carbon | Allylhydridopolycarbosilane (e.g., SMP-10), Yajima-type polycarbosilane |
| Polysilazane / polycarbosilazane | NH | Silicon carbonitride (SiCN) | Durazane-type polysilazanes, polyvinylsilazanes |
| Polysilylcarbodiimide | N=C=N | SiCN | Research precursors synthesized via carbodiimide chemistry |
| Polyborosilazane / boron-modified | NH with boron groups | Silicon boron carbonitride (SiBCN) | Boron-modified polysilazanes |

Pyrolysis atmosphere changes the product. Polysilazane pyrolysis in nitrogen or argon gives SiCN, while ammonia removes carbon and pushes the product toward silicon nitride-like compositions. Air oxidizes the part toward silica.

#### Crosslinking Chemistries

A preceramic polymer must be crosslinked before pyrolysis. Otherwise it melts, evaporates as low-mass fragments, and gives a low ceramic yield. The main routes are:

| Route | Reaction | Trigger | AM relevance |
| --- | --- | --- | --- |
| Hydrosilylation | Si-H adds across C=C (vinyl or allyl) with a platinum catalyst | Heat or catalyst activation | Used in extrusion inks and cast preforms. Pot life is limited once the catalyst is added. |
| Condensation | Si-OH or Si-OR groups form Si-O-Si, releasing water or alcohol | Heat, with amine, tin, zinc, or titanium catalysts | Common in polysiloxane powders and slow-cure inks. Releases byproducts. |
| Radical crosslinking | Peroxide (e.g., dicumyl peroxide) generates radicals that couple vinyl or methyl groups | About 120-160 °C | Used as a thermal post-cure. |
| Thiol-ene photopolymerization | Thiol (S-H) adds to vinyl (C=C) under radical conditions | UV or violet light with a photoinitiator | Main route for vat photopolymerization. Low oxygen inhibition and relatively uniform networks. |
| (Meth)acrylate photopolymerization | Radical chain growth of acrylate or methacrylate groups | UV or violet light with a photoinitiator | Fast cure, but organic content lowers ceramic yield. |
| Transamination / dehydrocoupling | Si-N or Si-H groups react, releasing NH₃ or H₂ | Heat | Typical for polysilazanes. Moisture-sensitive. |

---

### Polymer-to-Ceramic Conversion

Heating a crosslinked preceramic polymer moves it through several regimes. The exact temperatures depend on the precursor and atmosphere.

| Stage | Approx. temperature | Processes | Practical consequence |
| --- | --- | --- | --- |
| Crosslinking / post-cure | 100-400 °C | Completion of network formation, release of residual solvent or low-mass species | Raises ceramic yield and green strength |
| Organic-to-inorganic transition | 400-800 °C | Cleavage of Si-C, C-H, Si-H bonds, release of H₂, CH₄, hydrocarbons, H₂O (and NH₃ for polysilazanes) | Largest mass loss and shrinkage, highest cracking risk |
| Ceramization | 800-1100 °C | Residual hydrogen released, network becomes amorphous Si-O-C or Si-C-N | Part is now a hard amorphous ceramic |
| Phase separation / crystallization | About 1200-1500 °C | SiOC separates into silica-rich regions, SiC nanocrystals, and turbostratic carbon. SiCN crystallizes to Si₃N₄ and SiC. | Properties shift. Above roughly 1400-1500 °C, carbothermal reactions can release CO and SiO. |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" role="img">
<title>Polymer-to-Ceramic Conversion Stages (svg_diagram)</title>
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Polymer-to-Ceramic Conversion Stages (svg_diagram)</text>
<rect x="100" y="50" width="120" height="56" fill="#4a90d9" fill-opacity="0.35" stroke="#4a90d9" stroke-width="2" />
<text x="160" y="82" text-anchor="middle" font-size="12" fill="currentColor">Cure / crosslink</text>
<rect x="220" y="50" width="160" height="56" fill="#e0a030" fill-opacity="0.35" stroke="#e0a030" stroke-width="2" />
<text x="300" y="82" text-anchor="middle" font-size="12" fill="currentColor">Organic to inorganic</text>
<rect x="380" y="50" width="160" height="56" fill="#5cb85c" fill-opacity="0.35" stroke="#5cb85c" stroke-width="2" />
<text x="460" y="82" text-anchor="middle" font-size="12" fill="currentColor">Amorphous ceramic</text>
<rect x="540" y="50" width="120" height="56" fill="#d9534f" fill-opacity="0.35" stroke="#d9534f" stroke-width="2" />
<text x="600" y="82" text-anchor="middle" font-size="12" fill="currentColor">Phase separation</text>
<line x1="60" y1="130" x2="670" y2="130" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="125" x2="60" y2="135" stroke="currentColor" stroke-width="1.5" />
<line x1="140" y1="125" x2="140" y2="135" stroke="currentColor" stroke-width="1.5" />
<line x1="220" y1="125" x2="220" y2="135" stroke="currentColor" stroke-width="1.5" />
<line x1="300" y1="125" x2="300" y2="135" stroke="currentColor" stroke-width="1.5" />
<line x1="380" y1="125" x2="380" y2="135" stroke="currentColor" stroke-width="1.5" />
<line x1="460" y1="125" x2="460" y2="135" stroke="currentColor" stroke-width="1.5" />
<line x1="540" y1="125" x2="540" y2="135" stroke="currentColor" stroke-width="1.5" />
<line x1="620" y1="125" x2="620" y2="135" stroke="currentColor" stroke-width="1.5" />
<text x="60" y="152" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="140" y="152" text-anchor="middle" font-size="11" fill="currentColor">200</text>
<text x="220" y="152" text-anchor="middle" font-size="11" fill="currentColor">400</text>
<text x="300" y="152" text-anchor="middle" font-size="11" fill="currentColor">600</text>
<text x="380" y="152" text-anchor="middle" font-size="11" fill="currentColor">800</text>
<text x="460" y="152" text-anchor="middle" font-size="11" fill="currentColor">1000</text>
<text x="540" y="152" text-anchor="middle" font-size="11" fill="currentColor">1200</text>
<text x="620" y="152" text-anchor="middle" font-size="11" fill="currentColor">1400</text>
<text x="365" y="176" text-anchor="middle" font-size="12" fill="currentColor">Pyrolysis temperature (°C), inert atmosphere</text>
<line x1="220" y1="106" x2="220" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<line x1="380" y1="106" x2="380" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<line x1="540" y1="106" x2="540" y2="250" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<text x="160" y="205" text-anchor="middle" font-size="11" fill="currentColor">Hydrosilylation,</text>
<text x="160" y="221" text-anchor="middle" font-size="11" fill="currentColor">condensation,</text>
<text x="160" y="237" text-anchor="middle" font-size="11" fill="currentColor">radical, thiol-ene</text>
<text x="300" y="205" text-anchor="middle" font-size="11" fill="currentColor">H2, CH4 release</text>
<text x="300" y="221" text-anchor="middle" font-size="11" fill="currentColor">peak mass loss</text>
<text x="300" y="237" text-anchor="middle" font-size="11" fill="currentColor">peak cracking risk</text>
<text x="460" y="205" text-anchor="middle" font-size="11" fill="currentColor">SiOC / SiCN network</text>
<text x="460" y="221" text-anchor="middle" font-size="11" fill="currentColor">amorphous, stable</text>
<text x="600" y="205" text-anchor="middle" font-size="11" fill="currentColor">SiC, SiO2, C domains</text>
<text x="600" y="221" text-anchor="middle" font-size="11" fill="currentColor">crystallization</text>
<text x="365" y="285" text-anchor="middle" font-size="11" fill="currentColor">Approximate ranges; they vary with precursor, atmosphere, and heating rate</text>
</svg>

#### Mass Yield and Shrinkage

The **ceramic yield** $Y$ is the fraction of the crosslinked mass that survives pyrolysis:

$$Y = \frac{m_{\text{ceramic}}}{m_{\text{green}}}$$

Typical ranges are broad. Highly crosslinked polysiloxanes and polycarbosilanes often reach about 60-85%, while organic-rich photocurable formulations (with acrylate diluents) can fall well below that.

If a part shrinks isotropically and the bulk densities (including any porosity) before and after are $\rho_0$ and $\rho_c$, the volume ratio is:

$$\frac{V}{V_0} = Y\,\frac{\rho_0}{\rho_c}$$

and the linear shrinkage is:

$$S_L = 1-\left(Y\,\frac{\rho_0}{\rho_c}\right)^{1/3}$$

To obtain a target final dimension, scale the printed (green) CAD model by:

$$k = \frac{1}{1-S_L}$$

This is a first-order estimate. Real parts show anisotropic shrinkage, especially when layer structure, filler orientation, or cure gradients are present, so calibrate $k$ with test coupons for each formulation and pyrolysis schedule.

**Key Points**

- Shrinkage comes from two sources: mass loss (gas release) and densification of the remaining network.
- A higher ceramic yield and a higher green density both reduce shrinkage and the risk of cracking.
- The shrinkage law is a design tool, not a guarantee. Always verify against measured parts.

---

### Resulting Ceramic Systems and Microstructure

#### Silicon Oxycarbide (SiOC)

SiOC is the most widely used PDC in AM because polysiloxanes are inexpensive, air-stable, and easy to photocure. Its structure is a network of mixed silicon tetrahedra:

$$\mathrm{SiC}_x\mathrm{O}_{4-x}\quad (x = 0 \text{ to } 4)$$

plus a separate phase of "free carbon" (turbostratic, graphene-like carbon). Above about 1200 °C it phase-separates into nanodomains of silica-rich glass, SiC, and carbon. The carbon content and its connectivity control electrical conductivity, so SiOC can range from insulating to semiconducting depending on precursor and temperature.

#### Silicon Carbonitride (SiCN) and SiBCN

Polysilazane-derived SiCN retains an amorphous structure to higher temperatures than SiOC and has strong creep and oxidation resistance. Adding boron (SiBCN) pushes the amorphous stability limit and creep resistance higher still.

#### Silicon Carbide (SiC)

Polycarbosilane precursors give SiC-rich ceramics. They begin amorphous and crystallize to β-SiC at around 1200-1400 °C or above. The theoretical density of crystalline β-SiC is about 3.2 g/cm³, and PDC-derived SiC is usually lower because of residual amorphous phase and porosity.

| Property | SiOC | SiCN | SiC (polycarbosilane-derived) | SiBCN |
| --- | --- | --- | --- | --- |
| Typical precursor | Polysiloxane, polysilsesquioxane | Polysilazane, polysilylcarbodiimide | Polycarbosilane | Boron-modified polysilazane |
| Amorphous stability (inert gas) | Up to roughly 1200-1400 °C | Up to roughly 1400-1500 °C | Crystallizes from roughly 1200-1400 °C | Reported stable to roughly 1700 °C or higher |
| Distinctive features | Easy photocuring, tunable carbon content, lithium storage | High-temperature creep resistance, piezoresistivity | Hardness, thermal conductivity after crystallization | Exceptional thermal stability and creep resistance |
| Main caution | Phase separation and CO release at high temperature | Moisture-sensitive precursors | Crack-prone, needs a high-purity inert atmosphere | Precursor cost and availability |

The ranges in this table are indicative literature values. Actual properties vary with precursor, crosslinking, pyrolysis protocol, porosity, and filler content.

---

### AM Routes for Polymer Derived Ceramics

| Route | Feedstock | Typical feature scale | Strengths | Key issues |
| --- | --- | --- | --- | --- |
| Vat photopolymerization (SLA, DLP, LCD) | Photocurable preceramic resin, optionally filled | Tens to hundreds of micrometers in the green state | High resolution and surface quality, complex lattices | Needs photocurable chemistry, high shrinkage, limited thick-section integrity |
| Direct ink writing (DIW) | Shear-thinning paste of preceramic polymer, often with fillers | About 100 µm to 1 mm nozzles | Wide material freedom, filled and foamed structures, large lattices | Rheology control, sagging, drying cracks |
| Filament extrusion (FFF) | Thermoplastic filament loaded with preceramic polymer and/or ceramic filler | About 0.2-0.6 mm nozzles | Low-cost hardware | Large binder fraction must burn out, so the part is often not purely PDC |
| Powder bed fusion / binder jetting | Solid preceramic polymer powder, usually with fillers | Particle-size limited | No supports in the powder bed | Low green density, porous parts, often need infiltration and re-pyrolysis |
| Two-photon polymerization (TPP) | Photocurable preceramic resin | Roughly sub-micrometer to micrometer voxels | Micro- and nano-architectures | Very small build volumes, slow writing, large shrinkage |
| Foaming with AM | Preceramic polymer plus blowing agent or sacrificial template | Cellular scale | Hierarchical porosity | Pore-size control |

#### Vat Photopolymerization

Vat photopolymerization of preceramic resins was demonstrated for SiOC in 2016 (Eckel et al., *Science*), using a thiol-ene polysiloxane formulation. Related work has produced SiC-rich and SiCN parts from photocurable polycarbosilanes and polysilazanes.

An illustrative photocurable SiOC resin:

| Component | Role | Illustrative content |
| --- | --- | --- |
| Vinyl-functional polysiloxane | Preceramic backbone and "ene" component | Balance of formulation |
| Mercapto-functional polysiloxane | Thiol crosslinker | Roughly stoichiometric thiol-to-vinyl ratio |
| Photoinitiator (TPO, BAPO) | Generates radicals under light | About 0.5-2 wt% |
| UV absorber or dye | Limits cure depth, improves Z resolution | About 0.01-0.5 wt%, tuned experimentally |
| Radical inhibitor | Extends pot life | Trace to about 0.1 wt% |
| Optional fillers (SiC, Al₂O₃) | Reduce shrinkage and cracking | Often 10-40 vol%, raises viscosity and light scattering |
| Optional reactive diluent | Lowers viscosity | Keep minimal, because organics lower ceramic yield |

These values are starting points for formulation work, not a validated recipe.

The cure depth $C_d$ follows the Jacobs working curve, which relates cured depth to exposure energy per area $E$ through the resin's penetration depth $D_p$ and critical exposure $E_c$:

$$C_d = D_p \ln\!\left(\frac{E}{E_c}\right)$$

Filled and scattering formulations have a shorter effective $D_p$, so exposure must be recalibrated for each filler loading.

After printing, parts are cleaned of uncured resin (solvent such as isopropanol, with brief wash times to avoid swelling), fully dried, and given a UV and/or thermal post-cure to complete crosslinking before pyrolysis.

#### Direct Ink Writing

DIW inks are typically preceramic polymer plus filler plus a rheology modifier. They must be shear-thinning so they flow through the nozzle but hold shape after deposition. Lattice and woodpile structures dominate because spanning filaments need support from underlying layers. Hydrosilylation or condensation catalysts are often added to the ink or applied as a thermal cure after printing.

#### Powder-Based and Filament Routes

Powder-bed approaches sinter or bind preceramic polymer powders (often with SiC, Si, or Al₂O₃ fillers). Because the green density is low, the pyrolyzed part is typically porous and often densified by repeated infiltration (see PIP below). Filament-based routes load a thermoplastic with preceramic polymer and fillers, and burnout of the thermoplastic matrix adds mass loss and shrinkage.

#### Two-Photon Polymerization

TPP writes inside a resin volume with a tightly focused femtosecond laser, producing sub-micrometer features. Pyrolysis shrinks these further, giving ceramic micro- and nano-lattices. Build volumes are small and writing speeds are slow.

---

### Fillers and Shrinkage Control

Fillers are added to reduce shrinkage, relieve stress, and provide escape paths for gas.

| Filler type | Examples | Mechanism |
| --- | --- | --- |
| Passive (inert) | SiC, Al₂O₃, SiO₂, Si₃N₄, ZrO₂, graphite | Dilutes the shrinking polymer fraction and creates diffusion channels for gas |
| Active (reactive) | Si, Al, Ti, Cr, B, MoSi₂, TiSi₂ | React with decomposition products or the atmosphere, forming carbides, nitrides, or silicides with a volume increase that offsets shrinkage |

Examples of active-filler reactions:

$$\mathrm{Ti} + \mathrm{C} \rightarrow \mathrm{TiC}$$



$$3\,\mathrm{Si} + 2\,\mathrm{N_2} \rightarrow \mathrm{Si_3N_4}$$

Active-filler controlled pyrolysis can give near-net-shape parts in thicker sections, but the final composition is a composite and the reaction temperature, atmosphere, and filler particle size must be matched. Fillers also scatter light in photopolymerization, so they reduce cure depth and resolution and increase resin viscosity.

---

### Pyrolysis Protocol

Pyrolysis is carried out in a tube or chamber furnace under flowing inert gas, or in vacuum for some systems. Oxygen leaks produce silica scale or whitening, so leak-check the system and use high-purity gas.

| Stage | Range | Typical rate / hold | Purpose |
| --- | --- | --- | --- |
| Post-cure | About 80-250 °C | 1-2 K/min, hold 1-4 h | Complete crosslinking, raise ceramic yield |
| Decomposition window | 400-800 °C | Often 0.2-1 K/min | Controlled release of gases through the weakest range of the part |
| Ceramization | 800-1100 °C | 2-5 K/min, hold 1-2 h | Remove residual hydrogen, form the amorphous ceramic |
| Optional annealing | 1200-1600 °C | 3-5 K/min | Phase separation and crystallization |
| Cooling | To room temperature | About 2-5 K/min | Avoid thermal shock |

These are typical values for small to medium parts. Larger or thicker parts generally need slower rates, and the correct schedule depends on the precursor, filler loading, and geometry.

| Atmosphere | Effect |
| --- | --- |
| Argon | Standard inert choice, avoids nitrogen incorporation |
| Nitrogen | Inert for many systems, but can nitridize silicon-containing fillers or react at high temperature |
| Ammonia | Removes carbon, pushes polysilazane products toward nitrogen-rich compositions |
| Air | Oxidizes to silica. Used deliberately only for oxide or surface-oxide formation. |

Place parts on a setter of graphite, alumina, or boron nitride-coated plate that tolerates shrinkage without friction, and avoid unsupported cantilevers.

#### Polymer Infiltration and Pyrolysis (PIP)

PIP densifies a porous PDC or filled ceramic body. The part is infiltrated with liquid precursor under vacuum or pressure, crosslinked, and pyrolyzed again. Each cycle fills part of the open porosity, and several cycles (commonly about 3-10) raise density at the cost of long processing time.

```mermaid
flowchart TD
    A["Preceramic polymer + photoinitiator / catalyst / fillers"] --> B{"AM shaping route"}
    B -- "Vat photopolymerization" --> C["Green body"]
    B -- "Direct ink writing" --> C
    B -- "Filament extrusion" --> C
    B -- "Powder bed" --> C
    B -- "Two-photon polymerization" --> C
    C --> D["Clean and remove uncured material"]
    D --> E["Post-cure / thermal crosslinking, about 100-250 C"]
    E --> F["Pyrolysis in inert gas, slow ramp through 400-800 C"]
    F --> G["Amorphous PDC part"]
    G --> H{"Further treatment"}
    H -- "Densify" --> I["Polymer infiltration and pyrolysis, repeated"]
    H -- "Crystallize" --> J["Anneal above about 1200 C"]
    H -- "Finish" --> K["Machining, coating, testing"]
    I --> K
    J --> K
```

---

### Worked Example

The script estimates shrinkage and the CAD scale factor from an assumed ceramic yield and densities, then totals the duration of a pyrolysis schedule. All input values are illustrative assumptions, not measured data.

**Example**

```python
def linear_shrinkage(mass_yield, rho_green, rho_ceramic):
    vol_ratio = mass_yield * rho_green / rho_ceramic
    return 1.0 - vol_ratio ** (1.0 / 3.0), vol_ratio

mass_yield = 0.80      # ceramic yield (assumed)
rho_green = 1.10       # green body bulk density, g/cm^3 (assumed)
rho_ceramic = 2.10     # pyrolyzed bulk density, g/cm^3 (assumed)

s_lin, vol_ratio = linear_shrinkage(mass_yield, rho_green, rho_ceramic)
scale = 1.0 / (1.0 - s_lin)

print(f"Linear shrinkage: {s_lin * 100:.2f} %")
print(f"Volumetric shrinkage: {(1.0 - vol_ratio) * 100:.2f} %")
print(f"CAD scale factor: {scale:.3f}")

for final_mm in (10.0, 2.0, 0.5):
    print(f"Final {final_mm:.2f} mm -> print {final_mm * scale:.2f} mm")

# Pyrolysis schedule: (start C, end C, rate K/min, hold min)
segments = [
    (25, 400, 2.0, 0),
    (400, 800, 0.5, 0),
    (800, 1000, 2.0, 120),
]

total_min = 0.0
for i, (t0, t1, rate, hold) in enumerate(segments, start=1):
    ramp = (t1 - t0) / rate
    total_min += ramp + hold
    print(f"Segment {i}: {t0} -> {t1} C at {rate:.1f} K/min: {ramp:.1f} min ramp, {hold} min hold")

print(f"Total (excluding cooling): {total_min:.1f} min ({total_min / 60:.1f} h)")
```

**Output**



```
Linear shrinkage: 25.17 %
Volumetric shrinkage: 58.10 %
CAD scale factor: 1.336
Final 10.00 mm -> print 13.36 mm
Final 2.00 mm -> print 2.67 mm
Final 0.50 mm -> print 0.67 mm
Segment 1: 25 -> 400 C at 2.0 K/min: 187.5 min ramp, 0 min hold
Segment 2: 400 -> 800 C at 0.5 K/min: 800.0 min ramp, 0 min hold
Segment 3: 800 -> 1000 C at 2.0 K/min: 100.0 min ramp, 120 min hold
Total (excluding cooling): 1207.5 min (20.1 h)
```

The model assumes isotropic shrinkage and uses bulk densities. Real parts differ because of anisotropy, porosity changes, filler content, and gas-release behavior, so the numbers should be used for first-pass sizing only. Note how the slow 400-800 °C segment dominates the total cycle time.

---

### Design Guidelines

| Topic | Guidance |
| --- | --- |
| Wall and strut thickness | Unfilled PDCs crack more readily in thick sections because gas must diffuse out. Thin walls, struts, and lattices are the most reliable geometries. The tolerable thickness depends on formulation and heating rate, so determine it experimentally. |
| Section uniformity | Keep wall thickness roughly uniform to avoid differential gas release and shrinkage stress. |
| Open geometry | Provide open cells, vents, and drain paths so evolving gas can escape. Avoid sealed internal voids. |
| Corners and transitions | Use fillets and gradual changes in cross-section to reduce stress concentration. |
| Supports | Supports shrink along with the part, so they must be easy to remove from a fragile ceramic body or designed to burn away. Remove them before pyrolysis where possible. |
| Orientation | Cure gradients and layer boundaries can cause different shrinkage in XY and Z, so calibrate scale factors per axis [Inference]. |
| Setter and friction | Use a low-friction or powder-bed setter so the part can shrink freely. |
| Compensation | Apply the scale factor to the CAD model, and verify with test coupons printed from the same resin batch. |

---

### Defects and Troubleshooting

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| Cracks or fragmentation during pyrolysis | Gas released too fast, thick sections, constrained shrinkage, low crosslink density | Slow the ramp through 400-800 °C, thin sections or use lattices, extend post-cure, add fillers, free the part from friction |
| Bubbles, blisters, closed pores | Trapped gas, dense skin over porous core | Add vents, reduce cure density at surface, thin the part |
| Warping or slumping early in heating | Insufficient crosslinking, softening before the network stabilizes | Increase post-cure temperature or time, reorient or support the part |
| Dimensional error | Non-uniform shrinkage, wrong scale factor | Calibrate with test coupons, apply axis-specific factors |
| Low ceramic yield, high porosity | Organic diluents, incomplete crosslinking, volatile oligomers | Use a higher-yield precursor, fewer organic diluents, longer cure |
| White or oxidized surface | Oxygen leak, insufficient gas purity | Leak-check, improve purge, use a higher-purity gas supply |
| Sticking to setter | Friction or reaction with setter | Use a boron nitride coating, powder bed, or inert setter material |
| Incomplete print cure (sticky or soft green part) | Photoinitiator mismatch, inadequate exposure, oxygen inhibition (acrylate systems) | Match source wavelength, recalibrate exposure, use thiol-ene chemistry, post-cure under inert gas |
| Polysilazane gelling or foaming in storage | Moisture reaction | Handle dry and under inert gas, store sealed |

---

### Characterization

| Method | Information obtained |
| --- | --- |
| Thermogravimetric analysis with mass spectrometry (TGA-MS) | Ceramic yield and evolved gas species during conversion |
| FTIR spectroscopy | Cure conversion (e.g., loss of S-H, C=C, or Si-H bands) and bond changes during pyrolysis |
| Raman spectroscopy | Free-carbon structure (D and G bands near 1350 and 1600 cm⁻¹) |
| Solid-state NMR (²⁹Si MAS) | Distribution of SiC$_x$O$_{4-x}$ units in SiOC |
| X-ray diffraction | Amorphous character and onset of crystallization |
| Elemental analysis | C, O, N, and H content, which defines the composition |
| Helium pycnometry, Archimedes method | True and bulk density, open porosity |
| Electron microscopy | Microstructure, cracks, filler distribution, strut and wall geometry |
| Mechanical testing | Compression of lattices, flexural strength, hardness, modulus |
| Dimensional metrology | Shrinkage and distortion against the CAD model |

---

### Applications

| Application | Why PDC AM fits |
| --- | --- |
| High-temperature sensors and MEMS | Stable amorphous ceramics with tunable electrical behavior |
| Heat exchangers and microreactors | Fine channel networks and oxidation resistance |
| Catalyst supports and filters | High surface area, open cellular architecture, chemical stability |
| Lightweight lattices and thermal-protection structures | Low density and high-temperature capability from thin-walled architectures |
| Battery anodes (research) | SiOC can host lithium, and printed architectures add controlled porosity |
| Electromagnetic absorbers (research) | Carbon-containing SiOC and SiCN have tunable dielectric response |
| Ceramic cores and molds | Shape complexity for casting applications |
| Biomedical scaffolds (research) | Controlled porosity from printed lattices |

---

### Advantages and Limitations

| Aspect | Advantages | Limitations |
| --- | --- | --- |
| Shaping | Uses polymer AM equipment, complex geometries and fine features | Photocurable or printable chemistry must be developed |
| Processing temperature | Ceramization at about 800-1400 °C, no sintering aid | Long, slow pyrolysis cycles |
| Composition | Tunable compositions (SiOC, SiCN, SiBCN, SiC) and nanostructures | Properties depend sensitively on precursor and thermal history |
| Dimensional control | Near-net-shape potential | Large shrinkage, risk of anisotropy |
| Part size | Excellent for thin-walled and lattice structures | Thick monolithic parts crack without fillers or PIP |
| Cost | Inexpensive silicone precursors exist | Specialty polycarbosilanes and polysilazanes are costly |

---

### Safety Considerations

- Pyrolysis releases flammable gases (hydrogen, methane, hydrocarbons) and sometimes carbon monoxide. Vent furnace exhaust safely, avoid ignition sources, and purge the furnace with inert gas before heating.
- Polysilazanes react with moisture to release ammonia and sometimes hydrogen. Handle in a dry atmosphere with ventilation.
- Platinum catalysts and peroxide initiators require controlled storage. Peroxides are thermally hazardous and must not be overheated or contaminated.
- Photocurable resins and photoinitiators can sensitize skin and irritate eyes. Wear nitrile gloves and eye protection, and consult each Safety Data Sheet.
- Fine ceramic dust from machining or handling (including silica after crystallization) is a respiratory hazard. Use extraction and respiratory protection.
- Tube furnaces, gas cylinders, and high-temperature equipment require standard thermal and pressure safety practices, including cool-down before opening.

---

**Conclusion**

Polymer derived ceramics make complex ceramic shapes possible by exploiting polymer-stage shaping, with ceramization performed afterward by controlled pyrolysis. Success depends on the precursor chemistry, a crosslinking route that retains a high ceramic yield, shrinkage compensation, and a slow, well-purged thermal schedule through the decomposition window. Thin-walled and lattice geometries work best. Fillers and polymer infiltration and pyrolysis extend the usable section thickness and density.

**Related Topics**

- Preceramic polymer synthesis and functionalization for photocuring
- Thiol-ene and acrylate photopolymer chemistry for vat printing
- Active-filler controlled pyrolysis and reaction-bonded ceramics
- Polymer infiltration and pyrolysis for ceramic matrix composites
- Silicon carbide and silicon nitride additive manufacturing
- Ceramic slurry stereolithography and debinding-sintering workflows
- Direct ink writing rheology and ink design
- Two-photon polymerization of ceramic micro-architectures
- Free-carbon networks and electrical properties of SiOC
- Thermal analysis (TGA-MS) of pyrolysis
- Cellular ceramic foams and hierarchical porosity