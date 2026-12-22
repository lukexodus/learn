## Biological Nitrogen Fixation and Root Nodules


Nitrogen (N) is the mineral nutrient plants require in the largest amounts, yet the atmosphere's abundant dinitrogen (N₂, about 78% by volume) is unavailable to eukaryotes because of the extremely stable N≡N triple bond. Biological nitrogen fixation (BNF) is the reduction of N₂ to ammonia (NH₃/NH₄⁺) by prokaryotes that carry the enzyme nitrogenase. In root-nodule symbioses, plants house these prokaryotes in specialized organs, supply them with carbon and energy, and receive fixed nitrogen in return. This reference covers the biochemistry of nitrogenase, the diversity of diazotrophs, the molecular dialogue and infection process, nodule organogenesis and anatomy, oxygen management, nitrogen assimilation and export, autoregulation, energetics, environmental modulators, quantification methods, and agricultural applications.

**Key Points**

- Nitrogenase is an oxygen-labile, ATP-hungry metalloenzyme complex that reduces N₂ to 2 NH₃ with obligate co-production of H₂.
- Fixation occurs in free-living diazotrophs, associative and endophytic bacteria, and endosymbionts. Root-nodule symbioses are the most agronomically important.
- Legume–rhizobia symbiosis uses flavonoid and lipo-chitooligosaccharide (Nod factor) signaling, a common symbiosis signaling pathway (CSSP) with nuclear calcium spiking, and transcription factors such as NIN to coordinate infection and organogenesis.
- The nodule solves the "oxygen paradox": high respiration is required for ATP, but oxygen irreversibly inactivates nitrogenase. Solutions include an oxygen diffusion barrier and leghemoglobin.
- Fixed ammonium is assimilated through the GS–GOGAT cycle and exported as amides (asparagine, glutamine; indeterminate and temperate nodules) or ureides (allantoin and allantoic acid; determinate tropical nodules).
- Nodule number is controlled by autoregulation of nodulation (AON) through CLE peptides, long-distance signaling, and nitrate inhibition.
- Nodulation is restricted to a clade (Fabales, Fagales, Cucurbitales, Rosales), the nitrogen-fixing clade, and a predisposition for nodulation probably arose once with multiple losses and gains. [Inference] The exact number of independent gains remains debated.
- Agricultural use involves rhizobial inoculants, rotation with legumes, intercropping, and breeding for symbiotic efficiency. Fertilizer N inhibits nodulation and fixation.

---

### Nitrogen in Plant Nutrition

#### Nitrogen Pools and Forms Available to Plants

| Form | Source | Plant uptake mechanism |
| --- | --- | --- |
| Nitrate (NO₃⁻) | Nitrification, fertilizer | NRT1/NPF and NRT2 transporters |
| Ammonium (NH₄⁺) | Mineralization, fertilizer, BNF | AMT transporters |
| Amino acids, small peptides | Organic matter decomposition | Amino acid permeases, peptide transporters |
| N₂ | Atmosphere | Not directly usable; requires diazotrophs |

#### The Global Nitrogen Context

Industrial fixation by the Haber–Bosch process (high temperature and pressure over an iron catalyst) produces most synthetic fertilizer N. Natural fixation includes lightning and BNF. [Inference] Estimates of global terrestrial BNF vary widely among studies, and agricultural BNF by legume crops is a substantial portion of the total.

The Haber–Bosch reaction and the biological reaction differ in conditions but share the stoichiometric goal:

$$\text{N}_2 + 3\,\text{H}_2 \rightarrow 2\,\text{NH}_3 \quad (\text{Haber–Bosch, high } T \text{ and } P)$$

Nitrogenase achieves reduction at ambient temperature and pressure by coupling it to ATP hydrolysis.

---

### Nitrogenase: The Core Enzyme

#### Reaction Stoichiometry

The canonical overall reaction catalyzed by molybdenum nitrogenase is:

$$\text{N}_2 + 8\,\text{H}^+ + 8\,e^- + 16\,\text{MgATP} \rightarrow 2\,\text{NH}_3 + \text{H}_2 + 16\,\text{MgADP} + 16\,P_i$$

Of the eight electron pairs transferred, two electrons are consumed in producing one H₂ per N₂ reduced. Hydrogen evolution is an apparent obligatory part of the reaction mechanism, meaning the minimal ATP cost per N₂ is 16 and the ATP cost per NH₃ is therefore 8. In practice, in vivo costs are higher because of additional H₂ evolution and respiratory overhead.

#### Enzyme Architecture

Nitrogenase is a two-component metalloenzyme system.

| Component | Alternate names | Genes (*Klebsiella*, *Azotobacter*, rhizobia) | Composition | Cofactors |
| --- | --- | --- | --- | --- |
| Fe protein | Component II, dinitrogenase reductase | *nifH* | Homodimer (γ₂) | One [4Fe-4S] cluster bridging the subunits; two MgATP binding sites |
| MoFe protein | Component I, dinitrogenase | *nifD* and *nifK* | α₂β₂ heterotetramer | P-cluster [8Fe-7S] and FeMo-cofactor (FeMoco, [7Fe-9S-C-Mo-homocitrate]) |

The electron flow path is: reduced ferredoxin or flavodoxin → Fe protein [4Fe-4S] → P-cluster → FeMo-cofactor (the substrate-reduction site) → N₂.

#### The Fe Protein Cycle (Lowe–Thorneley Scheme)

1. Reduced Fe protein with two MgATP bound associates with the MoFe protein.
2. Single electron transfer from the Fe protein to the MoFe protein occurs, coupled to ATP hydrolysis.
3. The Fe protein (now oxidized, with MgADP + Pᵢ) dissociates from the MoFe protein.
4. The Fe protein is re-reduced by ferredoxin or flavodoxin, and MgADP is exchanged for MgATP.
5. The cycle repeats, and the MoFe protein accumulates electrons in stages (E₀ to E₄ and beyond) until N₂ binds.

[Inference] Studies suggest N₂ binds after accumulating about four electrons (the E₄ "Janus" state), with hydrides on the cofactor, and reductive elimination of H₂ coupled to N₂ binding. The detailed mechanism remains an active research area.

#### Alternative Nitrogenases

| Type | Genes | Cofactor metal | Notes |
| --- | --- | --- | --- |
| Mo nitrogenase | *nifHDK* | Molybdenum | Most common and most efficient |
| V nitrogenase | *vnfHDGK* | Vanadium | Expressed when Mo is scarce; lower efficiency |
| Fe-only nitrogenase | *anfHDGK* | Iron only | Expressed when both Mo and V are scarce; lowest efficiency |

These alternative enzymes produce more H₂ per N₂ reduced. [Inference] They are mainly studied in free-living bacteria and are not known to function in rhizobia–legume nodules.

#### Biosynthesis and Regulation

- **FeMoco synthesis:** requires NifB (which produces the NifB-co precursor using a radical SAM mechanism), NifEN (a scaffold on which the cofactor is matured), NifV (homocitrate synthase), NifQ (molybdenum delivery), and several others. NifU and NifS provide iron–sulfur cluster assembly.
- **Transcriptional control in *Klebsiella*:** the NifA activator and NifL anti-activator respond to nitrogen, oxygen, and energy status. The σ�5⁴ factor (RpoN) drives *nif* promoters.
- **Control in rhizobia:** *nifA* expression is activated by low oxygen via FixL–FixJ (in *Sinorhizobium* and *Azorhizobium*) or by the RegSR system (in *Bradyrhizobium*). FixK and NifA then activate *nif* and *fix* genes.
- **Post-translational regulation in some diazotrophs:** reversible ADP-ribosylation of the Fe protein (*Rhodospirillum rubrum*, DraT/DraG system) or switch-off in response to ammonium. [Inference] This mechanism is characteristic of certain bacteria and not of rhizobia in nodules.

#### Oxygen Sensitivity

Both nitrogenase components are irreversibly damaged by O₂. The Fe protein has a half-life of seconds to minutes in air, and the MoFe protein is also inactivated, though more slowly. This sensitivity shapes every nodule adaptation described below.

#### Competing Reaction: Hydrogen Evolution and Uptake Hydrogenase

Some rhizobial strains possess an uptake hydrogenase (encoded by *hup* genes) that recycles H₂ produced by nitrogenase, recapturing reducing power and ATP. Relative efficiency of nitrogenase is defined by:

$$\text{RE} = 1 - \frac{\text{H}_2\ \text{evolved in air}}{\text{C}_2\text{H}_2\ \text{reduced}}$$

where RE is relative efficiency, H₂ evolved is measured in air (with N₂), and C₂H₂ reduced is the acetylene reduction rate, used as a proxy for total electron flow through nitrogenase. [Inference] Hup⁺ strains can show improved growth in some legumes, but the effect varies with host and environment.

---

### Diversity of Nitrogen-Fixing Systems

| System | Examples | Location | Host or habitat | Notes |
| --- | --- | --- | --- | --- |
| Free-living heterotrophs | *Azotobacter*, *Clostridium* | Soil | Aerobic (*Azotobacter*) or anaerobic (*Clostridium*) | Respiratory protection (*Azotobacter*) |
| Free-living phototrophs | Cyanobacteria (*Nostoc*, *Anabaena*, *Trichodesmium*) | Water, soil crusts | Heterocysts (thick-walled N-fixing cells) separate fixation from oxygenic photosynthesis | Rice paddies |
| Associative | *Azospirillum*, *Herbaspirillum* | Rhizosphere, root surface | Grasses (maize, sugarcane) | [Inference] Contribution to host N is typically modest and variable |
| Endophytic | *Gluconacetobacter diazotrophicus* | Inside tissues | Sugarcane | Fixation benefits remain under investigation |
| Cyanobacterial symbioses | *Nostoc* in *Azolla* leaf cavities, cycads (coralloid roots), *Gunnera* stem glands, hornworts | Leaves, roots, stems | Ferns, gymnosperms, angiosperms, bryophytes | *Azolla*–*Anabaena* is used as green manure in rice systems |
| Actinorhizal symbiosis | *Frankia* with *Alnus*, *Casuarina*, *Myrica*, *Elaeagnus*, *Ceanothus* | Root nodules (lobed, with vesicles) | Woody shrubs and trees | Vesicles protect nitrogenase |
| Legume–rhizobia symbiosis | *Rhizobium*, *Sinorhizobium* (*Ensifer*), *Mesorhizobium*, *Bradyrhizobium*, *Azorhizobium* | Root (sometimes stem) nodules | Fabaceae | Major agricultural importance |
| *Parasponia*–rhizobia | *Parasponia* (Cannabaceae) with *Bradyrhizobium* | Root nodules | Only non-legume with rhizobia | Used to study evolution of nodulation |

Rhizobia are Gram-negative, mainly alpha-proteobacteria (some beta-proteobacteria also nodulate legumes). Host range is often restricted:

| Rhizobial group | Common host examples |
| --- | --- |
| *Rhizobium leguminosarum* bv. *viciae* | Pea, vetch, lentil, faba bean |
| *Rhizobium leguminosarum* bv. *trifolii* | Clover |
| *Sinorhizobium meliloti* | Alfalfa (*Medicago sativa*), *Medicago truncatula* |
| *Mesorhizobium loti* | *Lotus japonicus* |
| *Bradyrhizobium japonicum* | Soybean (*Glycine max*) |
| *Bradyrhizobium diazoefficiens* | Soybean |
| *Rhizobium tropici*, *R. etli* | Common bean (*Phaseolus vulgaris*) |
| *Azorhizobium caulinodans* | *Sesbania rostrata* (stem and root nodules) |

---

### Legume–Rhizobia Symbiosis: Establishment

#### Overview of the Process

```mermaid
flowchart TD
    A["Root exudation of flavonoids"] --> B["Rhizobial NodD activation"]
    B --> C["Nod factor synthesis and secretion: nodABC and others"]
    C --> D["Perception by LysM receptor kinases NFR1/NFR5 or LYK3/NFP"]
    D --> E["Common symbiosis pathway: SYMRK, nuclear Ca2+ spiking"]
    E --> F["CCaMK-CYCLOPS complex"]
    F --> G["NIN, NSP1, NSP2, ERN1 transcription factors"]
    G --> H["Root hair curling and infection thread formation"]
    G --> I["Cortical cell division and nodule primordium"]
    H --> J["Infection thread reaches primordium"]
    I --> J
    J --> K["Bacterial release into symbiosomes"]
    K --> L["Bacteroid differentiation and nitrogen fixation"]
```

#### Chemical Signaling

1. **Plant to bacterium:** roots secrete **flavonoids** (e.g., luteolin for *S. meliloti*, genistein for *B. japonicum*) and sometimes betaines. These signals bind NodD, a LysR-type transcriptional regulator, which activates *nod* gene promoters (the *nod* box).
2. **Bacterium to plant:** rhizobia synthesize **Nod factors**, lipo-chitooligosaccharides (LCOs) with a β-1,4-linked N-acetylglucosamine backbone (usually 3–5 residues), an N-linked acyl chain on the non-reducing terminus, and species-specific decorations (sulfate, acetyl, fucosyl, and others).

Core synthesis genes (*nodABC*) are conserved. NodC is the chitin-oligosaccharide synthase, NodB is the deacetylase, and NodA is the acyltransferase. Host-specific genes (e.g., *nodH*, *nodE*, *nodF*, *nodL*, *nodZ*) add decorations that determine host range.

Additional bacterial signals include surface polysaccharides (exopolysaccharides, lipopolysaccharides, cyclic β-glucans) and type III or IV secretion system effectors in some strains. Some bradyrhizobia lack canonical *nodABC* genes and nodulate certain *Aeschynomene* species by NF-independent mechanisms, using a cytokinin-based or other signal. [Inference] The molecular mechanism of Nod-factor-independent nodulation is not as fully characterized as the canonical pathway.

#### Perception and the Common Symbiosis Signaling Pathway

| Component | Example genes (*L. japonicus*) | Example genes (*M. truncatula*) | Function |
| --- | --- | --- | --- |
| Nod factor receptors | *NFR1*, *NFR5* | *LYK3*, *NFP* | LysM receptor kinases that bind Nod factors at the plasma membrane |
| Co-receptor | *SYMRK* | *DMI2* | LRR receptor kinase required for nodulation and mycorrhization |
| Nuclear pore proteins | *NUP85*, *NUP133*, *NENA* | *NUP85*, *NUP133*, *NENA* | Required for nuclear Ca²⁺ signaling |
| Nuclear cation channels | *CASTOR*, *POLLUX* | *DMI1* | Counter-ion fluxes enabling Ca²⁺ release |
| Ca²⁺ channel and pump | *CNGC15* and *MCA8* (in *M. truncatula*) |  | Nuclear Ca²⁺ release and reuptake |
| Ca²⁺/calmodulin-dependent kinase | *CCaMK* | *DMI3* | Decodes Ca²⁺ spiking |
| CCaMK partner | *CYCLOPS* | *IPD3* | Transcription factor phosphorylated by CCaMK |

Nod factor perception triggers oscillations in nuclear and perinuclear Ca²⁺ concentration called **Ca²⁺ spiking** (period of roughly 60–90 seconds in *Medicago* root hairs). The CCaMK–CYCLOPS complex then activates transcription factors.

**Downstream transcription factors:**

- **NIN (NODULE INCEPTION):** a master regulator required for infection thread formation and nodule organogenesis. NIN induces *NF-YA1* and *NF-YB1*, and *ENOD11*, among others.
- **NSP1 and NSP2:** GRAS-domain proteins that form a complex and bind promoters of early nodulation genes.
- **ERN1 (ETHYLENE RESPONSE FACTOR REQUIRED FOR NODULATION 1)** and ERN2: ERF transcription factors that control infection-related genes.
- **NF-YA1/NF-YA, NF-YB, NF-YC:** nuclear factor Y subunits involved in primordium formation.
- **RPG (RHIZOBIUM-DIRECTED POLAR GROWTH):** required for infection thread progression.

The same common symbiosis pathway also operates in arbuscular mycorrhizal (AM) symbiosis, supporting the hypothesis that nodulation co-opted the older AM signaling machinery. Lipo-chitooligosaccharides ("Myc-LCOs") are produced by AM fungi.

#### Infection Pathways

| Pathway | Description | Examples |
| --- | --- | --- |
| Root hair infection thread | Root hair curls around bacteria, forming a pocket (the infection chamber), and plant-derived tubular infection threads extend inward | *Medicago*, *Lotus*, soybean, pea, clover |
| Crack entry | Bacteria enter at points where lateral roots emerge or at wounds, without root hairs or infection threads | *Arachis hypogaea* (peanut), *Stylosanthes*, *Sesbania* in some conditions |
| Intercellular infection | Bacteria move between cells | *Lupinus* (some species), *Aeschynomene* (some species) |

#### Root Hair Infection Thread Sequence

1. Bacteria attach to root hair tips.
2. The root hair tip changes polarity and curls (the "shepherd's crook").
3. Bacteria are trapped in a microcolony within the curl, and plant cell wall remodeling forms the infection thread through invagination of the plasma membrane and deposition of cell wall material.
4. The infection thread elongates toward the base of the root hair and into cortical cells that have been pre-activated (the cytoplasmic bridge, or pre-infection thread, is a cytoplasmic column across cortical cells).
5. Threads ramify within the nodule primordium, and rhizobia are released into host cells.

---

### Nodule Organogenesis

Nodule organogenesis occurs in parallel with epidermal infection and involves reprogramming of cortical cells.

#### Cell Division and Hormonal Control

- **Cytokinin:** a key trigger. Cytokinin receptor mutants (e.g., *lhk1* in *Lotus*, *cre1* in *Medicago*) have impaired nodule organogenesis, while gain-of-function *LHK1* alleles (e.g., *snf2*) produce spontaneous nodules without rhizobia.
- **Auxin:** transient accumulation in dividing cortical cells. Transient auxin transport inhibition precedes nodule initiation in indeterminate systems. Nod factors reduce auxin export and promote local auxin accumulation. [Inference] The sequence of auxin changes differs between determinate and indeterminate nodule types.
- **Gibberellin:** modulates nodule cell division and infection thread formation, and has both positive and negative effects depending on timing.
- **Ethylene:** a negative regulator of infection and nodule number. Ethylene-insensitive mutants (e.g., *sickle* in *Medicago*) show hyperinfection.
- **Jasmonate, ABA, brassinosteroid, strigolactone:** modulate nodulation, with context-dependent effects.

#### Nodule Types

| Feature | Determinate | Indeterminate |
| --- | --- | --- |
| Origin of primordium | Outer cortex | Inner cortex (and pericycle) |
| Meristem | Transient | Persistent apical meristem |
| Shape | Spherical | Cylindrical, sometimes branched |
| Zonation | Not clearly zoned | Zone I (meristem), II (infection), interzone (II-III), III (fixation), IV (senescence) |
| Typical hosts | *Lotus*, soybean, common bean | *Medicago*, pea, clover, vetch |
| N export | Ureides | Amides |
| Bacteroid differentiation | Little or none | Terminal in IRLC legumes (inverted-repeat-lacking clade), involves NCR peptides |
| Symbiosome | Multiple bacteroids per symbiosome | Typically one bacteroid per symbiosome |

#### Anatomy of a Mature Nodule

A mature nodule contains:

- **Nodule cortex** with an outer and inner layer. The inner cortex includes an oxygen diffusion barrier of tightly packed cells with reduced intercellular spaces, often with a variable-conductance barrier.
- **Nodule parenchyma** that includes vascular bundles.
- **Central infected zone** with infected cells (full of symbiosomes) interspersed with uninfected cells. In determinate nodules, uninfected cells are important in ureide synthesis.
- **Vascular bundles** at the periphery that supply sucrose and mineral nutrients and carry out fixed N.
- **Nodule endodermis** that surrounds vascular tissue.

#### Zonation in Indeterminate Nodules

```mermaid
flowchart LR
    A["Zone I: apical meristem"] --> B["Zone II: infection and bacteroid differentiation"]
    B --> C["Interzone II-III: transition with starch accumulation"]
    C --> D["Zone III: nitrogen fixation"]
    D --> E["Zone IV: senescence"]
```

#### Terminal Bacteroid Differentiation

In IRLC legumes (*Medicago*, pea, vetch, clover), plant **nodule-specific cysteine-rich (NCR) peptides**, antimicrobial-like peptides targeted to the symbiosome via the nodule-specific secretory pathway (involving the signal peptidase complex DNF1), drive bacteroid differentiation. Differentiated bacteroids are elongated or branched, polyploid (genome endoreduplicated), have permeabilized membranes, and have lost the ability to reproduce. In legumes with undifferentiated bacteroids (e.g., *Lotus*, soybean), bacteroids remain viable and can re-enter the soil. [Inference] Terminal differentiation has been proposed to benefit the plant by increasing fixation efficiency and limiting "cheating" by bacteria, but the evolutionary interpretation remains debated.

#### Symbiosome and Peribacteroid Membrane

Rhizobia released from infection threads are enclosed by a host-derived **symbiosome membrane** (also called the peribacteroid membrane). The space between the membrane and bacteroid is the **peribacteroid space**. The symbiosome membrane contains:

- **Nodulin 26 (NOD26)**, an aquaporin-like channel that can transport ammonia, water, and other solutes.
- **Sulfate transporters (SST1)** and **molybdate transporters (MOT)** that supply essential nutrients for nitrogenase.
- **Dicarboxylate transporters** and **H⁺-ATPases** that energize transport.
- **Ammonium and metal transporters**, including iron transporters such as *VTL* genes in *Medicago* (vacuolar iron transporter-like) and *FPN2*.

The bacterium takes up C₄-dicarboxylates (malate, succinate, fumarate) through the **DctA** transporter, which supports respiration and fixation.

---

### Oxygen Management: The Oxygen Paradox

Bacteroids are strict aerobes in energetic terms (oxidative phosphorylation provides the ATP that nitrogenase demands), but nitrogenase is O₂-sensitive. Nodules resolve this using three main mechanisms.

1. **Oxygen diffusion barrier:** a layer of cortical cells with few or filled intercellular spaces limits O₂ entry. Barrier resistance is variable. Changes in water content and intercellular space occupancy in the cortical layer can adjust permeability in minutes (the "variable barrier" hypothesis).
2. **Leghemoglobin (Lb):** a monomeric, nodule-specific hemoglobin (about 16 kDa) accumulated in the cytoplasm of infected cells at millimolar concentrations. It binds O₂ with very high affinity (K_d in the nanomolar range) and facilitates O₂ diffusion to bacteroid terminal oxidases while keeping free O₂ concentration very low (about 10–50 nM). The apoprotein is synthesized by the plant, and heme is supplied by the plant, the bacterium, or both. [Inference] The origin of the heme moiety is reported to differ between systems.
3. **High-affinity terminal oxidases in bacteroids:** the *cbb₃*-type cytochrome oxidase (encoded by *fixNOQP*), with very high O₂ affinity, supports respiration at low free O₂.

The oxygen concentration free in the infected cell, and the leghemoglobin-bound pool, are related by:

$$\text{Y} = \frac{[\text{O}_2]}{[\text{O}_2] + K_d}$$

where $Y$ is the fractional oxygenation of leghemoglobin, $[\text{O}_2]$ is free O₂ concentration, and $K_d$ is the dissociation constant. Because $K_d$ is very small, Lb is largely oxygenated even at nanomolar free O₂, and thereby acts as a buffer and carrier.

The pink or red color of effective nodules is due to leghemoglobin. Ineffective nodules (e.g., from mutants lacking nitrogenase) are typically white or green.

#### Redox and Related Regulation

- Low O₂ is the principal signal activating *nif* and *fix* gene expression through FixL–FixJ or RegSR in rhizobia.
- **Plant hemoglobin genes** in the host are induced by low O₂ and by NIN-related signaling.
- Nodule metabolism relies on antioxidant defenses (ascorbate, glutathione, homoglutathione, catalase, and superoxide dismutase) because leghemoglobin autoxidation and metabolic flux generate ROS.

---

### Nodule Metabolism

#### Carbon Supply

Photosynthate arrives as sucrose via the phloem. Sucrose is cleaved by **sucrose synthase** (SUS) in nodules (nodulin 100, a major nodule enzyme) to UDP-glucose and fructose, and further metabolized through glycolysis to **phosphoenolpyruvate**. PEP carboxylase (PEPC) fixes bicarbonate to oxaloacetate, which is converted to malate by malate dehydrogenase. Malate (and other C₄-dicarboxylates) is the main carbon source delivered to bacteroids.

#### Nitrogen Assimilation

Bacteroids export most of the fixed N as **NH₄⁺/NH₃**, since the bacterial ammonium assimilation system is largely repressed within bacteroids. The plant assimilates ammonium in the cytosol of infected cells.

**The GS–GOGAT cycle:**

1. Glutamine synthetase (GS): glutamate + NH₄⁺ + ATP → glutamine + ADP + Pᵢ
2. Glutamate synthase (Fd- or NADH-GOGAT): glutamine + 2-oxoglutarate + reductant → 2 glutamate

The net result is assimilation of one NH₄⁺ into glutamate at the cost of ATP and reductant:

$$\text{NH}_4^+ + 2\text{-oxoglutarate} + \text{ATP} + 2\,[\text{H}] \rightarrow \text{glutamate} + \text{ADP} + P_i$$

Different GS isoforms contribute: cytosolic GS1 (nodule-specific forms) in infected cells and plastidic GS2 in some contexts.

#### Export Forms of Nitrogen

| Legume group | Nodule type | Main N export | Pathway |
| --- | --- | --- | --- |
| Temperate (pea, alfalfa, clover, lentil, faba bean) | Indeterminate | **Amides**: asparagine, glutamine | Asparagine synthetase (AS) converts glutamine + aspartate to asparagine + glutamate; AAT (aspartate aminotransferase) supplies aspartate |
| Tropical (soybean, common bean, cowpea, mung bean) | Determinate | **Ureides**: allantoin, allantoic acid | Purine synthesis in infected cells, oxidation by xanthine dehydrogenase and urate oxidase (uricase, nodulin 35) in uninfected cells, then allantoinase |
| Some *Lupinus* and *Cicer* | Indeterminate | Amides | Intermediate |

Ureides are N-rich, with C:N ratios of 1:1 (allantoin) or 1:1 (allantoic acid has a C:N ratio of 4:4), which is energetically efficient in carbon use. Asparagine has a C:N ratio of 2:1. This C:N consideration helps explain why tropical legumes with high N demands favor ureides.

#### Metabolic Cooperation Between Plant and Bacteroid

- The plant supplies dicarboxylates, nutrients (Mo, Fe, S, P), and membrane proteins.
- The bacterium supplies NH₃ (or NH₄⁺) and, in some systems, amino acids (the **amino acid cycling** hypothesis in *Rhizobium leguminosarum* bv. *viciae*–pea, in which the plant supplies amino acids and the bacteroid assimilates some NH₃ into amino acids).
- Bacteroid **polyhydroxybutyrate (PHB)** accumulation, glycogen, and fatty acid pools provide reserve carbon. PHB accumulation is common in determinate nodules and in some indeterminate ones, in different amounts, and the effects on fixation efficiency vary.
- Nodule-specific nutrient supply: molybdenum, iron (for nitrogenase and leghemoglobin), cobalt (for vitamin B₁₂ in some rhizobia), sulfur, phosphorus, and also copper and zinc all influence nodulation.

---

### Energetics and Carbon Cost

BNF is energetically expensive. A convenient summary expresses the cost as grams of carbon respired per gram of N fixed.

$$\text{C cost} = \frac{\text{C}_{respired}}{\text{N}_{fixed}}$$

Typical estimates for nodulated legumes fall in the range of roughly 4–8 g C per g N fixed, including nodule maintenance and construction. [Inference] Published values vary with species, developmental stage, nutrient status, and measurement method.

Compared with nitrate assimilation (which requires nitrate reduction in leaves or roots, using NADH/ferredoxin), the net carbon cost for N₂-fixing plants is usually higher at the plant level. However, symbiotic fixation avoids fertilizer production, application, and loss costs. Trade-offs between yield and N source depend on soil N supply, genotype, and environment. In many field contexts with abundant mineral N, fixation is down-regulated.

---

### Regulation of Nodulation

#### Autoregulation of Nodulation (AON)

Plants limit nodule number to balance costs and benefits through a long-distance feedback system involving root-to-shoot and shoot-to-root signals.

1. Rhizobial infection induces root-derived **CLE peptides** (e.g., *RIC1*, *RIC2* in *Lotus*; *CLE12*, *CLE13* in *Medicago*; *RIC1*, *RIC2*, *NIC1* in soybean). These are post-translationally arabinosylated (by enzymes such as ROOT DETERMINED NODULATION 1 [RDN1]).
2. CLE peptides travel in the xylem to the shoot and are perceived by an LRR receptor kinase called **HAR1** (*Lotus*), **SUNN** (*Medicago*), **NARK** (soybean), or **SYM29** (pea), often acting with CLV2 and CRN.
3. In the shoot, perception leads to production of a **shoot-derived inhibitor**, with cytokinin proposed as one candidate. [Inference] The exact identity and transport of the shoot-derived inhibitor remain under investigation. Related components include **TML** (TOO MUCH LOVE), a Kelch-repeat F-box protein that functions in roots.
4. The signal returns to the root and inhibits further nodulation by suppressing NIN activity and nodule primordium formation. Miniature-RNA modules involving **miR2111** also participate: shoot miR2111 positively regulates TML mRNA turnover, increasing susceptibility to nodulation, and AON signaling reduces miR2111 levels.

Hypernodulating mutants (e.g., *har1*, *sunn*, *nark*, *klv*) form numerous nodules and are stunted, indicating that AON limits carbon costs.

#### Nitrate Inhibition

Nitrate suppresses nodulation and nitrogen fixation. Mechanisms include:

- Nitrate-induced **CLE peptides** (*NIC1*, *CLE-RS2*, and others in *Lotus*, soybean, and *Medicago*) acting through the HAR1/NARK pathway.
- Nitrate-responsive transcription factors **NLP (NIN-LIKE PROTEIN)** proteins (e.g., NLP1 in *Medicago*, NRSYM1 in *Lotus*) that interfere with NIN function.
- Local effects on nodule metabolism, including reduced carbohydrate supply to nodules and, in some systems, direct inhibition of nitrogenase by nitrite accumulation or by oxygen diffusion barrier changes.

**Low nitrate** can promote nodulation. In general, the inhibition is concentration-dependent and the threshold differs by species. [Inference] Legumes can tolerate some nitrate in the root zone and still nodulate, and "starter" N has mixed results in field settings.

#### Other Regulatory Inputs

- **Phosphorus and other nutrients:** P deficiency strongly reduces nodulation and fixation because nodules are strong P sinks. Phosphate starvation response factors interact with symbiotic signaling.
- **Drought, salinity, temperature, and soil acidity:** all inhibit nodulation and fixation, often through nodule oxygen permeability changes, carbon limitation, and reduced bacterial survival.
- **Light and photosynthesis:** nodule activity tracks carbohydrate availability and shows diurnal patterns in many species.
- **Nodule senescence:** triggered by developmental signals, stress, and defoliation, and marked by cysteine proteases, loss of leghemoglobin, green pigmentation (due to leghemoglobin breakdown products), and remobilization of nitrogen and nutrients.
- **Host immunity:** symbiosis requires suppression or modulation of defense responses. Symbiotic NCR peptides and Nod factors modulate innate immunity, and strains lacking specific polysaccharides or secretion systems can trigger defense or impaired nodulation. Some rhizobial effectors (T3SS) can extend or restrict host range via recognition by R genes (e.g., *Rj2*/*Rfg1* in soybean).

---

### Phylogeny and Evolution of Nodulation

- **Nitrogen-fixing clade:** nodulating plants occur in four orders (Fabales, Rosales, Cucurbitales, Fagales) that form a monophyletic group, which suggests a shared genetic predisposition rather than a single origin of nodules.
- **Gains and losses:** phylogenomic work indicates that nodulation was lost multiple times, and may have been gained multiple times, although estimates of the number of independent origins differ. [Inference] The precise evolutionary scenario is an active research question.
- **Pathway co-option:** the common symbiosis pathway predates nodulation, since AM symbiosis arose over 400 million years ago.
- **Gene losses in non-nodulating relatives:** loss of *NIN* and *RPG* in non-nodulating lineages within the N-fixing clade supports the idea of repeated loss.
- **Lateral and parallel evolution in bacteria:** symbiosis genes (*nod*, *nif*, *fix*) are frequently carried on symbiotic plasmids or genomic islands that can transfer horizontally between rhizobial lineages.
- **Parasponia:** the only non-legume known to be nodulated by rhizobia. Its symbiosis uses legume-like and AM-like components and has been used to study the genetic basis of nodule evolution.

---

### Related Symbioses: Actinorhizal and Cyanobacterial

#### Actinorhizal Nodules

- **Microsymbiont:** *Frankia* (filamentous actinobacterium).
- **Nodule structure:** a modified lateral root (a coralloid cluster of lobes) with a central vascular bundle, unlike legume nodules whose vascular bundles are peripheral.
- **Infection:** root hair infection in some hosts (e.g., *Alnus*, *Casuarina*) and intercellular infection in others (e.g., *Elaeagnus*, *Ceanothus*).
- **Oxygen protection:** *Frankia* develops **vesicles**, spherical cells with multilayered hopanoid-lipid envelopes that limit O₂ entry. Some hosts (e.g., *Casuarina*) express hemoglobins in nodules.
- **N export:** citrulline in some actinorhizal plants, amides in others.
- **Pioneering role:** actinorhizal plants establish on nutrient-poor soils, glacial moraines, and volcanic sites.

#### *Azolla*–*Anabaena* and Other Cyanobacterial Symbioses

- *Anabaena azollae* (also placed in *Nostoc*) resides in leaf cavities of the fern *Azolla*. Heterocysts (about 20–30% of cells) fix N₂ and supply the host. *Azolla* is used as biofertilizer in rice systems.
- **Cycads** host cyanobacteria in coralloid roots, and *Gunnera* hosts *Nostoc* in stem glands. Hornworts and some liverworts have cyanobacterial associations.

---

### Quantifying Nitrogen Fixation

[Inference] The methods and typical values below are starting points. Accuracy depends on sampling, reference plants, and soil conditions, so optimize and validate for each system.

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Acetylene reduction assay (ARA) | Nitrogenase reduces C₂H₂ to C₂H₄, measured by gas chromatography | Sensitive, cheap, quick | Short-term snapshot; disturbs nodules; conversion ratio to N₂ is variable (theoretical 3:1 to 4:1 C₂H₄:NH₃... see below) |
| ¹⁵N₂ incorporation | Exposure to ¹⁵N₂ gas, then measure enrichment | Direct measurement | Expensive, specialized equipment |
| ¹⁵N natural abundance | Fixed N has $\delta^{15}\text{N}$ closer to 0 than soil mineral N | Integrated over growth, field-appropriate | Requires non-fixing reference plants and stable soil $\delta^{15}\text{N}$ |
| ¹⁵N isotope dilution | Labeled mineral N fertilizer is diluted by fixed N | Field and pot studies | Requires reference plant; label distribution assumptions |
| N difference | Compare total N of fixing legume and a non-fixing reference | Simple | Assumes equal soil N uptake |
| Ureide assay (xylem sap or tissue) | Ureide fraction of xylem N reflects fixation in ureide-exporting legumes | Convenient for soybean and bean | Not applicable to amide exporters; calibration needed |
| Nodule number, mass, and color | Visual indicators of effectiveness | Simple screening | Qualitative |
| Leghemoglobin content | Spectrophotometric or fluorescence assay | Indicator of nodule functional state | Indirect |

In the acetylene reduction assay, two electrons are needed per C₂H₂ to C₂H₄ conversion, whereas N₂ reduction to 2 NH₃ requires six electrons, plus two for the obligate H₂, giving eight total. Hence the theoretical conversion ratio of C₂H₂ reduced to N₂ reduced is 4:1 (when H₂ evolution is included, since eight electrons per N₂ divided by two electrons per C₂H₂ gives four), and empirical ratios range typically from about 3 to 4 or higher. The specific ratio is calibrated per system, ideally with ¹⁵N₂.

**Natural abundance method:**

$$\delta^{15}\text{N} = \left(\frac{R_{sample}}{R_{standard}} - 1\right) \times 1000$$

where $R = {}^{15}\text{N}/{}^{14}\text{N}$ and the standard is atmospheric N₂.

The proportion of N derived from the atmosphere (%Ndfa) is:

$$\%\text{Ndfa} = \frac{\delta^{15}\text{N}_{ref} - \delta^{15}\text{N}_{leg}}{\delta^{15}\text{N}_{ref} - B} \times 100$$

where $\delta^{15}\text{N}_{ref}$ is the value for a non-fixing reference plant, $\delta^{15}\text{N}_{leg}$ is the value for the legume, and $B$ is the $\delta^{15}\text{N}$ of the legume grown with N₂ as its sole N source (to account for isotopic fractionation during fixation).

**N difference:**

$$\text{N}_{fixed} = \text{N}_{legume} - \text{N}_{reference}$$

**Ureide relative abundance (for ureide-exporting legumes):**

$$\text{RUI}\,(\%) = \frac{4 \times [\text{ureides}]}{4 \times [\text{ureides}] + [\text{nitrate}] + [\alpha\text{-amino N}]} \times 100$$

where the factor 4 represents the four N atoms per ureide molecule (allantoin and allantoic acid) and concentrations are in the units of the sample (typically µmol per mL xylem sap).

**Example: Calculating %Ndfa, nitrogen fixed, and acetylene reduction rate**

```python
def delta15n(r_sample, r_standard=0.0036765):
    """delta 15N (per mil) vs atmospheric N2 (R_standard approx. 0.0036765)."""
    return (r_sample / r_standard - 1) * 1000

def ndfa(d_ref, d_leg, b):
    """Percent N derived from the atmosphere, natural abundance method."""
    return (d_ref - d_leg) / (d_ref - b) * 100

def n_fixed(total_n_legume_kg_ha, ndfa_pct):
    """kg N per hectare fixed, given total legume N and %Ndfa."""
    return total_n_legume_kg_ha * ndfa_pct / 100

def ara_rate(ethylene_nmol, hours, nodule_dw_g):
    """Acetylene reduction (umol C2H4 per g nodule dry weight per hour)."""
    return (ethylene_nmol / 1000) / hours / nodule_dw_g

def n2_from_ara(c2h4_umol, ratio=4.0):
    """Convert C2H4 produced to N2 reduced using an assumed conversion ratio."""
    return c2h4_umol / ratio

def ureide_index(ureide_umol_ml, nitrate_umol_ml, amino_n_umol_ml):
    """Relative ureide index (%), with 4 N per ureide molecule."""
    u = 4 * ureide_umol_ml
    return u / (u + nitrate_umol_ml + amino_n_umol_ml) * 100

# Example data (illustrative values)
d_ref, d_leg, b = 6.0, 1.5, -1.0
pct = ndfa(d_ref, d_leg, b)
print(f"%Ndfa: {pct:.1f}")

print(f"N fixed (kg/ha): {n_fixed(150, pct):.1f}")

rate = ara_rate(ethylene_nmol=9000, hours=0.5, nodule_dw_g=0.06)
print(f"ARA: {rate:.0f} umol C2H4 / g nodule DW / h")
print(f"Implied N2 reduced: {n2_from_ara(rate):.0f} umol N2 / g nodule DW / h")

print(f"Relative ureide index: {ureide_index(2.5, 0.5, 1.0):.1f} %")
```

**Output**



```
%Ndfa: 64.3
N fixed (kg/ha): 96.4
ARA: 300 umol C2H4 / g nodule DW / h
Implied N2 reduced: 75 umol N2 / g nodule DW / h
Relative ureide index: 87.0 %
```

Interpretation: the legume derived about 64% of its N from the atmosphere, equivalent to about 96 kg N ha⁻¹ in the example. The ureide index of 87% suggests that most of the xylem N is of symbiotic origin in this illustrative sample. The ARA conversion ratio of 4 is an assumption that should be calibrated.

---

### Experimental Methods and Model Systems

[Inference] Concentrations, durations, and conditions below are typical starting points. Optimize for species, strains, and growth system.

| Method | Application | Typical details |
| --- | --- | --- |
| Model legumes | Genetic dissection | *Medicago truncatula* (indeterminate, IRLC), *Lotus japonicus* (determinate, undifferentiated bacteroids) |
| Nitrogen-free growth media | Induce nodulation | Low-N nutrient solution, sterile vermiculite or perlite, agar plates |
| Rhizobial inoculation | Establish symbiosis | Overnight cultures washed and diluted (e.g., OD₆₀₀ about 0.05–0.1), applied to roots of seedlings |
| Hairy-root transformation (*Agrobacterium rhizogenes*) | Rapid root-specific gene tests | Composite plants with transgenic roots |
| Mutant screens and TILLING | Identify symbiosis genes | EMS mutagenesis, Tnt1 insertion lines (*Medicago*), LORE1 (*Lotus*) |
| Reporter fusions (GUS, fluorescent proteins) | Gene expression in nodules | Promoter fusions, rhizobia expressing *lacZ* or GFP |
| Calcium imaging | Ca²⁺ spiking | Ratiometric or FRET-based nuclear Ca²⁺ sensors (e.g., NupYC2.1) |
| Microscopy | Infection and nodule anatomy | Staining (Toluidine blue, X-gal), confocal, electron microscopy |
| Transcriptomics and laser-capture microdissection | Zone-specific expression | Single-nucleus RNA-seq of nodule cell types |
| Bacterial genetics | Strain analysis | Transposon mutagenesis (Tn5), Tn-seq in planta |
| Split-root systems | Systemic regulation (AON, nitrate) | One root half inoculated and one tested |
| Mass spectrometry | Nod factor analysis, metabolomics | LC-MS of root exudates and nodules |
| Leghemoglobin assays | Nodule function | Pyridine hemochrome assay of heme, absorbance spectra |

---

### Applications in Agriculture and Ecology

#### Inoculants and Seed Treatment

- **Rhizobial inoculants:** commercial strains selected for competitiveness and effectiveness (e.g., *B. japonicum*/*B. diazoefficiens* for soybean in regions where the species is not naturalized). Formulations include peat, liquid, granular, and freeze-dried products.
- **Practical considerations:** viability on seed, compatibility with seed treatments (fungicides can reduce survival), soil acidity, and temperature during storage.
- **Competitiveness vs. effectiveness:** native soil rhizobia that are highly competitive but poorly effective can dominate nodulation ("the inoculant competition problem"). Strain selection balances both traits.
- **Coinoculation** with plant growth–promoting bacteria (e.g., *Azospirillum*, *Bacillus*) is reported to improve nodulation or yield in some situations. [Inference] Effects are variable among studies.

#### Cropping Systems

- **Crop rotation:** legumes in rotation provide residual N to the following crop. The net N benefit depends on N removed in grain (e.g., soybean removes a large fraction of fixed N in harvested seed), so the net soil N balance may be small or negative.
- **Intercropping and agroforestry:** cereal–legume mixtures and N-fixing trees (e.g., *Gliricidia*, *Faidherbia albida*, *Leucaena*) can reduce fertilizer needs.
- **Green manures and cover crops:** vetch, clover, and sunn hemp add organic N and carbon, while *Azolla* contributes in flooded rice.
- **Forage legumes:** alfalfa and clover can supply a significant share of N to mixed swards with grasses.

#### Management of Soil and Environment

- **Soil pH:** acidity limits rhizobial survival and nodulation (e.g., aluminum toxicity, proton toxicity). Liming and acid-tolerant strains help.
- **Phosphorus and micronutrients:** P, Mo, Co, Fe, and B are important for fixation. Molybdenum seed treatments are used in Mo-deficient soils.
- **Mineral N fertilizer:** high soil nitrate suppresses nodulation. Starter N may help establishment in cold soils but should be limited.
- **Water and salinity:** drought and salt inhibit nodule function. Tolerant cultivars and strains are being selected.
- **Environmental benefits and trade-offs:** reduced synthetic fertilizer use lowers greenhouse gas emissions from production. [Inference] Nitrous oxide emissions from legume residues and denitrification by some rhizobia can offset a part of these benefits. Rhizobia carrying *nos* genes can reduce N₂O to N₂.

#### Genetic Improvement and Biotechnology

- **Breeding** for improved nodulation, N₂ fixation capacity under stress, and tolerance to nitrate (e.g., nitrate-tolerant soybean lines).
- **Hup⁺ strain selection:** hydrogen-recycling strains may increase efficiency in some contexts.
- **Genome editing:** targeted modification of AON genes, NLP genes, or symbiosis regulators to tune nodule number.
- **Extension of nodulation to cereals (long-term goals):** strategies include (i) engineering nodulation in non-legume crops (transferring the symbiosis signaling and organogenesis programs), (ii) engineering associative colonization by diazotrophs, and (iii) transferring nitrogenase to plastids or mitochondria. [Speculation] Each approach faces challenges (oxygen protection, ATP and reductant supply, regulation, and ecological risk), and field-ready solutions are not yet established.
- **Synthetic biology of bacteria:** engineering diazotrophs (e.g., *Pseudomonas protegens* Pf-5, *Klebsiella variicola*, *Pivotal*-type commercial products) to release ammonium in the presence of cereals. [Inference] Field performance of commercial products is variable and typically modest.

---

### Common Misconceptions

- **"Plants fix nitrogen."** Plants do not carry nitrogenase. Fixation is carried out by prokaryotes, and plants host and feed them.
- **"Nodules are always on roots and always involve legumes."** Some species (e.g., *Sesbania rostrata*, *Aeschynomene*) have stem nodules, actinorhizal plants are not legumes, and *Parasponia* is a non-legume with rhizobia.
- **"Nitrogenase is a single enzyme that directly produces ammonia from N₂ in one step."** It is a two-component system, requires stepwise electron transfer with ATP hydrolysis, and obligatorily co-produces H₂.
- **"More nodules always mean more fixation."** Nodule number is tightly regulated, hypernodulating mutants are stunted, and nodule effectiveness matters more than number. Pink internal color is an indicator of an active nodule.
- **"Nodules are pink because of chlorophyll or anthocyanin."** The pink color is due to leghemoglobin.
- **"Nitrogen fertilizer helps legumes fix more N."** High mineral N usually reduces nodulation and fixation.
- **"All rhizobia nodulate all legumes."** Host range is specific and determined by flavonoid–NodD recognition, Nod factor structure, and other signals.
- **"Legumes always improve soil nitrogen."** Net contribution depends on how much N is removed in the harvest and how much residue stays in the field.
- **"Fixed N is passed as nitrate."** Fixed N is exported as ammonium-derived organic compounds (amides or ureides).

**Conclusion**

Biological nitrogen fixation links atmospheric N₂ to the biosphere through the bacterial nitrogenase complex. In root-nodule symbioses, plants and bacteria exchange chemical signals (flavonoids and Nod factors), activate the common symbiosis pathway and transcription factors such as NIN, and build organs that combine infection, organogenesis, and nutrient exchange. The nodule solves the oxygen paradox through a diffusion barrier, leghemoglobin, and high-affinity bacterial oxidases, assimilates ammonium through the GS–GOGAT cycle, and exports N as amides or ureides. Autoregulation, nitrate signaling, nutrient status, and stress limit nodule number and activity to match carbon cost with N benefit. Agriculture exploits these systems through inoculants, rotations, and breeding, while current research aims to broaden and optimize N₂ fixation for non-legume crops.

**Related Topics**

- Nitrogenase structure, mechanism, and cofactor biosynthesis
- Nod factor signaling and the common symbiosis pathway
- Arbuscular mycorrhizal symbiosis and shared signaling
- Nodule organogenesis, hormones, and cell fate
- Leghemoglobin and oxygen homeostasis in nodules
- NCR peptides and terminal bacteroid differentiation
- Autoregulation of nodulation and nitrate signaling
- Actinorhizal and cyanobacterial symbioses
- Nitrate and ammonium uptake, transport, and assimilation
- Soil nitrogen cycle: nitrification, denitrification, and mineralization
- Phosphorus nutrition and symbiotic nitrogen fixation
- Rhizobial inoculant technology and strain competition
- Engineering nitrogen fixation in cereals
- Legumes in crop rotation, intercropping, and agroforestry