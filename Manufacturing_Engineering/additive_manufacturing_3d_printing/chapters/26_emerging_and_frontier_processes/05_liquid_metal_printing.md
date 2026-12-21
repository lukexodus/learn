## Liquid Metal Printing


### Overview

**Liquid metal printing** is an umbrella term for additive processes that deposit metal while it is in the liquid state. The metal is not first made into powder or wire and then fused layer by layer. Three process families are commonly grouped under this name:

| Family | Metal state during deposition | Typical metals | Typical scale |
| --- | --- | --- | --- |
| Molten-metal deposition into a granular bed (Liquid Metal Printing, LMP) | Fully molten, gravity-fed | Aluminum (including recycled stock) | Furniture-sized parts |
| Drop-on-demand liquid metal jetting (e.g., magnetohydrodynamic jetting) | Molten, ejected as discrete droplets | Aluminum alloys, other low-melting metals | Small to medium parts |
| Room-temperature liquid metal direct writing | Liquid at ambient temperature | Gallium-based alloys (EGaIn, Galinstan) | Microscale traces and soft electronics |

The rest of this reference focuses on LMP, because it is the most recent and least conventional of the three. Jetting and gallium-based printing are covered in later sections.

**Key Points**

- LMP was developed at MIT's Self-Assembly Lab. It deposits molten aluminum along a predefined path into a bed of tiny glass beads. [mit](https://oge.mit.edu/oge_news/researchers-demonstrate-rapid-3d-printing-with-liquid-metal)
- It builds on the lab's earlier rapid liquid printing work with rubber. The machine melts aluminum, holds it molten, and deposits it through a nozzle at high speed. [mit](https://oge.mit.edu/oge_news/researchers-demonstrate-rapid-3d-printing-with-liquid-metal)
- Unlike powder-bed fusion, no energy source scans a powder bed. The metal arrives already liquid, so its volumetric deposition rate is limited by fluid flow and heat extraction rather than by laser or arc power.

### Process Principle

LMP treats the print bed as a fluid-like support medium. The nozzle tip is immersed in the bed and moves along a toolpath while molten metal flows out. The surrounding granular material supports the liquid metal until it solidifies, so no overhang supports are needed.

- The aluminum is held at high temperature in a graphite crucible. It is gravity-fed through a ceramic nozzle into the print bed along a preset path. [mit](https://oge.mit.edu/oge_news/researchers-demonstrate-rapid-3d-printing-with-liquid-metal)
- Because the metal is injected directly into a granular medium, no supports have to be printed to hold the structure while it forms. [mit](https://oge.mit.edu/oge_news/researchers-demonstrate-rapid-3d-printing-with-liquid-metal)
- After testing graphite powders and salt, the researchers chose 100-micron glass beads. The beads tolerate the temperature of molten aluminum and act as a neutral suspension that lets the metal cool quickly. [mit](https://oge.mit.edu/oge_news/researchers-demonstrate-rapid-3d-printing-with-liquid-metal)
- Large parts can be printed in seconds, and the aluminum then cools over several minutes. [mit](https://oge.mit.edu/oge_news/researchers-demonstrate-rapid-3d-printing-with-liquid-metal)

### Process Schematic

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="sans-serif" font-size="13">
<title>Liquid Metal Printing Process Schematic (svg_diagram)</title>
<rect width="640" height="380" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Liquid Metal Printing Process Schematic (svg_diagram)</text>

<rect x="230" y="40" width="140" height="90" rx="6" fill="#e8e8e8" stroke="#444" stroke-width="2" />
<rect x="242" y="68" width="116" height="56" fill="#f5a45d" />
<text x="300" y="58" text-anchor="middle" fill="#222">Graphite crucible</text>
<text x="300" y="100" text-anchor="middle" fill="#222">Molten Al (about 700-800 C)</text>

<polygon points="288,130 312,130 306,205 294,205" fill="#b0a090" stroke="#444" stroke-width="2" />
<text x="330" y="165" fill="#222">Ceramic nozzle</text>
<text x="330" y="182" fill="#222">(gravity feed)</text>

<rect x="80" y="180" width="480" height="170" fill="#dfeaf2" stroke="#444" stroke-width="2" />
<g fill="#9bb7cc">
<circle cx="110" cy="210" r="3" /><circle cx="150" cy="240" r="3" /><circle cx="190" cy="215" r="3" />
<circle cx="420" cy="225" r="3" /><circle cx="470" cy="260" r="3" /><circle cx="520" cy="215" r="3" />
<circle cx="140" cy="300" r="3" /><circle cx="200" cy="330" r="3" /><circle cx="460" cy="320" r="3" />
<circle cx="520" cy="300" r="3" /><circle cx="380" cy="335" r="3" /><circle cx="260" cy="320" r="3" />
</g>
<text x="565" y="340" text-anchor="end" fill="#222">Glass-bead bed (about 100 micron beads)</text>

<path d="M 300 205 C 250 240, 180 235, 160 280 S 200 320, 260 300" fill="none" stroke="#c9d1d6" stroke-width="12" stroke-linecap="round" />
<path d="M 300 205 C 250 240, 180 235, 160 280 S 200 320, 260 300" fill="none" stroke="#7a8791" stroke-width="8" stroke-linecap="round" />
<text x="110" y="270" fill="#222">Solidifying</text>
<text x="110" y="286" fill="#222">aluminum path</text>

<path d="M 440 120 L 500 120" stroke="#c0392b" stroke-width="3" marker-end="url(#arr)" />
<text x="470" y="108" text-anchor="middle" fill="#c0392b">Robot-driven toolpath</text>
</svg>

```mermaid
flowchart TD
    A["CAD / toolpath design"] --> B["Melt and hold aluminum in crucible"]
    B --> C["Fill and level glass-bead print bed"]
    C --> D["Immerse nozzle in bed"]
    D --> E["Gravity-fed deposition along toolpath"]
    E --> F["Solidification in bead bed (minutes)"]
    F --> G["Excavate part and remove beads"]
    G --> H["Post-processing: trimming, machining, finishing"]
    H --> I["Finished part"]
```

### System Architecture

| Subsystem | Function | Notes |
| --- | --- | --- |
| Furnace and crucible | Melts and holds metal above its melting point | Graphite is used for the crucible in the MIT work |
| Nozzle | Meters the flow and shapes the deposited trace | Ceramic; its size and shape strongly affect geometry |
| Motion system | Moves the nozzle through the bed along the toolpath | Typically a multi-axis robot or gantry; configuration may vary between builds |
| Print bed | Supports the liquid metal and extracts heat | Fine, thermally stable beads such as glass |
| Control and toolpath software | Generates paths and coordinates flow and motion | Flow control is a known area for improvement |

- The molten volume in the crucible, the depth of the print bed, and the nozzle's size and shape have the largest influence on the final geometry. [mit](https://oge.mit.edu/oge_news/researchers-demonstrate-rapid-3d-printing-with-liquid-metal)
- The nozzle is pushed into the glass bead bed during printing, so the operator cannot watch the deposition. This favors calibrated open-loop strategies or indirect sensing. [3dprintingindustry](https://3dprintingindustry.com/news/mits-new-liquid-metal-printing-process-enables-rapid-large-scale-metal-3d-printing-227870/)

### Governing Physics

**Gravity-fed flow through the nozzle.** Treating the nozzle as an orifice under a hydrostatic head $h$, the exit velocity (Torricelli's law, with a discharge coefficient) is:

$$v = C_d\sqrt{2gh}$$

The volumetric flow rate is:

$$Q = C_d\,A_n\sqrt{2gh}$$

where $A_n$ is the nozzle cross-sectional area and $C_d$ is the discharge coefficient (typically 0.6 to 0.9 for sharp-edged to well-rounded orifices). As the crucible drains, $h$ falls and $Q$ decays, so flow is not constant unless it is actively compensated. The model ignores back-pressure from the granular bed and nozzle immersion effects, so real behavior may differ.

**Trace cross-section.** For an idealized steady deposit at nozzle travel speed $v_p$:

$$A_{trace} \approx \frac{Q}{v_p}$$

The actual trace shape also depends on how the beads displace and flow around the metal. Treat this relation as a first-order estimate.

**Flow regime.** Molten aluminum has a viscosity close to water, so the nozzle flow is typically turbulent:

$$Re = \frac{\rho v D}{\mu}$$

**Solidification time.** Chvorinov's rule gives an estimate for the solidification time of a section with volume $V$ and cooling surface area $A$:

$$t_s = B\left(\frac{V}{A}\right)^n$$

where $n \approx 2$ and $B$ depends on the metal and on the thermal properties of the surrounding medium. A low-conductivity granular bed lengthens cooling compared with a metal chill. [Inference] This is consistent with the several-minute cooling reported for LMP.

**Energy to melt.** The theoretical minimum energy per unit mass to heat and melt metal is:

$$E = m\left[c_{p,s}(T_m - T_0) + L_f + c_{p,l}(T_{pour} - T_m)\right]$$

### Worked Example

**Example**

Estimate the flow and energy numbers for a small LMP setup. All property values are approximate textbook figures for aluminum.

Assumptions:

- Head $h = 0.2\ \text{m}$, nozzle diameter $d = 6\ \text{mm}$, $C_d = 0.6$
- $\rho_{liquid} \approx 2375\ \text{kg/m}^3$, $\mu \approx 1.3\ \text{mPa·s}$
- $c_{p,s} \approx 0.9\ \text{kJ/(kg·K)}$, $c_{p,l} \approx 1.18\ \text{kJ/(kg·K)}$, $L_f \approx 397\ \text{kJ/kg}$
- $T_0 = 25\ \text{C}$, $T_m = 660\ \text{C}$, $T_{pour} = 750\ \text{C}$
- Travel speed $v_p = 0.1\ \text{m/s}$

```python
import math

g = 9.81
h = 0.2          # m
d = 0.006        # m
Cd = 0.6
rho = 2375.0     # kg/m^3 (liquid Al, approx.)
mu = 1.3e-3      # Pa*s (approx.)
vp = 0.1         # m/s

A = math.pi * d**2 / 4
v = Cd_v = math.sqrt(2 * g * h)          # ideal exit velocity
Q = Cd * A * v                            # m^3/s
mdot = rho * Q                            # kg/s
A_trace = Q / vp                          # m^2
d_eq = math.sqrt(4 * A_trace / math.pi)   # equivalent diameter
Re = rho * v * d / mu

# Energy per kg
cps, cpl, Lf = 0.9, 1.18, 397.0          # kJ/kg.K, kJ/kg.K, kJ/kg
E_kJ = cps * (660 - 25) + Lf + cpl * (750 - 660)
E_kWh = E_kJ / 3600

print(f"Ideal exit velocity: {v:.2f} m/s")
print(f"Flow rate: {Q*1e6:.1f} cm^3/s ({mdot*1000:.0f} g/s)")
print(f"Idealized trace area: {A_trace*1e6:.0f} mm^2 (equiv. dia {d_eq*1000:.1f} mm)")
print(f"Reynolds number: {Re:,.0f}")
print(f"Theoretical melt energy: {E_kJ:.0f} kJ/kg ({E_kWh:.2f} kWh/kg)")
```

**Output**

```text
Ideal exit velocity: 1.98 m/s
Flow rate: 33.6 cm^3/s (80 g/s)
Idealized trace area: 336 mm^2 (equiv. dia 20.7 mm)
Reynolds number: 21,677
Theoretical melt energy: 1075 kJ/kg (0.30 kWh/kg)
```

**Interpretation:** A modest nozzle can deliver tens of grams of metal per second, which is far higher than typical laser powder-bed deposition rates. The 0.30 kWh/kg figure is a thermodynamic floor. Real furnaces lose additional energy through holding losses and inefficiency, and the number excludes bed handling and post-processing.

### Process Parameters and Their Effects

| Parameter | Effect on the part | Failure mode when mis-set |
| --- | --- | --- |
| Crucible melt volume / head height | Sets flow rate and how it decays | Starved or surging flow, discontinuous traces |
| Nozzle diameter and shape | Sets trace thickness and surface character | Clogging (too small), blobby or poorly defined geometry (too large) |
| Bed depth | Sets hydrostatic pressure from the bed and the build height | Metal breaching the bed surface, or distortion at shallow depth |
| Pour temperature | Controls fluidity and oxide behavior | Cold shuts if too low, excess oxidation and nozzle erosion if too high |
| Travel speed | Sets trace cross-section ($A \approx Q/v_p$) | Thin, broken traces or over-thick, merged traces |
| Bed material and grain size | Governs support, heat extraction, and surface texture | Poor heat extraction, metal infiltration between grains, bed collapse |
| Bed moisture | Safety-critical | Violent steam generation on contact with molten metal |

### Post-Processing and Part Quality

- Parts are excavated from the bead bed and cleaned of adhering beads.
- The MIT team combined LMP with post-processing methods to fabricate full-scale tables and chairs. [3dprintingindustry](https://3dprintingindustry.com/news/mits-new-liquid-metal-printing-process-enables-rapid-large-scale-metal-3d-printing-227870/)
- [Inference] As-printed surface finish and dimensional accuracy are likely coarser than powder-bed fusion, because trace geometry is shaped by fluid flow and granular displacement rather than a fixed layer height. Machining or finishing is likely needed for functional surfaces.
- Mechanical properties of printed aluminum depend on alloy, cooling rate, porosity, and oxide inclusions, and may vary by setup. Treat any property claim as needing qualification testing.

### Sustainability and Economics

- The MIT team suggests LMP suits rapid prototyping and production using recycled or scrap metal. [3dprintingindustry](https://3dprintingindustry.com/news/mits-new-liquid-metal-printing-process-enables-rapid-large-scale-metal-3d-printing-227870/)
- [Inference] Starting from melted ingot or scrap rather than atomized powder or drawn wire could reduce feedstock cost and embodied energy. This depends on feedstock purity requirements and has not been established across industrial settings.
- Because the metal stays molten throughout, the process avoids the repeated melt-solidify cycles of layer-by-layer fusion.

### Related Liquid Metal Processes

#### Magnetohydrodynamic (MHD) Liquid Metal Jetting

Drop-on-demand jetting melts wire feedstock in a heated chamber. A pulsed magnetic field drives a current through the molten metal, and the resulting Lorentz force expels a single droplet through a fine orifice. Droplets land on a heated substrate and fuse with previous droplets.

- Droplet size is on the order of the orifice diameter, typically tens to hundreds of microns (version-dependent).
- Inert gas shielding is generally used to limit oxidation.
- It offers finer features than LMP, but at much lower volumetric deposition rates.

For continuous-jet variants, the Rayleigh-Plateau instability governs droplet formation. The optimal disturbance wavelength and the resulting droplet diameter are approximately:

$$\lambda \approx 4.51\,d_j, \qquad d_d \approx 1.89\,d_j$$

where $d_j$ is the jet diameter.

#### Room-Temperature Liquid Metal Direct Writing

Gallium-based alloys such as EGaIn (gallium-indium eutectic, melting point near 15 C) and Galinstan (gallium-indium-tin, melting well below room temperature) are liquid at ambient conditions.

- A thin, self-forming gallium oxide skin (nanometer scale) gives the liquid a yield stress, so filaments hold their shape after extrusion or writing.
- Typical uses are stretchable interconnects, soft robotics, and flexible antennas, where the metal stays liquid and conductive under strain.
- **Hazard:** gallium aggressively embrittles aluminum and some other metals through liquid metal embrittlement. Keep it away from aluminum tooling and parts.

### Comparison with Other Metal AM Processes

| Attribute | LMP (bed deposition) | Liquid metal jetting | Laser powder-bed fusion | Wire-arc DED |
| --- | --- | --- | --- | --- |
| Feedstock | Molten ingot or scrap | Wire, melted in situ | Atomized powder | Wire |
| Supports | Provided by the bed | Usually needed for overhangs | Needed for overhangs and thermal control | Often needed |
| Deposition rate | Very high | Low | Low to moderate | High |
| Feature resolution | Coarse | Fine (tens to hundreds of microns, [Inference]) | Fine | Coarse |
| Natural scale | Large | Small to medium | Small to medium | Large |
| Process maturity | Research-stage | Commercial for niche uses | Mature | Mature |

### Limitations and Open Challenges

- **Flow control:** The researchers want better control over the flow of molten material. Start-stop control of a gravity-fed stream is the central difficulty. [3dprintingindustry](https://3dprintingindustry.com/news/mits-new-liquid-metal-printing-process-enables-rapid-large-scale-metal-3d-printing-227870/)
- **Oxide and clogging:** Aluminum forms a stable oxide skin that can foul nozzles and entrain inclusions.
- **Nozzle durability:** Molten aluminum attacks most materials, so nozzle and crucible material selection constrains operating life.
- **Lack of visibility:** With the nozzle embedded in the bed, direct optical monitoring is impractical, so process sensing is limited.
- **Accuracy and surface finish:** [Inference] Likely inferior to laser-based methods; this suits large, lower-precision parts.
- **Material range:** The process is currently optimized around aluminum.

### Safety Considerations

- Molten aluminum contacting water or moisture can cause violent steam explosions. Keep beads, tooling, and feedstock dry and preheated.
- Use heat-resistant PPE, face shields, and secondary containment for spills.
- Provide ventilation for fumes and fine particulates, and follow local hot-work and foundry safety standards.
- Handle gallium alloys with gloves. Keep them off aluminum and avoid ingestion or release.

**Conclusion**

Liquid metal printing replaces powder or wire fusion with controlled deposition of liquid metal into a supportive granular medium. In the MIT implementation, that combination removes the need for printed supports and gives high deposition rates for large aluminum parts. The trade-offs are coarse resolution, limited flow control, and research-stage maturity. Related jetting and gallium-based methods use the same liquid-state principle at much smaller scales and with very different physics.

**Related Topics**

- Rapid Liquid Printing (support-gel printing with elastomers)
- Wire-Arc Additive Manufacturing (WAAM)
- Directed Energy Deposition (DED)
- Metal Binder Jetting
- Laser Powder-Bed Fusion (L-PBF)
- Granular Media Support Strategies
- Molten Metal Flow Control and Nozzle Materials
- Aluminum Casting Metallurgy and Defect Formation
- Printed Electronics with Gallium-Based Alloys
- Process Monitoring and Closed-Loop Control for Metal AM