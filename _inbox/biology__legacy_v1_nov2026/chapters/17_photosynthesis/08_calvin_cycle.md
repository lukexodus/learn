## Calvin Cycle

### Learning Roadmap and Prerequisites

The Calvin cycle (also called the Calvin–Benson–Bassham cycle, or CBB cycle) is the set of enzyme-catalyzed reactions that converts inorganic carbon dioxide into sugar phosphates in the chloroplast stroma. It depends on the ideas below, which are refreshed before they are used.

| Prerequisite | Concise refresher | Why it is needed first |
| --- | --- | --- |
| Chloroplast anatomy | A chloroplast has a fluid **stroma** surrounding stacked membrane sacs called **thylakoids**. The stroma holds the soluble enzymes of carbon fixation. | The cycle runs in the stroma, next to the source of its energy inputs. |
| ATP and NADPH | ATP is the cell's energy currency. NADPH is a carrier of high-energy electrons (reducing power). Both are produced by the light dependent reactions. | These are the two energy inputs that drive every reduction and phosphorylation step. |
| Enzymes and catalysis | Enzymes speed up specific reactions by lowering activation energy. Their activity can be regulated by pH, ions, and redox state. | Each step is catalyzed, and regulation of key enzymes controls the whole cycle. |
| Redox reactions | Reduction is gain of electrons (often gain of hydrogen), oxidation is loss. | Converting CO₂ to a carbohydrate is a reduction. |
| Carbon skeleton notation | Sugars are named by carbon count: 3C (triose), 5C (pentose), 6C (hexose). Phosphate groups are shown as P. | The cycle is bookkeeping of carbon atoms moving between these sizes. |
| Free energy | A reaction with negative $\Delta G$ proceeds spontaneously. Coupling to ATP hydrolysis makes unfavorable steps possible. | Reduction and phosphorylation steps are driven by ATP and NADPH. |

We need these first because the Calvin cycle is not a standalone pathway. It is the consumer of the ATP and NADPH made by the light dependent reactions, and its enzymes are regulated by the light-driven state of the stroma.

### Concrete Starting Point: A Factory Assembly Line

| Factory analogy | Biological counterpart |
| --- | --- |
| Raw material delivered to the line | CO₂ entering the stroma |
| A worker who grabs the raw material and attaches it to a starter part | RuBisCO attaching CO₂ to ribulose-1,5-bisphosphate |
| Power supply and workers' effort for upgrading parts | ATP and NADPH |
| Finished product leaving the factory | Triose phosphate exported to make sugars |
| Starter parts that must be rebuilt so the line keeps running | Regeneration of ribulose-1,5-bisphosphate |

**Principle extracted:** The cycle takes CO₂ onto a 5-carbon acceptor, upgrades the product using ATP and NADPH, removes some product as sugar, and uses the rest to rebuild the acceptor. Because the acceptor is rebuilt, the process is a cycle rather than a one-way chain.

### Definition and Overview

**Location:** chloroplast stroma (in cyanobacteria, the cytoplasm and carboxysomes; in eukaryotic algae, the stroma, often concentrated in the pyrenoid).

**Net equation (per CO₂ fixed):**

$$CO_2 + 3\,ATP + 2\,NADPH + 2\,H^+ + H_2O \longrightarrow \tfrac{1}{6}\,C_6H_{12}O_6\text{-equivalent} + 3\,ADP + 2\,NADP^+ + 3\,P_i$$

A common way to state the net for **three turns** (three CO₂) producing one net triose phosphate (glyceraldehyde 3-phosphate, G3P):

$$3\,CO_2 + 9\,ATP + 6\,NADPH + 6\,H^+ + 5\,H_2O \longrightarrow G3P + 9\,ADP + 8\,P_i + 6\,NADP^+$$

(The exact water and proton bookkeeping depends on how each reaction is written. The ATP and NADPH counts are the standard values.)

| Inputs (per 3 CO₂) | Outputs (per 3 CO₂) |
| --- | --- |
| 3 CO₂ | 1 net G3P |
| 9 ATP | 9 ADP |
| 6 NADPH | 6 NADP⁺ |
| 3 RuBP (recycled) | 3 RuBP (regenerated) |

The cycle has three phases:

| Phase | Name | Main enzymes |
| --- | --- | --- |
| 1 | Carboxylation | RuBisCO |
| 2 | Reduction | Phosphoglycerate kinase (PGK), glyceraldehyde-3-phosphate dehydrogenase (GAPDH) |
| 3 | Regeneration of RuBP | Triose phosphate isomerase (TPI), aldolase, fructose-1,6-bisphosphatase (FBPase), transketolase, sedoheptulose-1,7-bisphosphatase (SBPase), ribose-5-phosphate isomerase, ribulose-5-phosphate epimerase, phosphoribulokinase (PRK) |

```mermaid
flowchart TD
    CO2["CO2"] --> RUBISCO["Phase 1: Carboxylation (RuBisCO)"]
    RUBP["RuBP (5C)"] --> RUBISCO
    RUBISCO --> PGA["2 x 3-PGA (3C)"]
    PGA --> RED["Phase 2: Reduction (PGK + GAPDH)"]
    ATP1["ATP"] --> RED
    NADPH1["NADPH"] --> RED
    RED --> G3P["G3P (3C)"]
    G3P --> EXPORT["Net G3P exported for sugar synthesis"]
    G3P --> REGEN["Phase 3: Regeneration"]
    ATP2["ATP (PRK step)"] --> REGEN
    REGEN --> RUBP
```

**Key Points**

- Only one of every six G3P produced from three turns is net output. The other five are recycled to make three RuBP.
- The reduction phase uses both ATP and NADPH. The regeneration phase uses only ATP.
- The cycle does not use light directly, but it depends on light-driven products and is regulated by light.

### Historical Background

| Experiment | Finding |
| --- | --- |
| Calvin, Benson, Bassham (1940s–1950s) | Used radioactive ¹⁴CO₂ with the green alga *Chlorella*, stopped reactions at short time intervals, and identified labeled compounds by paper chromatography and autoradiography |
| Early time points | 3-phosphoglycerate (3-PGA) was the first stable labeled product (within seconds), identifying it as the first stable product of fixation |
| "Lollipop" apparatus | A thin, flat, illuminated vessel allowed algae to be dropped quickly into hot alcohol to kill them at defined times |
| Light-to-dark and CO₂ switching experiments | Switching off light caused RuBP to fall and 3-PGA to rise; lowering CO₂ caused RuBP to rise and 3-PGA to fall, supporting RuBP as the acceptor |

Melvin Calvin received the 1961 Nobel Prize in Chemistry for this work.

### Phase 1: Carboxylation

#### RuBisCO

**Ribulose-1,5-bisphosphate carboxylase/oxygenase (RuBisCO)** catalyzes the addition of CO₂ to the 5-carbon sugar ribulose-1,5-bisphosphate (RuBP). The product is an unstable 6-carbon intermediate that splits into two molecules of 3-phosphoglycerate (3-PGA).

$$RuBP + CO_2 + H_2O \longrightarrow 2\,\text{3-PGA} + 2H^+$$

| Property | Description |
| --- | --- |
| Structure (plants and green algae, Form I) | Hexadecamer: 8 large subunits (rbcL, encoded in the chloroplast genome) and 8 small subunits (RbcS, encoded in the nuclear genome) |
| Active sites | Located on the large subunits (at large-subunit dimer interfaces) |
| Metal cofactor | Mg²⁺ |
| Activation | Requires carbamylation of a specific lysine residue by a **non-substrate CO₂** (distinct from the CO₂ that is fixed), followed by Mg²⁺ binding |
| Abundance | Often described as the most abundant enzyme on Earth |
| Catalytic rate | Slow: on the order of 3–10 CO₂ per second per active site (varies by species), which is why large amounts are present |

#### Reaction mechanism (steps)

1. **Enolization:** RuBP is converted to an enediol(ate) at the active site.
2. **Carboxylation:** CO₂ attacks the enediol, forming a 6-carbon intermediate (2-carboxy-3-keto-arabinitol-1,5-bisphosphate).
3. **Hydration:** Water adds to the intermediate.
4. **C–C cleavage:** The 6-carbon compound splits into two 3-PGA molecules.

#### RuBisCO activase

RuBisCO can become inhibited when sugar phosphates bind tightly to its active site. **RuBisCO activase**, an AAA+ ATPase, uses ATP hydrolysis to release these inhibitors, restoring activity. Activase is itself sensitive to the ADP/ATP ratio and to redox state through thioredoxin in some species, linking RuBisCO activity to light.

#### Oxygenase activity and photorespiration

RuBisCO also reacts with O₂ instead of CO₂, producing one 3-PGA and one 2-phosphoglycolate. The latter is processed by photorespiration, which consumes energy and releases previously fixed carbon.

| Factor | Effect on oxygenation relative to carboxylation |
| --- | --- |
| Higher temperature | Increases oxygenation fraction (lower CO₂ and O₂ solubility ratio, and shifts in kinetics) |
| Lower CO₂ concentration at the active site | Increases oxygenation fraction |
| Higher O₂ | Increases oxygenation fraction |

The **specificity factor** $S_{c/o}$ describes the relative preference for CO₂ over O₂:

$$\frac{v_c}{v_o} = S_{c/o}\,\frac{[CO_2]}{[O_2]}$$

Here $v_c$ and $v_o$ are the carboxylation and oxygenation rates. Typical values of $S_{c/o}$ for land plants are in the range of roughly 80–100 (mol/mol), with some algae and bacteria differing.

**Worked Example 1: Estimating the oxygenation fraction**

Assume $S_{c/o} = 90$, a chloroplast CO₂ concentration of 8 µM (dissolved), and an O₂ concentration of 250 µM (dissolved). These values are illustrative.

$$\frac{v_c}{v_o} = 90 \times \frac{8}{250} = 2.88$$

Then the fraction of RuBP reactions that are oxygenations is

$$\frac{v_o}{v_c + v_o} = \frac{1}{2.88 + 1} \approx 0.26$$

**Interpretation:** About a quarter of RuBP turnover would go to oxygenation under these illustrative conditions. Real values depend on temperature, species, and CO₂ supply. This is why carbon-concentrating mechanisms (C₄, CAM, carboxysomes, pyrenoids) exist.

### Phase 2: Reduction

The 3-PGA formed in carboxylation is converted to G3P in two steps.

| Step | Enzyme | Reaction | Cofactor used |
| --- | --- | --- | --- |
| 1 | Phosphoglycerate kinase (PGK) | 3-PGA + ATP → 1,3-bisphosphoglycerate + ADP | 1 ATP per 3-PGA |
| 2 | Glyceraldehyde-3-phosphate dehydrogenase (GAPDH, NADP-dependent chloroplast form) | 1,3-bisphosphoglycerate + NADPH + H⁺ → G3P + NADP⁺ + P$_i$ | 1 NADPH per 1,3-BPG |

$$\text{3-PGA} + ATP + NADPH + H^+ \longrightarrow G3P + ADP + NADP^+ + P_i$$

Because each CO₂ yields two 3-PGA, each CO₂ fixed requires **2 ATP and 2 NADPH** in the reduction phase.

The chloroplast GAPDH uses NADPH. The cytosolic enzyme of glycolysis uses NAD⁺, so the two are separate isoenzymes.

**Key Points**

- This phase is the actual reduction of carbon: the carbon oxidation state drops from a carboxylic acid (3-PGA) to an aldehyde (G3P).
- The phosphorylation step makes the otherwise unfavorable reduction possible.

### Phase 3: Regeneration of RuBP

For every three CO₂ fixed, six G3P molecules are formed (18 carbons in total). One G3P (3 carbons) is net output. The other five G3P (15 carbons) are rearranged into three RuBP (15 carbons).

#### Reactions

| Step | Enzyme | Reaction (carbon counts) |
| --- | --- | --- |
| 1 | Triose phosphate isomerase (TPI) | G3P (3C) ⇌ dihydroxyacetone phosphate (DHAP, 3C) |
| 2 | Aldolase | G3P (3C) + DHAP (3C) → fructose-1,6-bisphosphate (6C) |
| 3 | Fructose-1,6-bisphosphatase (FBPase) | Fructose-1,6-bisphosphate → fructose-6-phosphate (6C) + P$_i$ |
| 4 | Transketolase | Fructose-6-phosphate (6C) + G3P (3C) → erythrose-4-phosphate (4C) + xylulose-5-phosphate (5C) |
| 5 | Aldolase | Erythrose-4-phosphate (4C) + DHAP (3C) → sedoheptulose-1,7-bisphosphate (7C) |
| 6 | Sedoheptulose-1,7-bisphosphatase (SBPase) | Sedoheptulose-1,7-bisphosphate → sedoheptulose-7-phosphate (7C) + P$_i$ |
| 7 | Transketolase | Sedoheptulose-7-phosphate (7C) + G3P (3C) → ribose-5-phosphate (5C) + xylulose-5-phosphate (5C) |
| 8 | Ribose-5-phosphate isomerase | Ribose-5-phosphate → ribulose-5-phosphate (5C) |
| 9 | Ribulose-5-phosphate epimerase | Xylulose-5-phosphate → ribulose-5-phosphate (5C) |
| 10 | Phosphoribulokinase (PRK) | Ribulose-5-phosphate + ATP → RuBP + ADP |

**Irreversible steps:** The FBPase, SBPase, and PRK steps are strongly exergonic and effectively irreversible under physiological conditions. They are important points of regulation.

#### Carbon bookkeeping for three turns

Starting from 6 G3P (18 C) with one G3P removed as net product:

```mermaid
flowchart TD
    A["5 G3P (15C total)"] --> B["2 G3P become 2 DHAP (isomerase)"]
    A --> C["3 G3P stay as G3P"]
    C --> D["G3P + DHAP gives FBP (6C) (aldolase)"]
    B --> D
    D --> E["F6P (6C) (FBPase)"]
    E --> F["F6P + G3P gives E4P (4C) + Xu5P (5C) (transketolase)"]
    F --> G["E4P + DHAP gives SBP (7C) (aldolase)"]
    G --> H["S7P (7C) (SBPase)"]
    H --> I["S7P + G3P gives R5P (5C) + Xu5P (5C) (transketolase)"]
    I --> J["Pentose phosphates isomerized to 3 Ru5P"]
    J --> K["3 RuBP (PRK, 3 ATP)"]
```

The carbon count is consistent: 15 carbons enter as 5 G3P and leave as 3 RuBP (3 × 5 = 15 carbons).

**Worked Example 2: Carbon accounting**

| Quantity | Value |
| --- | --- |
| CO₂ fixed (3 turns) | 3 C |
| RuBP consumed | 3 × 5 C = 15 C |
| Total carbon entering carboxylation | 15 + 3 = 18 C |
| 3-PGA formed | 6 × 3 C = 18 C |
| G3P formed (reduction) | 6 × 3 C = 18 C |
| Net G3P exported | 1 × 3 C = 3 C |
| G3P recycled | 5 × 3 C = 15 C |
| RuBP regenerated | 3 × 5 C = 15 C |

**Check:** The 3 carbons exported equal the 3 carbons fixed as CO₂, so net carbon is conserved.

### Stoichiometry of ATP and NADPH

#### Worked Example 3: Energy cost per CO₂ and per hexose

| Phase | ATP per CO₂ | NADPH per CO₂ |
| --- | --- | --- |
| Carboxylation | 0 | 0 |
| Reduction | 2 | 2 |
| Regeneration (PRK) | 1 | 0 |
| **Total** | **3** | **2** |

For one hexose (6 CO₂), counting 18 ATP and 12 NADPH:

$$6\,CO_2 + 18\,ATP + 12\,NADPH + \ldots \longrightarrow C_6H_{12}O_6 + 18\,ADP + 12\,NADP^+ + \ldots$$

**ATP/NADPH ratio required:**

$$\frac{3}{2} = 1.5$$

#### Comparison with supply

From the light dependent reactions, linear electron flow supplies about 1.29 ATP per NADPH when the ATP synthase has 14 c subunits (c₁₄) and 12 protons are delivered to the lumen per O₂:

$$\frac{12\ H^+ / 4.67\ H^+\text{ per ATP}}{2\ NADPH} \approx 1.29$$

The cycle needs 1.5, so linear flow alone is short by about

$$1.5 - 1.29 = 0.21\ \text{ATP per NADPH}$$

This shortfall is thought to be made up by cyclic electron flow, the water–water cycle, and export of reducing equivalents (for example through the malate valve), though the relative contributions vary with conditions and are still under study.

#### Energy conversion efficiency (illustrative bookkeeping)

Assume a free energy of about 50 kJ/mol for ATP synthesis and about 220 kJ/mol for NADPH formation in the chloroplast (illustrative values; estimates vary), and about 480 kJ/mol for the free energy change of reducing CO₂ to the level of carbohydrate (per CO₂, roughly 480 kJ/mol).

$$\text{Energy input per CO}_2 \approx 3(50) + 2(220) = 590\ \text{kJ}$$



$$\frac{480}{590} \approx 0.81$$

[Inference] This indicates that the cycle itself is thermodynamically efficient in its use of ATP and NADPH, but the figure is based on assumed free energies. It excludes the energy lost in the light dependent reactions and in photorespiration, so it does not represent whole-leaf efficiency, which is far lower.

### Fate of Triose Phosphate: Starch, Sucrose, and Export

The net G3P is converted to products in two locations.

| Location | Product | Key points |
| --- | --- | --- |
| Stroma | **Starch** | Triose phosphate is converted to fructose-6-phosphate, then glucose-6-phosphate and glucose-1-phosphate; ADP-glucose pyrophosphorylase (AGPase) is the key regulated step; starch is stored as granules |
| Cytosol | **Sucrose** | Triose phosphate is exported through the **triose phosphate/phosphate translocator (TPT)** in exchange for inorganic phosphate; sucrose-phosphate synthase and sucrose-phosphate phosphatase form sucrose, which is transported to other tissues |

**Phosphate balance:** The TPT exchanges one triose phosphate for one P$_i$. This keeps P$_i$ available for ATP synthesis. If sucrose synthesis slows, P$_i$ is not returned to the stroma, ATP synthesis falls, and the cycle is limited ("end-product limitation").

```mermaid
flowchart LR
    CBC["Calvin cycle (stroma)"] -->|"G3P"| STARCH["Starch synthesis (stroma, AGPase)"]
    CBC -->|"Triose-P"| TPT["TPT translocator"]
    TPT -->|"Triose-P out"| CYT["Cytosol: sucrose synthesis"]
    CYT -->|"Pi returned"| TPT
    TPT -->|"Pi in"| CBC
    CYT --> SUC["Sucrose to phloem"]
```

### Regulation

The cycle must be switched on in light and off in darkness, or ATP and NADPH would be wasted in futile cycling with the oxidative pentose phosphate pathway.

| Mechanism | Trigger | Targets and effect |
| --- | --- | --- |
| **Ferredoxin–thioredoxin system** | Light: reduced ferredoxin → ferredoxin–thioredoxin reductase (FTR) → thioredoxin f and m | Reduces regulatory disulfides, activating FBPase, SBPase, PRK, GAPDH (via CP12 release), and ATP synthase |
| **Stromal pH rise** | Proton pumping into the lumen raises stromal pH from about 7 to about 8 | Increases activity of RuBisCO, FBPase, and others that have alkaline optima |
| **Mg²⁺ increase** | Mg²⁺ moves from lumen to stroma as protons enter the lumen | Activates RuBisCO and FBPase |
| **RuBisCO activase** | Light, ATP/ADP ratio, redox state | Maintains RuBisCO in an active state |
| **CP12 and GAPDH/PRK complex** | Darkness (oxidized state) | CP12 binds GAPDH and PRK, forming an inactive complex; reduction in light dissolves it |
| **Metabolite feedback** | Levels of 3-PGA, P$_i$, and triose phosphate | 3-PGA/P$_i$ ratio regulates AGPase; P$_i$ levels regulate ATP synthesis |

**Key Points**

- The cycle is light-regulated even though no step uses a photon.
- Several enzymes are controlled by more than one mechanism at the same time.

### Experimental Methods

| Method | Principle |
| --- | --- |
| ¹⁴CO₂ pulse-chase labeling | Label appears in intermediates in time order; 3-PGA first, then sugar phosphates |
| Light–dark and CO₂ steps | Switching light or CO₂ changes the RuBP/3-PGA ratio in a way predicted by the cycle |
| Infrared gas analysis (IRGA) | Measures net CO₂ uptake by a leaf; used to construct A–$C_i$ (assimilation versus intercellular CO₂) response curves |
| Isotope discrimination (¹³C/¹²C) | RuBisCO discriminates against ¹³CO₂; differences distinguish C₃ and C₄ plants |
| Enzyme assays and activity ratios | Initial versus total activity of RuBisCO and light-regulated enzymes |
| Metabolomics and flux analysis | Quantify pool sizes and flux through the cycle |

#### The A–$C_i$ curve (qualitative description)

At low $C_i$, net assimilation is limited by RuBisCO activity (carboxylation capacity, $V_{cmax}$). At higher $C_i$, it becomes limited by the rate of RuBP regeneration, which depends on electron transport (capacity $J_{max}$). At very high $C_i$, triose phosphate utilization may limit the rate. The Farquhar–von Caemmerer–Berry model uses these three limitations to interpret measured curves.

**Output (illustrative values constructed for teaching, not experimental data):**

| Condition | Net assimilation ($\mu$mol CO₂ m⁻² s⁻¹) | Interpretation |
| --- | --- | --- |
| Low $C_i$ (100 µmol/mol) | 8 | Limited by RuBisCO carboxylation |
| Moderate $C_i$ (250 µmol/mol) | 18 | Near the transition between limitations |
| High $C_i$ (600 µmol/mol) | 28 | Limited by RuBP regeneration |
| Very high $C_i$ (1200 µmol/mol) | 29 | Possibly limited by triose phosphate use |

### Variants and Carbon-Concentrating Mechanisms

All plants and algae that fix CO₂ use the Calvin cycle for net carbon assimilation. Some add mechanisms to raise CO₂ near RuBisCO.

| Type | Strategy | Key features |
| --- | --- | --- |
| **C₃** | CO₂ fixed directly by RuBisCO | Most plants; first product is 3-PGA; oxygenation rises at high temperature |
| **C₄** | Spatial separation of initial fixation and Calvin cycle | PEP carboxylase fixes HCO₃⁻ into oxaloacetate in mesophyll cells, producing 4-carbon acids that move to bundle sheath cells and release CO₂ at RuBisCO; costs extra ATP (about 2 ATP per CO₂ for the shuttle in addition to Calvin cycle costs) |
| **CAM** | Temporal separation | Stomata open at night, CO₂ stored as malate in vacuoles, released in the day behind closed stomata |
| **Cyanobacteria** | Carboxysomes | Protein shell compartments containing RuBisCO and carbonic anhydrase, with active bicarbonate transport |
| **Eukaryotic algae** | Pyrenoids | RuBisCO-rich regions of the chloroplast with a carbon-concentrating mechanism |

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "The Calvin cycle is the dark reactions and runs in the dark." | It does not use photons directly, but it needs light-derived ATP and NADPH, and its enzymes are activated by light. It largely stops in prolonged darkness. |
| "The Calvin cycle produces glucose directly." | The immediate product is G3P. Glucose, sucrose, and starch are made from triose phosphate afterward. |
| "The CO₂ for RuBisCO activation is the same as the CO₂ it fixes." | Activation involves a separate CO₂ that carbamylates a lysine. |
| "RuBisCO only fixes CO₂." | It also reacts with O₂, causing photorespiration. |
| "One turn of the cycle makes one G3P." | One turn fixes one CO₂. Three turns are needed to make one net G3P. |
| "Regeneration uses NADPH." | Regeneration uses only ATP (at the PRK step). Reduction uses both. |
| "The cycle occurs in the thylakoid membrane." | It occurs in the stroma. |
| "The cycle is the same as the citric acid cycle run backwards." | They are different pathways with different enzymes. The reverse (reductive) citric acid cycle is a separate carbon-fixation route in some bacteria. |

### Comprehension Checkpoints

Try answering before reading the answers.

1. **How many turns of the cycle are needed to make one net G3P, and why?** Answer: Three. Each turn fixes one carbon, and G3P has three carbons.
2. **How many ATP and NADPH are used per CO₂ fixed?** Answer: 3 ATP and 2 NADPH.
3. **Which phase uses both ATP and NADPH, and which uses only ATP?** Answer: Reduction uses both. Regeneration uses only ATP (at phosphoribulokinase).
4. **What would happen to RuBP and 3-PGA levels if light were suddenly switched off?** Answer: ATP and NADPH supply falls, so 3-PGA is not reduced and accumulates, while RuBP regeneration slows and RuBP declines.
5. **Why is the ATP/NADPH requirement of 1.5 a problem for linear electron flow alone?** Answer: Linear flow supplies about 1.29 ATP per NADPH (with a c₁₄ ATP synthase), which is less than 1.5, so extra ATP must come from other routes such as cyclic electron flow.

If any answer was unclear, revisit the corresponding prerequisite: carbon skeleton counts for question 1, the stoichiometry table for questions 2 and 3, the roles of ATP and NADPH for question 4, and the light dependent reaction energetics for question 5.

**Conclusion**

The Calvin cycle fixes atmospheric CO₂ into triose phosphate in three phases: carboxylation by RuBisCO, reduction using ATP and NADPH, and regeneration of RuBP using ATP. Fixing three CO₂ consumes 9 ATP and 6 NADPH and yields one net G3P, with five G3P recycled to rebuild three RuBP. The cycle is tightly controlled by light through the ferredoxin–thioredoxin system, stromal pH, and Mg²⁺, and its efficiency is limited by RuBisCO's oxygenase activity, which carbon-concentrating mechanisms help to reduce. The product is exported or stored as sucrose and starch, linking light capture to the carbon economy of the whole organism.

**Related Topics**

- RuBisCO structure, kinetics, and engineering
- Photorespiration and the C₂ glycolate cycle
- C₄ and CAM photosynthesis
- Carbon-concentrating mechanisms in cyanobacteria and algae (carboxysomes, pyrenoids)
- Starch and sucrose biosynthesis and partitioning
- Ferredoxin–thioredoxin redox regulation
- Photosynthetic gas exchange and the Farquhar–von Caemmerer–Berry model
- Oxidative pentose phosphate pathway and its coordination with the Calvin cycle
- Synthetic carbon-fixation pathways (for example the CETCH cycle)