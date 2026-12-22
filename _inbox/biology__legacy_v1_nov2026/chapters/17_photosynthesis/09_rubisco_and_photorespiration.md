## Rubisco and Photorespiration


### Learning Roadmap and Prerequisites

RuBisCO (ribulose-1,5-bisphosphate carboxylase/oxygenase) is the enzyme that brings inorganic carbon into the biosphere. Photorespiration is the metabolic consequence of its second, unwanted reaction with oxygen. Both are understood in terms of the prerequisites below.

| Prerequisite | Concise refresher | Why it is needed first |
| --- | --- | --- |
| Calvin–Benson cycle | A stromal pathway in which CO₂ is attached to the 5-carbon acceptor ribulose-1,5-bisphosphate (RuBP), the product is reduced using ATP and NADPH, and RuBP is regenerated. Three CO₂ fixed yield one net triose phosphate. | RuBisCO catalyzes the first step; photorespiration is a salvage route for a side reaction of that step. |
| Enzyme kinetics | An enzyme's affinity for a substrate is described by the Michaelis constant $K_m$ (substrate concentration at half of $V_{max}$). A competitive inhibitor or alternative substrate competes for the same active site. | O₂ and CO₂ compete for one active site, so their ratio matters. |
| Gas solubility | Dissolved CO₂ and O₂ concentrations in water depend on temperature and partial pressure. Warming lowers the solubility of both, but CO₂ falls faster than O₂. | The relative concentration of the two gases at the enzyme shifts with temperature. |
| Stomata and gas exchange | Leaves take in CO₂ and lose water through stomatal pores. Closing stomata saves water but reduces internal CO₂. | Stomatal behavior sets the CO₂ available to RuBisCO. |
| Organelles | Chloroplasts (carbon fixation), peroxisomes (oxidative reactions that produce H₂O₂), and mitochondria (respiration, glycine processing) are separate compartments with distinct enzymes. | Photorespiration spans all three organelles. |
| Redox and reactive oxygen species | Reactions with O₂ can generate H₂O₂, which must be detoxified by catalase and peroxidases. | A step of photorespiration produces H₂O₂. |

We need these first because photorespiration is not a separate pathway that begins from nothing. It exists because RuBisCO cannot perfectly discriminate between two similar gas molecules.

### Concrete Starting Point: A Worker Who Sometimes Grabs the Wrong Part

| Analogy | Biological counterpart |
| --- | --- |
| A factory worker assembling a product from a bin of parts | RuBisCO selecting a gas to attach to RuBP |
| Two parts that look similar, one correct and one wrong | CO₂ (correct) and O₂ (incorrect) |
| A worker who is slow and careful, but still makes mistakes | RuBisCO's slow rate and imperfect specificity |
| A repair crew that recovers some value from a defective product | Photorespiration recovering carbon from 2-phosphoglycolate |
| Repair crew costs energy and loses some material | Photorespiration consumes ATP and reducing power, and releases CO₂ |
| Raising the proportion of correct parts in the bin | Carbon-concentrating mechanisms |

**Principle extracted:** When O₂ is mistaken for CO₂, the product cannot enter the Calvin cycle directly. A multi-organelle salvage pathway recovers about three quarters of the carbon, at an energy cost and with a loss of previously fixed carbon as CO₂ and nitrogen as ammonia (which is refixed).

### Part I: RuBisCO

#### Definition and Role

RuBisCO (EC 4.1.1.39) catalyzes the carboxylation of RuBP, forming two molecules of 3-phosphoglycerate (3-PGA). It is the primary entry point of inorganic carbon into most of the biosphere's organic carbon.

$$RuBP + CO_2 + H_2O \longrightarrow 2\,\text{3-PGA} + 2H^+$$

It also catalyzes oxygenation:

$$RuBP + O_2 \longrightarrow \text{3-PGA} + \text{2-phosphoglycolate (2-PG)} + 2H^+$$

#### Forms of RuBisCO

| Form | Subunit composition | Occurrence |
| --- | --- | --- |
| **Form I** | Hexadecamer: 8 large (L) and 8 small (S) subunits, written L₈S₈ | Plants, green algae, cyanobacteria, many proteobacteria |
| **Form II** | Dimers or oligomers of L subunits only (L₂ to L₈) | Some proteobacteria and dinoflagellates |
| **Form III** | L₂ dimers or L₁₀ decamers | Archaea (involved in nucleotide salvage pathways in some) |
| **Form IV (RuBisCO-like proteins, RLP)** | Related to RuBisCO in structure | Do not fix CO₂; involved in other processes such as methionine salvage |

In plants and green algae, the large subunit (rbcL) is encoded in the chloroplast genome and the small subunit (RbcS) in a nuclear gene family. Assembly of Form I requires chaperones, including the chaperonin GroEL/Cpn60 system and dedicated assembly factors such as RbcX, RAF1, RAF2, and BSD2. Their individual roles differ among species.

#### Structure and Active Site

- The active sites are at the interface of two large subunits, so the basic functional unit is an L₂ dimer.
- A divalent metal ion (Mg²⁺) is bound at the active site and is essential.
- A conserved lysine in the large subunit must be carbamylated by a **non-substrate CO₂** molecule (distinct from the CO₂ that will be fixed) before Mg²⁺ binds. This forms the activated ternary complex E·CO₂·Mg²⁺.
- Small subunits are not catalytic but influence catalytic properties and stability.

#### Catalytic Mechanism

| Step | Description |
| --- | --- |
| 1. Enolization | RuBP binds the activated enzyme and is converted to a 2,3-enediol(ate) |
| 2. Gas addition | CO₂ (or O₂) attacks the enediol at C2 |
| 3. Hydration | For carboxylation, water adds to the 6-carbon intermediate (2-carboxy-3-keto-D-arabinitol 1,5-bisphosphate) |
| 4. C–C cleavage | The intermediate splits, giving one 3-PGA and a carbanion of the second 3-PGA |
| 5. Protonation and release | Protonation yields the second 3-PGA; products are released |

For oxygenation, the enediol reacts with O₂ to give a hydroperoxide intermediate that breaks down to 2-phosphoglycolate and 3-PGA.

```mermaid
flowchart TD
    RUBP["RuBP binds activated RuBisCO"] --> ENOL["Enediol intermediate"]
    ENOL -->|"CO2 attack"| CARB["6C carboxylated intermediate"]
    ENOL -->|"O2 attack"| OXY["Hydroperoxy intermediate"]
    CARB --> PGA2["2 x 3-PGA"]
    OXY --> PGPG["3-PGA + 2-phosphoglycolate"]
    PGA2 --> CBC["Enters Calvin cycle reduction"]
    PGPG --> PR["Enters photorespiration"]
```

#### Kinetic Properties

| Parameter | Meaning | Typical order of magnitude (varies by species and conditions) |
| --- | --- | --- |
| $k_{cat}^c$ | Carboxylation turnover per active site | About 1–10 s⁻¹ (higher in some C₄ plants and some algae; lower in many C₃ plants) |
| $K_c$ | Michaelis constant for CO₂ | About 10–20 µM in C₃ plants, higher in C₄ plants |
| $K_o$ | Michaelis constant for O₂ | About 200–500 µM |
| $S_{c/o}$ | Specificity factor | About 80–100 in many C₃ land plants, lower in many C₄ plants and higher in some red algae |

The **specificity factor** is the ratio of the catalytic efficiencies for the two gases:

$$S_{c/o} = \frac{V_c / K_c}{V_o / K_o}$$

where $V_c$ and $V_o$ are maximum velocities for carboxylation and oxygenation. The relative rates of the two reactions at the active site are then:

$$\frac{v_c}{v_o} = S_{c/o}\,\frac{[CO_2]}{[O_2]}$$

**Worked Example 1: Fraction of oxygenation**

Assume $S_{c/o} = 90$, dissolved [CO₂] = 8 µM, and dissolved [O₂] = 250 µM (illustrative values).

$$\frac{v_c}{v_o} = 90 \times \frac{8}{250} = 2.88$$



$$\text{Oxygenation fraction} = \frac{v_o}{v_c + v_o} = \frac{1}{2.88 + 1} \approx 0.26$$

About 26% of RuBP reactions are oxygenations under these assumed conditions.

**Worked Example 2: Effect of doubling CO₂**

With [CO₂] doubled to 16 µM and all other values unchanged:

$$\frac{v_c}{v_o} = 90 \times \frac{16}{250} = 5.76$$



$$\text{Oxygenation fraction} = \frac{1}{5.76 + 1} \approx 0.148$$

Doubling CO₂ reduces the oxygenation fraction from about 26% to about 15%. This is the basic reason why elevated CO₂ stimulates C₃ photosynthesis in short-term experiments.

#### Why RuBisCO is Slow and Imperfect

| Observation | Common explanation |
| --- | --- |
| Low $k_{cat}$ and low specificity | The enzyme evolved when atmospheric CO₂ was high and O₂ was very low, so discrimination against O₂ was not strongly selected |
| Apparent trade-off between specificity and speed | Comparisons across species show that enzymes with higher $S_{c/o}$ tend to have lower $k_{cat}^c$; this is often interpreted as a constraint of the transition-state chemistry |
| Similarity of CO₂ and O₂ | Both are small, nonpolar molecules without a dipole (CO₂ has a quadrupole), so discrimination is difficult |

[Inference] The trade-off is an observed pattern across species and has been proposed to reflect catalytic constraints. Whether it is a fundamental limit or one that could be overcome by engineering is a subject of ongoing research.

Because of its slow rate, plants invest heavily in RuBisCO. It is often reported to account for roughly 20–30% of leaf nitrogen in C₃ plants, though the figure varies with species and growth conditions.

#### Activation and Regulation of RuBisCO

| Mechanism | Description |
| --- | --- |
| **Carbamylation** | Activation requires CO₂ and Mg²⁺ binding to the active-site lysine |
| **Rising stromal pH and Mg²⁺ in light** | Proton pumping into the lumen raises stromal pH (from about 7 to about 8) and moves Mg²⁺ into the stroma, favoring carbamylation |
| **Inhibitor binding** | Sugar phosphates such as RuBP (bound to the uncarbamylated enzyme), xylulose-1,5-bisphosphate, and in some species the nocturnal inhibitor 2-carboxy-D-arabinitol 1-phosphate (CA1P) bind tightly and block the site |
| **RuBisCO activase (Rca)** | An AAA+ ATPase that uses ATP hydrolysis to remodel RuBisCO and release inhibitors |
| **Redox regulation of Rca** | In some species (for example *Arabidopsis*, the larger isoform), the C-terminal extension is regulated by thioredoxin |
| **ADP sensitivity of Rca** | High ADP/ATP ratios inhibit activase, linking activation to the energy state of the chloroplast |
| **Thermal sensitivity of Rca** | Activase is relatively heat-labile, and its loss at high temperature is a proposed contributor to the decline of net photosynthesis in heat |

**Key Points**

- RuBisCO activation involves a CO₂ molecule that is *not* the substrate.
- Activase does not alter the catalytic chemistry. It releases blocked sites.
- The 3-PGA/P$_i$ ratio and the redox state both influence overall flux, but through mechanisms outside RuBisCO itself.

#### Carbonic Anhydrase and CO₂ Supply

Carbonic anhydrase catalyzes $CO_2 + H_2O \rightleftharpoons HCO_3^- + H^+$. In C₃ chloroplasts it is thought to help equilibrate CO₂ and bicarbonate, though its precise importance for CO₂ supply to RuBisCO in C₃ plants has been debated. In C₄ plants and carbon-concentrating mechanisms it plays a central role.

### Part II: Photorespiration

#### Definition

**Photorespiration** (also called the oxidative photosynthetic carbon cycle, the C₂ cycle, or the glycolate pathway) is the pathway that metabolizes 2-phosphoglycolate produced by RuBisCO's oxygenase reaction. It is light-dependent, consumes O₂, and releases CO₂.

2-Phosphoglycolate is a potent inhibitor of several enzymes (including triose phosphate isomerase and phosphofructokinase), so it must be removed quickly. Photorespiration both removes this toxic compound and recovers part of the carbon.

#### Overall Equation

For two molecules of 2-phosphoglycolate (4 carbons) entering the pathway:

$$2\ \text{2-PG} \longrightarrow \text{3-PGA} + CO_2 + NH_3\ (\text{refixed})$$

Of the four carbons in two glycolate molecules, three return as 3-PGA (75%) and one is released as CO₂ (25%).

#### The Pathway Across Three Organelles

| Step | Location | Enzyme | Reaction |
| --- | --- | --- | --- |
| 1 | Chloroplast | **Phosphoglycolate phosphatase (PGLP)** | 2-Phosphoglycolate → glycolate + P$_i$ |
| 2 | Chloroplast to peroxisome | Glycolate transporter (PLGG1 is the best characterized) | Glycolate exported from chloroplast |
| 3 | Peroxisome | **Glycolate oxidase (GOX)** | Glycolate + O₂ → glyoxylate + H₂O₂ |
| 4 | Peroxisome | **Catalase (CAT)** | 2 H₂O₂ → 2 H₂O + O₂ |
| 5 | Peroxisome | **Serine:glyoxylate aminotransferase (SGAT)** and **glutamate:glyoxylate aminotransferase (GGAT)** | Glyoxylate + amino donor → glycine (donors: serine, glutamate) |
| 6 | Peroxisome to mitochondrion | Transporters (including a glycine transporter, not fully characterized) | Glycine moves into the mitochondrion |
| 7 | Mitochondrion | **Glycine decarboxylase complex (GDC)** | 2 glycine + NAD⁺ → serine-precursor reactions: releases CO₂ and NH₃, produces NADH, transfers one carbon to tetrahydrofolate |
| 8 | Mitochondrion | **Serine hydroxymethyltransferase (SHMT)** | Glycine + 5,10-methylene-THF → serine |
| 9 | Mitochondrion to peroxisome | Transporters | Serine exported |
| 10 | Peroxisome | **SGAT** | Serine + glyoxylate → hydroxypyruvate + glycine |
| 11 | Peroxisome | **Hydroxypyruvate reductase (HPR1)** | Hydroxypyruvate + NADH → glycerate + NAD⁺ |
| 12 | Peroxisome to chloroplast | Glycerate transporter (PLGG1 also reported) | Glycerate enters chloroplast |
| 13 | Chloroplast | **Glycerate kinase (GLYK)** | Glycerate + ATP → 3-PGA + ADP |
| 14 | Chloroplast | Glutamine synthetase / GOGAT (GS/GOGAT) | NH₃ released in the mitochondrion is refixed into glutamate |

The glycine decarboxylase step is described by the net reaction:

$$2\ \text{glycine} + NAD^+ + H_2O \longrightarrow \text{serine} + CO_2 + NH_3 + NADH + H^+$$

```mermaid
flowchart TD
    subgraph CHL["Chloroplast"]
        RUBP["RuBP + O2"] --> PG["2-phosphoglycolate"]
        PG -->|"PGLP"| GLY1["Glycolate"]
        GLYC["Glycerate"] -->|"GLYK, uses ATP"| PGA["3-PGA to Calvin cycle"]
        NH3["NH3 refixed (GS/GOGAT)"]
    end
    subgraph PER["Peroxisome"]
        GLY2["Glycolate"] -->|"GOX, makes H2O2"| GLX["Glyoxylate"]
        GLX -->|"Aminotransferases"| GLYCINE1["Glycine"]
        SER2["Serine"] -->|"SGAT"| HPY["Hydroxypyruvate"]
        HPY -->|"HPR1, uses NADH"| GLYC2["Glycerate"]
    end
    subgraph MIT["Mitochondrion"]
        GLYCINE2["2 Glycine"] -->|"GDC, SHMT"| SER1["Serine"]
        GLYCINE2 --> CO2["CO2 released"]
        GLYCINE2 --> NH3M["NH3 released"]
    end
    GLY1 --> GLY2
    GLYCINE1 --> GLYCINE2
    SER1 --> SER2
    GLYC2 --> GLYC
    NH3M --> NH3
```

#### Carbon Accounting

**Worked Example 3: Carbon fate for two oxygenations**

| Quantity | Value |
| --- | --- |
| Two oxygenation events | 2 RuBP + 2 O₂ |
| Products | 2 × 3-PGA (6 C) + 2 × 2-PG (4 C) |
| 2-PG salvaged | 2 glycolate → 1 glycine ×2 → 1 serine + 1 CO₂ |
| Carbon returned to the Calvin cycle as 3-PGA | 3 C (one 3-PGA from serine) |
| Carbon lost as CO₂ | 1 C |
| Percent of glycolate carbon recovered | 3/4 = 75% |

**Check:** 4 C entering (2 × 2-PG) equals 3 C (3-PGA) plus 1 C (CO₂).

#### Energy Cost

**Worked Example 4: Cost per oxygenation, relative to carboxylation**

Counting the energy consumed per oxygenation in terms of ATP and NADPH equivalents (a simplified accounting):

| Event | ATP | Reducing equivalents | Notes |
| --- | --- | --- | --- |
| Carboxylation (per CO₂) | 3 ATP | 2 NADPH | Standard Calvin cycle cost |
| Oxygenation (per O₂) with refixation of NH₃ | 3.5 ATP | 2 NADPH-equivalents | Includes RuBP regeneration cost, glycerate kinase, and ammonia refixation; NADH from glycine decarboxylation is partly recovered in the mitochondria |

A commonly cited approximation is that each oxygenation consumes about as much or slightly more energy than a carboxylation, but yields no net carbon gain, and returns half a CO₂ equivalent to the atmosphere (one CO₂ lost per two oxygenations).

[Inference] The precise energy figure depends on assumptions about how NADH from glycine decarboxylation is used, how ammonia is refixed, and which transporters operate. Published estimates differ, so the numbers above are approximate.

**Net effect on photosynthesis (the 0.5 factor):**

For $v_o$ oxygenations per $v_c$ carboxylations, the CO₂ released by photorespiration is $0.5\,v_o$, so the net carbon gain is

$$A = v_c - 0.5\,v_o - R_d$$

where $R_d$ is day respiration. Define $\Gamma^*$ as the CO₂ compensation point in the absence of day respiration, where $v_c = 0.5\,v_o$:

$$\Gamma^* = \frac{0.5\,[O_2]}{S_{c/o}}$$

**Worked Example 5: Calculating $\Gamma^*$**

With $S_{c/o} = 90$ and [O₂] = 250 µM dissolved:

$$\Gamma^* = \frac{0.5 \times 250}{90} \approx 1.39\ \mu M\ \text{(dissolved CO₂)}$$

Converted to a gas-phase value, this corresponds to roughly 40 µmol/mol in typical conditions. Measured values for C₃ plants near 25 °C are commonly reported in the range of about 35–45 µmol/mol. This agreement is approximate and uses illustrative parameter values.

Using $\Gamma^*$, the net assimilation can be written as

$$A = v_c\left(1 - \frac{\Gamma^*}{C}\right) - R_d$$

where $C$ is the CO₂ concentration at the active site (same units as $\Gamma^*$).

**Worked Example 6: Photorespiratory loss as a fraction of gross carboxylation**

If $C = 8\ \mu M$ and $\Gamma^* = 1.39\ \mu M$:

$$\frac{\Gamma^*}{C} = \frac{1.39}{8} \approx 0.17$$

About 17% of gross carboxylation is offset by photorespiratory CO₂ release under these assumed conditions. (This is lower than the 26% oxygenation fraction from Worked Example 1 because the loss is 0.5 CO₂ per oxygenation, not 1.)

**Key Points**

- At the $\Gamma^*$ point, photorespiratory release exactly offsets carboxylation, even without considering day respiration.
- $\Gamma^*$ rises with temperature, because $S_{c/o}$ falls and O₂ is relatively more abundant than CO₂.

### Temperature, CO₂, and Environmental Effects

| Factor | Effect on oxygenation | Explanation |
| --- | --- | --- |
| Higher temperature | Increases fraction of oxygenation | $S_{c/o}$ decreases with temperature, and CO₂ solubility falls faster than O₂ solubility |
| Stomatal closure (drought) | Increases fraction | Internal CO₂ falls while O₂ stays near ambient |
| Elevated atmospheric CO₂ | Decreases fraction | Raises $[CO_2]/[O_2]$ at the active site |
| Low mesophyll conductance | Increases fraction | Reduces CO₂ at the chloroplast |
| High light with low CO₂ | Increases fraction of oxygenation relative to total flux | RuBP stays high while carboxylation is CO₂-limited |

Photorespiration is commonly estimated to reduce net photosynthesis in C₃ plants by about 20–30% under moderate conditions, with larger losses in hot, dry environments. These numbers are estimates and depend on method and species.

### Biological Roles of Photorespiration

Although it appears wasteful, photorespiration has proposed functions.

| Proposed function | Explanation |
| --- | --- |
| Detoxification | Removes 2-phosphoglycolate, which inhibits enzymes of carbon metabolism |
| Carbon recovery | Returns about 75% of glycolate carbon as 3-PGA |
| Provision of amino acids | Produces glycine and serine, which are needed for protein, one-carbon metabolism, and glutathione synthesis |
| Photoprotection | Consumes ATP and reductant under conditions when electron supply exceeds Calvin cycle demand; helps dissipate excess energy |
| Nitrogen metabolism | Interacts with nitrate assimilation; photorespiratory ammonia flux is large and refixed by GS/GOGAT |
| Redox shuttling | Exports reducing equivalents from chloroplast to mitochondria (through malate-OAA exchange linked to NADH use at HPR and GDC) |

[Inference] The relative importance of these roles is still debated. Mutants lacking photorespiratory enzymes are typically viable only under high CO₂ (where oxygenation is suppressed), which supports the detoxification and carbon-recovery roles as essential in normal air.

### Experimental Evidence and Methods

| Experiment or method | Finding |
| --- | --- |
| Decker (1955) | Observed a burst of CO₂ release from leaves after light was switched off, which became a classic signature of photorespiration |
| Warburg effect (1920) | Photosynthesis in algae is inhibited by high O₂ and relieved by high CO₂ |
| Bowes, Ogren, Hageman (1971) | Showed that RuBisCO has oxygenase activity as well as carboxylase activity |
| Tolbert and colleagues | Worked out much of the glycolate pathway and the roles of peroxisomes |
| Somerville and Ogren (1979–1982) | Isolated *Arabidopsis* mutants of photorespiratory enzymes that are lethal in air and survive in high CO₂ ("photorespiratory mutants") |
| Gas exchange and $\Gamma^*$ estimation | Intercellular CO₂ at which net uptake is zero in the absence of day respiration (for example by the Laisk method) |
| Low-O₂ (about 2%) comparison | Net photosynthesis rises in low O₂, indicating inhibition by oxygenation |
| Isotope labeling and flux analysis | ¹⁴C and ¹³C tracing quantify the flux through the glycolate pathway |
| Mutants and transgenic lines | Used to test enzyme function and alternative pathways |

**Output (illustrative values constructed for teaching, not experimental data):**

| Condition | Net assimilation (µmol CO₂ m⁻² s⁻¹) | Interpretation |
| --- | --- | --- |
| 21% O₂, 400 µmol/mol CO₂, 25 °C | 20 | Normal air |
| 2% O₂, 400 µmol/mol CO₂, 25 °C | 26 | Oxygenation reduced, so net assimilation rises |
| 21% O₂, 800 µmol/mol CO₂, 25 °C | 28 | Higher CO₂ suppresses oxygenation |
| 21% O₂, 400 µmol/mol CO₂, 35 °C | 17 | Higher oxygenation fraction at higher temperature |

### Strategies That Reduce Photorespiration

#### Natural carbon-concentrating mechanisms

| Strategy | Mechanism | Effect on RuBisCO environment |
| --- | --- | --- |
| **C₄ photosynthesis** | PEP carboxylase fixes HCO₃⁻ in mesophyll cells into 4-carbon acids; these move to bundle sheath cells and are decarboxylated, raising CO₂ around RuBisCO | CO₂ is many-fold higher in the bundle sheath, so oxygenation is strongly suppressed |
| **CAM photosynthesis** | CO₂ is stored as malate at night and released in the day behind closed stomata | High internal CO₂ during the day |
| **Cyanobacterial carboxysomes** | RuBisCO and carbonic anhydrase are enclosed in a protein shell; bicarbonate transporters raise internal bicarbonate | CO₂ is generated in the vicinity of RuBisCO |
| **Algal pyrenoids** | RuBisCO is concentrated in a pyrenoid, supplied by a CO₂-concentrating mechanism with bicarbonate transporters and carbonic anhydrases | Raised CO₂ near the enzyme |
| **Hornwort pyrenoids** | Some hornworts have pyrenoids | An example of a pyrenoid-based mechanism in a land plant lineage |

C₄ plants pay an energetic price for the shuttle (commonly cited as about 2 extra ATP per CO₂, depending on the subtype), which is why C₄ plants are favored in warm, high-light conditions, where photorespiration would otherwise be large, and C₃ plants are favored in cool conditions.

#### Engineering approaches

| Approach | Idea | Status |
| --- | --- | --- |
| Alternative photorespiratory bypass (for example the glycolate-to-glycerate route using glycolate dehydrogenase or the glyoxylate carboligase/tartronic semialdehyde reductase route) | Metabolize glycolate within the chloroplast, releasing CO₂ there and avoiding peroxisome and mitochondrial steps | Increased biomass in some tested lines of model species and crops in field trials, including tobacco [Unverified: effect sizes vary by species, season, and study] |
| Introducing a carbon-concentrating mechanism (carboxysomes, pyrenoids, bicarbonate transporters) into C₃ crops | Raise CO₂ near RuBisCO | Active research; partial components have been expressed in plants |
| Engineering C₄ traits into C₃ crops (for example rice) | Install bundle sheath anatomy and C₄ biochemistry | Long-term, multi-gene project |
| Improving RuBisCO itself | Directed evolution, replacing subunits, improving assembly and activase thermostability | Heterologous RuBisCO assembly has been achieved in some systems; large improvements in catalytic performance in planta have not been broadly demonstrated [Unverified] |
| Synthetic carbon fixation pathways | Use alternative carboxylases that are faster or do not react with O₂ | Demonstrated in vitro and in microbes, not yet established in crops |

### Evolutionary and Comparative Perspective

| Observation | Interpretation |
| --- | --- |
| Oxygenation reaction is found in all known RuBisCO forms that operate in the presence of O₂ | The side reaction is a feature of the chemistry |
| C₄ photosynthesis evolved independently many times (on the order of 60 or more lineages by common estimates) | Strong selective advantage in hot, dry, low-CO₂ conditions |
| Red algae RuBisCO often has relatively high specificity | Shows that specificity can vary among lineages |
| Atmospheric CO₂ fell and O₂ rose over geological time | The change is widely cited as the setting in which oxygenation became a significant cost |
| Cyanobacterial carbon-concentrating mechanisms | Suggest that dealing with oxygenation was an issue even in early oxygenic phototrophs |

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Photorespiration is the same as cellular respiration." | They are different. Photorespiration is light-dependent, uses RuBisCO's oxygenase product, spans three organelles, and does not produce net ATP. Cellular respiration oxidizes substrates in mitochondria to make ATP. |
| "RuBisCO is only a carboxylase." | It is also an oxygenase. |
| "Photorespiration is entirely useless." | It detoxifies 2-phosphoglycolate, recovers carbon, and provides amino acids, and photorespiratory mutants fail in normal air. |
| "Photorespiration occurs only in C₃ plants." | It occurs in all oxygenic photosynthesizers, but is strongly suppressed in C₄ and CAM plants and in organisms with carbon-concentrating mechanisms. |
| "All of the carbon from oxygenation is lost." | About 75% of the glycolate carbon is recovered as 3-PGA. |
| "Oxygenation produces two 2-phosphoglycolate per RuBP." | One oxygenation gives one 2-PG and one 3-PGA. |
| "Photorespiration makes ATP." | It consumes ATP and reducing power. |
| "The CO₂ that activates RuBisCO is the substrate." | The activating CO₂ carbamylates a lysine and is distinct from the substrate CO₂. |
| "Increasing O₂ only matters at very high concentrations." | Because the enzyme's specificity is limited, O₂ at ambient levels (about 21%) already drives a significant oxygenation fraction. |

### Comprehension Checkpoints

Try answering before reading the answers.

1. **What is the specificity factor, and what does a larger value mean?** Answer: It is the ratio of the catalytic efficiencies for CO₂ and O₂. A larger $S_{c/o}$ means the enzyme favors carboxylation more strongly at a given CO₂/O₂ ratio.
2. **Why does the oxygenation fraction rise with temperature?** Answer: $S_{c/o}$ declines with temperature, and CO₂ becomes less soluble than O₂ as water warms, so the dissolved CO₂/O₂ ratio falls.
3. **Of four carbons in two glycolate molecules, how many are recovered?** Answer: Three, as one 3-PGA. One is released as CO₂ at glycine decarboxylase.
4. **Which organelles are involved, and where is H₂O₂ produced?** Answer: Chloroplast, peroxisome, and mitochondrion. H₂O₂ is produced by glycolate oxidase in the peroxisome and removed by catalase.
5. **Why can photorespiratory mutants survive in high CO₂ but not in air?** Answer: High CO₂ suppresses oxygenation, so little 2-phosphoglycolate forms and the missing enzyme is not needed. In normal air, 2-phosphoglycolate or downstream intermediates accumulate to harmful levels.
6. **How does a C₄ plant reduce photorespiration?** Answer: It concentrates CO₂ around RuBisCO in bundle sheath cells using a PEP carboxylase-based shuttle, so the CO₂/O₂ ratio at RuBisCO is much higher.

If any answer was unclear, revisit the corresponding prerequisite: enzyme kinetics and gas solubility for questions 1 and 2, the carbon-counting steps of the pathway for question 3, organelle roles for question 4, and the competition between CO₂ and O₂ at one active site for questions 5 and 6.

**Conclusion**

RuBisCO is a slow enzyme that catalyzes both carboxylation and oxygenation of RuBP at a single active site, and the balance between them is set by the enzyme's specificity factor and the CO₂/O₂ ratio at the active site. Oxygenation yields 2-phosphoglycolate, a toxic compound that photorespiration converts back to 3-PGA through a pathway spanning the chloroplast, peroxisome, and mitochondrion, recovering about three quarters of the carbon while releasing CO₂ and ammonia and consuming energy. Temperature, stomatal behavior, and atmospheric CO₂ shift the balance, and nature has responded with C₄, CAM, and other carbon-concentrating mechanisms. Engineering efforts target the enzyme, the pathway, and the CO₂ supply to improve crop carbon gain.

**Related Topics**

- C₄ photosynthesis: Kranz anatomy and biochemical subtypes
- CAM photosynthesis and temporal separation of fixation
- Carbon-concentrating mechanisms: carboxysomes and pyrenoids
- RuBisCO activase structure and thermal stability
- Glycine decarboxylase complex and one-carbon metabolism
- Photorespiratory bypass engineering in crops
- Farquhar–von Caemmerer–Berry photosynthesis model
- Nitrogen assimilation and the GS/GOGAT cycle
- Evolution of RuBisCO and atmospheric change