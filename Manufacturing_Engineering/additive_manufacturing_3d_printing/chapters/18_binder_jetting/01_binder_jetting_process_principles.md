## Binder Jetting Process Principles


### Overview

Binder jetting (BJ) is an additive manufacturing process in which a liquid bonding agent is selectively deposited by inkjet printheads onto thin layers of powder, joining the particles into a cross-section of the part. ISO/ASTM 52900 defines the process category as one in which a liquid bonding agent is selectively deposited to join powder materials. The technique originated in the early 1990s at MIT as "three-dimensional printing" (3DP).

Unlike laser or electron-beam powder bed fusion, binder jetting does not melt the powder during printing. The printed object, called the **green part**, is held together by small binder bridges between particles and is surrounded and supported by loose powder. Strength and density come later, either from a furnace cycle (debinding and sintering, for metals and technical ceramics), from infiltration, or from a simple cure (sand molds and cores, gypsum, polymers).

**Key Points**

- The process is a cycle of four actions per layer: spread powder, jet binder, dry or cure the layer, lower the platform.
- Printing occurs at or near room temperature, so there is no thermal gradient or residual stress from melting during the print. The distortion risk moves to the furnace stage.
- The loose powder bed supports overhangs, so printing generally needs no support structures. Sintering of metal parts, however, often needs ceramic supports or setters.
- Green parts for metals are typically about 45 to 60% dense (relative), and shrink roughly 15 to 25% linearly during sintering. Dimensional compensation is mandatory.
- Part quality depends on three coupled sub-processes: powder spreading (bed density and uniformity), binder-powder interaction (droplet impact, imbibition, saturation) and thermal post-processing.
- Numerical values in this reference are illustrative. Actual behavior varies by machine, printhead, binder, powder and furnace.

---

### Process Chain

```mermaid
flowchart TD
    A[Part design and shrinkage compensation] --> B[Slicing and print job preparation]
    B --> C[Layer cycle: spread powder, jet binder, dry layer, lower platform]
    C --> D{All layers printed?}
    D -- No --> C
    D -- Yes --> E[Bulk cure of green part in build box]
    E --> F[Depowdering and powder recovery]
    F --> G{Material route}
    G -- Metal or ceramic --> H[Thermal debinding]
    H --> I[Sintering or sinter plus infiltration]
    I --> J[Optional HIP, machining, heat treatment, finishing]
    G -- Foundry sand --> K[Mold or core assembly, coating, casting]
    G -- Gypsum or polymer --> L[Infiltration or sealing, finishing]
```

---

### Machine Architecture and Print Cycle

A binder jetting system consists of a powder supply (feed bed or hopper), a spreading device, a build box with a vertically moving platform, one or more printhead arrays on a gantry, and a layer heater or dryer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img">
<title>Binder Jetting Layer Cycle, Side View (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" stroke="#999999" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Binder Jetting Layer Cycle, Side View (svg_diagram)</text>
<rect x="50" y="215" width="150" height="120" fill="#f3e9d2" stroke="#333333" />
<text x="125" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Powder feed bed</text>
<rect x="300" y="215" width="260" height="150" fill="#f3e9d2" stroke="#333333" />
<text x="430" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Build box (loose powder)</text>
<rect x="370" y="290" width="120" height="50" fill="#9db4d1" stroke="#333333" />
<text x="430" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Green part</text>
<circle cx="240" cy="205" r="14" fill="#cccccc" stroke="#333333" />
<text x="240" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Spreading roller</text>
<line x1="262" y1="205" x2="322" y2="205" stroke="#333333" stroke-width="2" marker-end="url(#bjarr)" />
<rect x="365" y="95" width="130" height="38" rx="4" fill="#e3f1e6" stroke="#333333" />
<text x="430" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Inkjet printhead</text>
<circle cx="395" cy="152" r="4" fill="#2a6f97" stroke="#333333" />
<circle cx="430" cy="166" r="4" fill="#2a6f97" stroke="#333333" />
<circle cx="465" cy="152" r="4" fill="#2a6f97" stroke="#333333" />
<line x1="340" y1="114" x2="300" y2="114" stroke="#333333" stroke-width="2" marker-end="url(#bjarr)" />
<line x1="520" y1="114" x2="560" y2="114" stroke="#333333" stroke-width="2" marker-end="url(#bjarr)" />
<rect x="610" y="95" width="130" height="38" rx="4" fill="#fdf3e1" stroke="#333333" />
<text x="675" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Layer dryer</text>
<line x1="590" y1="290" x2="590" y2="350" stroke="#333333" stroke-width="2" marker-end="url(#bjarr)" />
<text x="680" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Platform lowers by one layer</text>

<text x="390" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Cycle: spread, print, dry, lower, repeat</text>

</svg>

**Layer cycle**

1. **Spread:** A fresh layer of thickness $t$ is deposited and smoothed over the build bed.
2. **Print:** The printhead scans across the bed, firing binder droplets according to the sliced cross-section.
3. **Dry or cure:** A heater evaporates solvent and partially stabilizes the binder so the next powder layer does not disturb the printed region.
4. **Lower:** The platform descends by one layer thickness and the cycle repeats.

The total build time is approximately $T_{\mathrm{build}} = N\,T_{\mathrm{layer}}$, where $N = H/t$ for build height $H$, and $T_{\mathrm{layer}}$ is the sum of spread, print, dry and lowering times. Because the printhead can cover a wide swath in one pass, the layer time is dominated by spreading, drying and non-print motion rather than by the area printed.

---

### Powder Spreading and Bed Formation

Spreading creates the powder bed, and bed quality sets the starting density, surface roughness and defect level of the part.

**Spreading mechanisms**

- **Counter-rotating roller:** A roller rotating opposite to its translation direction compacts and levels the powder. This is common for fine metal and ceramic powders.
- **Doctor blade or recoater blade:** Simple and widely used for coarser powders such as foundry sand.
- **Hopper with oscillating or vibrating dispenser:** Meters powder onto the bed ahead of a smoothing element.

**Bed packing density**

The bed packing fraction $\phi$ (volume fraction of solid) sets both the green density and the void volume available to the binder. Spherical metal powders in a roller-spread bed typically reach roughly 45 to 60% packing, while irregular or very fine powders pack less well [Inference]. Higher packing improves green strength, reduces sintering shrinkage and improves dimensional predictability.

**Powder characteristics that govern spreading**

| Property | Effect on spreading | Typical consideration |
| --- | --- | --- |
| Particle size distribution | Fine particles increase cohesion and agglomeration; coarse particles roughen the surface and reduce sinterability | Metal BJ powders are often finer than those for laser powder bed fusion, with median sizes in the range of a few to a few tens of micrometers |
| Layer thickness relative to particle size | If $t$ is too small relative to the coarse tail, streaking and drag lines occur | Layer thickness is commonly chosen as a multiple of the upper size fraction $D_{90}$ [Inference] |
| Morphology | Spherical particles flow and pack better | Satellites and irregular shapes hinder flow |
| Moisture and humidity | Capillary bridges increase cohesion | Control ambient humidity and powder storage |
| Cohesion (Hausner ratio, Bond number) | Predicts spreadability | Characterized by flow and density tests (for example ASTM B213, B527, B212 and rheometer methods) |

Roller and traverse speeds, vibration, and bed compaction are tuned jointly with powder characteristics. Excessive roller shear can drag printed layers, while insufficient compaction leaves low packing density.

---

### Binder Delivery: Printheads and Droplet Formation

#### Printhead technologies

- **Piezoelectric drop-on-demand:** A piezoceramic actuator generates a pressure pulse that ejects a droplet. It tolerates a broad range of fluids, including organic solvents and particle-laden binders, and is the most common choice for industrial binder jetting.
- **Thermal inkjet:** A heater forms a vapor bubble that ejects a drop. It generally requires water-based, volatile formulations and is limited in fluid choices.
- **Continuous inkjet:** Used less often in binder jetting.

Typical drop volumes are on the order of 1 to 80 picoliters, jetting frequencies on the order of 5 to 40 kHz, and native nozzle resolutions of 600 to 1200 dpi (nozzle pitches of about 42 µm and 21 µm respectively). Binder viscosities are typically a few to about 20 mPa·s, though head-specific limits apply.

#### Droplet geometry and dimensionless numbers

For a droplet of volume $V$ the equivalent spherical diameter is:

$$d = \left(\frac{6V}{\pi}\right)^{1/3}$$

Jettability is characterized with the following dimensionless groups, using fluid density $\rho$, dynamic viscosity $\mu$, surface tension $\gamma$, droplet velocity $u$ and droplet diameter $d$:

$$Re = \frac{\rho u d}{\mu},\qquad We = \frac{\rho u^2 d}{\gamma},\qquad Oh = \frac{\sqrt{We}}{Re} = \frac{\mu}{\sqrt{\rho\,\gamma\,d}},\qquad Z = \frac{1}{Oh}$$

Published inkjet studies commonly report stable single-drop formation for $1 < Z < 10$: too low a $Z$ (viscous) suppresses ejection, and too high a $Z$ (inviscid) produces satellite drops [Inference: the exact window depends on head geometry and waveform].

#### Printed resolution and drop placement

Drops are placed on a rectangular grid. The cross-scan pitch $\Delta x$ is set by the nozzle spacing (or the dpi and interlacing), and the along-scan pitch is set by the head speed $v_s$ and jetting frequency $f$:

$$\Delta y = \frac{v_s}{f}$$

For example, a 20 kHz head moving at 1 m/s places drops every 50 µm along the scan direction.

---

### Droplet-Powder Interaction

#### Impact

A droplet traveling at several meters per second hits a porous, loosely packed bed. The impact can create a small crater and eject particles ("splashing"), or the drop can be absorbed with little disturbance. Smaller drops, lower impact velocity, higher packing density and a binder wetting the powder well all reduce bed disturbance. Impact conditions can be assessed with the Weber and Reynolds numbers shown above.

#### Imbibition into the powder bed

After impact the liquid is drawn into the interparticle pores by capillary action. A simple Washburn-type estimate of penetration depth $l$ after time $t$ is:

$$l^2 = \frac{\gamma\,r_h\cos\theta}{2\mu}\,t,\qquad r_h = \frac{\varepsilon D}{6(1-\varepsilon)}$$

where $\theta$ is the contact angle, $\varepsilon = 1-\phi$ is the void fraction, $D$ is the particle diameter, and $r_h$ is a Kozeny-type hydraulic radius used as an effective capillary radius [Inference: this is a first-order estimate and ignores evaporation, polydispersity and volume limits]. Penetration is also bounded by the amount of liquid available, so depth is ultimately volume-limited.

#### Binder saturation

Binder saturation $S$ is the fraction of the pore volume in a voxel that is filled by binder. For a drop volume $V_d$ deposited on a cell of area $\Delta x\,\Delta y$ in a layer of thickness $t$ at packing fraction $\phi$:

$$S = \frac{V_d}{(1-\phi)\,\Delta x\,\Delta y\,t}$$

(Multiply $V_d$ by the number of drops per cell if more than one is deposited.) Saturation is a primary control variable:

- **Too low:** weak green parts, poor edge definition, delamination between layers, handling damage.
- **Too high:** binder bleeds beyond the intended boundary (dimensional growth, loss of fine features), pooling, powder bed wetting, and warpage or "curl" on drying.
- **Optimal range** depends on powder, binder and layer thickness; many systems operate somewhere between partial and near-full saturation [Inference].

#### Binder chemistry

| Binder family | Mechanism | Typical use |
| --- | --- | --- |
| Aqueous or solvent-based polymer solutions (for example PVA, acrylic, cellulosic polymers) | Solvent evaporates, leaving polymer bridges between particles | Metal and ceramic powders |
| Binder-in-powder systems | Dry polymer additive in the powder is dissolved or activated by a jetted liquid (often water-based) | Gypsum, some polymer and ceramic systems |
| Reactive resins with catalyst | Crosslinking after contact (for example furan resin with an acid catalyst) | Foundry sand molds and cores |
| Inorganic binders (for example silicate-based) | Chemical or thermal setting | Foundry sand, ceramics |
| Particle-loaded inks (research and specialty) | Nanoparticles deposited with the binder to aid sintering or tune the composition | Experimental and specialty applications [Inference] |

Binder design must balance jettability (viscosity, surface tension, particle size in the ink), wettability of the powder, green strength, thermal decomposition behavior (clean burnout without residue) and printhead compatibility (no clogging, no corrosion).

---

### Layer Drying and Inter-layer Bonding

After printing, a heat source (infrared lamp, heated platen or warm air) removes solvent so that the binder immobilizes the particles. Drying must be matched to the binder:

- **Insufficient drying:** the next powder layer sticks to wet binder, causing layer shifting and defects; excess liquid migrates and bleeds.
- **Excessive drying or temperature:** rapid skinning, curling of the layer, and thermal stress on the bed.

Inter-layer bonding occurs because jetted liquid penetrates slightly below the current layer into the previous one. Layer thickness, saturation and penetration depth together determine the strength of the interface.

After the final layer, many systems apply a longer **bulk cure** (heating the whole build box) to crosslink or harden the binder before the part is removed. Cure temperature and time depend on the binder (commonly an oven cycle at a few hundred degrees Celsius or less for polymer binders).

---

### Key Process Parameters

| Parameter | Influence | Typical considerations |
| --- | --- | --- |
| Layer thickness $t$ | Resolution, build time, penetration, powder size compatibility | Metals commonly about 30 to 100 µm; foundry sand about 0.1 to 0.5 mm [Inference: machine specific] |
| Powder bed packing $\phi$ | Green density, shrinkage | Controlled by powder, spreading and compaction |
| Drop volume $V_d$ | Feature size, saturation, bleeding | Smaller drops give finer resolution |
| Drop spacing $\Delta x$, $\Delta y$ | Saturation, coverage | Set by dpi and scan speed |
| Binder saturation $S$ | Green strength, accuracy | Calibrated per powder and binder |
| Roller speed and traverse speed | Bed density, defects | Tuned against powder flow |
| Dry time and temperature | Layer stability, curl, bleeding | Matched to binder solvent |
| Bulk cure temperature and time | Green strength | Match binder crosslinking requirement |
| Environment (humidity, temperature) | Powder cohesion, drying rate | Controlled build chamber conditions |
| Print orientation and position | Anisotropy, shrinkage, accuracy | Considered for both printing and sintering |

---

### Green Part Handling and Depowdering

The green part is fragile, with strength on the order of binder-limited bonds. Good practice includes:

1. Allow the full cure cycle before removing the build box.
2. Remove loose powder gently using brushes, low-pressure air and vacuum; avoid impact loads.
3. Provide escape paths in the design for trapped powder in internal channels.
4. Recover and sieve unbound powder. Unprinted powder has not been through a melt cycle, so oxidation and morphology change are generally lower than in melt-based powder bed processes, but humidity, binder contamination and agglomerates require control and sieving [Inference].
5. Move parts on a support board or setter to the furnace without tilting or vibration.

---

### Densification: Debinding, Sintering and Infiltration

#### Debinding

Thermal debinding removes the binder by controlled heating through its decomposition range (commonly a few hundred degrees Celsius) using slow ramps and holds to avoid blistering or cracking from outgassing. Atmosphere (hydrogen, argon, nitrogen or vacuum) and furnace gas flow must carry decomposition products away. Incomplete burnout leaves carbon or oxygen residue, which can degrade properties (for example, corrosion resistance in stainless steels, or embrittlement in other alloys).

#### Sintering

At high temperature, particles bond by diffusion driven by surface energy reduction, necks grow, pores close, and the part shrinks.

- **Solid-state sintering** operates below the solidus (for example, common stainless steel and nickel alloy cycles in the range of roughly 1250 to 1400 °C, depending on alloy and atmosphere).
- **Supersolidus liquid phase sintering** operates just above the solidus for pre-alloyed powders, promoting rapid densification but requiring tight temperature control to avoid slumping.
- **Sintering kinetics** depend strongly on particle size. Herring's scaling law predicts that the time to reach an equivalent degree of sintering scales with the particle size to a power between about 1 and 4, depending on the dominant mechanism (volume diffusion near 3, surface or grain boundary diffusion near 4).

Final relative densities for BJ metals commonly range from about 95% to above 99%, depending on powder, cycle and alloy. Hot isostatic pressing can close remaining internal porosity when needed [Inference: results vary by material and process].

#### Shrinkage and dimensional compensation

Assuming isotropic shrinkage and neglecting mass lost from the binder, the linear shrinkage depends on the green relative density $\rho_g$ and final relative density $\rho_s$:

$$\varepsilon_{\mathrm{lin}} = 1 - \left(\frac{\rho_g}{\rho_s}\right)^{1/3},\qquad s = \left(\frac{\rho_s}{\rho_g}\right)^{1/3}$$

The print is scaled up by the factor $s$ so the sintered part reaches nominal dimensions. In practice, shrinkage is anisotropic: gravity, friction against the setter, layer-stacking effects and density gradients commonly make shrinkage in the build direction differ from that in the plane, so direction-specific scale factors and empirical calibration are used. Sintering simulation (continuum viscoplastic models such as the Skorohod-Olevsky formulation) is used to predict slumping and distortion and to generate compensated geometries.

#### Sintering supports

Long unsupported spans, overhangs and thin sections sag or creep at sintering temperature. Mitigations include ceramic setters or supports, support geometries designed into the part (removed after sintering), orientation changes, and geometry modifications such as ribs.

#### Infiltration

A porous skeleton can be filled with a second material instead of sintering to full density. Examples are infiltrating a stainless steel skeleton with molten bronze at temperatures above the infiltrant melting point, impregnating gypsum or sand with epoxy or cyanoacrylate, and infiltrating porous SiC with liquid silicon. Infiltration yields near-full density quickly with low shrinkage but produces a composite whose properties differ from a monolithic alloy.

---

### Material Families

| Family | Binder and route | Notes |
| --- | --- | --- |
| Metals (for example stainless steels, tool steels, nickel alloys, copper) | Polymer binder; cure; debind; sinter; optional HIP | Properties are generally comparable to powder metallurgy or metal injection molding materials of similar density [Inference]; reactive alloys such as titanium are challenging because of oxygen and carbon pickup |
| Ceramics (alumina, zirconia, silicon carbide, etc.) | Binder printing; cure; debind; sinter or infiltrate | Fine powders cause spreading challenges; high sintering temperatures |
| Foundry sand (silica, chromite, ceramic sand) | Furan, phenolic or silicate binder; cure; use directly as molds or cores | Large layer thickness; no sintering; widely used in casting |
| Gypsum and full-color models | Water-based binder with colorants; infiltration | Visual models; limited strength |
| Polymers and others | Solvent or activator binders | Specialty applications |

Note that multi-jet fusion processes using fusing agents and infrared energy are classified as powder bed fusion, not binder jetting, even though they also use inkjet printheads.

---

### Worked Example

**Example**

Consider an illustrative stainless steel part printed with a 30 pL drop, binder viscosity 8 mPa·s, density 1000 kg/m³, surface tension 0.035 N/m, jet velocity 8 m/s, layer thickness 50 µm, bed packing 55%, powder median size 20 µm, void fraction 0.45, contact angle 40°, green density 52% and sintered density 98%. The part must be 50 mm tall after sintering and the build is 100 mm tall at 20 s per layer.

```python
import math

# Droplet and fluid
V = 30e-15                       # 30 pL in m^3
mu, rho, gamma = 0.008, 1000.0, 0.035
u = 8.0

d = (6 * V / math.pi) ** (1 / 3)
Oh = mu / math.sqrt(rho * gamma * d)
Z = 1 / Oh
We = rho * u**2 * d / gamma

# Saturation (one drop per 50 um x 50 um cell)
t, dx, dy, phi = 50e-6, 50e-6, 50e-6, 0.55
S = V / ((1 - phi) * dx * dy * t)

# Washburn estimate
D, eps, theta = 20e-6, 0.45, math.radians(40)
r_h = eps * D / (6 * (1 - eps))
K = gamma * r_h * math.cos(theta) / (2 * mu)
t_pen = t**2 / K                 # time to penetrate one layer

# Shrinkage
rho_g, rho_s = 0.52, 0.98
lin = 1 - (rho_g / rho_s) ** (1 / 3)
scale = 1 / (1 - lin)
print_height = 0.050 * scale

# Build time
layers = round(0.100 / t)
T_build_h = layers * 20 / 3600

print(f"drop diameter      = {d*1e6:.2f} um")
print(f"Oh, Z, We          = {Oh:.3f}, {Z:.2f}, {We:.1f}")
print(f"saturation S       = {S*100:.1f} %")
print(f"layer imbibition   = {t_pen*1e3:.2f} ms")
print(f"linear shrinkage   = {lin*100:.2f} %")
print(f"scale factor       = {scale:.4f}")
print(f"print height       = {print_height*1e3:.2f} mm")
print(f"layers, build time = {layers}, {T_build_h:.2f} h")
```

**Output**

```text
drop diameter      = 38.55 um
Oh, Z, We          = 0.218, 4.59, 70.5
saturation S       = 53.3 %
layer imbibition   = 0.55 ms
linear shrinkage   = 19.04 %
scale factor       = 1.2352
print height       = 61.76 mm
layers, build time = 2000, 11.11 h
```

**Interpretation**

- $Z \approx 4.6$ lies inside the commonly cited printable window of 1 to 10, so stable drop formation is plausible.
- With one 30 pL drop per 50 µm × 50 µm cell, saturation is about 53%. Halving the along-scan spacing to 25 µm would double it to about 107%, which implies over-saturation and bleeding risk.
- The Washburn estimate gives sub-millisecond imbibition through one layer, much shorter than the drying time. This indicates that the liquid spreading is fast compared with the layer cycle, and that saturation (volume), not penetration time, is the controlling variable [Inference].
- To obtain 50 mm after sintering, the part must be printed about 61.8 mm tall (isotropic assumption). Real parts need direction-specific correction.

---

### Common Defects and Troubleshooting

| Defect | Likely causes | Corrective directions |
| --- | --- | --- |
| Streaks or lines in the bed | Coarse particles, roller damage, powder contamination, agglomerates | Sieve powder, inspect roller, adjust layer thickness or speed |
| Layer shifting or delamination | Under-dried binder, low saturation, excessive roller shear | Adjust dry time, saturation, roller speed |
| Binder bleed, dimensional growth | Over-saturation, slow imbibition, wetting too high | Reduce drop volume or density; tune binder surface tension |
| Poor edge definition | Splashing, low packing, large drops | Smaller drops, lower impact energy, finer powder control |
| Missing or misdirected drops | Nozzle clogging, jetting instabilities | Maintenance and purge cycles, waveform tuning, filtration |
| Curl or warping of the layer | Excess drying, moisture gradients | Moderate dry temperature, control humidity |
| Green part cracking or breakage | Low green strength, handling | Increase saturation or cure, improve handling |
| Blistering or cracks during debinding | Fast binder removal, trapped gases | Slower ramp, adequate holds |
| Sagging or slumping during sintering | Unsupported geometry, overheating | Setters, supports, orientation, reduced peak temperature |
| Excess porosity after sintering | Low green density, coarse powder, insufficient temperature or time | Improve packing, finer powder, optimize sintering cycle, consider HIP |
| Carbon or oxygen contamination | Incomplete debinding, furnace atmosphere | Adjust debinding atmosphere and profile; verify chemistry |

---

### Design Considerations

- Include shrinkage compensation (and, where known, directional compensation) from the beginning of design.
- Provide powder escape holes for internal cavities and channels.
- Avoid large flat areas that are prone to warping; use ribs or gradual transitions.
- Keep wall thicknesses reasonably uniform to reduce differential shrinkage and cracking.
- Orient parts so critical dimensions and large flat features are managed by the sintering process (for example, consider sag direction and setter contact).
- Design support-like features for sintering where necessary.
- Account for furnace and build box size limits, since the sintering furnace often limits part size more than the printer.

---

### Comparison With Other Metal Processes

| Aspect | Binder jetting | Laser powder bed fusion | Metal injection molding |
| --- | --- | --- | --- |
| Print-stage heat | None (room temperature to mild drying) | Local melting | None (molding at moderate temperature) |
| Supports during printing | Not needed (loose powder) | Needed for overhangs and heat sinking | Not applicable |
| Post-processing | Cure, depowder, debind, sinter | Stress relief, plate removal, supports removal | Debind, sinter |
| Final density | Typically 95 to 99%+ | Typically near full density | Typically 96 to 99%+ |
| Shrinkage | Large (about 15 to 25% linear) | None (small distortion) | Large (similar magnitude) |
| Tooling | None | None | Required (mold) |
| Productivity | High for batch builds | Lower | High at volume |

---

### Standards and Reference Documents

Verify current editions before use.

- ISO/ASTM 52900: additive manufacturing terminology and process categories.
- ISO/ASTM 52907: technical requirements for metal powders for AM.
- ASTM F3049: guide to characterizing properties of metal powders for AM.
- ISO 13320 / ASTM B822: particle size distribution by laser diffraction.
- ASTM B213, B212, B527: flow rate, apparent density and tap density of metal powders.
- ASTM B962 and B311: density measurement of sintered or powder metallurgy materials.
- ASTM E8/E8M: tensile testing of metallic materials.
- MPIF Standard 35: material standards for powder metallurgy structural parts, often used as a property reference for sintered metals.

---

### Conclusion

Binder jetting separates shaping from consolidation. Droplet-by-droplet binder placement forms a fragile green part in a supportive powder bed at low temperature, and a downstream thermal cycle provides density and strength. Success depends on controlling the coupled chain of powder bed density, droplet formation and imbibition, binder saturation, layer drying, depowdering, debinding and sintering, with shrinkage compensation designed in from the start. Quantities such as the Ohnesorge number, binder saturation and green-to-sintered density ratio provide first-order tools for setting up and troubleshooting the process, but they require confirmation by experiment on the specific machine, binder and powder.

---

### Related Topics

**Related Topics**

- Binder chemistry and ink formulation for jettable binders
- Printhead technology, waveform tuning and maintenance
- Powder characterization and spreadability for fine metal powders
- Debinding mechanisms and furnace atmosphere control
- Sintering theory, shrinkage anisotropy and distortion simulation
- Infiltration methods for metals, ceramics and sand
- Binder jetting of foundry sand for molds and cores
- Binder jetting of ceramics and cemented carbides
- Process-property relationships and qualification of sintered binder jetted parts
- Design for binder jetting and sintering supports