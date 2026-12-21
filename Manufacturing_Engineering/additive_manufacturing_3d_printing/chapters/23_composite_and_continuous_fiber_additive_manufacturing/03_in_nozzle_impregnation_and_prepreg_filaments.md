## In Nozzle Impregnation and Prepreg Filaments


### Overview and Scope

Continuous fiber additive manufacturing (AM) places an uninterrupted fiber **tow** (a bundle of thousands of fine filaments, for example 1K = 1000 filaments) along a printed path. A tow is only useful as a composite once every filament is wetted by matrix and bonded to its neighbors, a step called **impregnation**. Two strategies dominate extrusion-based processes:

- **In-nozzle impregnation:** a dry tow and a matrix (usually a thermoplastic filament, or a liquid thermoset resin) enter the print head separately. Wetting happens inside the hot nozzle, within the short time the material spends there.
- **Prepreg filament (towpreg):** the tow is impregnated and coated with matrix before printing, and the printer receives a spooled, round or flat filament. The nozzle melts and consolidates the matrix but does not need to wet the fibers.

The choice moves the hard problem. In-nozzle impregnation offers freedom of fiber and matrix selection but puts a rate-limited flow problem inside a small, hot, abrasive nozzle. Prepreg filament moves the problem upstream to a dedicated manufacturing line with better control, at the cost of feedstock availability, price, and handling constraints.

### Impregnation Fundamentals

#### Wetting and Dual-Scale Flow

A tow has two length scales of porosity:

- **Between filaments (micro-scale):** gaps of the order of the fiber radius, where flow is slow and permeability is low.
- **Between tows or fiber clusters (macro-scale):** larger channels, where flow is fast.

Matrix flows readily around a tow but must still penetrate into it. Incomplete penetration leaves **dry cores** and trapped-air voids inside tows, which is the principal quality issue for in-nozzle impregnation. Capillary action helps wetting when the matrix wets the fiber, and the **capillary pressure** in a fiber bed of volume fraction $V_f$ and filament diameter $d_f$ is approximately:

$$P_c = \frac{4\,\gamma\cos\theta\,V_f}{d_f\,(1-V_f)}$$

with matrix surface tension $\gamma$ and contact angle $\theta$. For a 7 µm carbon fiber bed with $V_f = 0.5$, $\gamma = 0.03$ N/m, and $\theta = 30°$, this gives about 15 kPa, which is small compared with nozzle pressures of the order of 0.1–1 MPa. For viscous thermoplastics, pressure rather than capillarity drives wetting. For low-viscosity thermoset resins, capillarity contributes meaningfully. Sizing agents on the fibers, which control surface energy, strongly influence $\theta$.

#### Darcy Flow and Impregnation Time

Flow through the fiber bed follows Darcy's law. For one-dimensional flow with a sharp saturation front moving a distance $x$ under pressure difference $\Delta P$, the impregnation time is:

$$t_{imp} = \frac{\mu\,\phi\,x^2}{2\,k\,\Delta P}$$

with melt viscosity $\mu$, porosity $\phi = 1 - V_f$, and permeability $k$. A Kozeny–Carman estimate for transverse permeability:

$$k = \frac{r_f^2}{4K}\cdot\frac{(1-V_f)^3}{V_f^2}$$

with fiber radius $r_f$ and the Kozeny constant $K$ (about 0.7 in common estimates). The consequences:

- $t_{imp}\propto\mu$: low viscosity speeds wetting enormously (thermoset resin versus molten thermoplastic).
- $t_{imp}\propto x^2$: the flow distance matters most. **Spreading** the tow into a thin ribbon reduces $x$, and wetting from both faces halves it again.
- $t_{imp}\propto 1/\Delta P$: pressure from drive force, nozzle taper, or back-pressure shortens impregnation.
- $k$ drops steeply with higher local $V_f$, so compaction that squeezes the tow slows wetting while it reduces the distance to travel.

[Inference: the model treats flow as one-dimensional, single-scale, and with constant viscosity and fixed pressure. Real tows have non-uniform fiber distribution, dual-scale flow, shear-thinning melts, and trapped air, so measured wetting is typically worse than predicted.]

#### Viscosity of the Matrix

Melt viscosity falls steeply with temperature and is often described by an Arrhenius dependence, with shear-thinning behavior captured by a power-law term:

$$\mu(T) = \mu_0\exp\left(\frac{E_a}{RT}\right),\qquad \mu = K_{pl}\,\dot\gamma^{\,n-1}$$

with activation energy $E_a$, gas constant $R$, absolute temperature $T$, consistency $K_{pl}$, and power-law index $n < 1$. Raising the nozzle temperature reduces viscosity but is bounded by matrix degradation, fiber sizing decomposition, and heat transfer back up the feed path. High-performance polymers such as polyaryletherketones (for example PEEK) have melt viscosities orders of magnitude above those of common thermosets even at processing temperatures near 380–400 °C. [Unverified: exact values are grade dependent.]

#### Residence Time and Speed Limit

If the heated, pressurized impregnation zone has length $L_{heat}$ and the material moves at print speed $v$, the residence time is $t_{res} = L_{heat}/v$. For complete wetting, $t_{res} \ge t_{imp}$, which sets the maximum speed:

$$v_{max} \approx \frac{L_{heat}}{t_{imp}}$$

#### Heating of the Feedstock

A round filament of radius $R$ and thermal diffusivity $\alpha$ heats with a time constant governed by the first root of the cylindrical conduction solution:

$$\tau \approx \frac{R^2}{5.783\,\alpha}$$

About $3\tau$ is needed to reach roughly 95 percent of the temperature difference. For a few-tenths-millimeter filament, heating is fast (a fraction of a second), so heat transfer usually limits less than impregnation does in in-nozzle systems. Latent heat of melting and crystallization adds to this, and carbon fibers conduct heat well along their length, which spreads heat but can also let heat creep up the feed path.

### In-Nozzle Impregnation Architectures

| Architecture | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Co-feed in a single liquefier | A thermoplastic filament and a dry tow are fed through a common heated chamber ending in a converging die | Simple, flexible matrix and fiber choice | Short residence time, high viscosity, dry cores at speed |
| Fiber channel into a melt chamber | The tow passes through a guide tube into a chamber filled with molten polymer from a separate feed | Better control of the polymer feed and pressure | More complex head, thermal management of the guide tube |
| Pull-through (pultrusion-like) die | The tow is pulled through a polymer-filled chamber with spreading pins or a comb | Longer wetting path, tow spreading | Viscous drag raises tow tension, risk of fiber damage |
| Pressure-assisted (screw, piston, or pump) | A separate extruder pressurizes polymer in a cross-head die around the tow | Higher $\Delta P$, better wetting | Larger, heavier head, slower response |
| Liquid thermoset wetting | The tow passes through a resin bath or orifice, squeeze rollers, or a metered resin feed | Millisecond-scale wetting, low voids | Resin handling, pot life, cure control |
| Assisted wetting (ultrasonic, vacuum, tow spreading by air or mechanical means) | Auxiliary energy or geometry reduces flow distance | Can improve wetting at higher speed | Complexity, many are research-stage |

**Key nozzle design features**

- **Guide tube and thermal break:** a low-friction tube (often PTFE, ceramic, or coated metal) guides the tow, and a thermal break prevents the polymer from melting in the feed path, which would clog it.
- **Spreader elements:** pins, bars, or tapers flatten the tow to shorten the flow distance.
- **Converging geometry and land length:** the convergence builds pressure and compacts the tow, and the land length sets residence time under pressure.
- **Tip foot or compaction surface:** presses the bead onto the previous layer to close voids and bond.
- **Cutter integration:** a blade, shear, or other mechanism terminates the fiber.
- **Wear-resistant materials:** carbon and glass are abrasive, so hardened steel, carbide, ruby, or coated parts are used for the die and tip.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 430" role="img">
<title>In-Nozzle Impregnation Zones (svg_diagram)</title>
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">In-Nozzle Impregnation Zones (svg_diagram)</text>
<path d="M 270 90 L 270 235 L 340 305 L 340 345 L 440 345 L 440 305 L 510 235 L 510 90 Z" fill="#eef3f8" stroke="#2b6cb0" stroke-width="3" />
<polygon points="280,150 500,150 500,230 435,300 345,300 280,230" fill="#fbe3e0" stroke="#c53030" stroke-width="1.5" />
<rect x="345" y="45" width="70" height="105" fill="#f1f1f1" stroke="#666" stroke-width="2" />
<line x1="365" y1="45" x2="365" y2="345" stroke="#b7791f" stroke-width="3" />
<line x1="380" y1="45" x2="380" y2="345" stroke="#b7791f" stroke-width="3" />
<line x1="395" y1="45" x2="395" y2="345" stroke="#b7791f" stroke-width="3" />
<line x1="465" y1="45" x2="465" y2="170" stroke="#2f855a" stroke-width="7" />
<rect x="352" y="198" width="56" height="7" fill="#666" />
<rect x="330" y="345" width="120" height="10" fill="#555" />
<rect x="340" y="355" width="100" height="10" fill="#8fb8de" stroke="#2b6cb0" />
<rect x="250" y="365" width="280" height="16" fill="#d9d9d9" stroke="#888" />
<text x="335" y="70" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222">guide tube</text>
<text x="335" y="86" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222">+ thermal break</text>
<text x="485" y="70" font-family="sans-serif" font-size="12" fill="#222">polymer filament</text>
<text x="485" y="86" font-family="sans-serif" font-size="12" fill="#222">(or melt feed)</text>
<text x="270" y="140" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222">melt chamber</text>
<text x="270" y="156" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222">(wetting zone)</text>
<text x="340" y="217" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222">spreader</text>
<text x="520" y="270" font-family="sans-serif" font-size="12" fill="#222">converging die:</text>
<text x="520" y="286" font-family="sans-serif" font-size="12" fill="#222">pressure + compaction</text>
<text x="470" y="352" font-family="sans-serif" font-size="12" fill="#222">tip foot</text>
<text x="540" y="376" font-family="sans-serif" font-size="12" fill="#222">substrate</text>
<text x="270" y="415" font-family="sans-serif" font-size="12" fill="#222">Dry tow (orange) enters, is spread and wetted by melt (red), and exits as a consolidated bead (blue).</text>
</svg>

### Prepreg Filament Production

A **prepreg filament** (towpreg) is the product of an upstream impregnation process in which time, pressure, and temperature can be tuned far more freely than inside a nozzle.

| Production method | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Melt impregnation (cross-head die, pultrusion-style) | The tow is pulled through molten polymer in a die, spread by pins | Good wetting, continuous process | High viscosity limits speed, fiber damage from drag |
| Powder impregnation | Polymer powder is deposited on spread fibers (fluidized bed or electrostatic) and then fused | Avoids solvents, flexible with high-viscosity polymers | Powder size and uniformity, extra fusion step |
| Solvent or suspension impregnation | A polymer solution or aqueous slurry wets the tow, and solvent or water is removed | Low viscosity wetting | Solvent handling, residual solvent, drying |
| Commingled or hybrid yarn | Reinforcing filaments and polymer fibers are mingled in the yarn and melted later | Excellent fabric-like drapability | Wetting still occurs at consolidation, so it still needs good flow |
| Film or tape stacking and slitting | Polymer film is consolidated with fibers into tape, then slit | High-quality tape for placement heads | Flat form, not for round-filament drives |
| Thermoset towpreg (B-staged resin) | Resin is partially cured to a tacky or solid state on the tow | Easy handling, tuned tack | Shelf life, cold storage, limited out-time |

**Feedstock quality attributes**

- **Fiber content and distribution:** by weight and volume, uniform along the length.
- **Void content and impregnation degree:** degree of wetting inside the tow.
- **Diameter and roundness:** consistent diameter is needed for drive gears and for volumetric flow calibration.
- **Surface condition:** a smooth polymer sheath improves feeding and sealing, and a thin or damaged sheath exposes fibers that fray and jam.
- **Flexibility and spoolability:** a filament must bend to the spool radius without cracking fibers.
- **Moisture content:** polyamide and polycarbonate prepregs absorb water, which causes voids and degradation on heating.
- **Shelf life (thermosets):** resin advancement during storage changes viscosity and tack.

**Filament sizing.** For a tow of $n$ filaments of diameter $d_f$ coated to fiber volume fraction $V_f$ in a round filament, the filament diameter follows from the area balance:

$$D = \sqrt{\frac{4}{\pi}\cdot\frac{n\,\pi d_f^2/4}{V_f}} = d_f\sqrt{\frac{n}{V_f}}$$

### Printing with Prepreg Filaments

**Feed mechanics.** Prepreg filaments are much stiffer along their axis than neat polymer filament, so they resist bending and can buckle between the drive gear and the nozzle if unsupported. The Euler buckling load for a pinned-pinned filament of unsupported length $L$ is:

$$F_{cr} = \frac{\pi^2 E I}{L^2},\qquad I = \frac{\pi D^4}{64}$$

with effective modulus $E$ and second moment of area $I$. Because $F_{cr}\propto 1/L^2$, a short, tightly guided feed path greatly increases the force the drive can apply. Drive gears must also grip the sheath without crushing it or stripping polymer from the fibers.

**Spool radius.** Bending a filament to radius $R$ strains the outer fiber by about $D/(2R)$. Limiting this to the fiber failure strain $\varepsilon_f$ sets a minimum coil radius $R_{min} = D/(2\varepsilon_f)$. Filaments are therefore stored on large spools, and the feed path should avoid sharp bends.

**Melting and consolidation.** The nozzle only needs to melt the sheath, merge adjacent fibers into a coherent bead, and compact it onto the previous layer. Short, well-controlled heating suffices, since the small filament diameter heats in a fraction of a second. High compaction pressure from the tip foot reduces voids and improves interlayer contact.

**Anchoring and cutting.** Each fiber start must be bonded to the substrate so that the moving bead pulls the fiber, and each end must be cut cleanly. Cutting position relative to the nozzle tip must be accounted for in toolpaths, because fiber ends cannot be placed exactly at the tip.

**Thermoset prepregs.** B-staged filaments are softened or flowed by local heating and then cured by additional heat or light after placement. Cure state at the time of the next layer determines interlayer chemical bonding.

### Comparison of Approaches

| Criterion | In-nozzle impregnation (thermoplastic) | Prepreg filament (thermoplastic) | In-nozzle thermoset wetting |
| --- | --- | --- | --- |
| Fiber and matrix flexibility | Highest | Limited to available towpreg | High |
| Wetting quality | Often limited by viscosity | Set upstream, generally better | Excellent |
| Void content | Higher risk | Lower risk | Low, but depends on cure |
| Print speed | Limited by wetting time | Limited by heating and feed | Limited by cure and fiber feed |
| Head complexity | Higher (spreaders, pressure) | Lower | Resin handling and cure source |
| Feedstock cost | Lower | Higher | Resin plus tow cost |
| Handling issues | Fiber abrasion, tow tension | Stiff filament, buckling, moisture | Resin pot life, cleanup |
| Typical applications | Research, flexible material choice | Production parts with predictable quality | Rapid curing structures |

### Process Parameters and Control

| Parameter | Effect | Notes |
| --- | --- | --- |
| Nozzle temperature | Matrix viscosity, wetting, bonding | Stay below degradation limits |
| Heated-zone length | Residence time | Longer zones allow faster speeds but heat the feed path |
| Print speed | Residence time, consolidation | Reduce for complete wetting |
| Back-pressure and drive force | $\Delta P$ for impregnation | Limited by buckling and gear grip |
| Tow spreading and thickness | Flow distance | Thin ribbons wet faster |
| Tow tension | Alignment, wrinkling | Match feed to speed |
| Layer height and tip foot pressure | Compaction, void closure | Match to bead thickness |
| Bed and chamber temperature | Interlayer bonding, warpage | Heated chambers help |
| Filament dryness | Voids, degradation | Dry hygroscopic prepregs before use |
| Cutter timing | Fiber ends | Synchronize with toolpath look-ahead |

### Defects and Troubleshooting

| Defect | Probable causes | Mitigation |
| --- | --- | --- |
| Dry fiber cores | Insufficient residence time, high viscosity, thick tow | Spread tow, raise temperature, slow down, add pressure, use prepreg |
| Voids | Trapped air, moisture, incomplete wetting | Drying, higher compaction, wetting improvement |
| Nozzle clog | Fiber fraying, polymer pooling, degraded polymer | Cleaner guide paths, temperature control, purge routine |
| Heat creep jam | Polymer softens in feed path | Thermal break, cooling, shorter melt zone |
| Filament buckling at feeder | Long unsupported length, high resistance | Shorten and guide feed path, reduce load |
| Sheath stripping by gears | Over-tight grip, brittle sheath | Adjust gear force, use a gentler drive |
| Fiber breakage | Abrasive wear, sharp bends, high tension | Rounded guides, hardened parts, adjusted tension |
| Sheath–core separation | Poor impregnation upstream, thermal stress | Improve filament production, storage |
| Fiber loops or wrinkles | Feed faster than travel | Synchronize feed with speed |
| Fiber pull-out at starts | Poor anchoring | Dwell, anchor pass, adhesion tuning |
| Thermal degradation | Excess temperature or residence time | Reduce temperature, shorten dwell |
| Thermoset resin advancement | Heat or age before use | Cold storage, control exposure |

### Characterization

**Feedstock**

- Fiber content by matrix burn-off or digestion.
- Void content by density measurement, optical microscopy, or micro-computed tomography (micro-CT).
- Cross-section microscopy to inspect wetting and fiber distribution.
- Diameter and roundness by laser micrometer.
- Moisture content by Karl Fischer titration or thermogravimetric analysis.
- Thermal analysis (differential scanning calorimetry) for melting, crystallinity, and cure state.

**Printed parts**

- Micro-CT for voids, fiber alignment, and dry cores.
- Short-beam shear (for example ASTM D2344) and flexural tests to assess impregnation, since matrix-dominated properties are the most sensitive to wetting quality.
- Tensile tests along the fiber and across it.
- Cross-section microscopy to check fiber distribution and bead bonding.

### Example

**Scenario:** size a prepreg filament, check feed stability, and compare in-nozzle impregnation time against residence time for thermoplastic and thermoset matrices. All inputs are illustrative: 7 µm carbon fibers with 3500 MPa strength, filament fiber volume fraction of 0.5, effective modulus of 60 GPa, a heated length of 15 mm, a pressure of 0.5 MPa, and a local fiber volume fraction of 0.65 inside the tow.

```python
import math

d_f = 7.0e-6                     # filament diameter (m)
r_f = d_f/2
sigma_fu = 3500e6                # fiber strength (Pa)

# 1) Prepreg filament sizing and tow load
Vf_fil = 0.5
for n, label in ((1000, "1K"), (3000, "3K")):
    A_f = n*math.pi*r_f**2
    D = math.sqrt(4*(A_f/Vf_fil)/math.pi)
    print(f"{label}: fiber area {A_f*1e6:.4f} mm^2, filament dia {D*1e3:.3f} mm, tow break load {A_f*sigma_fu:.0f} N")

# 2) Feed buckling and spool radius for the 3K filament
A_f = 3000*math.pi*r_f**2
D = math.sqrt(4*(A_f/Vf_fil)/math.pi)
E = 60e9                         # axial/flexural modulus (Pa), illustrative
I = math.pi*D**4/64
for L in (20e-3, 5e-3):
    Fcr = math.pi**2*E*I/L**2    # pinned-pinned
    print(f"unsupported length {L*1e3:.0f} mm -> Euler buckling load {Fcr:.1f} N")
eps_f = 0.015
print(f"minimum coil radius = {D/(2*eps_f)*1e3:.1f} mm")

# 3) Capillary pressure in a fiber bed
gamma, theta, Vf_b = 0.03, math.radians(30), 0.5
Pc = 4*gamma*math.cos(theta)*Vf_b/(d_f*(1-Vf_b))
print(f"capillary pressure = {Pc/1e3:.1f} kPa")

# 4) In-nozzle impregnation time and speed limit (Darcy)
K, Vf_loc, dP, L_heat = 0.7, 0.65, 0.5e6, 15e-3
k = r_f**2/(4*K) * (1-Vf_loc)**3 / Vf_loc**2
phi = 1-Vf_loc
print(f"k = {k:.3e} m^2")
print("mu (Pa.s)  x (mm)  t_imp (s)  v_max (mm/s)")
for mu in (1, 50, 300, 1000):
    for x in (0.05e-3, 0.15e-3):
        t = mu*phi*x**2/(2*k*dP)
        print(f"{mu:8d}  {x*1e3:6.2f}  {t:9.4f}  {L_heat/t*1e3:12.1f}")

# 5) Heating time of the filament cross-section
alpha = 2e-7
R = D/2
tau = R**2/(5.783*alpha)
print(f"thermal time constant = {tau:.3f} s, 95% heated in {3*tau:.2f} s")
```

**Output**

```plaintext
1K: fiber area 0.0385 mm^2, filament dia 0.313 mm, tow break load 135 N
3K: fiber area 0.1155 mm^2, filament dia 0.542 mm, tow break load 404 N
unsupported length 20 mm -> Euler buckling load 6.3 N
unsupported length 5 mm -> Euler buckling load 100.5 N
minimum coil radius = 18.1 mm
capillary pressure = 14.8 kPa
k = 4.440e-13 m^2
mu (Pa.s)  x (mm)  t_imp (s)  v_max (mm/s)
       1    0.05    0.0020      7610.9
       1    0.15    0.0177       845.7
      50    0.05    0.0985       152.2
      50    0.15    0.8869        16.9
     300    0.05    0.5913        25.4
     300    0.15    5.3213         2.8
    1000    0.05    1.9708         7.6
    1000    0.15   17.7376         0.8
thermal time constant = 0.064 s, 95% heated in 0.19 s
```

**Interpretation**

- A 3K prepreg filament at 50 percent fiber volume is about 0.54 mm in diameter, while a 1K filament is about 0.31 mm. The tow itself can carry well over 100 N, so tow breakage from feed forces is unlikely unless the fibers are damaged.
- The 3K filament buckles at about 6 N over a 20 mm unsupported span, but at about 100 N when guided over 5 mm, which shows why short, supported feed paths are essential for stiff prepreg filaments.
- The minimum coil radius of about 18 mm means spools and feed paths need generous curvature.
- Capillary pressure (about 15 kPa) is small next to the 0.5 MPa drive pressure, so for viscous melts, pressure rather than capillarity drives wetting.
- For a high-viscosity thermoplastic (300–1000 Pa·s), wetting a thick tow (flow distance 0.15 mm) takes seconds to tens of seconds, which limits speed to a few mm/s or less. Spreading the tow to 0.05 mm flow distance cuts times by a factor of nine, because time scales with distance squared, but wetting still sets a speed ceiling of tens of mm/s at best.
- A low-viscosity thermoset (1 Pa·s) wets in milliseconds, so wetting is no longer the speed limit, and other factors (cure rate, feed, and machine dynamics) take over. The computed speeds for this case are upper bounds of the wetting step alone and not achievable print speeds.
- Heating of the filament cross-section takes about 0.2 s, so heat transfer is secondary to impregnation in the in-nozzle thermoplastic case. These results are a scaling guide, and measured wetting should be verified by cross-section or micro-CT.

### Selection Guide

```mermaid
flowchart TD
    A["Continuous fiber printing requirement"] --> B{"Is a thermoset matrix acceptable?"}
    B -- "Yes" --> C["In-nozzle wetting with liquid resin and in-situ cure"]
    B -- "No" --> D{"Is prepreg filament available in the needed matrix and fiber?"}
    D -- "Yes" --> E["Prepreg filament: best wetting and lowest void risk"]
    D -- "No" --> F{"Can speed be limited and the tow spread thin?"}
    F -- "Yes" --> G["In-nozzle impregnation with spreader, pressure and longer heated zone"]
    F -- "No" --> H["Consider tape placement or custom towpreg production"]
```

### Limitations and Open Challenges

- High-viscosity matrices (especially high-performance thermoplastics) make in-nozzle impregnation slow, and void-free wetting at high speed is difficult.
- Prepreg filaments cost more, are available in limited material combinations, and are stiff to handle.
- Thermal management of the feed path is delicate, since the polymer must not melt before the die while the tip must be hot.
- Abrasive fibers wear nozzles and guides, which changes flow and calibration over time.
- Moisture and shelf-life requirements demand storage control for polyamide, polycarbonate, and thermoset prepregs.
- Process monitoring of wetting quality in real time is limited, so validation relies on destructive or CT-based inspection. [Inference: in-situ sensing for impregnation quality is still developing.]
- Behavior, property values, and processing windows vary widely with materials, hardware, and vendors, so published numbers are indicative.

**Key Points**

- Impregnation is the central quality step in continuous fiber printing. It occurs inside the nozzle in the in-nozzle approach and upstream in prepreg filament.
- Wetting time follows $t_{imp} = \mu\phi x^2/(2k\Delta P)$, so low viscosity, thin spread tows, high pressure, and long heated zones all help, and flow distance enters squared.
- Thermoset resins wet in milliseconds, while molten high-performance thermoplastics can take seconds or longer, which explains why they limit speed in in-nozzle systems.
- Prepreg filaments move impregnation to a controlled production line but introduce handling constraints: buckling in the feed path, minimum spool radius, moisture, and sheath integrity.
- Nozzle design (guide tube, thermal break, spreader, converging die, tip foot, wear-resistant materials, cutter) determines whether fibers are wetted, compacted, and bonded.
- Quality is verified by void and fiber-content measurements, micro-CT, and matrix-dominated mechanical tests such as short-beam shear.

**Conclusion**

In-nozzle impregnation and prepreg filaments are two answers to the same question: where should the fiber be wetted? In-nozzle systems keep material choice flexible but must win a race between wetting time and residence time, so they depend on tow spreading, pressure, temperature, and speed control. Prepreg filaments make wetting a controlled upstream operation, at the cost of narrower material choice and careful handling. Thermoset wetting offers the fastest impregnation but adds resin and cure management. The right choice follows from the matrix required, the speed and quality targets, and how much feedstock handling the system can accommodate.

**Related Topics**

- Tow spreading and fiber bed permeability measurement
- Thermoplastic towpreg manufacturing and powder impregnation
- Thermal management and heat creep in composite print heads
- Fiber cutting and anchoring mechanisms
- Thermoset in-situ curing and frontal polymerization
- Tape placement and in-situ consolidation
- Void formation and micro-CT characterization of printed composites
- Hybrid printing with continuous and short fiber reinforcement