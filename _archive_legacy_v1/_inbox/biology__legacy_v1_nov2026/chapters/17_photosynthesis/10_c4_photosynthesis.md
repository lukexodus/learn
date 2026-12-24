## C4 Photosynthesis


### Learning Roadmap and Prerequisites

C₄ photosynthesis is a carbon-concentrating mechanism that raises the CO₂ concentration around RuBisCO. It builds directly on the ideas below, which are refreshed before they are used.

| Prerequisite | Concise refresher | Why it is needed first |
| --- | --- | --- |
| Calvin–Benson cycle | A stromal pathway in which RuBisCO attaches CO₂ to the 5-carbon acceptor ribulose-1,5-bisphosphate (RuBP), giving 3-phosphoglycerate (3-PGA). The 3-PGA is reduced with ATP and NADPH, and RuBP is regenerated. Fixing one CO₂ costs 3 ATP and 2 NADPH. | C₄ photosynthesis does not replace this cycle. It delivers CO₂ to it. |
| RuBisCO oxygenase activity | RuBisCO also reacts with O₂, producing 2-phosphoglycolate, which is recycled by photorespiration with a loss of fixed carbon and energy. The fraction of oxygenation rises as the CO₂/O₂ ratio at the active site falls. | The C₄ pathway exists to suppress this side reaction. |
| Stomata and gas exchange | Leaves take in CO₂ through stomatal pores and lose water vapor through the same pores. Closing stomata saves water but lowers internal CO₂. | C₄ plants can fix carbon with partially closed stomata, which is a major ecological advantage. |
| Leaf anatomy | A leaf has mesophyll cells (just beneath the epidermis, with direct access to intercellular air spaces) and vascular bundles (veins). Veins are wrapped by bundle sheath cells. | C₄ biochemistry is divided between these two cell types. |
| Carboxylation versus decarboxylation | Carboxylation adds CO₂ to an organic acceptor. Decarboxylation removes CO₂ from an organic acid. | The pathway runs both reactions, in different cells, to pump CO₂. |
| Plasmodesmata | Narrow channels through adjacent plant cell walls that allow small molecules to move between cells by diffusion. | Metabolites shuttle between mesophyll and bundle sheath through these channels. |
| Dissolved bicarbonate chemistry | CO₂ dissolved in water equilibrates with bicarbonate: $CO_2 + H_2O \rightleftharpoons HCO_3^- + H^+$. The enzyme carbonic anhydrase speeds this reaction. | PEP carboxylase uses bicarbonate, not CO₂, as its substrate. |

We need these first because C₄ photosynthesis is an add-on to the C₃ pathway. Without knowing why RuBisCO wastes energy on oxygenation, the added complexity of the C₄ pathway has no explanation.

### Concrete Starting Point: A Delivery Truck and a Packing Factory

| Analogy | Biological counterpart |
| --- | --- |
| Collection depot on the street that grabs any parcel that comes by | Mesophyll cell with PEP carboxylase, which captures bicarbonate with very high affinity |
| A truck carrying parcels into the factory | 4-carbon acids (malate or aspartate) moving into the bundle sheath |
| A sealed packing room deep inside the factory | Bundle sheath cell with a suberized wall that limits gas leakage |
| Opening each parcel inside the packing room and stacking the contents densely | Decarboxylation releasing CO₂ at high concentration |
| A slow worker who works much better when the room is crowded with the right parts | RuBisCO, which performs better when CO₂ is concentrated |
| Trucks must be refilled and returned empty | 3-carbon acids (pyruvate or alanine) returning to the mesophyll and regenerating PEP |
| Fuel used to run the trucks | Extra ATP spent regenerating PEP |

**Principle extracted:** A fast, O₂-insensitive enzyme captures carbon in the outer cells. The captured carbon is carried inward as a 4-carbon acid and released in a gas-tight compartment, so CO₂ builds up around RuBisCO and oxygenation is suppressed. The cost is extra ATP for the shuttle.

### Definition and Overview

**C₄ photosynthesis** is a photosynthetic pathway in which the first stable product of CO₂ fixation is a 4-carbon acid (oxaloacetate, OAA), rather than the 3-carbon 3-PGA. It is also called the **Hatch–Slack pathway**.

| Feature | Description |
| --- | --- |
| Core idea | Spatial separation of initial carbon capture (mesophyll) from the Calvin–Benson cycle (bundle sheath) |
| Initial carboxylase | **Phosphoenolpyruvate carboxylase (PEPC)**, which uses HCO₃⁻ and has no oxygenase activity |
| CO₂ pump | Energy-dependent: ATP is used to regenerate the PEP acceptor |
| Typical bundle sheath CO₂ | Estimated at several-fold up to roughly tenfold or more above ambient intercellular CO₂, varying by species and conditions |
| Typical anatomy | **Kranz anatomy** (German for "wreath"): bundle sheath cells forming a ring around the vein, surrounded by mesophyll |
| Representative plants | Maize (*Zea mays*), sugarcane, sorghum, switchgrass, millet, *Amaranthus*, *Flaveria* (a genus used as a model for C₄ evolution) |
| Share of species | Roughly 3% of terrestrial plant species, but estimated to account for around 20–25% of global terrestrial primary productivity (estimates vary) |

**Core reactions of the pathway:**

1. Carbonic anhydrase converts CO₂ to HCO₃⁻ in the mesophyll cytosol.
2. PEPC fixes HCO₃⁻ onto phosphoenolpyruvate (PEP, 3C), forming oxaloacetate (OAA, 4C):

$$PEP + HCO_3^- \xrightarrow{PEPC} OAA + P_i$$

3. OAA is converted to malate or aspartate and transferred to the bundle sheath.
4. A decarboxylase releases CO₂ in the bundle sheath, leaving a 3-carbon acid (pyruvate).
5. RuBisCO fixes the released CO₂ in the Calvin–Benson cycle.
6. Pyruvate returns to the mesophyll, where pyruvate, phosphate dikinase (PPDK) regenerates PEP:

$$Pyruvate + ATP + P_i \xrightarrow{PPDK} PEP + AMP + PP_i$$

```mermaid
flowchart LR
    subgraph MC["Mesophyll cell"]
        CO2["CO2 (from air)"] -->|"carbonic anhydrase"| HCO3["HCO3-"]
        HCO3 --> PEPC["PEPC"]
        PEP["PEP (3C)"] --> PEPC
        PEPC --> OAA["OAA (4C)"]
        OAA --> C4A["Malate or Aspartate (4C)"]
        PYR1["Pyruvate (3C)"] -->|"PPDK uses ATP"| PEP
    end
    subgraph BSC["Bundle sheath cell"]
        C4B["4C acid"] -->|"decarboxylase"| CO2B["CO2 (concentrated)"]
        C4B --> PYR2["Pyruvate (3C)"]
        CO2B --> RUB["RuBisCO + Calvin-Benson cycle"]
        RUB --> SUGAR["Triose phosphate, starch, sucrose"]
    end
    C4A -->|"plasmodesmata"| C4B
    PYR2 -->|"plasmodesmata"| PYR1
```

**Key Points**

- PEPC captures carbon, but only RuBisCO and the Calvin–Benson cycle make net sugar.
- The pathway moves carbon without changing its net carbon balance. The 4-carbon acid is a shuttle, not an end product.
- The cost of the pump is paid in ATP, which is why C₄ plants gain most in warm, bright conditions.

### Historical Background

| Experiment or discovery | Finding |
| --- | --- |
| Kortschak, Hartt, Burr (1965) | Found that in sugarcane leaves labeled with ¹⁴CO₂, the earliest labeled products were 4-carbon acids (malate and aspartate), not 3-PGA |
| Hatch and Slack (1966) | Worked out the sequence of reactions and the role of two cell types, giving the pathway its name |
| Earlier anatomical observations | Haberlandt (1882) described the wreath-like arrangement of bundle sheath cells in certain grasses (Kranz anatomy), although its biochemical significance was understood only later |
| Hatch and Slack, identification of PEPC and PPDK | Showed that PEPC is the primary carboxylase and that PPDK regenerates PEP |
| Low photorespiration in C₄ plants | Observed through low CO₂ compensation points (close to zero) and a lack of the CO₂ burst after darkening that is seen in C₃ plants |

### Kranz Anatomy and Cell Specialization

#### Structure

In classical C₄ leaves, the vein is surrounded by a layer of bundle sheath cells, which are in turn surrounded by a layer of mesophyll cells. Vein spacing is close, so most mesophyll cells are within one or two cells of a bundle sheath cell.

| Feature | Mesophyll cells | Bundle sheath cells |
| --- | --- | --- |
| Position | Outer ring, adjacent to intercellular air spaces | Inner ring around vascular tissue |
| Gas access | Direct to air | Restricted by cell wall properties (suberin lamella in many species) |
| Main carboxylase | PEPC | RuBisCO |
| Calvin–Benson cycle | Largely absent | Present |
| Chloroplast features | Typically with grana (stacked thylakoids) | Varies by subtype: may lack grana (reduced PSII) or be enlarged and centripetally positioned |
| Photosystem II | Active | Reduced or absent in some subtypes (for example NADP-ME type) |
| Cyclic electron flow | Lower | Higher, to supply extra ATP |
| Starch | Little | Often stored here |

#### Key anatomical requirements

1. Close vein spacing (few cells between veins), so that metabolites can move quickly.
2. A high ratio of bundle sheath to mesophyll tissue compared with C₃ leaves.
3. A diffusion barrier (such as a suberized lamella in many species) that lowers CO₂ leakage from the bundle sheath.
4. Abundant plasmodesmata at the mesophyll–bundle sheath interface.

**Single-cell C₄ photosynthesis:** A small number of species achieve a C₄ pump inside individual cells without Kranz anatomy, using spatial compartmentalization within the cell. Examples reported include *Bienertia sinuspersici* and *Suaeda aralocaspica* (family Amaranthaceae, formerly Chenopodiaceae). They show that Kranz anatomy is not an absolute requirement for a C₄-type carbon-concentrating mechanism.

### Biochemistry: The Core Enzymes

| Enzyme | Cell location | Reaction | Notes |
| --- | --- | --- | --- |
| **Carbonic anhydrase (CA)** | Mesophyll cytosol | CO₂ + H₂O ⇌ HCO₃⁻ + H⁺ | Supplies the bicarbonate that PEPC uses |
| **PEP carboxylase (PEPC)** | Mesophyll cytosol | PEP + HCO₃⁻ → OAA + P$_i$ | Very high affinity for HCO₃⁻; no O₂ reaction; regulated by phosphorylation |
| **NADP-malate dehydrogenase (NADP-MDH)** | Mesophyll chloroplast | OAA + NADPH + H⁺ → malate + NADP⁺ | Light-activated through thioredoxin |
| **Aspartate aminotransferase (AspAT)** | Mesophyll cytosol, and bundle sheath in some subtypes | OAA + glutamate ⇌ aspartate + 2-oxoglutarate | Used where aspartate is the transported acid |
| **NADP-malic enzyme (NADP-ME)** | Bundle sheath chloroplast | Malate + NADP⁺ → pyruvate + CO₂ + NADPH + H⁺ | Decarboxylase of NADP-ME type |
| **NAD-malic enzyme (NAD-ME)** | Bundle sheath mitochondria | Malate + NAD⁺ → pyruvate + CO₂ + NADH + H⁺ | Decarboxylase of NAD-ME type |
| **PEP carboxykinase (PEPCK)** | Bundle sheath cytosol | OAA + ATP → PEP + CO₂ + ADP | Decarboxylase of PEPCK type; produces PEP directly |
| **Pyruvate, phosphate dikinase (PPDK)** | Mesophyll chloroplast | Pyruvate + ATP + P$_i$ → PEP + AMP + PP$_i$ | Regenerates the CO₂ acceptor; light-regulated by PPDK regulatory protein |
| **Adenylate kinase and pyrophosphatase** | Mesophyll chloroplast | AMP + ATP → 2 ADP; PP$_i$ → 2 P$_i$ | Recycle the AMP and PP$_i$ made by PPDK |
| **Alanine aminotransferase (AlaAT)** | Both cell types in aspartate-using subtypes | Pyruvate + glutamate ⇌ alanine + 2-oxoglutarate | Returns carbon as alanine |

#### Why PEPC works better than RuBisCO for initial capture

| Property | PEPC | RuBisCO |
| --- | --- | --- |
| Substrate | HCO₃⁻ | CO₂ |
| Reaction with O₂ | None | Yes (oxygenation) |
| Affinity | Very high (apparent $K_m$ for HCO₃⁻ commonly in the low micromolar range) | Lower (higher $K_m$ for CO₂, commonly 10–20 µM or more) |
| Speed | High turnover | Low turnover |
| Effect of low internal CO₂ | Remains active | Becomes strongly CO₂-limited |

The cost is that PEP must be regenerated, which requires energy.

### The Three Biochemical Subtypes

C₄ plants are traditionally grouped by the main decarboxylating enzyme. In practice, many species use more than one route.

| Feature | NADP-ME | NAD-ME | PEPCK |
| --- | --- | --- | --- |
| Main decarboxylase | NADP-malic enzyme | NAD-malic enzyme | PEP carboxykinase |
| Location of decarboxylation | Bundle sheath chloroplast | Bundle sheath mitochondria | Bundle sheath cytosol |
| Main acid moving to bundle sheath | Malate | Aspartate | Aspartate (mostly), some malate |
| Main acid returning to mesophyll | Pyruvate | Alanine | Alanine and PEP |
| Typical species | Maize, sugarcane, sorghum | Amaranthus, millet (some), *Portulaca* | Guinea grass (*Megathyrsus maximus*), *Urochloa* species, some *Chloris* species |
| Photosystem II in bundle sheath | Often reduced or absent | Present | Present |
| Extra ATP demand in bundle sheath | Lower | Higher | Mixed |

```mermaid
flowchart TD
    OAA["OAA formed by PEPC in mesophyll"] --> Q{"Which acid is transported?"}
    Q -->|"Malate"| NADPME["NADP-ME subtype: decarboxylation in bundle sheath chloroplast"]
    Q -->|"Aspartate"| ASP["Aspartate moves to bundle sheath"]
    ASP --> NADME["NAD-ME subtype: aspartate to OAA to malate, decarboxylation in mitochondria"]
    ASP --> PEPCK["PEPCK subtype: OAA decarboxylated in cytosol using ATP"]
    NADPME --> PYR["Pyruvate returns (or alanine)"]
    NADME --> ALA["Alanine returns"]
    PEPCK --> PEPALA["PEP and alanine return"]
```

**Key Points**

- The classification is a convenience. Many C₄ species (including maize, in some analyses) are reported to use a mixture of decarboxylation routes, and this flexibility is thought to help balance ATP and reducing power between cell types.
- Subtype affects the energy demand of the pump and where photosystem II activity is needed.

### The NADP-ME Pathway in Detail (Maize Model)

1. **Entry:** CO₂ diffuses into the mesophyll cytosol and is converted to HCO₃⁻ by carbonic anhydrase.
2. **Capture:** PEPC adds HCO₃⁻ to PEP, forming OAA.
3. **Reduction:** OAA enters the mesophyll chloroplast and is reduced to malate by NADP-MDH, using NADPH from the light reactions.
4. **Transport:** Malate moves through plasmodesmata into the bundle sheath cell, following a concentration gradient.
5. **Decarboxylation:** NADP-ME in the bundle sheath chloroplast releases CO₂ and produces NADPH and pyruvate.
6. **Fixation:** RuBisCO fixes the released CO₂ in the Calvin–Benson cycle.
7. **Return:** Pyruvate diffuses back to the mesophyll chloroplast.
8. **Regeneration:** PPDK converts pyruvate to PEP, consuming ATP (and then AMP is converted to ADP, using another ATP).

Because the NADPH released at step 5 is used in the bundle sheath, the mesophyll must export less NADPH-equivalent via the 3-PGA/triose-phosphate shuttle (described below).

#### The 3-PGA and triose phosphate shuttle

Bundle sheath chloroplasts with low PSII activity cannot generate enough NADPH for the reduction step of the Calvin–Benson cycle. A shuttle partly solves this:

1. Some 3-PGA made in the bundle sheath moves to the mesophyll.
2. In the mesophyll chloroplast, it is reduced to triose phosphate using ATP and NADPH.
3. Triose phosphate returns to the bundle sheath.

This effectively transfers reducing power between cell types.

### Energetics

#### Worked Example 1: ATP cost of the C₄ pump

PPDK converts pyruvate to PEP using ATP, forming AMP and PP$_i$. Recovering ATP from AMP requires adenylate kinase (AMP + ATP → 2 ADP), which uses a second ATP-equivalent, and ADP is then rephosphorylated.

| Step | ATP equivalents per CO₂ delivered |
| --- | --- |
| PPDK reaction: pyruvate → PEP (ATP → AMP + PP$_i$) | 1 ATP |
| AMP regeneration to ADP (adenylate kinase, uses 1 ATP) | 1 ATP |
| PP$_i$ hydrolysis (no ATP spent, but energy is lost as heat) | 0 |
| **Pump cost (NADP-ME type)** | **2 ATP** |

Adding the Calvin–Benson cycle cost of 3 ATP and 2 NADPH per CO₂:

| Quantity | C₃ plant (ignoring photorespiration) | C₄ plant (NADP-ME type) |
| --- | --- | --- |
| ATP per CO₂ | 3 | 3 + 2 = 5 |
| NADPH per CO₂ | 2 | 2 |
| ATP/NADPH ratio required | 1.5 | 2.5 |

The ATP/NADPH ratio required is therefore

$$\frac{5}{2} = 2.5$$

Linear electron flow with a c₁₄ ATP synthase provides about 1.29 ATP per NADPH (12 protons per 2 NADPH divided by 4.67 protons per ATP, divided by 2 NADPH). The shortfall is larger in a C₄ plant than in a C₃ plant, which is why C₄ plants rely on additional cyclic electron flow in the bundle sheath.

#### Worked Example 2: Break-even against photorespiration

Photorespiration in C₃ plants costs additional ATP and reducing power for each oxygenation, and also releases carbon. Using the simplified assumptions that (a) the C₄ pump costs 2 extra ATP per CO₂ fixed and (b) photorespiration in a C₃ plant raises the cost per net CO₂ fixed by a factor that rises with temperature, the C₄ pathway becomes advantageous when the C₃ oxygenation penalty exceeds the pump cost.

Suppose the oxygenation fraction is $f_o$ (oxygenations per total RuBP reactions). Following the convention that each oxygenation loses 0.5 CO₂, the net gross-to-net carbon ratio is

$$\frac{A}{v_c} = 1 - \frac{\Gamma^*}{C}$$

For $\Gamma^* = 1.4\ \mu M$ and $C = 8\ \mu M$ (illustrative values), $A/v_c \approx 0.83$. For $C = 5\ \mu M$ (for example under partial stomatal closure), $A/v_c = 1 - 1.4/5 = 0.72$.

If C₄ photosynthesis raised the effective CO₂ at RuBisCO to $C = 40\ \mu M$ (illustrative; actual values are estimated to differ by species):

$$\frac{A}{v_c} = 1 - \frac{1.4}{40} = 0.965$$

**Interpretation:** The gain in carbon retention (from 0.72 to 0.97 under these assumptions) has to be weighed against an extra 2 ATP per CO₂. At low temperatures, where oxygenation is minor, the loss is small and the pump cost dominates, so C₃ is favored. At higher temperatures or with restricted stomata, the oxygenation penalty grows and C₄ is favored. This is a simplified framework, not a prediction for a specific species.

#### Quantum yield comparison

| Pathway | Approximate quantum yield (CO₂ per absorbed photon) at 30 °C, ambient CO₂ |
| --- | --- |
| C₃ | About 0.05 (lower at high temperature, because of photorespiration) |
| C₄ | About 0.05–0.06 (relatively stable across temperature) |

[Inference] These are order-of-magnitude figures from the general literature. They illustrate that C₄ quantum yield is relatively insensitive to temperature, while C₃ declines as temperature rises. Exact values vary with species and measurement conditions.

### Regulation

| Mechanism | Target | Effect |
| --- | --- | --- |
| **Light activation via thioredoxin** | NADP-MDH | Reduction of disulfides turns on malate production in light |
| **PPDK regulatory protein (PDRP)** | PPDK | A bifunctional kinase/phosphatase that inactivates PPDK in the dark by phosphorylation (using ADP) and activates it in the light by dephosphorylation |
| **PEPC phosphorylation** | PEPC | PEPC kinase phosphorylates a conserved serine near the N-terminus in the light, increasing activity and reducing sensitivity to malate inhibition |
| **Malate and aspartate feedback** | PEPC | Malate inhibits PEPC, which helps match capture to the bundle sheath's capacity to decarboxylate |
| **Glucose-6-phosphate** | PEPC | Activates PEPC (allosteric) |
| **Light regulation of Calvin–Benson enzymes** | Bundle sheath | Ferredoxin–thioredoxin control as in C₃ plants |
| **Metabolite gradients** | Transport between cells | Diffusion is driven by large concentration differences of malate, pyruvate, and other intermediates |

### Quantifying the CO₂ Concentrating Mechanism

#### Leakiness

**Bundle sheath leakiness** ($\phi$) is the fraction of CO₂ delivered by the pump that leaks back out of the bundle sheath instead of being fixed by RuBisCO.

$$\phi = \frac{\text{CO}_2\text{ leaking from bundle sheath}}{\text{CO}_2\text{ delivered by C}_4\text{ cycle}}$$

If leakiness is high, the pump is wasteful, because ATP is spent on carbon that escapes. Reported values for well-studied C₄ crops are often in the range of roughly 0.1–0.3, but estimates vary with species, light, and method, and are an active research area.

**Worked Example 3: Effect of leakiness on ATP cost**

If the pump delivers 1 mol of CO₂ per mol of PEP regenerated, and leakiness is $\phi$, then the effective number of ATP equivalents spent on the pump per CO₂ finally fixed by RuBisCO is

$$\text{Pump ATP per net CO}_2 = \frac{2}{1 - \phi}$$

| $\phi$ | Pump ATP per net CO₂ fixed |
| --- | --- |
| 0.10 | 2.22 |
| 0.20 | 2.50 |
| 0.30 | 2.86 |

This applies the 2-ATP pump cost from Worked Example 1. A leakier bundle sheath raises the energy cost per net carbon fixed.

#### Carbon isotope discrimination

RuBisCO strongly discriminates against the heavier isotope ¹³C. PEPC discriminates much less, and the C₄ pump largely uses all the carbon delivered.

| Plant type | Typical $\delta^{13}C$ (‰, relative to the standard) |
| --- | --- |
| C₃ plants | About −24 to −34 |
| C₄ plants | About −10 to −16 |
| CAM plants | Intermediate, varies with the proportion of night versus day fixation |

The $\delta^{13}C$ value is used to distinguish C₃ from C₄ vegetation in ecology, paleoecology (for example soil carbonates and tooth enamel), and food authentication (for example detecting C₄-derived sugar).

### Ecology and Physiology

| Advantage | Explanation |
| --- | --- |
| Reduced photorespiration | High bundle sheath CO₂ suppresses oxygenation |
| Higher water-use efficiency | PEPC can fix carbon at low internal CO₂, so stomata can be more closed; water lost per carbon gained is lower |
| Higher nitrogen-use efficiency | Less RuBisCO is needed because it operates near saturation; less leaf nitrogen is invested in it |
| Better performance in heat and high light | The relative advantage grows with temperature up to a limit |
| Low CO₂ compensation point | Near zero or a few µmol/mol, versus about 35–45 µmol/mol in C₃ plants |

| Disadvantage | Explanation |
| --- | --- |
| Extra ATP cost | About 2 ATP per CO₂ for the pump (more if leakiness is high) |
| Specialized anatomy | Requires Kranz or equivalent compartmentation |
| Cool-condition disadvantage | At low temperatures, the pump cost can outweigh photorespiration savings, and some C₄ species are chilling-sensitive |
| Complex regulation | Requires coordination across two cell types |

C₄ plants are common in warm, open, high-light habitats such as tropical and subtropical grasslands, savannas, and disturbed ground. C₃ grasses dominate cooler regions. The distribution of C₄ grasses is strongly correlated with growing-season temperature.

**Output (illustrative values constructed for teaching, not experimental data):**

| Condition | C₃ net assimilation (µmol CO₂ m⁻² s⁻¹) | C₄ net assimilation (µmol CO₂ m⁻² s⁻¹) | Interpretation |
| --- | --- | --- | --- |
| 15 °C, ambient CO₂ | 15 | 10 | C₃ is favored in cool conditions |
| 25 °C, ambient CO₂ | 22 | 28 | Roughly the crossover region |
| 35 °C, ambient CO₂ | 17 | 35 | C₄ strongly favored in heat |
| 35 °C, partially closed stomata | 9 | 24 | C₄ keeps fixing carbon at low internal CO₂ |
| 35 °C, doubled CO₂ | 22 | 36 | C₃ gains more, C₄ is already near saturation |

### Evolution of C₄ Photosynthesis

| Observation | Interpretation |
| --- | --- |
| C₄ evolved independently many times | Commonly cited as on the order of 60 or more separate origins across about 19 plant families; this convergence is often used as a model for repeated evolution of a complex trait |
| Occurs in both monocots and eudicots | Shows that it is not tied to one lineage |
| Intermediate species (C₃–C₄ intermediates) exist | In genera such as *Flaveria*, *Moricandia*, and *Mollugo*, species with intermediate features support a stepwise route |
| Proposed timing | Molecular dating suggests that the earliest C₄ lineages arose in grasses roughly 25–30 million years ago, with widespread expansion of C₄ grasslands later in the Miocene (about 6–8 million years ago) [Unverified: dates differ among studies] |
| Selective pressure | Declining atmospheric CO₂ and rising aridity and temperature are commonly cited drivers |

#### Proposed evolutionary route

The following stepwise model is widely discussed, but details vary among lineages and are an active research topic:

1. **Preconditions:** Close vein spacing and enlarged bundle sheath cells in the ancestral lineage.
2. **Proto-Kranz:** Increased organelle numbers in bundle sheath cells.
3. **C₂ photosynthesis (photorespiratory CO₂ pump):** Glycine decarboxylase becomes restricted to the bundle sheath, so photorespiratory CO₂ is released there and partly refixed. This is a carbon-concentrating mechanism based on glycine shuttling.
4. **Integration of a C₄ cycle:** Increased expression of PEPC, PPDK, and malic enzyme in the correct cell types; metabolite transporters are recruited.
5. **Optimization:** Reduced leakiness, tuned enzyme kinetics (for example, PEPC with reduced malate sensitivity), and refined regulation.

```mermaid
flowchart LR
    A["C3 ancestor"] --> B["Enlarged bundle sheath, close veins"]
    B --> C["Proto-Kranz: more organelles in bundle sheath"]
    C --> D["C2 photosynthesis: glycine decarboxylase restricted to bundle sheath"]
    D --> E["Weak C4 cycle recruited (C4-like)"]
    E --> F["Full C4 with tuned regulation"]
```

### Related Carbon-Concentrating Strategies

| Strategy | How it concentrates CO₂ | Compared with C₄ |
| --- | --- | --- |
| **CAM (Crassulacean Acid Metabolism)** | Temporal separation: PEPC fixes CO₂ at night into malate stored in the vacuole; malate is decarboxylated in the day behind closed stomata | Uses a similar enzyme set, but separates capture and fixation in time instead of space |
| **C₂ photosynthesis** | Glycine shuttle moves photorespiratory CO₂ to the bundle sheath | A simpler, partial concentrating mechanism; often considered an evolutionary intermediate |
| **Cyanobacterial carboxysomes** | RuBisCO and carbonic anhydrase inside a protein shell, with active bicarbonate uptake | Prokaryotic, compartment-based |
| **Algal pyrenoids** | RuBisCO-rich region of the chloroplast fed by bicarbonate transporters | Eukaryotic algae; some hornworts as well |
| **Facultative C₄/CAM** | Some species switch between modes depending on conditions | Shows flexibility among strategies |

### Experimental Methods

| Method | Principle |
| --- | --- |
| ¹⁴CO₂ pulse-chase labeling | Short pulses show label appearing first in 4-carbon acids (malate, aspartate), then in 3-PGA and sugar phosphates |
| Gas exchange (IRGA) | Measures CO₂ compensation point and A–$C_i$ curves; C₄ curves saturate at lower $C_i$ |
| Carbon isotope ratio mass spectrometry | $\delta^{13}C$ distinguishes photosynthetic types |
| Chlorophyll fluorescence and carbon isotope discrimination (online) | Estimates bundle sheath leakiness |
| Enzyme assays | Activities of PEPC, PPDK, NADP-ME, NAD-ME, PEPCK |
| Microscopy | Light and electron microscopy to identify Kranz anatomy and organelle positions |
| Immunolocalization and in situ hybridization | Shows which cell type expresses which enzyme |
| Transcriptomics and comparative genomics | Identify genes recruited into the C₄ pathway |
| Cell-type isolation (protoplasts, bundle sheath strands) | Separates mesophyll and bundle sheath fractions for enzyme and metabolite analysis |

**Example (CO₂ compensation point measurement):**

A leaf is placed in a closed gas-exchange chamber in the light, and CO₂ is drawn down until net uptake is zero.

| Plant | CO₂ compensation point (illustrative µmol/mol) | Interpretation |
| --- | --- | --- |
| C₃ (for example wheat) | 40 | Photorespiration releases CO₂ at a significant rate |
| C₄ (for example maize) | 2 | Photorespiratory CO₂ is efficiently recaptured and RuBisCO oxygenation is suppressed |

### Agricultural and Biotechnological Relevance

| Topic | Details |
| --- | --- |
| Major C₄ crops | Maize, sugarcane, sorghum, millet; also bioenergy grasses such as *Miscanthus* and switchgrass |
| Yield potential | Often high per unit of water and nitrogen in warm climates |
| Weeds | Several of the world's most damaging weeds are C₄ plants, which compete strongly in hot conditions |
| Engineering goal | Introducing C₄ traits into C₃ crops, especially rice, is the aim of the C₄ Rice Project and related efforts |
| Challenges | Requires coordinated changes in anatomy (vein spacing, bundle sheath), enzyme expression and localization, transporters, and regulation |
| Progress to date | Individual C₄ enzymes have been expressed in rice, and components of a partial pathway have been explored. A fully functional C₄ cycle in a C₃ crop has not been established [Unverified: status of ongoing projects may have changed] |
| Alternative targets | Simpler routes such as C₂-type mechanisms and improved photorespiration bypasses are also being investigated |

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "C₄ plants do not use the Calvin–Benson cycle." | They do. RuBisCO and the Calvin–Benson cycle make the sugar. The C₄ cycle only delivers CO₂ to it. |
| "C₄ photosynthesis is more efficient in all conditions." | It is more efficient in warm, bright, or water-limited conditions. In cool conditions the extra ATP cost can make C₃ more efficient. |
| "PEPC fixes CO₂." | PEPC fixes bicarbonate (HCO₃⁻). Carbonic anhydrase supplies it. |
| "C₄ plants have no photorespiration." | Photorespiration is strongly reduced but not zero. |
| "Kranz anatomy is required for all C₄ photosynthesis." | A few species perform single-cell C₄ photosynthesis without Kranz anatomy. |
| "The 4-carbon acid is the end product of fixation." | It is an intermediate that is decarboxylated. The 4-carbon acid is not stored as the main product. |
| "Mesophyll cells in C₄ plants do not photosynthesize." | They run the light reactions and do the initial capture, but not the Calvin–Benson cycle (in the classic model). |
| "C₄ and CAM are the same." | Both use PEPC and 4-carbon acids, but C₄ separates steps in space (two cell types) and CAM separates them in time (night and day). |
| "C₄ plants are a single lineage." | They evolved independently many times. |
| "All C₄ plants are grasses." | Many are grasses, but C₄ also occurs in sedges and in several eudicot families. |

### Comprehension Checkpoints

Try answering before reading the answers.

1. **What is the first stable product of carbon fixation in C₄ plants, and which enzyme makes it?** Answer: Oxaloacetate (a 4-carbon acid), made by PEP carboxylase.
2. **Why does PEPC not waste energy on oxygenation, unlike RuBisCO?** Answer: PEPC uses bicarbonate and has no oxygenase reaction, so O₂ is not a competing substrate.
3. **How many extra ATP does the NADP-ME pump cost per CO₂, and what does this do to the ATP/NADPH requirement?** Answer: About 2 extra ATP per CO₂ (5 ATP total per CO₂), which raises the required ATP/NADPH ratio from 1.5 to 2.5.
4. **Why is a diffusion barrier around the bundle sheath important?** Answer: It limits CO₂ leakage, so the concentrated CO₂ stays near RuBisCO. High leakiness wastes ATP spent on the pump.
5. **Why does a C₄ plant tolerate partly closed stomata better than a C₃ plant?** Answer: PEPC can capture carbon efficiently at low internal CO₂, and the pump maintains a high CO₂ concentration at RuBisCO, so photosynthesis stays high while water loss is reduced.
6. **How does CAM differ from C₄ in how it separates carbon capture from the Calvin–Benson cycle?** Answer: CAM separates them in time (night capture, day fixation) within one cell, while C₄ separates them in space between two cell types.

If any answer was unclear, revisit the corresponding prerequisite: RuBisCO oxygenase activity for questions 1 and 2, the Calvin–Benson cycle energy cost for question 3, leaf anatomy and gas exchange for questions 4 and 5, and the carboxylation/decarboxylation concepts for question 6.

**Conclusion**

C₄ photosynthesis adds a CO₂ pump to the Calvin–Benson cycle. PEP carboxylase in mesophyll cells captures bicarbonate as oxaloacetate, a 4-carbon acid carries the carbon to gas-tight bundle sheath cells, and decarboxylation there raises CO₂ around RuBisCO so oxygenation is strongly suppressed. The pump costs about 2 extra ATP per CO₂, so C₄ plants outperform C₃ plants mainly in warm, bright, or water-limited conditions, where photorespiration would otherwise be large. Three biochemical subtypes (NADP-ME, NAD-ME, PEPCK) implement the shuttle differently, the pathway evolved independently many times, and engineering it into C₃ crops remains a major, unfinished goal.

**Related Topics**

- CAM photosynthesis and temporal separation of fixation
- C₂ photosynthesis and the glycine shuttle
- Kranz anatomy development and vein patterning
- PEP carboxylase structure and regulation
- Bundle sheath leakiness and carbon isotope discrimination
- C₃–C₄ intermediate species and the evolution of complex traits
- C₄ Rice Project and photosynthetic engineering
- Metabolite transporters of the mesophyll–bundle sheath interface
- Paleoecology and the expansion of C₄ grasslands