## Process Selection Matrix by Material, Accuracy, Speed, Size and Cost


### Overview and Scope

**Process selection** is the decision of which additive manufacturing (AM) route, if any, should make a given part. No single process wins on every criterion, so selection is a constrained multi-criteria decision. Hard requirements (material, envelope, tolerance) remove candidates. Soft objectives (speed, cost, finish) rank the survivors.

Terms used throughout:

- **Process categories.** ISO/ASTM 52900 defines seven. **Material extrusion (MEX)** dispenses material through a nozzle. **Vat photopolymerization (VPP)** cures liquid photopolymer with light. **Powder bed fusion (PBF)** fuses selected regions of a powder bed with thermal energy. **Material jetting (MJ)** deposits droplets of feedstock. **Binder jetting (BJ)** joins powder with a liquid bonding agent. **Directed energy deposition (DED)** fuses material as it is deposited. **Sheet lamination (SL)** bonds sheets into a part. The abbreviations are common shorthand. ISO/ASTM 52900 also defines a finer naming scheme such as PBF-LB/M for laser-based metal PBF (verify against the current edition).
- **Feedstock forms.** Filament, pellet, resin, powder, wire, sheet, paste, and ink. The form constrains which process can run a material.
- **Energy sources.** Thermal, laser, electron beam, light, ultrasonic, and chemical. The source sets resolution, rate, and compatible materials.

A route is described by process category, feedstock form, and energy source together. The selection matrix compares routes on five criteria: **material, accuracy, speed, size, and cost**. Ratings and ranges below are indicative and vary by machine, vendor, material, and parameters. Qualitative ratings are a synthesis for orientation, not measured data [Inference].

### Selection Framework

**Stages**

1. **Capture requirements.** Material and properties, tolerance and surface finish, bounding box, quantity, lead time, budget, regulatory or qualification constraints, and required post-processing.
2. **Apply knock-out constraints.** Remove routes that cannot process the material, cannot fit the part (or a segment of it), or cannot meet the tolerance even after permitted machining.
3. **Score the feasible set.** Rate or measure accuracy, speed, size headroom, and cost, then combine with weights.
4. **Estimate total cost of ownership.** Include machine time, material, labor, post-processing, inspection, and yield.
5. **Validate.** Run witness builds, test artifacts, and property tests before committing.

| Criterion | Typical metric | Direction | Usual role |
| --- | --- | --- | --- |
| Material | Availability of the required alloy, polymer, or ceramic with documented properties | Binary or graded fit | Hard constraint (gate) |
| Accuracy | Achievable tolerance, minimum feature size, surface roughness | Smaller is better | Hard constraint, then objective |
| Speed | Effective build rate, build time, parts per hour, lead time | Higher is better | Objective |
| Size | Build envelope versus part dimensions | Envelope must contain part | Hard constraint |
| Cost | Cost per part, break-even quantity, capital outlay | Lower is better | Objective |

The two hard-constraint criteria (material and size) are usually gates. Accuracy is a gate when a specification exists and an objective when a better result is merely desirable.

### Material Compatibility Matrix

**Legend:** Yes = established commercial route. Ltd = limited, niche, emerging, or requiring secondary processing such as debinding and sintering. "–" = not practical.

| Material class | MEX | VPP | PBF | MJ | BJ | DED | SL |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Commodity thermoplastics (PLA, ABS, PETG, PP) | Yes | – | Ltd | – | – | – | Ltd |
| Engineering polyamides (PA6, PA11, PA12) | Yes | – | Yes | – | Ltd | – | – |
| High-performance polymers (PEEK, PEKK, PEI) | Yes | – | Ltd | – | – | – | – |
| Elastomers (TPU, flexible resins) | Yes | Yes | Yes | Yes | – | – | – |
| Photopolymers (acrylate, epoxy) | Ltd | Yes | – | Yes | – | – | – |
| Fibre-reinforced composites | Yes | Ltd | Ltd | – | – | – | Ltd |
| Steels and stainless steels | Ltd | Ltd | Yes | Ltd | Yes | Yes | Ltd |
| Titanium alloys | Ltd | – | Yes | – | Ltd | Yes | Ltd |
| Nickel superalloys | – | – | Yes | – | Ltd | Yes | Ltd |
| Aluminium alloys | – | – | Yes | – | Ltd | Yes | Yes |
| Copper and copper alloys | Ltd | – | Ltd | Ltd | Ltd | Ltd | Yes |
| Technical ceramics (alumina, zirconia) | Yes | Yes | Ltd | Ltd | Yes | Ltd | Ltd |
| Foundry sand | – | – | Ltd | – | Yes | – | – |
| Cementitious materials | Yes | – | – | – | Ltd | – | – |
| Hydrogels and bioinks | Yes | Yes | – | Yes | – | – | – |
| Multi-material or full colour | Yes | Ltd | – | Yes | Ltd | Yes | Yes |

Notes:

- **Metal in MEX, VPP, and BJ.** These routes print metal powder in a binder, then debind and sinter. Final properties depend on sintering behavior, and shrinkage must be compensated.
- **Copper in PBF.** High reflectivity at near-infrared wavelengths makes copper difficult. Green or blue lasers and higher power improve coupling.
- **Grade equivalence.** Name equivalence does not guarantee property equivalence. An AM-grade alloy or polymer can differ from the wrought or molded grade in anisotropy, porosity, and fatigue performance, so properties are verified against the specific route.

### Accuracy Matrix

| Process | Layer or bead size | Achievable tolerance, as-built | Minimum feature (approx.) | As-built surface roughness Ra |
| --- | --- | --- | --- | --- |
| MEX, filament | 0.1–0.4 mm | About ±0.1–0.5 mm or ±0.5 %, whichever is larger | 0.4–1 mm (nozzle-limited) | About 10–40 µm |
| MEX, pellet (large format) | 2–10 mm bead height | About ±1 mm or ±1 % or worse | Several mm | Visible layer lines; machined when needed |
| VPP | 0.025–0.1 mm | About ±0.05–0.15 mm or ±0.2–0.5 % | About 0.1–0.3 mm | About 1–8 µm |
| PBF, polymer | 0.08–0.12 mm | About ±0.2–0.3 mm or ±0.3 % | About 0.5–0.8 mm | About 6–15 µm |
| PBF, metal (laser) | 0.02–0.06 mm | About ±0.05–0.15 mm or ±0.1–0.2 % | About 0.15–0.4 mm | About 5–15 µm, rougher on down-facing surfaces |
| PBF, metal (electron beam) | 0.05–0.1 mm | About ±0.2–0.35 mm | About 0.4–1 mm | About 20–40 µm or more |
| MJ | 0.014–0.05 mm | About ±0.05–0.1 mm | About 0.1–0.2 mm | About 1–6 µm |
| BJ, metal | 0.03–0.1 mm | About ±0.5–2 % after sintering | About 0.3–1 mm | About 6–15 µm |
| BJ, sand | 0.2–0.5 mm | About ±0.3–0.5 mm | About 1–2 mm | Limited by grain size |
| DED, laser powder or wire | 0.2–1 mm | About ±0.25–1 mm; machining is common | About 1 mm | Tens to hundreds of µm |
| DED, wire arc (WAAM) | 1–3 mm | About ±0.5–2 mm | About 3–5 mm | Hundreds of µm |
| SL, ultrasonic foil (UAM) | About 0.1–0.15 mm foil | About ±0.1 mm or better after milling | Set by machining | Machined quality after trimming |

**Tolerance model.** Many vendors quote tolerance as a fixed floor or a proportional term, whichever is larger:

$$\tau(L)=\max\left(\tau_{0},\,\epsilon L\right)$$

where $L$ is the nominal dimension, $\tau_0$ is the fixed floor, and $\epsilon$ is the proportional factor. For polymer PBF with $\tau_0=0.3$ mm and $\epsilon=0.003$, a 50 mm feature is held to about ±0.3 mm, a 200 mm feature to about ±0.6 mm, and a 500 mm feature to about ±1.5 mm. These numbers are illustrative. Capability varies by machine, material, orientation, and calibration.

**Sintering compensation.** Binder jetting, bound-metal extrusion, and ceramic routes shrink during sintering. With linear shrinkage fraction $s$, the printed (green) dimension is:

$$L_{green}=\frac{L_{final}}{1-s}$$

For $s=0.18$, a 50 mm final dimension requires a 60.98 mm green dimension. Shrinkage is anisotropic, often differing between build direction and in-plane, so scaling is calibrated per material and geometry.

**Accuracy decision rule.** If the required tolerance $T_{req}$ is looser than the process capability $\tau_j$ for the feature, the process is acceptable as-built. If it is tighter, the route must include finishing (machining, grinding, polishing), and a **machining allowance** must be added to the printed geometry. That is the case for which hybrid additive-subtractive routes are used.

### Speed Matrix

Build speed is reported in different ways by different vendors, so selection starts by identifying the **rate-limiting mechanism**.

- **Volumetric-rate-limited** processes add material along a path, so time scales with part volume. MEX, DED, and laser or electron beam PBF behave this way, with scan-based PBF also paying a recoating overhead per layer.
- **Height-limited** (area-parallel) processes treat a whole layer at once, so time scales with build height and is nearly independent of the number of parts that fit the footprint. Polymer PBF with lamp or laser flooding, binder jetting, and DLP or LCD vat photopolymerization behave this way.

| Process | Rate-limiting mechanism | Indicative effective rate |
| --- | --- | --- |
| MEX, filament | Nozzle melt flow | About 10–60 cm³/h (standard hotends commonly limited to about 10–15 mm³/s) |
| MEX, pellet | Screw extruder output | From about 0.5 kg/h (small) to tens of kg/h (large format) |
| VPP | Layer exposure plus recoat or peel | Z-rate roughly tens to a few hundred mm/h, strongly dependent on technology |
| PBF, polymer | Layer height and cycle time, plus heating and cooling | Builds commonly take many hours; packed throughput can reach thousands of cm³/h by vendor claims |
| PBF, metal (laser) | Scan rate per laser plus recoating | About 5–30 cm³/h per laser effective; multi-laser systems higher |
| PBF, metal (electron beam) | Beam power and preheat | Tens of cm³/h |
| MJ | Print-head passes per layer | Tens to a few hundred cm³/h, depending on tray fill |
| BJ | Layer cycle time | Hundreds to thousands of cm³/h of green part, excluding debinding and sintering |
| DED, laser powder | Powder catch and melt pool stability | About 10–150 cm³/h (steel-like); roughly 0.1–1 kg/h |
| DED, wire arc (WAAM) | Arc power and heat accumulation | About 1–10 kg/h or more |
| SL, UAM | Foil width × thickness × travel speed, plus trimming | Lower than the raw ceiling because of overlap, handling, and milling |

All rates are indicative and vendor-dependent [Unverified as a cross-vendor comparison].

**Volumetric-rate models**

For scan-based PBF, the volumetric scan rate is:

$$\dot{V}_{scan}=v\,h\,t_z$$

where $v$ is scan speed, $h$ is hatch spacing, and $t_z$ is layer thickness. For $v=1000$ mm/s, $h=0.1$ mm, and $t_z=0.03$ mm, $\dot V_{scan}=3$ mm³/s, which is 10.8 cm³/h. Recoating, gas flow, and inter-layer dwell reduce the effective rate below this ceiling.

For MEX, a flow limit of 10 mm³/s equals 36 cm³/h. For wire-based DED, the deposition mass rate is:

$$\dot{m}=\eta\rho\frac{\pi d_w^{2}}{4}v_w$$

where $\eta$ is deposition efficiency, $\rho$ is density, $d_w$ is wire diameter, and $v_w$ is wire feed speed. A 1.2 mm steel wire at 6 m/min with $\eta=0.98$ deposits about 3.1 kg/h, which is roughly 400 cm³/h.

**Build-time and throughput models**

Volumetric-rate-limited builds:

$$t_{build}\approx\frac{V_{tot}}{\dot V_{eff}}+t_0$$

Height-limited builds:

$$t_{build}\approx N_z\,t_{cycle}+t_0,\qquad N_z=\frac{H}{t_z}$$

where $V_{tot}$ is total volume including supports, $\dot V_{eff}$ is effective volumetric rate, $t_0$ is fixed time (setup, heating, cooling), $H$ is build height, and $t_{cycle}$ is the time per layer. For $H=150$ mm, $t_z=0.1$ mm, and $t_{cycle}=10$ s, the layer phase takes 1500 × 10 s ≈ 4.2 h, and heating and cooling come on top.

Throughput, counting the parts that complete per hour, is:

$$\Theta=\frac{n}{t_{build}+t_{post}}$$

where $n$ is parts per build and $t_{post}$ is batch post-processing time. A fast build followed by a multi-day sintering cycle or manual support removal can make the **route** slower than the print.

### Size Matrix

| Process | Typical maximum dimension (order of magnitude) | Notes |
| --- | --- | --- |
| MEX, desktop and industrial | About 0.2–1 m | Enclosed heated chambers limit envelope |
| MEX, gantry or robot large format | About 1 to more than 10 m | Open or enclosed cells; thermal control becomes hard |
| VPP | About 0.1–0.8 m; some large systems beyond 1 m | Resin mass and peel forces grow with area |
| PBF, polymer | About 0.3–0.7 m | Nested builds fill the volume |
| PBF, metal (laser) | About 0.1–0.6 m; larger systems exist | Envelope growth needs more lasers and gas flow |
| PBF, metal (electron beam) | About 0.2–0.45 m | Vacuum chamber and preheating limit size |
| MJ | About 0.2–0.5 m | Tray-based |
| BJ, metal | About 0.2–0.5 m | Sintering furnace limits part size too |
| BJ, sand | Up to about 2 m | Large molds and cores for casting |
| DED, laser | About 0.5 to several m | Gantry or robot |
| DED, wire arc (WAAM) | About 1 to more than 5 m | Robot or gantry reach |
| SL, UAM | About 1–2 m class | Large-bed machines (verify) |

Envelope figures vary by model and change as products are updated. Verify against current vendor data.

**Fit check.** A part fits if its sorted bounding dimensions $(a\le b\le c)$, including supports and any orientation constraints, are each no larger than the corresponding sorted envelope dimensions. Oversize parts can be split and joined (bonding, welding), at the cost of seams and added tolerance stack.

**Nesting and parts per build.** For area-parallel and bed-based processes, the parts per build are estimated with a volumetric packing factor $\phi_v$:

$$n\approx\left\lfloor\phi_v\frac{V_{env}}{V_{part,env}}\right\rfloor$$

where $V_{part,env}$ is the part's bounding volume with clearance. Polymer PBF builds with well-nested parts reach volumetric packing densities on the order of 10–20 % [Unverified as a cross-vendor figure]. Packing in VPP and MEX is usually limited to a single layer of parts on the plate.

**Size and accuracy interact.** Larger parts accumulate thermal distortion, tolerance growth $\epsilon L$, and longer build times, so large-format routes (pellet MEX, WAAM, large DED) are usually paired with machining.

### Cost Matrix

| Process | Machine price (USD, indicative) | Typical feedstock price (USD/kg, indicative) | Labor and post-processing intensity |
| --- | --- | --- | --- |
| MEX, desktop | About 0.2–5 thousand | About 20–50 (PLA, ABS); higher for engineering grades | Low: support removal, optional finishing |
| MEX, professional or industrial | About 10–500 thousand | About 50–900 (engineering to PEEK-class) | Low to moderate |
| MEX, pellet | About 50 thousand to more than 1 million | About 2–20 (pellets) | Moderate: machining and trimming |
| VPP | About 0.3–10 thousand (desktop); 50–700 thousand (industrial) | About 50–400 (resins) | Moderate: wash, post-cure, support removal |
| PBF, polymer | About 20–50 thousand (entry); 100 thousand to more than 1 million | About 40–100 (PA12) | Moderate: depowdering, optional dyeing |
| PBF, metal (laser) | About 150 thousand to more than 2 million | About 30–80 (316L, AlSi10Mg); 100–400 (Ti-6Al-4V); 60–150 (Ni alloys) | High: stress relief, plate removal, support removal, machining, inspection |
| PBF, metal (electron beam) | About 0.8–2 million | Titanium and other conductive alloys; similar to laser-grade powder | High: powder-cake removal, machining |
| MJ | About 20–500 thousand | About 100–400 (photopolymer cartridges) | Low to moderate: support removal |
| BJ | Tens to hundreds of thousand (polymer, gypsum); about 0.4–2 million (metal and sand) | Low for sand; moderate for metal powder | High for metal: depowdering, debinding, sintering |
| DED, laser | About 0.5–2 million | Powder 30–400; wire 5–300 depending on alloy | High: machining is common |
| DED, wire arc (WAAM) | About 0.1–1 million (robot cell) | About 2–10 (steel wire) to 100–300 (titanium wire) | High: heat treatment, machining |
| SL, UAM | Hundreds of thousand to about 1 million or more [Unverified] | Foil; generally lower than powder | Moderate: integrated milling |

Prices depend on region, grade, volume, year, and options, so the figures are for orientation only.

**Cost drivers**

| Driver | Description | Typical lever |
| --- | --- | --- |
| Machine amortization | Capital cost spread over productive hours | Higher utilization, more parts per build |
| Material | Part plus supports plus waste, divided by utilization | Support minimization, powder reuse, lighter design |
| Labor | Job setup, build preparation, depowdering, support removal | Automation, design for AM |
| Post-processing | Heat treatment, HIP, machining, finishing, sintering | Near-net-shape design, process choice |
| Inspection and qualification | Metrology, NDT, witness coupons, documentation | Risk-based inspection plans |
| Yield | Failed builds and scrap | Simulation, parameter qualification |
| Consumables and energy | Inert gas, filters, optics, heating and cooling | Process choice |
| Facility and safety | Ventilation, powder handling, shielding | Site planning |

### Consolidated Selection Matrix

The heatmap below rates each process family on five criteria from 1 (least favourable) to 5 (most favourable). For cost, 5 means the lowest cost per part. "Material breadth" means the range of materials the route can process, not the fit to any one material.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 500" width="800" height="500" role="img" aria-labelledby="sel-heat-title">
<title id="sel-heat-title">Qualitative process rating heatmap (svg_diagram)</title>
<rect x="0" y="0" width="800" height="500" fill="#ffffff" />
<text x="400" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#222222">Qualitative process rating heatmap (svg_diagram)</text>
<text x="400" y="46" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555555">Indicative ratings: 1 = least favourable, 5 = most favourable</text>

<g font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#222222">
<text x="309" y="70">Material</text><text x="309" y="85">breadth</text>
<text x="409" y="70">Accuracy</text><text x="409" y="85">and detail</text>
<text x="509" y="85">Throughput</text>
<text x="609" y="85">Build size</text>
<text x="709" y="70">Low unit</text><text x="709" y="85">cost</text>
</g>

<g font-family="sans-serif" font-size="12" fill="#222222">
<text x="20" y="123">MEX, filament</text>
<text x="20" y="153">MEX, pellet (large format)</text>
<text x="20" y="183">VPP (SLA, DLP, LCD)</text>
<text x="20" y="213">PBF, polymer (laser or lamp)</text>
<text x="20" y="243">PBF, metal (laser)</text>
<text x="20" y="273">PBF, metal (electron beam)</text>
<text x="20" y="303">MJ (material jetting)</text>
<text x="20" y="333">BJ (binder jetting)</text>
<text x="20" y="363">DED, laser powder or wire</text>
<text x="20" y="393">DED, wire arc (WAAM)</text>
<text x="20" y="423">SL, ultrasonic foil (UAM)</text>
</g>


<rect x="260" y="104" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="309" y="123" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="360" y="104" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="409" y="123" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="460" y="104" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="509" y="123" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="560" y="104" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="609" y="123" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="660" y="104" width="98" height="28" fill="`#08519c`" stroke="`#ffffff`" /><text x="709" y="123" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">5</text>



<rect x="260" y="134" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="309" y="153" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="360" y="134" width="98" height="28" fill="`#eaf1f8`" stroke="`#ffffff`" /><text x="409" y="153" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">1</text>

<rect x="460" y="134" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="509" y="153" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="560" y="134" width="98" height="28" fill="`#08519c`" stroke="`#ffffff`" /><text x="609" y="153" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">5</text>

<rect x="660" y="134" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="709" y="153" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>



<rect x="260" y="164" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="309" y="183" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="360" y="164" width="98" height="28" fill="`#08519c`" stroke="`#ffffff`" /><text x="409" y="183" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">5</text>

<rect x="460" y="164" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="509" y="183" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="560" y="164" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="609" y="183" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="660" y="164" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="709" y="183" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>



<rect x="260" y="194" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="309" y="213" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="360" y="194" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="409" y="213" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="460" y="194" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="509" y="213" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="560" y="194" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="609" y="213" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="660" y="194" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="709" y="213" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>



<rect x="260" y="224" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="309" y="243" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="360" y="224" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="409" y="243" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="460" y="224" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="509" y="243" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="560" y="224" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="609" y="243" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="660" y="224" width="98" height="28" fill="`#eaf1f8`" stroke="`#ffffff`" /><text x="709" y="243" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">1</text>



<rect x="260" y="254" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="309" y="273" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="360" y="254" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="409" y="273" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="460" y="254" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="509" y="273" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="560" y="254" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="609" y="273" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="660" y="254" width="98" height="28" fill="`#eaf1f8`" stroke="`#ffffff`" /><text x="709" y="273" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">1</text>



<rect x="260" y="284" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="309" y="303" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="360" y="284" width="98" height="28" fill="`#08519c`" stroke="`#ffffff`" /><text x="409" y="303" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">5</text>

<rect x="460" y="284" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="509" y="303" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="560" y="284" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="609" y="303" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="660" y="284" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="709" y="303" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>



<rect x="260" y="314" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="309" y="333" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="360" y="314" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="409" y="333" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="460" y="314" width="98" height="28" fill="`#08519c`" stroke="`#ffffff`" /><text x="509" y="333" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">5</text>

<rect x="560" y="314" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="609" y="333" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="660" y="314" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="709" y="333" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>



<rect x="260" y="344" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="309" y="363" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="360" y="344" width="98" height="28" fill="`#eaf1f8`" stroke="`#ffffff`" /><text x="409" y="363" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">1</text>

<rect x="460" y="344" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="509" y="363" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="560" y="344" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="609" y="363" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="660" y="344" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="709" y="363" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>



<rect x="260" y="374" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="309" y="393" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="360" y="374" width="98" height="28" fill="`#eaf1f8`" stroke="`#ffffff`" /><text x="409" y="393" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">1</text>

<rect x="460" y="374" width="98" height="28" fill="`#08519c`" stroke="`#ffffff`" /><text x="509" y="393" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">5</text>

<rect x="560" y="374" width="98" height="28" fill="`#08519c`" stroke="`#ffffff`" /><text x="609" y="393" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">5</text>

<rect x="660" y="374" width="98" height="28" fill="`#4292c6`" stroke="`#ffffff`" /><text x="709" y="393" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#ffffff`">4</text>



<rect x="260" y="404" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="309" y="423" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>

<rect x="360" y="404" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="409" y="423" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="460" y="404" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="509" y="423" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="560" y="404" width="98" height="28" fill="`#9ecae1`" stroke="`#ffffff`" /><text x="609" y="423" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">3</text>

<rect x="660" y="404" width="98" height="28" fill="`#c6dbef`" stroke="`#ffffff`" /><text x="709" y="423" font-family="sans-serif" font-size="13" text-anchor="middle" fill="`#222222`">2</text>



<text x="20" y="466" font-family="sans-serif" font-size="12" fill="`#222222`">Rating scale</text>

<rect x="260" y="450" width="40" height="22" fill="`#eaf1f8`" stroke="`#333333`" /><text x="280" y="466" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">1</text>

<rect x="310" y="450" width="40" height="22" fill="`#c6dbef`" stroke="`#333333`" /><text x="330" y="466" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">2</text>

<rect x="360" y="450" width="40" height="22" fill="`#9ecae1`" stroke="`#333333`" /><text x="380" y="466" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#222222`">3</text>

<rect x="410" y="450" width="40" height="22" fill="`#4292c6`" stroke="`#333333`" /><text x="430" y="466" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#ffffff`">4</text>

<rect x="460" y="450" width="40" height="22" fill="`#08519c`" stroke="`#333333`" /><text x="480" y="466" font-family="sans-serif" font-size="12" text-anchor="middle" fill="`#ffffff`">5</text>

<text x="400" y="492" font-family="sans-serif" font-size="10" text-anchor="middle" fill="`#666666`">Qualitative synthesis for orientation only. Verify against vendor data and test builds.</text>

</svg>

**Process profiles**

| Process | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- |
| MEX, filament | Low machine and material cost, wide thermoplastic range, easy operation | Anisotropy, visible layers, moderate accuracy | Prototypes, jigs and fixtures, low-volume functional parts |
| MEX, pellet | High throughput, low material cost, very large size | Coarse resolution, machining required | Large tooling, molds, furniture, architectural forms |
| VPP | Fine detail, smooth surfaces, isotropic appearance | Limited material toughness and thermal range, post-cure needed | Dental, jewelry patterns, masters, small precision parts |
| PBF, polymer | No supports, nested batches, good functional properties | Powder handling, moderate finish, material set narrower than MEX | Batch production of functional nylon parts |
| PBF, metal (laser) | Complex geometry, good density, broad alloy range | High cost, residual stress, support and post-processing effort | Aerospace, medical implants, tooling with conformal channels |
| PBF, metal (electron beam) | Low residual stress, reactive alloys, high preheat | Coarser features, conductive metals only, vacuum system | Titanium implants and aerospace parts |
| MJ | Fine detail, smooth finish, multi-material and colour | Material properties, cost per part, small envelope | Visual and anatomical models, overmolded prototypes |
| BJ | High throughput, no supports, sand and metal routes | Sintering shrinkage, density and property variation for metal | Sand molds and cores, medium-volume small metal parts |
| DED, laser | Repair, cladding, graded materials, large parts | Rough surfaces, machining required | Repair and remanufacturing, near-net-shape preforms |
| DED, wire arc (WAAM) | High deposition rate, low feedstock cost, very large size | Low accuracy, heat accumulation, heavy machining | Large structural preforms |
| SL, UAM | Solid-state bonding, dissimilar metals, embedded components | Geometry limits, specialized equipment | Multi-metal laminates, heat exchangers, embedded sensors |

### Trade-offs Between Criteria

| Trade-off | Mechanism | Design or process response |
| --- | --- | --- |
| Accuracy versus speed | Thinner layers, smaller spots, and slower scanning improve resolution but lengthen build time | Variable layer thickness, adaptive slicing, hybrid finishing |
| Size versus accuracy | Distortion and tolerance grow with dimension | Segmenting, machining allowance, thermal control |
| Speed versus cost | Faster processes often need more expensive machines | Compare at the route level, including utilization |
| Material breadth versus cost | Broad capability needs qualification, inert gas, and handling | Standardize on qualified materials |
| Quantity versus route | Area-parallel processes gain from nesting; scan-based ones do not | Choose by parts per build |
| Accuracy versus post-processing | As-built accuracy can be replaced by machining at extra cost | Add allowance on critical faces only |

### Cost Model

A standard per-part cost model sums its components:

$$C_{part}=C_{mach}+C_{mat}+C_{post}+C_{QA}+C_{lab}$$

The **machine hourly rate** spreads capital and maintenance over productive hours:

$$R_m=\frac{C_{cap}/L+C_{maint}}{H_y\,u}$$

where $C_{cap}$ is capital cost, $L$ is amortization life in years, $C_{maint}$ is annual maintenance, $H_y$ is available hours per year, and $u$ is utilization. Machine cost per part follows from build time and parts per build:

$$C_{mach}=\frac{R_m\,t_{build}}{n}$$

Material cost accounts for utilization (supports, powder refresh, waste):

$$C_{mat}=\frac{m_{part}}{\eta_u}\,c_m$$

where $m_{part}$ is part mass, $\eta_u$ is overall material utilization, and $c_m$ is feedstock price per kilogram.

**Break-even against a conventional route** with tooling cost $C_{tool}$ and marginal unit cost $c_{conv}$ is:

$$Q^{*}=\frac{C_{tool}}{c_{AM}-c_{conv}}$$

This applies when $c_{AM}>c_{conv}$. Below $Q^*$ parts, AM has the lower total cost, and above it the conventional route does. Real decisions also weigh lead time, design freedom, part consolidation, inventory, and risk, so $Q^*$ is a screening value.

**Example: weighted decision matrix with a material gate**

The scenario is a hypothetical requirement for nylon-type (PA12-class) functional parts. Ratings run from 1 (poor) to 5 (excellent), and the values are illustrative assumptions.

```python
# Illustrative weighted decision matrix with a material gate (assumptions)
weights = {"material": 0.10, "accuracy": 0.40, "speed": 0.15, "size": 0.10, "cost": 0.25}

# Ratings 1 (poor) to 5 (excellent): [material, accuracy, speed, size, cost]
ratings = {
    "FFF":         [4, 2, 2, 4, 5],
    "VPP":         [2, 5, 4, 2, 3],
    "PBF-polymer": [5, 3, 4, 3, 4],
    "MJ":          [1, 5, 2, 2, 2],
    "L-PBF":       [1, 4, 2, 3, 1],
}
MATERIAL_GATE = 3   # minimum material-fit rating to remain feasible

def score(r):
    return sum(w * x for w, x in zip(weights.values(), r))

print("Weighted sum, no gate")
for name, r in sorted(ratings.items(), key=lambda kv: score(kv[1]), reverse=True):
    print(f"  {name:<12} {score(r):.2f}")

feasible = {k: v for k, v in ratings.items() if v[0] >= MATERIAL_GATE}
print("Weighted sum, material gate >= 3")
for name, r in sorted(feasible.items(), key=lambda kv: score(kv[1]), reverse=True):
    print(f"  {name:<12} {score(r):.2f}")
```

**Output**

```text
Weighted sum, no gate
  VPP          3.75
  PBF-polymer  3.60
  FFF          3.15
  MJ           3.10
  L-PBF        2.55
Weighted sum, material gate >= 3
  PBF-polymer  3.60
  FFF          3.15
```

With a low material weight, the ungated ranking puts VPP first even though photopolymer resins cannot provide PA12 properties. Applying material as a gate removes VPP, MJ, and L-PBF before scoring, and PBF-polymer leads. A requirement that must be met belongs in a gate, not in a weight, because a weighted sum lets strength in one criterion compensate for failure in another.

**Example: cost per part and break-even versus injection molding**

The inputs are illustrative assumptions for polymer powder bed fusion against injection molding.

```python
# Illustrative cost model, polymer powder bed fusion (assumptions)
capital = 250_000.0      # USD
life_years = 5
maint = 25_000.0         # USD per year
hours_year = 8_000.0
util = 0.5

t_build = 12.0           # h, height-limited build incl. setup and cooldown
mat_cost = 60.0          # USD/kg powder
part_mass = 0.020        # kg per part
eta_u = 0.5              # overall material utilization incl. powder refresh
post = 3.00              # USD per part, depowdering and finishing
qa = 1.00                # USD per part, inspection
tool = 15_000.0          # USD, injection mold tooling
c_conv = 1.50            # USD per part, molding marginal cost

R_m = (capital / life_years + maint) / (hours_year * util)
print(f"Machine rate: {R_m:.2f} USD/h")
for n in (10, 25, 50):
    c_machine = R_m * t_build / n
    c_mat = part_mass / eta_u * mat_cost
    c_part = c_machine + c_mat + post + qa
    q_star = tool / (c_part - c_conv)
    print(f"n={n:>3}  machine={c_machine:5.2f}  material={c_mat:4.2f}  "
          f"total={c_part:5.2f}  break-even={q_star:6.0f} parts")
```

**Output**

```text
Machine rate: 18.75 USD/h
n= 10  machine=22.50  material=2.40  total=28.90  break-even=   547 parts
n= 25  machine= 9.00  material=2.40  total=15.40  break-even=  1079 parts
n= 50  machine= 4.50  material=2.40  total=10.90  break-even=  1596 parts
```

Because the build is height-limited, build time does not change with the number of parts, so nesting more parts cuts machine cost per part in direct proportion. Break-even quantity rises from about 550 to about 1,600 parts as nesting improves. This is why a process with slow per-part speed can still win when parts per build are high.

### Multi-Criteria Decision Method

**Stage 1: Knock-out gates.** The feasible set is:

$$\mathcal{F}=\{j:\ m_j=1,\ \tau_j\le T_{req}\ \text{or machining allowed},\ L_{max,j}\ge L_{part},\ Q_j\ge Q_{req}\}$$

where $m_j$ indicates material availability, $\tau_j$ is process tolerance, $L_{max,j}$ is the usable envelope, and $Q_j$ is achievable quantity within the lead time.

**Stage 2: Normalization.** Continuous criteria are scaled to $[0,1]$. For a benefit criterion (higher is better) and a cost criterion (lower is better):

$$\tilde{x}_{ij}=\frac{x_{ij}-x_{i,min}}{x_{i,max}-x_{i,min}},\qquad \tilde{x}_{ij}=\frac{x_{i,max}-x_{ij}}{x_{i,max}-x_{i,min}}$$

Criteria that span orders of magnitude (build rate, machine price) are better normalized on a log scale:

$$\tilde{x}_{ij}=\frac{\ln x_{ij}-\ln x_{i,min}}{\ln x_{i,max}-\ln x_{i,min}}$$

**Stage 3: Weighted sum.** With weights $w_i\ge0$ and $\sum_i w_i=1$:

$$S_j=\sum_i w_i\,\tilde{x}_{ij}$$

**Alternative: TOPSIS.** Rank by closeness to an ideal solution. With weighted normalized values, the distances to the ideal best and worst solutions are $d_j^{+}$ and $d_j^{-}$, and:

$$C_j=\frac{d_j^{-}}{d_j^{+}+d_j^{-}}$$

A higher $C_j$ is better. AHP (analytic hierarchy process) is a common way to derive weights from pairwise comparisons.

**Stage 4: Sensitivity analysis.** Weights are subjective, so the stability of the ranking should be tested. Sample weight vectors (for example from a Dirichlet distribution centered on the nominal weights), recompute scores, and measure how often each process ranks first:

$$P(j\ \text{top})=\frac{1}{N}\sum_{s=1}^{N}\mathbb{1}\left[\arg\max_k S_k^{(s)}=j\right]$$

If two processes swap places under small weight changes, the decision is sensitive and should be resolved by a trial build or a finer cost model.

### Decision Workflow

```mermaid
flowchart TD
    A["Define requirements: material, tolerance, size, quantity, budget"] --> B{"Material class"}
    B -->|"Thermoplastic polymer"| P{"Priority"}
    B -->|"Photopolymer or ceramic-filled resin"| V["Vat photopolymerization or material jetting"]
    B -->|"Metal"| M{"Size and feature detail"}
    B -->|"Sand, ceramic or cement"| S["Binder jetting or paste extrusion"]
    P -->|"Low cost, moderate tolerance"| P1["Material extrusion, filament"]
    P -->|"Batch of functional parts without supports"| P2["Polymer powder bed fusion"]
    P -->|"Very large format"| P3["Material extrusion, pellet"]
    M -->|"Small to medium, fine features"| M1["Laser or electron beam powder bed fusion"]
    M -->|"Many small parts, sintering acceptable"| M2["Metal binder jetting"]
    M -->|"Large, near-net, high deposition rate"| M3["Directed energy deposition, wire or powder"]
    M -->|"Laminated, dissimilar or embedded"| M4["Sheet lamination, ultrasonic"]
    V --> Z{"Tolerance met as-built?"}
    S --> Z
    P1 --> Z
    P2 --> Z
    P3 --> Z
    M1 --> Z
    M2 --> Z
    M3 --> Z
    M4 --> Z
    Z -->|"No"| Y["Add machining allowance or choose a finer process"]
    Y --> W
    Z -->|"Yes"| W{"Cost, lead time and qualification acceptable?"}
    W -->|"No"| B
    W -->|"Yes"| X["Select route and validate with witness builds"]
```

The workflow is a simplification. Final selection also depends on mechanical properties, certification requirements, production volume, post-processing capability, and supplier availability.

### Scenario Guide

| Scenario | Candidate routes | Deciding factors |
| --- | --- | --- |
| Low-volume functional polymer prototypes | MEX, VPP, polymer PBF | Material properties, finish, speed |
| Fine-detail visual or dimensional models | VPP, MJ | Resolution, surface finish, colour |
| Batch of functional nylon parts (hundreds to thousands) | Polymer PBF | Nesting density, cost per part, surface finish |
| Large polymer tooling or molds | Pellet MEX | Size, throughput, machining allowance |
| Complex small metal parts with internal channels | Laser PBF | Geometry, material qualification, post-processing |
| Reactive titanium parts with low residual stress | Electron beam PBF | Vacuum, preheat, finish tolerance |
| Medium-volume small metal parts | Metal BJ | Nesting, sintering shrinkage control, density |
| Large near-net metal preforms or repairs | DED, WAAM | Deposition rate, machining, heat management |
| Sand molds and cores for casting | Sand BJ | Size, lead time, binder system |
| Multi-metal laminates or embedded sensors | UAM | Dissimilar bonding, embedded components |
| Full-colour multi-material models | MJ, colour BJ | Colour fidelity, material properties |
| Construction-scale structures | Paste (cement) extrusion | Mix rheology, open time, size |

### Common Pitfalls

- **Comparing peak rates to effective rates.** Vendor build-rate figures are often ceilings. Effective rates include recoating, dwell, packing, and failed builds.
- **Ignoring post-processing.** Debinding, sintering, HIP, support removal, and machining can dominate cost and lead time.
- **Choosing by material name.** A material label does not guarantee equivalent properties. AM microstructure, porosity, and anisotropy differ from wrought or molded material.
- **Weighting a hard requirement.** A weighted sum can let a process that fails a material or size constraint win on other criteria. Hard requirements belong in gates.
- **Treating as-built accuracy as final.** Functional surfaces often need machining, so the route and the allowance must be planned together.
- **Fixing the weights.** Small weight changes can reorder results. Sensitivity analysis exposes fragile decisions.
- **Underestimating qualification.** Regulated sectors require process-specific evidence, which can outweigh raw cost and speed.
- **Overusing the qualitative ratings.** Ratings are coarse. Any shortlist needs a quote, a test build, or measured data.

### Standards and Guidance

Verify current editions before relying on any of these.

- ISO/ASTM 52900: general principles and terminology, including the seven process categories.
- ISO/ASTM 52910: requirements, guidelines, and recommendations for design for AM.
- ISO/ASTM 52902: test artifacts and geometric capability assessment of AM systems.
- ISO/ASTM 52903 series: material extrusion-based AM of plastic materials.
- ISO/ASTM 52904: metal powder bed fusion process practice for critical applications.
- ISO/ASTM 52907: methods to characterize metal powders.
- ISO/ASTM 52920: qualification principles and requirements for AM sites.
- ISO 286 and ISO 2768: limits and fits, and general tolerances, which are used as reference systems when specifying finished dimensions.

**Key Points**

- Process selection is a constrained multi-criteria decision. Hard requirements (material, size, tolerance) act as gates. Speed, cost, and finish rank the survivors.
- The five criteria are material, accuracy, speed, size, and cost. Each has its own metric and usually a different role.
- Material compatibility depends on feedstock form and energy source. Metal in MEX, VPP, and BJ requires debinding and sintering, with shrinkage compensation $L_{green}=L_{final}/(1-s)$.
- Tolerance is often specified as $\max(\tau_0,\epsilon L)$. If the required tolerance is tighter than the process capability, add machining allowance and plan a hybrid route.
- Speed depends on the rate-limiting mechanism. Volumetric-rate-limited processes scale with part volume. Height-limited processes scale with build height and reward nesting.
- Compare speed at the route level, including depowdering, debinding, sintering, heat treatment, and machining.
- Envelope must contain the part with supports and orientation. Oversize parts can be segmented, at the cost of seams and tolerance stack.
- Per-part cost is the sum of machine, material, labor, post-processing, and inspection. The break-even quantity $Q^*=C_{tool}/(c_{AM}-c_{conv})$ is a screening value.
- A material weight that is too low lets an unsuitable process win a weighted sum. Use a gate instead.
- Sensitivity analysis on the weights shows whether a ranking is robust.
- Ratings, ranges, and prices are indicative and vary by machine, vendor, and year, so shortlisted routes must be verified with data and test builds.

**Conclusion**

A process selection matrix turns a broad set of AM routes into a short, defensible list. The method is to apply hard gates for material, size, and tolerance, then score the feasible routes on accuracy, speed, and cost with explicit weights, and finally test the result with a cost model and sensitivity analysis. Polymer extrusion and powder bed fusion suit most functional plastic parts, vat photopolymerization and material jetting suit fine detail, metal powder bed fusion suits complex high-value metal parts, and directed energy deposition and binder jetting cover large near-net parts and medium-volume small parts. No matrix replaces measured capability data, so the final choice should be confirmed with quotes, witness builds, and property tests for the actual part.

**Related Topics**

- ISO/ASTM 52900 process categories and terminology
- Design for additive manufacturing and geometric capability assessment
- Hybrid additive and subtractive routes and machining allowance planning
- Feedstock forms and material qualification
- Energy sources and melt pool or cure mechanisms
- Metal binder jetting debinding, sintering, and shrinkage compensation
- Nesting, packing, and build preparation strategies
- Total cost of ownership and break-even analysis versus injection molding and machining
- Multi-criteria decision methods: AHP, TOPSIS, and sensitivity analysis
- Post-processing selection: heat treatment, HIP, machining, and surface finishing
- Qualification and certification for regulated industries
- Sustainability and energy use of AM routes