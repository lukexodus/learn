## C4 Photosynthesis

### Overview

C4 photosynthesis is a carbon-fixation pathway that supplements the standard C3 (Calvin) cycle with a biochemical carbon-concentrating mechanism. It evolved independently more than 60 times in flowering plants as an adaptation to hot, dry, and high-light environments where the C3 pathway suffers efficiency losses from photorespiration. The pathway is named for the first stable product of initial CO2 fixation: a four-carbon compound (oxaloacetate), in contrast to the three-carbon compound (3-phosphoglycerate) produced in C3 plants.

### The Problem C4 Solves: Photorespiration

**Key Points**

- The enzyme RuBisCO (ribulose-1,5-bisphosphate carboxylase/oxygenase) catalyzes carbon fixation in the Calvin cycle but can also bind O2 instead of CO2.
- When RuBisCO oxygenates RuBP instead of carboxylating it, the products enter the photorespiratory pathway, which consumes ATP and releases previously fixed CO2 without producing usable sugar.
- Photorespiration is favored under conditions that lower the intracellular CO2:O2 ratio: high temperature, high light intensity, and stomatal closure during water stress (since closed stomata reduce CO2 influx while O2 from photosynthesis accumulates).
- In C3 plants under hot, dry conditions, photorespiration can dissipate a substantial fraction of fixed carbon, reducing net photosynthetic efficiency.

C4 photosynthesis addresses this problem not by modifying RuBisCO itself, but by physically concentrating CO2 around RuBisCO so that oxygenation is chemically outcompeted.

### Leaf Anatomy: Kranz Anatomy

Most C4 plants display a specialized leaf structure called **Kranz anatomy** (German for "wreath"), essential to compartmentalizing the pathway's two-stage biochemistry.

- **Mesophyll cells**: Arranged as an outer layer surrounding the bundle sheath, in direct contact with substomatal air spaces. These cells perform initial CO2 fixation.
- **Bundle sheath cells**: Form a tight ring immediately around the vascular bundle (veins), enclosing the mesophyll layer like a wreath. These cells contain the enzyme RuBisCO and are the site of the Calvin cycle.
- Mesophyll and bundle sheath cells are connected by numerous **plasmodesmata**, allowing rapid diffusion of intermediate metabolites between the two cell types while limiting gas leakage back out.
- Bundle sheath cells typically have thickened, often suberized walls that reduce gas permeability, helping trap concentrated CO2 near RuBisCO.

```mermaid
flowchart LR
    subgraph Leaf Cross-Section (svg_diagram)
        A[Stoma / Air Space] --> B[Mesophyll Cell]
        B -->|PEP carboxylase fixes CO2 as HCO3-| C[Oxaloacetate - C4 acid]
        C --> D[Malate or Aspartate]
        D -->|Diffuses via plasmodesmata| E[Bundle Sheath Cell]
        E -->|Decarboxylation releases CO2| F[Concentrated CO2 pool]
        F --> G[RuBisCO / Calvin Cycle]
        G --> H[Triose Phosphates / Sugar]
        E -->|Pyruvate returns| B
    end
```

### The Two-Stage Biochemical Pathway

**Stage 1 — Initial Fixation in Mesophyll Cells**

1. Atmospheric CO2 diffuses into the mesophyll cell and is converted to bicarbonate ($HCO_3^-$) by carbonic anhydrase.
2. The enzyme **PEP carboxylase (PEPC)** catalyzes the addition of bicarbonate to phosphoenolpyruvate (PEP), a three-carbon compound, producing **oxaloacetate (OAA)**, a four-carbon compound.
3. Critically, PEP carboxylase has no significant affinity for O2 and is not inhibited by it, so this step proceeds efficiently regardless of internal O2 concentration.
4. Oxaloacetate is rapidly converted (via NADP-malate dehydrogenase or transamination) into a more stable four-carbon acid, typically **malate** or **aspartate**, depending on the C4 subtype.

**Stage 2 — Decarboxylation and Calvin Cycle in Bundle Sheath Cells**

1. The four-carbon acid diffuses through plasmodesmata into the bundle sheath cells.
2. A decarboxylating enzyme removes the carboxyl group, releasing CO2 and regenerating a three-carbon compound (pyruvate or alanine).
3. The released CO2 accumulates to concentrations several-fold higher than atmospheric levels within the bundle sheath, saturating RuBisCO's active site and strongly favoring carboxylation over oxygenation.
4. RuBisCO fixes this concentrated CO2 via the standard **Calvin cycle**, producing 3-phosphoglycerate and eventually triose phosphates used for sucrose and starch synthesis.
5. The three-carbon compound (pyruvate) diffuses back to the mesophyll cell, where it is phosphorylated by **pyruvate orthophosphate dikinase (PPDK)**, using ATP, to regenerate PEP and complete the cycle.

**Summary equation for the CO2 pump (net, per turn):**

$$CO_2 + \text{PEP} \xrightarrow{\text{PEP carboxylase}} \text{OAA} \rightarrow \text{Malate} \rightarrow \text{(bundle sheath)} \rightarrow CO_2 + \text{Pyruvate}$$

### C4 Subtypes

C4 species are classified by the primary decarboxylating enzyme used in the bundle sheath, which also correlates with the transported four-carbon acid:

- **NADP-malic enzyme (NADP-ME) type**: Malate is the primary transported acid; decarboxylation occurs via NADP-malic enzyme, releasing $CO_2$, pyruvate, and NADPH. Common in maize, sugarcane, sorghum.
- **NAD-malic enzyme (NAD-ME) type**: Aspartate is the primary transported acid, converted to malate in the mitochondria, where NAD-malic enzyme decarboxylates it. Common in millet and many Panicoid grasses.
- **PEP carboxykinase (PEP-CK) type**: Aspartate is transported and converted to oxaloacetate, then decarboxylated by PEP carboxykinase in the cytosol, regenerating PEP directly. Common in some tropical grasses (e.g., certain *Panicum* species).

[Inference] Many species use a mixture of these pathways rather than a single "pure" subtype, and the biochemical classification is best understood as a spectrum rather than three discrete categories.

### Energy Cost Comparison

| Pathway | Net ATP per CO2 fixed | Net NADPH per CO2 fixed |
| --- | --- | --- |
| C3 (Calvin cycle only) | 3 | 2 |
| C4 (Calvin cycle + CO2 pump) | 5 | 2 |

C4 photosynthesis requires **two additional ATP** per CO2 fixed (for PEP regeneration by PPDK) compared to C3 photosynthesis. This is the metabolic "price" paid for suppressing photorespiration. Under hot, high-light, water-limited conditions, the savings from avoiding photorespiratory losses outweigh this extra ATP cost, giving C4 plants a net efficiency advantage. Under cooler or shaded conditions, C3 plants are typically more efficient since photorespiration is naturally low and the extra ATP cost of C4 is not offset.

### Ecological and Physiological Advantages

- **Water-use efficiency**: Because PEP carboxylase has a much higher affinity for $CO_2$ (as $HCO_3^-$) than RuBisCO does for $CO_2$, C4 plants can maintain high photosynthetic rates with partially closed stomata, reducing transpirational water loss.
- **Nitrogen-use efficiency**: Since CO2 is concentrated at the RuBisCO site, C4 plants need less RuBisCO enzyme per unit of carbon fixed, allowing them to invest less leaf nitrogen in this single enzyme.
- **High-temperature performance**: RuBisCO's oxygenase activity increases disproportionately with temperature relative to its carboxylase activity, so the CO2-concentrating mechanism gives C4 plants a growth advantage in hot climates.
- **Low CO2 tolerance**: [Inference] The C4 pathway is thought to have evolved partly in response to historically low atmospheric CO2 periods, since it allows efficient carbon fixation even when ambient CO2 is limiting.

### Examples of C4 Plants

**Example**

- **Maize (*Zea mays*)** — a major global cereal crop, classic NADP-ME subtype, textbook example of Kranz anatomy.
- **Sugarcane (*Saccharum officinarum*)** — extremely high biomass yield partly attributable to C4 efficiency.
- **Sorghum (*Sorghum bicolor*)** — drought-tolerant cereal crop widely grown in semi-arid regions.
- **Crabgrass (*Digitaria sanguinalis*)** — a common C4 weed that outcompetes C3 lawn grasses in hot summer conditions.
- Approximately 3% of all vascular plant species use C4 photosynthesis, but due to their high productivity, C4 species contribute a disproportionately large share (roughly a quarter) of global terrestrial primary productivity. [Unverified: exact percentage estimates vary across sources and years]

### C4 vs. C3 vs. CAM: Comparative Summary

| Feature | C3 | C4 | CAM |
| --- | --- | --- | --- |
| First stable product | 3-carbon (3-PGA) | 4-carbon (OAA) | 4-carbon (at night) |
| Carbon fixation enzymes | RuBisCO only | PEP carboxylase + RuBisCO | PEP carboxylase + RuBisCO |
| Spatial/temporal separation | None | Spatial (mesophyll vs. bundle sheath) | Temporal (night vs. day) |
| Photorespiration | Significant | Minimal | Minimal |
| Water-use efficiency | Lower | Higher | Highest |
| Typical habitat | Temperate, moderate conditions | Hot, sunny, seasonally dry | Arid/desert, succulents |
| Example species | Wheat, rice, soybean | Maize, sugarcane, sorghum | Cacti, pineapple, agave |

### Diagram: CO2 Concentration Gradient

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<text x="320" y="20" font-size="14" text-anchor="middle" font-weight="bold">C4 Leaf Cross-Section: CO2 Pump (svg_diagram)</text>
<ellipse cx="320" cy="150" rx="280" ry="90" fill="#d9f2d9" stroke="#4a7c4a" stroke-width="2" />
<ellipse cx="320" cy="150" rx="140" ry="60" fill="#a8d8a8" stroke="#2e5e2e" stroke-width="2" />
<ellipse cx="320" cy="150" rx="45" ry="30" fill="#5a9e5a" stroke="#1e3e1e" stroke-width="2" />
<text x="320" y="155" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Vascular Bundle</text>
<text x="320" y="120" font-size="11" text-anchor="middle" fill="#1e3e1e" font-weight="bold">Bundle Sheath</text>
<text x="320" y="65" font-size="11" text-anchor="middle" fill="#2e5e2e" font-weight="bold">Mesophyll (low CO2 affinity trap)</text>
<line x1="60" y1="150" x2="175" y2="150" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="115" y="140" font-size="10" text-anchor="middle">CO2 in</text>
<line x1="220" y1="150" x2="270" y2="150" stroke="#c0392b" stroke-width="2" marker-end="url(#arrow)" />
<text x="245" y="140" font-size="9" text-anchor="middle" fill="#c0392b">Malate</text>
<line x1="365" y1="150" x2="400" y2="150" stroke="#2980b9" stroke-width="2" marker-end="url(#arrow)" />
<text x="382" y="140" font-size="9" text-anchor="middle" fill="#2980b9">Pyruvate</text>
</svg>

### Environmental and Evolutionary Context

- C4 photosynthesis is understood to have evolved multiple times independently, primarily in grasses (Poaceae) and sedges (Cyperaceae), as a convergent response to declining atmospheric CO2 and increasing aridity during the Oligocene and Miocene epochs. [Inference: precise evolutionary timing derives from phylogenetic and isotopic evidence, and dating estimates continue to be refined]
- The expansion of C4 grasslands during the late Miocene is documented through carbon isotope ($\delta^{13}C$) shifts in paleosols and fossil tooth enamel, reflecting a global increase in C4 biomass.
- C4 plants discriminate less strongly against the heavier carbon isotope $^{13}C$ during fixation than C3 plants do (because PEP carboxylase has different isotope fractionation properties than RuBisCO), giving C4-derived organic matter a distinctive isotopic signature used in paleoecology and forensic/food-authentication science.

### Agricultural and Biotechnological Relevance

- Major C4 crops (maize, sugarcane, sorghum, millet) are central to global food and biofuel production, valued for high biomass yield per unit water and nitrogen input.
- The **C4 Rice Project** is a long-running international research effort aiming to engineer C4 traits (Kranz-like anatomy and the associated biochemical pathway) into rice, a C3 crop, to potentially increase yield and resource-use efficiency. [Unverified: as of the most recent published updates, full functional C4 rice has not yet been achieved; this remains an active area of ongoing research]
- Engineering challenges include coordinating the anatomical (Kranz) and biochemical changes simultaneously, since the pathway's efficiency depends on tight spatial compartmentalization, not just the presence of the relevant enzymes.

### Common Misconceptions

- C4 photosynthesis does not replace the Calvin cycle; it supplements it by pre-concentrating CO2 before Calvin cycle fixation still occurs in bundle sheath cells via RuBisCO.
- C4 plants are not universally "more efficient" than C3 plants; the advantage is conditional on environment (heat, light, water availability). In cool, moist, or low-light conditions, C3 plants often outperform C4 plants due to the lower ATP cost of C3 fixation.
- Not all C4 plants have identical biochemistry; the three subtypes (NADP-ME, NAD-ME, PEP-CK) differ in enzymes and transported metabolites.

### Related Topics

- CAM (Crassulacean Acid Metabolism) photosynthesis
- RuBisCO structure, kinetics, and specificity factor
- Photorespiration and the glycolate pathway
- Calvin cycle (C3 pathway) detailed mechanism
- Carbon isotope discrimination ($\delta^{13}C$) in plant physiology
- Stomatal regulation and water-use efficiency
- C4 Rice Project and synthetic biology approaches to photosynthetic engineering
- Evolutionary history and phylogenetics of C4 grasses
- Leaf anatomy and Kranz anatomy development (developmental biology)
- Global carbon cycling and C4 plant contribution to terrestrial productivity