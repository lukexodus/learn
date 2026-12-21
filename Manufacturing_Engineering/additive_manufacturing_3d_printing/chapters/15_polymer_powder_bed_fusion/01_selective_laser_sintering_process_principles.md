## Selective Laser Sintering Process Principles


### Prerequisites

Each prerequisite below is a concept this reference builds on.

- **Powder bed fusion (PBF):** An additive manufacturing family in which a thin layer of powder is spread over a build area, a heat source selectively fuses the cross-section of the part into that layer, and the build platform lowers so the next layer can be spread. Unfused powder stays in place and supports the part.
- **Thermoplastic polymer:** A polymer that softens and flows when heated and re-solidifies on cooling, without permanent chemical crosslinking. Selective laser sintering (SLS) relies on this reversible behavior.
- **Semi-crystalline versus amorphous polymers:** Semi-crystalline polymers (for example polyamide 12, PA12) contain ordered crystalline regions that melt over a fairly narrow temperature range and re-crystallize on cooling. Amorphous polymers (for example polystyrene) soften gradually over a broad range above their glass transition temperature ($T_g$) and have no sharp melting point.
- **Melting and crystallization temperatures ($T_m$, $T_c$):** The temperatures at which crystallites melt on heating and form on cooling. Both are measured by differential scanning calorimetry (DSC), which records heat flow against temperature. Because a polymer cools more slowly than it heats up in a hot powder bed, $T_c$ is lower than $T_m$.
- **Melt viscosity ($\eta$):** Resistance of molten polymer to flow. It falls steeply as temperature rises and rises with molecular weight.
- **Surface tension ($\Gamma$):** The energy per unit area of a liquid surface. It drives molten particles to merge and reduce their surface area.
- **Heat transfer modes:** Conduction (through material), convection (through moving gas) and radiation (electromagnetic emission). Powder is a poor conductor because heat must pass through small contact points between particles.
- **Absorption (Beer–Lambert law):** Light intensity decays with depth as $I(z) = I_0 e^{-z/\delta}$, where $\delta$ is the penetration depth.
- **Terms used below:**
  - *Sintering:* bonding of particles by heat below or near complete melting, driven by surface-energy reduction.
  - *Powder cake:* the block of fused parts and surrounding unfused powder at the end of a build.
  - *Hatch spacing:* distance between adjacent parallel laser scan lines.

We need these first because SLS is fundamentally a thermal-management problem. A laser delivers a brief, intense pulse of heat to powder that has been held just below its melting point, and everything about the process (energy settings, part quality, powder aging, defects) follows from how that heat is delivered, spreads, melts the powder and then leaves the part.

### What SLS Is

**Selective laser sintering** is a powder bed fusion process in which a scanned laser beam selectively heats polymer powder, causing the particles to fuse into a solid layer. The surrounding powder is held at an elevated temperature and acts as the support structure, so no dedicated support geometry is normally required.

| Characteristic | Description |
| --- | --- |
| **Feedstock** | Fine thermoplastic powder, typically with a median particle diameter of tens of micrometers |
| **Energy source** | Scanned laser. A CO₂ laser (wavelength 10.6 µm) is the classic choice because polymers absorb strongly at that wavelength |
| **Support** | Unfused powder (self-supporting) |
| **Build environment** | Heated chamber, usually with an inert gas such as nitrogen |
| **Output** | A powder cake containing the parts, which must be unpacked and cleaned |
| **Typical material** | Polyamide 12 (PA12), with PA11, TPU, PP and filled grades also in use |

[Inference] Although the process is named "sintering," in commercial semi-crystalline polymer systems the laser typically melts the powder at least partly rather than only bonding it at contact necks, and part density can approach that of the bulk polymer. The name is retained for historical reasons.

### Process Cycle

Each layer follows a repeating cycle.

```mermaid
flowchart TD
    A[Pre-heat chamber, feed bed and part bed] --> B[Lower part bed by one layer thickness]
    B --> C[Raise feed bed or dose powder]
    C --> D[Recoater spreads a thin powder layer]
    D --> E[Surface heaters bring the new layer to target temperature]
    E --> F[Laser scans the cross-section of each part]
    F --> G{More layers?}
    G -- Yes --> B
    G -- No --> H[Controlled cool-down inside the powder cake]
    H --> I[Remove powder cake]
    I --> J[Depowder, recover and recycle loose powder]
    J --> K[Post-process: surface finishing, dyeing, sealing]
```

1. **Pre-heat.** The chamber, feed material and part bed are warmed to a temperature just below the polymer's melting onset.
2. **Lower and dose.** The part bed drops by one layer thickness, and fresh powder is supplied from a feed bed or hopper.
3. **Recoat.** A roller or blade moves across the bed and spreads a thin, smooth powder layer.
4. **Surface conditioning.** Overhead radiant heaters bring the new layer to the target surface temperature, and thermal sensors check uniformity.
5. **Scan.** A galvanometer scanner steers the laser to trace the contour and fill the interior of each part cross-section.
6. **Repeat** until the build is complete.
7. **Cool.** The whole powder cake cools slowly, often for many hours.
8. **Unpack and clean.** Parts are removed, loose powder is brushed or blasted off, and unused powder is sieved for reuse.

### Machine Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" role="img">
<title>SLS Machine Schematic (svg_diagram)</title>
<text x="360" y="20" font-size="14" text-anchor="middle" fill="currentColor">SLS Machine Schematic (svg_diagram)</text>
<rect x="40" y="40" width="70" height="26" rx="4" fill="#888888" fill-opacity="0.35" stroke="#555555" stroke-width="2" />
<text x="75" y="58" font-size="11" text-anchor="middle" fill="currentColor">CO2 laser</text>
<line x1="110" y1="53" x2="300" y2="53" stroke="#c0392b" stroke-width="2" stroke-dasharray="5 3" />
<rect x="300" y="40" width="70" height="26" rx="4" fill="#4a90d9" fill-opacity="0.35" stroke="#2a5c99" stroke-width="2" />
<text x="335" y="58" font-size="11" text-anchor="middle" fill="currentColor">Galvo scanner</text>
<line x1="335" y1="66" x2="335" y2="82" stroke="#c0392b" stroke-width="2" stroke-dasharray="5 3" />
<rect x="315" y="82" width="40" height="14" rx="3" fill="#4a90d9" fill-opacity="0.2" stroke="#2a5c99" stroke-width="2" />
<text x="362" y="93" font-size="10" fill="currentColor">f-theta lens</text>
<line x1="335" y1="96" x2="335" y2="200" stroke="#c0392b" stroke-width="2" />
<rect x="200" y="118" width="270" height="10" rx="3" fill="#e8892b" fill-opacity="0.35" stroke="#b3541e" stroke-width="2" />
<text x="480" y="127" font-size="11" fill="currentColor">Radiant heaters</text>
<rect x="40" y="190" width="120" height="110" fill="#cfe8fa" fill-opacity="0.6" stroke="#2a5c99" stroke-width="2" />
<text x="100" y="250" font-size="11" text-anchor="middle" fill="currentColor">Feed bed</text>
<rect x="190" y="190" width="290" height="110" fill="#cfe8fa" fill-opacity="0.6" stroke="#2a5c99" stroke-width="2" />
<text x="335" y="290" font-size="11" text-anchor="middle" fill="currentColor">Part bed (powder cake)</text>
<rect x="260" y="220" width="40" height="50" fill="#4a90d9" stroke="#2a5c99" stroke-width="2" />
<rect x="360" y="235" width="60" height="35" fill="#4a90d9" stroke="#2a5c99" stroke-width="2" />
<text x="330" y="212" font-size="10" fill="currentColor">Parts</text>
<line x1="40" y1="190" x2="480" y2="190" stroke="#555555" stroke-width="2" />
<rect x="150" y="176" width="22" height="14" rx="4" fill="#888888" stroke="#555555" stroke-width="2" />
<text x="161" y="170" font-size="10" text-anchor="middle" fill="currentColor">Recoater</text>
<line x1="172" y1="183" x2="215" y2="183" stroke="#555555" stroke-width="2" />
<text x="195" y="178" font-size="10" fill="currentColor">spreads powder</text>
<text x="520" y="250" font-size="11" fill="currentColor">Nitrogen inlet</text>
<line x1="515" y1="246" x2="482" y2="246" stroke="#555555" stroke-width="2" />
<text x="520" y="290" font-size="11" fill="currentColor">Platform moves down</text>
</svg>

| Subsystem | Function | Notes |
| --- | --- | --- |
| **Laser** | Delivers energy | CO₂ lasers at 10.6 µm are standard. [Unverified] Some newer systems use near-infrared fiber lasers together with absorbing additives in the powder, because polymers absorb poorly near 1 µm |
| **Scanner and optics** | Steers and focuses the beam | A galvanometer mirror pair steers the beam, and an f-theta lens keeps the focus on a flat plane |
| **Recoater** | Spreads powder | A counter-rotating roller or a blade, sometimes with vibration. Spreading quality controls layer uniformity |
| **Powder feed system** | Supplies powder | Piston feed beds or overhead dosing hoppers |
| **Part bed and piston** | Holds the build | Lowers by one layer thickness after each layer |
| **Heating system** | Maintains temperature | Radiant surface heaters, heated bed walls and heated feed material |
| **Temperature sensing** | Monitors the surface | Infrared cameras or pyrometers show the surface temperature field |
| **Atmosphere control** | Reduces oxidation | Nitrogen flow reduces oxygen, which limits powder yellowing and degradation |
| **Safety enclosure** | Contains laser and powder | Interlocked housing and extraction, since the laser is a hazard class that requires containment |

### Laser–Powder Interaction

#### Beam Profile

Many process lasers have an approximately Gaussian intensity profile. The irradiance at radius $r$ from the beam center is:

$$I(r) = \frac{2P}{\pi w^2}\exp\left(-\frac{2r^2}{w^2}\right)$$

where $P$ is the laser power and $w$ is the beam radius at which intensity falls to $1/e^2$ of the peak.

**Worked example.** For $P = 30$ W and $w = 0.2$ mm:

$$I_0 = \frac{2 \times 30}{\pi \times 0.2^2} = \frac{60}{0.1257} \approx 477\ \text{W/mm}^2 \approx 4.8\times10^{4}\ \text{W/cm}^2$$

The center of the spot reaches several tens of kilowatts per square centimeter, which explains why the heating is so fast and localized.

#### Absorption

Polymers generally absorb strongly at 10.6 µm. The absorbed fraction depends on the powder, its color, surface, additives and the wavelength. Light is absorbed and scattered within the powder bed, so energy is deposited over some depth rather than only on the surface.

[Unverified] The effective optical penetration depth in a polymer powder bed is commonly described as comparable to or smaller than a typical layer thickness for CO₂ lasers, which helps bond each layer to the one below while limiting deep overheating. Measured values depend on the powder and are best taken from the literature or the supplier.

Powder reflectance, additives (carbon black, glass, pigments) and contamination change absorbed energy. This is one reason powder lot and color affect process settings.

#### Energy Input Parameters

The main laser-related process parameters:

| Parameter | Symbol | Typical role |
| --- | --- | --- |
| Laser power | $P$ | Rate of energy delivery |
| Scan speed | $v$ | Time the beam spends at each point |
| Hatch spacing | $h$ | Distance between adjacent scan lines, sets overlap |
| Layer thickness | $t$ | Powder depth per layer |
| Beam spot size | $d$ or $w$ | Focus and resolution |
| Scan strategy | – | Order and direction of scan vectors |

The commonly used **volumetric energy density** combines them:

$$E_v = \frac{P}{v\,h\,t}$$

with units of J/mm³ when $P$ is in W, $v$ in mm/s, and $h$ and $t$ in mm. The related **areal energy density** is:

$$E_A = \frac{P}{v\,h}$$

**Worked example.** Take $P = 30$ W, $v = 5000$ mm/s, $h = 0.25$ mm and $t = 0.1$ mm:

$$E_A = \frac{30}{5000 \times 0.25} = 0.024\ \text{J/mm}^2$$



$$E_v = \frac{0.024}{0.1} = 0.24\ \text{J/mm}^3$$

[Unverified] Energy density is a convenient comparison metric, but it hides interactions between its terms. The same $E_v$ reached with high power and high speed does not produce the same part as low power and low speed, because heat conduction and melt time differ. Treat it as a screening guide, not a full specification.

**Beam overlap.** If the beam diameter is $d = 0.4$ mm (taking $d = 2w$) and hatch spacing is $h = 0.25$ mm, adjacent scan lines overlap by:

$$\text{overlap} = 1 - \frac{h}{d} = 1 - \frac{0.25}{0.4} = 0.375 = 37.5\%$$

Overlap helps ensure that no unfused strip remains between scan lines.

### Heat Transfer and Thermal Behavior

#### Timescales

The laser dwell time at a point is approximately the spot diameter divided by scan speed:

$$t_{dwell} \approx \frac{d}{v} = \frac{0.4\ \text{mm}}{5000\ \text{mm/s}} = 8\times10^{-5}\ \text{s} = 80\ \mu\text{s}$$

Thermal diffusivity governs how far heat spreads:

$$\alpha = \frac{k}{\rho\,c_p}, \qquad L_{th} \approx \sqrt{\alpha\,t}$$

where $k$ is thermal conductivity, $\rho$ is density and $c_p$ is specific heat capacity.

**Worked example (assumed values for illustration).** Take powder-bed conductivity $k = 0.1$ W/(m·K), bulk density $\rho = 450$ kg/m³ and $c_p = 1800$ J/(kg·K):

$$\alpha = \frac{0.1}{450 \times 1800} \approx 1.2\times10^{-7}\ \text{m}^2/\text{s}$$

- Over the 80 µs dwell: $L_{th} \approx \sqrt{1.2\times10^{-7} \times 8\times10^{-5}} \approx 3\ \mu\text{m}$
- Over 1 s: $L_{th} \approx \sqrt{1.2\times10^{-7} \times 1} \approx 0.35\ \text{mm}$

The laser pass lasts microseconds, but the material stays hot and molten for much longer as heat conducts outward. [Inference] This is why melting and particle coalescence continue after the beam has moved on, and why heat leaking sideways and downward can fuse extra powder around the part (growth) when energy is high.

#### Energy Balance

The minimum energy needed per unit volume to bring powder from bed temperature $T_b$ to melting and melt the crystalline fraction is roughly:

$$q_{min} \approx \rho_b\left[c_p\,(T_m - T_b) + \Delta H_f\right]$$

where $\rho_b$ is bulk powder density and $\Delta H_f$ is the effective heat of fusion (accounting for the crystalline fraction).

**Worked example (assumed values).** Use $\rho_b = 0.00045$ g/mm³ (450 kg/m³), $c_p = 2$ J/(g·K), $T_m - T_b = 10$ K and $\Delta H_f = 90$ J/g:

$$q_{min} \approx 0.00045 \times (2\times10 + 90) = 0.00045 \times 110 \approx 0.05\ \text{J/mm}^3$$

This is about a fifth of the $0.24$ J/mm³ applied in the earlier example. The remainder is lost to reflection, to heating neighboring powder, and to the need to exceed the melting point enough to lower the viscosity so particles can coalesce. [Inference] The comparison shows that process energy is set far more by flow and bonding kinetics, and heat spreading, than by the bare latent-heat requirement. All material values here are illustrative, so use measured DSC data for the real powder.

#### Preheating Strategy

A hot powder bed does three jobs:

1. It reduces the extra energy the laser must supply, so the laser can melt quickly.
2. It reduces thermal gradients between the fused and unfused material, which limits distortion.
3. It delays crystallization of the freshly fused layer until the build is further along, which limits curling.

### The Sintering Window (Semi-Crystalline Polymers)

For semi-crystalline polymers, the bed temperature must stay within a narrow range.

- **Too cold:** the freshly melted layer crystallizes and shrinks before the next layer is added, causing curling and layer separation.
- **Too hot:** unfused powder softens and clumps, spreading becomes difficult, powder sticks to parts and the powder degrades quickly.

The usable range is the **sintering window**, defined from DSC curves as the temperature gap between the onset of melting on heating and the onset of crystallization on cooling:

$$\Delta T_{sw} = T_{m,onset} - T_{c,onset}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" role="img">
<title>Sintering Window from DSC Curves (svg_diagram)</title>
<text x="360" y="20" font-size="14" text-anchor="middle" fill="currentColor">Sintering Window from DSC Curves (svg_diagram)</text>
<rect x="340" y="34" width="60" height="226" fill="#e8892b" fill-opacity="0.2" stroke="none" />
<line x1="60" y1="260" x2="680" y2="260" stroke="currentColor" stroke-width="2" />
<text x="680" y="278" font-size="11" text-anchor="end" fill="currentColor">Temperature</text>
<path d="M60 110 L250 110 C275 110 290 50 310 50 C330 50 340 110 345 110 L660 110" fill="none" stroke="#e8892b" stroke-width="3" />
<text x="150" y="100" font-size="11" fill="currentColor">Cooling (crystallization)</text>
<path d="M60 190 L395 190 C410 190 425 255 445 255 C465 255 480 190 500 190 L660 190" fill="none" stroke="#2a5c99" stroke-width="3" />
<text x="470" y="180" font-size="11" fill="currentColor">Heating (melting)</text>
<line x1="340" y1="34" x2="340" y2="260" stroke="#b3541e" stroke-width="2" stroke-dasharray="4 3" />
<line x1="400" y1="34" x2="400" y2="260" stroke="#2a5c99" stroke-width="2" stroke-dasharray="4 3" />
<line x1="370" y1="34" x2="370" y2="260" stroke="#2e7d32" stroke-width="2" />
<text x="334" y="46" font-size="10" text-anchor="end" fill="currentColor">Tc onset</text>
<text x="406" y="46" font-size="10" fill="currentColor">Tm onset</text>
<text x="370" y="292" font-size="10" text-anchor="middle" fill="#2e7d32">Bed set point in window</text>
</svg>

**Worked example (illustrative values).** Suppose DSC gives $T_{m,onset} = 176\ °\text{C}$ and $T_{c,onset} = 154\ °\text{C}$ for a powder:

$$\Delta T_{sw} = 176 - 154 = 22\ °\text{C}$$

A bed set point somewhere inside that 22 °C band, usually in the upper portion but safely below the melting onset, would be a starting estimate for further tuning. [Unverified] DSC-derived windows depend on heating and cooling rate, powder history and the measurement method, so the true usable window in a machine can differ from the DSC value.

Features of the window for different materials:

| Material class | Window behavior |
| --- | --- |
| **Semi-crystalline (PA12, PA11, PP, TPU, PEEK)** | Narrow window, bed held between $T_{c}$ and $T_{m}$ onsets |
| **Amorphous (polystyrene, some polycarbonate grades)** | No sharp melting, particles bond as the bed temperature approaches the softening range. Parts are usually porous and low-strength, often used as casting patterns |
| **High-temperature semi-crystalline (PEEK, PEKK)** | Requires much higher chamber temperatures and specialized machines |

### Sintering and Coalescence Mechanism

#### Viscous Sintering

Once particles reach a temperature where the polymer is molten, adjacent particles merge by viscous flow driven by surface tension. A classic early-stage description is the **Frenkel model**, in which the neck radius $x$ between two spheres of radius $r$ grows as:

$$\left(\frac{x}{r}\right)^2 = \frac{3\,\Gamma\,t}{2\,\eta\,r}$$

where $\Gamma$ is surface tension, $\eta$ is viscosity and $t$ is time spent in the molten state. This relation applies to the early stage of neck growth, at small $x/r$.

**Worked example (assumed values).** Take $\Gamma = 0.03$ N/m, $\eta = 5000$ Pa·s and $r = 30\ \mu\text{m} = 3\times10^{-5}$ m:

$$\left(\frac{x}{r}\right)^2 = \frac{3 \times 0.03}{2 \times 5000 \times 3\times10^{-5}}\,t = 0.3\,t$$

- For $x/r = 0.3$: $t = 0.09/0.3 = 0.3$ s
- A characteristic coalescence time is $\tau = \eta r/\Gamma = (5000 \times 3\times10^{-5})/0.03 = 5$ s

The model shows two trends that matter in practice. Higher viscosity (high molecular weight, aged or cross-linked powder, lower temperature) slows coalescence, and larger particles coalesce more slowly. The time of order seconds here exceeds the laser dwell by orders of magnitude, so [Inference] coalescence relies on the material staying molten after the beam passes, which depends on bed temperature and heat spreading.

#### Void Elimination

Trapped air between particles has to be driven out or dissolved as particles merge. Slow coalescence leaves residual porosity, which reduces strength, particularly elongation at break. Conversely, if the melt is overheated, polymer degradation and gas formation can add other defects.

#### Layer Bonding

Each new layer must remelt a thin top portion of the layer below. The bond between layers is formed by polymer chains diffusing across the interface while the polymer is molten. Short time above the melting point, too low a temperature or too low an energy leaves weaker interlayer bonding, so strength is typically lower in the build (Z) direction than in X and Y. [Unverified] Magnitudes of this anisotropy vary by material, machine and parameters.

### Powder Characteristics

| Property | Why it matters | Typical considerations |
| --- | --- | --- |
| **Particle size distribution** | Affects packing, layer smoothness, surface finish and coalescence | [Unverified] Median size around 50–60 µm is typical for PA12, with fines and large particles controlled |
| **Particle shape** | Governs flow and packing | Near-spherical or rounded particles flow best |
| **Bulk density** | Sets the fraction of the bed that is material, and affects part density and shrinkage | Bed packing density is often well below the solid density, around 0.4–0.5 of it |
| **Flowability** | Needed for smooth, uniform recoating | Quantified by Hausner ratio or powder rheometry |
| **Thermal properties** | Define the sintering window | Measured by DSC |
| **Molecular weight and viscosity** | Control coalescence and degradation | Aged powder tends to rise in viscosity |
| **Moisture content** | Water in hygroscopic polymers affects flow and part quality | Polyamides absorb water, so storage conditions matter |
| **Additives** | Flow aids, fillers, pigments and flame retardants change absorption and properties | Fillers raise stiffness and can lower elongation |

**Hausner ratio** is a simple flowability indicator:

$$HR = \frac{\rho_{tapped}}{\rho_{bulk}}$$

**Worked example.** A powder with bulk density 0.45 g/cm³ and tapped density 0.55 g/cm³ has $HR = 0.55/0.45 \approx 1.22$. [Unverified] A Hausner ratio below about 1.25 is often cited as indicating good flow for powder bed processes, but rules of thumb differ and direct testing in the machine is more reliable.

**Layer thickness versus particle size.** Layer thickness is normally chosen larger than the typical largest particle diameters to avoid dragging large particles across the bed, and a thicker layer needs more energy to reach the layer below. [Unverified] Quoted practical limits for the ratio of layer thickness to median particle size vary between sources.

#### Powder Aging and Reuse

Powder that sits in the hot chamber but is not fused is still subject to thermal and oxidative aging. Effects include:

- Higher molecular weight and viscosity through continued post-condensation (for polyamides), so particles coalesce more slowly.
- Yellowing from oxidation.
- Reduced flowability or clumping.
- Surface defects such as an "orange peel" texture on parts.

To keep properties steady, operators typically blend used powder with fresh powder. The **refresh ratio** (fraction of fresh powder in the blend) and the sieving of used powder are set from the powder supplier's guidance and the operator's testing. [Unverified] Recommended refresh ratios differ between materials, machine suppliers and quality requirements, so use the supplier's data rather than a generic figure.

### Layer Spreading

A uniform, well-packed layer is a prerequisite for a good laser pass. Common spreading approaches:

| Method | Description | Notes |
| --- | --- | --- |
| **Counter-rotating roller** | Roller spins against its travel direction, pushing and smoothing powder | Common in classic SLS systems |
| **Blade (doctor blade)** | A fixed blade sweeps across the bed | Simple, sensitive to particle size and part collisions |
| **Vibrating or oscillating blade** | Added vibration improves flow | Can improve compaction |
| **Dosing hopper and recoater** | Powder dropped from above | Common in newer systems |

Typical recoating issues:

- Parts curling upward can be hit by the recoater, causing a crash or a streak.
- Poor flow causes striations or voids in the layer.
- Compaction forces from a roller can shift parts or disturb the layer below.
- Temperature differences between the new powder and the bed can create thermal gradients.

### Scan Strategy

| Element | Purpose |
| --- | --- |
| **Contour scan** | Traces the part outline, improving edge definition and surface finish |
| **Hatch (fill) scan** | Fills the interior with parallel vectors at spacing $h$ |
| **Hatch rotation between layers** | Rotating the hatch direction layer to layer averages directional effects and avoids weak planes |
| **Scan sectors or islands** | Breaks large areas into smaller zones to manage heat build-up and distortion |
| **Beam offset compensation** | Shifts the contour inward by roughly the beam radius so that the fused outline matches the design |
| **Skywriting and jump delays** | Handle mirror acceleration so that energy is not over-deposited at the ends of vectors |
| **Multiple passes or edge parameters** | Different power and speed at edges to tune surface quality |

Scan time per layer is rarely the main time driver. A rough estimate of scan time for one layer is:

$$t_{scan} \approx \frac{A_{layer}}{h\,v}$$

where $A_{layer}$ is the total fused area in the layer. For $A_{layer} = 2000$ mm², $h = 0.25$ mm and $v = 5000$ mm/s:

$$t_{scan} \approx \frac{2000}{0.25 \times 5000} = 1.6\ \text{s}$$

This excludes jump moves between vectors. A 100 mm tall build at $t = 0.1$ mm needs $100/0.1 = 1000$ layers. If recoating, heating and waiting take around 20 s per layer in total (an assumed figure), the build time is about $1000 \times 22 \approx 22{,}000$ s, or roughly 6 hours, and the laser scanning contributes only a small share. [Inference] Build time in SLS is mostly set by build height and per-layer recoat and thermal overhead rather than by the laser scanning, which is why packing many parts into one build volume is economical.

### Dimensional Behavior

| Effect | Cause | Mitigation |
| --- | --- | --- |
| **Shrinkage** | Crystallization and cooling contract the polymer, and densification closes pores | Per-axis scale compensation derived from test builds |
| **Growth (XY and Z)** | Heat spreading fuses powder just outside the intended outline | Beam offset, lower energy at edges, careful parameters |
| **Warping and curling** | Differential cooling and crystallization | Stable bed temperature, good part orientation, avoid large flat sections with thick-thin transitions, slow cool-down |
| **Position-dependent variation** | Thermal non-uniformity across the bed | Calibration, balanced bed layout, thermal monitoring |
| **Z-height variation** | Powder compaction and layer-thickness error | Check recoating and platform motion |

Scale compensation uses the ratio $s = L_{nom}/L_{meas}$ for each axis measured on a calibration part that has been through the whole process. [Unverified] Shrinkage values for PA12 in SLS are commonly reported in the low single-digit percent range and often differ between XY and Z, so they must be measured for the machine, powder blend and parameter set in use.

### Cooling

After the last layer, the powder cake cools slowly. Rapid cooling can cause warping, internal stress and uneven crystallization. The cooling time depends on cake size and chamber design, and can range from hours to a full day for large builds. [Unverified] Some systems include active cooling or removable build modules to free the printer for the next build, and the cooling schedule should follow the manufacturer's specification.

### Post-Processing Overview

- **Depowdering:** brushing, compressed air or media blasting to remove loose powder.
- **Powder recovery:** sieving, then blending with fresh powder.
- **Surface finishing:** bead blasting, tumbling, vibratory polishing or chemical vapor smoothing.
- **Dyeing and coating:** dye baths, spray paints or sealants for color and reduced absorption.
- **Machining and assembly:** drilling, tapping or inserts.

### Properties and Characteristics

| Aspect | Typical behavior |
| --- | --- |
| **Density** | [Unverified] Typically a high fraction of the bulk polymer density (often reported in the mid-90% range) with residual porosity |
| **Strength and stiffness** | Reasonable for functional parts, but lower in Z than in X and Y |
| **Elongation** | Strongly affected by porosity and powder aging |
| **Surface** | Slightly rough and grainy, from partially fused particles |
| **Geometry** | Complex shapes, internal channels and nested assemblies are possible because the powder supports the part |
| **Isotropy** | Better than many layer-based processes but still anisotropic |

### Material Overview

| Material | Notes |
| --- | --- |
| **PA12** | The standard choice, with a wide processing experience base and good balance of properties |
| **PA11** | Often a more ductile polyamide, partly bio-based in some commercial grades |
| **Glass-, carbon- or mineral-filled polyamides** | Higher stiffness, lower elongation, often abrasive to recoaters |
| **Flame-retardant grades** | Used for specific industries |
| **TPU and PEBA** | Flexible, elastomeric parts |
| **PP** | Chemical resistance and lightness, with different shrinkage and crystallization behavior |
| **PEEK, PEKK** | High-performance, need high-temperature machines |
| **Polystyrene** | Low strength, mostly for patterns |

### Safety

- **Laser radiation:** The process uses an enclosed, interlocked high-power laser. Never defeat interlocks, and follow the manufacturer's laser safety rules and training.
- **Combustible dust:** Fine polymer powder suspended in air can ignite or explode. Control dust, avoid ignition sources, ground equipment and use extraction rated for combustible dust. Follow local regulations and the powder's safety data sheet (SDS).
- **Static electricity:** Powder handling can generate static charge. Use grounded equipment and appropriate clothing as the manufacturer advises.
- **Inhalation:** Fine powder can irritate the respiratory tract. Use respiratory protection and extraction as specified by the SDS and workplace rules.
- **Skin and eyes:** Wear gloves and eye protection when handling powder and during depowdering.
- **Hot surfaces and parts:** The chamber and powder cake remain hot for hours. Allow cooling and use thermal protection.
- **Inert gas:** Nitrogen displaces oxygen and can cause asphyxiation in poorly ventilated spaces. Ensure ventilation and follow gas safety rules.
- **Slip hazard:** Spilled powder makes floors slippery. Clean spills promptly.
- **Fume and decomposition products:** Overheated polymer can release irritating fumes. Maintain extraction and avoid overheating.
- **Waste:** Dispose of unusable powder according to the SDS and local regulations.

### Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| **Parts curl up at corners** | Bed too cold, uneven temperature, large flat sections | Check bed and surface temperature, adjust orientation, tune pre-heat |
| **Recoater streaks or crashes** | Curled parts, poor powder flow, contamination | Fix curl, sieve powder, check recoater edge and powder moisture |
| **Weak or brittle parts** | Low energy density, porosity, aged powder | Raise energy within the process window, increase fresh powder fraction |
| **Orange-peel surface** | High-viscosity aged powder, low melt flow | Increase refresh ratio, adjust temperature or energy |
| **Excess powder caking on parts** | Bed too hot, too much energy, long hot time | Lower bed temperature or energy, check cooling |
| **Parts oversize with rounded details** | Heat spreading and over-exposure | Reduce energy, apply beam offset |
| **Parts undersize** | Shrinkage, low density | Apply per-axis scale compensation |
| **Layer delamination** | Insufficient energy or temperature, contamination between layers | Check energy density, bed temperature and powder cleanliness |
| **Yellowing of powder or parts** | Oxidation from oxygen and heat | Improve inert atmosphere, lower hold temperature, replace powder |
| **Clumps or lumps in the powder** | Moisture, overheated feed, contamination | Dry or replace powder, check feed heater |
| **Position-dependent quality** | Thermal gradients, laser or optical non-uniformity | Calibrate, check heaters, optics and laser power at the bed |
| **Warping on cool-down** | Cooling too fast or uneven | Slow the cool-down, support the build, adjust layout |
| **Inconsistent results between builds** | Powder batch, humidity, parameter drift | Log powder batches, control storage and recalibrate regularly |
| **Visible scan lines or banding** | Hatch spacing too large, low overlap | Reduce hatch spacing, check beam size |

### Practical Worked Example: Setting Up a New Polyamide Powder

1. **Characterize the powder.** Run DSC to find $T_{m,onset}$ and $T_{c,onset}$, and compute $\Delta T_{sw}$. Measure particle size distribution, bulk and tapped density, and moisture content.
2. **Check the supplier datasheet** for recommended bed temperatures, refresh ratio and storage conditions, and treat them as the primary reference.
3. **Dry the powder** if the supplier advises it, and load it into the feed system.
4. **Set the bed temperature** within the sintering window, starting conservatively below the melting onset.
5. **Print a test build** at a bracket of energy densities, with a mix of features such as thin walls, small holes, flat plates and tensile bars in several orientations and positions.
6. **Inspect and measure.** Evaluate density, surface quality, strength, dimensions and curl. Compare parts at different positions on the bed.
7. **Adjust one variable at a time.** Tune bed temperature, then energy density, then beam offset, and finally scale factors.
8. **Define the powder refresh strategy** with an aging study across several reuse cycles, tracking viscosity indicators, color and mechanical properties.
9. **Lock and log the parameter set,** including powder lot, humidity, machine state and results.

**Key Points**

- SLS builds parts by spreading thin powder layers and using a scanned laser to melt or sinter the cross-section of each layer, with unfused powder acting as support.
- The process is governed by thermal management: the bed is held just below the melting onset so the laser only needs to supply a small additional amount of energy.
- For semi-crystalline polymers, the bed temperature must lie inside the sintering window between the onset of melting and the onset of crystallization, to avoid both curl and powder clumping.
- A CO₂ laser is the classic energy source because polymers absorb strongly at 10.6 µm.
- Energy density ($E_v = P/(v\,h\,t)$) is a useful screening metric, but power, speed, hatch spacing and layer thickness interact, so tuning requires test builds.
- Heat conducts much farther than the beam moves during the dwell time, so melting and coalescence continue after the laser passes, and heat spreading causes dimensional growth.
- Coalescence follows viscous flow: higher viscosity and larger particles slow it, which is why aged powder gives rougher surfaces and weaker parts.
- Powder properties (size distribution, shape, flow, moisture, aging) strongly affect recoating quality and part properties, and a managed refresh strategy keeps results stable.
- Build time is dominated by build height and per-layer overhead rather than laser scanning, so efficient nesting of many parts improves throughput.
- Safety hazards include enclosed laser radiation, combustible dust, static, inhalation, hot surfaces and inert gas asphyxiation.
- Numerical values in this reference, such as temperatures, viscosities, thermal properties and refresh ratios, are illustrative starting points, and the powder supplier's datasheets and machine documentation are the authoritative sources.

**Conclusion**

Selective laser sintering turns thermoplastic powder into functional parts by combining a precisely controlled heated powder bed with a rapid, localized laser pass. The process works because the bed temperature, laser energy, powder properties and cooling are balanced so that the powder melts and coalesces where scanned but remains loose elsewhere, and so that crystallization is delayed until the part is built. Understanding the sintering window, the timescales of heating and coalescence, the effect of powder aging and the interplay of laser parameters gives a practical basis for tuning the process, diagnosing defects and producing repeatable parts. Calibration against measured parts, together with supplier and machine guidance, remains essential.

**Related Topics**

- Powder properties, flowability and reuse strategies
- Sintering window, DSC analysis and thermal characterization
- Laser systems, beam delivery and scan strategies
- Thermal management, preheating and cooling in powder bed fusion
- Multi Jet Fusion and high speed sintering compared with SLS
- Material systems: polyamides, elastomers and high-performance polymers
- Part orientation, nesting and build layout in powder bed fusion
- Post-processing: depowdering, surface finishing and dyeing
- Dimensional compensation and accuracy in powder bed fusion
- Safety and combustible dust management in powder handling