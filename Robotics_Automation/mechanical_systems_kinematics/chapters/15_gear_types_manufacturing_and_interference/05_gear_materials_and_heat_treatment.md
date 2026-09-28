## Gear Materials and Heat Treatment


### Overview

Gear material selection and heat treatment determine a gear's load capacity, wear resistance, fatigue life, and manufacturing cost, and the two are inseparable in practice: nearly every metallic gear material choice is paired with a specific heat treatment process to achieve the surface hardness and core toughness combination the application demands. This topic covers the principal material families used in gearing, the heat treatment processes applied to them, and the resulting property trade-offs, building on the cutting and finishing sequence described in gear cutting and finishing processes, since heat treatment typically occurs between rough cutting and final finishing.

### Material Families

**Plain carbon and low-alloy steels.** The dominant material family for power-transmission gearing, chosen for a favorable combination of strength, toughness, machinability, and cost, and because their properties respond predictably to a wide range of heat treatment processes.

**Key Points**

- Low-carbon steels (e.g., AISI 1020, 8620, 4320) are typically selected for **case hardening** processes (carburizing, nitriding), since a low core carbon content preserves core toughness while the case is enriched separately.
- Medium-carbon steels (e.g., AISI 1045, 4140, 4340) are typically selected for **through hardening** (induction or flame hardening, or full quench-and-temper), since sufficient carbon is already present throughout the material to achieve the desired hardness without a separate carbon-enrichment step.
- Alloying elements (chromium, nickel, molybdenum) improve hardenability (the depth to which a given hardness can be achieved on quenching) and are selected based on section size and the hardening process intended, since thick sections require higher hardenability to harden through to the required depth.

**Cast iron.** Used for lower-load, lower-speed gearing, and particularly for large gears (bull gears, gearbox housings-integrated gears) where casting near-net-shape reduces machining cost.

**Key Points**

- Gray cast iron offers good damping and machinability but comparatively lower strength and fatigue resistance than steel.
- Ductile (nodular) cast iron offers improved strength and some ductility relative to gray iron, extending its use into moderately loaded gearing.
- [Inference] Cast iron gears are generally understood to be favored where vibration damping and cost are prioritized over the maximum power density achievable with hardened steel, though the specific load/speed boundary between acceptable cast iron and required steel use depends on the application's duty cycle and reliability requirements.

**Non-ferrous alloys.** Bronze (particularly for worm wheels, as noted under spur, helical, bevel, and worm gears) and brass are used where dissimilar-metal pairing reduces galling in sliding-dominant contact, or where corrosion resistance or non-magnetic properties are required.

**Powder metallurgy (P/M) steels.** Compacted and sintered steel gears offer near-net-shape production economy for moderate loads (see gear cutting and finishing processes), with heat treatment options generally similar in principle to wrought steel but sometimes constrained by residual porosity affecting hardenability and fatigue response.

**Engineering plastics.** Acetal, nylon, and various reinforced polymer compounds are used for low-load, low-speed, or noise-sensitive gearing (consumer products, light instruments), offering self-lubrication, low cost, and quiet operation but substantially lower load capacity and temperature tolerance than metallic gears. Heat treatment in the metallurgical sense does not apply to polymer gears.

### Heat Treatment Processes

**Through hardening.** The entire cross-section of the gear is heated above the transformation temperature and quenched, producing relatively uniform hardness from surface to core (subject to hardenability and section thickness limits).

- **Process:** austenitize (heat above critical temperature), quench (rapid cooling in oil, water, or polymer medium), then temper (reheat to a lower temperature to reduce brittleness and relieve quench stresses).
- **Typical application:** medium-carbon and alloy steels; moderate-to-high load gears where full-section strength is needed and where the additional wear resistance of a hard surface layer is not the primary requirement, or where cost/simplicity outweighs the higher fatigue capacity achievable with case hardening.
- **Key limitation:** through-hardened gears generally cannot achieve the very high surface hardness of properly case-hardened gears without sacrificing core toughness, since the same heat treatment governs both surface and core simultaneously.

**Carburizing (case hardening).** Carbon is diffused into the surface of a low-carbon steel at elevated temperature (typically in a carbon-rich atmosphere or vacuum furnace), followed by quenching and tempering, producing a hard, wear- and fatigue-resistant case over a tough, ductile core.

**Key Points**

- Carburized gears generally achieve the highest combination of surface hardness, contact fatigue (pitting) resistance, and bending fatigue resistance available among conventional steel gear treatments, which is why carburizing is the standard for highly loaded automotive and industrial power gearing.
- Case depth is a controlled process parameter, typically specified to a hardness-defined depth (e.g., the depth at which hardness falls to a specified value on the Rockwell or Vickers scale) appropriate to the tooth size and expected load.
- Distortion during quenching is a significant practical concern with carburizing, since the thermal and transformation stresses can bend or grow the gear, requiring **grinding after hardening** (per gear cutting and finishing processes) to restore dimensional accuracy for precision applications.
- **Case crushing** is a failure mode specific to case-hardened gears where the hardened case, if too thin relative to the applied contact load, can fracture and separate from the softer core beneath it under repeated high contact stress — a consideration in specifying adequate case depth for the expected load.

**Nitriding.** Nitrogen is diffused into the surface of specially alloyed steels (containing elements such as aluminum, chromium, or molybdenum that form hard nitride compounds) at relatively low temperature, without requiring a subsequent quench.

**Key Points**

- Because nitriding does not require quenching, distortion is generally significantly lower than with carburizing — a major advantage for precision gears where post-hardening grinding is to be minimized or avoided.
- Nitrided cases are typically thinner than carburized cases, which can limit load capacity relative to carburizing for a given application, and nitriding is generally slower as a process (longer cycle times) than carburizing. [Inference] The specific load-capacity comparison between nitriding and carburizing depends heavily on case depth achieved and the alloy used, so it is best evaluated for the specific application and specification rather than assumed as a fixed ranking.
- Nitrided gears often exhibit good resistance to scuffing and moderate corrosion resistance in addition to fatigue benefits, attributed to the nitride compound layer formed at the surface.

**Induction hardening.** Localized heating via electromagnetic induction, followed by rapid quench, hardens only the tooth surface region (or a selected portion of the gear) without heating the entire part.

**Key Points**

- Induction hardening allows selective hardening of just the tooth flanks (or the full tooth profile) while leaving other gear features (bores, hubs) in a more machinable or dimensionally stable condition.
- Process control (coil design, power, frequency, quench timing) directly affects the hardened case shape and depth, and improper setup can produce non-uniform hardness patterns along the tooth profile or root, a practical process-control concern distinct from the metallurgical hardening mechanism itself.
- Generally faster cycle times than furnace-based carburizing for suitable geometries, making it attractive for medium-to-high volume production of medium/large-module gears.

**Flame hardening.** Similar in principle to induction hardening (localized surface hardening via rapid heating and quench) but using direct flame heating rather than induction; generally applied to larger gears or lower-volume production where induction equipment investment is not justified.

### Comparative Summary

| Process | Distortion risk | Typical case/hardness depth | Core toughness preserved? | Common material pairing |
| --- | --- | --- | --- | --- |
| Through hardening | Moderate | Full section (uniform) | Limited trade-off with hardness | Medium-carbon/alloy steel |
| Carburizing | High (quench-related) | Deep case, high surface hardness | Yes (low-carbon core) | Low-carbon alloy steel (8620, 4320, etc.) |
| Nitriding | Low | Thinner case | Yes | Nitriding-grade alloy steel (contains Al, Cr, Mo) |
| Induction hardening | Low to moderate (localized) | Selectable, moderate | Yes (untreated core) | Medium-carbon steel |
| Flame hardening | Moderate (localized) | Selectable, moderate | Yes (untreated core) | Medium-carbon steel |

### Material and Process Selection Flow

```mermaid
flowchart TD
    A[Define load, speed, precision, and cost requirements] --> B{High load/fatigue capacity required?}
    B -->|No| C[Consider cast iron, P/M steel, or polymer depending on load/noise/cost priorities]
    B -->|Yes| D{Post-hardening precision critical, low distortion needed?}
    D -->|Yes, minimal distortion priority| E[Consider nitriding on nitriding-grade alloy steel]
    D -->|Moderate distortion acceptable, will grind after| F{Maximum case depth and fatigue capacity needed?}
    F -->|Yes| G[Carburize low-carbon alloy steel, then grind]
    F -->|No, moderate requirement, selective hardening acceptable| H{Selective/localized hardening of teeth only desired?}
    H -->|Yes| I[Induction or flame hardening on medium-carbon steel]
    H -->|No, full-section hardness acceptable| J[Through harden medium-carbon/alloy steel]
```

### Worked Example: Material/Process Selection Rationale

Given: An automotive transmission gear requiring high bending and contact fatigue strength, tight dimensional tolerances (finished by grinding), and high production volume.

- **Material selection:** A low-carbon alloy steel such as AISI 8620, chosen specifically because its low core carbon content preserves core ductility and toughness while permitting a hard, carbon-enriched case to be developed at the surface.
- **Heat treatment:** Carburizing to a specified case depth (commonly expressed as the depth to a defined hardness threshold, e.g., $50$ HRC), followed by quench and temper.
- **Post-treatment finishing:** Because carburizing introduces distortion, the gear is ground after hardening (per the sequence in gear cutting and finishing processes) to restore the tooth profile and lead accuracy required for quiet, high-speed automotive operation.
- **Rationale summary:** This combination is widely used in automotive and industrial gearing specifically because it balances high surface fatigue/wear resistance (from the carburized case) against core toughness (from the low-carbon base material) needed to resist tooth breakage under shock and cyclic loading. [Inference] The specific case depth, alloy grade, and tempering parameters used in any real application are determined by detailed fatigue analysis and are not universal constants, so this example illustrates the general rationale rather than a specification to be applied directly.

### Diagram: Case-Hardened Tooth Cross-Section

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 380">
<text x="250" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Carburized Tooth Cross-Section (svg_diagram)</text>
<path d="M 200,320 L 210,160 L 250,80 L 290,160 L 300,320 Z" fill="#e8eef5" stroke="#111" stroke-width="1.5" />

<path d="M 200,320 L 210,160 L 250,80 L 290,160 L 300,320 L 290,320 L 280,165 L 250,95 L 220,165 L 210,320 Z" fill="#2266cc" opacity="0.5" />

<text x="250" y="55" font-size="10" text-anchor="middle" font-family="sans-serif" fill="`#2266cc`">Hardened case (high hardness)</text>

<text x="250" y="250" font-size="11" text-anchor="middle" font-family="sans-serif" fill="#333">Tough, ductile core</text>

<text x="250" y="270" font-size="11" text-anchor="middle" font-family="sans-serif" fill="#333">(low-carbon base material)</text>

<line x1="300" y1="250" x2="360" y2="250" stroke="#111" stroke-width="1" />
<text x="440" y="255" font-size="9" text-anchor="middle" font-family="sans-serif">Case depth (to specified hardness)</text>
<line x1="290" y1="230" x2="280" y2="230" stroke="#111" stroke-width="1" />

<text x="250" y="350" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#555">Case provides fatigue/wear resistance; core resists tooth fracture</text>

</svg>

**Conclusion**

Gear material and heat treatment selection are governed jointly by the load, speed, precision, and production-volume requirements of the application: case-hardening processes (carburizing, nitriding) pair low-carbon or specially alloyed steels with a hard, fatigue-resistant surface over a tough core for the most demanding power-transmission gearing, while through hardening, selective induction/flame hardening, cast iron, and non-metallic materials serve applications where cost, damping, distortion sensitivity, or reduced load requirements shift the trade-off away from maximum case-hardened performance.

**Related Topics**

- AGMA/ISO allowable stress numbers by material and heat treatment grade
- Case depth specification methods and their relation to contact stress (Hertzian) calculations
- Distortion control and post-hardening straightening/grinding practices
- Residual stress effects of shot peening as a supplementary fatigue-life treatment
- Bronze and worm wheel material pairing for sliding-contact gearing
- Gear failure modes: pitting, scuffing, case crushing, and bending fatigue fracture