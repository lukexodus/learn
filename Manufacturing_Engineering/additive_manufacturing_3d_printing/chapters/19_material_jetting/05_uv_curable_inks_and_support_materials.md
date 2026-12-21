## UV Curable Inks and Support Materials


### Scope and Context

This reference covers the photopolymer **inks** (build and colour materials) and **support materials** used in UV-curing material jetting. In this process, piezoelectric printheads deposit picolitre droplets of liquid resin. UV light, now mostly from LED arrays, solidifies each layer by free-radical photopolymerization. Several materials (model, colour, support) can be jetted in the same layer, so one printer can build multi-material and multi-colour parts with removable supports.

Two refreshers are needed for the formulation limits that follow:

- **Drop-on-demand piezo jetting:** a voltage pulse deforms a piezo actuator, and the resulting pressure wave ejects one droplet from the nozzle.
- **Ohnesorge number and printability:** $Oh = \eta/\sqrt{\rho\sigma d}$ compares viscous forces with inertial-capillary forces, where $\eta$ is dynamic viscosity, $\rho$ density, $\sigma$ surface tension and $d$ nozzle diameter. Its inverse $Z = 1/Oh$ is a printability index. Reported empirical printable windows are roughly $1 < Z < 10$ to $4 < Z < 14$.

> Numerical ranges (viscosity, temperature, doses, mechanical properties) are indicative. Real values depend on the printhead, the formulation, the lamp and the vendor's process, and may vary between systems. Commercial formulations are proprietary, so compositions described for specific product classes are generic.

---

### 1. Role in the Material Jetting Process

The ink must satisfy two sets of requirements that pull against each other:

- **Fluid requirements (before cure):** low viscosity at the head temperature, controlled surface tension, no particles that clog nozzles, and stability in a heated reservoir.
- **Solid requirements (after cure):** the stiffness, toughness, thermal and optical properties the application needs, with low shrinkage and few extractables.

```mermaid
flowchart TD
    A["Slice CAD model and assign materials per voxel"] --> B["Generate support structures and interface layers"]
    B --> C["Halftone and map materials to droplet patterns"]
    C --> D["Jet model, support and colour droplets at controlled head temperature"]
    D --> E["Short delay: droplets spread and coalesce"]
    E --> F["UV exposure: pin or fully cure the layer"]
    F --> G{"Planarize layer?"}
    G -- "Yes" --> H["Roller or blade removes excess material"]
    G -- "No" --> I{"More layers?"}
    H --> I
    I -- "Yes" --> D
    I -- "No" --> J["Remove support"]
    J --> K["Clean and optional post-cure"]
    K --> L["Inspect and test part"]
```

---

### 2. Formulation Architecture

#### 2.1 Components

| Component | Typical share (wt%) | Examples | Function | Main sensitivity |
| --- | --- | --- | --- | --- |
| Monofunctional monomers | 20–60 | IBOA, ACMO, 2-PEA, lauryl acrylate | Lower viscosity, set Tg and flexibility, dissolve photoinitiator | Odour, skin irritation, plasticization |
| Multifunctional monomers | 10–40 | HDDA, DPGDA, TPGDA, TMPTA | Crosslinking, hardness, cure speed | Shrinkage, brittleness, sensitization |
| Oligomers | 5–40 | Urethane, epoxy and polyester acrylates | Toughness, flexibility, adhesion | Large viscosity contribution |
| Photoinitiators | 2–8 (up to about 10) | TPO, TPO-L, BAPO, ITX + amine | Generate radicals | Absorption match, migration, yellowing |
| Stabilizers | 0.01–1 | MEHQ, phenothiazine, nitroxides | Shelf life, stability at head temperature | Oxygen dependence, cure-speed penalty |
| Surfactants and flow additives | 0.1–1 | Silicone acrylates, polyether siloxanes | Surface tension, wetting, levelling | Foaming, interlayer adhesion problems |
| Colorants | 1–5 pigment plus dispersant | CMYK pigment dispersions, TiO₂ white | Colour, opacity | UV screening, settling, viscosity |
| Fillers and modifiers | 0–10 | Nano-silica, core–shell rubber particles | Modulus, toughness, shrinkage | Viscosity, settling, clogging |

Shares are typical and formulation-dependent. Jetting inks use much less high-viscosity oligomer than coatings do, because the whole blend must flow at about 8–20 mPa·s.

#### 2.2 Monomers and Oligomers

Monomers act as reactive diluents. They lower viscosity while becoming part of the polymer network, so no solvent has to evaporate. Their functionality (acrylate groups per molecule) sets the crosslink density.

| Material | Functionality | Approx. viscosity at 25 °C (mPa·s) | Approx. homopolymer Tg (°C) | Notes |
| --- | --- | --- | --- | --- |
| IBOA | 1 | ~9 | ~90–100 | Rigid, low-viscosity diluent, raises Tg |
| ACMO | 1 | ~12 | ~145 | Polar, fast cure, hydrophilic |
| 2-PEA | 1 | ~10–12 | ~5 | Flexible, good solvency |
| Lauryl or isodecyl acrylate | 1 | ~3–5 | −30 to −60 | Soft, hydrophobic flexibilizer |
| HDDA | 2 | ~6 | ~40–45 | Strong diluent, high crosslink density, skin irritant |
| DPGDA / TPGDA | 2 | ~10–15 | ~60–100 | Difunctional crosslinkers |
| TMPTA | 3 | ~70 | ~60 | Higher crosslink density, higher viscosity |
| Urethane acrylate oligomer | typically 2 | $10^3$–$10^5$ (heated) | broad | Backbone for toughness or elasticity |

Values are approximate and vary with supplier datasheet and test method.

- **Urethane acrylates:** soft-segment polyols (polyether, polyester, polycarbonate) give flexibility. Hard segments from isocyanate chemistry add strength through hydrogen bonding. They are the main route to elastomeric jetted materials.
- **Epoxy acrylates:** stiff and chemically resistant, but often more brittle.
- **Hybrid cationic (epoxy or oxetane) chemistries:** show lower shrinkage and no oxygen inhibition, but are moisture-sensitive and slower. They appear in some UV inkjet and vat-resin systems, and acrylates dominate jetting.

#### 2.3 Photoinitiators and Wavelength Matching

The initiator must absorb at the lamp wavelength. For 385–405 nm LEDs, acylphosphine oxides are the standard choice.

| Photoinitiator | Class | Absorption notes | Remarks |
| --- | --- | --- | --- |
| TPO | Type I (cleavage) | Absorbs into about 400 nm, photobleaches | Common for 385–405 nm LEDs. Check current regulation, since it has drawn hazard-classification scrutiny in some jurisdictions |
| TPO-L | Type I | Slightly shorter absorption edge | Liquid, lower yellowing |
| BAPO | Type I | Broad, extends toward about 430–440 nm, photobleaches | Efficient through-cure, useful in pigmented layers, can yellow |
| α-Hydroxy ketones | Type I | Mainly below about 350 nm | Surface cure under mercury lamps, weak for 395 nm LEDs |
| ITX + amine synergist | Type II (H-abstraction) | Near-UV | Amine helps against oxygen inhibition but adds odour, yellowing and migration |
| Polymeric or polymerizable photoinitiators | Type I or II | Varies | Low migration for medical and packaging uses |

**Photobleaching** (the initiator's absorption drops as it is consumed) lets light penetrate deeper as curing proceeds. This is useful for thick or pigmented layers.

#### 2.4 Stabilizers, Surfactants and Other Additives

- **Stabilizers:** phenolic inhibitors such as MEHQ need dissolved oxygen to work. Aggressive degassing, used to avoid bubbles at the nozzle, can therefore reduce their effectiveness. Phenothiazine and nitroxide stabilizers work with little oxygen. The balance is formulation- and vendor-specific.
- **Surfactants:** silicone-acrylate or polysiloxane additives set surface tension (commonly about 24–36 mN/m for jetting), improve wetting of the previous layer and affect satellite and mist behaviour.
- **Adhesion promoters, matting agents and rheology modifiers:** used selectively. Rheology modifiers can interfere with jetting.

#### 2.5 Colorants and Fillers

Colour inks (cyan, magenta, yellow, black, white, clear) use pigment dispersions in monomer.

- **Particle size:** pigment and filler particles must be far smaller than the nozzle. D99 below a few hundred nanometres is typical, and agglomerates are the main clogging source.
- **Viscosity penalty:** for hard-sphere suspensions, the Krieger–Dougherty relation gives



  $$\frac{\eta}{\eta_0} = \left(1-\frac{\phi}{\phi_m}\right)^{-[\eta]\phi_m}$$

  with $[\eta] \approx 2.5$ and maximum packing $\phi_m \approx 0.64$. At 5 vol% solids this predicts about 14% higher viscosity (ratio 1.139).
- **Settling:** Stokes velocity is $v_s = 2(\rho_p-\rho_f)g r^2/(9\eta)$. For a TiO₂ white pigment ($\rho_p = 4200\ \text{kg/m}^3$, $r = 125\ \text{nm}$) in a 14.3 mPa·s resin of density $1080\ \text{kg/m}^3$, $v_s \approx 7.4\times10^{-9}\ \text{m/s}$, or about 27 µm per hour. An organic pigment ($\rho_p = 1500$, $r = 100\ \text{nm}$) settles at roughly 2 µm per hour. This is why white channels usually need recirculation or agitation.
- **Optical effects on cure:** pigments absorb or scatter 385–405 nm light and compete with the photoinitiator (the inner-filter effect). Yellow, black and white inks are typically the hardest to cure through-thickness. White ink scatters strongly, and carbon black absorbs nearly everything.

#### 2.6 Other Chemistries

- **Thiol-ene and thiol-acrylate:** reduced oxygen inhibition and lower shrinkage stress, but odour and shelf-life challenges.
- **Dual-cure systems:** a UV-curable network plus a thermally activated second network, used to raise final strength or heat resistance.
- **Hot-melt UV gel inks:** a low-melting wax component that gels the droplet on cooling, limiting spreading before the UV exposure.

---

### 3. Jetting-Imposed Property Window

| Property | Typical window at jetting temperature | Reason |
| --- | --- | --- |
| Viscosity | ~8–20 mPa·s (head-specific) | Pressure-wave damping, drop formation |
| Surface tension | ~24–36 mN/m | $Oh$, meniscus stability, wetting |
| Jetting temperature | ~40–70 °C | Viscosity reduction |
| Density | ~1.0–1.2 g/cm³ | Acoustics, drop mass |
| Particle size | D99 well below nozzle size, often below a few hundred nm | Clogging |
| Filtration | ~0.2–1 µm | Protects nozzles of tens of µm |
| Volatility | Solvent-free, low vapour pressure | Prevents nozzle-edge drying |

#### 3.1 Mixing Rule and Temperature Sensitivity

Blend viscosity is commonly estimated with the logarithmic (Arrhenius-type) mixing rule:

$$\ln\eta_{mix} = \sum_i w_i \ln\eta_i$$

It is an empirical estimate. Strongly interacting blends can deviate from it.

Viscosity depends steeply on temperature, approximately

$$\frac{d\ln\eta}{dT} = -\frac{E_a}{RT^2}$$

**Example**

Take a blend of 20 wt% urethane acrylate oligomer (3000 mPa·s at the jetting temperature), 45 wt% IBOA (4 mPa·s) and 35 wt% HDDA (3.5 mPa·s), ignoring minor additives:

- $\eta_{mix} = 14.3\ \text{mPa·s}$
- Moving just 5 wt% from HDDA to oligomer raises it to 20.1 mPa·s (+40%), which shows how strongly the oligomer controls jetting viscosity.
- With $\rho = 1080\ \text{kg/m}^3$, $\sigma = 30\ \text{mN/m}$ and $d = 25\ \mu\text{m}$: $Oh = 0.504$, $Z = 1.98$.
- With an assumed $E_a = 40\ \text{kJ/mol}$ at 50 °C, $d\ln\eta/dT \approx -4.6\%$ per kelvin. A one-degree head temperature error therefore shifts viscosity by several percent, which is why heated reservoirs and printheads need tight temperature control.

---

### 4. Droplet Spreading, Pinning and Cure Timing

After landing, a droplet spreads toward an equilibrium contact angle $\theta$ on the previous layer. For a spherical-cap drop of volume $V$, the base radius $a$ is:

$$a = \left[\frac{3V\sin^3\theta}{\pi\,(2-3\cos\theta+\cos^3\theta)}\right]^{1/3}$$

**Example**

A 10 pL drop ($V = 10^{-14}\ \text{m}^3$) has a spot diameter of 57.0 µm at $\theta = 30^\circ$ and 43.0 µm at $\theta = 60^\circ$. At 600 dpi the pixel pitch is 42.3 µm, so low contact angles produce overlap and a smooth film, while high contact angles leave gaps that must be filled by more drops.

Cure delay and cure intensity set the final surface:

- **Short delay, strong cure:** the drop is frozen at the current spot size, which gives sharp edges but a rougher surface. Cure intensity and photoinitiator efficiency become critical.
- **Longer delay:** drops coalesce and level, which gives smoother surfaces but more dot gain and edge blur.
- **Pinning:** a brief, partial exposure freezes the contact line and leaves the bulk only partly reacted. Layers are then fully cured by later exposure. Partial conversion leaves reactive groups at the surface, which supports covalent bonding to the next layer.
- **Surface tension:** lower $\sigma$ and higher substrate surface energy reduce the contact angle, increasing spreading.

---

### 5. Photopolymerization and Cure Behaviour

#### 5.1 Free-Radical Kinetics

Initiation, propagation and termination give the steady-state polymerization rate:

$$R_p = k_p[M]\sqrt{\frac{R_i}{2k_t}}, \qquad R_i = \Phi_i\,I_{abs}$$

where $R_i$ is the initiation rate, $I_{abs}$ the absorbed photon rate (einstein L⁻¹ s⁻¹), $\Phi_i$ the radical initiation quantum yield, $k_p$ and $k_t$ the propagation and termination rate constants, and $[M]$ the monomer double-bond concentration.

In multifunctional acrylate networks:

- Termination becomes diffusion-limited as the network forms, causing **autoacceleration** (rate increases at moderate conversion).
- **Vitrification** then freezes mobility as the network Tg approaches the cure temperature, which limits the final conversion. Conversions of roughly 60–95% are common, depending on the system.

#### 5.2 Oxygen Inhibition

Dissolved oxygen scavenges initiating and propagating radicals, forming peroxy radicals that propagate poorly. Thin jetted layers (tens of micrometres) are very exposed because oxygen diffuses in from the air.

Typical consequences are a tacky or under-cured surface, lower surface conversion than bulk, and weaker interlayer chemistry in some formulations.

Mitigation options:

- High irradiance, so that radicals are generated faster than oxygen can diffuse in.
- Amine synergists, thiols, or phosphine-oxide initiators that consume peroxy radicals.
- Nitrogen inerting near the cure zone, at the cost of hardware complexity.
- Coverage by a neighbouring material, such as support material adjacent to model surfaces, which limits oxygen access.

**Example [Inference]:** an order-of-magnitude estimate for the 30 µm layer in Section 11 (2 W/cm² at 395 nm, 2 wt% TPO, assumed $\Phi_i = 0.5$, assumed dissolved oxygen of 1.5 mM, no diffusive resupply) gives an initiation rate of about 0.11 mol L⁻¹ s⁻¹. Oxygen would be consumed in roughly 13 ms, which is comparable to a 20 ms exposure window. Real behaviour depends on intensity gradients, photoinitiator bleaching and oxygen resupply, but the estimate shows why jetted layers need high irradiance.

#### 5.3 Light Sources

| Source | Spectrum | Advantages | Limitations |
| --- | --- | --- | --- |
| Mercury or doped arc lamp | Broadband, roughly 200–450 nm | Strong short-UV surface cure | Heat, ozone, warm-up, lamp life |
| UV LED (365, 385, 395, 405 nm) | Narrow band | Instant on/off, low heat, long life | Needs matched photoinitiators, weaker surface cure |

LED arrays can deliver several W/cm² at the exposure window. They generate little infrared, but substrate and part heating still matter.

#### 5.4 Dose, Absorption and Cure Depth

Exposure dose is $D = E\,t$. For a lamp window of width $w$ moving at scan speed $v$, $t = w/v$.

Light attenuates with depth following Beer–Lambert:

$$I(z) = I_0 e^{-\alpha z}, \qquad \alpha = \ln(10)\,\varepsilon c, \qquad D_p = 1/\alpha$$

with molar absorptivity $\varepsilon$ (L mol⁻¹ cm⁻¹) and photoinitiator concentration $c$ (mol/L). The Jacobs working-curve relation, derived for vat photopolymerization and used here as a first estimate for jetted layers, gives cure depth:

$$C_d = D_p \ln\!\left(\frac{E}{E_c}\right)$$

where $E_c$ is the critical energy to gel. The minimum dose to cure a layer of thickness $h$ through its full depth is

$$E_{min} = E_c\,e^{h/D_p}$$

**Example**

- Irradiance 2 W/cm², window 10 mm, scan speed 0.5 m/s: $t = 20\ \text{ms}$, $D = 40\ \text{mJ/cm}^2$.
- 2 wt% TPO ($M = 348.4\ \text{g/mol}$, assumed $\varepsilon = 250$ L mol⁻¹ cm⁻¹) in a resin of density 1.08 g/cm³: $\alpha = 35.7\ \text{cm}^{-1}$, $D_p = 280\ \mu\text{m}$. With assumed $E_c = 8\ \text{mJ/cm}^2$, $C_d = 451\ \mu\text{m}$.
- A 30 µm clear layer needs only $E_{min} = 8.9\ \text{mJ/cm}^2$, so the 40 mJ/cm² dose passes with margin. The excess dose cures into the layers below and promotes interlayer adhesion.
- For a pigmented layer with an assumed $D_p = 15\ \mu\text{m}$, $E_{min} = 59.1\ \text{mJ/cm}^2$. The same lamp now needs a scan speed of about 0.338 m/s, or extra passes, to cure the 30 µm layer.

This is the physical reason why coloured and white regions of a print often limit scan speed or layer thickness.

#### 5.5 Measuring Conversion

- **Photo-DSC:** conversion $\alpha = \Delta H_t/\Delta H_0$, where $\Delta H_0$ is the theoretical heat for full conversion. Literature values are roughly 78–86 kJ per mole of acrylate double bonds. A formulation with 3.0 mmol C=C per gram has $\Delta H_0 \approx 234\ \text{J/g}$, so a measured 205 J/g indicates 87.6% conversion.
- **Real-time FTIR:** follow the acrylate C=C band near 810 cm⁻¹ (or 1635 cm⁻¹) normalized to a reference band such as the carbonyl near 1720 cm⁻¹: $\alpha(t) = 1 - R_t/R_0$. Ratios of 0.62 before and 0.12 after exposure give 80.6% conversion.
- **Photorheology** tracks gel point and modulus build-up during exposure.

#### 5.6 Shrinkage, Stress and Exotherm

- **Volumetric shrinkage:** each reacted acrylate double bond contributes roughly 20–23 cm³/mol of shrinkage (literature values vary). Shrinkage is $\Delta V/V \approx c_{C=C}\,\Delta V_{mol}\,\alpha$.
- **Example:** 3.0 mmol/g in a resin of 1.08 g/cm³ gives $c = 3.24\times10^{-3}\ \text{mol/cm}^3$. With $\Delta V_{mol} = 22\ \text{cm}^3/\text{mol}$, shrinkage is 7.1% at full conversion and 5.7% at 80% conversion.
- **Layer deposition consequence:** if all shrinkage appears as thickness loss (lateral shrinkage constrained by adhesion), a 30 µm cured layer needs 31.8 µm of wet material. At 600 dpi (1792 µm² per pixel cell), that is about 57 pL, or roughly 5.7 drops of 10 pL per cell.
- **Warpage and curl:** shrinkage gradients between layers, and between model and support, cause distortion. Lower-functionality monomers and higher-molecular-weight oligomers reduce shrinkage.
- **Exotherm:** the adiabatic temperature rise is $\Delta T \approx \Delta H/c_p$. For 205 J/g and $c_p \approx 2\ \text{J/(g·K)}$, the adiabatic bound is about 100 K. Thin jetted layers lose heat quickly, so real rises are far smaller, but thick, dense regions of a part can accumulate heat.

---

### 6. Structure–Property Relationships

#### 6.1 Crosslink Density and Glass Transition

- **Rubbery modulus:** above Tg, a network behaves approximately as $E \approx 3\nu RT$, where $\nu$ is the effective crosslink density (mol/m³). With $\nu = 500\ \text{mol/m}^3$ at 298 K, $E \approx 3.7\ \text{MPa}$.
- **Glassy modulus:** below Tg, stiffness is set mainly by molecular packing and is typically around 1–3 GPa for acrylate photopolymers, so rubber theory does not apply.
- **Fox equation:** an estimate for the Tg of a miscible blend:



  $$\frac{1}{T_g} = \sum_i \frac{w_i}{T_{g,i}}$$

  A 50/50 blend of a 367 K component and a 233 K component gives $T_g \approx 285\ \text{K}$ (about 12 °C). It is approximate for crosslinked networks and phase-separated systems.

#### 6.2 Material Classes

| Class | Formulation approach | Typical property range (vendor-dependent) |
| --- | --- | --- |
| Rigid, opaque or transparent | High IBOA and multifunctional content | Modulus about 2–3.5 GPa, elongation about 5–25% |
| Flexible or elastomeric | Low-Tg monomers, urethane acrylate soft segments, lower crosslinking | Shore A roughly 25–95, elongation about 100–250% |
| High-temperature | Higher crosslink density, often with thermal post-cure | Higher HDT, lower elongation |
| Biocompatible | Controlled monomers, low extractables, validated workflow | Qualified against standards such as ISO 10993 |
| Castable or wax-like | Low ash burnout | Used for investment-casting patterns |
| Transparent | Low-absorption initiators, low colour | Clarity set by cure and yellowing |

#### 6.3 Digital Materials

Intermediate properties come from interleaving droplets of two resins at voxel scale. The Voigt (uniform strain) and Reuss (uniform stress) bounds bracket the effective modulus:

$$E_V = \sum_i \phi_i E_i, \qquad E_R = \left(\sum_i \frac{\phi_i}{E_i}\right)^{-1}$$

**Example:** a 50/50 volume mix of a 2000 MPa rigid resin and a 2 MPa flexible resin has $E_V = 1001\ \text{MPa}$ and $E_R = 4.0\ \text{MPa}$. The real value depends on the voxel pattern, on interpenetration at the interface, and on whether one phase is continuous. Property maps for digital materials are therefore measured, not computed.

---

### 7. Support Materials

#### 7.1 Requirements

- **Print compatibility:** jettable with the same head class, and cured by the same UV exposure used for the model.
- **Mechanical function:** enough strength to carry overhangs and absorb the pressure of the next layers, yet weak or soluble enough to remove.
- **Dimensional match:** shrinkage and thermal expansion close to the model, to avoid distortion at the interface.
- **Chemical isolation:** minimal diffusion or reaction across the model–support boundary.
- **Clean removal:** no damage, residue or surface staining on the model.
- **Handling:** low odour and toxicity, and manageable waste.

#### 7.2 Support Types

| Type | Mechanism | Removal | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Gel-like photopolymer | Lightly crosslinked network swollen with non-reactive hydrophilic diluent | Waterjet and hand removal, sometimes alkaline soak | Fast, gentle, widely used with photopolymer jetting | Cannot reach fine internal channels easily, water-sensitive |
| Phase-change wax | Jetted hot, solidifies on cooling, not UV-cured | Melt-out in oven, then rinse with solvent, oil or steam | Reaches complex internal cavities | Model must tolerate the melt-out temperature, residue cleaning |
| Soluble polymer | Dissolves in water or alkaline bath | Agitated bath | Hands-off for delicate geometry | Slow, scales with thickness squared |
| Brittle break-away | Highly crosslinked weak interface | Mechanical | Simple | Surface damage risk, not for fine features |
| Switchable (research, niche) | Photolabile, thermally reversible or chelation-based crosslinks | Light, heat or chemical trigger | Selective, clean | Immature, limited availability |

**Gel-like supports.** [Inference] Commercial products are proprietary, but gel-like supports are generally understood to combine water-miscible non-reactive components (glycols or low-molecular-weight PEG) with hydrophilic acrylate monomers and a photoinitiator. The low crosslink density gives a soft, weak gel. By the rubber-elasticity estimate, an effective crosslink density of 5 mol/m³ gives $E \approx 37\ \text{kPa}$, compared with 3.7 MPa at 500 mol/m³. That is soft enough to jet-wash away yet stiff enough to hold up an overhang during the build. Carboxylic-acid-containing networks can swell and weaken in alkaline solution, which is one route to bath-assisted removal.

**Wax supports.** The wax is chosen with a melting point comfortably below the model's heat-deflection temperature, so melt-out does not distort the part. The model is UV-cured and the support is not, so it is a different process family from gel supports.

#### 7.3 Interface Behaviour and Surface Finish

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 390" width="700" height="390" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="700" height="390" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Model and Support Cross-Section During a Build (svg_diagram)</text>
<rect x="140" y="48" width="150" height="34" fill="#e9ecef" stroke="#555555" />
<text x="215" y="69" text-anchor="middle" font-size="11">Printhead (model + support)</text>
<rect x="300" y="48" width="130" height="34" fill="#fff3bf" stroke="#b08900" />
<text x="365" y="69" text-anchor="middle" font-size="11">UV LED bar</text>
<line x1="262" y1="84" x2="262" y2="136" stroke="#1971c2" stroke-width="2" stroke-dasharray="3 4" />
<line x1="274" y1="84" x2="274" y2="136" stroke="#1971c2" stroke-width="2" stroke-dasharray="3 4" />
<line x1="286" y1="84" x2="286" y2="136" stroke="#1971c2" stroke-width="2" stroke-dasharray="3 4" />
<line x1="320" y1="84" x2="320" y2="136" stroke="#7048e8" stroke-width="2" stroke-dasharray="6 3" />
<line x1="360" y1="84" x2="360" y2="136" stroke="#7048e8" stroke-width="2" stroke-dasharray="6 3" />
<line x1="400" y1="84" x2="400" y2="136" stroke="#7048e8" stroke-width="2" stroke-dasharray="6 3" />
<text x="520" y="94" text-anchor="middle" font-size="11">scan direction</text>
<line x1="560" y1="102" x2="470" y2="102" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<path d="M240,320 L240,140 L520,140 L520,180 L330,180 L330,320 Z" fill="#4c8bf5" stroke="#1c4f9c" stroke-width="1.5" />
<rect x="330" y="180" width="190" height="140" fill="url(#supportHatch)" stroke="#d9830f" stroke-width="1.5" />
<line x1="330" y1="180" x2="520" y2="180" stroke="#c92a2a" stroke-width="2" stroke-dasharray="5 3" />
<rect x="100" y="320" width="500" height="16" fill="#495057" />
<text x="350" y="354" text-anchor="middle" font-size="11">Build tray</text>
<text x="285" y="240" text-anchor="middle" font-size="12" fill="#ffffff" font-weight="bold">Model</text>
<text x="425" y="165" text-anchor="middle" font-size="11" fill="#ffffff" font-weight="bold">Overhang (model)</text>
<text x="425" y="255" text-anchor="middle" font-size="12" font-weight="bold" stroke="#ffffff" stroke-width="3" paint-order="stroke">Support (removable)</text>
<text x="530" y="205" font-size="11" fill="#c92a2a">Interface:</text>
<text x="530" y="219" font-size="11" fill="#c92a2a">interdiffusion zone</text>
<text x="30" y="125" font-size="11">Up-facing surface cured against air</text>
<line x1="200" y1="128" x2="244" y2="139" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="350" y="376" text-anchor="middle" font-size="11" fill="#555555">Blue dashed: jetted droplets. Purple dashed: UV exposure behind the head.</text>
</svg>

Interface effects to design around:

- **Interdiffusion:** before cure, monomers from the model droplets and the support droplets can diffuse into each other over a distance $L \approx \sqrt{2Dt}$. [Inference] For an assumed $D \approx 5\times10^{-10}\ \text{m}^2/\text{s}$ for small monomers in a viscous resin, $L \approx 7\ \mu\text{m}$ after 0.05 s and $22\ \mu\text{m}$ after 0.5 s, which is comparable to layer thickness. Short delay before cure and chemically compatible, low-miscibility model and support reduce this.
- **Surface finish:** surfaces cured against air typically come out glossy, while surfaces cured against support typically come out matte, because the interface mixing and removal roughen them. Many systems offer a choice between a glossy and a matte finish, which changes where support is placed on up-facing surfaces.
- **Support-model offset:** a small gap or interface layer between support and model improves removal at the cost of some surface roughness.

#### 7.4 Removal Kinetics and Method Selection

For soluble or swellable supports, removal is often limited by diffusion. In the idealized case the time scales as $t \propto L^2/D$, where $L$ is the diffusion path. Doubling the support thickness takes about four times as long, so a 4 mm support slab takes about 16 times longer than a 1 mm one. Agitation and warm baths shorten the time. Narrow internal channels are the worst case, because transport through them is slow.

```mermaid
flowchart TD
    A["Part geometry and material"] --> B{"Fine internal channels or delicate features?"}
    B -- "No" --> D["Gel-like support: waterjet and hand removal"]
    B -- "Yes" --> C{"Part tolerates heat?"}
    C -- "Yes" --> E["Wax-type support: melt out, then solvent or oil rinse"]
    C -- "No" --> F["Soluble support: agitated bath, time scales with thickness squared"]
    D --> G{"Residue on surface?"}
    E --> G
    F --> G
    G -- "Yes" --> H["Additional rinse or vendor-approved mild soak"]
    G -- "No" --> I["Dry and inspect"]
    H --> I
    I --> J["Post-cure if required"]
```

#### 7.5 Support Design Guidelines

- Place support under down-facing surfaces and overhangs beyond the manufacturer's self-supporting angle, and inside cavities that would otherwise fill with model resin.
- Keep channels and drain paths large enough for the chosen removal method.
- Minimize support contact area on cosmetic or functional surfaces.
- Orient parts so critical surfaces face upward or sideways.
- Allow for extra shrinkage and distortion where large support volumes sit next to thin model features.

---

### 8. Stability, Storage and Safety

#### 8.1 Storage and Shelf Life

- Store in opaque, light-tight containers at moderate temperature. TPO-type initiators absorb near 400 nm, so ordinary indoor light and daylight can start reaction slowly, and yellow-filtered lighting is common practice.
- Typical shelf life is months to a year, per the vendor. Heat, light and contamination shorten it.
- Dark polymerization and viscosity creep show up as rising viscosity and increasing nozzle failures.
- In heated reservoirs, stabilizer consumption sets pot life at temperature, so avoid long idle periods at jetting temperature.
- Support materials with hydrophilic components can absorb or lose water, which shifts viscosity and properties. Keep cartridges sealed.

#### 8.2 Environmental, Health and Safety

- Many acrylate monomers are skin and eye irritants and sensitizers. Sensitization can develop after repeated exposure, so avoid skin contact with uncured resin. Acrylates can permeate some glove materials, so nitrile or laminate gloves are generally recommended over latex. Follow the product SDS.
- Provide ventilation, and keep UV-shielded enclosures closed during exposure.
- Cure uncured waste before disposal where regulations allow, and follow local rules for resin and support-bath waste.
- For medical and dental applications, biocompatibility depends on the validated whole workflow (resin, print, post-process and sterilization), not on the resin alone. Residual monomers and photoinitiators are the usual extractables of concern, and post-cure reduces them.

---

### 9. Post-Processing and Ageing

- **Support removal:** waterjet, melt-out, bath, or manual, per Section 7.
- **Cleaning:** a rinse removes residual uncured resin and support residue. Solvent choice matters, because some solvents swell or craze cured photopolymers.
- **Post-cure:** extra UV exposure, and for some high-temperature materials a thermal step, raises conversion and reduces extractables and tackiness. Some jetted materials are used without it.
- **Ageing:** UV, heat and humidity change photopolymer parts over time. Photoproducts and residual initiator can cause yellowing, soft grades can creep, and hydrophilic grades absorb moisture. Property data is therefore specified after defined conditioning.

---

### 10. Characterization and Quality Control

| Test | Quantity | Purpose |
| --- | --- | --- |
| Rotational or cone-plate rheometry vs. temperature | Viscosity, shear behaviour | Match the head's viscosity window, check batch variation |
| Tensiometry (pendant drop, Wilhelmy) | Surface tension | $Oh$ and wetting control |
| UV–vis spectroscopy | Absorbance at lamp wavelength | $D_p$, initiator concentration, pigment screening |
| Photo-DSC, RT-FTIR, photorheology | Conversion, gel time, exotherm | Cure kinetics and dose requirements |
| Working-curve or layer-bonding tests | $C_d$ vs. dose | Cure window per colour and material |
| DMA | Tg, modulus vs. temperature | Network structure, service range |
| Tensile, flexural, impact, Shore hardness | Mechanical properties | Application qualification, anisotropy check |
| Extraction and gel content | Unreacted fraction | Extractables and post-cure validation |
| Drop-watching | Velocity, volume, satellites | Jetting reliability of each batch |
| Particle sizing, settling checks | D99, stability | Pigment and filler dispersions |

---

### 11. Worked Calculation

```python
import math

R = 8.314  # J/(mol*K)

# 1. Blend viscosity (log-mixing rule, minor additives ignored)
base    = {"urethane acrylate oligomer": (0.20, 3000.0), "IBOA": (0.45, 4.0), "HDDA": (0.35, 3.5)}
variant = {"urethane acrylate oligomer": (0.25, 3000.0), "IBOA": (0.45, 4.0), "HDDA": (0.30, 3.5)}
eta   = math.exp(sum(w * math.log(e) for w, e in base.values()))      # mPa*s
eta_v = math.exp(sum(w * math.log(e) for w, e in variant.values()))

# 2. Printability and temperature sensitivity
rho, sigma, d = 1080.0, 0.030, 25e-6
Oh = (eta * 1e-3) / math.sqrt(rho * sigma * d)
Z = 1.0 / Oh
Ea, T_jet = 40e3, 323.15
dlneta_dT = -Ea / (R * T_jet**2)

# 3. Exposure dose and cure depth
irr, window, v_scan = 2.0, 0.010, 0.5          # W/cm^2, m, m/s
t_exp = window / v_scan
dose = irr * t_exp * 1e3                        # mJ/cm^2
eps, wt_pi, M_pi, rho_g_cm3 = 250.0, 0.02, 348.4, 1.08
c_pi = wt_pi * rho_g_cm3 * 1000.0 / M_pi        # mol/L
alpha = math.log(10) * eps * c_pi               # 1/cm
Dp = 1e4 / alpha                                # um
Ec, h = 8.0, 30.0                               # mJ/cm^2 (assumed), um
Cd = Dp * math.log(dose / Ec)
E_clear = Ec * math.exp(h / Dp)
E_pig = Ec * math.exp(h / 15.0)                 # Dp = 15 um assumed for pigmented layer
v_req = window / (E_pig / (irr * 1e3))

# 4. Oxygen depletion estimate (no diffusive resupply, assumed quantum yield 0.5)
E_ph = 6.62607e-34 * 2.99792e8 / 395e-9
flux = irr / (E_ph * 6.02214e23)                # einstein/(cm^2*s)
absorbed = flux * (1 - math.exp(-alpha * h * 1e-4))
I_abs = absorbed / (h * 1e-4 * 1e-3)            # einstein/(L*s)
Ri = 0.5 * I_abs
t_O2 = 1.5e-3 / Ri                              # s, assumed 1.5 mM dissolved O2

# 5. Shrinkage and layer deposition
cc = 3.0e-3 * rho_g_cm3                         # mol C=C per cm^3
shr_full = cc * 22.0                            # 22 cm^3/mol per double bond
shr_80 = 0.8 * shr_full
pitch = 25.4e-3 / 600
h_wet = 30e-6 / (1 - shr_80)
n_drops = h_wet * pitch**2 / 10e-15             # 10 pL drops

def spot_diameter(V, theta_deg):
    th = math.radians(theta_deg)
    g = 2 - 3 * math.cos(th) + math.cos(th) ** 3
    return 2 * (3 * V * math.sin(th) ** 3 / (math.pi * g)) ** (1 / 3)

# 6. Network and mixture properties
E_rubber = 3 * 500 * R * 298.15
E_gel = 3 * 5 * R * 298.15
Tg_fox = 1 / (0.5 / 367.0 + 0.5 / 233.0) - 273.15
voigt = 0.5 * 2000 + 0.5 * 2
reuss = 1 / (0.5 / 2000 + 0.5 / 2)
phi, phi_m = 0.05, 0.64
kd = (1 - phi / phi_m) ** (-2.5 * phi_m)

# 7. Conversion
conv_dsc = 205.0 / (3.0 * 78.0)
conv_ftir = 1 - 0.12 / 0.62

print(f"Blend viscosity: {eta:.1f} mPa*s (variant: {eta_v:.1f}, {100*(eta_v/eta-1):+.1f}%)")
print(f"Oh={Oh:.3f}  Z={Z:.2f}  dln(eta)/dT={100*dlneta_dT:.1f} %/K")
print(f"Dose={dose:.0f} mJ/cm^2  Dp={Dp:.1f} um  Cure depth={Cd:.1f} um")
print(f"Min dose for 30 um layer: clear={E_clear:.2f}, pigmented={E_pig:.2f} mJ/cm^2; scan speed for pigmented={v_req:.3f} m/s")
print(f"O2 depletion time={t_O2*1e3:.1f} ms vs exposure time={t_exp*1e3:.0f} ms")
print(f"Shrinkage: {100*shr_full:.2f}% full, {100*shr_80:.2f}% at 80% conversion")
print(f"Wet thickness={h_wet*1e6:.2f} um, drops per cell={n_drops:.2f}")
print(f"Spot diameter: {spot_diameter(10e-15,30)*1e6:.1f} um at 30 deg, {spot_diameter(10e-15,60)*1e6:.1f} um at 60 deg, pixel pitch={pitch*1e6:.1f} um")
print(f"E_rubber={E_rubber/1e6:.2f} MPa, E_gel={E_gel/1e3:.1f} kPa, Fox Tg={Tg_fox:.1f} C")
print(f"Voigt={voigt:.1f} MPa, Reuss={reuss:.2f} MPa, Krieger-Dougherty ratio={kd:.3f}")
print(f"DSC conversion={100*conv_dsc:.1f}%, FTIR conversion={100*conv_ftir:.1f}%")
print(f"Interdiffusion length: {math.sqrt(2*5e-10*0.05)*1e6:.1f} um (0.05 s), {math.sqrt(2*5e-10*0.5)*1e6:.1f} um (0.5 s)")
```

**Output**

```plaintext
Blend viscosity: 14.3 mPa*s (variant: 20.1, +40.2%)
Oh=0.504  Z=1.98  dln(eta)/dT=-4.6 %/K
Dose=40 mJ/cm^2  Dp=280.2 um  Cure depth=451.0 um
Min dose for 30 um layer: clear=8.90, pigmented=59.11 mJ/cm^2; scan speed for pigmented=0.338 m/s
O2 depletion time=13.4 ms vs exposure time=20 ms
Shrinkage: 7.13% full, 5.70% at 80% conversion
Wet thickness=31.81 um, drops per cell=5.70
Spot diameter: 57.0 um at 30 deg, 43.0 um at 60 deg, pixel pitch=42.3 um
E_rubber=3.72 MPa, E_gel=37.2 kPa, Fox Tg=11.9 C
Voigt=1001.0 MPa, Reuss=4.00 MPa, Krieger-Dougherty ratio=1.139
DSC conversion=87.6%, FTIR conversion=80.6%
Interdiffusion length: 7.1 um (0.05 s), 22.4 um (0.5 s)
```

---

**Key Points**

- Jetting inks are solvent-free acrylate blends of monomers, oligomers, photoinitiators, stabilizers and surfactants, tuned to roughly 8–20 mPa·s and 24–36 mN/m at 40–70 °C.
- Viscosity is dominated by the oligomer fraction and is steeply temperature-dependent, about 4–5% per kelvin for typical activation energies, so head temperature control is a formulation constraint.
- Photoinitiators must match the lamp. Acylphosphine oxides serve 385–405 nm LEDs, and photobleaching improves through-cure.
- Oxygen inhibition is severe in thin jetted layers, so high irradiance and initiator choice are central.
- Pigments and white ink absorb or scatter UV, raising the minimum dose per layer. The working-curve relation $E_{min} = E_c e^{h/D_p}$ shows why coloured regions limit speed.
- Network crosslink density and Tg set stiffness. Digital materials mix droplets, and their properties are bracketed by Voigt and Reuss bounds but must be measured.
- Support materials include gel-like photopolymers (waterjet), phase-change waxes (melt-out), soluble polymers and break-away types. The choice depends on geometry and the part's heat tolerance.
- Interface interdiffusion, shrinkage mismatch and removal kinetics (about $L^2/D$) determine surface quality and post-processing time.
- Uncured acrylates are sensitizers, and medical use requires a validated end-to-end workflow.

**Conclusion**

UV-curable material jetting resins are engineered at the boundary between a fluid that must jet reliably and a solid that must perform. The fluid side sets viscosity, surface tension, particle size and stability. The solid side sets crosslink density, Tg and conversion, and is limited by light penetration, oxygen inhibition and shrinkage. Support materials add a second set of constraints: they must print and cure alongside the model, hold overhangs, and then disappear cleanly. Successful formulations come from balancing these demands, and from verifying them with rheology, cure kinetics, mechanical testing and drop-watching rather than relying on estimates alone.

**Related Topics**

- Photoinitiator photophysics and LED–initiator matching
- Oxygen inhibition mitigation and inert-atmosphere curing
- Dual-cure and thermally post-cured jetting resins
- Elastomeric urethane acrylate design and Shore A control
- Pigment dispersion chemistry and white-ink recirculation
- Digital material voxel patterning and property mapping
- Dissolvable and switchable support chemistries
- Planarization and layer-height control
- Biocompatibility testing and extractables analysis for jetted parts
- Shrinkage compensation and warpage prediction in material jetting