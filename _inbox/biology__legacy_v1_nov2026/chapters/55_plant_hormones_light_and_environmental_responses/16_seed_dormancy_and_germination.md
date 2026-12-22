## Seed Dormancy and Germination


### Overview

A **seed** is a dispersal and survival unit containing an **embryo**, stored nutrient reserves, and protective **seed coats**. After maturation, most seeds dry down and enter a metabolically quiet state. Two linked processes then determine when the next generation begins:

- **Seed dormancy** is an internal block that prevents a **viable** seed from germinating even when external conditions (water, oxygen, suitable temperature) would normally allow it. Dormancy is a property of the seed, not of the environment.
- **Germination** is the sequence of events that begins with water uptake (**imbibition**) and ends when the **radicle** (embryonic root) breaks through the seed coverings. Events after this point (seedling establishment, mobilization of reserves) are usually called **post-germination growth**.

A seed that fails to germinate only because conditions are unsuitable (for example, too dry or too cold) is **quiescent**, not dormant. A dormant seed fails to germinate even in favorable conditions until the dormancy is released.

Dormancy is an adaptive timing mechanism. It spreads germination across seasons and years (reducing the risk that all seedlings die in one bad season), prevents germination at times when seedlings would not survive (for example, autumn seeds that would germinate before winter), and builds **soil seed banks**. In agriculture, dormancy has a double effect: too much dormancy delays crop establishment and persists in weeds, whereas too little dormancy causes **pre-harvest sprouting** (germination on the mother plant, for example in wheat ears in wet weather), which damages grain quality.

The main hormonal summary is that **abscisic acid (ABA)** promotes dormancy and inhibits germination, and **gibberellins (GA)** promote germination. The **ABA/GA balance** (both amount and sensitivity) is regulated by light, temperature, nitrate, after-ripening and other signals. Most molecular detail below comes from *Arabidopsis thaliana*, with cereal and other species added where they differ.

### Prerequisite Concepts

We need these ideas first because every later section builds on them.

| Concept | Concise refresher |
| --- | --- |
| Seed structure | The **embryo** (radicle, hypocotyl, cotyledons) is surrounded by **endosperm** (a nutrient tissue, thick in cereals, reduced to a thin layer in Arabidopsis) and the **testa** (seed coat, from the maternal integuments). In cereals the fruit wall is fused to the seed coat (a **caryopsis**). |
| Imbibition | Passive uptake of water by a dry seed, driven by the very low water potential of dry tissues and colloids. |
| Water potential ($\Psi$) | Free energy of water, in megapascals (MPa). Water moves from higher to lower $\Psi$. |
| Plant hormones | **ABA** (a sesquiterpenoid stress and dormancy hormone), **gibberellins** (diterpenoid growth hormones; GA$_1$ and GA$_4$ are bioactive forms), **ethylene**, **auxin**, **brassinosteroids**, **cytokinins**, **karrikins/strigolactones**. |
| Hormone signaling logic | ABA binds **PYR/PYL/RCAR** receptors, which inhibit **PP2C** phosphatases, releasing **SnRK2** kinases that phosphorylate transcription factors (for example **ABI5**). GA binds **GID1**, which promotes ubiquitination and degradation of **DELLA** growth repressors via the **SCF$^{SLY1}$** E3 ligase. |
| Photoreceptors | **Phytochromes** switch between Pr (inactive) and Pfr (active) with red and far-red light. **PIFs** (phytochrome-interacting factors) are transcription factors that active phytochrome promotes for degradation or inhibits. |
| Reactive oxygen species (ROS) | Oxygen-derived reactive molecules (for example H$_2$O$_2$, superoxide). They damage macromolecules at high levels and act as signals at controlled levels. |
| Epigenetic regulation | Heritable changes in gene activity from chromatin modifications (for example histone methylation) without changes in DNA sequence. |
| Stratification | Treating seeds with moist chilling (often 2 to 5 °C) to break dormancy. |

### Concrete Starting Point: Why Does Lettuce Need Light, and Arabidopsis Need Cold?

Two classic observations illustrate how germination is controlled by the environment.

**Example (qualitative)**

| Seed | Treatment | Germination |
| --- | --- | --- |
| Lettuce 'Grand Rapids' | Dark | Low |
| Lettuce 'Grand Rapids' | Brief red light | High |
| Lettuce 'Grand Rapids' | Red, then far-red | Low (far-red reverses red) |
| Freshly harvested Arabidopsis (Col-0), dormant | Imbibed in light at 22 °C | Low |
| Same, after 3 days of moist chilling at 4 °C | Imbibed in light at 22 °C | High |
| Same, after 4 months of dry storage at room temperature | Imbibed in light at 22 °C | High |

**Output**

Lettuce seeds sense light quality through **phytochrome**, which here acts as a switch between dormancy and germination. A fresh Arabidopsis seed has a block that is relieved either by **moist chilling** (a signal of passing winter) or by dry storage (**after-ripening**, a slow internal change). The same seed can respond differently depending on its history and environment, so dormancy is not simply "on" or "off" but a **graded state** with a changing range of conditions that allow germination. The data above are qualitative, and the time needed varies with accession and growth conditions.

### Seed Development and the Origin of Dormancy

Dormancy is established during seed development on the mother plant.

| Stage | Events |
| --- | --- |
| **Embryogenesis (early)** | Cell division and embryo patterning. |
| **Maturation** | Reserve accumulation (storage proteins, oils, starch), acquisition of **desiccation tolerance** (late embryogenesis abundant, LEA, proteins; protective sugars such as raffinose family oligosaccharides; heat shock proteins), and induction of dormancy. ABA rises, and the transcription factors **ABI3, FUS3, LEC1 and LEC2** (the "LAFL network") coordinate maturation. |
| **Desiccation** | Water content falls, with a halt of most metabolism. |
| **Dry storage** | Seed survives for years to centuries, depending on species and conditions. |

Several **maternal and environmental** factors set the depth of dormancy at harvest:

- **Temperature during seed maturation.** In Arabidopsis, seeds that mature at lower temperature are generally more dormant than seeds that matured at higher temperature, and this effect involves regulators such as **FLC** and **DOG1** [Established in Arabidopsis; the direction may differ in other species].
- **Light quality and nitrate availability** to the mother plant.
- **Position on the plant**, and maternal tissues. Both the **testa** and the **endosperm** contribute to dormancy by limiting oxygen, water or release of inhibitors, and by mechanical restraint.
- **Hybrid and genotype.** Natural variation in dormancy is large. **DOG1** (DELAY OF GERMINATION 1) was identified as a major quantitative trait locus (QTL) for dormancy in Arabidopsis.

### Classification of Dormancy

A widely used scheme, developed by Baskin and Baskin and based on seed structure and the cause of dormancy, recognizes five classes.

| Class | Cause | Typical release | Examples |
| --- | --- | --- | --- |
| **Physiological dormancy (PD)** | Physiological inhibiting mechanism in the embryo or surrounding tissues. This is the most common class. Subdivided into deep, intermediate and non-deep levels. | Cold or warm stratification, after-ripening, light, GA | Arabidopsis, many temperate trees (for example beech, apple), cereals, lettuce |
| **Morphological dormancy (MD)** | Embryo is small or underdeveloped and needs time to grow before germination. | Time under warm and moist conditions | Celery and carrot family (Apiaceae) |
| **Morphophysiological dormancy (MPD)** | Underdeveloped embryo **plus** a physiological block | Combined treatments (for example warm, then cold) | Many forest herbs, ash (*Fraxinus*) |
| **Physical dormancy (PY)** | Water-impermeable layer in seed or fruit coat (a palisade layer of lignified cells with a water-impermeable seal) | **Scarification** (mechanical or chemical damage), fire, heat, passage through animal guts; the "water gap" opens | Legumes (Fabaceae, for example clover), morning glory, mallows |
| **Combinational dormancy (PY + PD)** | Water-impermeable coat plus physiological dormancy | Scarification followed by stratification | Some geranium and legume species |

**Primary versus secondary dormancy.**

- **Primary dormancy** is present when the seed is dispersed from the mother plant.
- **Secondary dormancy** is **induced** in a mature non-dormant seed that has been exposed to unfavorable conditions for germination (for example prolonged warm, dark or oxygen-poor conditions). It allows seeds to cycle between dormant and non-dormant states in the soil, and is the basis of **annual dormancy cycles** in many soil seed banks (for example, winter annuals that germinate in autumn and are dormant in spring).

**Dormancy is a continuum.** A useful model is the **germination window** (or "thermal window"): as dormancy deepens, the range of temperatures at which seeds can germinate narrows, and as it is relieved, the range widens. In winter annuals, high temperatures are generally prevented from allowing germination in dormant seeds, and dormancy loss widens the window to include lower temperatures.

```mermaid
flowchart TD
    A["Seed maturation on mother plant"] --> B["Primary dormancy established (ABA, DOG1, seed coat)"]
    B --> C["Dispersal and dry storage"]
    C --> D1["After-ripening (dry, weeks to months): dormancy declines"]
    C --> D2["Moist chilling or warm stratification: dormancy declines"]
    D1 --> E["Non-dormant seed (wide germination window)"]
    D2 --> E
    E --> F["Favorable conditions: germination"]
    E --> G["Unfavorable conditions for long periods"]
    G --> H["Secondary dormancy induced (narrow window)"]
    H --> D2
    B --> F2["Favorable conditions but still dormant: no germination"]
```

### Hormonal Control: The ABA/GA Balance

#### Abscisic Acid (ABA)

- **Induces and maintains dormancy** and inhibits germination. ABA synthesis genes (for example **NCED** family, **9-cis-epoxycarotenoid dioxygenase**) are expressed in developing and imbibed dormant seeds.
- **ABA levels** and **ABA sensitivity** both matter. ABA-insensitive mutants (for example *abi1*, *abi3*, *abi4*, *abi5*) have reduced dormancy, and ABA-deficient mutants (for example *aba1*, *aba2*) show reduced dormancy, while enhanced ABA response or reduced ABA catabolism increases dormancy.
- **Catabolism.** ABA is inactivated mainly by **CYP707A** enzymes (8′-hydroxylases). Their expression rises during imbibition in non-dormant seeds, lowering ABA.
- **Signaling.** In the core pathway above, **ABI5** (a bZIP transcription factor) and **ABI3** (a B3-domain transcription factor) activate ABA-responsive genes and repress germination. The **ABA-sensitive** checkpoint can also stop growth shortly after radicle emergence.

#### Gibberellins (GA)

- **Promote germination.** GA-deficient mutants (for example *ga1-3*, which has a defect in an early step of GA biosynthesis) **do not germinate** without applied GA.
- GA acts by promoting **DELLA** protein degradation. In Arabidopsis, **RGL2** (RGA-LIKE 2) is the DELLA protein most important for repressing germination. RGL2 promotes ABA synthesis and ABA-related gene expression, and inhibits GA-induced genes.
- **GA biosynthesis genes** such as ***GA3ox1*** and ***GA3ox2*** (which convert inactive precursors into active GA) are induced by light, cold and after-ripening. **GA2ox** enzymes inactivate GA.
- **Functions of GA in germination.** GA promotes **embryo growth potential** and **weakening of the endosperm and testa** (through expression of cell-wall-loosening enzymes such as expansins, xyloglucan endotransglucosylase/hydrolases and pectin-modifying enzymes). In cereals, GA also induces **α-amylase** synthesis in the aleurone layer (see below).

#### Balance and Sensitivity

The key regulator is the **ratio**:

$$\text{dormancy tendency} \propto \frac{\text{ABA level} \times \text{ABA sensitivity}}{\text{GA level} \times \text{GA sensitivity}}$$

This expression is a conceptual summary, not a measured equation. Real seeds respond non-linearly, and GA and ABA also influence each other's synthesis and signaling. A shift of balance toward GA triggers germination, and a shift toward ABA maintains dormancy.

**Example (illustrative numbers)**

| State | ABA (relative) | GA$_4$ (relative) | Outcome |
| --- | --- | --- | --- |
| Freshly harvested dormant seed, imbibed | 10 | 1 | Remains dormant |
| After-ripened seed, imbibed | 4 | 5 | Germinates |
| *ga1-3* mutant, no GA applied | 4 | 0 | Does not germinate despite low ABA |

**Output**

The results show that dormancy release usually requires **both** lower ABA and higher GA. The third line shows that even with low ABA, absence of GA blocks germination in this mutant. These numbers are hypothetical.

#### Other Hormones

| Hormone | Effect on dormancy and germination |
| --- | --- |
| **Ethylene** | Generally promotes germination, and counteracts ABA effects. Ethylene-insensitive mutants (for example *etr1*) have increased dormancy. In some species ethylene promotes radicle emergence and endosperm weakening [Established in Arabidopsis and several other species; effects vary]. |
| **Brassinosteroids** | Promote germination partly by enhancing GA-independent growth and counteracting ABA. |
| **Auxin** | Promotes dormancy in some contexts. In Arabidopsis, auxin enhances ABA signaling through ARF10 and ARF16 [Established in Arabidopsis]. In cereals, auxin has been linked with pre-harvest sprouting resistance. |
| **Cytokinins** | Generally promote germination, partly by counteracting ABA effects. |
| **Karrikins and strigolactones** | **Karrikins**, compounds in smoke from burned plants, promote germination of many fire-following species and some Arabidopsis seeds through the **KAI2** receptor. **Strigolactones** from host roots stimulate germination of parasitic weeds such as *Striga* and *Orobanche* through related receptors [Established]. |
| **Jasmonates** | Reported to inhibit germination in some conditions, with roles dependent on species. |

### Environmental Regulation of Dormancy and Germination

#### Light

- **Phytochrome-mediated germination (phyB and phyA).** Red light converts phytochrome to Pfr, which promotes germination in light-requiring seeds such as lettuce and Arabidopsis. Far-red reverses the effect (a low-fluence response). **phyA** mediates the very low fluence response and far-red-dependent germination.
- **PIF1** (also called PIL5) is a transcription factor that **represses germination**. It increases expression of genes for **DELLA** proteins (*RGA*, *GAI*), represses GA biosynthesis (reducing *GA3ox1*), and increases ABA synthesis. Light-activated phytochrome causes PIF1 degradation, which allows GA signaling to rise [Established in Arabidopsis].
- **Seeds buried in soil** receive little or no light. Small-seeded species commonly require light, which signals position near the soil surface, and also respond to **R:FR ratio**: under a leaf canopy, far-red-rich light reduces Pfr, which inhibits germination of many species (a sign of shading by competitors).
- **Blue light** inhibits germination in some species (through cryptochromes) and promotes it in others.

#### Temperature

- **Stratification (moist chilling).** Exposure to low temperature promotes expression of GA biosynthesis genes (*GA3ox1*) and ABA catabolism genes (*CYP707A*), and changes chromatin at dormancy genes [Established in Arabidopsis]. Typical durations range from days to months depending on species and dormancy depth. For example, many temperate trees (beech, apple) need several weeks or months of moist chilling.
- **Warm stratification** is required in some species with morphophysiological dormancy.
- **Alternating temperatures** break dormancy in many species, and the **temperature range** for germination is set by cardinal temperatures (below).
- **High temperature** can induce **thermoinhibition** (failure to germinate above a threshold temperature), which in lettuce involves ABA synthesis (*NCED4*) and reduced GA synthesis. Thermoinhibition can be released by treatments such as priming.

**Thermal time model.** The speed of germination of a non-dormant seed population depends on temperature in a predictable way between a **base temperature** ($T_b$) and an **optimum**. Below the optimum, germination follows the **thermal time** model:

$$\theta_T = (T - T_b)\,t_g$$

where $\theta_T$ is the thermal time needed for a given fraction $g$ of the seed population to germinate (in °C·days or °C·hours), $T$ is the temperature, and $t_g$ is the time to reach that fraction. The germination rate is $1/t_g = (T - T_b)/\theta_T$.

**Example (illustrative values)**

A seed lot has $T_b = 2$ °C and a thermal time of $\theta_T(50) = 60$ °C·days for 50% germination.

- At $T = 12$ °C: $t_{50} = 60/(12-2) = 6.0$ days.
- At $T = 22$ °C: $t_{50} = 60/(22-2) = 3.0$ days.

**Output**

Doubling the effective temperature above the base (from 10 to 20 °C above $T_b$) halves the time to 50% germination. The model applies only between $T_b$ and the optimum, and only for non-dormant seeds. The values here are hypothetical.

#### Water

- **Imbibition** follows a **triphasic** pattern (see below). Germination requires that the seed's water potential be above a **base water potential** ($\Psi_b$), which differs among seeds in a population.
- The **hydrotime model** describes this:

$$\theta_H = (\Psi - \Psi_b(g))\,t_g$$

where $\theta_H$ is the hydrotime constant (in MPa·h), $\Psi$ is the water potential of the medium, and $\Psi_b(g)$ is the base water potential for the seeds in fraction $g$ of the population. **Hydrothermal time** models combine temperature and water potential.

**Example (illustrative values)**

A seed lot has $\theta_H = 40$ MPa·h and $\Psi_b(50) = -1.0$ MPa.

- At $\Psi = -0.2$ MPa: $t_{50} = 40/(-0.2 - (-1.0)) = 40/0.8 = 50$ h.
- At $\Psi = -0.8$ MPa: $t_{50} = 40/(-0.8 + 1.0) = 40/0.2 = 200$ h.

**Output**

A drier medium (more negative $\Psi$) delays germination (200 h compared to 50 h). If $\Psi \le \Psi_b(50)$, which is $-1.0$ MPa here, the median seed does not germinate. The numbers are hypothetical.

#### Nitrate

Nitrate in soil promotes germination of many species, and may serve as a signal of nutrient-rich, disturbed soil. In Arabidopsis, nitrate reduces dormancy partly through lowered ABA levels (increased *CYP707A2* expression) and the transporter and sensor NRT1.1 [Established in Arabidopsis; mechanisms are species-dependent].

#### Oxygen, Fire, Smoke and Other Cues

- **Oxygen.** Germination needs aerobic respiration (or limited anaerobic metabolism in some wetland species such as rice). Seeds buried deeply or waterlogged may be restricted by low oxygen.
- **Smoke and heat.** Fire-adapted species (for example many Mediterranean and Australian shrubs) respond to smoke (karrikins) and heat shocks that crack hard coats.
- **Allelopathic compounds**, fruit-pulp inhibitors and **salinity** can also inhibit germination.
- **Gut passage** by animals removes pulp and scarifies seed coats, which can promote germination.

### After-Ripening

**After-ripening** is the gradual loss of primary dormancy during **dry storage** at room temperature, with a time scale of weeks to months for many species. It occurs at low seed moisture (about 5 to 15% water content, typically), where metabolism is very limited.

Mechanisms proposed (several of which are active research areas):

- **Oxidation (ROS) and non-enzymatic changes.** ROS can oxidize stored mRNAs and proteins and may break down inhibitors. Dry after-ripening is accelerated by higher temperatures, humidity and oxygen, within limits [Established that these factors alter rates; the exact chemistry is under study].
- **Changes in transcript and protein stores,** including oxidation of specific stored mRNAs and selective degradation [Unverified: the exact targets vary between studies].
- **Changes in ABA and GA signaling sensitivity,** with seeds becoming more responsive to GA and less to ABA after imbibition.
- **Epigenetic and chromatin changes** in dormancy genes such as *DOG1* [Established as correlated; the causal mechanisms are still being defined].

After-ripened seeds can survive for a variable time, and storage conditions influence both dormancy loss and **seed longevity** (viability).

**Example (qualitative)**

| Dry storage (room temperature) | Germination of fresh Arabidopsis seeds in light, 22 °C |
| --- | --- |
| 0 weeks | Very low |
| 4 weeks | Low to moderate |
| 12 weeks | Moderate to high |
| 24 weeks | High |

**Output**

Germination increases progressively with after-ripening time, reflecting a gradual decline in dormancy rather than an abrupt switch. The speed depends on accession and conditions.

### Molecular Regulators of Dormancy Depth

#### DOG1

- ***DELAY OF GERMINATION 1* (*DOG1*)** is a major regulator of seed dormancy in Arabidopsis. Higher DOG1 protein levels in the seed produce deeper dormancy, and *dog1* mutants lack dormancy.
- DOG1 acts together with **ABA signaling**: it **requires** PP2C phosphatases (AHG1 and AHG3) to promote dormancy, and the physiological role is linked to inhibition of these phosphatases [Established in Arabidopsis; the full molecular function remains partly unresolved].
- *DOG1* expression is controlled by temperature during seed maturation and by chromatin regulators. It is conserved in other species, including some crops, where DOG1-like genes have been associated with dormancy.

#### Other Examples of Regulators

| Gene or factor | Role |
| --- | --- |
| **ABI3, ABI4, ABI5** | ABA-signaling transcription factors that maintain dormancy and arrest after germination |
| **RGL2** (DELLA) | Main DELLA repressor of germination in Arabidopsis |
| **PIF1/PIL5** | Light-regulated repressor of germination |
| **SPATULA (SPT)** | bHLH factor that represses germination in the dark and cold, partly by regulating GA response genes |
| **MFT (MOTHER OF FT AND TFL1)** | FT-like gene that integrates ABA and GA signals, and in wheat is associated with pre-harvest sprouting resistance (an example of a gene family that functions in both flowering and seed biology) [Established in wheat and Arabidopsis] |
| **Histone modifiers** (for example H3K27me3 and H3K4me3 at *DOG1* and *ABI* loci) | Chromatin control of dormancy and germination [Established in Arabidopsis] |
| **HUB1/HUB2** (histone H2B monoubiquitination enzymes) | Required for normal dormancy through regulation of chromatin at dormancy genes |
| **Small RNAs** (for example miR156, miR159) | Contribute to hormone signaling and maturation phases [Unverified in some species] |

### The Process of Germination

#### Triphasic Water Uptake

Water uptake of a seed over time follows three phases:

| Phase | Name | Characteristics |
| --- | --- | --- |
| **Phase I** | **Imbibition** | Rapid water uptake from physical processes (also in dead seeds). Membranes are leaky at first and then repair. Respiration begins quickly. Solute leakage occurs. |
| **Phase II** | **Plateau** (lag phase) | Water content is stable. **Metabolic reactivation**: mitochondrial repair, resumption of respiration and protein synthesis (from stored mRNAs and newly transcribed ones), DNA repair, mobilization of reserves begins. **Dormancy is imposed or released** during this phase, because dormant and non-dormant seeds both complete it, but only the non-dormant ones continue. |
| **Phase III** | **Radicle emergence** and post-germination growth | Water uptake rises again as cells expand. The radicle protrudes through the coverings. Cell elongation (not yet division) in the radicle drives emergence. Only germinating seeds enter this phase. Dead or dormant seeds do not. |

```mermaid
flowchart LR
    A["Dry seed"] --> B["Phase I: Rapid imbibition (physical)"]
    B --> C["Phase II: Plateau, metabolic reactivation, dormancy checkpoint"]
    C -->|"Non-dormant, favorable"| D["Phase III: Radicle emergence = germination complete"]
    C -->|"Dormant or unfavorable"| E["Arrest in Phase II"]
    D --> F["Post-germination growth: reserve mobilization, seedling establishment"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-labelledby="tt td">
<title id="tt">Triphasic water uptake during germination (svg_diagram)</title>
<desc id="td">Schematic curves of seed water content versus time. A rapid rise (phase I), a plateau (phase II), and a second rise (phase III) for germinating seeds; dormant seeds stay on the plateau. Schematic only.</desc>
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Triphasic water uptake during germination (svg_diagram)</text>
<line x1="70" y1="300" x2="600" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="60" x2="70" y2="300" stroke="currentColor" stroke-width="1.5" />
<text x="335" y="338" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Time after start of imbibition</text>
<text x="24" y="180" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor" transform="rotate(-90 24 180)">Seed water content</text>
<line x1="190" y1="60" x2="190" y2="300" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<line x1="400" y1="60" x2="400" y2="300" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<text x="130" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Phase I</text>
<text x="295" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Phase II</text>
<text x="500" y="76" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Phase III</text>
<path d="M70 290 C100 200 150 160 190 150 C260 142 330 140 400 138 C440 130 480 100 560 88" fill="none" stroke="#2b6cb0" stroke-width="2.5" />
<path d="M400 138 C470 138 540 136 590 135" fill="none" stroke="#c53030" stroke-width="2.5" stroke-dasharray="6 4" />
<text x="520" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#2b6cb0">Germinating seed</text>
<text x="500" y="156" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#c53030">Dormant seed</text>
<text x="400" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">radicle emergence</text>
<text x="320" y="364" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Schematic only: shapes and timings are illustrative, not measured data.</text>
</svg>

#### Mechanisms of Radicle Emergence

Radicle emergence requires that the **growth potential of the embryo** exceeds the **restraint of the covering tissues** (endosperm and testa). This is the **"push versus pull"** balance:

$$\text{germination occurs when}\quad P_{\text{embryo}} > R_{\text{coverings}}$$

where $P_{\text{embryo}}$ is the force of embryo expansion (from turgor and wall loosening in the radicle) and $R_{\text{coverings}}$ is the mechanical resistance of the surrounding tissues. This equation is a conceptual summary.

- **Embryo growth potential** increases through cell-wall loosening in the radicle and hypocotyl (expansins, XTHs), and GA and ethylene enhance this.
- **Endosperm weakening.** In species with a distinct endosperm (for example tomato, coffee, Arabidopsis micropylar endosperm), enzymes such as **endo-β-mannanases**, expansins, **β-1,3-glucanases**, and pectin methylesterases weaken the **micropylar** endosperm cap. ABA inhibits weakening, and GA and ethylene promote it.
- **Seed coat rupture.** In Arabidopsis, germination occurs in **two steps**: first, testa rupture, then endosperm rupture, followed by radicle emergence.
- **Cell elongation, not division, drives radicle emergence.** Cell division begins after emergence. Treatments that inhibit division (for example with some inhibitors) do not necessarily block radicle protrusion [Established in several species].

#### Metabolic Events in Phase II

- **Respiration and energy.** Mitochondria are repaired and resume ATP synthesis. In the first hours, seeds produce ATP partly by fermentation, with oxidative phosphorylation increasing as oxygen reaches tissues.
- **Protein synthesis.** Early translation uses **stored mRNAs** (long-lived transcripts made during maturation), and later translation also uses newly transcribed mRNAs. Inhibitors of transcription can delay but not always prevent germination in early stages, which shows the role of stored mRNAs [Established in several species].
- **DNA repair** takes place, as seeds in storage accumulate damage.
- **Reserve mobilization** starts, supplying carbon and nitrogen to the growing embryo (see below).
- **Reactive oxygen species** are produced in controlled amounts, and ROS signaling contributes to dormancy release and endosperm weakening. High levels cause damage, and so antioxidant systems (for example glutathione, ascorbate, catalase) are important.
- **Nitric oxide (NO)** promotes dormancy release in some species and acts partly through ABA catabolism and protein modification [Established in Arabidopsis and cereals; the pathway details are debated].

### Mobilization of Reserves

Seeds store carbohydrates (starch, hemicellulose), lipids (oils) and proteins in different tissues, depending on species. These are mobilized after germination to feed the seedling until it can photosynthesize.

| Reserve | Storage site | Mobilization |
| --- | --- | --- |
| **Starch** | Endosperm (cereals) or cotyledons (for example pea) | **α-amylase** and **β-amylase** convert starch to maltose and glucose. |
| **Lipids (triacylglycerols)** | Cotyledons or endosperm (for example castor bean, sunflower, Arabidopsis) | **Lipases** release fatty acids, which are broken down by **β-oxidation** in **peroxisomes** and converted to sugars through the **glyoxylate cycle** and **gluconeogenesis**. |
| **Proteins** | Protein storage vacuoles | **Proteases** release amino acids for use in seedling growth. |
| **Phytate** | Protein storage vacuoles | **Phytase** releases phosphate, inositol and minerals. |
| **Cell wall polysaccharides** | Endosperm (for example date palm, coffee, fenugreek) | **Mannanases** and related enzymes. |

#### Cereal Aleurone Layer: A Model of GA Action

In barley and wheat grains:

1. The **embryo** produces **GA** after imbibition (in some views, GA is also made in the scutellum).
2. GA diffuses to the **aleurone layer**, a living tissue surrounding the starchy endosperm.
3. GA binds GID1 in aleurone cells, which leads to DELLA (SLR1 in rice, SLN1 in barley) degradation.
4. This activates the transcription factor **GAMYB**, which activates genes for **α-amylase** and **proteases**.
5. These enzymes are secreted into the starchy endosperm, where starch is degraded to sugars that feed the embryo.
6. **ABA** antagonizes this response, which contributes to dormancy and to resistance to pre-harvest sprouting.

```mermaid
flowchart TD
    A["Imbibition of cereal grain"] --> B["Embryo (scutellum) releases GA"]
    B --> C["GA binds GID1 in aleurone cells"]
    C --> D["DELLA (SLN1/SLR1) degraded"]
    D --> E["GAMYB activated"]
    E --> F["alpha-amylase and protease genes expressed, enzymes secreted"]
    F --> G["Starch and protein in endosperm digested"]
    G --> H["Sugars and amino acids absorbed by embryo via scutellum"]
    I["ABA"] -. antagonizes .-> E
```

**Example (classic bioassay concept: barley half-seed assay)**

Barley grains are cut so the embryo is removed. The endosperm half-seeds are incubated with or without GA, with or without ABA.

| Treatment | α-amylase secreted |
| --- | --- |
| No hormone | Low |
| GA | High |
| GA + ABA | Reduced |

**Output**

The embryo-less half-seed responds to GA by secreting α-amylase, and ABA counteracts this effect. This shows the aleurone layer as a GA-responsive tissue and ABA as an antagonist. The assay has been used as a bioassay for gibberellin activity.

### Germination Metrics and Seed Quality

| Metric | Definition |
| --- | --- |
| **Germination percentage (final)** | Number of germinated seeds divided by total seeds, times 100. Germination is typically scored as **visible radicle emergence**. |
| **Germination rate or speed** | Reciprocal of time (for example $1/t_{50}$) or a germination index. |
| **$t_{50}$ (or $T_{50}$)** | Time to reach 50% of final germination. |
| **Uniformity** | Spread of germination times (for example $t_{90} - t_{10}$). |
| **Viability** | Capacity to germinate (can be tested with **tetrazolium** staining: living tissues reduce colorless tetrazolium salt to red formazan). |
| **Vigor** | Seed's performance under stress or non-ideal conditions. |
| **Longevity** | Time seeds survive in storage while viable. |

**Example (calculation)**

A sample of 100 seeds shows the following cumulative germination: day 1: 0; day 2: 10; day 3: 40; day 4: 65; day 5: 80; day 6: 85; day 7: 85.

- **Final germination** = 85%.
- 50% of the **final** value is 42.5. By linear interpolation between day 3 (40) and day 4 (65), $t_{50} = 3 + (42.5 - 40)/(65 - 40) = 3.1$ days.
- Germination rate based on $t_{50}$: $1/3.1 \approx 0.32$ day$^{-1}$.

**Output**

The seed lot has 85% germination, with a median germination time of about 3.1 days. Some definitions use 50% of the total number of seeds (which would be 50 seeds in this example, giving $t_{50} = 3 + (50-40)/25 = 3.4$ days). The reference should be stated clearly in a study.

### Seed Treatments and Applications

| Treatment | Purpose | Notes |
| --- | --- | --- |
| **Stratification** | Break physiological dormancy | Moist, cold (typically 2 to 5 °C) for weeks to months, depending on species |
| **Scarification** | Break physical dormancy | Mechanical abrasion, acid or hot water, to open the water-impermeable coat |
| **Gibberellic acid (GA$_3$) treatment** | Promote germination of dormant seeds | Concentrations in the range of tens to hundreds of µM are commonly used in research, and optimum values vary by species |
| **Smoke water or karrikinolide (KAR$_1$)** | Promote germination of fire-following species | Also used in restoration |
| **Potassium nitrate (KNO$_3$)** | Promote germination (often used in seed testing for some species) | Standard in some seed-testing protocols |
| **Priming** | Controlled partial hydration, so Phase II events occur, followed by re-drying. This gives faster and more uniform germination after sowing. | **Osmopriming** (for example with polyethylene glycol), **hydropriming**, **halopriming**. Primed seeds may have shorter storage life [Established in many crops]. |
| **Seed coating and pelleting** | Add nutrients, protectants, or alter seed size | Used in horticulture and agriculture |
| **Dry heat or after-ripening** | Accelerate dormancy loss in some crops | Conditions must avoid damaging seeds |
| **Cryopreservation and seed banks** | Long-term conservation (for example the Svalbard Global Seed Vault, and the Millennium Seed Bank) | Orthodox seeds tolerate drying and freezing |

#### Orthodox, Recalcitrant and Intermediate Seeds

- **Orthodox seeds** (most crop and wild species) tolerate desiccation to low water content and can be stored at low temperature.
- **Recalcitrant seeds** (for example many tropical trees such as cocoa and rubber, and some aquatic plants) are shed with high water content, are sensitive to drying, and usually have little or no dormancy. They have a short storage life.
- **Intermediate seeds** (for example coffee, papaya) tolerate partial drying but are sensitive to cold storage.
- **Vivipary** (germination while still on the mother plant, as in mangrove) is an extreme example of seeds that lack dormancy. In crops, pre-harvest sprouting is a related problem, with a milder form.

### Agricultural and Ecological Context

- **Pre-harvest sprouting (PHS):** In wheat, barley and rice, low dormancy leads to sprouting in the ear during wet weather, which activates α-amylase and reduces quality (for example low "falling number" values in wheat, which is an index of α-amylase activity). Breeding uses genes such as *MFT* (*TaMFT*), *PM19* and *Phs1* and loci affecting ABA sensitivity, and the seed coat color gene *R*. Red-grained wheat tends to be more dormant than white-grained wheat, because the pigments are linked to dormancy-regulating pathways (*Tamyb10*) [Established in wheat; details vary by cultivar].
- **Weed seed banks:** Persistent seed banks sustain weed populations. Management practices consider dormancy cycles, depth of burial and soil disturbance.
- **Domestication:** Reduced dormancy was selected in many crops, for uniform germination.
- **Restoration ecology:** Knowing dormancy classes and treatments allows reliable propagation of native species.
- **Climate change:** Warmer conditions may reduce the chilling that many species need, altering the timing of germination and seedling survival [Inference, based on models and observational data].
- **Parasitic weeds:** Strigolactone-triggered germination of *Striga* is exploited in strategies such as "suicidal germination" (stimulating germination in the absence of a host) [Established as a concept; field application is still developing].

### Experimental Approaches

#### Standard Germination Assay (Arabidopsis)

**Example (typical protocol, adapt to equipment and genotype)**

1. **Seed batches.** Compare seeds from plants grown together and harvested at the same time. Record harvest date and storage conditions, because dormancy changes with after-ripening.
2. **Sterilization.** Surface-sterilize seeds (for example with ethanol and bleach solutions, followed by sterile water washes).
3. **Sowing.** Sow on 0.5× Murashige and Skoog (MS) agar, or on filter paper wetted with water, in plates. Use at least 50 to 100 seeds per genotype and treatment, in 3 or more replicate plates.
4. **Treatment.** For example, (a) no stratification, (b) 3 to 4 days at 4 °C in darkness, (c) addition of ABA (for example 0.5 to 5 µM) or GA biosynthesis inhibitor paclobutrazol (for example 1 to 10 µM) to test hormone sensitivity.
5. **Incubation.** Transfer to a growth chamber at about 22 °C with white light (for example 16 h light / 8 h dark, about 100 µmol m$^{-2}$ s$^{-1}$), or constant light or darkness, depending on the question.
6. **Scoring.** Count seeds with visible radicle emergence once or twice daily for 5 to 7 days (or longer for dormant seeds). Plot cumulative germination.
7. **Analysis.** Compute final germination percentage and $t_{50}$. Compare genotypes with an appropriate test (for example a generalized linear model for proportions).

**Output (qualitative expected pattern)**

| Genotype or condition | Germination (light, 22 °C) |
| --- | --- |
| Wild type, freshly harvested, no stratification | Low |
| Wild type, after 3 d stratification | High |
| Wild type, after-ripened | High |
| *dog1* | High even when fresh (reduced dormancy) |
| *ga1-3* | None unless GA is applied |
| *abi5* | Higher germination on ABA than wild type |
| *pif1* | Germination in the dark |
| *ga1-3 rgl2* | Partial rescue (germinates without GA) |
| Wild type on 1 to 5 µM ABA | Reduced and delayed |

Magnitudes vary by seed batch, conditions and allele, so this table shows direction only.

#### Other Standard Tools

- **Hormone measurement.** Liquid chromatography-mass spectrometry (LC-MS) for ABA and GA levels in dry and imbibed seeds.
- **Expression analysis.** qRT-PCR and RNA-seq time courses of *NCED*, *CYP707A*, *GA3ox*, *DOG1*, *ABI5*, *RGL2*.
- **Reporter lines.** GUS or fluorescent protein reporters for tissue-specific expression (for example in the endosperm vs. embryo).
- **Tissue-specific manipulation.** Dissection of embryo and endosperm, and seed coat removal (testa-removal or "naked embryo" assays).
- **Genetics.** Mutant screens (for example for ABA-insensitivity), QTL and GWAS analyses of natural variation, and CRISPR editing of dormancy genes.
- **Seed testing.** Tetrazolium test, controlled deterioration tests, and standard laboratory germination tests (for example following rules published by international seed testing bodies).
- **Mechanical measurement.** Puncture force or micropylar endosperm resistance measurements.

### Worked Examples

#### Example 1: Predicting a Mutant Phenotype

An Arabidopsis plant has a null mutation in *GA3ox1* and *GA3ox2* (late GA biosynthesis steps).

**Output:** The seeds would be unable to produce bioactive GA$_4$ and would remain dormant (no germination) in conditions that normally promote germination, until GA is supplied. This behavior resembles *ga1-3*, which is blocked early in GA biosynthesis. Light and cold would not rescue because they act upstream of GA synthesis.

#### Example 2: Interpreting a Light-Requiring Seed

A small-seeded weed species germinates well on the soil surface but poorly when buried 5 cm deep, even with adequate moisture and temperature.

**Output:** The pattern suggests a **light requirement** mediated by phytochrome, which indicates that the seeds use light as a cue of position. In the dark, PIF1 remains stable and represses GA biosynthesis, and ABA remains relatively high. The pattern should be confirmed by testing red and far-red light treatments, as in the red/far-red reversibility assay.

#### Example 3: Pre-Harvest Sprouting in Wheat

A wheat variety shows sprouted grains in the ear after a wet period just before harvest, while a neighboring variety does not.

**Output:** The sprouting variety likely has **lower grain dormancy** (lower ABA content or sensitivity, or higher GA responsiveness) and is therefore prone to germinating on the ear. Breeders may select for alleles associated with greater dormancy (for example certain *MFT* or *Phs1* alleles, or red grain color), while balancing the risk of excessive dormancy that would delay crop establishment.

#### Example 4: Calculating Hydrotime

A seed lot has $\theta_H = 30$ MPa·h and $\Psi_b(50) = -0.9$ MPa. At $\Psi = -0.3$ MPa:

$$t_{50} = \frac{\theta_H}{\Psi - \Psi_b(50)} = \frac{30}{-0.3 - (-0.9)} = \frac{30}{0.6} = 50\ \text{h}$$

**Output:** About 50 h are needed to reach 50% germination. At $\Psi = -0.9$ MPa, the denominator is zero and the median seed would not germinate. The values are hypothetical.

#### Example 5: Choosing a Dormancy-Breaking Treatment

Seeds of a legume (Fabaceae) imbibe no water after 48 h, even though they are viable.

**Output:** The lack of water uptake suggests **physical dormancy** (water-impermeable seed coat). **Scarification** (for example gentle sanding, a short soak in hot water, or brief acid treatment, with the conditions tailored to the species) would be the first treatment to test. Stratification alone would not help, because the problem is the coat, not the embryo's physiology.

#### Example 6: Secondary Dormancy

A winter-annual seed bank sample is non-dormant in autumn, germinates well in the cool, and then is kept in warm, moist, dark conditions for several months.

**Output:** The seeds are likely to enter **secondary dormancy** (a narrower germination window) in response to prolonged warm conditions, which matches the annual dormancy cycle seen in many winter annuals. Cold in the following winter can re-relax dormancy.

### Checkpoints

Try answering each before reading the answer.

1. **What is the difference between dormancy and quiescence?**

   *Answer:* A dormant seed will not germinate even in favorable conditions because of an internal block. A quiescent seed fails to germinate only because conditions (for example water or temperature) are unsuitable.
2. **Which hormones mainly promote dormancy and germination, and how does their balance work?**

   *Answer:* ABA promotes dormancy and GA promotes germination. The balance of levels and sensitivities determines the state.
3. **How does phytochrome promote germination in Arabidopsis?**

   *Answer:* Active Pfr promotes degradation of PIF1, which relieves repression of GA biosynthesis and weakens ABA-promoting effects, so GA signaling rises.
4. **What are the three phases of water uptake?**

   *Answer:* Phase I rapid imbibition, phase II plateau with metabolic reactivation (the dormancy checkpoint), and phase III radicle emergence and growth.
5. **What is germination, operationally, and what follows it?**

   *Answer:* Visible radicle emergence through the covering tissues. Post-germination growth and reserve mobilization follow.
6. **How does GA promote α-amylase production in cereals?**

   *Answer:* GA from the embryo acts on aleurone cells, causing DELLA degradation and activation of GAMYB, which induces α-amylase and protease genes.
7. **Why is seed dormancy a "continuum"?**

   *Answer:* Dormancy depth changes the range of conditions in which germination can occur (the germination window), which widens as dormancy is relieved and narrows as it deepens.
8. **Which dormancy class would be relieved by scarification?**

   *Answer:* Physical dormancy (water-impermeable coat).
9. **What does the thermal time model say about temperature and germination rate?**

   *Answer:* Between the base temperature and the optimum, germination rate rises linearly with temperature above $T_b$, and the thermal time to germination is constant.

If any answer felt unclear, return to the prerequisites: hormone signaling for questions 2 and 6, photoreceptors for question 3, seed structure for questions 5 and 8.

### Common Misconceptions

- **"A seed that does not germinate is dead."** It may be dormant or quiescent. Viability tests (for example tetrazolium) distinguish living from dead seeds.
- **"Dormancy is a flaw."** It is an adaptive trait that spreads germination in time and space, even though it may be a nuisance in crop production.
- **"Germination means the seedling has emerged from the soil."** Germination in the strict sense ends with radicle emergence. Seedling emergence and establishment follow.
- **"Water uptake alone proves germination is under way."** Phase I occurs even in dead seeds. Only entry into phase III (radicle emergence) marks germination.
- **"ABA and GA each work alone."** They interact through multiple feedbacks, and many other signals (light, temperature, nitrate, ethylene, ROS) feed into the balance.
- **"After-ripening requires water."** After-ripening takes place in dry seeds, with metabolism essentially halted, though it depends on temperature and humidity within limits.
- **"All seeds need light to germinate."** Many species germinate in the dark, some are inhibited by light, and many have no light requirement.
- **"Cell division drives radicle emergence."** Cell elongation drives radicle protrusion, and cell division starts afterward in many species.
- **"Stratification is a universal treatment."** It is effective for many physiologically dormant species but is useless for physical dormancy, and may need warm phases for morphophysiological dormancy.

### Conclusion

Seed dormancy and germination form a regulated decision system that decides when a new plant begins its life. Dormancy is established during seed maturation under the control of ABA, DOG1 and related regulators, and is shaped by the seed coat and endosperm. It is gradually relieved by after-ripening, stratification, light, nitrate and other cues, mainly through a shift of the **ABA/GA balance** toward GA. Germination proceeds through imbibition, metabolic reactivation and a dormancy checkpoint in phase II, and ends with radicle emergence when embryo growth potential exceeds the restraint of the coverings. Afterward, reserves are mobilized, as in the GA-triggered α-amylase response of the cereal aleurone. Quantitative models (thermal time, hydrotime) and standardized assays allow dormancy and germination to be measured, and understanding these controls supports applications in crop production, weed management, conservation and restoration.

**Key Points**

- Dormancy is an **internal** block to germination of viable seeds, distinct from **quiescence** (an external limitation).
- Five dormancy classes (physiological, morphological, morphophysiological, physical and combinational) require different release treatments.
- **ABA** promotes and **GA** opposes dormancy, and hormone **sensitivity** matters as well as levels. **DELLA** (RGL2), **PIF1**, **ABI5** and **DOG1** are key regulators in Arabidopsis.
- Light (phytochrome), temperature (stratification, thermoinhibition), nitrate, smoke (karrikins) and after-ripening alter the ABA/GA balance.
- Germination has three water-uptake phases, and ends with **radicle emergence**, which depends on embryo growth potential exceeding the restraint of the endosperm and testa.
- GA-induced **α-amylase** in the cereal aleurone mobilizes starch reserves.
- Thermal time and hydrotime models predict germination timing, and seed treatments such as priming, scarification and stratification are widely used.

**Related Topics**

- Abscisic acid biosynthesis, catabolism and signaling
- Gibberellin biosynthesis and DELLA-mediated signaling
- Phytochromes and light-regulated development
- Seed development, embryogenesis and desiccation tolerance
- Seedling establishment, de-etiolation and photomorphogenesis
- Reserve mobilization and the glyoxylate cycle
- Karrikin and strigolactone signaling
- Seed banks, longevity and conservation biology
- Pre-harvest sprouting and cereal breeding
- Epigenetic regulation of seed traits
- Bud dormancy and perennial plant seasonality