## Seed Development


### Overview

**Seed development** (seed formation, or **seed maturation** in its later phase) is the process by which a fertilized ovule becomes a mature seed: a dispersal unit containing a dormant or quiescent **embryo**, usually a nutritive tissue (**endosperm**, **perisperm**, or cotyledon reserves), and a protective **seed coat (testa)**. In angiosperms, seed development begins with **double fertilization**, in which one sperm fuses with the egg to form the diploid zygote and a second sperm fuses with the central cell to form the (typically triploid) primary endosperm nucleus. The surrounding **integuments** of the ovule become the seed coat, and the **ovary wall** becomes the pericarp of the fruit.

The seed is the key innovation of seed plants. It protects the embryo, supplies it with reserves, spreads it in space (dispersal), and spreads it in time (dormancy and longevity). Seed development is therefore the physiological basis of crop yield (grain, oilseeds, pulses), seed quality (vigor, germination, storability), and propagation.

**Key Points**

- Seed development integrates three genetically distinct compartments: the **embryo** (2n, 1 maternal + 1 paternal genome), the **endosperm** (typically 3n, 2 maternal + 1 paternal), and the **maternal tissues** (integuments or seed coat, 2n maternal).
- Development proceeds through three overlapping phases: **morphogenesis (early embryogenesis and cell division)**, **maturation (storage product accumulation and acquisition of desiccation tolerance)**, and **late maturation (desiccation, quiescence, and dormancy establishment)**.
- **Hormones** shape the phases: auxin and cytokinin in early growth, gibberellins in early seed growth and fruit set, and **abscisic acid (ABA)** in maturation, dormancy, and desiccation tolerance.
- The master regulators of maturation are the **LAFL network** (LEAFY COTYLEDON1, ABSCISIC ACID INSENSITIVE3, FUSCA3, LEAFY COTYLEDON2) and associated transcription factors.
- **Endosperm** nourishes the embryo and is imprinted, so parent-of-origin gene dosage controls seed size and viability.
- Seed storage products (starch, oils, storage proteins) are synthesized from sucrose and amino acids imported through the maternal phloem, and are deposited in **protein storage vacuoles**, **oil bodies (oleosomes)**, and **amyloplasts**.
- Mature seeds can be **orthodox** (desiccation tolerant) or **recalcitrant** (desiccation sensitive), a distinction with major consequences for storage and conservation.

---

### Seed Structure and Terminology

| Component | Origin | Ploidy | Function |
| --- | --- | --- | --- |
| **Embryo** (embryo axis plus cotyledon or cotyledons) | Zygote | 2n | Future seedling |
| **Endosperm** | Fertilized central cell | Usually 3n | Nutrient reserve, signaling, and growth regulation |
| **Perisperm** | Nucellus | 2n (maternal) | Storage tissue in some families (such as Caryophyllales, sugar beet, quinoa) |
| **Seed coat (testa and tegmen)** | Integuments | 2n (maternal) | Protection, dormancy, dispersal, permeability control |
| **Funiculus and hilum** | Ovule stalk | 2n (maternal) | Attachment scar and nutrient supply route |
| **Micropyle** | Gap in integuments | n/a | Water entry and radicle exit point |

#### Seed Types by Reserve Location

| Seed type | Main reserve tissue at maturity | Examples |
| --- | --- | --- |
| **Endospermic (albuminous)** | Persistent endosperm | Cereals, castor bean, coconut, date palm, coffee |
| **Non-endospermic (exalbuminous)** | Cotyledons (endosperm consumed during development) | Pea, bean, soybean, sunflower, *Brassica*, peanut |
| **Perispermic** | Perisperm | Beet, quinoa, *Nymphaea* (both endosperm and perisperm in some) |
| **Orchid-type (dust seeds)** | Minimal reserves, undifferentiated embryo | Orchidaceae (germination requires mycorrhizal fungi) |
| **Arabidopsis-type** | A single layer of endosperm (aleurone-like) plus cotyledon reserves | *Arabidopsis thaliana* |

#### Monocot Versus Dicot Seed

| Feature | Monocot (grass caryopsis, such as maize) | Dicot (such as bean, *Arabidopsis*) |
| --- | --- | --- |
| Cotyledons | One (scutellum, absorptive) | Two |
| Embryo protection | Coleoptile (shoot) and coleorhiza (root) | None of these structures |
| Main reserves at maturity | Starchy endosperm | Cotyledons (many) or endosperm (some) |
| Fruit and seed | Caryopsis (fruit wall fused to seed coat) | Seed in pod, drupe, or other fruit |
| Outer endosperm layer | **Aleurone** (living, secretes hydrolases upon germination) | Aleurone-like layer in some |

---

### Overall Timeline and Phases

```mermaid
flowchart TD
    A["Double fertilization"] --> B["Phase 1: Early development (morphogenesis)"]
    B --> B1["Zygote elongation and asymmetric division"]
    B --> B2["Embryo patterning: globular, heart, torpedo"]
    B --> B3["Free-nuclear endosperm, then cellularization"]
    B --> B4["Seed coat differentiation begins"]
    B --> C["Phase 2: Maturation (storage and growth)"]
    C --> C1["Cell expansion and storage product accumulation"]
    C --> C2["ABA rise and LAFL network activity"]
    C --> C3["Acquisition of desiccation tolerance (LEA proteins, sugars)"]
    C --> D["Phase 3: Late maturation"]
    D --> D1["Water loss (desiccation) in orthodox seeds"]
    D --> D2["Metabolic quiescence"]
    D --> D3["Dormancy establishment and seed coat finalization"]
    D --> E["Mature dry seed: dispersal"]
```

(svg_diagram) appears in the label of the following illustration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Arial, sans-serif" font-size="12">
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">Phases of Seed Development (svg_diagram)</text>
<rect x="40" y="55" width="220" height="40" rx="6" fill="#e8f4e8" stroke="#2e7d32" />
<text x="150" y="80" text-anchor="middle" fill="#111" font-weight="bold">Phase 1: Morphogenesis</text>
<rect x="290" y="55" width="260" height="40" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="420" y="80" text-anchor="middle" fill="#111" font-weight="bold">Phase 2: Maturation</text>
<rect x="580" y="55" width="190" height="40" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="675" y="80" text-anchor="middle" fill="#111" font-weight="bold">Phase 3: Late maturation</text>
<line x1="40" y1="330" x2="770" y2="330" stroke="#333" stroke-width="1.5" />
<text x="405" y="360" text-anchor="middle" fill="#555">Time after fertilization (schematic, not to scale)</text>
<line x1="40" y1="330" x2="40" y2="110" stroke="#333" stroke-width="1.5" />
<text x="14" y="220" fill="#555" transform="rotate(-90 14,220)" text-anchor="middle">Relative level</text>
<path d="M40,300 C100,250 160,200 220,170 C280,150 340,200 420,250 C500,290 600,310 770,315" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<text x="150" y="150" fill="#2e7d32">Fresh weight</text>
<path d="M40,320 C150,318 250,300 330,260 C400,215 450,170 520,150 C600,140 700,150 770,150" fill="none" stroke="#c62828" stroke-width="2.5" />
<text x="600" y="132" fill="#c62828">Dry weight (reserves)</text>
<path d="M40,325 C200,322 300,300 380,240 C440,190 500,170 560,200 C620,240 700,300 770,322" fill="none" stroke="#1565c0" stroke-width="2.5" stroke-dasharray="6,4" />
<text x="470" y="180" fill="#1565c0">ABA (second peak)</text>
<path d="M40,325 C300,325 480,325 560,300 C620,270 680,220 770,200" fill="none" stroke="#6a1b9a" stroke-width="2.5" stroke-dasharray="2,3" />
<text x="640" y="190" fill="#6a1b9a">Desiccation tolerance</text>
<line x1="275" y1="105" x2="275" y2="330" stroke="#999" stroke-dasharray="4,4" />
<line x1="565" y1="105" x2="565" y2="330" stroke="#999" stroke-dasharray="4,4" />
</svg>

Timing varies by species. In *Arabidopsis thaliana* the whole process from fertilization to dry seed takes roughly 3 weeks, while in many cereals it takes 4 to 8 weeks and in some woody perennials several months to over a year [timings depend on temperature and genotype].

---

### Embryogenesis

#### Zygote and Early Divisions

The zygote is polarized, with a basal vacuolar end and an apical cytoplasm-rich end. In *Arabidopsis* it elongates (roughly threefold) before an **asymmetric division** that yields:

- A small **apical cell**, which gives rise to most of the embryo proper.
- A larger **basal cell**, which forms the **suspensor** (a stalk that anchors and supplies the embryo) and contributes the **hypophysis** (precursor of the root stem-cell niche).

Zygote polarity and the first division depend on the **YODA (YDA) MAP kinase cascade**, the receptor-like kinase **SHORT SUSPENSOR (SSP)** pathway (reported to be paternally delivered in *Arabidopsis* [the generality of this paternal contribution is uncertain]), and **WRKY2**, which activates **WOX8/WOX9** in the basal lineage. **WOX2** marks the apical lineage.

#### Stages of Dicot Embryogenesis (*Arabidopsis*)

| Stage | Description |
| --- | --- |
| **One-cell** | Elongated zygote |
| **Two-cell** | Apical and basal cells |
| **Octant (eight-cell)** | Two tiers of four cells (upper and lower) in the embryo proper |
| **Dermatogen (16-cell)** | Protoderm (**ATML1/PDF2**-regulated) is specified by a tangential division of outer cells |
| **Globular** | Radial symmetry. Auxin accumulation and **hypophysis** specification |
| **Transition (late globular to heart)** | Bilateral symmetry begins. Cotyledon primordia initiate |
| **Heart** | Two cotyledon primordia visible, with the shoot apical meristem (SAM) forming between them |
| **Torpedo** | Elongation of cotyledons and axis; vascular tissue differentiates |
| **Walking-stick, bent-cotyledon, mature** | Embryo fills the seed, cotyledons bend, and storage reserves accumulate |

#### Patterning Mechanisms

- **Auxin transport and signaling:** **PIN-FORMED (PIN)** efflux carriers, along with **MONOPTEROS (MP/ARF5)** and **BODENLOS (BDL/IAA12)**, establish the apical-basal axis and the root pole. Gain-of-function *bdl* or loss of *MP* results in rootless embryos.
- **Radial patterning:** **SHORT-ROOT (SHR)** and **SCARECROW (SCR)** define ground tissue and endodermis; the **WOX5** and **PLETHORA (PLT)** genes mark the root stem-cell niche.
- **Shoot meristem formation:** **WUSCHEL (WUS)** and **SHOOTMERISTEMLESS (STM)**, with **CLAVATA** signaling, establish the SAM, and the **CUC1/CUC2** genes mark the cotyledon boundary.
- **Cotyledon identity:** controlled in part by **LEC1**, **LEC2**, and auxin-responsive factors.
- **Epidermis:** **ATML1/PDF2** promote protoderm identity, and the cuticle is a barrier whose integrity relies on **GASSHO (GSO1/GSO2) receptor kinases**, which interact with the peptide **TWISTED SEED1 (TWS1)** to maintain a functional embryo cuticle and seed coat adherence. [Details come from Arabidopsis studies.]

#### Monocot Embryogenesis

In grasses, the embryo shows a more variable early division pattern. After the proembryo stage, a **transition stage** gives rise to a **scutellum** (the single cotyledon, absorptive), **coleoptile** (protective sheath around the first leaf), **shoot apical meristem**, **radicle**, and **coleorhiza** (sheath around the radicle). The scutellum absorbs nutrients from the endosperm during germination.

#### Embryo Types

| Type | Features | Example |
| --- | --- | --- |
| **Cotyledonary dicot** | Two cotyledons, SAM in a notch | *Arabidopsis*, bean, pea |
| **Grass embryo** | Scutellum, coleoptile, coleorhiza | Maize, wheat, rice |
| **Undifferentiated (basal angiosperms, orchids)** | Few cells at maturity | Orchidaceae, *Ranunculus ficaria* |
| **Polyembryony** | More than one embryo per seed | *Citrus* (nucellar embryony) |

---

### Endosperm Development

#### Developmental Types

| Type | Pattern | Examples |
| --- | --- | --- |
| **Nuclear (free-nuclear)** | Repeated nuclear divisions without cytokinesis, forming a syncytium, followed by cellularization | *Arabidopsis*, cereals, soybean, coconut |
| **Cellular** | Cell walls form after each division from the start | Tomato, petunia, many Asteridae |
| **Helobial** | The first division forms a large chalazal and small micropylar chamber, and then the micropylar chamber becomes cellular and the chalazal may stay nuclear | Many monocots (Alismatales) |

#### Nuclear Endosperm in *Arabidopsis*

1. The primary endosperm nucleus divides rapidly without cytokinesis, forming a **syncytium** with nuclei in three domains: **micropylar (MPE)**, **peripheral (PEN)**, and **chalazal (CZE)**. The chalazal cyst contains the **chalazal nodules**, which are involved in nutrient transfer from the maternal vascular tissue.
2. At roughly the late globular embryo stage, **cellularization** begins at the micropylar end and sweeps toward the chalazal end, through **radial microtubule systems (RMS)** and anticlinal wall formation (alveolation), then periclinal divisions.
3. Most of the endosperm is consumed during later seed development, leaving a **single peripheral cell layer** at maturity (aleurone-like), which participates in germination control.

The timing of cellularization influences seed size, and delayed or failed cellularization is associated with seed abortion in interploidy crosses (see imprinting).

#### Cereal Endosperm Differentiation

Cereal endosperm differentiates into four main cell types:

| Cell type | Position | Function |
| --- | --- | --- |
| **Starchy endosperm** | Central, makes up most of the grain | Stores starch and storage proteins (prolamins, glutelins). Cells undergo programmed cell death in late development |
| **Aleurone layer** | Outer layer (1 layer in maize, rice and wheat; 3 layers in barley) | Living cells with protein bodies and lipids. After imbibition, they secrete α-amylase and proteases under gibberellin signaling |
| **Basal endosperm transfer layer (BETL)** | Next to the maternal vascular supply | Transfer cells with wall ingrowths for nutrient uptake |
| **Embryo-surrounding region (ESR)** | Around the embryo | Likely involved in embryo-endosperm signaling |

The **DEK1** (calpain-like protein) and **CRINKLY4 (CR4)** receptor kinase pathways are needed for aleurone specification in maize, and the **NAKED ENDOSPERM (NKD)** and **ZmIDD** genes are associated with starchy endosperm versus aleurone identity [details differ between species].

#### Endosperm Programmed Cell Death

In cereals, starchy endosperm cells undergo programmed cell death during late grain filling, which is regulated by ethylene and other factors. The grain's storage tissue is therefore largely dead at maturity, but it keeps its reserves for use by the embryo.

---

### Maternal Tissues: Seed Coat and Fruit

#### Seed Coat Differentiation

The ovule integuments differentiate after fertilization under signals from the endosperm. In *Arabidopsis*, the seed coat has five cell layers from two integuments:

| Layer | Integument | Features |
| --- | --- | --- |
| **Outer epidermis (ii... outer integument, oi2)** | Outer | Deposits **mucilage** (pectin-rich, primarily rhamnogalacturonan I) in the apoplast and builds a central **columella** |
| **Subepidermal layer (oi1)** | Outer | Thin-walled, largely crushed |
| **Palisade layer (ii2)** | Inner | Thick secondary cell wall, often lignified in some species |
| **Pigmented layer (ii1')** | Inner | **Proanthocyanidins (tannins)** produce brown color (controlled by the **TT** genes, such as *TRANSPARENT TESTA 2* (*TT2*), *TT8*, and *TTG1*) |
| **Endothelium (ii1)** | Inner | Innermost layer that borders the endosperm and accumulates proanthocyanidins |

The **FERTILIZATION-INDEPENDENT SEED (FIS) PRC2 complex** and endosperm-derived auxin help coordinate integument growth. Endosperm-derived signals such as **auxin** and **TT16/AGL63 (ABS)** regulate seed coat development [reported in Arabidopsis; multi-step details are still under study].

#### Seed Coat Functions

- **Physical protection** against mechanical injury, pathogens, and herbivores.
- **Water permeability control:** in some legumes, an impermeable palisade layer with a lens or **strophiole** gives **physical dormancy** (hardseededness).
- **Dormancy imposition:** by limiting oxygen or water, releasing inhibitors, or mechanically restraining the embryo (**coat-imposed dormancy**).
- **Dispersal aids:** mucilage (adhesion to animals or soil), wings, hairs (cotton lint is from epidermal seed hairs), arils, and elaiosomes (lipid-rich food bodies that attract ants).

#### Nutrient Transfer Pathway

Nutrients arrive from the mother plant through the **phloem** in the funiculus, then pass through the maternal tissues, and must cross a **symplastic discontinuity** between maternal and filial tissues, so transfer is **apoplastic** at this interface. Sugars are unloaded into the apoplast, partly through **SWEET** efflux transporters (such as SWEET11, 12, and 15) and taken up by the embryo or endosperm through sucrose transporters (**SUC/SUT**) and hexose transporters, or after cleavage by **cell-wall invertase (CWINV)**. Amino acids move through amino acid transporters (such as UMAMIT and AAP families). The chalazal region and the **suspensor** are important for transfer in dicots, and the BETL in cereals.

#### Fruit Development

Seed development is coordinated with **fruit growth**:

- Fertilization-triggered hormones (auxin and gibberellin) trigger **fruit set** and ovary growth. In the absence of fertilization, the ovary senesces.
- **Parthenocarpy** (fruit without fertilization) can occur naturally or be induced, and results in seedless fruit.
- Seeds act as sources of hormones that stimulate pericarp growth. Seed number and fruit size are often correlated.

---

### Storage Product Accumulation

#### Sink Strength and Carbon Flow

Sucrose supplied by the mother plant is converted in the filial tissues to substrates for storage product biosynthesis. Flux through **sucrose synthase**, **invertase**, **hexokinase**, and **plastidial pathways** channels carbon to:

| Product | Site | Biosynthetic features | Typical species |
| --- | --- | --- | --- |
| **Starch** | Amyloplasts | ADP-glucose pyrophosphorylase (AGPase), starch synthases, branching and debranching enzymes | Cereals, potato (tuber, not seed), pea (wrinkled-seed mutants), maize |
| **Storage oils (triacylglycerols, TAGs)** | Oil bodies (oleosomes) budding from the ER | Fatty acids made in plastids, then assembled on ER through the Kennedy pathway and by DGAT and PDAT enzymes; **oleosins** coat the oil bodies | Oilseed rape, sunflower, soybean, *Arabidopsis* |
| **Storage proteins** | Protein storage vacuoles (PSVs) | Synthesized on the ER and transported to vacuoles through the Golgi or direct ER-derived bodies | Legumes, cereals, *Brassica* |
| **Phytate** (myo-inositol hexakisphosphate) | Globoids in PSVs | Storage of phosphate and minerals | Most seeds |
| **Cell wall storage polysaccharides** | Walls | Mannans, galactomannans, xyloglucans | Date palm, guar, coffee, tamarind |
| **Raffinose family oligosaccharides** | Cytosol | Protective sugars in desiccation tolerance | Many seeds |

#### Storage Protein Classes (Osborne Classification)

| Class | Solubility | Example |
| --- | --- | --- |
| **Albumins** | Water | 2S albumins (*Brassica*, *Arabidopsis*); enzymes |
| **Globulins** | Dilute salt | 7S vicilin and 11S legumin (legumes); 12S cruciferin (*Brassica*) |
| **Prolamins** | Alcohol-water | Zeins (maize), gliadins and glutenins (wheat), hordeins (barley) |
| **Glutelins** | Dilute acid or alkali | Rice glutelin, wheat glutenin |

Storage protein genes are transcriptionally activated in the maturation phase by factors including **ABI3**, **FUS3**, **LEC1**, and bZIP factors (such as **ABI5**, and **OPAQUE2** in maize endosperm). Sulfur and nitrogen supply affect their composition, and storage proteins are mobilized as an amino acid source during germination.

#### Starch Accumulation in Cereal Endosperm

- Amyloplasts synthesize **amylose** (linear α-1,4 glucan, via granule-bound starch synthase, GBSS or Waxy) and **amylopectin** (branched, with α-1,6 linkages).
- The *waxy* mutant lacks GBSS and gives nearly pure amylopectin ("waxy" or glutinous rice and maize).
- High-amylose lines show altered branching enzyme activity (*SBEIIb* mutations).
- Grain filling depends on the supply of assimilates from current photosynthesis and remobilization from stems and leaves.

#### Oil Accumulation

The transcription factor **WRINKLED1 (WRI1)**, an AP2/EREBP factor, is controlled by LEC1, LEC2, and FUS3, and it activates genes of glycolysis and fatty acid synthesis. Mutants lacking WRI1 have wrinkled seeds with about 80% less oil [value for *Arabidopsis wri1*, approximate]. Oil content in oilseed crops can reach 40 to 50% of seed dry weight in rapeseed and sunflower [values vary by cultivar].

---

### Regulation: Genes, Hormones, and Epigenetics

#### The LAFL Network and Maturation Program

The core regulators of seed maturation are the **B3-domain** and **CCAAT-binding** transcription factors:

| Factor | Family | Role |
| --- | --- | --- |
| **LEAFY COTYLEDON1 (LEC1)** and **LEC1-LIKE (L1L)** | NF-YB (CCAAT-binding) | Embryo identity, cotyledon development, activation of maturation genes |
| **ABSCISIC ACID INSENSITIVE3 (ABI3)** | B3 domain | ABA-dependent maturation, desiccation tolerance, dormancy |
| **FUSCA3 (FUS3)** | B3 domain | Maturation, repression of GA signaling |
| **LEAFY COTYLEDON2 (LEC2)** | B3 domain | Auxin biosynthesis, storage product gene activation; can induce somatic embryogenesis when overexpressed |

These factors form a regulatory network (the **LAFL network**), and they activate target genes encoding storage proteins, oleosins, and **late embryogenesis abundant (LEA) proteins**. They are repressed after seed maturation to allow germination. **ABI5** and other bZIP factors act downstream with ABI3 in ABA responses.

#### Repression of the Maturation Program in Vegetative Tissues and After Germination

Polycomb repressive complexes (**PRC1** and **PRC2**) and **chromatin remodelers** (such as **PICKLE (PKL)**, which promotes H3K27me3 deposition at seed maturation genes) maintain the LAFL genes in a repressed state in seedlings. HDACs and the **HSI/VAL** B3-domain repressors act through histone deacetylation and Polycomb recruitment to silence the maturation program at germination. Loss of these factors can cause embryonic traits (such as storage-product accumulation) in seedlings [observed in *pkl* and *val1 val2* mutants].

#### Hormonal Control

| Hormone | Role in seed development |
| --- | --- |
| **Auxin** | Embryo patterning, endosperm-derived signal for seed coat and fruit growth, and cell division |
| **Cytokinin** | Cell division in early endosperm and embryo, and seed size in some species |
| **Gibberellins (GA)** | Early seed growth, seed coat development, fruit set, and in cereals, later germination (aleurone amylase induction) |
| **ABA** | Two peaks in some species: an early maternal peak and a later embryo-synthesized peak that drives maturation, storage reserve gene expression, desiccation tolerance, and **primary dormancy** |
| **Ethylene** | Endosperm programmed cell death in cereals, and fruit ripening |
| **Brassinosteroids** | Seed size regulation (such as via integument cell expansion) |

ABA acts through the PYR/PYL/RCAR receptors, PP2C phosphatases, and SnRK2 kinases, which activate ABI3, ABI5, and related factors. The **ABA:GA ratio** is a major determinant of seed dormancy versus germination.

#### Sugar Signaling

**Trehalose-6-phosphate (T6P)**, **SnRK1**, and hexokinase-linked sugar signaling coordinate carbon supply with the transition to storage and with embryo growth. High hexose levels in the early phase promote cell division, whereas high sucrose in the later phase promotes differentiation and storage [general model; details vary among species].

---

### Genomic Imprinting and Parental Conflict

**Genomic imprinting** is an epigenetic marking that makes a gene expressed from only the maternal (**maternally expressed gene, MEG**) or paternal (**paternally expressed gene, PEG**) allele. It occurs mainly in the endosperm.

- **DEMETER (DME)**, a DNA glycosylase expressed in the central cell, removes methylation at specific loci, enabling maternal-allele expression.
- The **FIS-PRC2** complex (**MEDEA (MEA)**, **FIS2**, **FIE**, **MSI1**) deposits H3K27me3 and maintains repression of certain alleles, and loss of function leads to endosperm overproliferation and seed abortion when the mutant allele is maternal.
- **Parental conflict (kinship) hypothesis:** paternal alleles are expected to promote resource allocation to the offspring, and maternal alleles to limit it, because the mother invests in progeny with different fathers. Imprinting patterns are consistent with this prediction in some cases, but alternative hypotheses exist [debated].

#### Endosperm Balance and Interploidy Crosses

Successful endosperm development typically requires a **2 maternal : 1 paternal genome** ratio. Deviations cause abnormal development:

| Cross (female × male) | Endosperm genome ratio (m:p) | Typical outcome in *Arabidopsis* |
| --- | --- | --- |
| 2x × 2x | 2:1 | Normal |
| 2x × 4x | 2:2 | Delayed cellularization, endosperm overgrowth, seed abortion or large seeds |
| 4x × 2x | 4:1 | Early cellularization, small seeds |

This "triploid block" can be partly overcome by mutations in paternal-excess pathways (for example, loss of paternally expressed regulators such as *ADMETOS*) and by manipulating DNA methylation [mechanisms are species-dependent].

#### Seed Size Regulation

Seed size is controlled by interacting maternal, endosperm, and embryo factors:

- **Maternal sporophyte:** integument growth, with **TTG2**, **ARF2**, **AP2**, and **KLU/CYP78A5** acting to control cell number and size.
- **Endosperm:** timing of cellularization, with the **HAIKU (IKU)** pathway (IKU1, IKU2 and MINI3) promoting growth.
- **Signaling peptides and receptor-like proteins:** the **EOD3/CYP78A6** cytochrome P450, and **GW2, GS3, GW5, GS5** and related genes that regulate grain size in rice. The **GW2** E3 ligase restricts cell division in the rice hull.
- **Yield components:** seed number and seed size trade off.

---

### Maturation, Desiccation Tolerance, and Dormancy

#### Acquisition of Desiccation Tolerance

Orthodox seeds lose most of their water (to roughly 5 to 15% moisture content by fresh weight, depending on species) and survive. Protective mechanisms include:

| Mechanism | Description |
| --- | --- |
| **LEA proteins** | Hydrophilic, largely disordered proteins that protect proteins and membranes during water loss (possible roles include water replacement, membrane stabilization, and ion sequestration) |
| **Non-reducing sugars** | Sucrose and **raffinose family oligosaccharides (RFOs)** promote vitrification (glassy state) and stabilize macromolecules |
| **Heat shock proteins (small HSPs)** | Chaperone activity |
| **Antioxidant systems** | Tocopherols, glutathione, ascorbate, and ROS-scavenging enzymes |
| **Chlorophyll degradation and plastid dedifferentiation** | Required for storage and longevity; mutants with retained chlorophyll (such as *stay-green* or *abi3*) show reduced longevity |
| **Cell wall changes and cytoplasm condensation** | Reduction in vacuole size, and structural reinforcement |
| **DNA and protein repair capacity** | Enzymes such as PIMT (protein L-isoaspartyl methyltransferase) help maintain viability |

#### The Glassy State

In the dry state, the cytoplasm forms an amorphous **glass**, a highly viscous solid that limits molecular mobility and chemical reactions, thereby supporting longevity. The glass transition temperature ($T_g$) depends on water content and composition, and seed storage is most stable when storage temperature is below $T_g$. A widely used empirical rule (Harrington's rules) states that seed longevity roughly doubles for each 1% decrease in seed moisture content (between about 5% and 14%) and for each 5 °C decrease in storage temperature (within roughly 0 to 50 °C). These are approximate rules.

#### Seed Longevity Model

The **Ellis–Roberts viability equation** predicts the loss of viability during storage:

$$v = K_i - \frac{p}{\sigma}$$

where $v$ is viability in probit units, $K_i$ is the initial viability (probit), $p$ is storage time, and $\sigma$ is the time for viability to fall by one probit unit (the standard deviation of the distribution of seed death times). The parameter $\sigma$ is modeled as

$$\log_{10}\sigma = K_E - C_W \log_{10} m - C_H T - C_Q T^{2}$$

where $m$ is moisture content (%), $T$ is temperature (°C), and $K_E$, $C_W$, $C_H$, $C_Q$ are species-specific constants. Using this model requires species-specific constants, and the model is valid only within the ranges of moisture and temperature used in its derivation.

**Example (illustrative values).** If $K_i = 2.5$ probits (about 99.4% initial viability), and $\sigma = 20$ years under cool and dry storage, then after $p = 30$ years $v = 2.5 - 30/20 = 1.0$ probit, corresponding to roughly 84% viability (probit 1.0 → the standard normal cumulative probability for z = 1.0 added to 5-based conventions is approximately 0.84 when expressed using normal equivalent deviates). The viability percentage is $\Phi(v)$, where $\Phi$ is the standard normal cumulative distribution function:

$$\text{Viability} = \Phi(v) = \Phi(1.0) \approx 0.841$$

**Output:** approximately 84% viability after 30 years under these assumed parameters.

#### Orthodox, Recalcitrant, and Intermediate Seeds

| Category | Desiccation response | Storage | Examples |
| --- | --- | --- | --- |
| **Orthodox** | Tolerate drying to low moisture and subzero temperatures | Seed banks (dry, at −18 °C is standard) | Most crops (cereals, legumes, *Brassica*), *Arabidopsis* |
| **Recalcitrant** | Desiccation sensitive, killed by drying below a high critical moisture content (often 20 to 50%) | Short-term, hydrated; cryopreservation of embryonic axes | Cacao, mango, avocado, oak, rubber, coconut, many tropical trees |
| **Intermediate** | Tolerate some drying but are damaged by cold or by extreme drying | Limited storage | Coffee, citrus, oil palm |

Recalcitrant seeds often shed at high water content and with little or no dormancy, a strategy associated with moist tropical habitats. They lack the full desiccation tolerance program, and conserving them is a major challenge [mechanisms are not fully understood].

#### Dormancy Establishment

**Dormancy** is an internal block to germination in a viable seed under conditions that would otherwise allow germination.

| Class | Basis | Examples |
| --- | --- | --- |
| **Physiological dormancy (PD)** | Embryo or surrounding tissues restrain radicle protrusion; high ABA:GA ratio; relieved by cold stratification, dry after-ripening, or light | *Arabidopsis*, many temperate species, wheat (preharvest sprouting resistance) |
| **Morphological dormancy (MD)** | Underdeveloped embryo that must grow before germination | Apiaceae, many ferns, *Magnolia* |
| **Morphophysiological dormancy (MPD)** | Underdeveloped embryo and physiological dormancy | Many woodland species (for example, *Aquilegia*) |
| **Physical dormancy (PY)** | Water-impermeable seed or fruit coat | Many legumes, Malvaceae, Convolvulaceae |
| **Combinational dormancy (PY + PD)** | Both impermeable coat and physiological dormancy | Some Geraniaceae |

**Primary dormancy** is established during maturation, under maternal environmental influences (temperature, photoperiod, nutrient status). Cooler maturation temperatures often produce deeper dormancy [direction of effect varies among species]. Key regulators include **DELAY OF GERMINATION1 (DOG1)**, a major dormancy-associated quantitative trait locus (QTL) gene, **ABA biosynthesis genes (NCED, ABA2, AAO3)**, and the **seed coat** (tannins and permeability).

**After-ripening** is the gradual loss of dormancy during dry storage, and involves oxidation, mRNA and protein modifications, and changes in sensitivity to ABA.

**Preharvest sprouting** (germination on the mother plant before harvest) is a major problem in cereals such as wheat, and it correlates with insufficient dormancy; *MOTHER OF FT AND TFL1 (MFT)* and *Phs1*/*TaMKK3* are examples of loci linked to variation in wheat dormancy.

**Viviparous mutants** (such as *vp1* in maize, an ABI3 ortholog, and ABA-deficient mutants) germinate on the cob or in the fruit because they lack ABA signaling or synthesis.

---

### Seed Development Across Plant Groups

| Group | Features |
| --- | --- |
| **Gymnosperms** | Seed comprises a haploid female gametophyte (nutritive tissue, pre-formed), an embryo, and a seed coat from the integument. No double fertilization, so no true endosperm. Development can take months to over a year (pines, 2 years in some species) |
| **Basal angiosperms** | Diploid or other-ploidy endosperm in some groups (*Nymphaea*, *Amborella*) and persistent perisperm in some |
| **Monocots** | Endosperm often persistent; embryo with a single cotyledon (scutellum in grasses) |
| **Eudicots** | Endosperm absorbed in many (legumes, *Brassica*), or retained (castor, coffee, tomato) |
| **Apomicts** | Embryo develops without egg fertilization. Endosperm may require fertilization (pseudogamy) or arise autonomously |

---

### Environmental Effects on Seed Development

- **Temperature:** high temperature during grain filling shortens the duration and reduces final seed weight (wheat, rice, maize), alters protein and starch composition, and affects dormancy. Heat during meiosis and fertilization lowers seed set.
- **Water deficit:** reduces assimilate supply, shortens grain filling, and can induce early ABA-driven maturation and reduced yield. Severe drought during early seed development can cause abortion.
- **Nutrition:** nitrogen supply influences storage protein content (for example, wheat protein), and sulfur deficiency alters the balance of sulfur-rich proteins. Phosphorus supply influences phytate accumulation.
- **Light and photoperiod:** the maternal photoperiod and light quality affect dormancy depth and seed size [species-dependent].
- **Elevated CO₂:** can increase seed yield in some C3 crops but often reduces grain protein and some micronutrient concentrations [effects vary by cultivar and environment].
- **Maternal environment effects:** environmental conditions experienced by the mother plant carry over to the seed through dormancy, size, composition, and epigenetic marks.

---

### Seed Development Mutants and Genetic Evidence

| Mutant or gene | Species | Phenotype |
| --- | --- | --- |
| *lec1*, *lec2*, *fus3* | *Arabidopsis* | Defects in storage product accumulation and desiccation tolerance, with cotyledons showing leaf-like traits |
| *abi3* | *Arabidopsis* | ABA-insensitive, reduced dormancy, green seeds, reduced longevity |
| *wri1* | *Arabidopsis* | Wrinkled seeds with greatly reduced oil |
| *yda*, *ssp* | *Arabidopsis* | Failure of zygote elongation, abnormal suspensor |
| *mp*, *bdl* | *Arabidopsis* | Rootless embryos, defective vascular patterning |
| *gso1 gso2*, *tws1* | *Arabidopsis* | Defective embryo cuticle, with fusion and misshapen seeds |
| *tt2*, *tt8*, *ttg1* | *Arabidopsis* | Yellow (transparent testa) seed coat |
| *mea*, *fis2*, *fie* | *Arabidopsis* | Endosperm overproliferation and seed abortion (maternal effect) |
| *iku1*, *iku2*, *mini3* | *Arabidopsis* | Smaller seeds with precocious endosperm cellularization |
| *dog1* | *Arabidopsis* | Reduced seed dormancy |
| *vp1*, *vp14* | Maize | Precocious germination (viviparous) |
| *opaque2*, *floury2* | Maize | Altered endosperm protein and texture; high-lysine opaque-2 types |
| *waxy (wx)* | Maize, rice | Starch with nearly no amylose |
| *shrunken (sh2, bt2)* | Maize | Reduced starch (AGPase deficiency) and a shrunken kernel |
| *rugosus (r)* | Pea | Wrinkled seeds (starch branching enzyme deficiency, Mendel's "wrinkled" allele) |
| *Gn1a*, *GW2*, *GS3* | Rice | Grain number or grain size variation |

---

### Experimental Methods

#### Morphology and Cell Biology

- **Cleared whole-mount ovules and seeds** with differential interference contrast (DIC) microscopy to follow embryo stages.
- **Histology and electron microscopy** of storage bodies, wall ingrowths, and cell types.
- **Confocal and light-sheet imaging** with cell-type-specific fluorescent reporters (such as marker lines for embryo, endosperm, and seed coat).
- **Micro-CT and MRI** for non-destructive imaging of seeds and grains.

#### Physiology and Biochemistry

- **Fresh and dry weight time courses** (seed filling curves) and moisture content measurement.
- **Quantification of storage compounds:** starch (enzymatic assay), protein (Kjeldahl, Dumas, or Bradford), and oil (Soxhlet extraction, NMR, or GC of fatty acid methyl esters).
- **Hormone profiling** (ABA, GA, auxin) by LC-MS/MS with isotope-labeled standards.
- **Germination assays, tetrazolium viability tests, and accelerated aging tests** for vigor and longevity.

#### Genetics and Genomics

- **Embryo and endosperm dissection** for **laser-capture microdissection (LCM)** and for cell-type-specific RNA-seq, and **single-nucleus RNA-seq** of developing seeds.
- **Parent-of-origin transcriptomics** with reciprocal crosses between accessions with SNPs, and bisulfite sequencing of endosperm DNA.
- **Chromatin profiling** (ChIP-seq, CUT&Tag, ATAC-seq) of maturation genes.
- **QTL mapping and genome-wide association studies (GWAS)** for seed size, oil, protein, and dormancy.
- **CRISPR/Cas9 editing and mutant screens** (for example, for seed size, shattering, and dormancy genes).
- **Tissue culture:** **immature embryo culture** and **embryo rescue** (also used for wide crosses).

---

### Practical Examples

**Example: Ploidy and genome dosage in a developing wheat-like seed**

Consider a diploid species with $n = 7$ (so $2n = 14$).

| Tissue | Origin | Ploidy | Chromosome number |
| --- | --- | --- | --- |
| Embryo | Egg (7) + sperm (7) | 2n | 14 |
| Endosperm (initial) | 2 polar nuclei (7 + 7) + sperm (7) | 3n | 21 |
| Seed coat (integuments) | Maternal sporophyte | 2n | 14 |

The endosperm carries a 2 maternal : 1 paternal genome ratio, which is the baseline for the imprinting and dosage effects described above. Cereal endosperm cells commonly undergo **endoreduplication** (DNA replication without mitosis), so nuclear DNA content rises well above 3C in many cells during grain filling [extent depends on species and genotype].

**Example: Estimating grain filling rate and duration**

Grain dry weight follows a roughly sigmoidal curve. A common simplified model for the linear grain-filling phase is

$$W = R_g \times D_g$$

where $W$ is final grain dry weight, $R_g$ is the mean grain filling rate, and $D_g$ is the effective grain filling duration. For a wheat grain with $R_g = 1.5\ \text{mg grain}^{-1}\ \text{day}^{-1}$ and $D_g = 25$ days:

$$W = 1.5 \times 25 = 37.5\ \text{mg}$$

If a heat wave shortens the duration to 20 days with the same rate, $W = 30$ mg, a reduction of

$$\frac{37.5 - 30}{37.5} \times 100\% = 20\%$$

**Output**

| Scenario | $R_g$ (mg/day) | $D_g$ (days) | Final weight (mg) |
| --- | --- | --- | --- |
| Control | 1.5 | 25 | 37.5 |
| Heat-shortened | 1.5 | 20 | 30.0 |

This is an idealized linear model. Heat can also change the rate, and real filling curves are curved at the start and end.

**Example: Thousand-seed weight and seed yield components**

Yield per area $= N_{\text{seeds}} \times \bar{w}$, where $N_{\text{seeds}}$ is seeds per unit area and $\bar{w}$ is mean seed weight. Suppose a field produces 20,000 grains per m² with a thousand-grain weight (TGW) of 40 g, so $\bar{w} = 0.040$ g:

$$\text{Yield} = 20{,}000 \times 0.040\ \text{g} = 800\ \text{g m}^{-2} = 8.0\ \text{t ha}^{-1}$$

(as $1\ \text{g m}^{-2} = 0.01\ \text{t ha}^{-1}$). If a breeding line raises TGW to 44 g with the same grain number, yield rises to 8.8 t ha⁻¹, a 10% gain. Seed number and seed size often compensate for each other, so such gains are not always realized.

**Example: Interpreting a mutant phenotype**

A mutant *Arabidopsis* line produces seeds that are green at maturity, fail to survive desiccation beyond a few days of storage, and show no dormancy. Storage protein and oil levels are reduced, and ABA applied exogenously does not rescue the phenotype.

Interpretation: reduced ABA sensitivity combined with loss of maturation traits points to a defect in ABA signaling and the maturation transcriptional program, consistent with *abi3* or a closely related component (such as *fus3* or *lec1*), because the chlorophyll retention and reduced storage reserves indicate failure to run the maturation program. Complementation tests, mapping, or sequencing would be used to identify the gene [alternative explanations, such as ABA-biosynthesis mutations, would be rescued by ABA, which was not observed here].

**Example: Interploidy cross seed outcomes**

A tetraploid *Arabidopsis* plant is pollinated by a diploid. The embryo is $2x + 1x = 3x$, and the endosperm has two maternal copies of a diploid egg-derived central cell, so $4x$ (central cell: $2 \times 2x = 4x$) plus a paternal $1x$ gives $5x$, with a maternal:paternal ratio of $4:1$. This ratio departs from $2:1$ and typically gives small seeds with early cellularization, consistent with maternal excess. The reciprocal cross gives paternal excess, and typically delayed cellularization.

---

### Agricultural and Biotechnological Applications

| Application | Link to seed development |
| --- | --- |
| **Cereal grain yield and quality** | Grain size, grain number, and starch and protein composition determine yield and milling or baking quality |
| **Oilseed improvement** | Engineering fatty acid profiles (high oleic, omega-3 enriched) and oil content using *WRI1*, *DGAT*, and *FAD2* targets |
| **Nutritional quality** | High-lysine maize (*opaque2*, quality protein maize), biofortification of iron, zinc, and provitamin A in the endosperm, and low-phytate lines |
| **Preharvest sprouting resistance** | Breeding for appropriate dormancy in wheat and barley (*Phs*, *MFT*, *TaMKK3*), while maintaining uniform germination for malting |
| **Seed vigor and storability** | Selection for longevity and uniform germination, seed priming, and storage under controlled moisture and temperature |
| **Seed banks and conservation** | Orthodox seeds stored dry at low temperature (for example, at −18 °C); recalcitrant seeds require cryopreservation of embryonic axes or in vitro methods |
| **Hybrid and F₁ seed production** | Controlled pollination and male sterility, with seed quality and purity testing |
| **Seedless fruit** | Parthenocarpy or triploid seed abortion in watermelon, grapes, and bananas |
| **Seed coat engineering** | Altering seed coat color, mucilage, or permeability (such as reducing hardseededness in legumes, and low-tannin lines) |
| **Reduced shattering and domestication traits** | Selection of non-shattering alleles (such as in *SH1* in sorghum and rice and *qSH1* in rice) to retain seed at harvest |
| **Embryo rescue and doubled haploids** | Cultures of immature embryos from wide crosses and from haploid induction systems |
| **Genome editing of seed traits** | Editing of grain size, dormancy, and composition genes (for example, *GW2*, *GS3*, *Gn1a*) and of allergen or anti-nutrient genes |

---

### Common Misconceptions

- **"A seed is just the embryo."** A seed has three genetically distinct parts: the embryo, the endosperm (or perisperm), and the maternal seed coat.
- **"Endosperm is always present in mature seeds."** Many dicot seeds (pea, bean, sunflower) consume the endosperm during development, and store reserves in cotyledons. Cereals retain a large endosperm.
- **"Endosperm is always triploid."** Triploidy is typical in *Polygonum*-type embryo sacs, but ploidy varies among embryo sac types and species.
- **"Seed maturation is simply drying out."** Desiccation tolerance, storage compound synthesis, and dormancy establishment are active, genetically programmed processes, and drying follows these steps.
- **"ABA only inhibits growth."** In seeds, ABA drives maturation, storage product accumulation, and desiccation tolerance, in addition to enforcing dormancy.
- **"All seeds can be dried and frozen."** Recalcitrant seeds (cacao, mango, oak) are killed by desiccation and often by chilling.
- **"Dormancy and quiescence are the same."** Quiescent seeds germinate when water is supplied under permissive conditions. Dormant seeds do not, even under favorable conditions, until dormancy is broken.
- **"The fruit and seed are the same."** The fruit is the mature ovary (with the ovary wall as pericarp), and it can contain one or many seeds. In grasses, the pericarp is fused with the seed coat, so a grain is a fruit (caryopsis).
- **"The seed coat is dead and passive."** The coat is a developing, metabolically active maternal tissue during development, and it controls dormancy, permeability, and signaling before it dies.
- **"Genetic composition is the same in all seed tissues."** The embryo and endosperm are the product of fertilization and differ from the mother's genotype, while the seed coat is genetically identical to the mother.

---

### Conclusion

Seed development converts a fertilized ovule into a desiccation-tolerant, nutrient-stocked, protected propagule through coordinated development of three genetically distinct compartments. Early on, polarity and patterning events, driven by auxin, YDA signaling, and WOX and PLT transcription factors, establish the embryo body plan, while the endosperm passes through a syncytial phase and cellularizes in a manner that controls seed size. The maturation phase, driven by the LAFL transcriptional network and ABA, switches embryo and endosperm to storage product synthesis (starch, oil, and protein), acquisition of desiccation tolerance, and dormancy. Maternal tissues supply nutrients, form the protective seed coat, and shape dormancy. Imprinting and genome dosage balance parental contributions, and environmental conditions during development shape yield, composition, and dormancy. Knowledge of these processes underpins crop improvement for yield and nutrition, control of dormancy and preharvest sprouting, seed storage and conservation, and genome editing of seed traits.

**Related Topics**

- Double fertilization
- Embryogenesis and pattern formation in plants
- Endosperm development and genomic imprinting
- Seed dormancy and germination
- Abscisic acid and gibberellin signaling
- Seed storage proteins and starch biosynthesis
- Plant lipid and oil biosynthesis
- Desiccation tolerance and LEA proteins
- Fruit development and ripening
- Seed dispersal mechanisms
- Seed banks and cryopreservation
- Seed vigor, priming, and storability
- Apomixis and clonal seed production
- Somatic embryogenesis and plant regeneration
- Grain yield components and cereal breeding