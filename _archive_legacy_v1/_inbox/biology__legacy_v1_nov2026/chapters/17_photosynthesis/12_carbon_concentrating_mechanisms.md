## Carbon Concentrating Mechanisms


### Learning Roadmap and Prerequisites

A carbon concentrating mechanism (CCM) is any system that raises the CO₂ concentration around RuBisCO above the level that simple diffusion from the environment would supply. The ideas below are refreshed first because each one explains a component or a motivation of the mechanisms that follow.

| Prerequisite | Concise refresher | Why it is needed first |
| --- | --- | --- |
| RuBisCO carboxylase and oxygenase activities | RuBisCO (ribulose-1,5-bisphosphate carboxylase/oxygenase) attaches CO₂ to ribulose-1,5-bisphosphate (RuBP) to give two 3-phosphoglycerate (3-PGA). It also reacts with O₂, giving one 3-PGA and one 2-phosphoglycolate, which must be salvaged by photorespiration. | CCMs exist to shift this competition toward CO₂. |
| Specificity factor and CO₂/O₂ ratio | The ratio of carboxylation to oxygenation is $v_c/v_o = S_{c/o}\,[CO_2]/[O_2]$. Raising $[CO_2]$ at the active site lowers the oxygenation fraction. | This equation is the quantitative motivation for every CCM. |
| Michaelis constant | $K_m$ is the substrate concentration giving half-maximal velocity. A high $K_m$ for CO₂ means the enzyme is poorly saturated at low CO₂. | Many algal and cyanobacterial RuBisCOs have high $K_c$ values and need a CCM to approach saturation. |
| Carbonate chemistry | Dissolved inorganic carbon (DIC) exists as $CO_2 \rightleftharpoons H_2CO_3 \rightleftharpoons HCO_3^- \rightleftharpoons CO_3^{2-}$. At about pH 8, bicarbonate dominates and CO₂ is a small fraction. The pK$_a$ of $CO_2/HCO_3^-$ is near 6.3 at 25 °C. | CCMs exploit the fact that HCO₃⁻ can be accumulated and then converted to CO₂ on demand. |
| Carbonic anhydrase (CA) | An enzyme that catalyzes $CO_2 + H_2O \rightleftharpoons HCO_3^- + H^+$ very rapidly. Without it, the uncatalyzed interconversion is slow on the time scale of metabolism. | CA placement determines where CO₂ is released or trapped. |
| Membrane transport | Charged species such as HCO₃⁻ cross membranes poorly without transporters, whereas uncharged CO₂ diffuses through lipid bilayers readily. | The difference in membrane permeability allows a pump to trap HCO₃⁻ inside a compartment. |
| Stomata and diffusion | CO₂ in land plants reaches chloroplasts through stomata, intercellular air spaces, cell walls, and membranes. In water, CO₂ diffuses about 10,000 times more slowly than in air. | Both low diffusion in water and stomatal closure under drought limit CO₂ supply. |
| C₄ and CAM pathways | C₄ photosynthesis separates PEP carboxylase capture from RuBisCO fixation in space; CAM separates them in time. Both use 4-carbon acids as a CO₂ carrier. | These are biochemical CCMs; this topic places them beside biophysical CCMs. |

We need these first because CCMs are not a single mechanism. They are a convergent set of solutions to one physical problem: RuBisCO is slow and unselective, and the CO₂ it needs is scarce at its active site.

### Concrete Starting Point: A Crowded Room and a Slow Worker

| Analogy | Biological counterpart |
| --- | --- |
| A slow worker who can grab two similar items, one correct and one wrong | RuBisCO, which can bind CO₂ or O₂ |
| The worker does better when the room is crowded with correct items | Higher CO₂ at the active site reduces oxygenation |
| A pump that stocks the room from outside | Transporters and biochemical shuttles that accumulate inorganic carbon |
| A sealed room that keeps items from leaking out | Carboxysome shell, pyrenoid matrix, bundle sheath wall, or closed stomata |
| A switch that releases items only inside the room | Carbonic anhydrase or decarboxylase placed only where RuBisCO is |
| An energy bill to run the pump | ATP or other energy cost of every CCM |

**Principle extracted:** Every CCM has three parts: (1) an energy-driven **accumulation** of inorganic carbon, (2) a **release** step that converts the stored form to CO₂ near RuBisCO, and (3) a **containment** feature that limits leakage of the CO₂ back out. The differences among CCMs are mostly differences in how these three parts are built.

### Definition and Rationale

A **carbon concentrating mechanism** is a biochemical or biophysical system that raises the CO₂ concentration at the active site of RuBisCO, thereby increasing the carboxylation rate and suppressing oxygenation.

#### Why CCMs evolved

| Pressure | Explanation |
| --- | --- |
| Falling atmospheric CO₂ and rising O₂ over geological time | Commonly cited as the setting that made RuBisCO's oxygenation reaction costly [Unverified: the timing of CCM origins differs among lineages and studies] |
| Slow CO₂ diffusion in water | Aquatic organisms face low CO₂ supply, especially at alkaline pH where HCO₃⁻ dominates |
| Stomatal closure | Land plants under heat or drought lower internal CO₂ in exchange for saving water |
| Slow, low-affinity RuBisCO | Enzymes with a high $K_c$ are poorly saturated at ambient CO₂ |

#### Quantitative motivation

**Worked Example 1: Oxygenation fraction with and without a CCM**

Assume $S_{c/o} = 90$ and a dissolved O₂ concentration of 250 µM (illustrative values).

Without a CCM, assume dissolved CO₂ at the active site is 8 µM:

$$\frac{v_c}{v_o} = 90 \times \frac{8}{250} = 2.88 \qquad f_o = \frac{1}{2.88 + 1} \approx 0.26$$

With a CCM raising CO₂ to 80 µM (a tenfold increase, illustrative):

$$\frac{v_c}{v_o} = 90 \times \frac{80}{250} = 28.8 \qquad f_o = \frac{1}{28.8 + 1} \approx 0.034$$

**Interpretation:** A tenfold rise in CO₂ cuts the oxygenation fraction from about 26% to about 3% under these assumptions. This is the basic payoff of any CCM.

#### Classification

| Category | Mechanism | Examples |
| --- | --- | --- |
| **Biochemical CCMs** | Organic acid carriers move carbon (via PEP carboxylation) and release CO₂ by decarboxylation | C₄ photosynthesis, CAM, single-cell C₄ |
| **Biophysical CCMs** | Active uptake of CO₂ or HCO₃⁻ and enclosure of RuBisCO in a specialized compartment with carbonic anhydrase | Cyanobacterial carboxysomes, algal pyrenoids, hornwort pyrenoids |
| **Photorespiratory CO₂ pumps** | Glycine decarboxylase restricted to bundle sheath cells, releasing photorespiratory CO₂ there | C₂ photosynthesis |
| **Chemical or mixed CCMs** | Accumulation of inorganic carbon by pH-driven or transporter-driven trapping combined with extracellular carbonic anhydrase | Some aquatic plants and macroalgae (bicarbonate use) |

```mermaid
flowchart TD
    CCM["Carbon concentrating mechanisms"] --> BIOCHEM["Biochemical CCMs"]
    CCM --> BIOPHYS["Biophysical CCMs"]
    CCM --> PHOTORESP["Photorespiratory CO2 pump"]
    BIOCHEM --> C4["C4: spatial separation"]
    BIOCHEM --> CAM["CAM: temporal separation"]
    BIOCHEM --> SC4["Single-cell C4"]
    BIOPHYS --> CBX["Cyanobacterial carboxysome"]
    BIOPHYS --> PYR["Algal and hornwort pyrenoid"]
    BIOPHYS --> AQ["Aquatic bicarbonate use"]
    PHOTORESP --> C2["C2 photosynthesis: glycine shuttle"]
```

**Key Points**

- All CCMs share three functional modules: accumulation, release, and containment.
- CCMs have evolved independently many times, which is evidence of how strong the underlying selective pressure is.
- Every CCM costs energy, so a CCM is favored only when the savings from reduced oxygenation exceed the running cost.

### The Common Design Logic

| Module | Function | Biochemical CCM (C₄) | Cyanobacterial CCM | Algal pyrenoid CCM |
| --- | --- | --- | --- | --- |
| **Accumulation** | Energy-dependent build-up of inorganic carbon | PEPC fixes HCO₃⁻ into OAA; 4C acids accumulate | Bicarbonate transporters and CO₂-uptake complexes raise cytosolic HCO₃⁻ | Bicarbonate transporters raise HCO₃⁻ in the chloroplast stroma |
| **Release** | Conversion to CO₂ at RuBisCO | Decarboxylases in the bundle sheath | Carboxysomal carbonic anhydrase converts HCO₃⁻ to CO₂ | Carbonic anhydrase in the thylakoid lumen or pyrenoid tubules |
| **Containment** | Limiting CO₂ escape | Suberized bundle sheath wall | Protein shell of the carboxysome | Starch sheath and the pyrenoid matrix; thylakoid tubules |
| **Cost** | ATP | About 2 ATP per CO₂ for the pump (varies by subtype) | ATP or photosynthetic electron flow, depending on the transporter | ATP or electron flow, depending on the transporter |

### Biophysical CCM I: Cyanobacteria

#### Overview

Cyanobacteria have one of the best-characterized CCMs. It lets them operate in water where CO₂ is scarce and RuBisCO has a relatively high $K_c$. Their RuBisCO is Form I (L₈S₈), packaged inside protein compartments called **carboxysomes**.

#### Components

| Component | Function |
| --- | --- |
| **Inorganic carbon uptake systems** | Actively move CO₂ or HCO₃⁻ into the cell |
| **Cytosolic HCO₃⁻ pool** | Accumulates to concentrations reported to be many times higher than in the external medium (often tens of millimolar, depending on species and conditions) |
| **Carboxysome** | Icosahedral protein shell enclosing RuBisCO and carbonic anhydrase |
| **Carboxysomal carbonic anhydrase** | Converts the incoming HCO₃⁻ to CO₂ inside the shell, next to RuBisCO |
| **Shell proteins** | Form a selectively permeable barrier that admits HCO₃⁻ and RuBP but retards CO₂ efflux |
| **CO₂-scavenging NDH-1 complexes** | Convert leaked CO₂ back into HCO₃⁻ in the cytosol |

#### Inorganic carbon uptake systems

| Transporter | Substrate | Notes |
| --- | --- | --- |
| **BCT1** (ATP-binding cassette type) | HCO₃⁻ | High-affinity, inducible under low inorganic carbon |
| **SbtA** | HCO₃⁻ (Na⁺-dependent) | High-affinity, inducible |
| **BicA** | HCO₃⁻ (Na⁺-dependent) | Lower affinity, higher flux, often constitutive |
| **SLC4-family-like transporters** | HCO₃⁻ | Related to bicarbonate transporters in animals |
| **NDH-1₃ (CupA/ChpY)** | CO₂ (converted to HCO₃⁻) | High-affinity CO₂ uptake, inducible |
| **NDH-1₄ (CupB/ChpX)** | CO₂ (converted to HCO₃⁻) | Lower-affinity CO₂ uptake, constitutive |

The NDH-1 CO₂ uptake complexes do not simply transport CO₂. They couple electron flow to a vectorial hydration of CO₂ to HCO₃⁻, so that the uncharged gas is trapped as the charged ion that cannot leave through the membrane. The exact molecular mechanism of this coupling is still under study.

#### Carboxysome types

| Type | Associated RuBisCO | Occurrence | Key shell and organizing proteins |
| --- | --- | --- | --- |
| **α-carboxysome** | Form IA | Marine *Prochlorococcus*, *Synechococcus* (α-cyanobacteria), and many chemoautotrophic proteobacteria | CsoS1 shell proteins, CsoS2 (intrinsically disordered scaffold), CsoSCA (carbonic anhydrase) |
| **β-carboxysome** | Form IB | Freshwater and many other cyanobacteria | CcmK shell proteins, CcmM (scaffold, with a γ-carbonic anhydrase-like domain), CcmN, CcaA (β-carbonic anhydrase), CcmL, CcmO |

#### Mechanism step by step

1. External CO₂ or HCO₃⁻ is taken up by one of the uptake systems.
2. NDH-1 complexes and bicarbonate transporters raise the cytosolic HCO₃⁻ concentration far above equilibrium.
3. HCO₃⁻ diffuses through pores in the carboxysome shell.
4. Inside, carbonic anhydrase dehydrates HCO₃⁻ to CO₂ near RuBisCO.
5. The shell restricts CO₂ efflux, so the CO₂ concentration inside the carboxysome rises.
6. RuBisCO fixes CO₂, and any CO₂ that leaks into the cytosol is hydrated again by NDH-1 and carbonic anhydrase-assisted routes.

```mermaid
flowchart LR
    EXT["External CO2 / HCO3-"] --> UPT["Uptake: BCT1, SbtA, BicA, NDH-1"]
    UPT --> CYT["Cytosol: high HCO3- pool"]
    CYT -->|"shell pores"| CBX["Carboxysome interior"]
    CBX --> CA["Carbonic anhydrase: HCO3- to CO2"]
    CA --> RUB["RuBisCO fixes CO2"]
    CA -.->|"limited leakage"| LEAK["CO2 escapes"]
    LEAK --> NDH["NDH-1 recaptures as HCO3-"]
    NDH --> CYT
```

**Key Points**

- Carbonic anhydrase must be **absent from the cytosol** (or very low) and **present inside the carboxysome**. If CA were in the cytosol, HCO₃⁻ would convert to CO₂ there and leak out through the membrane.
- The shell does not need to be gas-tight. It only needs to slow efflux enough that CO₂ builds up.

#### Worked Example 2: Estimating the CO₂ enrichment

If the cytosolic HCO₃⁻ concentration is 30 mM (illustrative) and external DIC at pH 8 is about 2 mM, accumulation is

$$\frac{30}{2} = 15\text{-fold}$$

relative to the external pool. In terms of the CO₂ concentration, the carboxysome interior is commonly estimated to reach values in the range of hundreds of micromolar, well above the roughly 10 µM dissolved CO₂ expected in air-equilibrated water at 25 °C [Inference: estimates of CO₂ levels inside carboxysomes are model-derived and vary among studies].

#### Worked Example 3: Why CA location matters

Consider the uncatalyzed reaction in the cytosol at pH 8, where HCO₃⁻ is about 2 orders of magnitude more abundant than CO₂ at equilibrium. If CA were present in the cytosol, the 30 mM HCO₃⁻ would be converted toward an equilibrium CO₂ concentration that is a large fraction of 30 mM × $10^{pK - pH}$ with $pK \approx 6.3$:

$$[CO_2] \approx [HCO_3^-]\times 10^{(6.3 - 8.0)} = 30\ \text{mM}\times 10^{-1.7} \approx 0.6\ \text{mM}$$

[Inference] A CO₂ concentration of this size would be far above the external level and would diffuse out of the cell across the lipid membrane. This supports the idea that excluding CA from the cytosol is essential to keep the HCO₃⁻ pool trapped. The calculation uses the simple Henderson–Hasselbalch relationship and ignores other buffers and the real intracellular pH, so it should be read as an order-of-magnitude argument only.

### Biophysical CCM II: Eukaryotic Algae and Pyrenoids

#### Overview

Many eukaryotic algae (green algae, diatoms, dinoflagellates, and others) have a CCM built around a **pyrenoid**, a dense, RuBisCO-rich, proteinaceous body inside the chloroplast. The best studied example is the green alga *Chlamydomonas reinhardtii*.

#### Pyrenoid structure in *Chlamydomonas*

| Feature | Description |
| --- | --- |
| **Matrix** | A liquid-like condensate of RuBisCO held together by the linker protein **EPYC1** (essential pyrenoid component 1), which binds RuBisCO small subunits at multiple sites |
| **Starch sheath** | Starch plates surrounding the matrix; thought to help limit CO₂ leakage, though the extent of this role is debated |
| **Thylakoid tubules** | Membrane tubules that traverse the pyrenoid, carrying a carbonic anhydrase (CAH3) in their lumen |
| **Tubule-associated proteins** | Include SAGA1, MITH1, and RBMP1/2 proteins that help assemble the tubule-matrix interface |

#### Mechanism in *Chlamydomonas*

1. Bicarbonate is taken up across the plasma membrane and chloroplast envelope by transporters (for example HLA3 and LCIA are described as involved in bicarbonate transport across the plasma membrane and chloroplast envelope respectively).
2. HCO₃⁻ accumulates in the stroma.
3. Bestrophin-like transporters (BST1–3) are thought to move HCO₃⁻ into the thylakoid lumen, particularly in the tubules.
4. The thylakoid lumen is acidified by light-driven proton pumping, so HCO₃⁻ is converted to CO₂ by lumenal carbonic anhydrase CAH3 inside the pyrenoid tubules.
5. CO₂ diffuses into the adjacent RuBisCO matrix and is fixed.
6. A starch sheath and the matrix structure slow outward diffusion.

[Inference] This model places the acidic lumen as the compartment where HCO₃⁻ is dehydrated, which links the CCM to the light reactions through the proton gradient. Several details of transporter localization and the exact role of the starch sheath are still being refined.

#### Regulation

| Feature | Description |
| --- | --- |
| **CO₂-responsive control** | The CCM is induced under low CO₂ and repressed under high CO₂ |
| **CIA5 (CCM1)** | A regulatory protein required for induction of many CCM genes |
| **LCR1** | A Myb-type factor involved in regulation of low-CO₂ genes |
| **Redistribution of RuBisCO** | RuBisCO is dispersed in the stroma at high CO₂ and condenses into the pyrenoid at low CO₂ |

#### Other algal lineages

| Group | Notes |
| --- | --- |
| Diatoms | Have pyrenoids; some species show C₄-like biochemistry in part, though the extent is debated; they also use bicarbonate transporters and carbonic anhydrases |
| Haptophytes (coccolithophores) | Use CCMs involving bicarbonate uptake and carbonic anhydrases |
| Dinoflagellates | Have a Form II RuBisCO in many species, which has low specificity and probably requires a strong CCM |
| Red algae | Some groups lack pyrenoids and use different strategies; their RuBisCO often has relatively high specificity |

### Biophysical CCM III: Hornwort Pyrenoids

Hornworts (bryophytes) are the only known land plant lineage with pyrenoids.

| Observation | Interpretation |
| --- | --- |
| Many hornwort species have pyrenoids in their chloroplasts, and some lack them | Pyrenoids have been gained and lost within the lineage |
| Hornwort pyrenoids contain RuBisCO and are associated with a CCM that raises photosynthetic affinity for CO₂ | Provides a land-plant example of a biophysical CCM |
| Lineages that lost pyrenoids appear to have done so repeatedly, and loss is often associated with environments where CO₂ is less limiting | Supports the idea that the cost of the CCM is weighed against its benefit |
| Hornwort RuBisCO small subunits contain features that appear to match those used by pyrenoid linker proteins in *Chlamydomonas* | Suggests convergent use of a similar binding principle [Inference: based on sequence comparisons; functional equivalence has not been shown in all cases] |

### Biochemical CCM I: C₄ Photosynthesis

C₄ photosynthesis is covered as a full topic elsewhere. The summary below is given for comparison.

| Feature | Description |
| --- | --- |
| Accumulation | Carbonic anhydrase converts CO₂ to HCO₃⁻ in mesophyll cells; PEP carboxylase fixes HCO₃⁻ into oxaloacetate, which is converted to malate or aspartate |
| Transport | 4-carbon acids move to bundle sheath cells through plasmodesmata |
| Release | Decarboxylation by NADP-ME, NAD-ME, or PEPCK releases CO₂ in the bundle sheath |
| Containment | Suberized bundle sheath cell walls and chloroplast positioning limit CO₂ leakage |
| Regeneration | PPDK regenerates PEP from pyruvate, costing ATP |
| Cost | About 2 ATP per CO₂ delivered in the NADP-ME type |
| Typical bundle sheath enrichment | Several-fold to roughly tenfold or more over ambient intercellular CO₂, depending on species and conditions |

**Worked Example 4: ATP cost and leakiness**

If the pump costs 2 ATP per CO₂ delivered and a fraction $\phi$ of the delivered CO₂ leaks out of the bundle sheath, then the ATP spent per net CO₂ fixed is

$$\frac{2}{1 - \phi}$$

| $\phi$ | ATP per net CO₂ fixed |
| --- | --- |
| 0.10 | 2.22 |
| 0.20 | 2.50 |
| 0.30 | 2.86 |

The same formula applies conceptually to every CCM: leakage raises the cost of each unit of carbon that is ultimately fixed.

### Biochemical CCM II: CAM Photosynthesis

CAM is likewise covered as its own topic. The key points relevant to CCM comparison follow.

| Feature | Description |
| --- | --- |
| Accumulation | Night-time PEPC fixation of HCO₃⁻ into oxaloacetate, reduced to malate and stored in the vacuole |
| Release | Daytime decarboxylation (malic enzyme or PEPCK) |
| Containment | Closed stomata and, in many species, thick cuticles and dense tissue |
| Separation | In **time** within a single cell |
| Cost | Reported as several ATP equivalents per CO₂ depending on route; the exact figure is debated |
| Special benefit | Very high water-use efficiency, in addition to suppression of oxygenation |

### Biochemical CCM III: Single-Cell C₄ and Aquatic C₄/CAM-like Systems

| System | Description |
| --- | --- |
| **Single-cell C₄** | In species such as *Bienertia sinuspersici* and *Suaeda aralocaspica*, PEPC activity and RuBisCO are placed in different regions of one cell (different chloroplast types or different cytoplasmic domains). This replaces the two-cell arrangement of Kranz anatomy |
| **Aquatic C₄-like pathways** | Submerged plants such as *Hydrilla verticillata* induce C₄-like biochemistry under low CO₂ in a single cell, with decarboxylation in the chloroplast. The extent of C₄-like function and the spatial arrangement have been debated |
| **Diatom C₄-like metabolism** | Reported in some marine diatoms, with ongoing debate about whether it functions as a true CCM |
| **Aquatic CAM** | Submerged plants such as *Isoetes* take up CO₂ at night and store it as malate; this is mainly a response to daytime CO₂ depletion rather than water scarcity |

### The C₂ Photorespiratory CO₂ Pump

| Feature | Description |
| --- | --- |
| Definition | A mechanism in which glycine decarboxylase (GDC) is restricted to bundle sheath cells, so photorespiratory glycine moves there and CO₂ is released near RuBisCO |
| Where | Some C₃–C₄ intermediate species in genera such as *Moricandia*, *Flaveria*, and *Mollugo* |
| Result | Photorespiratory CO₂ is concentrated and partly refixed, giving a lower CO₂ compensation point than in C₃ plants |
| Evolutionary role | Widely considered a likely step on the route from C₃ to C₄ |
| Cost | Less than a full C₄ cycle, but also a smaller degree of concentration |

**Worked Example 5: Carbon recovery with a glycine shuttle**

In ordinary photorespiration, two glycine molecules yield one serine and one CO₂ in the mitochondrion of a mesophyll cell. In C₂ plants, glycine is shuttled to the bundle sheath, so the single CO₂ is released in a compartment surrounded by chloroplasts and is at higher concentration, increasing the chance of refixation by RuBisCO. [Inference] The extent of refixation depends on anatomical features such as the number and position of bundle sheath organelles and on the permeability of the walls, so the benefit differs among species.

### Aquatic Bicarbonate Use and Extracellular Carbonic Anhydrase

Many aquatic macrophytes and algae use HCO₃⁻ from the water by one or more routes.

| Route | Description |
| --- | --- |
| **Extracellular carbonic anhydrase** | A CA in the cell wall or periplasmic space converts HCO₃⁻ to CO₂ near the cell surface, and CO₂ then diffuses into the cell |
| **Direct HCO₃⁻ uptake** | Transporters import HCO₃⁻, which is converted to CO₂ in the cell |
| **Polar proton extrusion (for example in *Elodea* and *Potamogeton*)** | Acidification of the leaf's lower surface converts HCO₃⁻ to CO₂, which is taken up, while the upper surface takes up HCO₃⁻ by a different route and exports OH⁻ [Unverified: details of this polar mechanism differ among species and studies] |

### Comparative Table of Major CCMs

| Feature | C₄ | CAM | Cyanobacterial | Algal pyrenoid | Hornwort pyrenoid | C₂ |
| --- | --- | --- | --- | --- | --- | --- |
| Type | Biochemical | Biochemical | Biophysical | Biophysical | Biophysical | Photorespiratory |
| Organism | Land plants (mainly) | Land plants and some aquatic | Cyanobacteria | Eukaryotic algae | Hornworts | Some C₃–C₄ intermediates |
| Separation | Space (two cell types) | Time (night and day) | Compartment (carboxysome) | Compartment (pyrenoid) | Compartment (pyrenoid) | Space (cell type) |
| Carbon carrier | 4C acids | Malic acid | HCO₃⁻ | HCO₃⁻ | HCO₃⁻ (inferred) | Glycine |
| Key enzyme for release | Decarboxylase | Decarboxylase | Carboxysomal CA | CAH3 (lumen) | CA (inferred) | Glycine decarboxylase |
| Containment | Bundle sheath wall | Closed stomata | Shell | Starch sheath, matrix | Matrix | Bundle sheath wall |
| Energy input | ATP (PEP regeneration) | ATP (PEP regeneration, storage) | ATP or electron flow at transporters | ATP or electron flow at transporters | Likely similar | Little extra |
| Induction | Constitutive (developmental) | Constitutive or inducible | Inducible (low Ci) | Inducible (low CO₂) | Not fully characterized | Constitutive |
| Typical enrichment | Several-fold to ~10-fold (bundle sheath) | High internal CO₂ in the day | Large (carboxysome interior) | Large (pyrenoid) | Not fully quantified | Modest |

### Energetics and Cost-Benefit Analysis

A CCM is worth building only when the benefit from reduced oxygenation exceeds the cost of operating it.

#### Worked Example 6: Break-even logic

Let $C$ be the CO₂ concentration at RuBisCO and $\Gamma^* = 0.5[O_2]/S_{c/o}$ the CO₂ compensation point without day respiration. The ratio of net to gross carboxylation is

$$\frac{A}{v_c} = 1 - \frac{\Gamma^*}{C}$$

With $\Gamma^* = 1.4\ \mu M$ (illustrative):

| $C$ (µM) | $A/v_c$ | Interpretation |
| --- | --- | --- |
| 5 | 0.72 | Low CO₂ (for example stomata partly closed): large photorespiratory loss |
| 8 | 0.83 | Typical C₃ chloroplast |
| 40 | 0.965 | Moderately concentrated |
| 100 | 0.986 | Strongly concentrated |

Moving from $C = 8$ to $C = 40$ µM raises the net-to-gross ratio from 0.83 to 0.965, a gain of about 0.135 per gross carboxylation. If the CCM costs about 2 ATP per CO₂ delivered (as in C₄ photosynthesis), then the gain in carbon must be weighed against that energy cost. At low temperature, $\Gamma^*$ is smaller, the gain is smaller, and the pump cost can dominate. At high temperature or low internal CO₂, $\Gamma^*$ is larger relative to $C$, the gain is larger, and the CCM is favored.

#### Diminishing returns

The curve $A/v_c = 1 - \Gamma^*/C$ rises steeply at low $C$ and flattens at high $C$. Concentrating CO₂ beyond the point where RuBisCO is saturated and oxygenation is minimal gives little additional benefit but still costs energy, so there is a practical optimum. [Inference] This is consistent with the observation that many CCMs hold CO₂ at a few-fold to tenfold or more above ambient rather than at extremely high values, though the actual optimum depends on RuBisCO kinetics and leakiness.

#### Why leakiness matters

Leakiness ($\phi$) is the fraction of concentrated carbon that escapes. The cost per net carbon fixed rises as $1/(1-\phi)$. Selection is expected to favor features that reduce leakage, such as selectively permeable shells, suberized walls, and CO₂-scavenging systems. [Inference] The presence of NDH-1 CO₂-scavenging complexes in cyanobacteria and suberin lamellae in C₄ bundle sheaths is consistent with this expectation.

### Evolutionary Perspective

| Observation | Interpretation |
| --- | --- |
| CCMs have evolved many times independently | The strong convergence is often interpreted as evidence of strong, repeated selection |
| Cyanobacterial CCMs are thought to be ancient | Molecular and geochemical reasoning has been used to argue for early origins, but the timing is uncertain [Unverified] |
| Eukaryotic algal CCMs probably evolved after the origin of eukaryotic algae and in response to low-CO₂ conditions | Several independent origins have been proposed; evidence varies by lineage [Unverified] |
| C₄ photosynthesis has more than 60 independent origins by common estimates | Often cited as a model for evolution of a complex trait |
| CAM has dozens of independent origins | CAM is common in arid and epiphytic habitats |
| Pyrenoids have been gained and lost repeatedly in hornworts and in algae | Indicates that the CCM is not always favored |
| Facultative CCMs (induced under low CO₂) are common among algae and cyanobacteria | Suggests that cost saving at high CO₂ is valuable |

### Experimental Methods

| Method | Principle |
| --- | --- |
| **Photosynthetic affinity (K$_{0.5}$ for DIC or CO₂)** | Measures the external inorganic carbon concentration needed for half-maximal photosynthesis. A low value suggests an active CCM |
| **O₂ evolution and gas-exchange with O₂ electrode or IRGA** | Quantifies photosynthesis versus DIC or CO₂ |
| **Silicone-oil centrifugation (inorganic carbon pool assay)** | Rapidly separates cells from medium through oil to measure the internal DIC pool, which reveals accumulation above the external concentration |
| **Membrane-inlet mass spectrometry (MIMS)** | Tracks CO₂ and HCO₃⁻ fluxes by following isotopically labeled species (for example with ¹⁸O exchange) |
| **Carbon isotope discrimination** | CCMs reduce overall discrimination against ¹³C because carbon is fixed more completely from the pool; the extent depends on leakiness |
| **Carbonic anhydrase inhibitors** | Ethoxyzolamide and acetazolamide inhibit CA; their effects on photosynthesis at low CO₂ help locate CA function (acetazolamide is membrane-impermeant and so targets extracellular CA) |
| **Mutant screens** | High-CO₂-requiring mutants (unable to grow in air) reveal genes of the CCM |
| **Cryo-electron tomography and cryo-EM** | Visualize the architecture of carboxysomes and pyrenoids at near-molecular resolution |
| **Fluorescent protein tagging** | Shows protein localization, for example in the pyrenoid or at the carboxysome |
| **Modeling** | Reaction–diffusion and compartment models test whether proposed components can produce observed CO₂ enrichment |

**Output (illustrative values constructed for teaching, not experimental data):**

| Condition | Photosynthetic K$_{0.5}$(DIC) (µM) | Internal DIC / external DIC | Interpretation |
| --- | --- | --- | --- |
| Cells grown at high CO₂ (CCM repressed) | 1000 | 1 | Low affinity; little accumulation |
| Cells grown at low CO₂ (CCM induced) | 20 | 25 | High affinity; strong accumulation |
| Low-CO₂ cells + carbonic anhydrase inhibitor | 400 | 30 | Affinity drops because CO₂ release is blocked |
| Carboxysome-deficient mutant (needs high CO₂) | 2000 | 20 | Pool accumulates, but without compartmentation the CO₂ leaks |

### Biotechnological and Agricultural Relevance

| Goal | Approach | Status |
| --- | --- | --- |
| Install a CCM in C₃ crops | Introduce bicarbonate transporters from cyanobacteria, carboxysome components, or pyrenoid components | Active research. Components such as bicarbonate transporters and partial carboxysome-like structures have been expressed in model plants and crop species. A fully functional biophysical CCM has not been established in a crop [Unverified: status of ongoing projects may have changed] |
| Engineer pyrenoid-like condensates | Express a pyrenoid linker protein such as EPYC1 with a modified RuBisCO small subunit so RuBisCO condenses | Reported progress in model plants for RuBisCO condensation; functional enhancement of photosynthesis remains to be shown [Unverified] |
| Engineer C₄ traits into C₃ crops | Introduce C₄ enzymes, transporters, and anatomy (for example the C₄ Rice Project) | Long-term, multigene project |
| Engineer C₂-type mechanisms | Restrict glycine decarboxylase to bundle sheath | A shorter route that is under investigation |
| Engineer CAM-like traits | Alter stomatal timing and nocturnal carbon storage | Early stage |
| Improve algal and cyanobacterial productivity | Tune CCM expression to improve growth in bioreactors | Used in synthetic biology and biotechnology |
| Reduce photorespiration by bypasses | Metabolize glycolate in the chloroplast | Complementary to CCMs |

Key challenges for engineering biophysical CCMs include assembling carboxysomes or pyrenoids in a chloroplast, ensuring that carbonic anhydrase is restricted to the correct compartment, powering and regulating transporters, and avoiding energy waste when CO₂ is abundant. Modeling work suggests that a partial CCM could raise photosynthesis if the components are placed correctly, but predictions depend on assumptions about membrane permeability and shell properties. [Inference]

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "A CCM adds CO₂ to the cell from nowhere." | A CCM uses energy to accumulate carbon already in the environment (or in the cell) and to deliver it to RuBisCO as CO₂ |
| "CCMs replace the Calvin–Benson cycle." | They deliver CO₂ to RuBisCO. The Calvin–Benson cycle still makes the sugar |
| "Only plants have CCMs." | Cyanobacteria, many eukaryotic algae, and some chemoautotrophic bacteria have CCMs, and prokaryotic CCMs are well studied |
| "C₄ and CAM are the only CCMs." | They are the two best known biochemical CCMs. Biophysical CCMs based on carboxysomes and pyrenoids are widespread, particularly in aquatic organisms |
| "Carbonic anhydrase should be everywhere in the cell." | Its location is critical. In cyanobacteria it must be restricted to the carboxysome. If it is in the cytosol, CO₂ will leak out |
| "The carboxysome shell must be gas-tight." | It only needs to slow CO₂ efflux while allowing HCO₃⁻ and RuBP in |
| "A CCM eliminates photorespiration." | It strongly reduces it but does not abolish it |
| "CCMs are always active." | Many are inducible and are repressed when CO₂ is high, which saves energy |
| "Pyrenoids are found only in algae." | Hornworts, a land plant lineage, also have pyrenoids |
| "All CCMs use the same energy source." | Biochemical CCMs mainly use ATP for PEP regeneration. Biophysical CCMs may use ATP or photosynthetic electron flow, depending on the transporter |

### Comprehension Checkpoints

Try answering before reading the answers.

1. **What three functional modules does every CCM have?** Answer: Accumulation of inorganic carbon (energy-dependent), release as CO₂ near RuBisCO, and containment to limit leakage.
2. **Why must carbonic anhydrase be excluded from the cytosol of a cyanobacterial cell with a CCM?** Answer: In the cytosol, CA would convert the accumulated HCO₃⁻ to CO₂, which is uncharged and would diffuse out across the membrane, defeating the accumulation. CA is placed inside the carboxysome so CO₂ forms only next to RuBisCO.
3. **How does the Chlamydomonas CCM use the thylakoid lumen?** Answer: HCO₃⁻ is thought to be moved into the acidic lumen of thylakoid tubules in the pyrenoid, where lumenal carbonic anhydrase (CAH3) converts it to CO₂ next to the RuBisCO matrix.
4. **How does C₄ photosynthesis separate accumulation from fixation, and how does CAM differ?** Answer: C₄ separates them in space between mesophyll and bundle sheath cells. CAM separates them in time, with night-time capture and day-time fixation in the same cell.
5. **Why does leakiness raise the cost of a CCM?** Answer: Energy is spent delivering carbon that then escapes. The cost per net carbon fixed scales as $1/(1-\phi)$.
6. **Why is a CCM not favored in every environment?** Answer: It has an energy cost. When CO₂ is abundant or temperature is low, oxygenation is small, so the benefit may not exceed the cost. Many CCMs are therefore inducible.
7. **What is the C₂ pump?** Answer: A mechanism in which glycine decarboxylase is restricted to the bundle sheath, so photorespiratory CO₂ is released there and partly refixed. It is often considered an intermediate step toward C₄.

If any answer was unclear, revisit the corresponding prerequisite: the CO₂/O₂ competition at RuBisCO for questions 1 and 6, carbonate chemistry and carbonic anhydrase for questions 2 and 3, the C₄ and CAM pathways for question 4, and the membrane-transport and leakage ideas for question 5.

**Conclusion**

Carbon concentrating mechanisms are convergent solutions to a single problem: RuBisCO is slow, reacts with O₂, and often operates where CO₂ is scarce. Each CCM combines energy-driven accumulation of inorganic carbon, release of CO₂ next to RuBisCO, and a containment feature that limits leakage. Biochemical CCMs (C₄, CAM) use organic acid carriers and decarboxylation, separated in space or time. Biophysical CCMs (cyanobacterial carboxysomes, algal and hornwort pyrenoids) use bicarbonate transporters, compartmentalized carbonic anhydrase, and RuBisCO-enclosing structures. The C₂ pump concentrates photorespiratory CO₂ and likely represents an evolutionary step toward C₄. Because every CCM costs energy and leakage raises that cost, CCMs are favored under low CO₂, high temperature, or drought, and many are inducible. Engineering CCMs into C₃ crops is an active goal, but a fully functional biophysical or biochemical CCM has not yet been established in a crop.

**Related Topics**

- C₄ photosynthesis: Kranz anatomy and biochemical subtypes
- CAM photosynthesis and temporal separation of fixation
- Carboxysome structure, assembly, and shell protein permeability
- Pyrenoid biogenesis and liquid–liquid phase separation of RuBisCO
- Bicarbonate transporters and NDH-1 CO₂ uptake complexes
- Carbonic anhydrase families (α, β, γ) and their roles
- C₂ photosynthesis and the glycine shuttle
- RuBisCO kinetics, specificity, and engineering
- Modeling CO₂ diffusion and leakage in CCMs