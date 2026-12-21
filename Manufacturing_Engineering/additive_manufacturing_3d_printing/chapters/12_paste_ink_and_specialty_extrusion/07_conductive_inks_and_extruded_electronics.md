## Conductive Inks and Extruded Electronics


Conductive inks and extruded electronics cover the additive manufacturing of electrical conductors, sensors, heaters, antennas, and interconnects by pushing a conductive paste, composite, or liquid metal through a nozzle. The ink is usually a metal or carbon filler dispersed in a polymer or solvent vehicle, though liquid metals are a notable exception. After deposition, the trace is dried, cured, or sintered so that the filler forms a continuous electrical network. Because extrusion works on flat, curved, and embedded surfaces, it can be combined with structural 3D printing to build circuits directly into parts ("structural electronics").

### Scope and Definitions

| Term | Meaning |
| --- | --- |
| **Conductive ink / paste** | A fluid or paste containing conductive filler, vehicle, and additives that becomes electrically conductive after processing. |
| **Direct Ink Writing (DIW)** | Extrusion of a yield-stress ink through a nozzle at room temperature or modest heating. |
| **Resistivity ($\rho$)** | Intrinsic resistance of a material, in ohm-meters. |
| **Sheet resistance ($R_s$)** | Resistance of a thin layer per square, in ohms per square, equal to $\rho/t$. |
| **Percolation threshold ($\phi_c$)** | Filler volume fraction above which a continuous conductive path forms. |
| **Sintering** | Thermally or otherwise driven fusion of particles that lowers resistivity by creating metallic necks. |
| **Polymer thick film (PTF)** | Conductive ink in which filler contacts are held by a cured polymer matrix rather than fused. |
| **Liquid metal** | Gallium-based alloys (for example EGaIn) that are liquid at or near room temperature. |
| **Embedded printing** | Writing conductive ink inside an uncured matrix or support bath. |
| **Gauge factor (GF)** | Relative resistance change per unit strain, $GF = (\Delta R/R_0)/\varepsilon$. |
| **Isotropic conductive adhesive (ICA)** | Filled adhesive that conducts in all directions, used to attach components. |

**Key Points**

- Resistivity of printed traces is usually several times higher than the bulk metal because of polymer binder, voids, and imperfect particle contacts.
- The ink must satisfy two rheological demands at once: smooth extrusion through a fine nozzle and shape retention after deposition.
- Cure and sintering temperatures are often limited by the substrate, which is a major constraint for 3D-printed thermoplastics.
- Reliability depends on adhesion, mechanical flexing, humidity, and (for silver) ion migration, not only on initial resistivity.

### Conductive Fillers and Matrix Systems

#### Bulk Reference Resistivities

| Metal | Bulk resistivity (Ω·m, near room temperature) |
| --- | --- |
| Silver | $1.59\times10^{-8}$ |
| Copper | $1.68\times10^{-8}$ |
| Gold | $2.44\times10^{-8}$ |
| Aluminum | $2.65\times10^{-8}$ |
| Nickel | $6.99\times10^{-8}$ |
| Gallium-indium eutectic (EGaIn) | About $3\times10^{-7}$ |

#### Filler Options

| Filler | Advantages | Limitations |
| --- | --- | --- |
| **Silver flakes** | Highest practical conductivity in pastes; good rheology; air-stable | Cost; ion migration in humid, biased conditions |
| **Silver nanoparticles / nanowires** | Low sintering temperature (nanoparticles), transparent networks (nanowires) | Cost, stability, and low viscosity needing rheology modifiers |
| **Copper particles** | Low cost, high conductivity | Oxidizes readily; needs inert or reducing atmosphere, or photonic sintering with protection |
| **Silver-coated copper or glass** | Reduced silver use | Coating defects can limit oxidation protection |
| **Nickel** | Cheaper, magnetic | Lower conductivity, oxidation |
| **Carbon black, graphite, graphene, carbon nanotubes** | Low cost, chemically stable, good for stretchable and resistive elements | Much higher resistivity than metals |
| **Conductive polymers (for example PEDOT:PSS)** | Flexible, solution-processable | Modest conductivity and moisture sensitivity |
| **Liquid metals (gallium alloys)** | Intrinsically stretchable, self-healing, conductive without sintering | Oxide skin, surface tension, corrosion of some metals (especially aluminum), cost |
| **Low-melting alloys and solder pastes** | Metallic joints after reflow | Need heat, flux, and compatible substrates |
| **MXenes and other 2D materials** | High conductivity potential, emerging | Oxidation sensitivity and limited commercial maturity [emerging area] |

Order-of-magnitude resistivity ranges for processed materials (formulation-dependent, so treat as indicative only): silver-flake pastes commonly reach a few to roughly ten times bulk silver; carbon pastes are typically orders of magnitude higher; conductive plastic filaments are often orders of magnitude higher again, in the ohm-centimeter range.

#### Vehicle and Matrix Systems

| Matrix type | Function | Notes |
| --- | --- | --- |
| **Solvent-based thermoplastic** (acrylic, polyester, vinyl) | Binder dries by evaporation | Simple; solvent evaporation at the nozzle tip can cause clogging |
| **Thermoset (epoxy)** | Adhesion and robustness | Pot life limits; common in conductive adhesives |
| **Silicone elastomer** | Stretchable composites | Platinum-cure inhibition by some additives must be checked |
| **Polyurethane / TPU-based** | Flexible, tough | Moisture sensitivity depending on chemistry |
| **UV-curable acrylate** | Fast fixation | Fillers limit light penetration |
| **Water-based** | Low toxicity | Slow drying and humidity sensitivity |

### Conduction and Electrical Behavior

#### Resistance of a Printed Trace

For a trace of length $L$ and cross-sectional area $A$:

$$R = \frac{\rho_{eff} L}{A}$$

where $\rho_{eff}$ is the effective resistivity of the processed ink. A deposited line often has a rounded profile, and approximating it as a half ellipse of width $w$ and height $h$ gives:

$$A \approx \frac{\pi}{4}\,w\,h$$

Sheet resistance for a uniform film of thickness $t$ is:

$$R_s = \frac{\rho_{eff}}{t}$$

and a four-point probe on a thin, wide film gives $R_s = \dfrac{\pi}{\ln 2}\dfrac{V}{I} \approx 4.532\,\dfrac{V}{I}$ (ideal infinite sheet geometry, and it needs correction factors for small samples or narrow lines).

#### Percolation

Above the threshold, conductivity of a filled composite is often described by:

$$\sigma = \sigma_0(\phi - \phi_c)^t$$

where $\sigma_0$ is a scaling constant related to the filler conductivity, and $t$ a critical exponent of about 2 for three-dimensional networks. Key points:

- For monodisperse spheres in three dimensions, $\phi_c$ is roughly 0.16, whereas high-aspect-ratio fillers (flakes, wires, nanotubes) percolate at much lower loadings [typical; depends on aspect ratio and dispersion].
- Polymer or surfactant films between particles add contact resistance, and electron tunneling across thin gaps can contribute to conduction.
- Curing shrinkage of the matrix, solvent loss, and sintering push particles into contact and reduce resistance.

#### High-Frequency Behavior

At high frequency, current crowds near the surface. The skin depth is:

$$\delta = \sqrt{\frac{\rho}{\pi f \mu_0}}$$

where $f$ is frequency and $\mu_0$ the vacuum permeability. Traces thinner than about $2\delta$ add little benefit from extra thickness at RF, while rough, porous printed surfaces increase loss beyond the ideal estimate [Inference].

#### Strain Response

For an ideal incompressible conductor under tensile strain $\varepsilon$, the resistance change from geometry alone is:

$$\frac{\Delta R}{R_0} = (1+\varepsilon)^2 - 1$$

Real stretchable composites differ, because filler contacts break or rearrange under strain, giving much larger or hysteretic responses. Liquid metal traces follow the geometric relation more closely than particle composites since the conductor remains continuous, though oxide skin and channel geometry matter [Inference].

### Ink Rheology and Formulation

#### Rheology Model

DIW inks are commonly described by the Herschel–Bulkley model:

$$\tau = \tau_y + K\dot{\gamma}^n \quad (\tau > \tau_y)$$

with yield stress $\tau_y$, consistency index $K$, and flow index $n < 1$.

#### Formulation Levers

| Lever | Effect |
| --- | --- |
| **Filler loading** | Raises conductivity and viscosity; weight and volume loading differ greatly for dense metals |
| **Particle size and shape** | Flakes give contact area and low percolation threshold; nanoparticles lower sintering temperature |
| **Nozzle-to-particle size ratio** | A nozzle many times larger than the largest particle or flake avoids clogging [heuristic; commonly several-fold or more] |
| **Rheology modifiers** | Cellulose derivatives, fumed silica, and PVP create yield stress and thixotropy |
| **Solvent system** | Controls drying rate; too-volatile solvents cause tip skinning |
| **Dispersants and capping agents** | Prevent agglomeration but must be removed or minimized during curing |
| **Pot life additives** | Inhibitors or latent catalysts extend working time for thermoset binders |

Weight versus volume loading, using silver at 10.49 g/cm³ and a binder at 1.2 g/cm³ as an illustration: 70 wt% silver is only about 21 vol%, and 80 wt% is about 31 vol%. A paste with high weight loading can therefore be near or below the percolation threshold in volume terms.

#### Liquid Metal Inks

Gallium alloys form a thin oxide skin in air that gives the filament shape stability at low pressure, although the metal itself is a low-viscosity liquid. Liquid metals are often printed directly onto wetting substrates, into support baths, or into channels in elastomer. Alternatively they are dispersed as droplets in a polymer to form shear-thinning, mechanically sinterable composites that become conductive when the droplets are ruptured under pressure or strain [process-dependent].

### Process Architectures

| Approach | Description | Typical use |
| --- | --- | --- |
| **Surface DIW on flat substrate** | Nozzle writes traces on printed or purchased substrates | Flexible circuits, antennas, sensors |
| **Conformal printing** | Multi-axis or robotic motion follows a curved surface, often with height mapping | Antennas on housings, sensors on complex parts |
| **Hybrid FFF + DIW** | A printer alternates between structure and conductive ink, sometimes pausing to place components | Embedded circuits and structural electronics |
| **Embedded printing in elastomer** | Conductive ink written inside an uncured silicone or other matrix | Strain sensors, soft robotic sensing |
| **Conductive filament FFF** | Carbon-filled thermoplastic filaments printed alongside structural material | Low-conductivity sensors, touch pads, resistive elements |
| **Solder paste or low-melting alloy extrusion** | Metallic joints formed on reflow | Interconnects and component attachment |
| **ICA dispensing** | Silver-filled adhesive for chip and component attachment | Interconnects at components |
| **Liquid metal extrusion** | Direct writing of gallium alloys | Stretchable interconnects, reconfigurable circuits |

Adjacent technologies such as inkjet and aerosol jet printing offer finer resolution with low-viscosity inks, but they are not extrusion processes.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" role="img" aria-label="Hybrid structural electronics workflow (svg_diagram)">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Hybrid Structural Electronics Workflow (svg_diagram)</text>
<rect x="30" y="60" width="140" height="80" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="100" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">1. Print</text>
<text x="100" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">structural substrate</text>
<text x="100" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">(FFF or other)</text>
<rect x="215" y="60" width="140" height="80" rx="8" fill="#fde68a" stroke="#92400e" stroke-width="2" />
<text x="285" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">2. Extrude</text>
<text x="285" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">conductive traces</text>
<text x="285" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">(DIW paste)</text>
<rect x="400" y="60" width="140" height="80" rx="8" fill="#fecaca" stroke="#991b1b" stroke-width="2" />
<text x="470" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">3. Place</text>
<text x="470" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">components with</text>
<text x="470" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">ICA or solder paste</text>
<rect x="585" y="60" width="185" height="80" rx="8" fill="#bbf7d0" stroke="#166534" stroke-width="2" />
<text x="677" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">4. Cure / sinter</text>
<text x="677" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">within substrate</text>
<text x="677" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">temperature limit</text>
<line x1="170" y1="100" x2="213" y2="100" stroke="#333" stroke-width="2" />
<polygon points="213,94 225,100 213,106" fill="#333" />
<line x1="355" y1="100" x2="398" y2="100" stroke="#333" stroke-width="2" />
<polygon points="398,94 410,100 398,106" fill="#333" />
<line x1="540" y1="100" x2="583" y2="100" stroke="#333" stroke-width="2" />
<polygon points="583,94 595,100 583,106" fill="#333" />
<rect x="30" y="190" width="740" height="100" rx="6" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="400" y="216" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Design checks at each stage</text>
<text x="400" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Surface wetting and height map | Line width and cross-section | Crossover insulation</text>
<text x="400" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Cure temperature below substrate Tg or heat deflection | Strain relief at joints</text>
<text x="400" y="274" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Resistance, adhesion, and humidity testing before encapsulation</text>
</svg>

### Hardware

| Component | Considerations |
| --- | --- |
| **Dispensing system** | High-precision pneumatic with a pressure regulator, or piston and screw-driven volumetric dispensers for repeatable flow; vacuum suck-back reduces dripping |
| **Nozzles** | Conical plastic or metal tips and fine glass or metal capillaries for narrow lines; typical diameters from tens of micrometers to a few hundred micrometers |
| **Height sensing** | Probing or laser scanning builds a height map for conformal printing |
| **Cartridge handling** | Temperature control, de-airing, and sometimes cold storage (for example epoxy-based silver adhesives are often stored refrigerated or frozen and thawed before use) |
| **Substrate surface treatment** | Plasma or corona treatment improves wetting and adhesion on low-energy plastics |
| **Cure sources** | Heated bed, IR lamps, ovens, UV lamps, or photonic flash systems |
| **Materials compatibility for liquid metal** | Avoid aluminum components, because gallium alloys attack aluminum; use compatible plastics or stainless steel |
| **Environmental control** | Humidity and temperature control reduce solvent evaporation at the tip and drift in rheology |

### Print Parameters and Geometry

| Parameter | Guidance |
| --- | --- |
| **Standoff height** | Often about half to one nozzle diameter for DIW on substrates [heuristic; calibrate] |
| **Line width** | Typically about one to two times the nozzle diameter, depending on spreading and substrate wetting |
| **Print speed** | Commonly a few to tens of millimeters per second; slower for fine lines and tight corners |
| **Flow matching** | $Q = vA_{line}$ with $A_{line}\approx\frac{\pi}{4}wh$; compare the nozzle exit velocity $V=Q/A_{nozzle}$ with the print speed |
| **Aspect ratio** | Yield stress limits the achievable height-to-width ratio; low aspect ratios spread, high ones collapse [Inference] |
| **Corners and junctions** | Material accumulates at corners and starts; slow down, round corners, and use start/stop dwell times |
| **Trace spacing** | Keep spacing comfortably larger than the line width to avoid bridging before cure |
| **Crossovers and vias** | Insulate crossings with a dielectric layer or bridge, and plan vertical interconnects through holes or printed vias |
| **Component pads** | Make pads larger than the nominal line width to reduce contact resistance and improve adhesion |
| **Strain relief** | Use serpentine or curved routing and avoid sharp transitions between rigid and flexible regions |

### Curing and Sintering

| Method | Mechanism | Notes |
| --- | --- | --- |
| **Thermal drying and cure** | Evaporates solvent, shrinks the matrix, and presses fillers into contact | Polymer thick film silver pastes are commonly cured around 120 to 150 °C for tens of minutes, but follow the supplier [typical] |
| **Thermal sintering of nanoparticles** | Removes capping agents and fuses particles | Silver nanoparticle inks often sinter at a few hundred degrees Celsius or below, depending on size and capping agent [typical] |
| **Photonic (flash) sintering** | Intense pulsed light heats the ink more than the substrate | Used for copper and silver on heat-sensitive films; parameters depend on ink and substrate |
| **Laser sintering** | Local heating of the trace | Allows selective sintering with small heat-affected zones; may be integrated in a hybrid machine |
| **Chemical (room-temperature) sintering** | Salts or acids destabilize capping layers | Compatible with low-temperature substrates, but residues can affect reliability |
| **Electrical sintering** | Joule heating by passing current | Fast and local; needs a connected network |
| **UV curing** | Photopolymerization of the binder | Fixes shape quickly, but filler loading limits depth |
| **Reflow** | Solder paste or alloy melts | Needs flux management and a substrate that tolerates temperature |

Substrate temperature limits are a decisive constraint. Common printed thermoplastics soften at modest temperatures, with PLA's glass transition near 60 °C and many other thermoplastics somewhat higher, so ink curing temperature must stay below the substrate's heat deflection point, or the part must be cured in a fixture or by a localized method [typical values; check the specific material]. Copper requires protection from oxidation, either by inert or reducing atmospheres or through formulations designed for photonic sintering.

### Stretchable and Soft Electronics

- **Liquid metal in elastomer:** channels or traces in silicone remain conductive under large strain, with strong self-healing behavior.
- **Silver flake in silicone:** conductivity can persist to high strain through flake reorientation, though resistance rises and hysteresis appears.
- **Carbon-based composites:** useful for piezoresistive sensors with high gauge factors but high baseline resistance and drift.
- **Geometric strategies:** serpentine, fractal, and kirigami patterns increase effective stretchability of otherwise rigid conductors.
- **Interfaces:** stiffness mismatch at component and wire joints is the usual failure point, so use strain relief and encapsulation.
- **Cycle life:** test resistance over repeated strain cycles for drift and hysteresis, because initial conductivity does not predict durability.

### Reliability and Characterization

| Technique | Purpose |
| --- | --- |
| **Four-point probe (ASTM F390 for thin metallic films)** | Sheet resistance of films |
| **Two- and four-wire resistance** | Trace resistance and contact resistance separation |
| **Profilometry and optical microscopy** | Line width, height, and cross-section |
| **SEM / cross-section** | Filler network, sintering necks, and voids |
| **Adhesion tests (for example ASTM D3359 tape test)** | Trace adhesion to substrate |
| **Bend and flex cycling** | Mechanical durability |
| **Thermal cycling and humidity aging (for example 85 °C and 85 percent relative humidity)** | Environmental stability and degradation |
| **Ion migration (biased humidity testing)** | Silver migration and short circuit risk |
| **Rheometry** | Yield stress, flow curve, thixotropy, and pot life |
| **TGA** | Filler loading and binder content |
| **DSC** | Cure kinetics for thermoset binders |
| **Impedance and S-parameter measurement** | RF and high-frequency behavior |
| **Resistance versus strain** | Gauge factor and hysteresis of stretchable conductors |

### Defects and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| **High resistivity after cure** | Insufficient cure or sintering, too much binder, or low loading | Increase cure time or temperature within limits, adjust loading, and verify particle contact |
| **Open circuits or breaks** | Under-extrusion, air bubbles, or poor substrate wetting | De-air ink, calibrate flow, and treat the surface |
| **Shorts between traces** | Spreading or bridging before cure | Increase spacing, adjust standoff height, or speed up fixation |
| **Nozzle clogging** | Large flakes, agglomerates, or solvent drying at the tip | Filter ink, enlarge the nozzle, keep the tip moist or capped |
| **Lines too wide or flat** | Low yield stress or high wetting | Raise yield stress, reduce flow, or increase speed |
| **Lines drawn thin or broken** | Print speed much higher than nozzle exit velocity | Match speed and flow, and reduce standoff |
| **Cracks after drying** | Excess shrinkage or thick lines | Thin the layers or modify binder flexibility |
| **Delamination** | Poor adhesion or low surface energy | Plasma or primer treatment and compatible binder |
| **Substrate warping or softening** | Cure temperature too high | Use a low-temperature ink or localized curing |
| **Copper oxidation** | Air exposure at high temperature | Inert or reducing atmosphere, or photonic sintering protocols |
| **Silver migration failures** | Humidity plus bias | Encapsulate and keep spacing conservative |
| **Resistance drift** | Moisture uptake, creep, or contact degradation | Encapsulation and aging tests |
| **Liquid metal leakage** | Damaged skin or channel failure | Seal and encapsulate, and avoid sharp stress points |

### Applications

- Embedded sensors in printed structures (strain, temperature, capacitive touch)
- Antennas and RF structures on conformal surfaces
- Flexible and stretchable circuits and interconnects
- Resistive heaters and de-icing elements
- EMI shielding coatings and traces
- Electrodes for biosensing and wearable devices
- Soft robotics with integrated sensing
- Rapid prototyping of circuits without etching
- Interconnect repair and component attachment with conductive adhesives
- Energy storage electrodes using extruded carbon or active-material inks [adjacent application]

### Safety

- **Nanoparticles and fine powders** can be inhaled; handle in ventilated enclosures with appropriate respiratory protection. Carbon nanotubes and some fibrous nanomaterials raise additional inhalation concerns.
- **Silver compounds and nanoparticles** require care to avoid ingestion and prolonged exposure, and waste should be handled as metal-containing waste.
- **Solvents** in inks are often flammable and may be toxic; ensure ventilation and control ignition sources.
- **Epoxy and acrylate binders** are skin sensitizers; use gloves and avoid skin contact.
- **Liquid metals** such as gallium alloys are corrosive to aluminum, can stain skin and surfaces, and some alloys contain indium or other metals requiring proper disposal.
- **Lead-containing solders** require appropriate handling, and flux fumes need extraction.
- **Photonic and UV sintering** pose eye and skin hazards; use shielding and protective eyewear.
- **Ovens and heated beds** cause burns.
- **Electrical safety:** powered printed circuits (especially heaters) can overheat or fail; limit current and test gradually.
- Consult the safety data sheet for every ink and solvent.

### Worked Calculation

**Example**

A silver-flake paste is printed as a trace 100 mm long with a deposited width of 0.4 mm and height of 0.1 mm (half-elliptical profile), through a 0.25 mm inner diameter nozzle with an 8 mm effective length at 10 mm/s. The paste is assumed to follow Herschel–Bulkley rheology with $\tau_y = 400$ Pa, $K = 80$ Pa·s$^n$, and $n = 0.4$. The cured effective resistivity is assumed to be 1, 3, 5, or 10 times bulk silver. A 100 mA current is passed, and an RF skin depth check uses the 5-times case.

```python
import math
from scipy.optimize import brentq

# 1. Trace geometry and resistance
rho_ag = 1.59e-8                      # bulk silver, ohm*m
w, h, L = 0.4e-3, 0.1e-3, 0.1         # m
A = math.pi / 4 * w * h
t_avg = A / w
print("Cross-section (mm^2):", round(A * 1e6, 4), " mean thickness (um):", round(t_avg * 1e6, 1))
for k in (1, 3, 5, 10):
    rho = k * rho_ag
    R = rho * L / A
    Rs = rho / t_avg
    print(f"{k:>2}x bulk: rho={rho:.3e} ohm*m  R={R:.3f} ohm  Rs={Rs*1e3:.3f} mohm/sq")

rho = 5 * rho_ag
R = rho * L / A
I = 0.1
print("100 mA: drop (mV):", round(I * R * 1e3, 1),
      " power (mW):", round(I**2 * R * 1e3, 2),
      " J (A/mm^2):", round(I / (A * 1e6), 2))

# 2. Percolation scaling (illustrative)
phic, t = 0.16, 2.0
for phi in (0.18, 0.20, 0.25, 0.30, 0.40):
    print("phi", phi, "sigma/sigma0", round((phi - phic) ** t, 4))

# 3. Herschel-Bulkley pressure in the nozzle
def hb_flow(tw, R, ty, K, n):
    if tw <= ty:
        return 0.0
    a = tw - ty
    pref = math.pi * R**3 * n / (K ** (1 / n))
    br = a**2 / (3*n + 1) + 2*ty*a / (2*n + 1) + ty**2 / (n + 1)
    return pref * a ** ((n + 1) / n) / tw**3 * br

def hb_pressure(Q, R, Ln, ty, K, n):
    tw = brentq(lambda x: hb_flow(x, R, ty, K, n) - Q, ty * 1.0000001, 1e8)
    return 2 * Ln * tw / R

Rn, Ln = 0.125e-3, 8e-3
ty, K, n = 400.0, 80.0, 0.4
v = 10e-3
Q = v * A
print("Q (mm^3/s):", round(Q * 1e9, 3))
print("Nozzle exit velocity (mm/s):", round(Q / (math.pi * Rn**2) * 1e3, 2),
      " ratio to print speed:", round(Q / (math.pi * Rn**2) / v, 2))
for vv in (5e-3, 10e-3, 20e-3):
    print(f"{vv*1e3:.0f} mm/s -> {hb_pressure(vv * A, Rn, Ln, ty, K, n)/1e5:.2f} bar")

# 4. Skin depth for rho = 5x bulk
mu0 = 4e-7 * math.pi
for f in (1e6, 1e8, 1e9):
    d = math.sqrt(rho / (math.pi * f * mu0))
    print(f"f={f:.0e} Hz: skin depth = {d*1e6:.2f} um")

# 5. Ideal incompressible strain response
eps = 0.1
print("dR/R0 at 10% strain:", round((1 + eps) ** 2 - 1, 3), " effective GF:", round(((1 + eps) ** 2 - 1) / eps, 2))

# 6. Weight vs volume loading for silver in a 1.2 g/cm^3 binder
rho_m, rho_b = 10.49, 1.2
for wt in (0.60, 0.70, 0.80, 0.85):
    vm, vb = wt / rho_m, (1 - wt) / rho_b
    print(f"{wt*100:.0f} wt% Ag -> {vm/(vm+vb)*100:.1f} vol%")
```

**Output**

```text
Cross-section (mm^2): 0.0314  mean thickness (um): 78.5
 1x bulk: rho=1.590e-08 ohm*m  R=0.051 ohm  Rs=0.202 mohm/sq
 3x bulk: rho=4.770e-08 ohm*m  R=0.152 ohm  Rs=0.607 mohm/sq
 5x bulk: rho=7.950e-08 ohm*m  R=0.253 ohm  Rs=1.012 mohm/sq
10x bulk: rho=1.590e-07 ohm*m  R=0.506 ohm  Rs=2.024 mohm/sq
100 mA: drop (mV): 25.3  power (mW): 2.53  J (A/mm^2): 3.18
phi 0.18 sigma/sigma0 0.0004
phi 0.2 sigma/sigma0 0.0016
phi 0.25 sigma/sigma0 0.0081
phi 0.3 sigma/sigma0 0.0196
phi 0.4 sigma/sigma0 0.0576
Q (mm^3/s): 0.314
Nozzle exit velocity (mm/s): 6.4  ratio to print speed: 0.64
5 mm/s -> 1.35 bar
10 mm/s -> 1.59 bar
20 mm/s -> 1.9 bar
f=1e+06 Hz: skin depth = 141.91 um
f=1e+08 Hz: skin depth = 14.19 um
f=1e+09 Hz: skin depth = 4.49 um
dR/R0 at 10% strain: 0.21 
effective GF: 2.1
60 wt% Ag -> 14.6 vol%
70 wt% Ag -> 21.1 vol%
80 wt% Ag -> 31.4 vol%
85 wt% Ag -> 39.3 vol%
```

Interpretation:

- A 100 mm trace of this section has about 0.25 ohm resistance at 5 times bulk resistivity, and each factor in resistivity scales it directly. A 100 mA current gives a drop of about 25 mV and a dissipation of about 2.5 mW, which is small. The current density of about 3.2 A/mm² is the figure to compare with ampacity limits, and the practical limit is usually set by heating and adhesive or substrate temperature rather than by the conductor alone [Inference].
- Under the percolation scaling, conductivity rises more than 140-fold between loadings of 18 and 40 vol% in this illustrative model (0.0004 to 0.0576 of $\sigma_0$). Small changes in filler volume near the threshold have a large effect, which is why weight loading alone is a poor guide to conductivity. At 70 wt% silver the volume fraction is only about 21 percent, close enough to a spherical-particle threshold that flakes and good dispersion matter.
- The pressure rises by only about 18 percent when the print speed is doubled from 10 to 20 mm/s (1.59 to 1.90 bar), because the yield-stress and shear-thinning terms dominate. The model excludes entrance losses and wall slip, so actual pressures are likely higher [Inference].
- The nozzle exit velocity is 6.4 mm/s, only 64 percent of the 10 mm/s print speed, because the deposited line (0.0314 mm²) has less area than the nozzle bore (0.0491 mm²). The line is therefore drawn thinner than the bore, which is acceptable for fine lines but means width is controlled by speed as well as by nozzle size, and a speed change shifts the cross-section and the resistance.
- The skin depth of about 4.5 µm at 1 GHz is far below the 78.5 µm mean thickness, so extra thickness adds little at RF, and the rough, porous surface of a printed trace would add further loss.
- An ideal incompressible conductor shows a 21 percent resistance rise at 10 percent strain (effective gauge factor of 2.1). Particle-based composites often exceed this because contacts separate, so measured response should be treated as a property of the specific ink.

### Process Selection

```mermaid
flowchart TD
    A["Define electrical and mechanical requirements"] --> B{"Stretchable or soft?"}
    B -- "Yes" --> C["Liquid metal or silver-silicone or carbon composite"]
    B -- "No" --> D{"Low resistance needed?"}
    D -- "Yes" --> E["Silver flake paste or nanoparticle ink"]
    D -- "No" --> F["Carbon paste or conductive filament"]
    C --> G{"Embedded in a matrix?"}
    G -- "Yes" --> H["Embedded printing in elastomer"]
    G -- "No" --> I["Surface DIW with encapsulation"]
    E --> J{"Substrate tolerates cure temperature?"}
    J -- "Yes" --> K["Thermal cure or sinter"]
    J -- "No" --> L["Photonic, laser, chemical, or low-temperature ink"]
    F --> M["Print and dry or cure per supplier"]
    H --> N["Attach components with ICA or solder"]
    I --> N
    K --> N
    L --> N
    M --> N
    N --> O["Test resistance, adhesion, humidity, and strain"]
    O --> P{"Meets specification?"}
    P -- "No" --> Q["Adjust ink, geometry, cure, or encapsulation"]
    Q --> A
    P -- "Yes" --> R["Encapsulate and qualify"]
```

**Conclusion**

Extruded electronics work when the ink, the geometry, the cure, and the substrate are designed together. The ink must flow through a fine nozzle yet hold its shape, the cured network must exceed its percolation threshold with low contact resistance, and the cure conditions must respect the temperature limits of the printed structure. Resistance, adhesion, and environmental stability should be measured on real printed traces, since conductivity predicted from bulk values is only a lower bound on what a processed ink delivers.

**Related Topics**

- Percolation theory and filler network design
- Rheology of yield-stress and thixotropic inks
- Photonic and laser sintering of metallic inks
- Liquid metal printing and gallium alloy handling
- Embedded 3D printing in elastomers
- Stretchable electronics and strain sensor design
- Conductive adhesives and solder paste interconnects
- Structural electronics and hybrid multi-material printing
- Antenna and RF trace design for printed circuits
- Reliability testing of printed electronics (humidity, flex, migration)