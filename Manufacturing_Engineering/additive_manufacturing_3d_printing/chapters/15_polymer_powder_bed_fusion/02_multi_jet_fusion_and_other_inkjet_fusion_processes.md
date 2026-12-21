## Multi Jet Fusion and Other Inkjet Fusion Processes


### Prerequisites

Each prerequisite below is a concept this reference builds on.

- **Powder bed fusion (PBF):** A family of additive manufacturing processes in which a thin layer of powder is spread over a build area, a heat source selectively fuses the cross-section of the part, and the platform lowers so the next layer can be spread. Unfused powder stays in place and supports the part.
- **Selective laser sintering (SLS):** A polymer powder bed fusion process in which a scanned laser heats powder that is held just below its melting point. The laser delivers all of the fusing energy, point by point.
- **Thermoplastic polymer and the sintering window:** A thermoplastic softens on heating and re-solidifies on cooling. For semi-crystalline polymers such as polyamide 12 (PA12), the powder bed must be kept between the onset of crystallization on cooling ($T_{c,onset}$) and the onset of melting on heating ($T_{m,onset}$). The gap between them is the sintering window:

$$\Delta T_{sw} = T_{m,onset} - T_{c,onset}$$

- **Thermal radiation absorption:** Surfaces absorb and emit infrared (IR) radiation. A dark, absorbing surface heats far faster under an IR lamp than a light, reflective one. The absorbed power per unit area is $q_{abs} = \alpha \cdot q_{inc}$, where $\alpha$ is the absorptivity (between 0 and 1) and $q_{inc}$ is the incident radiant flux.
- **Inkjet printing:** Tiny droplets of liquid, typically picoliters in volume, are ejected from many nozzles on a printhead onto a surface. Thermal inkjet heads vaporize a small amount of liquid to push out a droplet, and piezoelectric heads use a voltage-driven actuator.
- **Terms used below:**
  - *Fusing agent:* a liquid containing an infrared-absorbing additive, printed onto powder to make it absorb more energy.
  - *Detailing agent:* a liquid printed at part boundaries to reduce heating and sharpen edges.
  - *Voxel:* a three-dimensional pixel, the smallest addressable volume of the build.
  - *Contone:* continuous-tone data in which each pixel carries a gray level, here used to set droplet density.

We need these first because inkjet fusion processes replace the laser's point-by-point heating with a different question: can a printhead write an absorbing pattern onto a whole layer at once, so that a single sweep of a lamp melts exactly the printed regions and nothing else?

### What Inkjet Fusion Is

**Inkjet fusion** (also called inkjet-based or area-wise powder bed fusion) is a family of polymer powder bed processes in which printheads deposit liquid agents onto a powder layer, and a broad energy source then heats the whole layer. Printed regions absorb much more energy than unprinted powder, so only the printed cross-section melts.

| Aspect | Laser SLS | Inkjet fusion |
| --- | --- | --- |
| **Energy delivery** | Focused laser, point by point | Broad lamp or heater, whole layer at once |
| **Selectivity** | Set by where the beam scans | Set by where agent is printed |
| **Throughput driver** | Scan speed and fused area | Printhead and lamp carriage sweep, largely independent of fused area |
| **Material absorbing the energy** | The polymer powder itself, at 10.6 µm for CO₂ lasers | Absorber in the printed agent, usually at IR or near-IR wavelengths |
| **Typical resolution control** | Spot size and beam offset | Droplet size, printhead resolution and detailing agent |

[Inference] Because the fusing energy is applied to an entire layer rather than along scan vectors, build time in inkjet fusion tends to depend mainly on the number of layers and the carriage sweep time, and much less on how much area is fused in each layer. This favors dense packing of many parts per build.

### Process Families

Several commercial and research processes belong to this family. They share the idea of "print agent, then heat" but differ in what the agent does.

| Process | Agent function | Energy source | Notes |
| --- | --- | --- | --- |
| **Multi Jet Fusion (MJF)** | Fusing agent absorbs energy, detailing agent cools edges | Broad IR (near-IR) fusing lamps | Developed by HP. Dual-agent approach with voxel-level control |
| **High Speed Sintering (HSS)** | Radiation-absorbing ink on powder | IR lamp passed over the layer | Developed at Loughborough University in the early 2000s. [Unverified] Later commercial development was by other companies |
| **Selective Absorption Fusion (SAF)** | Absorbing fluid, area-wise fusing | IR lamp | Developed by Stratasys. Uses a reusable powder strategy aimed at production |
| **Selective Inhibition Sintering (SIS)** | Inhibitor printed where fusion is *not* wanted | Heat applied to the whole layer | Reverse logic: the inhibitor stops particles bonding in the unwanted region, then the part is cut from the surrounding mass. Primarily a research concept |
| **Binder-based powder processes (for contrast)** | Binder glues powder, not heat | None during print | Binder jetting, which is a separate process family without heat-driven fusion during printing |

[Unverified] Commercial names, ownership and product lines in this field change over time, so confirm current system details with the vendor.

### Multi Jet Fusion (MJF)

#### Process Cycle

```mermaid
flowchart TD
    A[Spread thin powder layer] --> B[Pre-heat layer with lamp or heaters]
    B --> C[Carriage sweeps: printheads deposit fusing and detailing agents]
    C --> D[Fusing lamp passes over the layer]
    D --> E[Printed region absorbs energy and melts]
    E --> F{More layers?}
    F -- Yes --> G[Lower build platform]
    G --> A
    F -- No --> H[Cool build unit]
    H --> I[Remove powder cake]
    I --> J[Depowder, bead blast and recover powder]
```

1. **Recoat.** A recoater spreads a thin layer of powder across the build area.
2. **Pre-heat.** Heaters bring the surface close to a temperature just below the melting onset.
3. **Print agents.** A carriage carrying printheads moves across the layer and deposits fusing agent where the part cross-section lies, and detailing agent at boundaries and where thermal control is needed.
4. **Fuse.** The carriage also carries fusing lamps. As it moves, the lamps heat the entire layer. Powder with fusing agent absorbs strongly and melts, and unprinted powder absorbs little and stays loose.
5. **Repeat.** The platform lowers and the cycle continues.
6. **Cool and unpack.** The build unit is cooled, and the powder cake is moved to a processing station.

#### The Two Agents

| Agent | Function | Mechanism |
| --- | --- | --- |
| **Fusing agent** | Increases energy absorption | Contains an IR-absorbing colorant. [Unverified] Commercial fusing agents are commonly described as carbon-black-based, which gives parts a gray color |
| **Detailing agent** | Reduces unwanted heating at edges | Printed around contours and in thin features. Its effect is thermal: it cools the powder or reduces absorption, thereby limiting thermal bleed into adjacent unfused powder |

The result is two competing influences on every voxel. The fusing agent raises the temperature, and the detailing agent suppresses it. Placing detailing agent in a thin ring just outside the part contour sharpens the boundary between fused and unfused regions.

#### Voxel-Level Control

An MJF-type printhead can deposit different amounts of agent at every voxel, so the process behaves as if the layer had a continuous "heat map." Beyond simple on/off fusion, this allows:

- **Density of agent** (droplet count per area) to tune energy absorption across a layer.
- **Selective contone control** to modify thermal behavior inside a single part, for example to vary local properties.
- **Boundary shaping** to compensate for thermal growth.
- **Additional agents or colors** where the platform supports them. [Unverified] Some systems have been described as supporting color agents or functional agents, but availability depends on the machine generation.

#### Energy Balance

The energy that reaches the powder per unit area during one lamp pass is roughly:

$$H_{abs} = \alpha_{eff}\,\frac{q_{lamp}\,w_{lamp}}{v_c}$$

where $q_{lamp}$ is the lamp irradiance at the powder surface, $w_{lamp}$ is the width of the illuminated strip along the direction of travel, $v_c$ is the carriage speed, and $\alpha_{eff}$ is the effective absorptivity of the printed or unprinted region. The ratio $w_{lamp}/v_c$ is the exposure time at each point.

**Worked example (assumed values for illustration).** Take $q_{lamp} = 5\ \text{W/cm}^2$, $w_{lamp} = 3$ cm and $v_c = 30$ cm/s, so the exposure time is $3/30 = 0.1$ s. Assume $\alpha_{eff} = 0.85$ for powder with fusing agent and $\alpha_{eff} = 0.15$ for bare powder:

$$H_{printed} = 0.85 \times 5 \times 0.1 = 0.425\ \text{J/cm}^2$$



$$H_{bare} = 0.15 \times 5 \times 0.1 = 0.075\ \text{J/cm}^2$$

The printed region receives about $0.425/0.075 \approx 5.7$ times more absorbed energy than bare powder. This ratio, called the **absorption contrast**, is what makes the process selective. If the bed sits close enough to the melting onset, the extra energy takes the printed region across the melting point while bare powder stays below it. These numbers illustrate the idea and do not represent any specific machine.

A simple temperature-rise estimate for a thin powder layer of thickness $t$, treating the absorbed energy as heating the layer uniformly with no losses, is:

$$\Delta T \approx \frac{H_{abs}}{\rho_b\, c_p\, t}$$

where $\rho_b$ is bulk powder density and $c_p$ is specific heat. With $\rho_b = 0.45$ g/cm³, $c_p = 2$ J/(g·K) and $t = 0.008$ cm (an 80 µm layer):

$$\Delta T_{printed} \approx \frac{0.425}{0.45 \times 2 \times 0.008} = \frac{0.425}{0.0072} \approx 59\ \text{K}$$



$$\Delta T_{bare} \approx \frac{0.075}{0.0072} \approx 10\ \text{K}$$

[Inference] This idealized estimate ignores heat conduction to the layers below, latent heat of fusion, reflection and cooling by the gas flow, so real temperature rises are smaller and more spread out. It still shows why a pre-heated bed needs only a modest temperature boost to separate printed from unprinted regions, and why the contrast in absorptivity matters more than the absolute lamp power.

#### Thermal Management

Thermal control is central in MJF-type processes, and the process stages are managed as separate temperature zones:

| Zone | Purpose |
| --- | --- |
| **Feed or dosing powder** | Powder is pre-warmed so fresh layers do not chill the bed |
| **Pre-heat stage** | Brings the surface close to the target below $T_{m,onset}$ |
| **Fusing stage** | Lamp adds the energy needed to melt printed regions |
| **Bed and chamber** | Maintain the bulk temperature inside the sintering window |
| **Cool-down** | Slow, controlled cooling to limit warping and tune crystallization |

Because the agent is liquid, it also changes the local thermal state of the powder by evaporative cooling and by adding thermal mass. Both effects must be accounted for in agent placement and amount. [Unverified] Specific temperature setpoints and agent volumes are proprietary to each system and powder, and are not publicly specified in full.

#### Cooling and Unpacking

After the build, the powder cake still holds a lot of heat. Cooling rate affects warping, crystallinity and dimensional stability, since rapid cooling can leave residual stress and slow cooling lets crystallinity develop more fully. [Unverified] Some MJF systems use a removable build unit and a separate processing station, so the printer can start another build while the first cools, and the cooling schedule is set by the manufacturer.

After cooling:

1. **Unpack** the powder cake and separate the parts.
2. **Depowder** with brushing, compressed air or a vacuum.
3. **Bead blast** to remove adhered powder and improve surface uniformity.
4. **Recover and reuse powder** by sieving and blending with fresh powder.
5. **Optional finishing:** dyeing, tumbling, vapor smoothing or coating.

#### Powder and Material Considerations

- **Polyamides are the core material family.** PA12 is the most common, with PA11 and glass-filled polyamides also widely used. Thermoplastic polyurethane (TPU) and polypropylene (PP) are available for some systems.
- **Powder reuse is process-critical.** Powder that stays hot in the chamber ages, so supplier guidance sets the blend of fresh and used powder (the refresh ratio). [Unverified] Some inkjet fusion systems advertise high reuse rates, and the achievable ratio depends on material, machine and quality needs.
- **Particle characteristics** such as size distribution, shape, flow and moisture content affect recoating and layer density, as in laser SLS.
- **Agent compatibility.** The printed agent interacts with the powder, so powder and agent are normally qualified as a matched system. Using non-qualified powder can change absorption, wetting and part quality.

### High Speed Sintering (HSS)

High Speed Sintering uses an inkjet printhead to print a **radiation-absorbing material (RAM)** ink onto the powder, then an IR lamp sweeps the layer. It is the clearest example of the original "print absorber, then flood-heat" idea.

| Step | Description |
| --- | --- |
| 1 | Spread powder layer, pre-heat to just below melting |
| 2 | Printhead prints RAM ink in the cross-section |
| 3 | IR lamp sweeps the whole layer |
| 4 | Inked powder absorbs the IR and melts, bare powder stays loose |
| 5 | Lower platform and repeat |

Features of the HSS concept:

- **Absorption contrast** is the selection mechanism, as in MJF. Carbon-black-like pigments in the ink are a standard way to raise absorption of a near-IR lamp.
- **Elastomers and polyamides** have been demonstrated as suitable materials. [Unverified] Process papers have discussed processing of thermoplastic polyurethane in particular, because a lamp-based approach suits materials whose processing window is difficult for a laser.
- **Part color** follows the absorber color, so parts tend to be dark.

[Inference] A key attraction of the HSS concept is that the throughput does not depend on the fused area, which is the same advantage claimed for MJF, since the lamp sweeps the entire layer in one pass.

### Selective Absorption Fusion (SAF)

Selective Absorption Fusion is an area-wise process that prints an absorbing fluid and uses an IR energy source to fuse the printed region.

- **Production focus:** the process was positioned for repeatable, high-volume part production, often with a reusable powder strategy.
- **Material:** polyamide-based powders such as PA11 are commonly cited. [Unverified] Exact material offerings and specifications depend on the vendor and change with product releases.
- **Architecture:** a powder spreading system, printheads delivering the absorbing fluid and an IR heating system, similar in principle to the other inkjet fusion processes.

Because of the similarity in physics, tuning approaches described for MJF and HSS (absorption contrast, thermal management inside the sintering window, careful agent placement and slow cooling) also apply here.

### Selective Inhibition Sintering (SIS)

SIS flips the logic of the other processes.

| Feature | Description |
| --- | --- |
| **What is printed** | An *inhibitor* that prevents sintering, printed in the regions that should **not** fuse |
| **What heats the layer** | A broad heater passes over the whole layer, fusing every unprinted region |
| **Result** | The part is a fused mass that includes the part and the inhibited boundary |
| **Part release** | The inhibited powder along the part outline stays loose, so the part separates from the surrounding block |

[Inference] Because inhibitor is printed only along contours (and not across all of the part's area), the volume of liquid printed per layer can be small, and the bulk of the part inherits the broadly applied heat. The trade-off is that the whole fused block is made, including material that is not part of the finished object, and releasing parts from the block is a manual step. SIS has mostly appeared as a research concept rather than a widely used industrial system.

### Comparison of Inkjet Fusion Variants

| Feature | MJF | HSS | SAF | SIS |
| --- | --- | --- | --- | --- |
| **What is printed** | Fusing and detailing agents | RAM ink | Absorbing fluid | Inhibitor |
| **Selection logic** | Absorb where part is, cool at edges | Absorb where part is | Absorb where part is | Block fusion where part is not |
| **Energy source** | Broad IR lamps | IR lamp | IR source | Broad heater |
| **Typical materials** | PA12, PA11, filled PA, TPU, PP | PA, TPU (research and development) | PA11 and similar | Polyamides (research) |
| **Edge definition control** | Detailing agent | Ink placement and thermal control | Fluid placement and thermal control | Inhibitor line placement |
| **Maturity** | Commercial | Commercial development and research | Commercial | Research concept |

[Unverified] The maturity and availability entries in this table reflect general public information and may differ from the current market. Check with vendors.

### Comparison with Laser SLS

| Aspect | Inkjet fusion | Laser SLS |
| --- | --- | --- |
| **Throughput versus fused area** | Mostly independent of fused area per layer | Scan time grows with fused area, though per-layer overhead often dominates |
| **Resolution control** | Droplet size and detailing agent | Spot size and beam offset |
| **Surface appearance** | Often smoother and more uniform, from fine, voxel-level control. [Unverified] Depends on material and settings | Slightly grainy from partially fused particles |
| **Part color** | Set by agent color, typically gray or black for carbon-based fusing agent | Natural powder color, with dye possible afterward |
| **Material range** | Limited to powders qualified with the agents | Broader open-parameter material range in many systems |
| **Parameter openness** | Often closed, vendor-qualified material and agent sets | Often more open parameter control, depending on machine |
| **Consumables** | Powder, agents, printheads, lamps | Powder, laser, optics |
| **Energy delivery** | Lamp, indirect through absorbers | Laser, direct |

[Inference] Neither approach is categorically better. Inkjet fusion is attractive for batch production of many small and medium parts, and laser SLS is attractive where open material development, specialty polymers or high-temperature materials are needed.

### Printhead and Agent Considerations

#### Printhead Technology

- **Thermal inkjet heads** are compact, low-cost and common in agent deposition, and they can pack many nozzles at high resolution.
- **Piezoelectric heads** tolerate a wider range of fluids, including particle-laden inks, but are typically larger.
- **Nozzle count and swath width** set how much of the build width a single pass covers, and so the passes per layer.
- **Resolution** is expressed as dots per inch (dpi), and the drop volume is usually a few picoliters.

Agent volume delivered per unit area depends on drop volume and drop density:

$$V_A = n_d\,V_d$$

where $n_d$ is the number of drops per unit area and $V_d$ is the volume per drop.

**Worked example (assumed values).** At a resolution of 1200 × 1200 dpi, the pixel pitch is $25.4/1200 = 0.0212$ mm, so a pixel area is $4.48\times10^{-4}$ mm². One drop of 9 pL ($9\times10^{-9}$ cm³ = $9\times10^{-6}$ mm³) per pixel gives:

$$V_A = \frac{9\times10^{-6}\ \text{mm}^3}{4.48\times10^{-4}\ \text{mm}^2} \approx 0.020\ \text{mm}$$

That is equivalent to a liquid film about 20 µm thick if all droplets were spread flat, compared with a powder layer of about 80 µm. It shows that the liquid is a significant fraction of the layer volume, so the agent's wetting, spreading and evaporation matter to the thermal budget and to powder-bed disturbance. The numbers are illustrative only.

#### Agent Formulation Challenges

| Challenge | Why it matters |
| --- | --- |
| **Jetting reliability** | Nozzles must not clog, and absorber particles must stay dispersed |
| **Wetting and penetration** | Drops must wet the powder and penetrate to the required depth without flooding |
| **Evaporation and drying** | Liquid must leave the powder during heating, and it affects local temperature |
| **Absorber stability** | The absorbing pigment must survive heat and hold its absorption |
| **Residue** | Carrier components can leave residue inside the part or in recovered powder |
| **Powder contamination** | Agent drift or splatter can contaminate unfused powder and shift reuse behavior |

### Dimensional Accuracy and Surface Quality

| Factor | Effect | Mitigation |
| --- | --- | --- |
| **Thermal bleed** | Heat conducts from the fused region into neighboring powder, so parts grow beyond the printed outline | Detailing agent at contours, compensation in build preparation |
| **Droplet spreading and satellite drops** | Agent spreads laterally in powder, blurring edges | Agent formulation, drop placement strategy |
| **Shrinkage** | Crystallization and densification contract the part | Per-axis scale compensation from test builds |
| **Warping** | Uneven cooling and heat gradients | Controlled cooling, even part layout, avoiding thick-thin junctions |
| **Positional variation** | Non-uniform lamp or bed temperature across the bed | Calibration, thermal monitoring, balanced nesting |
| **Anisotropy** | Interlayer bonding is not identical to in-plane bonding | Orientation selection based on load direction |

Scale compensation per axis follows the same expression used in other processes:

$$s_{axis} = \frac{L_{nom}}{L_{meas}}$$

[Unverified] Typical shrinkage and growth values for polyamide parts in inkjet fusion systems vary by machine, material and settings, so they must be measured on calibration builds and not assumed.

### Design Considerations

| Guideline | Reason |
| --- | --- |
| **Provide escape holes for hollow parts** | Loose powder trapped in cavities cannot be removed otherwise, and holes should be large enough for depowdering tools |
| **Mind minimum wall thickness and feature size** | Very thin walls can be fragile, and very small gaps can fuse shut by thermal bleed |
| **Keep wall thickness reasonably uniform** | Reduces differential cooling and warp |
| **Allow clearance between moving parts** | Thermal growth can close small gaps, so clearances must be set from test data |
| **Nest efficiently** | Packing many parts per build amortizes the per-layer overhead and cooling time |
| **Consider orientation** | Affects surface appearance, strength anisotropy, dimensional accuracy and the number of layers |
| **Avoid large flat areas parallel to the layer plane where possible** | Reduces warp risk |
| **Design for the depowder step** | Include handling features and avoid deep, narrow channels |

Support structures are not normally needed, because the surrounding powder supports overhangs, which allows nested assemblies and complex internal channels.

### Build Preparation and Packing

Build preparation software typically:

1. **Places and orients** parts in the build volume.
2. **Slices** the geometry into layers.
3. **Generates agent maps** (which voxels get fusing agent, detailing agent or both), often as contone data.
4. **Applies compensation** for scale, thermal growth and other measured effects.
5. **Estimates build time and powder usage.**

**Packing density** is the fraction of build volume occupied by parts:

$$\phi_{pack} = \frac{V_{parts}}{V_{build}}$$

**Worked example.** Suppose parts occupy 2.1 L in a build envelope of 15 L:

$$\phi_{pack} = \frac{2.1}{15} = 0.14 = 14\%$$

[Inference] Because layer count sets most of the build time in an area-wise process, raising $\phi_{pack}$ at constant build height increases parts per hour almost directly. Excessive packing density can hinder cooling and depowdering, and cause thermal interactions between neighboring parts, so spacing rules from the manufacturer should be followed.

### Safety

- **Combustible dust:** Fine polymer powder suspended in air can ignite or explode. Control dust, remove ignition sources, ground equipment and use extraction rated for combustible dust, following the powder's safety data sheet (SDS) and local regulations.
- **Powder inhalation and skin contact:** Wear respiratory protection, gloves and eye protection during unpacking and depowdering, as the SDS requires.
- **Static electricity:** Powder handling generates static. Use grounded equipment and conductive flooring or footwear as advised.
- **Chemical agents:** Fusing and detailing agents are liquids that may be irritants. Handle cartridges with gloves and follow the SDS for storage, spills and disposal.
- **IR lamps and hot surfaces:** The lamps are intense heat and light sources, and the chamber and powder cake stay hot for hours. Use interlocks and wait for cool-down.
- **Optical radiation:** Do not defeat enclosures that shield the lamps. Intense IR and visible light can injure eyes.
- **Inert gas:** Where nitrogen or another inert gas is used, ensure ventilation to avoid asphyxiation.
- **Slip hazard:** Spilled powder makes floors slippery.
- **Waste:** Dispose of used powder, agent containers and filters according to the SDS and local regulations.

### Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| **Parts oversize with rounded details** | Excess thermal bleed | Increase detailing agent at contours, check lamp energy and bed temperature |
| **Small holes or gaps fused shut** | Thermal bleed or agent spreading | Enlarge design clearances, adjust detailing, review spacing |
| **Weak or brittle parts** | Under-fusion, aged powder, low agent coverage | Check energy, agent coverage and powder refresh ratio |
| **Rough or pitted surface** | Aged powder, agent drying issues | Increase fresh powder fraction, check drying conditions |
| **Warping or curling** | Uneven cooling, thermal gradients | Slow cool-down, even part layout, avoid thick-thin junctions |
| **Bands or streaks in parts** | Clogged nozzles, uneven agent delivery | Run printhead maintenance, nozzle checks and replacement |
| **Powder sticking heavily to parts** | Over-heating, excess agent | Reduce energy or agent, review bed temperature |
| **Position-dependent quality** | Non-uniform lamp or bed temperature | Calibrate and service heating elements |
| **Layer delamination** | Insufficient fusing energy or contamination | Check lamp output, agent coverage and powder cleanliness |
| **Part color uneven or blotchy** | Uneven agent deposition or thermal history | Check printhead alignment and calibration, review part orientation |
| **Recoater streaks or crashes** | Curled parts, powder flow issues, moisture | Fix curl, sieve powder, check powder dryness |
| **Dimensional drift between builds** | Powder batch, humidity, lamp or printhead ageing | Log batches, recalibrate and replace consumables on schedule |

### Practical Worked Example: Qualifying a Production Part

**Goal:** A batch of 200 small polyamide housings, 60 mm long, with a 0.5 mm clearance snap feature, produced in one build.

1. **Review the material datasheet** for the qualified powder and agent system, and note the recommended refresh strategy.
2. **Orient the parts** so the snap feature lies in the XY plane, where flexural strength is typically better, and large flat faces are tilted slightly if warp is a concern.
3. **Nest the parts** at a packing density within the manufacturer's spacing guidance, keeping neighbors separated enough for cooling and depowdering.
4. **Print a calibration build** with a ladder of clearances (0.2, 0.3, 0.4, 0.5, 0.6 mm), a flat plate, a tensile bar set in three orientations and a dimensional block, in several locations across the bed.
5. **Cool, unpack, depowder and bead blast** using the production procedure.
6. **Measure** dimensions in each axis, the clearance ladder, the plate flatness and the mechanical results. Record positions.
7. **Fit compensation.** Compute per-axis scale factors and choose the clearance that gives the required snap behavior.
8. **Apply compensation** in build preparation, then print a pilot build and verify.
9. **Lock the process.** Record powder lot, refresh ratio, humidity, machine state and results, and set a schedule for recalibration and printhead service.

```mermaid
flowchart TD
    A[Define part requirements] --> B[Select qualified powder and agent set]
    B --> C[Orient and nest parts]
    C --> D[Print calibration build with test features]
    D --> E[Cool, unpack, depowder, bead blast]
    E --> F[Measure dimensions, clearances and properties]
    F --> G{Within tolerance across bed?}
    G -- No --> H[Adjust compensation, spacing or orientation]
    H --> C
    G -- Yes --> I[Print pilot build]
    I --> J[Verify and lock process, log batches]
    J --> K[Recalibrate on powder, agent or hardware change]
```

### Illustration of the Absorption Contrast Principle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" role="img">
<title>Inkjet Fusion Absorption Contrast (svg_diagram)</title>
<text x="360" y="20" font-size="14" text-anchor="middle" fill="currentColor">Inkjet Fusion Absorption Contrast (svg_diagram)</text>
<rect x="40" y="40" width="640" height="14" rx="3" fill="#e8892b" fill-opacity="0.45" stroke="#b3541e" stroke-width="2" />
<text x="360" y="68" font-size="11" text-anchor="middle" fill="currentColor">Fusing lamp sweeps the whole layer</text>
<line x1="150" y1="78" x2="150" y2="150" stroke="#e8892b" stroke-width="2" />
<line x1="360" y1="78" x2="360" y2="150" stroke="#e8892b" stroke-width="2" />
<line x1="570" y1="78" x2="570" y2="150" stroke="#e8892b" stroke-width="2" />
<rect x="40" y="150" width="640" height="60" fill="#cfe8fa" fill-opacity="0.6" stroke="#2a5c99" stroke-width="2" />
<rect x="260" y="150" width="200" height="60" fill="#555555" fill-opacity="0.75" stroke="#222222" stroke-width="2" />
<rect x="240" y="150" width="20" height="60" fill="#4a90d9" fill-opacity="0.45" stroke="#2a5c99" stroke-width="1" />
<rect x="460" y="150" width="20" height="60" fill="#4a90d9" fill-opacity="0.45" stroke="#2a5c99" stroke-width="1" />
<text x="360" y="185" font-size="11" text-anchor="middle" fill="#ffffff">Fusing agent: high absorption, melts</text>
<text x="150" y="185" font-size="11" text-anchor="middle" fill="currentColor">Bare powder: low absorption</text>
<text x="570" y="185" font-size="11" text-anchor="middle" fill="currentColor">Bare powder: low absorption</text>
<text x="250" y="226" font-size="10" text-anchor="middle" fill="currentColor">Detailing agent</text>
<text x="470" y="226" font-size="10" text-anchor="middle" fill="currentColor">Detailing agent</text>
<text x="360" y="262" font-size="11" text-anchor="middle" fill="currentColor">Absorbed energy is much higher where fusing agent is printed</text>
<text x="360" y="280" font-size="11" text-anchor="middle" fill="currentColor">Detailing agent limits heat bleed into the neighboring powder</text>
</svg>

**Key Points**

- Inkjet fusion processes print liquid agents onto a powder layer and then heat the whole layer with a broad energy source, so only the printed region melts.
- Selectivity comes from absorption contrast: a printed absorber raises the absorbed energy in the part cross-section far above that of bare powder.
- Multi Jet Fusion adds a detailing agent that suppresses heating at edges, and voxel-level agent control allows a tunable heat map across each layer.
- High Speed Sintering, Selective Absorption Fusion and Selective Inhibition Sintering share the area-wise concept, with the inhibition process reversing the logic by blocking fusion where the part is not.
- Throughput in area-wise processes depends mainly on layer count and carriage sweep time, so efficient nesting of many parts per build is central to economics.
- The bed must still be held within the sintering window, and thermal management, controlled cooling and powder refresh strategy remain critical, as in laser SLS.
- Thermal bleed, droplet spreading, shrinkage and warping drive dimensional error, and calibration builds with per-axis compensation and clearance ladders are the standard remedy.
- Agent formulation, printhead reliability, wetting and drying behavior are specific technical challenges of inkjet fusion.
- Safety hazards include combustible dust, chemical agents, intense IR lamps, hot powder cakes and inert gas.
- Numerical values in this reference, such as irradiance, absorptivity, drop volume and layer thickness, are illustrative, and vendor documentation is the authoritative source for any specific system.

**Conclusion**

Inkjet fusion replaces the scanned laser of conventional selective laser sintering with a printed absorption pattern and a broad lamp, so that an entire layer is fused in one sweep. The approach works because a printed absorber, and in MJF-type systems a printed cooling agent, create a sharp contrast in absorbed energy between regions that should melt and regions that should stay loose. Good results depend on the same fundamentals as any polymer powder bed process: a bed held inside the sintering window, a well-managed powder reuse strategy, controlled cooling and calibrated compensation. Added to these are the demands of reliable printheads and well-matched agent and powder systems. Understanding the energy contrast, the thermal bleed that limits edge definition and the economics of dense nesting gives a practical basis for qualifying parts and diagnosing defects across the family of inkjet fusion processes.

**Related Topics**

- Selective laser sintering process principles
- Powder properties, flowability and reuse strategies
- Sintering window, DSC analysis and thermal characterization
- Binder jetting compared with inkjet fusion
- Printhead technology, jetting physics and agent formulation
- Thermal management, preheating and cooling in powder bed fusion
- Part orientation, nesting and build layout in powder bed fusion
- Depowdering, bead blasting, dyeing and surface finishing
- Dimensional compensation and accuracy in powder bed fusion
- Safety and combustible dust management in powder handling