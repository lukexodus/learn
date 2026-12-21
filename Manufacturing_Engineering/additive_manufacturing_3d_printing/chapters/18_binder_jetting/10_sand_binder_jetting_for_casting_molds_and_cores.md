## Sand Binder Jetting for Casting Molds and Cores


### Overview

**Binder Jetting (BJ)** is an additive manufacturing process in which a print head selectively deposits liquid binder into a spread powder bed, layer by layer. In **sand binder jetting**, the powder is foundry sand (silica, chromite, zircon, or ceramic beads) and the printed result is a **mold** or **core** for metal casting. The sand is not melted or sintered. The binder polymerizes or gels to form a rigid, porous, gas-permeable body that survives pouring and then breaks down so the casting can be shaken out.

Printed sand tooling removes the need for **patterns** (the master shapes pressed into sand) and **core boxes** (the tools that shape cores). It lets designers integrate gating, venting, and internal passages that cannot be molded or assembled conventionally. The metal casting itself is still produced by conventional pouring, so alloy properties, metallurgy, and solidification physics are those of sand casting.

**Key Points**

- The printed sand body is a porous composite: grains, a small fraction of cured binder (typically on the order of 1–3 % by weight of sand), and open pore space (about 40–45 % by volume).
- Three binder families dominate: **furan** (acid-catalyzed furfuryl-alcohol resin), **phenolic** (heat-cured), and **inorganic** (sodium-silicate type). Each trades strength, emissions, shakeout, and metal compatibility differently.
- Sand type governs thermal expansion, chilling power, and resistance to metal penetration. Binder type governs gas evolution, cure behavior, and casting defects tied to nitrogen, sulfur, carbon, or alkali.
- The main design constraints are mold gas venting, core buoyancy and support, metal penetration, thermal-expansion defects, and powder removal from internal cavities.
- Values here are representative. Behavior varies with sand lot, binder, printer, humidity, and alloy, and should be confirmed with test bars and trial castings.

### Process Chain

```mermaid
flowchart TD
    A[Casting CAD and requirements] --> B[Casting simulation - fill and solidification]
    B --> C[Mold and core design - split, gating, venting, core prints, shrink scaling]
    C --> D[Job preparation - nesting, slicing, binder settings]
    D --> E[Sand mixing - sand plus activator or additive]
    E --> F[Layer-wise printing - recoat, jet binder]
    F --> G[Cure in build box - ambient, oven, or heat assist]
    G --> H[Unpacking and depowdering]
    H --> I[Inspection - scan, fit check, test bars]
    I --> J{Acceptable?}
    J -- No --> C
    J -- Yes --> K[Refractory coating and drying]
    K --> L[Assembly - cores, chills, filters, closing]
    L --> M[Pouring]
    M --> N[Cooling and shakeout]
    N --> O[Casting cleaning and finishing]
    H --> P[Loose sand collection]
    N --> Q[Spent sand collection]
    P --> R[Sieving and reclamation]
    Q --> R
    R --> E
```

### Printed Mold Assembly

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Printed Mold and Core Assembly, Cross-Section (svg_diagram)</title>
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Printed Mold and Core Assembly, Cross-Section (svg_diagram)</text>
<rect x="100" y="60" width="500" height="110" fill="#f3e9d2" stroke="#8a7a55" />
<rect x="100" y="170" width="500" height="110" fill="#f3e9d2" stroke="#8a7a55" />
<polygon points="112,44 178,44 160,60 130,60" fill="#ffffff" />
<rect x="130" y="60" width="30" height="94" fill="#ffffff" />
<rect x="130" y="140" width="100" height="14" fill="#ffffff" />
<rect x="230" y="125" width="240" height="100" fill="#ffffff" />
<rect x="430" y="60" width="30" height="65" fill="#ffffff" />
<line x1="90" y1="170" x2="610" y2="170" stroke="#c0392b" stroke-dasharray="6,4" stroke-width="1.5" />
<path d="M210,172 L270,172 L270,160 L430,160 L430,172 L490,172 L490,188 L430,188 L430,200 L270,200 L270,188 L210,188 Z" fill="#d9a066" stroke="#8a5a2b" />
<text x="145" y="38" text-anchor="middle" font-size="11" fill="#333333">Pouring basin</text>
<text x="92" y="104" text-anchor="end" font-size="11" fill="#333333">Sprue</text>
<line x1="96" y1="100" x2="130" y2="100" stroke="#555555" />
<text x="205" y="112" text-anchor="middle" font-size="11" fill="#333333">Runner / ingate</text>
<line x1="205" y1="116" x2="205" y2="139" stroke="#555555" marker-end="url(#arr)" />
<text x="330" y="95" text-anchor="middle" font-size="11" fill="#5a4a25">Cope (printed sand)</text>
<text x="350" y="146" text-anchor="middle" font-size="11" fill="#333333">Cavity (metal fills)</text>
<text x="350" y="184" text-anchor="middle" font-size="11" fill="#3b2a12">Printed core</text>
<text x="612" y="96" font-size="11" fill="#333333">Riser / vent</text>
<line x1="460" y1="92" x2="608" y2="92" stroke="#555555" />
<text x="612" y="174" font-size="11" fill="#c0392b">Parting line</text>
<text x="92" y="184" text-anchor="end" font-size="11" fill="#333333">Core print</text>
<text x="92" y="197" text-anchor="end" font-size="11" fill="#333333">(locates, vents)</text>
<line x1="96" y1="180" x2="209" y2="180" stroke="#555555" marker-end="url(#arr)" />
<line x1="488" y1="182" x2="596" y2="238" stroke="#1f4e79" stroke-dasharray="4,3" marker-end="url(#arr)" />
<text x="350" y="244" text-anchor="middle" font-size="11" fill="#5a4a25">Drag (printed sand)</text>
<text x="350" y="266" text-anchor="middle" font-size="11" fill="#1f4e79">Binder gas exits through porous sand and core prints (dashed arrow)</text>
<rect x="100" y="305" width="16" height="12" fill="#f3e9d2" stroke="#8a7a55" />
<text x="122" y="315" font-size="11" fill="#333333">Printed mold sand</text>
<rect x="270" y="305" width="16" height="12" fill="#d9a066" stroke="#8a5a2b" />
<text x="292" y="315" font-size="11" fill="#333333">Printed core sand</text>
<rect x="450" y="305" width="16" height="12" fill="#ffffff" stroke="#8a7a55" />
<text x="472" y="315" font-size="11" fill="#333333">Open channels and cavity</text>
<text x="380" y="352" text-anchor="middle" font-size="11" fill="#555555">Schematic only, not to scale</text>
</svg>

### Printer Architecture and Process Parameters

A sand binder jetting system consists of a **recoater** (spreads a thin sand layer, often with a counter-rotating roller or a blade), a **drop-on-demand print head array** (typically piezoelectric, jetting picoliter-scale droplets), a **build box** that lowers by one layer thickness after each layer, and a curing provision (ambient hold, heated box, or an external oven). Large machines can print molds measuring more than a metre in each axis.

Two delivery architectures are common. [Inference] Exact formulations are vendor-specific.

- **Pre-activated sand with liquid resin.** The sand is mixed with a small amount of curing agent (for furan, an acid activator) before spreading, and the print head jets the liquid resin. Curing begins where resin contacts activator.
- **Sand with a powder additive and liquid inorganic binder.** The sand is blended with a reactive powder additive, and an aqueous silicate-type binder is jetted. The binder hardens by reaction and dehydration, often assisted by heat.

| Parameter | Representative range | Effect |
| --- | --- | --- |
| Layer thickness | ~0.2–0.4 mm | Thicker layers print faster but increase stair-stepping and reduce feature resolution |
| Sand grain size | ~100–250 µm mean (AFS grain fineness number roughly 40–80) | Finer sand gives smoother surfaces and higher strength per binder but lower permeability |
| Binder level | ~1–3 % of sand mass (formulation-dependent) | Raises strength and gas evolution together |
| Printed bulk density | ~1.4–1.6 g/cm³ | Sets pore volume, permeability, and thermal behavior |
| Binder saturation of pore volume | Low, often a few percent | Much lower than in metal binder jetting, which keeps sand permeable |
| Cure | Ambient hours to oven cycles, formulation-dependent | Controls green strength and handling readiness |
| Layer cycle time | Tens of seconds per layer on large beds | Sets volumetric build rate |

**Build rate.** Volumetric throughput is approximately the bed area times layer thickness divided by layer cycle time:

$$\dot{V} \approx \frac{A_{bed}\,t_L}{t_{cycle}}$$

For a 1.8 m² bed, $t_L = 0.3$ mm, and $t_{cycle} = 30$ s, each layer covers $1.8 \times 0.0003 = 5.4\times10^{-4}$ m³ (0.54 L), giving roughly 65 L/h if the whole bed is used. [Inference] Real throughput is lower because of job height, partial bed use, and non-print time, so vendor figures should be treated as upper bounds.

**Stair-stepping.** For a surface inclined at angle $\beta$ from horizontal (0° flat, 90° vertical), the maximum deviation from the intended surface is approximately:

$$h_c \approx t_L \cos\beta$$

so shallow slopes show the worst stair-stepping, while vertical walls show none. With $t_L = 0.3$ mm and $\beta = 10^\circ$, $h_c \approx 0.30$ mm. Orienting critical surfaces vertically, or coating the printed surface, reduces the effect on the casting.

### Foundry Sands

**Sand properties that matter.** Grain shape (rounded grains pack and flow better and need less binder), grain size distribution, grain density, thermal expansion, thermal conductivity and heat capacity, chemical reactivity with the molten metal, and cost.

| Sand | Grain density (approx.) | Thermal expansion behavior | Notes |
| --- | --- | --- | --- |
| Silica (quartz) | ~2.65 g/cm³ | High, with a sharp step near 573 °C (alpha–beta quartz inversion), of the order of 1–1.5 % linear by about 600 °C | Lowest cost and most common. Expansion drives veining and scabbing in some castings. |
| Chromite | ~4.3–4.8 g/cm³ | Low | High chilling effect and good resistance to metal penetration. Used for steel and heavy sections and as facing sand. |
| Zircon | ~4.6–4.7 g/cm³ | Low | High refractoriness and chilling power. Costly, used for critical surfaces and coatings. |
| Olivine | ~3.2–3.4 g/cm³ | Moderate | Silica-free, used where silica dust or reactions with the metal are concerns (for example some manganese steels). |
| Ceramic beads (aluminosilicate, mullite-type) | Varies by product | Low, near-spherical grains | Excellent flow, packing, and thermal stability. Higher cost, often reclaimed repeatedly. |
| Fused silica | ~2.2 g/cm³ | Very low | Dimensionally stable at temperature. Used for demanding thermal-shock cases. |

[Inference] The expansion and density values are typical references, and they vary with source, purity, and temperature range. Check supplier data.

**Grain fineness number (GFN).** The AFS (American Foundry Society) **grain fineness number** summarizes sieve analysis as a weighted average. With $w_i$ the mass percent retained on sieve $i$ and $M_i$ the standard multiplier for that sieve:

$$\text{GFN} = \frac{\sum_i w_i M_i}{\sum_i w_i}$$

The standard multipliers for common sieves are: 20 mesh (10), 30 (20), 40 (30), 50 (40), 70 (50), 100 (70), 140 (100), 200 (140), 270 (200), and pan (300). Higher GFN means finer sand. Verify the sieve series against the current AFS test procedure.

**Packing and pore structure.** For a printed body of bulk density $\rho_b$ and grain density $\rho_g$, solid volume fraction is $\phi = \rho_b/\rho_g$ and porosity is $\varepsilon = 1-\phi$. At $\rho_b = 1.5$ g/cm³ and $\rho_g = 2.65$ g/cm³, $\varepsilon \approx 0.43$.

### Binder Systems

| Binder | Chemistry | Cure | Strengths | Limitations | Typical alloys |
| --- | --- | --- | --- | --- | --- |
| Furan | Furfuryl-alcohol-based resin, often modified with urea, formaldehyde, or phenol. Acid-catalyzed polycondensation. | Ambient cure over hours, accelerated by moderate heat | High strength, good collapsibility, broad alloy use | Nitrogen and sulfur from modifier and acid can cause casting defects in some alloys. Odor and emissions. Activated sand has limited shelf life. | Iron, steel (with low-nitrogen grades), aluminum, copper alloys |
| Phenolic | Phenol–formaldehyde resole-type resin, heat-cured | Oven or elevated-temperature cure | Lower nitrogen and sulfur, good thermal stability | Needs a cure step, phenol and formaldehyde emissions, longer cycle | Steel, iron, some non-ferrous |
| Inorganic (silicate-based) | Aqueous sodium-silicate-type binder, hardened by dehydration and gelation, often with a powder promoter | Heat, microwave, or controlled drying | Very low smoke and organic gas, no organic-gas defects | Moisture sensitivity, strength loss on storage in humid air, poorer shakeout after hot exposure, alkali buildup in reclaimed sand | Aluminum, copper alloys, some iron |

**Furan cure chemistry.** Acid catalysis polymerizes furfuryl alcohol with release of water, in an exothermic condensation. The cure rate is thermally activated, so the time to reach a given degree of cure scales as:

$$t_{cure}(T) \approx t_{ref}\exp\left[\frac{E_a}{R}\left(\frac{1}{T}-\frac{1}{T_{ref}}\right)\right]$$

with $E_a$ the apparent activation energy, $R = 8.314$ J/(mol·K), and temperatures in kelvin. For an illustrative $E_a = 70$ kJ/mol, warming a box from 20 °C to 40 °C shortens cure time by a factor of about 6. [Inference] Actual factors depend on formulation, sand acid demand, and humidity, so cure schedules should be taken from test-bar data.

**Strength mechanism.** Strength comes from **binder bridges** at grain contacts. A Rumpf-type relation for tensile strength of a particulate with point-contact bonds scales as:

$$\sigma_t \propto \frac{1-\varepsilon}{\varepsilon}\,\frac{k\,F_c}{d^{2}}$$

where $k$ is the average coordination number, $F_c$ the bond force at one contact, and $d$ the grain diameter. [Inference] The numerical prefactor depends on formulation and is not reliable for prediction, but the trends hold: finer sand gives more contacts per volume and higher strength per unit binder, while permeability falls roughly as $d^{2}$. Fine sand therefore trades gas venting for strength and surface finish.

**Binder content and saturation.** If $w_b$ is the binder mass fraction relative to sand and $V_{pore}$ is the pore volume, binder saturation is $S = V_b/V_{pore}$. Sand systems run at low saturation, so the printed body stays permeable.

**Alloy-binder interactions.**

- **Nitrogen** from urea-modified furan resins can dissolve in molten steel and form pinholes or fissures on solidification. Low-nitrogen resins are used for steel.
- **Sulfur** from sulfonic acid catalysts can diffuse into ductile iron and degrade graphite nodule formation at the casting surface (degenerate graphite). Acid choice and coatings manage this.
- **Alkali** from silicate binders lowers sand refractoriness and can flux silica at high temperature, which makes shakeout harder and contaminates reclaimed sand.
- **Moisture** in any binder or sand is a gas source, and for magnesium alloys it is a reaction hazard.

### Mold and Core Properties and Test Methods

| Property | Meaning | Method (representative) |
| --- | --- | --- |
| Green or cured strength | Transverse (flexural) or tensile strength of printed bars | Test bars printed in the job and broken after cure. AFS-type or vendor procedures |
| Permeability | Ease of gas flow through the body | AFS permeability meter |
| Gas evolution | Volume of gas released per mass of sand when heated | Heated-sample gas volume test |
| Loss on ignition (LOI) | Mass fraction of organics burned off | Furnace burn-off of a sample |
| Grain fineness | Size distribution | Sieve analysis, GFN |
| Acid demand value (ADV) and pH | Sand's reaction with acid catalyst | Titration. Important for furan |
| Moisture | Water content of sand and printed body | Gravimetric or moisture analyzer |
| Thermal expansion | Hot dimensional change | Dilatometry |
| Dimensional accuracy | Printed versus nominal | CMM or optical scan |

[Inference] Typical printed furan sand has flexural strength on the order of low single-digit MPa and AFS permeability numbers on the order of 100–300, but ranges depend on sand, binder level, and cure.

**AFS permeability number.** The standard test passes 2000 cm³ of air through a 5.08 cm tall specimen:

$$P = \frac{V\,h}{p\,A\,t}$$

with $V = 2000$ cm³, $h = 5.08$ cm, $p$ the air pressure in g/cm², $A = 20.268$ cm² the specimen area, and $t$ the time in minutes. $P$ is proportional to Darcy permeability $k$, and for air at about 20 °C the conversion is approximately:

$$k\ (\text{m}^2) \approx 3.06\times10^{-13}\,P$$

For packed spheres, the Kozeny–Carman relation estimates $k$:

$$k = \frac{d^{2}\varepsilon^{3}}{180\,(1-\varepsilon)^{2}}$$

For $d = 0.2$ mm and $\varepsilon = 0.43$, this gives $k \approx 5\times10^{-11}$ m², the same order as measured foundry sands.

### Design for Printed Molds and Cores

#### Design freedoms

- **No pattern or parting-line constraints.** Molds can be printed monolithically (no cope/drag split, so no mismatch or flash) or in sections for depowdering and handling.
- **Integrated gating and risering.** Swirl runners, filters pockets, risers, and vents can follow simulation results rather than machining limits.
- **Consolidated cores.** Several cores that would be glued or assembled become one printed core, removing core-to-core misalignment.
- **Complex internal passages.** Water jackets, oil galleries, and conformal channels can be cast in place.
- **Locating features.** Datums, core prints, and snap-fit features can be printed.
- **Pockets for chills and inserts.** Printed pockets locate metal chills (heat-extraction blocks) and inserts accurately.

#### Design guidelines (representative)

| Feature | Guideline |
| --- | --- |
| Minimum wall or core section | Typically a few millimetres. Thin walls break during depowdering and under metallostatic load. [Inference] Check vendor guidelines. |
| Powder escape paths | Every internal cavity needs openings large enough to pour out or vacuum loose sand. Avoid long, narrow, blind channels. |
| Core prints | Large enough to carry core weight, buoyancy, and metal impact. Include small clearance (a fraction of a millimetre) so cores seat without forcing. |
| Venting | Provide gas paths from the core interior to the outside through core prints or printed vent channels. |
| Orientation | Strength is often lower across layers than within a layer, so orient thin, loaded features accordingly. Place critical casting surfaces vertical to reduce stair-stepping. |
| Pattern allowance | Scale the geometry for the metal's solidification contraction. |
| Corners | Fillets reduce erosion and stress concentration on mold surfaces. |
| Sand removal sequence | Plan how the last loose sand exits after the printed body has cured. |

**Shrinkage scaling.** If the casting contracts linearly by fraction $s$ from pouring to room temperature, the mold cavity is oversized by:

$$S = \frac{1}{1-s}$$

Representative linear contraction values are about 0.8–1 % for gray iron, about 1.3 % for aluminum alloys, and about 2 % for carbon steel. [Inference] Values depend on alloy, section, and mold restraint, so foundry-specific allowances should be used. The printed sand itself shows little dimensional change after cure, but this should be verified for each binder and cure schedule.

**Dimensional tolerance.** Printed-sand castings commonly reach ISO 8062 casting tolerance grades in the range of roughly CT8–CT10. [Inference] Tolerance depends on casting size, alloy, and gating, and is generally governed by the casting process as much as by the printer.

#### Casting loads that the printed body must withstand

**Metallostatic pressure.** At depth $h$ below the metal free surface, a mold wall sees pressure:

$$P = \rho_m\,g\,h$$

with $\rho_m$ the molten-metal density. Higher-density metals load the mold much more than aluminum.

**Metal velocity.** Neglecting losses, metal speed at an ingate is approximately $v = \sqrt{2gh}$, so the mold surface near the gating must resist erosion at a few metres per second.

**Core buoyancy.** A core submerged in liquid metal experiences an upward force:

$$F_b = (\rho_m - \rho_c)\,V_c\,g$$

where $\rho_c$ is the effective core density and $V_c$ the core volume. The core prints must resist this force with adequate bearing area and the casting design may need chaplets (metal supports) or additional core prints.

**Metal penetration threshold.** Molten metal that does not wet the sand has contact angle $\theta > 90^\circ$. It enters a pore of radius $r$ only if the applied pressure exceeds:

$$P_{pen} = -\frac{2\gamma\cos\theta}{r}$$

where $\gamma$ is the liquid-metal surface tension. A refractory coating reduces the effective pore radius at the surface and raises $P_{pen}$. [Inference] Oxides such as iron oxide can lower the contact angle and promote chemical penetration and burn-on, so the threshold is a simplified guide.

### Refractory Coatings

A **mold coating** (also called a core wash or mold wash) is a thin refractory layer applied to the cavity surface. It:

- fills surface pores and smooths stair-stepping,
- blocks metal penetration and chemical attack,
- limits sand-metal reactions that cause burn-on and veining,
- improves casting surface finish, and
- can add a thermal barrier or a gas barrier, depending on the filler.

| Coating base | Fillers (examples) | Drying | Considerations |
| --- | --- | --- | --- |
| Alcohol-based | Zircon, graphite, alumina, magnesia | Flame-dried or air-dried | Fast drying but flammable and VOC-emitting. Common for furan sand. |
| Water-based | Zircon, graphite, alumina, silica-alumina | Oven-dried | Lower VOC. Water may weaken some binders (especially silicate) and needs full drying to avoid gas. |

Coating thickness is typically a few tenths of a millimetre. Graphite fillers are common for iron, and zircon or alumina fillers for steel. [Inference] Compatibility of coating, binder, and alloy should be confirmed by trial. A coating that is too thick can crack, flake, or trap gas, while one that is too thin leaves penetration paths.

### Metal–Mold Interactions and Casting Defects

**Thermal expansion.** The hot face of a mold expands while the cooler backing does not, producing compressive stress in the hot layer. For a constrained biaxial surface layer:

$$\sigma \approx -\frac{E_h\,\varepsilon_{th}}{1-\nu}$$

with $E_h$ the layer's effective modulus at temperature, $\varepsilon_{th} = \int\alpha\,dT$ the thermal strain, and $\nu$ Poisson's ratio. When this stress exceeds the strength of the hot layer, the surface buckles or cracks. The sharp silica inversion near 573 °C is particularly damaging, which is why low-expansion sands and coatings are used where this matters.

**Solidification time (Chvorinov's rule).** Casting solidification time depends on its volume-to-surface-area ratio (modulus $M = V/A$):

$$t_s = B\,M^{2}, \qquad B = \frac{\pi}{4\,k_m\rho_m c_m}\left(\frac{\rho_c\left[L_f + c_c\,\Delta T_{sh}\right]}{T_f - T_0}\right)^{2}$$

where $k_m$, $\rho_m$, and $c_m$ are the mold's thermal conductivity, density, and specific heat, $\rho_c$ is the casting density, $L_f$ is latent heat, $c_c$ is the casting specific heat, $\Delta T_{sh}$ is superheat, $T_f$ is the freezing temperature, and $T_0$ is the initial mold temperature. A mold with higher thermal effusivity $\sqrt{k_m\rho_m c_m}$ extracts heat faster, so chromite or zircon facing sand shortens local solidification time and acts as a mild chill.

| Defect | Cause | Typical remedy |
| --- | --- | --- |
| Veining and finning | Cracks in the hot sand surface fill with metal | Low-expansion sand or coating, lower pouring temperature, adequate binder strength |
| Scabs and buckles | Hot-face spalling from expansion | Chromite or zircon facing, coating, better sand |
| Mechanical penetration | Metal pressure exceeds capillary threshold | Finer sand, coating, lower metallostatic head |
| Burn-on and chemical penetration | Metal oxides react with silica (for example fayalite in iron) | Coating, chromite or zircon facing, reduce superheat |
| Blowholes and pinholes (gas) | Binder gas, moisture, or hydrogen enters the metal | Improve venting, reduce binder level, dry molds and coatings, lower-gas binder |
| Nitrogen pinholes (steel) | Nitrogen from urea-bearing resin | Low-nitrogen resin, coating |
| Degenerate graphite (ductile iron) | Sulfur from sulfonic acid or other sources | Sulfur-free or low-sulfur catalyst, coating |
| Core floating or shift | Buoyancy, inadequate prints | Larger prints, chaplets, redesign |
| Erosion and washout | High velocity metal on weak mold surface | Rounded gating, filters, strengthen surface |
| Mold collapse | Insufficient strength or cure | Verify cure, test bars, adjust binder or thickness |
| Hard shakeout (inorganic binders) | Alkali-fluxed sand holds strength after pouring | Controlled binder level, shakeout aids, designed breakdown |

### Alloy Considerations

| Alloy family | Typical sand and binder pairing | Cautions |
| --- | --- | --- |
| Gray and ductile iron | Silica with furan or phenolic, graphite or zircon coating | Sulfur effects in ductile iron, penetration and burn-on, expansion defects |
| Carbon and low-alloy steel | Chromite or zircon facing, low-nitrogen furan or phenolic, zircon or alumina coating | Nitrogen pinholes, high pouring temperature, burn-on |
| Aluminum | Silica with furan, phenolic, or inorganic, with attention to gas | Hydrogen pickup from moisture, gas porosity from organic binder, low pouring temperature reduces thermal damage |
| Copper alloys (bronze, brass) | Silica with furan or inorganic | Gas and penetration at pouring temperatures, zinc fume control |
| Magnesium | Specially inhibited sand and binders | Strong reaction with moisture and some oxides, strict fire controls |
| Titanium and reactive alloys | Generally not poured into sand molds | Reactivity with silica needs specialized ceramic molds |

### Sand Reclamation and Environment

Because only a fraction of the build box volume is printed binder-bearing sand, most of the sand in each job is unbonded and available for reuse. After pouring, the bonded sand in the mold is also recoverable.

- **Loose sand reuse.** Unprinted sand is sieved to remove lumps and fines, then returned to the mixer. Pre-activated sand that sat in the printer should be monitored for acid or moisture changes.
- **Mechanical reclamation.** Attrition scrubs binder films from grains, removing fines and residue.
- **Thermal reclamation.** Heating to several hundred degrees Celsius or higher burns off organic binder residue. It is especially effective for furan and phenolic sands.
- **Quality targets.** Track LOI, acid demand value, fines content, pH, moisture, and (for inorganic binders) alkali content. High LOI or alkali degrades strength, gas behavior, and refractoriness.
- **Waste.** Spent sand that cannot be reclaimed is landfilled or used in beneficial applications under local regulations.
- **Emissions.** Curing and pouring release volatile organic compounds (VOCs), formaldehyde, phenol, and furan-derived compounds. Inorganic binders reduce organic emissions but add alkali handling issues.

### Safety and Health

- **Respirable crystalline silica.** Silica sand dust is a serious inhalation hazard (silicosis, lung cancer). Use local exhaust ventilation, HEPA filtration, enclosed depowdering, respiratory protection, and exposure monitoring. In the United States the OSHA permissible exposure limit for respirable crystalline silica is 50 µg/m³ (8-hour time-weighted average). Verify the current limit and local regulations.
- **Binder and catalyst chemicals.** Furfuryl alcohol, phenol, formaldehyde, and sulfonic acids are toxic or corrosive. Silicate binders are caustic. Follow safety data sheets, ventilation requirements, and glove and eye protection rules.
- **Combustible dust and flammables.** Alcohol-based coatings and some binders are flammable. Control ignition sources and use rated equipment.
- **Molten metal.** Pouring involves splash, steam explosion (from wet molds or coatings), and burn hazards. Molds and coatings must be fully dry, and PPE and pouring procedures must be followed.
- **Heavy handling.** Printed molds and cores can be heavy. Use lifting aids and avoid shock loads that crack green parts.
- **Furnaces and ovens.** Curing ovens and drying ovens need proper ventilation for binder vapors.

### Economics and Applications

Printed sand tooling is attractive when tooling lead time, design complexity, or low volume dominate cost.

**Break-even quantity.** If conventional pattern and core-box tooling costs $C_{tool}$ and the per-unit cost is $c_{conv}$ for conventional molding versus $c_{print}$ for printed molds, then the quantity at which conventional tooling pays off is:

$$N_{BE} = \frac{C_{tool}}{c_{print} - c_{conv}}$$

For illustration, with 40,000 USD tooling, 120 USD per conventional mold, and 400 USD per printed mold, $N_{BE} \approx 143$ molds. Below that quantity, printing is cheaper, and above it conventional tooling wins, ignoring lead-time value and design-change flexibility. [Inference] Real comparisons include scrap rates, assembly labor, and re-design iterations.

**Typical applications.**

- Prototype and development castings (engine blocks and heads, transmission housings, turbocharger housings)
- Low-volume production of pump casings, impellers, valve bodies, and turbine components
- Large castings where pattern cost and lead time are prohibitive (marine, energy, mining)
- Castings with complex internal passages (manifolds, heat exchangers, hydraulic blocks)
- Obsolete-part reproduction where patterns are lost
- Architectural and art castings

### Comparison with Conventional Mold Making

| Aspect | Printed sand | Conventional pattern-based molding |
| --- | --- | --- |
| Tooling | None | Patterns, core boxes, fixtures |
| Lead time | Days from CAD to mold | Weeks to months for tooling |
| Geometric freedom | Very high (internal channels, undercuts, integrated gating) | Limited by draft, parting lines, core assembly |
| Cost per mold | Higher | Lower at volume |
| Design iteration | Cheap | Expensive (tool changes) |
| Mold density and strength | Lower density, strength tied to binder | Rammed or chemically bonded, higher compaction possible |
| Surface finish | Stair-stepping and sand texture, mitigated by coating | Pattern surface quality |
| Break-even | Low volumes | High volumes |
| Core assembly | Consolidated cores | Multiple cores glued or assembled |

### Quality Control and Metrology

- **Test bars.** Print bars in each job (orientation matching critical features) and test for strength after cure, and for permeability and gas evolution in qualification runs.
- **Sand testing.** GFN, moisture, LOI, ADV, pH, and fines on each sand lot and on reclaimed sand.
- **Dimensional verification.** Scan or CMM-measure molds and cores before assembly, particularly core prints and mating surfaces.
- **Fit check.** Dry-assemble cores in molds to confirm seating and clearances.
- **Coating thickness.** Wet or dry film gauges, and visual checks for coverage.
- **Casting inspection.** Dimensional scan against nominal, visual surface quality, radiography or CT for internal defects, and metallography for graphite or inclusion issues.
- **Process records.** Log sand lots, binder lots, humidity, cure schedule, and pour data to trace defects to causes.

### Troubleshooting Printed-Sand Process Problems

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Weak mold or core | Under-cure, low binder, stale activator, humid sand or storage | Increase cure, verify binder level, use fresh activated sand, control humidity |
| Excessive gas defects in casting | Binder level too high, wet coating, poor venting | Reduce binder, dry thoroughly, add vents, change binder |
| Distorted printed body | Uneven cure shrinkage or heat, handling shock | Uniform curing, support during handling |
| Lumps or voids in print | Poor recoating, sand agglomerates, moisture | Sieve sand, check humidity, adjust recoater |
| Rough casting surface | Coarse sand, thick layers, thin coating | Finer sand, thinner layers, better coating |
| Trapped sand in cavities | Insufficient escape paths | Add openings, reorient, vacuum assist |
| Inconsistent strength build to build | Sand lot variation, temperature drift | Track lots, standardize cure |
| Core shift or float | Buoyancy exceeds print support | Larger prints, chaplets |
| Poor shakeout | Excess binder, silicate alkali buildup | Optimize binder, adjust reclamation |
| Printed edge chipping | Too thin features, aggressive depowdering | Increase feature size, gentler cleaning |

### Practical Examples

**Example**

*Sand and binder budget for a printed mold.* This script computes sand mass, binder mass and volume, and binder saturation of the pore volume for a printed body.

```python
def binder_budget(V_mold_L, rho_bulk, rho_solid, w_binder, rho_binder):
    """Volumes in litres, densities in kg/L (g/cm^3)."""
    m_sand = V_mold_L * rho_bulk
    m_binder = m_sand * w_binder
    V_binder = m_binder / rho_binder
    phi_solid = rho_bulk / rho_solid
    V_pore = V_mold_L * (1.0 - phi_solid)
    return m_sand, m_binder, V_binder, phi_solid, V_pore, V_binder / V_pore

m_s, m_b, V_b, phi, V_p, S = binder_budget(
    V_mold_L=120.0, rho_bulk=1.50, rho_solid=2.65,
    w_binder=0.018, rho_binder=1.10)
print(f"sand mass = {m_s:.1f} kg")
print(f"binder mass = {m_b:.2f} kg (1.8 wt %)")
print(f"binder volume = {V_b:.2f} L")
print(f"solid fraction = {phi:.3f}")
print(f"pore volume = {V_p:.1f} L")
print(f"binder saturation = {100*S:.1f} % of pore volume")
```

**Output**



```
sand mass = 180.0 kg
binder mass = 3.24 kg (1.8 wt %)
binder volume = 2.95 L
solid fraction = 0.566
pore volume = 52.1 L
binder saturation = 5.7 % of pore volume
```

Binder fills only a small share of the pore space, which is why printed sand stays permeable to gas. This contrasts with metal binder jetting, where much higher saturation is typical.

**Example**

*Pouring loads, core buoyancy, and metal penetration margin.* This script estimates metallostatic pressure and core buoyancy for three alloys, and compares the pressure to a capillary penetration threshold for non-wetting iron.

```python
import numpy as np

g, h = 9.81, 0.40                       # gravity (m/s^2), metal head (m)
v = np.sqrt(2 * g * h)
print(f"Ideal ingate velocity at {h:.2f} m head = {v:.2f} m/s")

rho_core, V_core = 1500.0, 0.005         # kg/m^3, m^3 (5 L core)
for name, rho in (("Al", 2400.0), ("Iron", 6900.0), ("Steel", 7000.0)):
    P = rho * g * h
    F = (rho - rho_core) * V_core * g
    print(f"{name:>6}: P = {P/1e3:5.1f} kPa, buoyancy on 5 L core = {F:6.1f} N")

def hydraulic_radius(d, eps):
    return eps * d / (3.0 * (1.0 - eps))

eps = 1.0 - 1500.0 / 2650.0
r = hydraulic_radius(0.20e-3, eps)
gamma, theta = 1.7, np.radians(130.0)    # N/m, contact angle (illustrative)
P_th = -2.0 * gamma * np.cos(theta) / r
P_iron = 6900.0 * g * h
print(f"Penetration threshold (iron, 130 deg, d = 0.20 mm) = {P_th/1e3:.1f} kPa")
print(f"Margin over iron metallostatic pressure = {(P_th - P_iron)/1e3:.1f} kPa")
```

**Output**



```
Ideal ingate velocity at 0.40 m head = 2.80 m/s
    Al: P =   9.4 kPa, buoyancy on 5 L core =   44.1 N
  Iron: P =  27.1 kPa, buoyancy on 5 L core =  264.9 N
 Steel: P =  27.5 kPa, buoyancy on 5 L core =  269.8 N
Penetration threshold (iron, 130 deg, d = 0.20 mm) = 42.8 kPa
Margin over iron metallostatic pressure = 15.7 kPa
```

Buoyancy on the same core is about six times larger in iron than in aluminum, so core prints that suffice for aluminum may fail in iron. The penetration margin is positive only if the contact angle stays high. [Inference] Iron oxide can lower the contact angle, and dynamic pressure adds to metallostatic pressure, so the real margin is smaller and a coating is advisable.

**Example**

*Grain fineness number and permeability from test data.* This script computes the AFS GFN from sieve data and converts a permeability test time into the AFS permeability number and Darcy permeability.

```python
sieves   = [40, 50, 70, 100, 140, 200, "pan"]
mult     = {40: 30, 50: 40, 70: 50, 100: 70, 140: 100, 200: 140, "pan": 300}
retained = [3.0, 20.0, 45.0, 25.0, 6.0, 1.0, 0.0]      # mass percent per sieve

gfn = sum(w * mult[s] for s, w in zip(sieves, retained)) / sum(retained)
print(f"GFN = {gfn:.1f}")

V, h, A = 2000.0, 5.08, 20.268          # cm^3, cm, cm^2 (AFS standard specimen)
p, t_min = 10.0, 0.4                    # air pressure g/cm^2, time minutes
P = V * h / (p * A * t_min)
mu = 1.8e-5                             # Pa s, air at about 20 degC
k = mu / (98.0665 * 60.0) * P * 1e-4    # m^2
print(f"AFS permeability number = {P:.1f}")
print(f"Darcy permeability k = {k:.2e} m^2")
```

**Output**



```
GFN = 56.3
AFS permeability number = 125.3
Darcy permeability k = 3.83e-11 m^2
```

The permeability of about $3.8\times10^{-11}$ m² is consistent with the Kozeny–Carman estimate for 0.2 mm grains at 43 % porosity.

**Example**

*Solidification time with different mold sands (Chvorinov's rule).* This script compares the mold constant and solidification time for a gray-iron casting in silica and chromite sand, using illustrative high-temperature mold properties.

```python
import numpy as np

def mold_constant(k_m, rho_m, c_m, rho_c, L_f, c_c, dT_sh, T_f_C, T0_C=25.0):
    heat = rho_c * (L_f + c_c * dT_sh)                       # J per m^3 of casting
    return np.pi / (4.0 * k_m * rho_m * c_m) * (heat / (T_f_C - T0_C)) ** 2   # s/m^2

iron = dict(rho_c=7000.0, L_f=2.5e5, c_c=750.0, dT_sh=100.0, T_f_C=1150.0)
sands = {"silica": (0.8, 1500.0, 1100.0), "chromite": (1.2, 2600.0, 900.0)}

for name, (k, rho, c) in sands.items():
    B = mold_constant(k, rho, c, **iron)
    B_min_cm2 = B / 1e4 / 60.0                               # min/cm^2
    t1, t3 = B_min_cm2 * 1.0**2, B_min_cm2 * 3.0**2
    print(f"{name:>8}: B = {B_min_cm2:.2f} min/cm^2, "
          f"t(1 cm) = {t1:.1f} min, t(3 cm) = {t3:.1f} min")
```

**Output**



```
  silica: B = 4.06 min/cm^2, t(1 cm) = 4.1 min, t(3 cm) = 36.5 min
chromite: B = 1.91 min/cm^2, t(1 cm) = 1.9 min, t(3 cm) = 17.2 min
```

The chromite mold, with higher density and conductivity, extracts heat faster and cuts solidification time by about half in this illustration. Solidification time grows with the square of the modulus, so a 3 cm modulus section takes nine times as long as a 1 cm section. [Inference] The mold properties are rough, temperature-dependent values, and the result is a relative comparison only. Casting simulation with measured properties is needed for design.

**Key Points**

- Sand binder jetting prints porous, gas-permeable molds and cores without patterns. Binder is a small mass fraction, and binder saturation of the pore space is low.
- Furan, phenolic, and inorganic binders differ in strength, gas and emissions, collapsibility, and compatibility with specific alloys (nitrogen in steel, sulfur in ductile iron, alkali and moisture with silicate).
- Sand type sets thermal expansion, chilling, and penetration resistance. Silica is economical but expands sharply near 573 °C, while chromite, zircon, and ceramic beads handle severe thermal and metal-contact conditions.
- Casting loads (metallostatic pressure, ingate velocity, core buoyancy) and metal penetration set minimum feature sizes, core print areas, and coating needs, and they scale strongly with alloy density.
- Quality control relies on test bars, sand testing, scanning, dry fit checks, and casting inspection, with sand reclamation and respirable silica control as ongoing operational requirements.

**Conclusion**

Sand binder jetting connects digital design to conventional metal casting by producing molds and cores directly from CAD, with geometric freedom that pattern-based molding cannot match. Success depends on matching sand, binder, coating, and gating design to the alloy and section, and on managing the interactions among cure, gas evolution, thermal expansion, buoyancy, and metal penetration. Because sand, binder, printer, environment, and alloy all interact, the representative values in this reference are starting points that should be refined through test bars, trial pours, and casting inspection.

**Related Topics**

- Casting process simulation for fill, solidification, and mold gas
- Gating and risering design for printed molds
- Furan, phenolic, and silicate binder chemistry and emissions
- Refractory coating formulation and application
- Sand reclamation technologies and sand quality control
- Respirable crystalline silica exposure control in foundries
- Chromite, zircon, and ceramic bead sands for critical castings
- Ductile iron metallurgy and sulfur or nitrogen defect mechanisms
- Investment casting pattern and shell printing (comparison)
- Hybrid workflows combining printed cores with conventionally molded cavities