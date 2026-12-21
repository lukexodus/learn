## Water Soluble and Breakaway Support Materials


### Overview

Support materials hold up overhangs, bridges and islands during material extrusion (FFF), then get removed after printing. On single-nozzle machines the support is usually the same material as the part, which leaves witness marks and can damage delicate features. Multi-material machines (dual-extruder, tool-changer, multi-material unit or independent dual-extruder systems) can print a **dedicated support material** chosen to separate cleanly from the model material. Dedicated supports fall into two families:

- **Water-soluble supports** dissolve in water (sometimes warm, agitated or slightly alkaline), leaving the part unmarked. The main materials are PVA (polyvinyl alcohol) and BVOH (butenediol vinyl alcohol copolymer), with some proprietary grades.
- **Breakaway supports** are engineered to bond just enough to the part to hold it, and then peel or snap off by hand or with simple tools. They include proprietary breakaway filaments, interface-layer systems and "release" materials. A related group is **solvent-soluble supports** (HIPS in limonene, and others), which sit between the two families.

**Key Points**

- A dedicated support must satisfy two conflicting needs: bond well enough during printing to resist the forces of printing, and release cleanly afterwards.
- **Thermal and rheological compatibility** with the model material is the first selection criterion. The two materials must print at overlapping nozzle temperatures, and the support should not degrade while sitting in a nozzle at the model's temperature.
- PVA and BVOH are **highly hygroscopic**, so moisture control is the dominant operational issue. Wet water-soluble filament bubbles, strings, clogs nozzles and loses its ability to dissolve cleanly.
- PVA is cheaper and older but demands tight nozzle temperature control, because it degrades and carbonizes above roughly 200 °C and can clog hotends. BVOH is generally more tolerant, prints at wider temperature ranges, dissolves faster and is more compatible with engineering materials, at higher cost.
- Water-soluble supports give the best surface finish and allow internal channels, captive geometry and complex overhangs that cannot be reached by hand tools.
- Breakaway supports are easier to handle, avoid dissolution baths and wastewater, and suit parts with accessible overhangs, but they leave a rougher support-contact surface and cannot reach enclosed cavities.
- Dissolution time grows with support volume, thickness, water temperature, agitation and surface area. Designing the support (thin, porous, high surface-area structures) shortens the bath.
- Material waste, purge towers and prime towers are significant on multi-material prints. Waste often exceeds the part's own material consumption.
- Dissolved PVA or BVOH is generally treated as biodegradable in dilute form, but disposal rules vary by location, and large volumes of dissolved polymer in water can stress wastewater systems [Inference]. Check local guidance.

### Support Fundamentals

#### Why supports are needed

A layer printed over empty space has no layer beneath it to bond to or rest on. Overhangs steeper than roughly 45° from vertical often need support (limit depends on material, cooling and layer height), long bridges sag, and isolated "islands" appear mid-air in the sliced model. Supports transmit weight and extrusion forces downward to the build plate or to lower model regions.

#### Interface and bulk layers

Most slicers split supports into:

- **Bulk (body) support:** sparse structure that carries load. It can use the cheap, easy-to-print material.
- **Interface layers:** a dense layer or few layers directly under the model surface. These determine the surface finish and the bonding strength to the model, and they are where the dedicated material matters most.

On multi-material machines, a common strategy is to print only the interface in the dedicated material and the bulk in the model material or a cheaper support, which reduces cost, waste and dissolution time. Interface density, Z-gap (distance between the support and the model), XY offset, pattern, and layer count all tune the bond strength.

#### Adhesion mechanisms

The bond between support and model arises from three mechanisms:

1. **Polymer interdiffusion:** chains from the hot incoming layer diffuse across the interface into the cooler lower layer for a short time while both are above their glass transition or melt temperature. Compatible polymers (for example PVA-like supports and polar materials such as nylon and PETG) interdiffuse, and incompatible polymers do not.
2. **Mechanical interlocking:** surface roughness and infill into micro-voids.
3. **Polar or hydrogen bonding:** polar groups on both sides attract each other.

For a dedicated support, the target is moderate adhesion: strong enough to survive printing, weak enough to release. Strong chemical compatibility favors dissolving supports, because the bond is not meant to break mechanically. Incompatibility favors breakaway supports, because a weak, designed interface is what releases the part.

#### Interface strength and Z-gap

The Z-gap between support and part strongly affects release. A rough rule is that the Z-gap equals roughly 50% to 100% of the layer height for soluble supports (tighter, since they dissolve), and roughly 100% to 150% of layer height for breakaway supports. These are starting points, and the optimum depends on the material pair, bridging behavior and cooling [Inference].

```mermaid
flowchart TD
    A["Support requirement identified"] --> B{"Can supports be reached after printing?"}
    B -->|"No: internal channels, captive geometry"| C["Water-soluble support (PVA or BVOH)"]
    B -->|"Yes: external overhangs"| D{"Is a clean surface critical?"}
    D -->|"Yes"| C
    D -->|"No"| E["Breakaway or same-material support"]
    C --> F{"Model material"}
    F -->|"PLA, PETG, TPU, low-temp nylon"| G["PVA or BVOH"]
    F -->|"ABS, ASA, PC, nylon, high-temp"| H["BVOH or HIPS in limonene"]
    E --> I["Dedicated breakaway filament or tuned interface layers"]
```

### Water-Soluble Support Materials

#### PVA (polyvinyl alcohol)

**Chemistry:** PVA is produced by hydrolyzing polyvinyl acetate. The degree of hydrolysis controls water solubility and processing behavior. Fully hydrolyzed grades dissolve slowly in cold water and fast in hot water. Partially hydrolyzed grades dissolve more readily in cold water but are less thermally stable. The many hydroxyl (-OH) groups form strong hydrogen bonds, which explains both its water solubility and its strong moisture uptake.

**Characteristics:**

- Prints typically at roughly 185 to 210 °C. Degradation and carbonization become noticeable at higher temperatures, and PVA left sitting at temperature in the nozzle can decompose and clog [Inference on exact thresholds, grade dependent].
- Tg in the region of about 60 to 85 °C depending on grade and moisture, and moisture strongly plasticizes it.
- Works best with PLA, and also with PETG, TPU and some other materials whose nozzle temperatures sit near its window.
- Poor match for ABS, ASA, polycarbonate and high-temperature nylons. The model's nozzle temperature degrades PVA that shares a hotend, and a dual-extruder or tool-changer with separate hotends avoids the shared-heat problem.
- Stiff, brittle when dry, and tends to break in tight feed paths.
- Adheres well to PLA and other polar materials.
- Forms a hard, glassy interface layer that supports bridges and overhangs well when dry.

**Dissolution:** typically 6 to 24 hours or more in room-temperature water for sizeable supports, much faster with warm water (about 30 to 45 °C), agitation and thin geometry. Fully hydrolyzed grades benefit from warmer water. Water becomes viscous as the polymer dissolves, which slows further dissolution, so exchanging the water helps.

#### BVOH (butenediol vinyl alcohol copolymer)

**Chemistry:** BVOH is a vinyl-alcohol-based copolymer whose butenediol comonomer breaks up crystallinity and improves thermal stability. It is chemically related to PVA but processes better.

**Characteristics:**

- Prints across a wide window, typically about 190 to 230 °C depending on grade, and commonly tolerates higher temperatures than PVA without carbonizing, though degradation still occurs on long dwell.
- Lower melt viscosity and better flow, which allows finer interfaces and better bridging.
- Compatible with a wider range of model materials, including PLA, PETG, TPU, nylon and some ABS-family grades. Compatibility depends on the grade and the model's nozzle temperature.
- Dissolves faster than PVA, often in an hour or a few hours in warm water for thin interfaces, and it can dissolve in cold water.
- Very hygroscopic, and it can absorb water quickly from ambient air. It needs a dry box from the start and during printing.
- More expensive per kilogram than PVA.
- Interface adhesion is typically good with polar polymers.

#### Other soluble support materials

- **Proprietary soluble supports:** industrial vendors sell soluble support filaments tuned to their own model materials, with defined dissolution baths (often heated and agitated, sometimes slightly alkaline). They are designed to work as a system, and substitution of third-party materials is not guaranteed to work.
- **HIPS (high-impact polystyrene):** dissolves in d-limonene rather than water, and it pairs with ABS-family model materials because their nozzle and bed temperatures match. Limonene is flammable and requires ventilation.
- **PVP and other water-soluble polymers:** polyvinylpyrrolidone is used mainly as a bed adhesive and occasionally as a support in specialty products.
- **Sugar- and salt-based experimental supports:** research materials that are mostly outside commercial filament use [Unverified].

#### Typical properties

| Property | PVA | BVOH | Notes |
| --- | --- | --- | --- |
| Typical nozzle temperature | ~185 to 210 °C | ~190 to 230 °C | Grade dependent |
| Typical bed temperature | ~45 to 60 °C | ~50 to 70 °C | Depends on model material |
| Density | ~1.19 to 1.31 g/cm³ | ~1.1 to 1.2 g/cm³ | Grade dependent |
| Moisture sensitivity | Very high | Very high | Dry box mandatory |
| Dissolution in water | Hours to a day | Minutes to hours | Depends on geometry, temperature and agitation |
| Compatible model materials | PLA, PETG, TPU | PLA, PETG, TPU, nylon, some ABS-family | Check supplier compatibility tables |
| Relative cost | Moderate | High |  |
| Shelf life once opened | Short without protection | Short without protection | Sealed storage required |

Values vary by manufacturer and grade. Confirm them against the technical data sheet (TDS).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 360" width="740" height="360" role="img">
<title>Nozzle Temperature Windows of Supports and Model Materials (svg_diagram)</title>
<rect x="0" y="0" width="740" height="360" fill="#ffffff" />
<text x="370" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Approximate Nozzle Temperature Windows, °C (svg_diagram)</text>
<line x1="170" y1="55" x2="170" y2="290" stroke="#444444" stroke-width="1.5" />
<line x1="170" y1="290" x2="700" y2="290" stroke="#444444" stroke-width="1.5" />
<line x1="170" y1="290" x2="170" y2="296" stroke="#444444" />
<line x1="302" y1="290" x2="302" y2="296" stroke="#444444" />
<line x1="434" y1="290" x2="434" y2="296" stroke="#444444" />
<line x1="566" y1="290" x2="566" y2="296" stroke="#444444" />
<line x1="698" y1="290" x2="698" y2="296" stroke="#444444" />
<text x="170" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">180</text>
<text x="302" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">210</text>
<text x="434" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">240</text>
<text x="566" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">270</text>
<text x="698" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">300</text>
<text x="160" y="82" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PVA</text>
<rect x="191" y="66" width="110" height="22" fill="#4C9BE8" />
<text x="309" y="82" font-family="sans-serif" font-size="11" fill="#222222">~185-210</text>
<text x="160" y="122" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">BVOH</text>
<rect x="198" y="106" width="176" height="22" fill="#2F7FD0" />
<text x="382" y="122" font-family="sans-serif" font-size="11" fill="#222222">~190-230</text>
<text x="160" y="162" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PLA</text>
<rect x="224" y="146" width="132" height="22" fill="#9AC4F0" />
<text x="364" y="162" font-family="sans-serif" font-size="11" fill="#222222">~190-220</text>
<text x="160" y="202" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PETG</text>
<rect x="383" y="186" width="132" height="22" fill="#9AC4F0" />
<text x="523" y="202" font-family="sans-serif" font-size="11" fill="#222222">~230-250</text>
<text x="160" y="242" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">ABS / ASA</text>
<rect x="408" y="226" width="150" height="22" fill="#9AC4F0" />
<text x="566" y="242" font-family="sans-serif" font-size="11" fill="#222222">~235-260</text>
<text x="160" y="278" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">Nylon (PA12)</text>
<rect x="434" y="262" width="150" height="22" fill="#9AC4F0" />
<text x="592" y="278" font-family="sans-serif" font-size="11" fill="#222222">~240-260</text>
<text x="370" y="346" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">Approximate values; grade and supplier dependent</text>
</svg>

#### Moisture control

PVA and BVOH are among the most moisture-sensitive materials in FFF. Absorbed water:

- Plasticizes the filament, making it soft and sticky and causing feed problems.
- Vaporizes in the hot end, causing bubbles, popping, stringing and foamy extrusion.
- Promotes thermal degradation and clogging.
- Reduces interlayer and interface adhesion.
- Lowers shelf life.

**Drying guidance (typical):** dry about 45 to 60 °C for 4 to 12 hours for PVA and BVOH (some BVOH grades tolerate higher), following the TDS, and keeping below the spool's softening temperature. Print directly from a sealed dry box with desiccant and a short PTFE feed tube. Many users print water-soluble support only from a heated dryer or a dedicated sealed container. Re-dry after any extended exposure, and store sealed with desiccant between uses. Vacuum bags alone are not proof that filament is dry.

**Estimating water mass in a spool:** with moisture content $u$ relative to dry mass:

$$m_{water} = m_{wet} \cdot \frac{u}{1+u}$$

**Example**

A 500 g BVOH spool at $u = 0.04$ (4%):

$$m_{water} \approx 500 \cdot \frac{0.04}{1.04} \approx 19.2\ \text{g}$$

That much water is enough to cause obvious bubbling, strings and nozzle clogging, which is why moisture uptake of several percent in hygroscopic support filament is a serious printing defect.

### Dissolution Behavior

#### Fick-type diffusion and dissolution

Dissolution of a glassy polymer in water proceeds in stages: water penetrates the polymer (swelling and plasticization), a gel layer forms, chains disentangle at the gel-solvent boundary, and polymer diffuses into the bulk solvent. The rate is controlled by diffusion through the swollen layer and by chain disentanglement. A simple estimate of diffusion time scales as:

$$t \approx \frac{L^{2}}{D}$$

where $t$ is the characteristic time, $L$ the characteristic thickness (distance water must penetrate) and $D$ an effective diffusion coefficient.

**Example**

Halving the support thickness reduces $L$ to half and cuts the characteristic time by a factor of four, so a 2 mm thick interface dissolves roughly four times faster than a 4 mm one at the same temperature and agitation [Inference]. This is why thin, perforated or lattice-like supports with high surface area dissolve far faster than solid blocks.

#### Temperature dependence

Higher temperature raises the diffusion coefficient and disentanglement rate. A common empirical form is the Arrhenius relation:

$$D = D_0 \exp\left(-\frac{E_a}{RT}\right)$$

where $D_0$ is a pre-exponential factor, $E_a$ the activation energy, $R$ the gas constant and $T$ the absolute temperature. Warm water (typically 30 to 50 °C) dissolves PVA and BVOH much faster than cold water. Do not use water so hot that it warps the model material, since PLA softens near its glass transition (roughly 55 to 65 °C).

#### Practical dissolution guidance

- Use clean, warm (not hot) water, and agitate with a stirrer, ultrasonic bath or circulating pump.
- Change the water when it becomes cloudy or viscous.
- Use sufficient water volume relative to support volume.
- Support the part so that water reaches internal channels, and orient the part so that trapped air bubbles can escape.
- Rinse with clean water at the end, and dry thoroughly before further processing.
- Check for dissolved-support residue (a slimy film), which can affect painting and bonding.
- Expect hours for typical hobby supports, and longer for thick or enclosed regions.
- Materials that absorb water (nylon, TPU) swell in the bath, so limit soak time and dry the part afterwards.

**Water-sensitive model materials:** nylon absorbs water and changes dimensions and properties. Some model materials contain water-soluble additives. Test the dissolution bath on a sacrificial part.

### Breakaway Support Materials

#### Concept and types

Breakaway supports are removed mechanically. They are designed or engineered to have low adhesion at the interface.

- **Same-material breakaway supports:** the model material printed with a larger Z-gap, a sparse interface and tuned patterns (zigzag, grid, tree, gyroid). Cheap and available on any single-nozzle machine, with rougher contact surfaces and risk of part damage.
- **Dedicated breakaway filaments:** proprietary materials engineered to adhere weakly and snap off cleanly, often with a brittle or low-cohesion structure. Many are tuned for specific model families (PLA, PETG, nylon, ABS-ASA, PC and others), so check compatibility tables.
- **Interface release layers:** a thin interface layer in a dedicated material (or a weakly bonding polymer such as a polyolefin-based release layer) is printed between the bulk support in the model material and the part. The bulk support is cheap, and the release layer allows clean separation.
- **Low-adhesion pairings:** certain polymer pairs bond poorly because of incompatible chemistry (for example, PP-based or polyolefin-rich supports under many polar polymers, or PETG supports with a PLA part and vice versa). These pairings are sometimes used as a hack, and results vary with grade and settings [Inference].

#### Characteristics

- No dissolution bath, so no waste water and no extended waiting.
- Faster post-processing for external overhangs.
- Cannot reach internal cavities or fine channels.
- Rougher surface at the contact areas, which can require sanding or filling.
- Risk of breaking thin features during removal.
- Mechanical removal tools: pliers, tweezers, flush cutters, hobby knife and picks.
- Dedicated breakaway materials are often brittle or stringy, which can make them demanding to print.
- Cleanly separating supports usually need slow interface speeds and correct cooling.

#### Choosing Z-gap and interface settings

| Parameter | Typical starting point for breakaway supports | Effect |
| --- | --- | --- |
| Top Z-distance | ~100% to 150% of layer height (about 0.2 to 0.3 mm for 0.2 mm layers) | Larger gap eases removal but lowers surface quality |
| Bottom Z-distance | Similar to top, or 0 for easy removal from the bed | Controls separation from the build plate |
| Interface layers | 1 to 3 | More layers give a smoother underside, and stronger bonding |
| Interface density | ~50% to 100% | Higher density improves surface, stronger bonding |
| Interface pattern | Rectilinear or concentric | Pattern affects bridging and peel direction |
| Support XY offset | ~0.4 to 0.8 mm from walls | Larger offsets ease removal |
| Support density | ~10% to 20% | Sparse bulk saves time and material |
| Support overhang angle | ~45° to 55° threshold | Higher thresholds reduce support volume |

These are starting points and must be tuned for the specific materials and printer [Inference].

#### Support patterns and styles

- **Normal (grid or line) supports:** predictable, strong and easy to slice, but contact area is large.
- **Tree or organic supports:** branch from the build plate or from the model, reducing contact area and material, and they are widely used with same-material breakaway.
- **Snug supports:** follow the model closely, reducing waste.
- **Zigzag interface:** reduces bonding.
- **Lightning and gyroid supports:** low density and fast, with limited strength.

### Material Pairing and Compatibility

Pairing depends on four factors: nozzle temperature overlap, bed temperature overlap, adhesion chemistry and the dissolution or removal method.

| Model material | Water-soluble option | Breakaway or other option | Notes |
| --- | --- | --- | --- |
| PLA | PVA, BVOH | PLA with tuned interface, dedicated PLA breakaway, PETG interface | Very easy to pair, and PVA works well |
| PETG | BVOH (PVA at the lower end), some PVA grades | Dedicated PETG breakaway, PLA interface (weak bond is common) [Inference] | PVA may degrade at higher PETG temperatures when sharing a hotend |
| ABS / ASA | BVOH (limited), proprietary soluble systems | HIPS (dissolves in limonene), dedicated ABS breakaway | PVA is not suitable for shared hotends |
| Nylon | BVOH, proprietary nylon-compatible soluble | Dedicated nylon breakaway, PETG or PLA interface (limited) | Nylon bath exposure causes swelling |
| Polycarbonate and PC blends | Proprietary soluble systems, limited BVOH | Dedicated PC breakaway, proprietary systems | High temperatures complicate pairing |
| TPU | BVOH, PVA | Dedicated flexible-compatible supports | Flexible filament feeds slowly, and supports may be less stiff |
| PP | Poor adhesion to most supports | PP supports with release layers, polyolefin-friendly interfaces | PP bonds poorly to dissolvable supports |
| PEEK, PEKK, PEI, PPSU | Proprietary soluble supports from system vendors | Proprietary breakaway supports | Typically sold as a combined system |
| Filled and composite | Depends on matrix | Depends on matrix | Abrasive fillers wear nozzles regardless of support |

Always verify with the filament manufacturer's compatibility chart. Real-world pairing varies with grade, hotend and settings.

### Printer and Hardware Considerations

- **Multi-material hardware:** Dual-extruder, independent dual-extruder (IDEX), tool-changer and multi-material systems are needed for dedicated supports. Single-nozzle multi-material units (filament splicers, selectors) make shared nozzles that blend materials at transitions, which is a problem for degradation-prone supports such as PVA.
- **Separate hotends:** Independent hotends let the support and model print at different temperatures, which avoids degrading the support in the hot end.
- **Purge and prime towers:** Material changes require purging and priming. Purge volume is large for dissimilar materials, and it is a major source of waste, mainly with single-nozzle multi-material machines.
- **Ooze and wipe:** Support material oozes at tool changes. Ooze shields, wipe towers and retraction tuning reduce contamination of the part.
- **Dry boxes:** Water-soluble materials print from a sealed, desiccated box, ideally with active heating. Use a short, low-friction PTFE path.
- **Feed path:** Brittle PVA and BVOH can snap in tight bends. Use large-radius guides and avoid kinks.
- **Hotend considerations:** Avoid long dwell of PVA in a hot nozzle. Retract the filament or purge before long idle periods.
- **Nozzle cleaning:** After PVA printing, clear residue (carbonized polymer) with a hot cold-pull or nozzle replacement.
- **Nozzle size:** Standard 0.4 mm works. Larger nozzles help with flow of viscous supports.
- **Build surface:** Soluble supports and breakaway supports both need a build surface compatible with the model material. If the support touches the bed, check bed adhesion and release for the support material.
- **Part cooling:** A good part cooling system helps bridging over soluble supports, and the right fan strategy depends on the model material.
- **Chamber:** For ABS-family models, a warm enclosed chamber helps. PVA and BVOH can soften in a hot chamber, so check chamber temperature limits for the support.

### Print Tuning Workflow

```mermaid
flowchart TD
    A["Select model and support material pair"] --> B["Confirm temperature and bed compatibility"]
    B --> C["Dry both filaments per TDS"]
    C --> D["Load support from sealed dry box"]
    D --> E["Tune each material separately: temperature, flow, retraction"]
    E --> F["Tune purge or prime tower and ooze control"]
    F --> G["Set Z-gap, XY offset and interface layers"]
    G --> H["Print a calibration overhang or bridge test"]
    H --> I{"Support bonds and releases acceptably?"}
    I -->|"Support falls off during print"| J["Reduce Z-gap, raise interface density, adjust bed or temperature"]
    I -->|"Support fused too strongly"| K["Increase Z-gap, reduce interface density or layers"]
    I -->|"Bubbles or clogs"| C
    I -->|"Poor surface under overhang"| L["Add interface layers, lower speed, check cooling"]
    I -->|"Yes"| M["Save profile"]
    J --> H
    K --> H
    L --> H
```

#### Step 1: Pairing and compatibility check

Confirm that the support and model nozzle temperatures overlap or that the machine uses separate hotends. Check bed temperature overlap and any adhesion-promoting or release behavior in the manufacturer's table.

#### Step 2: Drying and storage

Dry the water-soluble support thoroughly and print from a sealed dry box. Tuning on wet support gives misleading results, so confirm dry filament first. Also dry the model material per its own requirements.

#### Step 3: Tune each material separately

Calibrate temperature, flow, retraction and pressure advance for the model material and for the support material independently before combining them. Run a temperature tower for each. Support materials often print best at the lower end of their windows to avoid degradation and oozing.

Check required volumetric flow:

$$Q = w \cdot h \cdot v$$

where $Q$ is volumetric flow in mm³/s, $w$ is extrusion width in mm, $h$ is layer height in mm and $v$ is print speed in mm/s.

**Example**

With $w = 0.45$ mm, $h = 0.2$ mm and $v = 30$ mm/s:

$$Q = 0.45 \times 0.2 \times 30 = 2.7\ \text{mm}^3/\text{s}$$

PVA and BVOH are usually printed slowly, and many setups handle roughly 2 to 6 mm³/s for them [Inference, hardware dependent]. Slower speeds improve interface bonding and bridging.

#### Step 4: Purge, prime and ooze control

On single-nozzle multi-material machines, purge volume must clear the previous material from the nozzle. When changing from a high-temperature model material to PVA, residual heat can degrade the support, so low-dwell sequences and appropriate temperature stepping are needed. For independent hotends, use ooze shields, prime towers or wipe towers to keep the idle nozzle from dripping on the part. Consider the total waste, because towers can use more material than the part.

#### Step 5: Interface settings

Set Z-gap, XY offset, interface layers, density and pattern per the tables above. Dissolvable interface layers can use a tighter Z-gap than breakaway supports because the support will dissolve and not tear.

#### Step 6: Calibration print

Print an overhang and bridge test, a support-contact test and, for soluble supports, an internal channel test. Evaluate:

- Does the support stay attached through the whole print?
- Does the part surface under the support show sagging, gaps or pitting?
- Does the support release or dissolve as expected?
- How long does the dissolution take?
- Does the model material tolerate the bath without swelling or warping?

#### Step 7: Process documentation

Record the working Z-gap, temperatures, tower settings and dissolution procedure for the material pair, since pairing quality depends strongly on the specific grade combination.

### Example Slicer Profile

**Example**

A generic starting point for printing a PLA model with a BVOH or PVA support interface on a dual-extruder machine, in a PrusaSlicer-style key-value format. Treat these values as starting points, not a validated profile.

```ini
# Model extruder: PLA
filament_type = PLA
temperature = 205
first_layer_temperature = 210
bed_temperature = 55
first_layer_bed_temperature = 60
extrusion_multiplier = 0.98
min_fan_speed = 100
max_fan_speed = 100
bridge_fan_speed = 100
disable_fan_first_layers = 1
retract_length = 0.8
retract_speed = 40

# Support extruder: BVOH or PVA (water-soluble)
# filament_type = PVA
# temperature = 200
# first_layer_temperature = 205
# extrusion_multiplier = 0.95
# min_fan_speed = 50
# max_fan_speed = 80
# retract_length = 1.0
# retract_speed = 25
# max_volumetric_speed = 3

# Shared support settings
support_material = 1
support_material_extruder = 2
support_material_interface_extruder = 2
support_material_contact_distance = 0.1
support_material_xy_spacing = 60%
support_material_interface_layers = 2
support_material_interface_spacing = 0.2
support_material_interface_speed = 50%
support_material_pattern = rectilinear
support_material_spacing = 2.5
support_material_threshold = 50
wipe_tower = 1
wipe_tower_width = 60
ooze_prevention = 1
standby_temperature_delta = -5
```

For a breakaway interface on a single-material print, a typical adjustment is `support_material_contact_distance = 0.25`, `support_material_interface_layers = 2`, `support_material_interface_spacing = 0.4`, a tree or organic support style, and `support_material_xy_spacing = 70%`.

Equivalent Klipper pressure advance setting for the support extruder (value must be calibrated per printer and material):

```ini
[extruder1]
pressure_advance: 0.06
```

**Output**

With dry support filament, a compatible pairing and a tuned profile, expect:

- Smooth, unmarked surfaces under overhangs after dissolution, with surface quality limited by interface layer height and the Z-gap
- Clean internal channels where water reaches the support
- Successful bridging over soluble interface with little sag
- Wet-looking residue or a slick film that rinses away
- For breakaway supports, clean separation with light finishing marks under overhangs, and sanding or filling needed for cosmetic faces [Inference]

### Post-Processing

#### Dissolving supports

1. Remove any accessible bulk support by hand or with flush cutters to reduce bath load.
2. Submerge the part in clean, warm (not hot) water in a container large enough for water circulation.
3. Agitate, using a magnetic stirrer, aquarium pump, ultrasonic bath or periodic manual stirring.
4. Change the water as it becomes viscous or cloudy.
5. Check progress periodically, and flush internal channels with a syringe or pressurized water.
6. Rinse the part, then dry it fully, using gentle warmth or air drying, particularly for hygroscopic models such as nylon.
7. Inspect for remaining residue, and repeat if needed.

**Bath chemistry notes:** some proprietary soluble supports for engineering materials require an alkaline or heated bath, and supplier instructions must be followed. Do not use unknown chemical additives that could damage the model material, and test on a sacrificial part.

#### Removing breakaway supports

- Support the part and remove supports by peeling in the direction that minimizes load on thin features.
- Use flush cutters, tweezers, picks and hobby knives with care.
- Warm the part slightly (for materials that become tougher when warm) or cool it (for materials that become more brittle) if the supplier recommends it. Results vary with material pair [Inference].
- Sand, scrape or file remaining contact marks, and fill or coat cosmetic surfaces if needed.
- Wear eye protection when snapping supports, since fragments fly.

#### Dissolved support disposal and cleanup

Dilute PVA and BVOH solutions are generally considered low-toxicity and biodegradable, but release into wastewater and septic systems should follow local regulations and supplier guidance. Large volumes of dissolved polymer raise chemical oxygen demand in wastewater [Inference]. HIPS-in-limonene baths are flammable and require proper solvent handling and disposal.

### Troubleshooting Guide

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Bubbles, popping, foamy extrusion of the support | Moisture in PVA or BVOH | Dry thoroughly and print from a heated, sealed dry box |
| Support nozzle clogs | Carbonized PVA, excessive dwell, overheated hotend | Lower temperature, retract or purge before idle periods, replace or clean nozzle |
| Support filament snaps in the feed path | Brittle dry filament, sharp bends | Use large-radius guides, keep path short, keep humidity controlled |
| Support peels off the bed or part during printing | Low adhesion, too large Z-gap, thermal mismatch | Reduce Z-gap, increase interface density, adjust bed temperature, check pairing |
| Support fused too strongly (breakaway) | Z-gap too small, interface too dense, temperature too high | Increase Z-gap, reduce interface density, lower nozzle temperature |
| Rough or pitted surface under overhang | Large Z-gap, too few interface layers, poor cooling | Reduce Z-gap, add interface layers, slow interface speed, improve cooling |
| Support will not dissolve | Wrong water temperature, thick support, saturated bath, crystalline fully hydrolyzed PVA | Warm the water, agitate, change water, thin or perforate the support, extend soak time |
| Part warps or softens in the bath | Water too hot for the model material | Use cooler water and longer soak |
| Model swells or weakens after the bath | Hygroscopic model material (nylon, TPU) | Limit soak time, dry the part thoroughly, test on sacrificial parts |
| Strings and blobs of support on the part | Ooze from the idle nozzle | Use ooze shield or prime tower, adjust standby temperature and retraction |
| Contamination of colors or materials at transitions | Insufficient purge | Increase purge volume, adjust sequence |
| Excess waste | Large purge or prime towers | Print support interface only, optimize purge volumes, use independent hotends |
| Support degrades during long prints | Support sitting in a hot nozzle or hot chamber | Lower standby temperature, retract filament, limit chamber temperature |
| Sticky residue after dissolution | Dissolved polymer film | Rinse thoroughly with clean water and dry |
| Support material pairing fails | Incompatible temperatures or chemistry | Check manufacturer compatibility tables, change the pairing or use independent hotends |

Behavior varies with printer, hotend, filament formulation and environment. Use the values in this reference as starting points and verify them with calibration prints.

### Design Guidance for Supported Parts

- **Minimize supports:** orient the part to reduce overhangs, use chamfers instead of horizontal ledges and keep overhangs within the printable angle.
- **Design for removal:** leave access for tools in breakaway supports, and design drain and flow channels for soluble supports so water reaches interior volumes.
- **Internal channels and captive parts:** soluble supports enable assemblies with captive moving parts and internal fluid channels. Leave clearances and flow paths, and verify that water can reach all support.
- **Support interface faces:** keep cosmetic faces away from support contact whenever possible.
- **Hole and bridge geometry:** teardrop-shaped holes and 45° chamfers reduce supports.
- **Clearances for printed-in-place assemblies:** gaps of roughly 0.3 to 0.6 mm are typical for support-free separation, and soluble supports allow tighter gaps [Inference].
- **Thin features:** avoid fragile unsupported features that may break during breakaway removal.
- **Dissolution time:** thin, perforated supports dissolve faster, so avoid solid blocks of support.
- **Material efficiency:** use dedicated materials only at the interface, and use cheaper support for the bulk.

### Safety, Environmental and Handling

- Heated PVA and BVOH emit odors and volatile compounds as they degrade, and overheated PVA may release acetic acid and other decomposition products [Inference, grade dependent]. Print in a ventilated area and avoid overheating or long dwell.
- Hot nozzles and beds cause burns. Allow them to cool before maintenance, and take care when clearing clogs.
- Limonene baths for HIPS and other solvents are flammable and require ventilation, no ignition sources and proper disposal.
- Warm water baths with electrical stirrers or heaters need ordinary electrical safety around liquids.
- Do not use food containers for support dissolution baths, and label baths clearly.
- Wear eye protection when snapping breakaway supports.
- Keep thermal runaway protection enabled and do not leave heated machines unattended without appropriate safeguards.
- Dispose of dissolved polymer according to local regulations. Do not assume a biodegradable polymer is safe for all drains.
- Sanding or machining supports and models produces dust. Use wet methods or local extraction for filled materials.

### Choosing Between Water-Soluble, Breakaway and Same-Material Supports

| Requirement | Suggested Choice |
| --- | --- |
| Internal channels, captive geometry, enclosed cavities | Water-soluble support (PVA or BVOH) or proprietary soluble system |
| Best possible surface finish under overhangs | Water-soluble support |
| PLA model on a dual-extruder machine | PVA or BVOH |
| ABS or ASA model with a dedicated support | HIPS (limonene) or BVOH, depending on grade |
| Nylon or other engineering model material | BVOH, proprietary supports or dedicated breakaway |
| Fast post-processing, accessible overhangs | Breakaway support or tuned same-material support |
| Single-nozzle machine | Same-material support with tuned Z-gap and tree supports |
| Minimize waste and cost | Same-material or interface-only dedicated support |
| Avoid wastewater and long baths | Breakaway support |
| Humid environment without a dry box | Breakaway or same-material support |
| High-temperature polymers (PEI, PEEK, PEKK, PPSU) | Vendor-matched soluble or breakaway support system |
| Lowest-effort functional printing | Same-material support with sensible settings |

**Conclusion**

Dedicated support materials separate the demands of structural support from those of the final part, enabling cleaner surfaces, complex overhangs, internal channels and printed-in-place assemblies. Water-soluble materials (PVA and BVOH) deliver the best surfaces and reach enclosed cavities, but they need strict moisture control, careful pairing, compatible temperatures and a dissolution process that takes time. Breakaway supports trade surface quality for speed and simplicity, working best with accessible overhangs and well-tuned Z-gaps and interfaces. Success depends on choosing a compatible pair from the manufacturer's data, drying and storing water-soluble filaments properly, tuning each material separately before combining them, controlling ooze, purge and waste, and designing parts with the removal method in mind. Because pairing behavior depends on specific grades, hotends and settings, validate each combination with calibration prints.

**Related Topics**

- Multi-material and tool-changer systems, purge and prime tower optimization
- Moisture sorption, drying and humidity-controlled storage of hygroscopic filaments
- Polymer interdiffusion and interfacial adhesion in material extrusion
- Support structure generation: tree, organic and snug supports
- HIPS and limonene dissolution for ABS-family parts
- Printed-in-place mechanisms and captive-part design
- Dissolution kinetics and polymer solubility
- Independent dual-extruder (IDEX) printing and ooze control
- Interface layer design and Z-gap optimization
- Vendor-matched soluble and breakaway systems for high-performance polymers
- Surface finishing of support-contact surfaces
- Waste reduction in multi-material printing