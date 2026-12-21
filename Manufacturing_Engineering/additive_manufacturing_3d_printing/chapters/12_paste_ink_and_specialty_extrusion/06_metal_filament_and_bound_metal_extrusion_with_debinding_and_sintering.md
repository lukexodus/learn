## Metal Filament and Bound Metal Extrusion with Debinding and Sintering


Bound metal extrusion is a multi-stage additive manufacturing route in which fine metal powder, held together by a polymer-based binder, is shaped by material extrusion (MEX/FFF-style printing). The printed "green" part is then stripped of most of its binder (debinding) to become a fragile "brown" part. It is finally heated near the melting range of the alloy (sintering) so that the powder particles bond and densify into a metal component. The route borrows its feedstock concepts, debinding methods, and furnace practice from metal injection molding (MIM), and replaces the mold with a layer-by-layer printer. Printing is cheap and safe compared with laser powder bed fusion, but the final part depends on shrinkage control and on getting through debinding and sintering without defects.

### Scope and Definitions

| Term | Meaning |
| --- | --- |
| **Bound metal extrusion** | Extrusion of metal powder bound in a polymer system, followed by debinding and sintering. |
| **Metal filament** | Spooled feedstock (commonly 1.75 or 2.85 mm) of metal powder in a polymer binder for desktop-style FFF printers. |
| **Bound metal rod / pellet feedstock** | Alternative feedstock forms used in proprietary machines and pellet extruders. |
| **Green part** | As-printed part consisting of powder plus full binder content. |
| **Brown part** | Part after debinding, held together only by residual backbone binder and weak particle contacts. |
| **Sintered part** | Part after high-temperature densification into a metallic solid. |
| **Solids loading ($\phi$)** | Volume fraction of metal powder in the feedstock. |
| **Backbone binder** | Polymer fraction that holds the shape until late in debinding or early in sintering. |
| **Relative density** | Part density divided by the fully dense alloy density. |
| **MIM** | Metal injection molding, the industrial parent technology of this route. |

**Key Points**

- Typical feedstock is about 50 to 65 vol% metal powder in a multi-component binder [typical range; varies by supplier].
- Linear shrinkage on sintering is typically around 15 to 20 percent, so parts are printed oversized and the scaling must be calibrated [typical range; depends on loading, printing voids, and alloy].
- Debinding is usually the slowest step and is limited by diffusion or by the reaction front; thick sections take disproportionately long.
- Final density is typically in the high 90s percent of theoretical, below wrought material unless hot isostatic pressing is applied [typical; varies by system and alloy].

### Process Chain

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" role="img" aria-label="Bound metal extrusion stages (svg_diagram)">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Bound Metal Extrusion Stages (svg_diagram)</text>
<rect x="30" y="70" width="170" height="110" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="115" y="100" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Green part</text>
<text x="115" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">powder + full binder</text>
<text x="115" y="144" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">about 50-65 vol% metal</text>
<text x="115" y="164" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">printed oversize</text>
<rect x="315" y="70" width="170" height="110" rx="8" fill="#fde68a" stroke="#92400e" stroke-width="2" />
<text x="400" y="100" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Brown part</text>
<text x="400" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">soluble or catalytic</text>
<text x="400" y="144" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">binder removed,</text>
<text x="400" y="164" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">open pores, fragile</text>
<rect x="600" y="70" width="170" height="110" rx="8" fill="#bbf7d0" stroke="#166534" stroke-width="2" />
<text x="685" y="100" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Sintered part</text>
<text x="685" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">backbone burned out,</text>
<text x="685" y="144" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">densified, shrunk</text>
<text x="685" y="164" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">high-90s % density</text>
<line x1="200" y1="125" x2="313" y2="125" stroke="#333" stroke-width="2" />
<polygon points="313,119 325,125 313,131" fill="#333" />
<text x="257" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Debinding</text>
<line x1="485" y1="125" x2="598" y2="125" stroke="#333" stroke-width="2" />
<polygon points="598,119 610,125 598,131" fill="#333" />
<text x="542" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Sintering</text>
<rect x="30" y="215" width="740" height="52" rx="6" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="400" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Linear shrinkage occurs mainly during sintering: S = 1 - (rho_green / rho_final)^(1/3)</text>
<text x="400" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Brown part strength is the weakest point of the whole process chain</text>
</svg>

```mermaid
flowchart TD
    A["Select alloy and feedstock"] --> B["Print green part with shrink-compensated CAD"]
    B --> C{"Primary debinding route?"}
    C -- "Soluble binder" --> D["Solvent debinding"]
    C -- "POM binder" --> E["Catalytic debinding"]
    C -- "Thermal only" --> F["Thermal debinding"]
    D --> G["Thermal debinding of backbone"]
    E --> G
    F --> G
    G --> H["Brown part handling on setters"]
    H --> I["Sintering in controlled atmosphere"]
    I --> J{"Density and dimensions in spec?"}
    J -- "No" --> K["Adjust loading, scale, supports, schedule"]
    K --> B
    J -- "Yes" --> L["Optional HIP, heat treatment, machining"]
    L --> M["Inspection and qualification"]
```

### Feedstock Design

#### Metal Powder

| Property | Typical consideration |
| --- | --- |
| **Particle size** | Fine powders (D50 often below about 20 µm, frequently single-digit to low-teens µm) sinter at lower temperature and give better surface finish, but raise cost and viscosity [typical MIM-style range] |
| **Shape** | Spherical gas-atomized powder packs and flows well; water-atomized powder is irregular and cheaper but is harder to load at high solids |
| **Size distribution** | Broad or bimodal distributions raise packing density and permit higher solids loading |
| **Oxygen and carbon content** | Oxide layers hinder sintering; carbon pickup from the binder must be controlled to meet alloy specifications |
| **Alloys commonly used** | 316L and 17-4PH stainless steels, tool steels such as H13, nickel alloys such as Inconel 625 and 718, copper, titanium alloys, tungsten and WC-Co |

Titanium and other reactive alloys are demanding because they pick up oxygen and carbon easily, and they need very clean binder removal and high-purity vacuum or inert sintering [system-dependent].

#### Binder Systems

Binders are multi-component so that different fractions can be removed at different stages.

| Fraction | Examples | Role | Removal |
| --- | --- | --- | --- |
| **Primary (soluble) binder** | Waxes, polyethylene glycol (PEG), stearic acid | Provides flow and opens pore channels | Solvent debinding or thermal |
| **Catalytically degradable binder** | Polyoxymethylene (POM) | Allows fast removal without softening | Gaseous nitric or oxalic acid |
| **Backbone binder** | Polyethylene, polypropylene, EVA, PLA-type polymers | Maintains shape until particles begin to neck | Thermal debinding and early sintering |
| **Additives** | Stearic acid and other surfactants, plasticizers | Wet the powder and improve flexibility | Thermal |

Commercial products (for example filament lines from BASF Ultrafuse, and systems from Markforged and Desktop Metal) use different binder chemistries and debinding steps. Some filaments use a POM-type binder removed by catalytic debinding, others a wax or polymer system removed by solvent and then thermal steps [verify with each supplier, since chemistries and procedures differ by product].

#### Rheology and Loading

The viscosity increase with solids loading can be approximated by the Mooney equation:

$$\ln \eta_r = \frac{[\eta]\phi}{1 - \phi/\phi_m}$$

where $\eta_r$ is the relative viscosity, $[\eta]$ the intrinsic viscosity (about 2.5 for spheres), and $\phi_m$ the maximum packing fraction. The practical loading is chosen below the critical powder volume concentration so that the binder still fills all voids between particles, typically a few volume percent below it [heuristic].

Filament-specific trade-offs:

- Higher loading gives less shrinkage and better densities but makes the filament stiff and brittle, increasing breakage on spools and in feeders.
- Lower loading gives a more flexible filament and easier printing but greater shrinkage and more binder to remove.
- Filament diameter tolerance, roundness, and absence of voids determine extrusion consistency.

### Printing

#### Hardware

| Element | Practice |
| --- | --- |
| **Nozzle** | Metal powders abrade brass, so use hardened steel, tungsten carbide, or ruby-tipped nozzles; typical bores about 0.4 to 0.6 mm |
| **Extruder** | Direct-drive with strong grip; avoid long Bowden paths for stiff, brittle filament |
| **Temperatures** | Nozzle temperatures commonly in the range of roughly 200 to 250 °C depending on the binder [supplier-specific] |
| **Bed and adhesion** | Heated bed and appropriate adhesion layer; brown parts are fragile, so release matters |
| **Enclosure** | Helps stabilize temperature and reduces warping |
| **Spool handling** | Dry storage and gentle bending radii avoid cracking the filament |

#### Slicing and Parameters

| Parameter | Typical consideration |
| --- | --- |
| **Layer height** | Often about 0.1 to 0.3 mm |
| **Extrusion multiplier / flow** | Slightly higher flow helps close road-to-road gaps and reduce porosity |
| **Print speed** | Slower than for plastics to maintain consistent flow and layer fusion |
| **Infill** | Dense walls and controlled infill; avoid large fully solid sections that debind slowly |
| **Scaling** | Scale CAD by the inverse of the expected shrinkage, with separate XY and Z factors if calibration shows anisotropy |
| **Supports** | Use supports with a ceramic or otherwise non-fusing interface layer, as metal supports can weld to the part in the furnace |

Z-axis shrinkage is often larger than in-plane shrinkage in layered parts because interlayer voids close during sintering [common observation; calibrate for each system].

### Debinding

#### Solvent Debinding

The part is immersed in a solvent (for example water for PEG, or organic solvents for waxes; choose per binder system) that dissolves the primary binder and leaves a network of open channels. Removal is diffusion limited. For a slab of thickness $h$ extracted from both faces, the first-term solution of Fick's second law gives:

$$1 - \frac{M_t}{M_\infty} \approx \frac{8}{\pi^2}\exp\!\left(-\frac{\pi^2 D_{eff}\,t}{h^2}\right)$$

where $D_{eff}$ is the effective diffusivity of the dissolving binder through the part. The time to reach 95 percent extraction is therefore:

$$t_{95} \approx 0.282\,\frac{h^2}{D_{eff}}$$

so debinding time grows with the square of the section thickness. Parts should be designed with moderate wall thickness, or hollowed, to keep this practical.

#### Catalytic Debinding

POM-based binders are decomposed in a gaseous acid atmosphere (nitric or oxalic acid) at moderately elevated temperature, releasing formaldehyde. The reaction front moves inward, and removal rates of the order of a millimeter of wall thickness per hour have been quoted for MIM-type feedstocks [typical; verify per feedstock]. The process requires a dedicated furnace with acid handling, and the exhaust containing formaldehyde must be burned or treated.

#### Thermal Debinding

Remaining binder (the backbone and residues) is removed by heating in a controlled atmosphere (nitrogen, argon, hydrogen-nitrogen mixtures, or vacuum). Windows are identified by thermogravimetric analysis (TGA). The decomposition rate can be written as:

$$\frac{d\alpha}{dt} = A\exp\!\left(-\frac{E_a}{RT}\right)f(\alpha)$$

where $\alpha$ is the fraction decomposed. Activation energies can be estimated from TGA at several heating rates using the Kissinger relation:

$$\ln\frac{\beta}{T_p^2} = -\frac{E_a}{RT_p} + \text{const}$$

with $\beta$ the heating rate and $T_p$ the peak decomposition temperature.

Gas generated inside the part must escape through the open pore network. A Darcy estimate of the internal pressure rise is:

$$\Delta P \approx \frac{\eta_g Q_g L}{k A}$$

where $\eta_g$ is the gas viscosity, $Q_g$ the gas generation rate, $L$ the escape path length, $k$ the permeability, and $A$ the escape area. If $\Delta P$ exceeds the strength of the brown part, blisters or cracks form. This is why thermal ramps are slow through the main decomposition region, with holds as needed (typically a fraction of a degree to a couple of degrees per minute, depending on binder and wall thickness) [typical].

Practical notes:

- Parts may be supported on setters or powder beds (alumina or zirconia) to prevent slumping and aid wicking.
- Carbon residue from incomplete burnout can alter alloy properties. In steels it changes the microstructure and can reduce the corrosion resistance of austenitic grades such as 316L.
- Oxidation during debinding can harm sintering; atmosphere purity and dew point matter.
- Brown parts are fragile and must be handled with care. Some systems combine thermal debinding and a pre-sinter hold in one furnace cycle.

### Sintering

#### Stages and Mechanisms

| Stage | What happens |
| --- | --- |
| **Initial** | Necks form between particles by surface and lattice diffusion; little densification |
| **Intermediate** | Interconnected open porosity shrinks; most densification occurs through grain boundary and lattice diffusion |
| **Final** | Pores close and become isolated; grain growth competes with densification, and trapped gas can limit the final density |

Sintering is controlled by temperature and time. The master sintering curve concept collapses densification data from different schedules onto one curve using a work-of-sintering parameter:

$$\Theta(t,T) = \int_0^t \frac{1}{T}\exp\!\left(-\frac{Q}{RT}\right)dt'$$

where $Q$ is an apparent activation energy for sintering. It is useful for comparing schedules once calibrated for a given powder.

#### Typical Conditions (Indicative Only)

| Alloy | Typical sintering context |
| --- | --- |
| **316L stainless steel** | About 1350 to 1380 °C in hydrogen, hydrogen-nitrogen, argon, or vacuum |
| **17-4PH stainless steel** | About 1300 to 1380 °C, followed by solution treatment and aging to reach target strength |
| **Inconel 625 / 718** | Roughly 1250 to 1300 °C in vacuum or inert atmosphere, with later heat treatment |
| **Tool steels (for example H13)** | Narrow sintering window, usually in vacuum |
| **Copper** | Roughly 1000 to 1060 °C in a reducing atmosphere |
| **Titanium alloys** | High-temperature vacuum or high-purity inert sintering with strict oxygen control |
| **Tungsten / WC-Co** | Very high temperature, often with liquid-phase sintering in the case of WC-Co |

Holds of one to a few hours at peak temperature are common. Always use the schedule from the feedstock supplier, because binder residue, powder, and furnace all affect results.

#### Shrinkage

For isotropic shrinkage, the linear shrinkage depends on the green and final relative densities:

$$S_{lin} = 1 - \left(\frac{\rho_g}{\rho_f}\right)^{1/3}$$

The green relative density depends on both solids loading and printing voids:

$$\rho_g = \phi(1 - \varepsilon_v)$$

where $\varepsilon_v$ is the volume fraction of voids between printed roads and layers. The CAD scale factor is $k = 1/(1-S_{lin})$. Because $\varepsilon_v$ varies with print settings, shrinkage must be calibrated with test parts printed with the production settings.

#### Distortion

- **Gravity-driven sag:** at sintering temperature the part is weak, and unsupported spans and overhangs deform. Use ceramic setters, shrink-matched supports, and design features that limit span length.
- **Friction with the setter:** a part that cannot slide as it shrinks warps or cracks. Use release layers or ceramic powders.
- **Non-uniform density:** gradients in green density cause differential shrinkage.

#### Furnaces and Atmospheres

- Batch retort or vacuum furnaces are common for printed parts, and continuous belt furnaces are used in MIM production.
- Hydrogen-containing atmospheres are flammable and explosive in air, requiring purging, flame curtains, and interlocks.
- Vacuum sintering of chromium-containing alloys at high temperature can lose chromium by evaporation, so partial-pressure control is used in some cases [process-dependent].
- Debinding and sintering can be done in separate furnaces or a single combined cycle.

#### Post-Sintering

- **Hot isostatic pressing (HIP)** closes remaining closed porosity, often raising density above 99.5 percent.
- **Heat treatment** such as solution annealing and aging for 17-4PH.
- **Machining and polishing** for tolerance and surface finish, with a machining allowance planned in the design.

### Design Rules

| Topic | Guidance |
| --- | --- |
| **Wall thickness** | Keep walls uniform and moderate. Thick sections debind slowly and may not debind fully |
| **Hollowing** | Use lightweight infill or hollow sections to shorten debinding paths, ensuring powder or binder can escape |
| **Overhangs and spans** | Add supports with non-fusing interface layers, and shorten long spans |
| **Flat bottoms** | Use sintering supports or setters to keep large flat faces from warping |
| **Thickness transitions** | Avoid abrupt transitions, which cause differential shrinkage and cracks |
| **Corners and edges** | Round sharp corners to reduce stress concentration |
| **Orientation** | Choose orientation considering anisotropic shrinkage, sag, and interlayer strength |
| **Tolerances** | Expect typical dimensional variation of the order of one to two percent unless calibrated and machined [typical] |
| **Machining allowance** | Provide stock on critical surfaces, often a few tenths of a millimeter |

### Defects and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| **Filament breakage or snapping** | Brittle high-loading filament, tight bends | Handle gently, use gentle feed paths, and store dry |
| **Extruder grinding or slipping** | Brittle filament or insufficient grip | Use direct drive and verify temperature and tension |
| **Nozzle wear** | Abrasive powder | Use hardened or carbide nozzles and monitor bore |
| **Under-extrusion or voids** | Low flow or inconsistent diameter | Calibrate flow and check filament diameter |
| **Warping in print** | Thermal gradients | Heated bed, enclosure, and adhesion layer |
| **Brown part cracks or blisters** | Fast thermal ramp or trapped gas | Slower ramps, holds, and thinner walls |
| **Slumping during debinding** | Backbone softening without support | Support on setters or powder beds |
| **Soot or carbon residue** | Incomplete burnout or poor atmosphere | Adjust atmosphere, flow, and holds |
| **Distortion during sintering** | Gravity or friction | Add setters, release layers, and shrink-matched supports |
| **Low final density** | Low green density, low temperature, or trapped gas | Check loading, temperature, atmosphere, and consider HIP |
| **Oversized or undersized parts** | Wrong shrinkage factor | Re-calibrate scale for the actual settings |
| **Surface roughness** | Layer lines and powder size | Finer powder, smaller layers, and post-machining |
| **Out-of-spec chemistry** | Carbon or oxygen pickup | Control binder removal and atmosphere, and measure by chemical analysis |

### Quality and Characterization

| Technique | Purpose |
| --- | --- |
| **Powder analysis (ASTM B213, B212, B527, B822)** | Flow, apparent density, tap density, and size distribution |
| **TGA / DSC** | Binder decomposition windows and kinetics |
| **Capillary rheometry** | Feedstock viscosity and loading |
| **Dilatometry** | Shrinkage versus temperature and sintering behavior |
| **Archimedes density (ASTM B962)** | Sintered density and open porosity |
| **Metallography and SEM** | Pore structure, grain size, and interlayer defects |
| **Micro-CT** | Internal voids and cracks |
| **Chemical analysis (carbon, oxygen, nitrogen)** | Compliance with alloy specification |
| **Tensile testing (ASTM E8)** | Strength and ductility; MIM material standards (MPIF Standard 35) are often used as a reference benchmark |
| **Hardness testing** | Verification of heat treatment |
| **Dimensional metrology** | Shrinkage calibration and tolerance verification |

### Applications and Positioning

- Prototyping and low-volume production of metal parts without powder bed equipment
- Jigs, fixtures, and tooling
- Small complex parts such as brackets, housings, and heat exchangers
- Medical instruments and non-implant components
- Copper parts for thermal management
- Comparison with other routes: laser powder bed fusion generally gives higher density and finer features without shrinkage compensation, but at higher capital cost and with loose powder handling. Bound metal extrusion trades some density and size accuracy for lower cost, simpler safety, and office-friendly printing, with the furnace stages as the main complexity.

### Safety

- **Metal powders** are respirable hazards and combustible dusts. Some (for example titanium, fine aluminum) can be pyrophoric. Use appropriate handling, grounding, and ventilation.
- **Filament and part dust** from broken spools or sanding contains metal powder; avoid inhalation and skin contact, especially for nickel- and chromium-containing alloys.
- **Catalytic debinding** involves nitric or oxalic acid and generates formaldehyde, a toxic and carcinogenic gas; use certified equipment, exhaust treatment, and monitoring.
- **Solvent debinding** uses flammable or hazardous solvents; control ignition sources and ventilation, and manage waste.
- **Hydrogen furnaces** pose fire and explosion risk; follow purge procedures and interlocks.
- **High-temperature furnaces** cause burns; allow cooldown and use PPE.
- **Binder off-gas** contains carbon monoxide and volatile organics; vent safely.
- Consult each material's safety data sheet and the equipment manufacturer's instructions.

### Worked Calculation

**Example**

A 316L filament has an assumed solids loading of 60 vol%, powder density 7.95 g/cm³, and binder density 0.95 g/cm³. The target final relative density is 0.98. A 50 mm part is to be printed with printing void fractions of 0, 5, and 10 percent. Solvent debinding has an assumed effective diffusivity of $2\times10^{-10}$ m²/s. A thermal debinding schedule is evaluated for total time, and the sensitivity of sintering rate to temperature is estimated using an assumed apparent activation energy of 300 kJ/mol.

```python
import math

# 1. Feedstock composition
rho_p, rho_b = 7.95, 0.95   # g/cm3
phi = 0.60
rho_f = phi * rho_p + (1 - phi) * rho_b
wt_metal = phi * rho_p / rho_f
print("Feedstock density (g/cm3):", round(rho_f, 2))
print("Metal wt%:", round(wt_metal * 100, 1), " Binder wt%:", round((1 - wt_metal) * 100, 1))

# 2. Shrinkage and scale factor with printing voids
rho_final = 0.98
for void in (0.0, 0.05, 0.10):
    rg = phi * (1 - void)
    S = 1 - (rg / rho_final) ** (1 / 3)
    k = 1 / (1 - S)
    print(f"void {void*100:.0f}%: green {rg:.3f}, shrink {S*100:.2f}%, "
          f"scale {k:.4f}, 50 mm part -> CAD {50*k:.2f} mm")

# 3. Solvent debinding time to 95% extraction (slab, first-term)
D = 2e-10
c = -math.log(0.05 * math.pi**2 / 8) / math.pi**2
print("t95 = c*h^2/D with c =", round(c, 4))
for h_mm in (2, 5, 10):
    t = c * (h_mm * 1e-3) ** 2 / D
    print(f"thickness {h_mm} mm -> {t/3600:.1f} h")

# 4. Thermal debinding schedule duration
segments = [(25, 200, 2.0, 0), (200, 450, 0.5, 60), (450, 600, 1.0, 60)]
total_min = 0
for T0, T1, rate, hold in segments:
    ramp = (T1 - T0) / rate
    total_min += ramp + hold
    print(f"{T0}->{T1} C at {rate} C/min: {ramp:.0f} min + hold {hold} min")
print("Total thermal debinding (h):", round(total_min / 60, 1))

# 5. Sintering rate sensitivity (Arrhenius, assumed Q)
Q, R = 300e3, 8.314
def ratio(Ta, Tb):
    return math.exp(-Q / R * (1 / (Ta + 273.15) - 1 / (Tb + 273.15)))
print("Rate ratio 1380 vs 1350 C:", round(ratio(1380, 1350), 2))
print("Rate ratio 1350 vs 1320 C:", round(ratio(1350, 1320), 2))
```

**Output**

```text
Feedstock density (g/cm3): 5.15
Metal wt%: 92.6  Binder wt%: 7.4
void 0%: green 0.600, shrink 15.09%, scale 1.1777, 50 mm part -> CAD 58.88 mm
void 5%: green 0.570, shrink 16.53%, scale 1.1980, 50 mm part -> CAD 59.90 mm
void 10%: green 0.540, shrink 18.02%, scale 1.2198, 50 mm part -> CAD 60.99 mm
t95 = c*h^2/D with c = 0.2823
thickness 2 mm -> 1.6 h
thickness 5 mm -> 9.8 h
thickness 10 mm -> 39.2 h
25->200 C at 2.0 C/min: 88 min + hold 0 min
200->450 C at 0.5 C/min: 500 min + hold 60 min
450->600 C at 1.0 C/min: 150 min + hold 60 min
Total thermal debinding (h): 14.3
Rate ratio 1380 vs 1350 C: 1.5
Rate ratio 1350 vs 1320 C: 1.52
```

Interpretation:

- A feedstock that is 60 vol% metal is already about 92.6 wt% metal, because the metal is so much denser than the binder. A filament sold as "over 90 wt% metal" is therefore consistent with a moderate volume loading.
- Printing voids matter as much as solids loading. Going from 0 to 10 percent void raises linear shrinkage from about 15.1 to 18.0 percent, and the CAD size of a 50 mm part rises from 58.9 to 61.0 mm. A calibration part printed with production settings is therefore essential.
- Diffusion-limited solvent debinding scales with the square of thickness: under the assumed $D_{eff}$, a 10 mm section takes about 25 times longer than a 2 mm section (39.2 h versus 1.6 h). The assumed diffusivity is illustrative and must be measured for the actual binder, solvent, and temperature.
- A conservative thermal debinding schedule with a slow ramp through the main decomposition region takes about 14 hours, mostly in the 200 to 450 °C region. Faster schedules risk blisters, but the safe rate depends on wall thickness and permeability [Inference].
- Under the assumed 300 kJ/mol activation energy, a 30 °C increase raises the sintering rate by about 50 percent, so furnace temperature uniformity directly affects shrinkage uniformity and density.

**Conclusion**

Bound metal extrusion succeeds when the whole chain is treated as one system. The feedstock sets the shrinkage and the debinding route, the printing settings set the void content and therefore the final shrinkage, and the debinding and sintering schedules decide whether the part survives the fragile brown stage and reaches high density. Reliable results depend on calibrating shrinkage with real parts, designing for diffusion-limited debinding and gravity during sintering, and controlling the furnace atmosphere.

**Related Topics**

- Metal injection molding feedstock and binder design
- Powder metallurgy and sintering theory
- Thermogravimetric kinetics and binder burnout modeling
- Catalytic and solvent debinding equipment
- Sintering supports, setters, and distortion compensation
- Hot isostatic pressing of sintered parts
- Atmosphere control and hydrogen furnace safety
- Metal pellet and screw-based extrusion
- Ceramic and metal co-sintering and multi-material parts
- Mechanical property benchmarking against MIM and wrought standards