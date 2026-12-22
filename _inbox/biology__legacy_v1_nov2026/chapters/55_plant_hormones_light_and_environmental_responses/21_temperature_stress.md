## Temperature Stress

<syllabot_broad_topic/>

Temperature governs the rate of every biochemical reaction, the physical state of every membrane, and the folding state of every protein in a plant. Because plants are sessile and mostly poikilothermic, they cannot move away from thermal extremes. They have evolved sensing, signaling, and protective systems that operate across three regimes: chilling (cold above freezing), freezing (ice formation), and heat. This reference covers thermal physiology, damage mechanisms, temperature perception, the cold acclimation and heat shock response networks, hormone and light interactions, reproductive vulnerability, adaptive strategies, quantitative methods, and applications in agriculture.

**Key Points**

- Temperature stress has three damage regimes: chilling injury (membrane and photosynthetic dysfunction without ice), freezing injury (extracellular ice and cellular dehydration), and heat injury (protein denaturation, membrane leakiness, and metabolic imbalance).
- Plants acclimate. Prior exposure to mild cold (cold acclimation) or moderate heat (acquired thermotolerance) induces protective programs that raise survival at more extreme temperatures.
- Cold acclimation in *Arabidopsis* centers on the ICE1–CBF–COR transcriptional cascade, supplemented by CBF-independent pathways.
- Heat tolerance centers on heat shock factors (HSFs) and heat shock proteins (HSPs), with HSFA1 as the master regulator and HSFA2 as a key factor in sustained response and memory.
- Plants have several thermosensing mechanisms: membrane fluidity changes, Ca²⁺ channels, phytochrome B (phyB), the ELF3 clock protein, H2A.Z-containing nucleosomes, and RNA structure. Each is context-dependent, and the primary cold sensor in plants remains unresolved.
- Reproductive tissues (pollen, anthers, ovules, early grain) are generally more temperature-sensitive than vegetative tissues.
- Hormones (ABA, ethylene, jasmonate, brassinosteroid, gibberellin, auxin, cytokinin, salicylic acid) modulate temperature responses, and light quality and the circadian clock gate them.
- Reactive oxygen species (ROS) are both damaging byproducts and signals under all temperature extremes.
- Crop improvement combines genetics (e.g., *COLD1*, *TT1*), agronomy (sowing date, frost protection, irrigation), and post-harvest management (avoiding chilling injury in stored tropical produce).

---

### Thermal Physiology Fundamentals

#### Temperature Dependence of Reaction Rates

Enzyme-catalyzed reaction rates rise with temperature until protein denaturation dominates. Two standard descriptors apply.

The **temperature coefficient** $Q_{10}$ is the factor by which a rate increases for a 10 °C rise:

$$Q_{10} = \left(\frac{R_2}{R_1}\right)^{\frac{10}{T_2 - T_1}}$$

where $R_1$ and $R_2$ are rates measured at temperatures $T_1$ and $T_2$ (in °C).

The **Arrhenius equation** describes the rate constant $k$ in terms of activation energy $E_a$:

$$k = A\,e^{-E_a/(RT)}$$

where $A$ is the pre-exponential factor, $R$ is the gas constant, and $T$ is absolute temperature (K).

| Process | Typical $Q_{10}$ (approximate) | Implication |
| --- | --- | --- |
| Dark respiration | ~2 | Rises steadily with temperature, which can erode net carbon gain in warm nights |
| Rubisco carboxylation | ~1.5–2.5 | Rate rises with temperature, but substrate specificity for CO₂ declines |
| Photochemical reactions (light capture) | ~1 | Nearly temperature-independent, so cold limits downstream enzymatic sinks, not light capture |
| Circadian period | ~1 (temperature compensation) | The clock keeps time across the physiological range |

[Inference] Exact $Q_{10}$ values vary with species, tissue, and the temperature range examined.

#### Cardinal Temperatures and Thermal Performance

Most plant processes follow an asymmetric performance curve defined by three cardinal temperatures: a minimum ($T_{min}$) below which the process stops, an optimum ($T_{opt}$) where it peaks, and a maximum ($T_{max}$) above which it fails. The decline above $T_{opt}$ is usually steeper than the rise below it, because heat damage accelerates nonlinearly.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img" aria-label="Thermal performance curve and temperature stress zones (svg_diagram)" font-family="sans-serif" font-size="12">
<title>Thermal Performance Curve and Temperature Stress Zones (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Thermal Performance Curve and Temperature Stress Zones (svg_diagram)</text>
<rect x="60" y="50" width="100" height="290" fill="#5dade2" fill-opacity="0.25" />
<rect x="160" y="50" width="120" height="290" fill="#85c1e9" fill-opacity="0.18" />
<rect x="360" y="50" width="100" height="290" fill="#58d68d" fill-opacity="0.18" />
<rect x="510" y="50" width="100" height="290" fill="#f5b041" fill-opacity="0.22" />
<rect x="610" y="50" width="50" height="290" fill="#e74c3c" fill-opacity="0.22" />
<line x1="60" y1="50" x2="60" y2="340" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="340" x2="680" y2="340" stroke="currentColor" stroke-width="1.5" />
<text x="22" y="195" transform="rotate(-90 22 195)" text-anchor="middle" fill="currentColor">Relative performance (growth or photosynthesis)</text>
<text x="360" y="384" text-anchor="middle" fill="currentColor">Leaf temperature (°C)</text>
<text x="60" y="358" text-anchor="middle" fill="currentColor">-10</text>
<text x="160" y="358" text-anchor="middle" fill="currentColor">0</text>
<text x="260" y="358" text-anchor="middle" fill="currentColor">10</text>
<text x="360" y="358" text-anchor="middle" fill="currentColor">20</text>
<text x="460" y="358" text-anchor="middle" fill="currentColor">30</text>
<text x="560" y="358" text-anchor="middle" fill="currentColor">40</text>
<text x="660" y="358" text-anchor="middle" fill="currentColor">50</text>
<text x="110" y="66" text-anchor="middle" fill="currentColor" font-size="11" font-weight="bold">Freezing</text>
<text x="220" y="66" text-anchor="middle" fill="currentColor" font-size="11" font-weight="bold">Chilling</text>
<text x="410" y="66" text-anchor="middle" fill="currentColor" font-size="11" font-weight="bold">Optimal</text>
<text x="560" y="66" text-anchor="middle" fill="currentColor" font-size="11" font-weight="bold">Heat stress</text>
<text x="635" y="66" text-anchor="middle" fill="currentColor" font-size="11" font-weight="bold">Lethal</text>
<line x1="210" y1="300" x2="210" y2="340" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="410" y1="90" x2="410" y2="340" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="580" y1="300" x2="580" y2="340" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="204" y="312" text-anchor="end" fill="currentColor" font-size="11">T_min</text>
<text x="416" y="312" text-anchor="start" fill="currentColor" font-size="11">T_opt</text>
<text x="588" y="312" text-anchor="start" fill="currentColor" font-size="11">T_max</text>
<path d="M210 340 C 280 330 340 100 410 90 C 480 82 545 190 580 340" fill="none" stroke="currentColor" stroke-width="3" />
<text x="360" y="406" text-anchor="middle" fill="currentColor" font-size="11">Schematic only: cardinal temperatures differ by species, process, and acclimation state</text>
</svg>

#### Thermal Time and Phenology

Development rate in many crops tracks accumulated heat rather than calendar time. Growing degree days (GDD) are calculated as:

$$\text{GDD} = \sum_{d=1}^{n} \max\left(0,\ \frac{T_{max,d} + T_{min,d}}{2} - T_{base}\right)$$

where $T_{base}$ is the species-specific base temperature below which development ceases. Common refinements cap $T_{max}$ at an upper threshold and floor $T_{min}$ at $T_{base}$.

#### Temperature Stress Categories

| Category | Approximate temperature range | Principal injury |
| --- | --- | --- |
| Chilling | 0–15 °C in chilling-sensitive (mostly tropical or subtropical) species | Membrane phase changes, impaired photosynthesis, ion leakage, impaired water uptake |
| Freezing | Below 0 °C | Extracellular ice formation, cell dehydration, membrane lesions, mechanical damage |
| Heat | Roughly above 30–35 °C for many temperate C₃ species | Protein denaturation, membrane leakiness, photosynthetic inhibition, reproductive failure |
| Extreme heat | Roughly above 45–50 °C | Rapid cell death, irreversible protein aggregation |

[Inference] These ranges are typical references. Thresholds differ widely among species, developmental stages, acclimation states, and duration of exposure.

---

### Chilling Stress

#### Chilling-Sensitive and Chilling-Tolerant Species

Many tropical and subtropical crops (maize, rice, cotton, tomato, cucumber, banana, soybean) are injured at low but nonfreezing temperatures. Temperate species (wheat, barley, *Arabidopsis*) tolerate chilling and can often acclimate to freezing.

#### Mechanisms of Chilling Injury

1. **Membrane phase behavior.** Membrane lipids with a high proportion of saturated fatty acids transition from a fluid liquid-crystalline state to a rigid gel state at low temperature. The Murata hypothesis links chilling sensitivity to the fraction of high-melting-point molecular species of phosphatidylglycerol (PG, a thylakoid lipid). Transgenic manipulation of chloroplast acyltransferase specificity shifted chilling sensitivity in tobacco and *Arabidopsis*.
2. **Membrane protein dysfunction and leakage.** Rigidified membranes impair transporters, H⁺-ATPases, and channels, and cause solute and electrolyte leakage.
3. **Photosynthetic injury.** Cold slows Calvin–Benson cycle enzymes more than it slows light capture. Electron acceptors become over-reduced, ROS form at photosystems, and photosystem I (PSI) can be damaged in chilling-sensitive species (e.g., cucumber at low temperature and moderate light). Repair of photosystem II (PSII), which depends on D1 protein turnover, is also slowed.
4. **Water relations.** Roots of sensitive species lose hydraulic conductivity at low temperature, causing leaf wilting even in moist soil.
5. **Metabolic imbalance.** Accumulation of toxic intermediates, and changes in respiration and carbohydrate partitioning.

**Visible symptoms:** leaf chlorosis, wilting, necrotic lesions, stunting, delayed germination, and (post-harvest) pitting, browning, and failure to ripen.

#### Homeoviscous Adaptation and Lipid Remodeling

Plants adjust membrane composition to maintain fluidity at low temperature:

- Fatty acid desaturases increase unsaturation: FAD2 (endoplasmic reticulum, oleate → linoleate), FAD3 (ER, linoleate → linolenate), and the chloroplast enzymes FAD6, FAD7, and FAD8.
- Phospholipid and galactolipid composition shifts. Phosphatidic acid (PA) signaling from phospholipases (PLD, PLC) is induced.
- Sphingolipids and sterols also contribute to membrane order and signaling.

In heat, the opposite adjustment occurs: reduced trienoic fatty acids (via reduced FAD7/8 activity) can improve thermotolerance in some species.

---

### Cold Perception and Signaling

#### Sensing

The primary cold sensor in plants has not been definitively identified. Candidate mechanisms include:

- **Membrane rigidification**, which can gate Ca²⁺-permeable channels.
- **Ca²⁺ channels** such as cyclic nucleotide-gated channels (CNGCs), annexins, and other mechanosensitive or ligand-gated channels.
- **COLD1 and RGA1 in rice**, reported to act together (with a G-protein α subunit) to promote Ca²⁺ influx and chilling tolerance in *japonica* rice.
- **Protein conformational and metabolic changes**, including changes in enzyme activity and redox state.

#### Early Signaling Events

- A transient **cytosolic Ca²⁺ signature** is decoded by calmodulins, CaM-binding transcription activators (CAMTAs), Ca²⁺-dependent protein kinases (CDPKs/CPKs), and calcineurin B-like (CBL)/CBL-interacting kinase (CIPK) modules. Calcium signals in cold are often reported at the plasma membrane, vacuole, and chloroplast.
- **MAPK cascades** (including MEKK1–MKK2–MPK4/MPK6) influence the cold response. [Inference] MAPK modules have both positive and negative roles depending on the target and cascade composition.
- **Phosphatidic acid and lipid signals**, **ROS bursts** from NADPH oxidases (RBOHs), and **abscisic acid (ABA)** signaling contribute. ABA is a stress hormone that signals through the PYR/PYL/RCAR–PP2C–SnRK2 module.
- **Receptor-like kinases** such as CRPK1 modify 14-3-3 proteins that influence CBF stability. [Inference] The precise mechanisms continue to be refined.

---

### Cold Acclimation

Cold acclimation is the increase in freezing tolerance after exposure to low, nonfreezing temperature (commonly days to weeks at roughly 0–5 °C). In *Arabidopsis*, nonacclimated plants survive roughly −3 to −5 °C, whereas acclimated plants can survive roughly −8 to −10 °C or lower. [Inference] These numbers vary with ecotype, assay, and growth conditions.

#### The ICE1–CBF–COR Pathway

- **ICE1 (INDUCER OF CBF EXPRESSION 1)** is a constitutively expressed bHLH transcription factor. It is regulated post-translationally:
  - SIZ1 SUMOylates ICE1, increasing its stability.
  - HOS1 (an E3 ubiquitin ligase) ubiquitinates ICE1 and targets it for proteasomal degradation.
  - OST1/SnRK2.6, a cold-activated kinase, phosphorylates ICE1 and promotes its stability by interfering with HOS1.
  - JAZ repressors (jasmonate signaling) bind ICE1 and restrain its activity.
- **CAMTA3 (and related CAMTAs)** bind the *CBF1* and *CBF2* promoters and promote rapid cold induction.
- **CBF1, CBF2, CBF3 (DREB1B, DREB1C, DREB1A)** are AP2/ERF transcription factors induced within minutes to hours of cold exposure. They bind CRT/DRE elements (core CCGAC) in promoters of cold-regulated (COR) genes.
- **MYB15** and certain other factors negatively regulate *CBF* expression.
- The **COR regulon** includes *COR15A*, *COR15B*, *COR47*, *KIN1*, *RD29A* (also osmotic-responsive), and many others.
- Mutants lacking all three CBFs (generated by genome editing) have reduced cold acclimation capacity, which confirms that CBFs are important, and also show residual acclimation, which indicates **CBF-independent pathways** exist. [Inference] The contribution of CBF-independent pathways varies with conditions.

```mermaid
flowchart TD
    A["Low temperature"] --> B["Membrane rigidification and Ca2+ influx"]
    B --> C["CAMTA3 and other Ca2+ decoders"]
    B --> D["OST1 kinase and MAPK cascades"]
    D --> E["ICE1 stabilized: SIZ1 SUMOylation, OST1 phosphorylation"]
    F["HOS1 E3 ligase"] -.->|"ubiquitinates and degrades"| E
    G["MYB15"] -.->|"represses"| H
    C --> H["CBF1, CBF2, CBF3 expressed"]
    E --> H
    H --> I["COR genes via CRT/DRE elements"]
    I --> J["COR15A and other protective proteins"]
    I --> K["Sugars, proline, lipid remodeling"]
    J --> L["Increased freezing tolerance"]
    K --> L
    B --> M["CBF-independent pathways"]
    M --> L
```

#### Biochemical Outputs of Acclimation

| Output | Examples | Function |
| --- | --- | --- |
| Compatible solutes and sugars | Sucrose, raffinose family oligosaccharides, proline, glycine betaine | Lower freezing point, osmotically buffer dehydration, stabilize membranes and proteins |
| Cryoprotective proteins | COR15A (intrinsically disordered, chloroplast), dehydrins (LEA proteins), COR47 | Stabilize membranes, reduce formation of damaging lipid phases during dehydration |
| Antifreeze/ice-binding proteins | Apoplastic proteins in cold-hardy cereals and other species | Modify ice crystal growth and inhibit recrystallization |
| Lipid remodeling | Increased unsaturation, altered phospholipid and galactolipid ratios | Maintain fluidity and reduce membrane damage |
| Antioxidant enzymes | SOD, ascorbate peroxidase (APX), catalase (CAT), glutathione reductase | Limit ROS damage |
| Cell wall changes | Thickening, altered pectin methylesterification | Restrict injury during dehydration |
| Photosynthetic acclimation | Increased Calvin cycle enzyme capacity and sucrose synthesis | Restore balance between light capture and carbon fixation |

#### Gating by Light and Clock

- The circadian clock gates cold induction of *CBF* genes. Cold responses are stronger at certain times of day. Clock components (CCA1, LHY) bind *CBF* promoters.
- Light quality matters. A low red:far-red ratio (as in shade or winter canopy) can reduce *CBF* induction through phytochrome B (phyB), a red/far-red photoreceptor, and PHYTOCHROME INTERACTING FACTORS (PIFs, bHLH transcription factors). PIF3, PIF4, and PIF7 have been reported to repress *CBF* expression.
- Light promotes cold acclimation (sugar production, photosynthetic signaling) in many species. [Inference] The relative contribution of photosynthetic signals versus photoreceptor signals is under active study.

#### Deacclimation and Cold Memory

Warm spells reverse acclimation (deacclimation), and plants can reacclimate with decreasing capacity as dormancy or development progresses. Prior cold exposure can leave chromatin-based "memory," although durability varies.

---

### Freezing Stress

#### Physical Events During Freezing

1. **Supercooling.** Plant tissue water can remain liquid below 0 °C because dissolved solutes lower the freezing point and because ice needs a nucleus to form.
2. **Ice nucleation.** Ice usually first forms in the **apoplast** (extracellular space), triggered by intrinsic nucleators or by ice-nucleation-active (INA) bacteria such as certain *Pseudomonas syringae* strains. INA proteins on the bacterial surface raise the temperature at which ice forms.
3. **Cell dehydration.** Ice has a much lower water potential than liquid water at the same temperature. The approximate relationship is $\Psi_{ice} \approx -1.2\ \text{MPa} \times |T|$ for $T$ in °C below zero. Water leaves cells and freezes on the apoplastic ice, which concentrates cellular contents and shrinks the protoplast.
4. **Injury.** Membranes suffer lesions from close apposition of dehydrated membranes, lamellar-to-hexagonal II phase transitions, expansion-induced lysis on thawing, and protein denaturation. Intracellular ice formation is almost always lethal.

The freezing point depression of a solution is:

$$\Delta T_f = i\,K_f\,m$$

where $K_f$ is the cryoscopic constant of water (1.86 K·kg·mol⁻¹), $m$ is molality, and $i$ is the van 't Hoff factor. For a solution treated as an ideal mixture, the product $i\,m$ is the osmolality.

#### Freezing Tolerance Strategies

| Strategy | Mechanism | Examples |
| --- | --- | --- |
| Freeze avoidance (supercooling) | Prevents ice formation in tissue; relies on barriers to ice propagation and lack of nucleators | Flower buds of some woody plants; xylem ray parenchyma cells in some boreal trees, which can deep-supercool to about −40 °C (the homogeneous nucleation limit) |
| Freeze tolerance | Tolerates extracellular ice through membrane protection, solute accumulation, and controlled dehydration | Winter cereals, many temperate herbs and woody species |
| Extracellular freezing with ice-barrier control | Ice is directed to specific tissues such as bud scales | Some conifers and fruit trees |
| Dormancy | Reduced metabolic activity, reduced water content, and altered membrane composition | Deciduous trees in winter, seeds |

#### Frost in Agriculture

- **Radiation frost** occurs on clear, calm nights when surfaces cool by radiative loss. **Advective frost** occurs when cold air masses move in.
- Frost is most damaging to **flowers and early fruit set** and to emerged shoots after bud break.
- Protection methods include sprinklers (latent heat released as water freezes), wind machines mixing warmer air downward, heaters, row covers, and site selection to avoid cold-air drainage.
- [Inference] Sprinkler protection requires continuous application until ambient temperature rises, because interruption can worsen injury through evaporative cooling.

---

### Heat Stress

#### Effects at the Cellular and Whole-Plant Levels

| Level | Effect of heat |
| --- | --- |
| Proteins | Unfolding, aggregation, loss of enzyme activity |
| Membranes | Increased fluidity and permeability, ion leakage, altered lipid composition |
| Photosynthesis | PSII oxygen-evolving complex inhibition, thylakoid membrane disruption, Rubisco activase thermolability (Rubisco activity declines at moderately high temperature as activase fails), increased photorespiration (Rubisco's specificity for CO₂ relative to O₂ decreases as temperature rises and CO₂ solubility declines relative to O₂) |
| Respiration | Rate rises, often exceeding photosynthesis at high temperature, leading to carbon deficit |
| Water relations | Higher vapor pressure deficit raises transpiration demand; stomatal closure limits cooling |
| Nucleic acids and RNA | Altered splicing, increased RNA instability |
| Cell cycle | Altered mitosis and cytokinesis |
| Reproduction | Pollen and anther failure, ovule abortion, reduced fertilization and seed set, shortened grain-filling period |

**Basal thermotolerance** is the inherent ability to survive heat. **Acquired thermotolerance** is increased tolerance after a mild preconditioning exposure.

#### Reproductive Sensitivity

Reproductive development is often the most heat-sensitive stage.

- **Male gametophyte.** Heat during meiosis, tapetum development, pollen maturation, or anthesis can cause pollen sterility, reduced pollen germination, and failure of anther dehiscence. Heat-induced deficits in anther auxin and sugar supply have been reported.
- **Female tissues.** Stigma receptivity and ovule development can also be impaired.
- **Grain filling.** High temperature accelerates development, shortens the filling period, and reduces grain weight (e.g., in wheat and rice).

[Inference] Commonly cited sensitivity thresholds (for example, around or above 30–32 °C at wheat anthesis, and around or above 33–35 °C at rice anthesis) vary with genotype, humidity, duration, and the temperature measure used (air versus canopy). Floral organ temperature can differ from air temperature.

#### Transpirational Cooling and Leaf Energy Balance

Leaf temperature results from the balance of absorbed radiation, sensible heat exchange, and latent heat loss by transpiration. Transpiration cools the leaf. When drought or humidity limits stomatal opening, leaf temperature rises, which links heat and water stress. Leaf traits (size, orientation, pubescence, boundary layer thickness) alter the heat balance.

---

### Heat Perception and the Heat Shock Response

#### Thermosensing Mechanisms

| Sensor or mechanism | Description | Context |
| --- | --- | --- |
| Membrane fluidity and Ca²⁺ channels | Increased fluidity activates Ca²⁺-permeable channels such as CNGCs (e.g., CNGC6 in *Arabidopsis*; a CNGC in the moss *Physcomitrium patens*), generating a Ca²⁺ signal decoded by calmodulins | Rapid response to heat shock |
| Unfolded protein sensing | Accumulating misfolded proteins titrate HSP70/HSP90 away from HSFs | Cytosolic heat shock response |
| ER unfolded protein response | Membrane-bound transcription factor bZIP28 and the IRE1–bZIP60 branch respond to ER stress | Heat-induced ER stress |
| Phytochrome B | Thermal reversion of the active Pfr form to the inactive Pr form is temperature-dependent, so phyB activity declines as temperature rises | Warm-temperature (nonstress) sensing |
| ELF3 | Evening complex component, with a prion-like domain; reported to undergo temperature-dependent phase separation and loss of function at higher temperature | Warm-temperature sensing |
| H2A.Z nucleosomes | H2A.Z-containing nucleosomes wrap DNA more tightly at lower temperatures and are evicted at higher temperatures, increasing access to genes | Warm-temperature transcriptional responses |
| RNA thermosensor | A temperature-sensitive RNA hairpin in the 5′ UTR of *PIF7* influences translation | Reported in *Arabidopsis* |

#### The Heat Shock Factor Network

- **HSFs** bind heat shock elements (HSEs, with the consensus repeated nGAAn modules). *Arabidopsis* has about 21 HSFs in classes A, B, and C.
- **HSFA1 (HSFA1a, b, d, e)** are master regulators. At normal temperature, HSP70 and HSP90 bind HSFA1 and keep it inactive. Heat-induced unfolded proteins titrate away these chaperones, which allows HSFA1 to trimerize, enter the nucleus, and activate downstream targets.
- Targets of HSFA1 include *HSFA2*, *HSFA7a*, *HSFBs*, *DREB2A*, and *MBF1c*.
- **HSFA2** accumulates to high levels and sustains the response, and is important for thermotolerance and heat memory.
- **Negative feedback:** HSBP (HSF-binding protein), HSFB1/HSFB2b (repressors), and chaperones re-binding HSFA1 attenuate the response.

#### Heat Shock Proteins

| Family | Approximate size | Function |
| --- | --- | --- |
| HSP100 (ClpB/HSP101) | ~100 kDa | Disaggregase that resolubilizes protein aggregates; required for acquired thermotolerance in *Arabidopsis* (*hot1* mutants) |
| HSP90 | ~90 kDa | Client protein folding and signaling; regulates HSFA1 and many signaling proteins |
| HSP70 (with HSP40/J-proteins) | ~70 kDa | Prevents aggregation, refolds proteins, delivers clients |
| HSP60 (chaperonins) | ~60 kDa | Organellar protein folding |
| Small HSPs (sHSPs, HSP20 family) | 15–42 kDa | ATP-independent holdases that bind unfolded proteins and prevent irreversible aggregation; very abundant in plants |

```mermaid
flowchart TD
    A["High temperature"] --> B["Protein unfolding, membrane fluidization, Ca2+ influx"]
    B --> C["Unfolded proteins titrate HSP70 and HSP90"]
    C --> D["HSFA1 released, trimerizes, enters nucleus"]
    D --> E["HSFA2, DREB2A, HSFBs, MBF1c induced"]
    E --> F["HSP gene induction via HSE elements"]
    F --> G["Chaperones refold or disaggregate proteins"]
    G --> H["Acquired thermotolerance"]
    G -.->|"HSPs re-bind HSFA1 and attenuate response"| D
    B --> I["ER stress: bZIP28 and IRE1-bZIP60 pathways"]
    I --> G
    E --> J["Antioxidant genes and APX2"]
    J --> H
```

#### Heat Stress Memory

After a priming heat exposure, plants can maintain a state of faster or stronger response to a later heat stress for days.

- HSFA2 and certain HSPs (e.g., HSP21) remain elevated or are stabilized.
- Histone modifications (e.g., sustained H3K4me3 at memory genes such as *APX2* and *HSP22*) are associated with this memory.
- The relevant memory regulators include HSFA2 and FGT1.
- [Inference] The duration of memory and its transmission to progeny vary by species, and evidence for transgenerational inheritance is limited and context-dependent.

---

### Warm Temperature Sensing and Thermomorphogenesis

Moderately elevated temperature (for example, around 27–29 °C versus 20–22 °C in *Arabidopsis*) is not heat stress but triggers a developmental program called thermomorphogenesis:

- Elongation of hypocotyls and petioles, upward leaf movement (hyponasty), and reduced leaf thickness, which increase evaporative cooling.
- Altered flowering time (often accelerated, through FLOWERING LOCUS T and chromatin pathways).
- Reduced stomatal density in some conditions.

**Core pathway:** Warm temperature reduces phyB activity and ELF3 function, which raises PIF4 (and PIF7) activity. PIF4 activates auxin biosynthesis genes such as *YUCCA8* and auxin-responsive genes, and brassinosteroid signaling contributes. [Inference] The relative importance of each thermosensor varies with light conditions, tissue, and species.

---

### Reactive Oxygen Species and Antioxidant Defense

ROS are partially reduced oxygen species: superoxide ($O_2^{\bullet-}$), hydrogen peroxide ($H_2O_2$), hydroxyl radical ($\bullet OH$), and singlet oxygen ($^1O_2$). They arise when electron transport exceeds the capacity of downstream metabolism.

- **Cold and chilling:** slowed enzymatic sinks lead to over-reduction of the photosynthetic electron transport chain, particularly at PSI.
- **Heat:** PSII damage, respiratory and peroxisomal ROS, and NADPH oxidase activity contribute.
- **Signaling role:** H₂O₂ and a ROS wave propagating from cell to cell (via RBOH enzymes) act as systemic signals that induce antioxidant genes (e.g., *APX1*, *APX2*) and HSFs.
- **Antioxidants:** SOD, catalase, ascorbate peroxidase (APX), glutathione reductase, and the ascorbate–glutathione cycle, plus small molecules such as ascorbate, glutathione, tocopherols, carotenoids, flavonoids, and proline.
- **Photoprotection:** non-photochemical quenching (NPQ) via the xanthophyll cycle, cyclic electron flow, photorespiration, and chloroplast and leaf movements.
- **Volatile isoprenoids:** isoprene and monoterpenes emitted by some species have been proposed to protect against heat and oxidative stress. [Inference] The mechanism and general importance remain under debate.

Lipid peroxidation is commonly measured as malondialdehyde (MDA) equivalents (thiobarbituric acid reactive substances, TBARS).

---

### Hormonal Regulation

| Hormone | Role in cold | Role in heat | Notes |
| --- | --- | --- | --- |
| Abscisic acid (ABA) | Transiently rises in cold; promotes cold tolerance and dormancy; OST1 (SnRK2.6) phosphorylates ICE1 | Contributes to thermotolerance, including stomatal and antioxidant responses | Participates in cross-talk with drought responses. [Inference] The importance of ABA in heat is context-dependent |
| Ethylene | In *Arabidopsis*, EIN3 negatively regulates *CBF* expression, and ethylene reduces freezing tolerance; effects differ in other species | Can promote thermotolerance or heat-induced senescence depending on species and stage | Species-specific effects |
| Jasmonate (JA) | JAZ repressors bind ICE1/ICE2. JA signaling releases ICE1 and promotes CBF expression and freezing tolerance | Contributes to heat tolerance in some systems | JA-Ile promotes JAZ degradation |
| Brassinosteroid (BR) | BZR1 promotes *CBF1/CBF2* expression and cold tolerance in *Arabidopsis* | Promotes thermotolerance in several species | Also drives thermomorphogenesis alongside auxin |
| Gibberellin (GA) | CBF1 induces GA2ox genes, lowering GA and raising DELLA proteins, which restrains growth during cold | Elevated GA signaling contributes to thermomorphogenesis through PIF4 | DELLAs restrain PIFs |
| Cytokinin | Type-A ARR response regulators negatively regulate cold responses | Cytokinin biosynthesis and signaling affect heat tolerance of reproductive tissue in some systems | Context-dependent |
| Auxin | Redistribution alters growth; cold impairs polar auxin transport in some systems | Drives thermomorphogenesis via PIF4–YUCCA8. Auxin deficiency in anthers contributes to heat-induced male sterility in barley and *Arabidopsis* | Auxin supplementation can partly rescue male fertility in experimental systems |
| Salicylic acid (SA) | Modulates antioxidant capacity and cold responses | Basal thermotolerance in *Arabidopsis* requires SA signaling; pretreatment can improve tolerance | Dose-dependent |
| Strigolactone and others | Reported to modulate stress responses | Reported to modulate thermotolerance | [Inference] Evidence is less extensive |

**Growth–stress tradeoff.** CBF-driven GA depletion and DELLA accumulation slow growth during cold acclimation. Constitutive CBF overexpression produces dwarfism and delayed flowering, which shows the fitness cost of constitutive tolerance.

---

### Photosynthesis, Growth, and Water Relations

- **Chlorophyll fluorescence** is a sensitive indicator. The maximum PSII quantum yield $F_v/F_m$ (about 0.8 in healthy leaves) declines under photoinhibition from cold, heat, or combined stress. A sharp rise in minimal fluorescence ($F_0$) with temperature identifies the critical temperature ($T_{crit}$) of thylakoid membrane failure.
- **Thermal acclimation of photosynthesis.** Plants grown at higher temperature shift $T_{opt}$ upward, while cold-acclimated plants shift it downward, in part through changes in enzyme isoforms, membrane lipids, and electron transport capacity.
- **Carbon metabolism.** Cold-acclimated leaves increase sucrose synthesis capacity and soluble sugars. Heat increases photorespiration and respiratory carbon loss.
- **C₄ and CAM plants.** C₄ plants concentrate CO₂ around Rubisco, which suppresses photorespiration at high temperature and generally gives a higher $T_{opt}$ than C₃ plants. CAM plants open stomata at night, which reduces water loss at high daytime temperature. [Inference] Many C₄ species are more susceptible to chilling than temperate C₃ species, although there are exceptions (e.g., *Miscanthus*).
- **Root-zone temperature.** Cold soil slows water uptake and nutrient acquisition, and warm soil accelerates root respiration, so root and shoot temperature effects can differ.

---

### Vernalization and Cold-Dependent Development

Vernalization is the acquisition of competence to flower after prolonged exposure to cold. In winter-annual *Arabidopsis* and winter cereals, extended cold represses the floral repressor *FLC* (in *Arabidopsis*) or *VRN2* (in cereals) and induces *VIN3* and *VRN1*, through Polycomb repressive complex 2 (PRC2)-mediated H3K27me3 deposition. This provides epigenetic memory of winter. Related cold requirements include seed stratification (release of dormancy by cold moist conditions) and bud dormancy release in perennial woody plants, which depends on accumulated chilling. The latter is relevant in warming climates where insufficient winter chill can disrupt bud break.

---

### Combined Stresses

- **Heat and drought.** Stomatal closure conserves water but reduces evaporative cooling, so leaf temperature rises. The transcriptional and metabolic response to the combination includes unique elements not predicted from either stress alone.
- **Heat and high light.** Increases photoinhibition and ROS.
- **Cold and high light.** Particularly damaging to chilling-sensitive species through PSI photoinhibition.
- **Cold and drought.** Freezing causes cellular dehydration, so freezing tolerance and drought tolerance share overlapping mechanisms (ABA, LEA proteins, compatible solutes, DREB/CBF family regulators).
- **Heat and pathogens.** Elevated temperature often suppresses salicylic acid-dependent immunity and some resistance (R) proteins, increasing susceptibility.

---

### Adaptive Strategies

| Strategy | Cold | Heat |
| --- | --- | --- |
| Avoidance | Insulating tissue (hairs, litter, snow cover), prostrate cushion growth forms, deep supercooling, bud scales | Leaf angle and orientation, reflective pubescence or wax, small leaves, transpirational cooling, leaf shedding |
| Tolerance | Cold acclimation, compatible solutes, COR proteins, antifreeze proteins, membrane remodeling | HSPs, antioxidants, membrane lipid adjustment, osmolytes, isoprenoid emission |
| Escape | Seasonal dormancy, deciduousness, overwintering as seeds or underground organs | Early flowering before summer heat, nocturnal flowering or anthesis timing (e.g., early-morning anthesis in some rice cultivars) |
| Metabolic adjustment | Increased enzyme concentrations, isoform substitution | Thermostable isoforms of enzymes such as Rubisco activase |

**Alpine and Arctic plants** use compact growth forms, high pigment content, and freeze tolerance. **Desert plants** combine heat avoidance (small or reflective leaves, deep roots, CAM or C₄ metabolism) and tolerance.

---

### Measurement and Experimental Methods

[Inference] Temperatures, durations, and thresholds below are typical starting points. Optimize for species, developmental stage, growth conditions, and instrument.

| Assay | Readout | Typical details |
| --- | --- | --- |
| Electrolyte leakage (freezing) | LT₅₀: temperature causing 50% injury | Tissue samples cooled stepwise in a programmable bath (e.g., 1–2 °C per hour with ice nucleation) and thawed. Conductivity measured before and after boiling or autoclaving |
| Whole-plant freezing survival | Percent survival after recovery | Plants frozen, thawed in the dark at about 4 °C, then returned to growth conditions and scored after several days |
| Chilling assay | Growth, chlorophyll fluorescence, survival | Seedlings or plants held at low nonfreezing temperature (e.g., 4–10 °C) under defined light |
| Acquired thermotolerance assay (*Arabidopsis* seedlings) | Survival and greening | Typical regime: moderate acclimation (about 37 °C for 1–1.5 h), recovery at about 22 °C for 1.5–2 h, then lethal heat (about 44–45 °C for 30–60 min), then recovery and scoring |
| Basal thermotolerance | Survival after direct heat shock | Direct exposure to lethal temperature without acclimation |
| Chlorophyll fluorescence | $F_v/F_m$, $T_{crit}$ | PAM fluorometer, dark-adapted leaves |
| Gas exchange | Net CO₂ assimilation, stomatal conductance | Infrared gas analyzer with temperature-controlled cuvette |
| Pollen viability and germination | Fraction stained or germinated | Alexander stain or fluorescein diacetate staining, *in vitro* germination assays, anther dehiscence scoring |
| Spikelet fertility or seed set | Percent fertile florets | Counted at maturity |
| Thermal imaging | Canopy or leaf temperature | Infrared camera; canopy temperature depression as a proxy for stomatal conductance and cooling |
| Membrane damage | MDA/TBARS, ion leakage | Spectrophotometry, conductivity meter |
| Gene expression markers | qRT-PCR or RNA-seq | Cold: *CBF1–3*, *COR15A*, *COR47*, *RD29A*, *KIN1*. Heat: *HSP18.2*, *HSP70*, *HSP101*, *HSFA2*, *APX2* |
| Metabolite profiling | Sugars, proline, lipids | GC-MS, LC-MS, enzymatic assays |
| Field phenotyping | Canopy temperature, NDVI, yield components | Remote sensing, drones, heat tents or heating arrays, and rainout shelters |

#### Core Calculations

LT₅₀ is commonly determined by interpolation or by fitting a sigmoidal model to electrolyte leakage versus temperature. A four-parameter logistic fit has the form:

$$L(T) = L_{min} + \frac{L_{max} - L_{min}}{1 + e^{-k\,(T_{50} - T)}}$$

where $L(T)$ is percent leakage at temperature $T$, $L_{min}$ and $L_{max}$ are the lower and upper asymptotes, $k$ is the slope parameter, and $T_{50}$ is the inflection point (LT₅₀). Leakage is often normalized as:

$$\text{Leakage}\,(\%) = \frac{C_1}{C_2} \times 100$$

where $C_1$ is conductivity of the bathing solution after the temperature treatment and $C_2$ is conductivity after killing the tissue to release all electrolytes.

**Example: Temperature coefficient, thermal time, freezing point depression, and LT₅₀**

```python
def q10(r1, r2, t1, t2):
    """Temperature coefficient from rates r1 (at t1) and r2 (at t2)."""
    return (r2 / r1) ** (10 / (t2 - t1))

def gdd(days, t_base=10.0, t_cap=30.0):
    """Growing degree days with an upper cap on Tmax and a floor on Tmin."""
    total = 0.0
    for t_max, t_min in days:
        t_max = min(t_max, t_cap)
        t_min = max(t_min, t_base)
        total += max(0.0, (t_max + t_min) / 2 - t_base)
    return total

def freezing_point_depression(osmolality, kf=1.86):
    """Ideal freezing point depression (K) for a given osmolality (osmol/kg)."""
    return kf * osmolality

def lt50(temps, leakage, threshold=50.0):
    """Linear interpolation of the temperature at which leakage crosses the threshold."""
    for i in range(len(temps) - 1):
        l1, l2 = leakage[i], leakage[i + 1]
        if l1 <= threshold <= l2:
            frac = (threshold - l1) / (l2 - l1)
            return temps[i] + frac * (temps[i + 1] - temps[i])
    return None

# Respiration: 2.0 at 20 C and 4.5 at 30 C
print(f"Q10: {q10(2.0, 4.5, 20, 30):.2f}")

# Five days of (Tmax, Tmin) in degrees C
days = [(24, 12), (28, 14), (33, 18), (36, 20), (20, 8)]
print(f"GDD: {gdd(days):.1f}")

# Cell sap with osmolality 0.6 osmol/kg
print(f"Freezing point depression: {freezing_point_depression(0.6):.2f} C")

# Electrolyte leakage (%) at decreasing freezing temperatures
temps = [-2, -4, -6, -8, -10]
leak = [8, 15, 38, 72, 91]
print(f"LT50: {lt50(temps, leak):.2f} C")
```

**Output**



```
Q10: 2.25
GDD: 53.0
Freezing point depression: 1.12 C
LT50: -6.71 C
```

Interpretation: the respiration example gives a $Q_{10}$ of 2.25. The 5-day sequence accumulates 53 GDD after capping and flooring. A sap osmolality of 0.6 osmol/kg depresses the freezing point by about 1.1 °C under ideal assumptions, so acclimated plants that survive much lower temperatures rely on mechanisms beyond simple colligative depression (dehydration tolerance and membrane protection). The interpolated LT₅₀ is about −6.7 °C.

---

### Applications in Agriculture and Crop Improvement

#### Genetic and Molecular Approaches

- **Cold tolerance genes:** *COLD1* (rice chilling tolerance, with RGA1), *CTB4a* (rice booting-stage cold tolerance, reported), and *CBF* orthologs in cereals (e.g., the *Fr-A2* and *Fr-H2* frost tolerance loci in wheat and barley associated with *CBF* gene clusters and copy number variation).
- **Heat tolerance genes:** *TT1* from African rice (*Oryza glaberrima*), which encodes a proteasome α2 subunit and influences clearance of heat-damaged proteins, and HSF/HSP manipulation.
- **Genome editing and transgenics:** overexpression of *CBF*/*DREB1* or HSFs can improve tolerance but often incurs growth penalties. [Inference] Stress-inducible promoters and tissue-specific expression are strategies to reduce penalties.
- **QTL and GWAS mapping:** used to find loci for cold germination, seedling vigor, reproductive-stage cold tolerance, and heat-resilient grain set.
- **Wild relatives and landraces:** sources of novel alleles for temperature tolerance.
- **Marker-assisted and genomic selection:** introgression of QTLs into elite lines.

#### Agronomic Management

- **Sowing date and cultivar phenology:** align sensitive stages (flowering, grain fill) away from thermal extremes.
- **Frost protection:** site selection, sprinklers, wind machines, row covers, delayed pruning.
- **Heat mitigation:** irrigation (including cooling irrigation), shade nets, mulching, reflective particle films (e.g., kaolin), and canopy management.
- **Hardening off:** gradually exposing nursery-grown seedlings to cooler temperature to induce cold tolerance before transplanting.
- **Seed priming and biostimulants:** reported to improve cold germination and heat tolerance, with variable effect sizes. [Inference]
- **Protected cultivation:** greenhouses, tunnels, and controlled-environment systems manage air and root-zone temperature.

#### Post-Harvest Management

- **Chilling injury in produce.** Tropical and subtropical fruits and vegetables (banana, mango, cucumber, tomato, pineapple) show pitting, browning, and abnormal ripening if stored below a threshold temperature (commonly around 10–13 °C for many species). [Inference] Thresholds vary by species and cultivar.
- **Cold-induced sweetening in potato tubers.** Storage at low temperature converts starch to reducing sugars, which can raise acrylamide formation on frying. Storage temperature and cultivar choice are managed accordingly.
- **Controlled atmosphere and conditioning:** temperature conditioning before cold storage can reduce chilling injury.

---

### Common Misconceptions

- **"Chilling and freezing are the same stress."** Chilling injury occurs without ice and involves membrane phase and metabolic dysfunction. Freezing injury is driven by extracellular ice and dehydration.
- **"Cold tolerance is just a matter of antifreeze."** Colligative freezing point depression contributes only about 1 °C. Survival at lower temperatures depends on dehydration tolerance and membrane protection.
- **"All plants can cold acclimate."** Many tropical species lack the capacity. Acclimation capacity also changes with developmental stage and dormancy state.
- **"The CBF pathway explains all cold tolerance."** CBFs are central, but CBF-independent pathways and other layers also contribute.
- **"Heat shock proteins only matter during heat shock."** HSPs also function under normal conditions as housekeeping chaperones and regulate signaling.
- **"Air temperature equals plant temperature."** Leaf and floral organ temperatures can differ substantially from air temperature, depending on transpiration, radiation, and wind.
- **"Warm temperature responses are mild heat stress."** Thermomorphogenesis is a regulated developmental program, not a damage response.
- **"Higher tolerance always means higher yield."** Constitutive stress tolerance often carries growth and yield costs under favorable conditions.

**Conclusion**

Temperature stress is addressed by a layered system. Thermal changes are sensed through membrane properties, ion fluxes, protein folding state, photoreceptors, clock components, chromatin, and RNA structure. These signals converge on transcriptional networks: ICE1–CBF–COR for cold, and HSFA1–HSFA2–HSP for heat. Their outputs include membrane remodeling, compatible solutes, cryoprotective proteins, chaperones, and antioxidants. Hormones, light, and the circadian clock tune the response, and reproductive tissues remain the most vulnerable stage. Effective crop resilience combines genetic improvement, matching phenology to the thermal environment, and agronomic and post-harvest management.

**Related Topics**

- Membrane lipid composition and homeoviscous adaptation
- CBF/DREB1 regulatory network and cold signaling
- Heat shock factors, chaperones, and proteostasis
- Thermomorphogenesis and PIF4 signaling
- Phytochrome B and ELF3 as temperature sensors
- Circadian clock temperature compensation
- Vernalization and epigenetic memory
- Seed dormancy, stratification, and bud dormancy release
- Ice nucleation, supercooling, and antifreeze proteins
- Pollen development and heat-induced male sterility
- Photoinhibition, PSI protection, and non-photochemical quenching
- Reactive oxygen species signaling and antioxidant networks
- Combined stress biology (heat plus drought, cold plus light)
- Phenotyping platforms and genome editing for thermal resilience
- Post-harvest chilling injury and storage physiology