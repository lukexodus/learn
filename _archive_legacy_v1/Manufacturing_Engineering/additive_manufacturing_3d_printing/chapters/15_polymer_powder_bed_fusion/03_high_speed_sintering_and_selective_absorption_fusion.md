## High Speed Sintering and Selective Absorption Fusion


### Prerequisites

Each prerequisite below is a concept this reference builds on.

- **Powder bed fusion (PBF):** A thin layer of powder is spread over a build area, a heat source fuses the cross-section of the part into that layer, and the platform lowers so the next layer can be spread. Unfused powder stays in place and supports the part.
- **Selective laser sintering (SLS):** A polymer PBF process in which a scanned CO₂ laser (wavelength 10.6 µm) heats powder held just below its melting point. The laser supplies all of the fusing energy, point by point along scan vectors.
- **Semi-crystalline thermoplastic and the sintering window:** A semi-crystalline polymer such as polyamide 12 (PA12) or polyamide 11 (PA11) melts over a narrow range and re-crystallizes on cooling. The powder bed must be held between the onset of crystallization on cooling ($T_{c,onset}$) and the onset of melting on heating ($T_{m,onset}$). The width of that band is the sintering window:

$$\Delta T_{sw} = T_{m,onset} - T_{c,onset}$$

- **Radiative heating and absorptivity:** A surface exposed to incident radiant flux $q_{inc}$ absorbs $q_{abs} = \alpha\,q_{inc}$, where $\alpha$ is the absorptivity (between 0 and 1) at the wavelengths involved. Dark, carbon-containing materials absorb broadly across the near-infrared (near-IR), and white or light polymer powders absorb comparatively little there.
- **Thermal radiation from a lamp:** A hot filament emits a broad spectrum whose peak wavelength follows Wien's displacement law:

$$\lambda_{max} = \frac{b}{T}, \qquad b \approx 2898\ \mu\text{m·K}$$

- **Inkjet deposition:** Printheads eject picoliter droplets from many nozzles onto a surface. Thermal heads vaporize a little liquid to push out each droplet, and piezoelectric heads use a voltage-driven actuator. Resolution is quoted in dots per inch (dpi).
- **Terms used below:**
  - *Radiation-absorbing material (RAM):* an ink containing an infrared absorber, printed onto powder to raise its absorptivity.
  - *Absorption contrast:* the ratio of energy absorbed by printed powder to energy absorbed by bare powder under the same lamp pass.
  - *Powder cake:* the block of fused parts and surrounding unfused powder at the end of a build.
  - *Refresh ratio:* the fraction of fresh powder in the blend of fresh and previously used powder.

We need these first because High Speed Sintering (HSS) and Selective Absorption Fusion (SAF) answer one question: instead of steering a laser through every part cross-section, can a printhead write an absorbing pattern across the whole layer, so that a single lamp sweep melts exactly the printed regions and nothing else?

### Overview

**High Speed Sintering (HSS)** and **Selective Absorption Fusion (SAF)** are inkjet-based, area-wise polymer powder bed fusion processes. In both:

1. A recoater spreads a thin powder layer.
2. A printhead carriage deposits an infrared-absorbing fluid in the part cross-section.
3. An infrared lamp passes over the whole layer.
4. The printed powder absorbs far more energy than the bare powder, melts and fuses, and the bare powder stays loose.

| Aspect | HSS | SAF |
| --- | --- | --- |
| **Origin** | Loughborough University research (Hopkinson and colleagues), early 2000s | Stratasys, built on a high-absorption sintering approach. [Unverified] Printhead technology is commonly attributed to a partnership with Xaar |
| **Absorbing fluid** | Radiation-absorbing material (RAM) ink | Absorbing fluid, often described as a high-absorption fluid |
| **Energy source** | Infrared lamp sweeping the layer | Infrared heating system sweeping the layer |
| **Typical materials** | PA12, thermoplastic polyurethane (TPU) | PA11 as the flagship, with other polyamides and further grades reported. [Unverified] Material lists change over time |
| **Positioning** | Research origin, with early commercial development by voxeljet. [Unverified] | Production-oriented, with emphasis on repeatability and powder reuse |

[Unverified] Ownership, product names and the status of commercial systems in this field change over time. Check current vendor documentation for machine models, materials and specifications.

### Historical and Conceptual Lineage

```mermaid
flowchart TD
    A[Laser SLS: point-by-point melting] --> B[Question: can heating be applied to the whole layer at once?]
    B --> C[Print an absorber to make selectivity]
    C --> D[HSS: RAM ink plus IR lamp]
    C --> E[Multi Jet Fusion: fusing plus detailing agents]
    C --> F[SAF: absorbing fluid plus IR heating, production focus]
    D --> G[Elastomer processing such as TPU by lamp heating]
    F --> H[Reusable powder strategy and repeatability]
```

- **HSS** demonstrated that a lamp and a printed absorber can replace a laser. It also made a case for elastomeric powders, because lamp-based heating gave a way to process materials that are hard to handle with a scanned laser. [Unverified]
- **SAF** carried the concept into a production-oriented machine architecture, with emphasis on process repeatability and powder reuse. [Unverified]
- **Multi Jet Fusion (MJF)** is a related process that adds a second, cooling-type detailing agent to sharpen edges. SAF and HSS rely mainly on an absorbing fluid and on thermal management.

### Core Physics: Absorption Contrast

#### Why Printed Powder Melts and Bare Powder Does Not

Selectivity comes from a difference in absorbed energy, not from a difference in delivered energy. Under a lamp pass, every point in the layer receives the same incident energy per unit area:

$$H_{inc} = q_{lamp}\,\frac{w_{lamp}}{v_c}$$

where $q_{lamp}$ is the irradiance at the powder surface, $w_{lamp}$ is the width of the illuminated strip along the carriage travel direction and $v_c$ is the carriage speed. The ratio $w_{lamp}/v_c$ is the exposure time at each point.

What differs is the absorbed fraction. Printed powder carries the absorber and has a high $\alpha_{p}$, and bare powder has a low $\alpha_{b}$:

$$H_{abs,p} = \alpha_p H_{inc}, \qquad H_{abs,b} = \alpha_b H_{inc}, \qquad C_{abs} = \frac{\alpha_p}{\alpha_b}$$

**Worked example (illustrative values only).** Take $q_{lamp} = 8\ \text{W/cm}^2$ at the powder surface, $w_{lamp} = 2$ cm and $v_c = 20$ cm/s:

$$t_{exp} = \frac{2}{20} = 0.1\ \text{s}, \qquad H_{inc} = 8 \times 0.1 = 0.8\ \text{J/cm}^2$$

With $\alpha_p = 0.8$ for printed powder and $\alpha_b = 0.1$ for bare powder:

$$H_{abs,p} = 0.64\ \text{J/cm}^2, \qquad H_{abs,b} = 0.08\ \text{J/cm}^2, \qquad C_{abs} = 8$$

#### Energy Needed to Melt a Layer

For a powder layer of thickness $t_L$, bulk density $\rho_b$, specific heat $c_p$ and effective heat of fusion $\Delta H_f$, the energy per unit area to heat the layer from surface temperature $T_s$ to melting onset $T_{m}$ and melt it is approximately:

$$H_{melt} \approx \rho_b\,t_L\left[c_p\,(T_m - T_s) + \Delta H_f\right]$$

**Worked example (assumed values).** $\rho_b = 0.45\ \text{g/cm}^3$, $t_L = 0.01$ cm (100 µm), $c_p = 2\ \text{J/(g·K)}$, $\Delta H_f = 90\ \text{J/g}$ (effective), $T_m = 176\,°\text{C}$ and $T_s = 160\,°\text{C}$:

$$\rho_b t_L = 0.0045\ \text{g/cm}^2$$



$$H_{melt} \approx 0.0045 \times [2 \times 16 + 90] = 0.0045 \times 122 \approx 0.55\ \text{J/cm}^2$$

Compare against the absorbed energies:

| Region | Absorbed energy | Versus 0.55 J/cm² needed | Outcome |
| --- | --- | --- | --- |
| Printed powder | 0.64 J/cm² | Exceeds it | Melts, with a small margin for superheat |
| Bare powder | 0.08 J/cm² | Far below | Does not melt |

For bare powder, the temperature rise (ignoring losses) is:

$$\Delta T_b \approx \frac{H_{abs,b}}{\rho_b\,t_L\,c_p} = \frac{0.08}{0.0045 \times 2} \approx 8.9\ \text{K}$$

so it reaches about $160 + 8.9 \approx 169\,°\text{C}$, still below the 176 °C melting onset.

[Inference] This idealized estimate ignores conduction into lower layers, convective cooling, reflection and fluid evaporation, so real machines need more lamp energy than the figures here, and the margin between printed and bare powder is narrower than the contrast ratio suggests. The example shows the design principle: the bed sits close enough to the melting onset that the absorbed-energy gap, and not the absolute power, decides which regions cross the melting point.

#### Why a Lamp Needs an Absorber

A tungsten-halogen-type lamp runs at a filament temperature of roughly 2500–3000 K. At $T = 2800$ K:

$$\lambda_{max} = \frac{2898}{2800} \approx 1.04\ \mu\text{m}$$

Most of the lamp's output therefore lies in the near-IR, around 1 µm, with a tail into the visible and longer wavelengths. [Unverified] Unfilled polyamide powder is generally reported to absorb weakly and scatter strongly in this range, while carbon-black-type pigments absorb broadly across it. This is the physical reason a printed carbon-based absorber produces a large absorption contrast with a lamp, whereas a CO₂ laser at 10.6 µm is absorbed directly by the polymer's own chemical bonds and needs no additive.

### Process Cycle

```mermaid
flowchart TD
    A[Dose and spread a thin powder layer] --> B[Pre-heat surface close to the melting onset]
    B --> C[Printhead carriage prints absorbing fluid in the cross-section]
    C --> D[Lamp carriage sweeps the whole layer]
    D --> E[Printed powder absorbs energy and melts]
    E --> F{More layers?}
    F -- Yes --> G[Lower build platform by one layer]
    G --> A
    F -- No --> H[Controlled cool-down inside the powder cake]
    H --> I[Unpack, depowder and recover powder]
    I --> J[Surface finishing, dyeing and inspection]
```

1. **Dose and recoat.** Fresh and recycled powder is metered and spread by a roller or blade.
2. **Pre-heat.** Radiant heaters raise the surface of the new layer to a target just below the melting onset. The bed and chamber are held inside the sintering window.
3. **Print.** The printhead carriage deposits absorbing fluid where the part cross-section lies.
4. **Fuse.** The lamp sweeps the layer. The printed region melts and coalesces, and bare powder stays below its melting onset.
5. **Lower and repeat.** The platform drops by one layer thickness.
6. **Cool.** The whole powder cake cools slowly, often for many hours, to control warp and crystallization.
7. **Unpack and clean.** Parts are separated, depowdered and finished, and loose powder is recycled.

### Machine Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 330" role="img">
<title>HSS and SAF Machine Schematic (svg_diagram)</title>
<text x="370" y="20" font-size="14" text-anchor="middle" fill="currentColor">HSS and SAF Machine Schematic (svg_diagram)</text>
<rect x="60" y="40" width="620" height="12" rx="3" fill="#888888" fill-opacity="0.35" stroke="#555555" stroke-width="2" />
<text x="370" y="36" font-size="10" text-anchor="middle" fill="currentColor">Gantry rail</text>
<rect x="230" y="60" width="90" height="34" rx="4" fill="#4a90d9" fill-opacity="0.35" stroke="#2a5c99" stroke-width="2" />
<text x="275" y="80" font-size="11" text-anchor="middle" fill="currentColor">Printheads</text>
<rect x="340" y="60" width="90" height="34" rx="4" fill="#e8892b" fill-opacity="0.45" stroke="#b3541e" stroke-width="2" />
<text x="385" y="80" font-size="11" text-anchor="middle" fill="currentColor">IR lamp</text>
<line x1="230" y1="52" x2="230" y2="60" stroke="#555555" stroke-width="2" />
<line x1="430" y1="52" x2="430" y2="60" stroke="#555555" stroke-width="2" />
<line x1="275" y1="94" x2="275" y2="150" stroke="#2a5c99" stroke-width="2" stroke-dasharray="4 3" />
<line x1="385" y1="94" x2="385" y2="150" stroke="#e8892b" stroke-width="2" stroke-dasharray="4 3" />
<text x="285" y="124" font-size="10" fill="currentColor">fluid droplets</text>
<text x="395" y="124" font-size="10" fill="currentColor">radiation</text>
<rect x="200" y="106" width="260" height="8" rx="2" fill="#e8892b" fill-opacity="0.25" stroke="#b3541e" stroke-width="1" />
<text x="470" y="113" font-size="10" fill="currentColor">Surface heaters</text>
<rect x="60" y="150" width="110" height="130" fill="#cfe8fa" fill-opacity="0.6" stroke="#2a5c99" stroke-width="2" />
<text x="115" y="220" font-size="11" text-anchor="middle" fill="currentColor">Powder feed</text>
<rect x="200" y="150" width="400" height="130" fill="#cfe8fa" fill-opacity="0.6" stroke="#2a5c99" stroke-width="2" />
<rect x="260" y="150" width="120" height="14" fill="#555555" fill-opacity="0.75" stroke="#222222" stroke-width="1" />
<text x="320" y="146" font-size="10" text-anchor="middle" fill="currentColor">printed region</text>
<rect x="440" y="190" width="70" height="60" fill="#555555" fill-opacity="0.75" stroke="#222222" stroke-width="2" />
<rect x="270" y="215" width="60" height="45" fill="#555555" fill-opacity="0.75" stroke="#222222" stroke-width="2" />
<text x="400" y="272" font-size="11" text-anchor="middle" fill="currentColor">Build bed (powder cake)</text>
<rect x="170" y="140" width="26" height="12" rx="3" fill="#888888" stroke="#555555" stroke-width="2" />
<text x="183" y="134" font-size="10" text-anchor="middle" fill="currentColor">Recoater</text>
<rect x="200" y="280" width="400" height="10" fill="#888888" fill-opacity="0.4" stroke="#555555" stroke-width="2" />
<text x="400" y="306" font-size="10" text-anchor="middle" fill="currentColor">Platform lowers one layer per cycle</text>
<text x="640" y="200" font-size="10" fill="currentColor">Heated walls</text>
</svg>

| Subsystem | Function | Notes |
| --- | --- | --- |
| **Printhead carriage** | Deposits absorbing fluid | Page-wide or multi-swath arrays. Nozzle count and swath width set the number of passes per layer |
| **Fluid supply** | Stores and delivers fluid to the heads | Absorber particles must stay dispersed, so circulation or agitation is typical. [Unverified] Details depend on the vendor |
| **Lamp or IR source** | Heats the whole layer | Carried on a carriage or fixed above the bed. Lamp output is measured and controlled |
| **Recoater** | Spreads powder | Roller or blade, sometimes with vibration |
| **Surface heaters** | Hold layer surface near melting onset | Radiant heaters, often with zone control |
| **Heated bed and chamber** | Hold bulk temperature inside the sintering window | Wall heaters and heated feed material reduce thermal gradients |
| **Temperature sensing** | Maps surface temperature | Infrared cameras or pyrometers, used for closed-loop control and monitoring |
| **Build unit** | Holds the powder cake | [Unverified] Some systems use a removable build unit so cooling and unpacking happen outside the printer |
| **Powder handling** | Recovers, sieves and blends powder | Often automated, supporting a fixed refresh strategy |

### High Speed Sintering (HSS) in Detail

#### Principle

HSS prints a radiation-absorbing ink in the cross-section of each layer and then sweeps an infrared lamp across the layer. The part forms where the ink absorbs the radiation, and the process is independent of the fused area because the lamp covers the whole layer in one pass.

#### Radiation-Absorbing Material (RAM) Ink

- **Absorber:** Carbon black or a similar broad near-IR absorber is a standard choice, so parts are black or dark gray. [Unverified] Other absorbers have been explored in research.
- **Carrier:** A liquid vehicle disperses the absorber and allows jetting. The carrier evaporates or is thermally driven off during heating.
- **Jetting requirements:** The ink must be stable against settling and nozzle clogging, with controlled viscosity and surface tension.

#### Materials

| Material | Notes |
| --- | --- |
| **PA12** | A standard polyamide with a wide processing experience base |
| **TPU (thermoplastic polyurethane)** | Elastomeric parts. Lamp-based heating offered a route to process a material that is difficult to run with a laser. [Unverified] Processing windows for TPU are narrower and more grade-dependent than for polyamides |
| **Other polyamides and elastomers** | Demonstrated in research and development |

#### Distinguishing Features

- Selectivity is pure absorption contrast between inked and bare powder.
- Part color follows the absorber, so dark parts are the norm.
- Throughput depends on layer count and carriage sweep time and not on the fused area per layer.
- Because both the ink and the lamp are open parameters in a research setup, HSS has been used to study how ink density, lamp energy and bed temperature interact.

### Selective Absorption Fusion (SAF) in Detail

#### Principle

SAF prints an absorbing fluid onto the powder and fuses the printed region using an infrared source, in the same area-wise manner. The platform is positioned for production: repeatable parts, consistent properties across the bed and a managed powder reuse strategy. [Unverified]

#### Process Elements

| Element | Description |
| --- | --- |
| **Fluid** | An infrared-absorbing liquid printed in the part cross-section. [Unverified] Composition is proprietary |
| **Printheads** | Industrial inkjet heads suited to production duty cycles. [Unverified] Xaar technology has been associated with SAF |
| **Heating** | An infrared system sweeps the layer. Bed and chamber are thermally managed so the unprinted powder stays loose |
| **Powder** | PA11 is the headline material. [Unverified] Other grades are offered, and material availability changes |
| **Powder reuse** | [Unverified] SAF is promoted with a high powder reuse strategy intended to cut waste, but the achievable fresh-powder fraction depends on material, machine and quality requirements |
| **Throughput** | Area-wise energy delivery means build time follows layer count and per-layer overhead |

#### Production-Oriented Considerations

- **Repeatability across the bed:** Uniform lamp irradiance, bed temperature and fluid delivery are managed so parts at the corners match parts at the center.
- **Batch traceability:** Powder lot, refresh ratio, machine state and build data are logged for quality systems.
- **Stable thermal state:** Pre-heat, fusing and cooling stages are controlled to keep crystallinity and shrinkage consistent from build to build.
- **Consumables:** Fluid, printheads, lamps and powder are replaced on a maintenance schedule, since drift in any of them changes part dimensions and properties.

### Key Parameters

| Parameter | Role | Effect of too low | Effect of too high |
| --- | --- | --- | --- |
| **Bed (surface) temperature** | Sets how much extra energy melting requires | Curling, layer separation, warping from early crystallization | Caking, powder clumping, rapid powder aging |
| **Lamp irradiance and carriage speed** | Set incident fluence $H_{inc}$ | Under-fused, weak parts, delamination | Over-fusing, thermal growth, bare powder reaching melting |
| **Fluid density (drops per area)** | Sets the absorptivity of printed powder | Weak fusion, porosity | Over-heating, excess evaporative cooling, wetting problems, powder disturbance |
| **Layer thickness** | Sets melt depth and layer count | Higher resolution but longer builds | Weaker interlayer bonding, rougher surface |
| **Printing passes per layer** | Sets droplet delivery uniformity | Streaks or uneven coverage | Longer layer time |
| **Cooling profile** | Sets crystallinity and residual stress | Warp, residual stress (if too fast) | Long unit time, powder aging (if too slow) |
| **Powder refresh ratio** | Sets average powder age | Rough surface, lower elongation (too much used powder) | Higher cost (too much fresh powder) |

### Fluid Deposition and Thermal Effects

#### Fluid Volume

The liquid depth deposited per unit area is:

$$V_A = n_d\,V_d$$

where $n_d$ is the number of drops per unit area and $V_d$ is the volume per drop.

**Worked example (assumed values).** At 600 dpi the pixel pitch is $25.4/600 = 0.0423$ mm, so the pixel area is $1.79\times10^{-3}$ mm². One 30 pL drop is $3\times10^{-5}$ mm³. If every pixel received one drop:

$$V_A = \frac{3\times10^{-5}}{1.79\times10^{-3}} \approx 0.0168\ \text{mm} = 16.8\ \mu\text{m}$$

That equals about 17 µm of liquid film, which is a large fraction of a 100 µm powder layer. Since a loose powder bed is roughly 55% porous, the available pore depth in that layer is about 55 µm, so the liquid would fill about 30% of the pore volume.

#### Evaporative Cooling

The carrier evaporates, and evaporation consumes energy. For a carrier with water-like properties (latent heat about 2.26 kJ/g, density about 1 g/cm³), each micrometer of equivalent liquid film per cm² carries:

$$E_{evap} \approx (10^{-4}\ \text{cm})(1\ \text{g/cm}^3)(2260\ \text{J/g}) \approx 0.23\ \text{J/cm}^2$$

Comparing with the earlier example figure of 0.64 J/cm² absorbed by printed powder, a full 17 µm film would require about $17\times0.23 \approx 3.8$ J/cm², far more than the lamp supplies. [Inference] Real systems therefore cannot print a full drop at every pixel, and they depend on partial coverage (a few percent of pixels or smaller effective droplets) and on the heated bed driving off part of the carrier before and during the lamp pass. [Unverified] Real carriers are not pure water and may include lower-latent-heat components, so the numbers here show the scale of the effect and not any specific product.

**Worked example (partial coverage).** At 6% drop coverage in the 600 dpi case, the equivalent film is about 1 µm, so evaporation absorbs roughly 0.23 J/cm² of energy. That is about 36% of the 0.64 J/cm² absorbed by printed powder, which means fluid amount and evaporation must be included in the energy budget.

#### Wetting, Penetration and Bleed

- Drops must wet the powder and penetrate to the layer's full depth, or the lower portion of the layer will not fuse and interlayer bonding will be weak.
- Lateral spreading of fluid blurs edges and enlarges the fused outline.
- Heat conducts sideways from the melted region. For an assumed powder-bed diffusivity of $\alpha \approx 1.2\times10^{-7}\ \text{m}^2/\text{s}$, the thermal diffusion length over a time $t$ is $L_{th}\approx\sqrt{\alpha t}$. Over 5 s this gives:

$$L_{th} \approx \sqrt{1.2\times10^{-7}\times5} \approx 0.77\ \text{mm}$$

Heat can therefore soften or sinter powder within a fraction of a millimeter of the printed outline, which is why parts grow and fine gaps close. [Inference] This is the physical origin of the dimensional growth that is compensated in build preparation.

### Build Time and Throughput

Layer count and per-layer overhead set build time:

$$N = \frac{H}{t_L}, \qquad t_{build} \approx N\,(t_{recoat} + t_{print} + t_{fuse} + t_{other})$$

**Worked example (assumed values).** A build of height $H = 100$ mm at $t_L = 0.1$ mm has $N = 1000$ layers. Let recoating take 4 s, printing and lamp sweep 8 s combined and other waits 3 s, for 15 s per layer:

$$t_{build} \approx 1000 \times 15 = 15{,}000\ \text{s} \approx 4.2\ \text{h}$$

This figure does not change if the fused area per layer rises from 5% to 50% of the bed, because the printhead and lamp cross the full width either way. By contrast, in laser scanning the scan time scales with fused area:

$$t_{scan} \approx \frac{A_{layer}}{h\,v}$$

[Inference] Area-wise processes therefore reward dense packing. Parts per hour rise almost directly with packing density at fixed build height, until cooling, depowdering and thermal interactions between parts set the limit.

**Packing density** is:

$$\phi_{pack} = \frac{V_{parts}}{V_{build}}$$

For example, parts of 2.1 L in a 15 L envelope give $\phi_{pack} = 0.14$. Manufacturer spacing rules should be followed so neighboring parts do not overheat each other.

### Thermal Management and the Sintering Window

All area-wise PBF processes need the bed to sit inside the sintering window, and the lamp pass must lift only printed regions across the melting onset.

| Stage | Goal | Typical issue if mismanaged |
| --- | --- | --- |
| **Feed powder warming** | Avoid chilling the bed when fresh powder arrives | Cold stripes, curl at layer interfaces |
| **Surface pre-heat** | Bring surface near $T_{m,onset}$ | Uneven surface temperature gives patchy fusion |
| **Fusing sweep** | Melt printed regions only | Bare powder sintering, or under-fusion |
| **Bed and wall control** | Keep bulk inside window | Warp, powder caking |
| **Cool-down** | Even, slow cooling | Residual stress, warp, uneven crystallinity |

**Worked example (window).** Take DSC onsets $T_{m,onset} = 176\,°\text{C}$ and $T_{c,onset} = 154\,°\text{C}$, giving $\Delta T_{sw} = 22\,°\text{C}$. A surface setpoint around 160 °C sits in the window with 16 °C of headroom below melting. The lamp must lift printed powder past 176 °C while keeping bare powder below it. [Unverified] DSC windows depend on heating and cooling rates, powder history and measurement method, so machine-level setpoints are tuned on test builds.

[Inference] Since evaporating the carrier cools the printed region, a wetter print needs more lamp energy, and a drier print needs less. Fluid density and lamp energy therefore have to be tuned together, not independently.

### Powder Considerations

| Property | Why it matters | Notes |
| --- | --- | --- |
| **Particle size distribution** | Sets packing, layer smoothness, surface finish and fluid penetration | [Unverified] Median size in the tens of micrometers is typical for polyamide powders |
| **Particle shape and flow** | Governs recoating uniformity | Quantified by Hausner ratio $HR = \rho_{tapped}/\rho_{bulk}$ or powder rheometry |
| **Absorptivity of bare powder** | Sets the baseline of the contrast ratio | Pigments or contamination raise $\alpha_b$ and weaken selectivity |
| **Thermal properties** | Define sintering window | Measured by DSC |
| **Molecular weight and viscosity** | Control coalescence and aging | Aged powder rises in viscosity and coalesces more slowly |
| **Moisture content** | Polyamides are hygroscopic | Moisture affects flow and part quality, and storage and drying follow supplier guidance |
| **Contamination from fluid** | Fluid drift or splatter can contaminate loose powder | Raises bare-powder absorptivity and shifts reuse behavior |

#### Powder Aging and Reuse

Loose powder sits hot for the length of the build, so it ages through post-condensation, oxidation and slight yellowing. This raises melt viscosity and slows coalescence, producing rougher surfaces and lower elongation. Operators control aging by blending recovered powder with fresh powder at a set refresh ratio and by sieving out agglomerates. [Unverified] Reuse strategies are a selling point of SAF, but achievable ratios depend on material and quality requirements, and the supplier's guidance is the controlling reference.

### Part Properties

| Aspect | Typical behavior |
| --- | --- |
| **Density** | [Unverified] High fraction of bulk polymer density with some residual porosity, depending on fluid, energy and powder condition |
| **Mechanical** | Functional strength and stiffness in polyamides, and flexibility in TPU grades. Z-direction strength is typically lower than in-plane strength |
| **Surface** | Fine-grained, with roughness set by particle size, bleed and powder age |
| **Color** | Dark gray or black from the carbon-type absorber. Dyeing can darken or add color only within that dark base |
| **Isotropy** | Better than many layer-based processes but not fully isotropic |
| **Geometry freedom** | Supports not needed, so nested assemblies, internal channels and lattices are possible |

### Dimensional Accuracy and Compensation

| Effect | Cause | Mitigation |
| --- | --- | --- |
| **Overall shrinkage** | Crystallization and densification | Per-axis scale compensation from calibration builds |
| **Edge growth and closed gaps** | Thermal bleed and fluid spreading | Contour offsets, reduced fluid at edges, clearances from test data |
| **Warp and curl** | Uneven cooling, thermal gradients | Stable bed temperature, even layout, slow cool-down, avoid thick-thin junctions |
| **Positional variation** | Non-uniform lamp, heater or fluid delivery | Calibration, thermal mapping, balanced nesting |
| **Z-height variation** | Powder compaction and layer-thickness error | Check recoating and platform motion |

Per-axis scale compensation uses $s_{axis} = L_{nom}/L_{meas}$ from a calibration part measured after the full production process. A fitted linear model $L_{meas} = a\,L_{nom} + b$ separates proportional shrinkage ($a$) from constant growth ($b$), and the corrected model dimension is $L_{model} = (L_{target} - b)/a$.

**Worked example.** A 50.00 mm calibration block measures 49.20 mm after processing, and a 10.00 mm block measures 10.04 mm. The slope is:

$$a = \frac{49.20 - 10.04}{50.00 - 10.00} = 0.979$$

and the intercept is $b = 10.04 - 0.979\times10.00 = 0.25$ mm. To produce a 30.00 mm feature:

$$L_{model} = \frac{30.00 - 0.25}{0.979} \approx 30.39\ \text{mm}$$

[Unverified] Shrinkage and growth for polyamide parts vary by machine, powder and parameters, so measure them for the specific production setup.

### Design Guidelines

| Guideline | Reason |
| --- | --- |
| **Provide escape holes in hollow parts** | Trapped loose powder cannot otherwise be removed |
| **Keep wall thickness reasonably uniform** | Limits differential cooling and warp |
| **Respect minimum wall and feature size** | Thin walls are fragile, and tiny gaps fuse shut through thermal bleed |
| **Set clearance from measured data** | Growth closes small gaps, so clearances are calibrated |
| **Avoid large flat faces parallel to the layer plane** | Reduces warp risk |
| **Nest efficiently within spacing rules** | Amortizes the per-layer overhead across many parts |
| **Choose orientation by function** | Affects strength anisotropy, surface and dimensional accuracy |
| **Account for dark color** | Absorber gives dark parts, so plan for finishing if other colors are needed |
| **Design for depowdering** | Avoid deep, narrow channels that trap powder |

### Post-Processing

1. **Cool-down** inside the powder cake according to the manufacturer's schedule.
2. **Unpack** the cake and separate the parts.
3. **Depowder** with brushes, compressed air or vacuum.
4. **Bead blast or tumble** to remove adhered powder and unify the surface.
5. **Recover powder** by sieving, then blend with fresh powder.
6. **Optional finishing:** dyeing within the dark base, vapor smoothing, sealing or coating, machining and inserts.

### Comparison with Related Processes

| Feature | HSS | SAF | MJF | Laser SLS |
| --- | --- | --- | --- | --- |
| **Energy delivery** | IR lamp, whole layer | IR system, whole layer | IR lamps, whole layer | Scanned CO₂ laser |
| **Printed fluid** | RAM ink | Absorbing fluid | Fusing agent and detailing agent | None |
| **Selectivity mechanism** | Absorption contrast | Absorption contrast | Absorption contrast plus edge cooling | Beam position |
| **Edge control** | Fluid placement, thermal control | Fluid placement, thermal control | Detailing agent | Spot size, beam offset |
| **Time versus fused area** | Largely independent | Largely independent | Largely independent | Scan time grows with area |
| **Typical part color** | Dark | Dark | Gray | Natural powder color |
| **Positioning** | Research origin | Production | Production | Production and open-parameter work |

[Inference] No single approach is categorically better. Area-wise processes suit batch production of many small and medium parts, and laser systems suit open parameter development and specialty materials.

### Safety

- **Combustible dust:** Fine polymer powder suspended in air can ignite or explode. Control dust, remove ignition sources, ground equipment and use extraction rated for combustible dust, following the powder's safety data sheet (SDS) and local regulations.
- **Inhalation and skin contact:** Wear respiratory protection, gloves and eye protection during unpacking and depowdering.
- **Static electricity:** Powder handling generates charge. Use grounded equipment and appropriate footwear.
- **Chemical fluids:** Absorbing fluids and carriers may be irritants and may contain fine carbon particulates. Handle cartridges with gloves, and follow the SDS for storage, spills and disposal.
- **IR lamps and hot surfaces:** Lamps produce intense heat and light. Keep guards and interlocks in place, and wait for cool-down before opening the machine, since the powder cake stays hot for hours.
- **Fire risk:** Heated powder, lamp failure or fluid carrier vapors can create ignition risks. Follow the manufacturer's fire-protection requirements.
- **Inert gas:** If nitrogen or another inert gas is used, ensure ventilation to avoid asphyxiation.
- **Slip hazard:** Spilled powder makes floors slippery.
- **Waste:** Dispose of used powder, fluid containers and filters according to the SDS and local regulations.

### Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| **Parts oversize, details rounded** | Excess thermal bleed or fluid spreading | Reduce lamp energy or fluid at edges, apply contour compensation |
| **Fine holes or gaps fused shut** | Heat spreading, fluid bleed | Increase clearances, review spacing |
| **Weak, brittle or delaminating parts** | Under-fusion, low fluid coverage, aged powder | Check lamp output, fluid density and refresh ratio |
| **Bare powder sintered to parts** | Bed too hot, excess lamp energy, contaminated powder | Lower bed temperature or fluence, check powder cleanliness |
| **Stripes or bands in parts** | Clogged nozzles, uneven fluid delivery | Run nozzle checks, clean or replace printheads |
| **Rough or pitted surface** | Aged powder, drying issues | Raise fresh powder fraction, check bed and drying conditions |
| **Warping or curling** | Uneven cooling, thermal gradients | Slow the cool-down, even the layout, avoid thick-thin junctions |
| **Position-dependent quality** | Non-uniform lamp, heater or fluid delivery | Calibrate lamp irradiance, bed temperature and printhead alignment |
| **Uneven color or blotches** | Uneven fluid deposition or thermal history | Check printhead alignment and fluid circulation |
| **Recoater streaks or crashes** | Curled parts, poor flow, moisture | Fix curl, sieve powder, dry powder |
| **Drift between builds** | Powder lot, humidity, lamp or printhead aging | Log batches, recalibrate and replace consumables on schedule |
| **Powder gradually darkening or turning gray** | Fluid or absorber contamination of recycled powder | Review fluid containment, refresh ratio and sieving |

### Practical Worked Example: Tuning a New Production Setup

**Goal:** Produce functional PA11-type housings with a 0.4 mm clearance snap feature, with consistent properties across the bed.

1. **Collect data.** Read the powder and fluid datasheets for qualified settings and the refresh strategy. Run DSC on the powder to obtain $T_{m,onset}$, $T_{c,onset}$ and $\Delta T_{sw}$.
2. **Characterize the powder.** Measure particle size distribution, bulk and tapped density and moisture.
3. **Set the bed.** Choose a surface setpoint inside the window, starting conservatively below the melting onset.
4. **Bracket the energy.** Print a test build at several lamp energies and fluid densities, with tensile bars in three orientations, a flat plate, a clearance ladder (0.2 to 0.6 mm) and dimensional blocks at several bed positions.
5. **Cool and finish** using the same procedure as production.
6. **Measure** density, strength, flatness, clearances and dimensions, and compare positions across the bed.
7. **Adjust one variable at a time:** bed temperature first, then lamp energy, then fluid density, then contour and scale compensation.
8. **Qualify powder reuse.** Run several reuse cycles at the planned refresh ratio and track color, surface, elongation and dimensions.
9. **Lock the process.** Record powder lot, refresh ratio, humidity, lamp and printhead state and results, and set a calibration and maintenance schedule.

```mermaid
flowchart TD
    A[Define part requirements and tolerances] --> B[Select qualified powder and fluid]
    B --> C[Characterize powder: DSC, flow, moisture]
    C --> D[Set bed temperature inside sintering window]
    D --> E[Print calibration build across energy and fluid density]
    E --> F[Cool, unpack, depowder, finish]
    F --> G[Measure properties and dimensions by bed position]
    G --> H{Within requirements?}
    H -- No --> I[Adjust one variable: bed, lamp, fluid, compensation]
    I --> E
    H -- Yes --> J[Run powder reuse study]
    J --> K[Lock parameters, log lots, schedule recalibration]
```

**Key Points**

- HSS and SAF are inkjet-based, area-wise polymer powder bed processes: a printhead deposits an infrared-absorbing fluid and an infrared lamp sweeps the whole layer so only printed powder melts.
- Selectivity comes from absorption contrast $C_{abs} = \alpha_p/\alpha_b$ and not from different delivered energy, so the bed must sit close enough to the melting onset that the absorbed-energy gap decides which regions melt.
- A lamp's output peaks in the near-IR (about 1 µm at 2800 K by Wien's law), where unfilled polymer powder absorbs weakly and carbon-type absorbers absorb strongly, which is why a printed absorber is needed.
- HSS originated at Loughborough University with RAM ink, and it showed that lamp heating can process elastomers such as TPU. SAF was developed by Stratasys for production use, with a focus on repeatability and powder reuse.
- Fluid volume matters thermally: evaporating the carrier consumes energy comparable to the melting energy, so fluid density and lamp energy must be tuned together.
- Build time depends on layer count and per-layer overhead and not on the fused area, so dense nesting improves throughput until cooling, depowdering and thermal interactions limit it.
- The bed must stay inside the sintering window, and cooling must be slow and even to control warp and crystallinity.
- Thermal bleed, fluid spreading, shrinkage and warp drive dimensional error, and calibration builds with per-axis scale and offset compensation are the standard remedy.
- Powder aging and contamination reduce part quality, and a managed refresh ratio is central to repeatability.
- Parts are dark because of the carbon-type absorber, so color options are limited to finishing within that base.
- Combustible dust, chemical fluids, IR lamps, hot powder cakes and inert gas are the main safety hazards.
- All numerical values here (irradiance, absorptivity, drop volume, thermal properties, window temperatures) are illustrative. Vendor documentation and measured data are the authoritative sources for any specific machine.

**Conclusion**

High Speed Sintering and Selective Absorption Fusion replace the scanned laser of conventional selective laser sintering with a printed absorption pattern and a broad lamp sweep. Their central design variable is absorption contrast, which lets a pre-heated powder bed be lifted past its melting onset only where fluid was printed. HSS established the concept and highlighted the potential for elastomers, and SAF turned it into a production-oriented process with controlled thermal management and a powder reuse strategy. Good results depend on keeping the bed inside the sintering window, balancing fluid density against lamp energy (including the cooling cost of evaporating the carrier), managing powder aging, controlling cooling and calibrating dimensions against measured parts. Because throughput is set by layer count rather than fused area, dense nesting is the main economic lever, and vendor documentation and calibration builds remain the foundation for any qualified production process.

**Related Topics**

- Selective laser sintering process principles
- Multi Jet Fusion and other inkjet fusion processes
- Sintering window, DSC analysis and thermal characterization
- Powder properties, flowability and reuse strategies
- Printhead technology, jetting physics and fluid formulation
- Thermal management, preheating and cooling in powder bed fusion
- Elastomeric powders and TPU processing in powder bed fusion
- Part orientation, nesting and build layout in powder bed fusion
- Dimensional compensation and accuracy in powder bed fusion
- Safety and combustible dust management in powder handling