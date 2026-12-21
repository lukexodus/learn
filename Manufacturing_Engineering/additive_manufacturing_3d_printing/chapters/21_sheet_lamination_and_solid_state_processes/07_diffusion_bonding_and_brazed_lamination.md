## Diffusion Bonding and Brazed Lamination


### Overview

Sheet lamination builds a part by cutting thin sheets of material to the cross-sectional profile of each layer, stacking them in order, and permanently joining them. The joining step decides whether the finished laminate behaves like a monolithic part or like a stack of loosely held plates. Two metallurgical joining routes dominate for metal and ceramic laminates:

- **Diffusion bonding (DB)** is a solid-state process. Clean, flat surfaces are pressed together at elevated temperature (typically about 0.5-0.8 of the absolute melting temperature) for a long hold time. Atoms migrate across the interface and the original boundary disappears or becomes a grain boundary. No bulk melting occurs.
- **Brazing** joins sheets with a filler metal that melts (liquidus above 450 °C by the AWS convention) at a temperature below the base-metal solidus. The molten filler wets the surfaces, is drawn into the narrow gap between sheets by capillary action, and solidifies to form the joint.
- **Transient liquid phase (TLP) bonding** is a hybrid. A thin interlayer melts briefly, then its melting-point-depressing element diffuses into the base metal, so the joint solidifies isothermally and can reach a composition close to the base metal.

| Feature | Diffusion bonding | Brazed lamination | TLP bonding |
| --- | --- | --- | --- |
| Joining mechanism | Solid-state atomic diffusion and creep | Liquid filler by capillary flow | Brief liquid, then isothermal solidification |
| Filler or interlayer | None, or a thin foil or coating | Required (foil, paste, wire, or plating) | Thin interlayer with melting-point depressant |
| Surface preparation | Very demanding (flat, clean, smooth) | Moderate (clean, wettable, controlled gap) | Moderate to demanding |
| Applied pressure | Required (about 1-100+ MPa) | Light fixture load or none | Light to moderate |
| Joint microstructure | Near-parent, interface can vanish | Distinct filler layer, often with brittle phases | Near-parent after complete isothermal solidification |
| Dimensional change | Small, but creep deformation of features possible | Small, with risk of filler flow into channels | Small |
| Typical hold time | Hours | Minutes | Minutes to hours |
| Typical atmosphere | Vacuum, inert gas, or HIP | Vacuum, reducing gas, or flux | Vacuum or inert gas |

**Key Points**

- Both routes are batch-furnace processes that bond the whole stack in one thermal cycle. Build time does not scale with the number of layers the way point-by-point AM processes do.
- Part quality is governed by sheet flatness, cleanliness, alignment, bonding temperature, pressure, and time, much more than by sheet-cutting speed.
- Resolution in the build direction is limited by sheet thickness (commonly about 0.1-3 mm), so curved surfaces show a stair-step effect and usually need finish machining.

---

### Where These Processes Fit in Additive Manufacturing

Sheet lamination is one of the seven ASTM/ISO additive manufacturing categories. Its variants differ mainly in how layers are joined:

| Variant | Joining method | Typical materials |
| --- | --- | --- |
| Paper/plastic laminated object manufacturing (LOM) | Adhesive | Paper, plastic film |
| Ultrasonic additive manufacturing (UAM) | Ultrasonic solid-state welding | Aluminum, copper, some steels |
| Diffusion-bonded lamination | Solid-state diffusion under heat and pressure | Titanium, stainless steel, copper, nickel alloys |
| Brazed lamination | Filler-metal capillary flow | Steels, nickel alloys, copper, aluminum, some ceramics |
| Ceramic green-tape lamination | Lamination of tape, then sintering | Alumina, other ceramics |

Diffusion-bonded and brazed laminates are best suited to parts that need internal passages formed by cutting or etching each sheet, such as heat exchangers, microchannel reactors, cold plates, conformal-cooled tooling inserts, manifolds, and hollow structural cores. They are often chosen over powder-bed fusion when parts are large and relatively simple in plan view, when wrought-grade material properties are required, or when internal channels would be hard to depower.

---

### Process Chain

The generic workflow for both routes is the same until the joining step.

```mermaid
flowchart TD
    A["CAD model sliced into sheet profiles"] --> B["Cut sheets: laser, waterjet, photochemical etch, wire EDM, stamping"]
    B --> C["Deburr, flatten, degrease, remove oxide"]
    C --> D["Stack and align with dowel pins or fixture"]
    D --> E{"Joining route"}
    E -- "Solid state" --> F["Load in vacuum hot press or HIP"]
    E -- "Filler metal" --> G["Add foil, paste, or plating between sheets"]
    G --> H["Heat in vacuum or controlled atmosphere furnace"]
    F --> I["Heat, apply pressure, hold, cool"]
    H --> J["Braze hold above filler liquidus, then cool"]
    I --> K["Inspect: leak test, ultrasound, CT, metallography"]
    J --> K
    K --> L["Finish machining, heat treatment, surface finishing"]
```

#### Stage 1: Sheet Cutting

| Method | Typical feature quality | Concerns |
| --- | --- | --- |
| Fiber or CO2 laser cutting | Good, with small kerf | Recast layer, heat-affected zone, dross, oxide edge in oxygen-assist cutting |
| Abrasive waterjet | No heat-affected zone | Taper, rougher edge, embedded abrasive |
| Photochemical (chemical) etching | Burr-free, stress-free, fine channels | Undercut, etch factor limits narrow features, tolerance depends on sheet thickness |
| Wire EDM | High accuracy | Slow for large sheets, recast layer |
| Stamping or fine blanking | High throughput | Burrs, edge rollover, tooling cost, edge work hardening |

Photochemical etching is widely used for diffusion-bonded heat-exchanger plates because it produces channels without burrs or mechanical stress.

#### Stage 2: Surface Preparation

- Degrease with solvent or alkaline detergent and rinse thoroughly.
- Remove surface oxide mechanically (light abrasion) or chemically (acid pickle suited to the alloy). Prepare immediately before stacking.
- Control flatness and roughness. For diffusion bonding, surface roughness around $R_a \le 0.4\ \mu m$ and sheet flatness within tens of micrometers are commonly targeted. Looser values are workable at higher pressure and temperature, but void content rises.
- Handle sheets with clean gloves and avoid fingerprints, cutting oils, and dust.

#### Stage 3: Stacking and Alignment

- Use dowel pins and matching holes in the sheet corners, or a fixture with datum faces, to keep the layers registered through heating.
- Select fixture materials with a coefficient of thermal expansion (CTE) compatible with the stack. Mismatch can cause misalignment, scratching, or uneven pressure.
- Use ceramic (e.g., alumina), graphite, or molybdenum fixture plates, and separate the fixture from the part with a stop-off or ceramic cloth/foil so the part does not bond to the tooling.

---

### Diffusion Bonding

#### Physical Mechanism

Real surfaces are rough. When two sheets first touch, contact occurs only at the tips of surface asperities, with voids between them and an oxide or contaminant film on each surface. Bonding proceeds through overlapping mechanisms. Classical models, such as the Derby-Wallach and Hill-Wallach families, treat these as sequential or concurrent steps:

1. **Asperity yielding and plastic deformation.** Pressure at temperature flattens asperity tips, breaks or disperses oxide films, and increases true contact area.
2. **Creep (power-law) and grain-boundary diffusion.** Time-dependent plastic flow and boundary diffusion shrink interfacial voids.
3. **Volume diffusion and void elimination.** Residual voids are removed by lattice diffusion, grain growth or boundary migration across the original interface removes the bond line, and surface oxides dissolve or spheroidize (in metals where oxide solubility allows).

The temperature dependence of diffusivity follows the Arrhenius law:

$$D = D_0\,e^{-Q/(RT)}$$

where $D_0$ is the pre-exponential factor (m²/s), $Q$ is the activation energy (J/mol), $R = 8.314\ \text{J/(mol·K)}$, and $T$ is the absolute temperature (K). A characteristic diffusion distance after hold time $t$ is approximately:

$$x \approx \sqrt{D\,t}$$

This is an order-of-magnitude estimate. Exact Fick's-law solutions carry numerical prefactors that depend on geometry and boundary conditions. Because $D$ rises exponentially with temperature, a modest temperature increase can shorten the required hold time dramatically. Temperature is also limited by grain growth, phase changes, and distortion.

The pressure needed to flatten asperities scales with the temperature-dependent yield or flow stress of the material, which falls steeply with temperature. High temperature therefore reduces the required pressure as well as the time.

#### Bonding Stack in a Hot Press

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img">
<title>Diffusion Bonding Stack in a Vacuum Hot Press (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Diffusion Bonding Stack in a Vacuum Hot Press (svg_diagram)</text>
<rect x="20" y="40" width="360" height="290" rx="8" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="30" y="58" font-size="11" fill="currentColor">Vacuum chamber / furnace</text>
<rect x="140" y="70" width="120" height="30" fill="#9aa5b1" fill-opacity="0.5" stroke="currentColor" />
<text x="200" y="90" text-anchor="middle" font-size="12" fill="currentColor">Ram</text>
<rect x="100" y="104" width="200" height="20" fill="#7a8794" fill-opacity="0.6" stroke="currentColor" />
<text x="200" y="118" text-anchor="middle" font-size="11" fill="currentColor">Upper platen</text>
<rect x="120" y="130" width="160" height="18" fill="#4a90d9" fill-opacity="0.55" stroke="currentColor" />
<rect x="120" y="152" width="160" height="18" fill="#4a90d9" fill-opacity="0.55" stroke="currentColor" />
<rect x="120" y="174" width="160" height="18" fill="#4a90d9" fill-opacity="0.55" stroke="currentColor" />
<rect x="120" y="196" width="160" height="18" fill="#4a90d9" fill-opacity="0.55" stroke="currentColor" />
<rect x="120" y="218" width="160" height="18" fill="#4a90d9" fill-opacity="0.55" stroke="currentColor" />
<text x="200" y="262" text-anchor="middle" font-size="11" fill="currentColor">Stacked sheets (aligned layers)</text>
<rect x="100" y="270" width="200" height="20" fill="#7a8794" fill-opacity="0.6" stroke="currentColor" />
<text x="200" y="284" text-anchor="middle" font-size="11" fill="currentColor">Lower platen</text>
<rect x="140" y="294" width="120" height="30" fill="#9aa5b1" fill-opacity="0.5" stroke="currentColor" />
<text x="200" y="314" text-anchor="middle" font-size="12" fill="currentColor">Base</text>
<rect x="32" y="110" width="14" height="170" fill="#d9534f" fill-opacity="0.5" stroke="currentColor" />
<rect x="354" y="110" width="14" height="170" fill="#d9534f" fill-opacity="0.5" stroke="currentColor" />
<text x="39" y="300" text-anchor="middle" font-size="10" fill="currentColor">Heater</text>
<text x="361" y="300" text-anchor="middle" font-size="10" fill="currentColor">Heater</text>
<line x1="320" y1="70" x2="320" y2="112" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="332" y="95" font-size="12" fill="currentColor">F</text>
<text x="400" y="70" font-size="13" font-weight="bold" fill="currentColor">Bonding stages</text>
<text x="400" y="95" font-size="12" fill="currentColor">1. Asperity yielding</text>
<text x="400" y="115" font-size="12" fill="currentColor">2. Creep + boundary diffusion</text>
<text x="400" y="135" font-size="12" fill="currentColor">3. Volume diffusion, void closure</text>
<text x="400" y="170" font-size="13" font-weight="bold" fill="currentColor">Controls</text>
<text x="400" y="195" font-size="12" fill="currentColor">Temperature T</text>
<text x="400" y="215" font-size="12" fill="currentColor">Pressure P</text>
<text x="400" y="235" font-size="12" fill="currentColor">Hold time t</text>
<text x="400" y="255" font-size="12" fill="currentColor">Atmosphere / vacuum level</text>
<text x="400" y="275" font-size="12" fill="currentColor">Surface finish and cleanliness</text>
</svg>

#### Process Parameters by Material

The ranges below are broad literature values and vary with alloy, surface finish, and equipment. Treat them as starting points for process development, not specifications.

| Material | Temperature range | Pressure range | Hold time | Atmosphere | Notes |
| --- | --- | --- | --- | --- | --- |
| Ti-6Al-4V | 850-950 °C | About 1-10 MPa | About 1-4 h | High vacuum or argon | Oxide dissolves into the metal at temperature. Watch for alpha-case and grain growth. The beta transus is near 995 °C. |
| 316L stainless steel | 1000-1150 °C | About 5-20 MPa | About 1-3 h | Vacuum | A stable chromium oxide film slows bonding. Good surface finish is helpful. |
| Oxygen-free copper | 750-900 °C | About 2-10 MPa | About 0.5-2 h | Vacuum or reducing gas | Bonds readily when clean. Oxygen-free grades avoid hydrogen embrittlement. |
| Nickel-base superalloys | 1000-1200 °C | About 5 MPa up to 100+ MPa (HIP) | Hours | Vacuum or HIP | Stable surface oxides and strong precipitates make solid-state bonding hard. Interlayers or TLP are often preferred. |
| Aluminum alloys | About 450-550 °C | About 5-20 MPa | Hours | High vacuum | A tenacious, non-dissolving alumina film blocks bonding. Needs interlayers, large deformation, or oxide disruption. |

#### Interlayers and Surface Modification

Interlayers are thin foils or coatings placed or deposited between sheets. They are used when direct bonding is difficult.

| Interlayer | Purpose | Example systems |
| --- | --- | --- |
| Soft metal foil (Cu, Ag, Ni, Al) | Accommodates asperities at lower pressure | Dissimilar joints, stainless steel, titanium |
| Reactive or low-melting alloy | Forms transient liquid at the interface | TLP bonding of nickel alloys, titanium |
| Diffusion barrier (Ni, Nb, Ta) | Blocks formation of brittle intermetallics | Dissimilar joints such as titanium to steel |
| Sputtered or electroplated film | Thin, uniform, cleaner than foil | Fine-pitch microchannel plates |

Dissimilar combinations (for example titanium to stainless steel) often form brittle intermetallic compounds at the interface. A diffusion-barrier interlayer (or limiting the time-temperature product) is used to control this.

#### Pressure Application Methods

| Method | Description | Strengths | Limits |
| --- | --- | --- | --- |
| Uniaxial vacuum hot press | Ram and platens apply load to the stack | Simple, controllable, widely available | Pressure uniformity depends on flatness, limited part size |
| Hot isostatic pressing (HIP) | Gas pressure acts uniformly (often in a sealed can or with closed porosity) | Uniform pressure, complex shapes, high pressure | Part or can must be gas-tight, cost, batch cycle time |
| Fixtured thermal-expansion loading | A fixture with a different CTE squeezes the stack as it heats | No press required, many stacks in one furnace | Pressure is harder to control and calibrate [Inference] |
| Field-assisted sintering (FAST/SPS) | Pulsed current and uniaxial load | Rapid heating, shorter cycle | Size limits, conductive tooling needed |

#### Superplastic Forming and Diffusion Bonding (SPF/DB)

In SPF/DB, titanium sheets are diffusion bonded in selected regions (using stop-off to prevent bonding elsewhere) and then inflated with gas pressure at superplastic temperature to form hollow sandwich structures. It is a long-established route for aerospace titanium parts and is conceptually a sheet-lamination technique with an inflation step.

---

### Brazed Lamination

#### Brazing Fundamentals

Brazing relies on three conditions:

1. **Wetting.** The molten filler must wet the base metal. Wetting is described by Young's equation:

$$\gamma_{SV} = \gamma_{SL} + \gamma_{LV}\cos\theta$$

where $\gamma_{SV}$, $\gamma_{SL}$, and $\gamma_{LV}$ are the solid-vapor, solid-liquid, and liquid-vapor interfacial energies and $\theta$ is the contact angle. A contact angle below 90° (and ideally small) indicates good wetting. Oxide films raise the contact angle, so atmosphere, flux, or vacuum must remove or prevent them.

2. **Capillary action.** In a narrow gap between parallel plates of width $w$, the capillary pressure is:

$$\Delta P = \frac{2\,\gamma_{LV}\cos\theta}{w}$$

and the equilibrium rise height against gravity is:

$$h = \frac{2\,\gamma_{LV}\cos\theta}{\rho\,g\,w}$$

where $\rho$ is the liquid density and $g$ is gravitational acceleration. Narrower gaps draw filler more strongly, but very tight gaps resist flow and can trap flux or gas.

3. **Metallurgical compatibility.** The filler interacts with the base metal by dissolution and diffusion. A little interaction promotes bonding, but excess dissolution erodes thin sheets, and brittle intermetallic phases weaken the joint.

#### Filler Metal Families

Temperatures are approximate and depend on the specific composition.

| Family | Example designations | Approx. brazing range | Typical base metals | Notes |
| --- | --- | --- | --- | --- |
| Nickel-base (Ni-Cr-B-Si, Ni-P) | BNi-2, BNi-5, BNi-7 | 900-1200 °C | Stainless steels, nickel alloys | High strength and corrosion resistance. Boron and silicon can cause brittle phases in thin sections. |
| Silver-base | BAg-8 (Ag-Cu eutectic) and others | 780-900 °C | Steels, copper, copper alloys | Lower temperature, good flow, higher cost. Cadmium-bearing grades are restricted. |
| Copper | BCu | 1100-1150 °C | Carbon and low-alloy steels, some stainless | Used in hydrogen or vacuum furnaces. Low cost, high temperature. |
| Aluminum-silicon | 4047 (Al-12Si) and others | About 590-610 °C | Aluminum alloys | Narrow temperature window just below the base-metal solidus. |
| Active-metal (Ag-Cu-Ti, Ti-Zr-Cu-Ni) | Various | About 800-950 °C | Ceramics, titanium, metal-to-ceramic joints | Titanium reacts with ceramic surfaces so the filler wets them without metallization. |

Fillers come as foil (uniform thickness, good for sheet lamination), paste (flexible placement), powder, wire, or electroplated or sputtered coatings on the sheet surface. Amorphous (rapidly solidified) nickel foils are common in laminated heat-exchanger work because of their uniform thickness and composition.

#### Joint Design for Laminates

- **Gap clearance.** Capillary brazing typically targets joint clearances of roughly 0.025-0.125 mm. The optimum depends on the filler and base metal.
- **Filler volume.** Excess filler flows into channels and blocks them or forms fillets that change geometry. Insufficient filler leaves unbonded regions. Foil thickness and placement are design variables.
- **Channel protection.** Stop-off materials, narrow land widths, or filler placement away from channel edges limit flow into passages.
- **Flatness and fit-up.** Sheets must stay in contact under light load so the gap is uniform. Warped sheets cause uneven filler distribution.
- **Heating cycle.** A typical cycle includes a controlled ramp, a stabilization hold below the filler solidus to equalize temperature across the stack, a short hold above the liquidus, and a controlled cool. Rapid cooling can crack brittle joint phases, while very slow cooling coarsens intermetallics.

#### Atmospheres and Fluxes

| Method | Use | Concerns |
| --- | --- | --- |
| High vacuum furnace | Stainless steels, nickel alloys, titanium, copper | Volatile elements (zinc, cadmium, magnesium, some manganese) can evaporate. Furnace contamination. |
| Hydrogen or dissociated ammonia | Copper brazing, steels | Safety (flammable), possible hydrogen embrittlement in susceptible alloys. |
| Inert gas (argon, nitrogen) | Aluminum, general use | Oxide removal depends on gas purity and dew point. |
| Flux brazing | Aluminum (controlled-atmosphere flux brazing), some steels | Residue removal, corrosion risk, flux entrapment in narrow channels. |

Fluxless vacuum brazing is generally preferred for fine-channel laminates because flux can be trapped and block passages.

#### Transient Liquid Phase (TLP) Bonding

In TLP bonding, an interlayer containing a melting-point depressant (commonly boron, silicon, or phosphorus in nickel systems) melts at the bonding temperature. The depressant diffuses into the base metal, the liquid shrinks and eventually solidifies isothermally, and a homogenization step may follow. The isothermal solidification time scales with the square of the maximum liquid-layer thickness and inversely with the depressant's diffusivity in the base metal, so thinner interlayers and higher temperatures solidify faster. The resulting joint can approach the base metal in composition and remelt temperature, which allows service temperatures above the original bonding temperature.

---

### Worked Example

The script below estimates two quantities. First, the diffusion distance for a generic metal at a bonding temperature, using assumed Arrhenius constants (illustrative, not measured data for any specific alloy). Second, the equilibrium capillary rise of a molten silver-based filler between parallel plates, using assumed property values.

**Example**

```python
import math

R = 8.314  # J/(mol K)

# --- Diffusion distance (assumed illustrative constants) ---
D0 = 5.0e-6          # pre-exponential factor, m^2/s (assumed)
Q = 180e3            # activation energy, J/mol (assumed)
T_c = 900.0          # bonding temperature, deg C
T = T_c + 273.15     # K

D = D0 * math.exp(-Q / (R * T))

hold_s = 2 * 3600    # 2 h hold
x_hold = math.sqrt(D * hold_s)

target_x = 5e-6      # target diffusion distance, 5 micrometers
t_target = target_x**2 / D

print(f"D = {D:.3e} m^2/s")
print(f"Diffusion distance after 2 h: {x_hold * 1e6:.2f} um")
print(f"Time to reach 5 um: {t_target:.1f} s ({t_target / 60:.2f} min)")

# --- Capillary rise between parallel plates (assumed filler properties) ---
gamma = 0.9              # liquid surface tension, N/m (assumed)
theta = math.radians(10) # contact angle
rho = 9000.0             # liquid density, kg/m^3 (assumed)
g = 9.81
w = 50e-6                # gap, m

h = 2 * gamma * math.cos(theta) / (rho * g * w)
print(f"Equilibrium capillary rise: {h * 1e3:.1f} mm")
```

**Output**



```
D = 4.831e-14 m^2/s
Diffusion distance after 2 h: 18.65 um
Time to reach 5 um: 517.5 s (8.63 min)
Equilibrium capillary rise: 401.6 mm
```

Interpretation: the numbers show the strong dependence on temperature and gap, but they are simplified. Real diffusion bonding depends on void closure by creep, not diffusion distance alone, and real brazing flow is limited by flow dynamics, oxide films, filler-base reaction, and partial blockage. The capillary rise is an equilibrium upper bound that is rarely reached in practice.

---

### Design Guidelines

| Topic | Guidance |
| --- | --- |
| Sheet thickness | Thinner sheets give better build-direction resolution but increase handling difficulty, stack height, and flatness sensitivity. |
| Channel geometry | Channels can sag or collapse under bonding pressure when the covering web is thin or the span is wide. Keep rib widths adequate and consider internal support ribs. |
| Rib and land width | Wider lands improve bond area and resist crushing but reduce flow-passage density. |
| Staircase effect | Sloped or curved surfaces show steps equal to the sheet thickness. Allow machining stock where the surface matters. |
| Alignment features | Add pin holes, notches, and fiducials in non-critical regions. |
| Shrinkage and creep | Dimensional change from creep deformation can be non-trivial in diffusion bonding. Compensate with calibrated shrink factors from trial builds. |
| Closed cavities | Trapped gas can expand and burst or deform thin walls in vacuum. Provide vent paths or verify the design is gas-tight and pressure-rated. |
| Thermal expansion matching | In dissimilar-material stacks, CTE mismatch causes residual stress and cracking on cooling. |

---

### Defects and Troubleshooting

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| Unbonded regions, residual voids | Insufficient pressure, rough or warped sheets, oxide film, short hold time | Improve flatness and finish, raise pressure or temperature, extend hold, improve cleaning |
| Weak or brittle interface | Brittle intermetallic phases (dissimilar bonds, filler reactions), contamination | Add a diffusion barrier, shorten the time-temperature exposure, change filler |
| Channel blockage (brazing) | Too much filler, wide gap, filler flow into channels | Reduce filler volume, use stop-off, tighten gaps, reposition filler |
| Channel collapse or sag | Excess pressure or temperature, thin web | Reduce pressure, use internal supports, thicken webs |
| Warpage or distortion | Residual stress from cutting, uneven heating, CTE mismatch, fixture pressure variation | Stress-relieve sheets, slow ramp, even load, match fixture CTE |
| Misalignment of layers | Insufficient registration, fixture clearance, thermal growth | Tighten pin fit, use dowel pins in cooler regions, verify fixture material |
| Sheet or fixture sticking | Bonding to tooling | Use stop-off coatings, ceramic cloth, or inert fixture materials |
| Alpha-case (titanium) or surface contamination | Oxygen or nitrogen pickup | Improve vacuum or argon purity, lower temperature, machine away the contaminated layer |
| Leaks in finished part | Incomplete bonding, cracks, channel wall defects | Helium leak testing, repair or re-bond, improve process control |
| Erosion of thin sheets (brazing) | Excessive dissolution by filler | Use less filler, lower the peak temperature, shorten the time above the liquidus |

---

### Inspection and Testing

| Method | What it reveals |
| --- | --- |
| Visual and dimensional inspection | Gross misalignment, warpage, filler flow, discoloration |
| Pressure and helium leak testing | Through-leaks and channel integrity, vital for heat exchangers |
| Ultrasonic testing (C-scan) | Large unbonded regions and delaminations between layers |
| X-ray or CT scanning | Internal channel geometry, voids, blockage |
| Metallography (cross-section) | Interface continuity, residual voids, intermetallic thickness, grain growth, filler fillets |
| Lap-shear, tensile, and peel tests | Joint strength, with specimens cut parallel and perpendicular to the build direction |
| Burst and fatigue testing | Pressure containment and cyclic durability of the bonded structure |

Bonded joints do not always show defects clearly by nondestructive methods, particularly closely contacting but unbonded ("kissing") interfaces, so destructive tests on witness coupons run in the same furnace cycle are standard practice.

---

### Applications

| Application | Process | Reason |
| --- | --- | --- |
| Printed-circuit heat exchangers (PCHE) | Photochemically etched plates diffusion bonded | Compact, high-pressure, high-temperature heat transfer with fine channels |
| Microchannel reactors and cold plates | Diffusion bonding or brazing | Dense internal channel networks |
| Aerospace titanium sandwich structures | SPF/DB | Lightweight hollow panels |
| Conformal-cooled tooling inserts | Laminated steel sheets, brazed or bonded | Cooling channels following the cavity surface |
| Plate-fin and plate-type heat exchangers | Vacuum or controlled-atmosphere brazing | Mass production of compact exchangers |
| Metal-ceramic assemblies | Active-metal brazing | Electronics packaging, vacuum components |
| Manifolds and fluid distribution blocks | Diffusion bonding or brazing | Complex internal passages from machined or cut plates |

---

### Advantages and Limitations

| Aspect | Advantages | Limitations |
| --- | --- | --- |
| Material properties | Can approach wrought-parent properties, especially after a fully isothermal or diffusion-bonded interface | Properties depend heavily on bond quality and thermal history |
| Geometry | Complex internal passages from 2D profiles | Stair-step surfaces, limited unsupported overhang or span |
| Scalability | Large parts, many layers bonded in one cycle | Furnace and press size limit, long cycle times |
| Cost | Efficient for large, simple-profile parts, compatible with high-volume etching or stamping | Tooling, vacuum equipment, and process development are costly |
| Reliability | Bonded structures are suitable for high pressure and temperature | Bond defects can be hard to detect nondestructively |

---

### Safety Considerations

- Vacuum furnaces and hot presses involve high temperatures, high loads, and stored energy. Follow lockout procedures, allow cool-down before opening, and inspect pressure vessels and seals regularly.
- Hydrogen and dissociated ammonia atmospheres are flammable and explosive when mixed with air. Purge systematically and use gas detection.
- Some brazing fillers contain cadmium, beryllium, or other toxic elements. Avoid them where possible, and ventilate fumes. Nickel-containing fillers and sheets are a known skin sensitizer.
- Flux residues and acid pickling solutions are corrosive and require appropriate handling and disposal.
- Laser and waterjet cutting generate fumes, fine particulate, and noise. Use extraction and hearing and eye protection.
- Reactive metal fines (titanium and aluminum dust from cutting or abrasion) can ignite. Control dust and keep ignition sources away.

---

**Conclusion**

Diffusion bonding and brazed lamination turn stacks of cut sheets into dense, leak-tight metal or ceramic parts through a batch thermal cycle. Diffusion bonding gives near-parent joints without filler but demands flat, clean surfaces and sustained temperature and pressure. Brazing tolerates rougher fit-up and lower pressure but introduces a filler layer whose volume, flow, and metallurgy must be controlled. TLP bonding sits between the two. Success depends on sheet preparation, alignment, controlled atmosphere, and validated time-temperature-pressure cycles, together with witness-coupon testing.

**Related Topics**

- Ultrasonic additive manufacturing (UAM) and solid-state ultrasonic welding of foils
- Laminated object manufacturing (LOM) with paper, plastic, and adhesive layers
- Ceramic green-tape lamination and co-fired multilayer structures
- Photochemical etching design rules for microchannel plates
- Hot isostatic pressing (HIP) of laminates and powder-metal parts
- Superplastic forming and diffusion bonding (SPF/DB) of titanium
- Active-metal brazing for metal-ceramic joints
- Transient liquid phase bonding of nickel superalloys
- Conformal cooling design for laminated tooling
- Nondestructive evaluation of bonded interfaces (ultrasound, CT)
- Dissimilar-metal joining and intermetallic control