## Suction Cup Materials


The elastomer used for a suction cup's lip and body determines how well it seals, how much friction it develops, how long it lasts, whether it marks or contaminates the workpiece, and whether it survives the temperature, oil, chemical, and cleaning conditions of the cell. The four principal families for industrial vacuum gripping are nitrile rubber (NBR), silicone (VMQ), polyurethane (PU), and fluoroelastomer (FKM). Each is a compromise among softness, abrasion resistance, chemical resistance, temperature range, marking behavior, and cost. Choosing the material is as important as choosing cup geometry and diameter: a correctly sized cup in the wrong elastomer can swell, harden, tear, mark the part, or lose friction in service.

### Fundamentals of Elastomer Behavior in Suction Cups

#### Properties That Matter

- **Hardness (Shore A):** Governs lip conformity and stiffness. Softer lips seal on rough or curved surfaces but deform more under shear and wear faster; harder lips resist shear and wear but need smoother surfaces.
- **Friction coefficient:** Determines shear capacity through $F_{shear,max} = \mu\,F_{normal}$. It depends on the material pair, surface finish, contamination, and lip deformation.
- **Abrasion and tear resistance:** Governs cup life on rough, sharp-edged, or abrasive parts.
- **Compression set:** Permanent deformation after sustained compression. High compression set leads to a flattened, leaking lip over time.
- **Resilience and rebound:** Affect how quickly the lip recovers after release and how well it follows part motion.
- **Temperature range:** Elastomers stiffen when cold and soften or degrade when hot; friction and sealing change across the range.
- **Chemical and fluid resistance:** Oils, greases, coolants, solvents, cleaning agents, steam, and ozone swell, harden, or crack some elastomers.
- **Marking and transfer:** Carbon black, plasticizers, and release agents can leave marks or residues on light-colored, polished, or coated surfaces.
- **Gas permeability and outgassing:** Relevant in vacuum, cleanroom, and semiconductor uses.
- **Regulatory and cleanliness attributes:** Food-contact compliance, ESD properties, and low-particle behavior.

#### Link Between Material and Holding Force

Material does not change the pressure-differential force $F = \Delta p \cdot A$, but it changes the effective sealed area, the leakage, and the shear capacity:

$$F_{req,normal} = \frac{m\,(g + a)\,S}{\mu}\quad \text{(shear-loaded, friction-limited hold)}$$

Because $\mu$ enters as a divisor, a material with 30% lower friction on the actual surface requires roughly 43% more normal force to hold the same shear load. Friction values must be measured on the real part under real contamination. [Inference: published friction coefficients vary widely with surface condition and should be treated as indicative only.]

### Nitrile Rubber (NBR)

Nitrile (acrylonitrile-butadiene) is the general-purpose workhorse for industrial suction cups.

- **Typical hardness:** About 40 to 70 Shore A for cups.
- **Strengths:** Good resistance to mineral oils, greases, and many hydraulic fluids; good friction on dry, clean surfaces; low cost; good sealing on moderately rough surfaces; reasonable abrasion resistance.
- **Limitations:** Limited resistance to ozone, weathering, and UV; poor resistance to ketones, esters, and strongly polar solvents; standard black grades can leave marks on light or painted surfaces; a moderate temperature range (commonly around -25 °C to about 70 to 100 °C, depending on compound). Compression set worsens at high temperature.
- **Marking:** Carbon-black grades may leave dark marks; non-marking (light-colored) NBR grades exist for cosmetic surfaces.
- **Typical uses:** Sheet metal (including lightly oiled sheet), stamped parts, cartons and cases with smooth faces, general manufacturing handling, and machine tending with oily parts.
- **Selection notes:** A sensible default when oil is present and marking is not critical. Check the specific compound because acrylonitrile content changes oil resistance versus low-temperature flexibility.

### Silicone Rubber (VMQ)

Silicone is chosen for temperature range, soft touch, and clean, non-marking handling.

- **Typical hardness:** About 30 to 70 Shore A.
- **Strengths:** Very wide temperature range (commonly around -50 °C to about 150 to 200 °C depending on grade); non-marking and light-colored grades; food- and pharma-compliant grades widely available; good ozone, UV, and weather resistance; soft lip seals well on smooth, delicate, or slightly uneven surfaces.
- **Limitations:** Relatively low tear and abrasion resistance, so it wears quickly on rough or sharp parts; poor resistance to many oils and some solvents (swelling); can absorb some fluids; higher gas permeability than most elastomers.
- **Silicone transfer:** Low-molecular-weight silicone can migrate to the part surface and interfere with painting, coating, gluing, and printing (a well-known cause of paint defects such as fish-eye cratering). Avoid standard silicone cups upstream of painting or bonding unless the supplier certifies low-transfer grades and the process is validated.
- **Typical uses:** Food handling, glass, painted-after-handling exclusions aside, polished and cosmetic surfaces, thermoforming and hot parts, packaging of delicate items, and medical or pharmaceutical handling.
- **Selection notes:** Confirm food-contact declarations, and check the temperature of the actual part surface rather than the ambient temperature.

### Polyurethane (PU)

Polyurethane (typically cast or thermoplastic PU) is the durable choice for abrasion, tear, and rough-surface applications.

- **Typical hardness:** About 50 to 90 Shore A, with cups commonly around 50 to 75.
- **Strengths:** Excellent abrasion and tear resistance, long service life, good mechanical strength, good performance on rough, textured, or sharp-edged surfaces, and good resistance to many oils and greases.
- **Limitations:** Ester-based grades can hydrolyze in hot, humid conditions, so polyether-based grades are preferred for humidity and washdown; limited high-temperature capability compared with silicone and FKM (commonly up to roughly 60 to 80 °C); can mark some surfaces; can stiffen at low temperature; some solvents attack it.
- **Friction:** Often lower than soft NBR or silicone on smooth surfaces, so shear capacity should be verified; textured or ribbed lip faces are used to raise friction.
- **Typical uses:** Rough sheet metal and castings, stamped parts with burrs, wood and composite panels, cardboard with abrasive dust, high-cycle applications where cup replacement cost and downtime matter.
- **Selection notes:** Choose the polyether type for humid or wet environments. Verify compatibility with the specific coolant or cleaning agent.

### Fluoroelastomer (FKM, commonly known by the brand name Viton)

FKM is selected for heat and aggressive chemical exposure.

- **Typical hardness:** About 60 to 80 Shore A.
- **Strengths:** High temperature capability (commonly up to around 200 °C for standard compounds), excellent resistance to oils, fuels, many solvents, acids, and aggressive process chemicals, and low compression set at elevated temperature.
- **Limitations:** Higher cost; poor low-temperature flexibility for standard grades (often stiffening below about -15 to -20 °C); lower friction on some surfaces and a stiffer feel that seals less well on rough parts; poor resistance to some substances such as ketones, low-molecular-weight esters and ethers, and steam or hot water for some compounds; limited grade availability in cup shapes.
- **Typical uses:** Hot forged or heat-treated parts, engine and powertrain components, parts wet with aggressive coolants or fuels, chemical processing lines, and high-temperature drying or curing stations.
- **Selection notes:** Confirm the specific FKM type against the chemical, since resistance varies among FKM families. Check cold-start conditions if the cell is unheated.

### Comparison of the Four Materials

| Property | Nitrile (NBR) | Silicone (VMQ) | Polyurethane (PU) | Fluoroelastomer (FKM) |
| --- | --- | --- | --- | --- |
| Typical cup hardness (Shore A) | 40 to 70 | 30 to 70 | 50 to 90 | 60 to 80 |
| Approx. continuous temperature range | -25 to ~100 °C | -50 to ~150-200 °C | -20 to ~60-80 °C | -15 to ~200 °C |
| Oil and grease resistance | Good | Poor | Good | Excellent |
| Solvent and chemical resistance | Moderate | Moderate to poor | Moderate | Excellent (compound dependent) |
| Abrasion and tear resistance | Moderate | Low | Excellent | Moderate |
| Ozone, UV, weather resistance | Poor | Excellent | Good | Excellent |
| Friction on smooth surfaces | High | High | Moderate | Moderate |
| Sealing on rough surfaces | Good | Good (soft grades) | Very good | Fair |
| Marking risk (standard grades) | Moderate to high (black) | Low (light grades) | Moderate | Moderate to high (black) |
| Silicone transfer concern | No | Yes | No | No |
| Food-contact grades | Limited | Widely available | Available | Limited |
| Relative cost | Low | Moderate | Moderate | High |
| Typical role | General purpose, oily parts | Clean, hot, delicate, food | Rough, abrasive, high-cycle | Hot, aggressive chemicals |

Values are typical ranges and vary by compound and manufacturer; confirm against the datasheet for the specific cup.

### Illustration: Material Positioning by Temperature and Durability

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="sans-serif" font-size="12">
<title>Elastomer Positioning for Suction Cups (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-weight="bold">Elastomer Positioning for Suction Cups (svg_diagram)</text>
<line x1="80" y1="250" x2="660" y2="250" stroke="#333" stroke-width="2" />
<line x1="80" y1="250" x2="80" y2="45" stroke="#333" stroke-width="2" />
<text x="370" y="285" text-anchor="middle">Maximum service temperature (increasing)</text>
<text x="30" y="150" text-anchor="middle" transform="rotate(-90 30 150)">Abrasion and tear resistance</text>
<circle cx="230" cy="150" r="30" fill="#90caf9" stroke="#333" />
<text x="230" y="154" text-anchor="middle" font-weight="bold">NBR</text>
<text x="230" y="200" text-anchor="middle" font-size="11">Oil resistant,</text>
<text x="230" y="214" text-anchor="middle" font-size="11">low cost</text>
<circle cx="340" cy="85" r="30" fill="#a5d6a7" stroke="#333" />
<text x="340" y="89" text-anchor="middle" font-weight="bold">PU</text>
<text x="340" y="130" text-anchor="middle" font-size="11">Most durable,</text>
<text x="340" y="144" text-anchor="middle" font-size="11">moderate heat</text>
<circle cx="500" cy="205" r="30" fill="#ffe082" stroke="#333" />
<text x="500" y="209" text-anchor="middle" font-weight="bold">VMQ</text>
<text x="500" y="244" text-anchor="middle" font-size="11" fill="#333">Wide temperature,</text>
<circle cx="600" cy="140" r="30" fill="#ef9a9a" stroke="#333" />
<text x="600" y="144" text-anchor="middle" font-weight="bold">FKM</text>
<text x="600" y="185" text-anchor="middle" font-size="11">Heat and</text>
<text x="600" y="199" text-anchor="middle" font-size="11">chemicals</text>
</svg>

Positions are qualitative and indicate relative standing, not measured values.

### Additional Material Options and Variants

- **Natural rubber (NR):** High friction and softness, but poor oil and ozone resistance; used for specific high-friction tasks.
- **EPDM:** Good weather, ozone, and steam resistance, but poor oil resistance; used for steam or water-exposed handling.
- **Chloroprene (CR, neoprene):** Moderate oil and weather resistance; occasionally used as a middle-ground compound.
- **Thermoplastic elastomers (TPE and TPU):** Injection-moldable cups and bellows with good repeatability; properties vary by grade.
- **Conductive and antistatic compounds:** Carbon- or filler-loaded grades to dissipate charge for electronics handling; fillers may shed or mark. Surface resistivity is commonly specified in the dissipative range of roughly $10^{6}$ to $10^{9}\ \Omega$ per square, with the applicable ESD standard governing the exact limits.
- **Non-marking grades:** Light-colored or specially formulated compounds (available in NBR, silicone, and PU) that avoid dark transfer on cosmetic surfaces.
- **Textured or ribbed lip faces:** Increase friction and help break the water or oil film on wet parts.
- **Cleanroom and low-outgassing grades:** Selected for semiconductor and optics handling, with attention to extractables and particle generation; outgassing is commonly assessed using ASTM E595.
- **Coated or surface-treated cups:** Lip coatings can lower marking or change friction, with limited durability that must be verified.

### Selection Workflow

```mermaid
flowchart TD
    A[Define part surface, contamination, temperature, and cycle rate] --> B{Part surface temperature above about 100 C?}
    B -- Yes --> C{Aggressive chemicals or fuels?}
    C -- Yes --> D[FKM]
    C -- No --> E[High-temperature silicone]
    B -- No --> F{Food, pharma, or cosmetic non-marking need?}
    F -- Yes --> G{Downstream painting or bonding?}
    G -- Yes --> H[Non-marking NBR or PU, avoid standard silicone]
    G -- No --> I[Silicone food or non-marking grade]
    F -- No --> J{Rough, abrasive, or high-cycle?}
    J -- Yes --> K[Polyurethane, polyether grade if humid]
    J -- No --> L{Oil or grease present?}
    L -- Yes --> M[Nitrile NBR]
    L -- No --> N[NBR or PU by cost and life]
    D --> O[Verify friction, marking, and chemical compatibility on real parts]
    E --> O
    H --> O
    I --> O
    K --> O
    M --> O
    N --> O
    O --> P{Meets grip, marking, and life targets?}
    P -- No --> B
    P -- Yes --> Q[Set inspection and replacement interval]
```

### Worked Example

**Example**

A robot holds a vertical oily steel panel by friction-dependent shear. The panel mass is $m = 5.0$ kg, peak acceleration $a = 6\ \text{m/s}^2$, safety factor $S = 3$, working vacuum $\Delta p = 60\ \text{kPa}$, and four cups share the load. Measured friction coefficients on the oily surface are: NBR $\mu = 0.55$, PU with a smooth lip $\mu = 0.40$, and silicone $\mu = 0.50$ (silicone is also excluded by oil swelling in this cell, so it is shown for comparison only).

Required normal force:

$$F_{normal} = \frac{m\,(g + a)\,S}{\mu}$$

For NBR:

$$F_{normal} = \frac{5.0 \times 15.81 \times 3}{0.55} = 431.2\ \text{N}$$

For PU:

$$F_{normal} = \frac{5.0 \times 15.81 \times 3}{0.40} = 592.9\ \text{N}$$

Required area per cup and effective diameter for each ($n = 4$, $\Delta p = 60\ \text{kPa}$):

$$A_{NBR} = \frac{431.2}{4 \times 60{,}000} = 1.80\ \text{cm}^2 \times 10 = 17.97\ \text{cm}^2$$

Working in consistent units: $431.2 / 240{,}000 = 1.797 \times 10^{-3}\ \text{m}^2 = 17.97\ \text{cm}^2$, so

$$d_{NBR} = \sqrt{\frac{4 \times 17.97}{\pi}} \approx 4.78\ \text{cm} \approx 48\ \text{mm}$$

and for PU: $592.9 / 240{,}000 = 2.470 \times 10^{-3}\ \text{m}^2 = 24.70\ \text{cm}^2$, so

$$d_{PU} = \sqrt{\frac{4 \times 24.70}{\pi}} \approx 5.61\ \text{cm} \approx 56\ \text{mm}$$

**Output**

| Material | Friction $\mu$ | Required normal force | Minimum effective diameter (4 cups) |
| --- | --- | --- | --- |
| NBR | 0.55 | about 431 N | about 48 mm |
| PU (smooth lip) | 0.40 | about 593 N | about 56 mm |

**Conclusion**

On this oily vertical hold, the higher-friction NBR needs cups of roughly 48 mm effective diameter versus about 56 mm for smooth PU, so NBR is the more compact choice unless abrasion life dominates. A ribbed or textured PU lip could recover much of the friction gap, and the trade-off between friction and abrasion life should be settled by measuring the real $\mu$ and cup life on production parts. The friction values here are illustrative assumptions, not material constants, and actual behavior may vary with surface, contamination, and hardware.

### Marking, Contamination, and Compatibility Considerations

- **Marking:** Dark carbon-filled compounds can leave rings on polished metal, glass, painted, and light plastic surfaces. Use non-marking grades and verify on the actual part after realistic dwell time and temperature.
- **Silicone contamination:** Avoid standard silicone anywhere in the line upstream of painting, powder coating, adhesive bonding, or printing unless a validated low-transfer grade is used. Contamination can persist on shared tooling, so control the material across the whole cell.
- **Plasticizer and additive migration:** Some compounds bloom additives that leave residue or affect adhesion; request extractables data for sensitive processes.
- **Fluid compatibility:** Check swelling, hardening, and softening against coolants, cutting oils, release agents, cleaning solvents, and washdown chemicals using supplier compatibility charts and immersion testing where critical.
- **Food and pharma:** Use grades with documented food-contact compliance (for example FDA 21 CFR 177.2600 or EU Regulation 10/2011-type declarations, as applicable) and check cleaning and sterilization compatibility.
- **ESD and cleanroom:** Select conductive or dissipative grades and verify particle and outgassing behavior for the cleanliness class.

### Ageing, Wear, and Lifecycle

- **Hardening and cracking:** Ozone, UV, heat, and chemical exposure harden elastomers and crack the lip, lowering seal quality. Silicone and FKM resist ozone and UV better than NBR.
- **Softening and swelling:** Incompatible oils or solvents swell the lip, changing dimensions, friction, and stiffness.
- **Wear:** Abrasive parts wear lips flat or nick them; PU generally lasts longest.
- **Compression set:** Long dwell under vacuum or high temperature leaves a permanent flat spot that leaks.
- **Glazing and contamination:** A polished or dirty lip loses friction; cleaning or replacement restores performance.
- **Shelf life:** Elastomers age in storage, so store cups sealed, cool, dark, and away from ozone sources, using first-in, first-out rotation.
- **Monitoring:** Track evacuation time and steady-state vacuum level; a rising evacuation time or dropping vacuum is often the first sign of lip degradation. Replace at a cycle-count interval based on measured life rather than waiting for failure.

Life estimation is best based on measured cycles-to-degradation for the actual application. [Unverified: published cycle-life figures vary widely between suppliers and conditions and are not reliable for prediction.]

### Common Problems and Mitigations

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Dark marks on the part | Carbon-filled compound, contamination | Non-marking grade, cleaning, softer or different compound |
| Paint or coating defects after handling | Silicone transfer | Replace silicone cups, clean tooling, use validated low-transfer material |
| Cup swells or turns sticky | Incompatible oil, solvent, or coolant | Switch material (for example NBR or FKM for oils, FKM for aggressive chemicals) |
| Cup cracks or hardens | Ozone, UV, heat, age | Use silicone, EPDM, or FKM; manage storage and temperature |
| Rapid wear or tearing | Abrasive or sharp-edged parts on a soft compound | Move to polyurethane, harder grade, or protective inserts |
| Part slips under side load | Low friction lip | Higher-friction compound, textured lip, more or larger cups |
| PU cup degrades in humid or hot area | Ester-based PU hydrolysis | Use polyether-based PU or switch material |
| Cup stiff and leaking when cold | Low-temperature stiffening (common with FKM and PU) | Use a low-temperature compound or silicone, warm the cell |
| Lip flattened permanently | Compression set from heat or long dwell | Heat-resistant compound, shorter dwell, replace on schedule |
| Static damage or particle attraction | Insulating compound | Conductive or dissipative grade, grounding, ionization |

### Best-Practice Checklist

- Define surface finish, contamination (oil, water, dust), temperature, chemicals, cycle rate, and cosmetic and regulatory needs before choosing material.
- Default to NBR for oily general handling, PU for rough or abrasive high-cycle work, silicone for clean, hot, delicate, or food use, and FKM for heat and aggressive chemicals.
- Avoid standard silicone anywhere upstream of painting or bonding.
- Use non-marking grades for cosmetic surfaces and verify after realistic dwell.
- Measure friction on the actual part and contamination state, and size shear-loaded cups from the measured value.
- Check compatibility with every fluid and cleaner in the cell, not only the primary one.
- Consider low-temperature behavior for unheated cells, and use the part surface temperature rather than ambient.
- Use polyether-based PU in humid or washdown areas.
- Select conductive or dissipative and cleanroom-suitable grades where required.
- Track evacuation time and vacuum level to schedule cup replacement, and store spares properly.
- Validate the chosen compound on real parts under worst-case conditions.

### Standards and References

- Elastomer hardness measurement: ASTM D2240 and ISO 48-4 (Shore durometer hardness).
- Compression set: ASTM D395 and ISO 815-1; fluid immersion testing: ASTM D471 and ISO 1817.
- Outgassing screening: ASTM E595; food-contact compliance: FDA 21 CFR 177.2600 and EU Regulation 10/2011-type requirements, as applicable.
- ESD control for electronics handling: ANSI/ESD S20.20 and IEC 61340-5-1.
- Robot and machinery safety for end-effectors: ISO 10218-1/-2, ISO/TS 15066, and ISO 12100. Confirm applicable editions and scope for the project.
- Manufacturer datasheets and chemical-compatibility charts for the specific compound are the primary source for hardness, temperature range, friction, and resistance data.

**Related Topics**

- Suction cup types: flat, bellows, oval, deep, and foam
- Holding force calculation and safety factors
- Friction and shear capacity of suction cups
- Non-marking and cleanroom-compatible suction cups
- Anti-marking and delicate surface protection
- ESD-safe and conductive vacuum cup design
- Chemical compatibility and fluid resistance of elastomers
- Suction cup inspection, wear, and replacement
- Vacuum sensing and grip verification
- Handling oily, wet, and contaminated surfaces