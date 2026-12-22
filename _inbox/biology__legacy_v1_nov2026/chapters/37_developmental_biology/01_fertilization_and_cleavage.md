## Fertilization and Cleavage


### Definition and Scope

**Fertilization** is the fusion of a haploid sperm and a haploid egg (oocyte) to form a diploid **zygote**, restoring the chromosome number, combining parental genomes, and activating the egg's developmental program. **Cleavage** is the series of rapid mitotic divisions that partition the large zygote cytoplasm into progressively smaller cells called **blastomeres**, with little or no growth, producing a **blastula** (or **blastocyst** in mammals).

| Term | Definition |
| --- | --- |
| **Gamete** | Haploid reproductive cell (sperm or egg) |
| **Oocyte / ovum** | Female gamete, often arrested in meiosis until fertilization |
| **Zygote** | Diploid cell formed by gamete fusion |
| **Blastomere** | A cell produced by cleavage |
| **Morula** | Solid ball of blastomeres |
| **Blastula / blastocyst** | Hollow embryo with a fluid-filled cavity (blastocoel) |
| **Maternal factors (determinants)** | mRNAs and proteins deposited in the egg during oogenesis |
| **Zygotic genome activation (ZGA)** | Onset of transcription from the embryo's own genome |
| **Mid-blastula transition (MBT)** | Point at which cleavage cycles lengthen, zygotic transcription begins, and cells gain motility (in amphibians and fish) |

This reference covers sea urchin, *Xenopus*, zebrafish, *Drosophila*, *C. elegans*, mouse, and human, since they illustrate the range of mechanisms. Species-specific timings are approximate and vary with temperature and conditions.

### Gametes Before Fertilization

#### Oogenesis and Egg Organization

- Oocytes accumulate yolk, mRNAs, proteins, ribosomes, mitochondria, and organelles during growth.
- Most vertebrate oocytes arrest in **prophase I** (germinal vesicle stage) and resume meiosis in response to hormones (**oocyte maturation**), then arrest again at **metaphase II** (MII) in most vertebrates, or at other stages in some species (for example metaphase I in some invertebrates, and pronuclear stage in sea urchins, which complete meiosis before fertilization).
- Oocyte maturation is driven by **maturation-promoting factor (MPF)**, a complex of CDK1 and cyclin B. Arrest at MII is maintained by **cytostatic factor (CSF)**, which includes the **Mos–MAPK** pathway and **Emi2**, inhibiting the anaphase-promoting complex/cyclosome (APC/C).
- **Polarity:** many eggs have an **animal pole** (site of polar bodies, usually less yolk) and a **vegetal pole** (more yolk). In amphibians, the animal hemisphere is pigmented.
- **Egg coverings:** a plasma membrane surrounded by an extracellular coat: the **vitelline envelope** (invertebrates, amphibians, fish chorion) or the **zona pellucida (ZP)** (mammals), composed of glycoproteins (ZP1 to ZP4 in humans; ZP1 to ZP3 in mouse). In mammals, **cumulus cells** embedded in hyaluronic acid surround the oocyte.
- **Cortical granules** just beneath the egg plasma membrane contain enzymes and glycosaminoglycans for the block to polyspermy.

#### Spermatogenesis and Sperm Structure

| Region | Contents | Function |
| --- | --- | --- |
| **Head** | Condensed haploid nucleus (protamine-packaged DNA in many species) and **acrosome** (Golgi-derived vesicle with hydrolytic enzymes) | Delivers paternal genome; acrosomal enzymes assist penetration of coats |
| **Midpiece** | Mitochondria wrapped around axoneme and centriole | ATP production |
| **Flagellum (tail)** | 9+2 microtubule axoneme with dynein | Motility |

Sperm are typically transcriptionally silent and contribute the genome, a centriole (in most animals except rodents), and signaling factors, such as **PLCζ** in mammals, that activate the egg.

### The Fertilization Sequence

```mermaid
flowchart TD
    A["Sperm chemotaxis and activation"] --> B["Contact with egg coat or cumulus"]
    B --> C["Acrosome reaction"]
    C --> D["Penetration of vitelline envelope or zona pellucida"]
    D --> E["Sperm-egg plasma membrane binding and fusion"]
    E --> F["Egg activation: Ca2+ wave, cortical reaction"]
    F --> G["Block to polyspermy"]
    F --> H["Resumption of meiosis and completion of meiosis II"]
    G --> I["Pronuclear formation and migration"]
    H --> I
    I --> J["Syngamy: parental genomes combine (mitotic spindle forms)"]
    J --> K["First cleavage division"]
```

#### Step 1: Sperm Guidance and Activation

- **Chemotaxis:** In sea urchins, egg jelly peptides such as **resact** (*Arbacia*) bind a guanylyl cyclase receptor on the sperm flagellum, raising cGMP and altering Ca²⁺ influx through CatSper-like channels, which steers sperm up the gradient.
- **Capacitation (mammals):** Sperm acquire fertilizing ability during transit through the female tract (about hours in humans). Changes include cholesterol efflux from the membrane, increased intracellular pH and Ca²⁺, protein tyrosine phosphorylation, and **hyperactivated motility**. The sperm-specific Ca²⁺ channel **CatSper** is required for hyperactivation and male fertility.
- **Thermotaxis and rheotaxis** may also guide mammalian sperm.

#### Step 2: Acrosome Reaction

Contact with the egg coat triggers exocytosis of the acrosome.

| Feature | Sea Urchin | Mammal |
| --- | --- | --- |
| **Trigger** | Sulfated fucose polysaccharides in egg jelly | Binding to ZP3 glycoproteins (classical model), progesterone, and other factors; recent evidence suggests acrosome reaction may begin before ZP contact in mouse [Inference; debated] |
| **Events** | Ca²⁺ influx, acrosome exocytosis, **actin polymerization** forms the **acrosomal process** | Ca²⁺ influx, acrosome exocytosis; hydrolases (acrosin, hyaluronidase) released |
| **Binding molecule on sperm** | **Bindin**, exposed on the acrosomal process | **IZUMO1** exposed on the inner acrosomal membrane |
| **Egg receptor** | Species-specific bindin receptor on the vitelline envelope | **JUNO** (folate receptor 4) on the oolemma |

Species-specific recognition ensures reproductive isolation. In sea urchins, bindin variants and their receptors co-evolve, contributing to species-specific fertilization.

#### Step 3: Gamete Binding and Fusion

- In mammals, **IZUMO1** on sperm binds **JUNO** on the oocyte, an essential interaction (mice lacking either are infertile). **CD9** on the oocyte surface is required for fusion, and additional factors (for example **SPACA6**, **TMEM81**, **DCST1/2**) are implicated in sperm-egg fusion [Inference regarding the exact functional assembly of the fusion machinery].
- After fusion, the sperm nucleus and in many species the centriole enter the egg cytoplasm.

#### Step 4: Egg Activation and the Calcium Wave

Fusion triggers a rise in cytosolic free Ca²⁺ that is the universal trigger for egg activation.

**Mechanism (mammals):** The sperm delivers **phospholipase C zeta (PLCζ)**, which hydrolyzes **PIP₂** to **IP₃** and **DAG**. IP₃ binds **IP₃ receptors (IP₃R1)** on the endoplasmic reticulum, releasing stored Ca²⁺.

$$\text{PIP}_2 \xrightarrow{\text{PLC}\zeta} \text{IP}_3 + \text{DAG}$$



$$\text{IP}_3 + \text{IP}_3\text{R} \rightarrow \text{Ca}^{2+}\ \text{release from ER}$$

| Species Group | Ca²⁺ Pattern |
| --- | --- |
| **Sea urchin, *Xenopus*, fish** | A single large wave sweeping across the egg from the point of sperm entry (propagates at roughly 5 to 30 µm/s, species dependent) |
| **Mammals** | Repetitive **Ca²⁺ oscillations** lasting for several hours, each spike lasting a minute or so |

In ascidians and some others, the activation mechanism differs, and in some species a sperm-derived factor and a Src-family kinase pathway participate. The exact pathways vary, and the model of PLCζ as the key mammalian sperm factor is well supported but still studied.

Ca²⁺ waves propagate through positive feedback (**calcium-induced calcium release**), where Ca²⁺ sensitizes IP₃Rs.

**Downstream consequences of the Ca²⁺ rise:**

1. **Cortical reaction** (exocytosis of cortical granules).
2. **Exit from MII arrest** by activation of CaMKII, which leads to degradation of Emi2, activation of APC/C, destruction of cyclin B and securin, and completion of meiosis II with extrusion of the second polar body.
3. **Metabolic activation:** increased protein synthesis, oxidative metabolism, and intracellular pH in sea urchin (via Na⁺/H⁺ exchange).
4. **Recruitment of maternal mRNAs** through cytoplasmic polyadenylation and translation.

#### Step 5: Block to Polyspermy

**Polyspermy** (entry of more than one sperm) generally yields lethal multipolar spindles and abnormal chromosome numbers in most animals. Eggs use two main mechanisms.

| Block | Timing | Mechanism | Species |
| --- | --- | --- | --- |
| **Fast block** | Seconds | Rapid depolarization of the egg membrane (for example from about −70 mV to about +20 mV in sea urchins due to Na⁺ influx), which prevents additional sperm fusion | Sea urchin, frogs (via Cl⁻ efflux) |
| **Slow block (cortical reaction)** | Seconds to minutes | Cortical granule exocytosis releases proteases, glycosaminoglycans, and peroxidases that modify the egg coat | Most animals |
| **Zona reaction (mammals)** | Minutes | Cortical granule enzymes (for example **ovastacin**) cleave **ZP2**, preventing sperm binding | Mammals |
| **Membrane block (mammals)** |  | Reduced fusion competence of the oolemma (JUNO shed in vesicles) | Mouse [Inference; mechanism proposed in recent work] |

In sea urchin, cortical granule contents cause the vitelline envelope to lift and harden into the **fertilization envelope**. Granule enzymes cleave sperm-binding connections, osmotic swelling lifts the envelope, and **ovoperoxidase** crosslinks tyrosines to harden it.

In mammals, the fast electrical block is minor or absent, so the zona reaction is the primary block.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 360" width="880" height="360" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="880" height="360" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Egg Activation Signaling Cascade (svg_diagram)</text>
<rect x="30" y="70" width="150" height="60" rx="8" fill="#cfe2f3" stroke="#333333" />
<text x="105" y="96" text-anchor="middle" font-size="12" fill="#1a1a1a">Sperm-egg fusion</text>
<text x="105" y="114" text-anchor="middle" font-size="12" fill="#1a1a1a">PLCζ delivered</text>
<rect x="230" y="70" width="150" height="60" rx="8" fill="#d9ead3" stroke="#333333" />
<text x="305" y="96" text-anchor="middle" font-size="12" fill="#1a1a1a">PIP2 to IP3 + DAG</text>
<text x="305" y="114" text-anchor="middle" font-size="12" fill="#1a1a1a">at plasma membrane</text>
<rect x="430" y="70" width="150" height="60" rx="8" fill="#fff2cc" stroke="#333333" />
<text x="505" y="96" text-anchor="middle" font-size="12" fill="#1a1a1a">IP3R opens on ER</text>
<text x="505" y="114" text-anchor="middle" font-size="12" fill="#1a1a1a">Ca2+ release</text>
<rect x="630" y="70" width="200" height="60" rx="8" fill="#fce5cd" stroke="#333333" />
<text x="730" y="96" text-anchor="middle" font-size="12" fill="#1a1a1a">Ca2+ wave or</text>
<text x="730" y="114" text-anchor="middle" font-size="12" fill="#1a1a1a">oscillations across egg</text>
<line x1="180" y1="100" x2="228" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="380" y1="100" x2="428" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="580" y1="100" x2="628" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<rect x="60" y="220" width="220" height="60" rx="8" fill="#f4cccc" stroke="#333333" />
<text x="170" y="246" text-anchor="middle" font-size="12" fill="#1a1a1a">Cortical granule exocytosis</text>
<text x="170" y="264" text-anchor="middle" font-size="12" fill="#1a1a1a">(slow block to polyspermy)</text>
<rect x="330" y="220" width="220" height="60" rx="8" fill="#d9d2e9" stroke="#333333" />
<text x="440" y="246" text-anchor="middle" font-size="12" fill="#1a1a1a">CaMKII, Emi2 degradation,</text>
<text x="440" y="264" text-anchor="middle" font-size="12" fill="#1a1a1a">APC/C activation, meiosis II exit</text>
<rect x="600" y="220" width="230" height="60" rx="8" fill="#d9ead3" stroke="#333333" />
<text x="715" y="246" text-anchor="middle" font-size="12" fill="#1a1a1a">Metabolic activation and</text>
<text x="715" y="264" text-anchor="middle" font-size="12" fill="#1a1a1a">translation of maternal mRNA</text>
<line x1="730" y1="130" x2="170" y2="218" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="730" y1="130" x2="440" y2="218" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="730" y1="130" x2="715" y2="218" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<text x="440" y="330" text-anchor="middle" font-size="12" fill="#555555">Ca2+ rise is the common trigger for the major events of egg activation</text>
</svg>

#### Step 6: Pronuclei, Centrosome, and Syngamy

- After completion of meiosis II, the egg nucleus becomes the **female pronucleus**.
- The sperm nucleus undergoes **chromatin decondensation**: nuclear envelope breakdown at the sperm head, replacement of protamines with maternal histones (aided by nucleoplasmin and related chaperones), and reformation of a nuclear envelope, producing the **male pronucleus**.
- The **sperm centriole** (in most species) recruits pericentriolar material and nucleates a **sperm aster**, which pushes the male pronucleus toward the female pronucleus along microtubules (dynein-mediated).
- **Pronuclear fusion** in sea urchins occurs by merging of nuclear envelopes before mitosis. In mammals the pronuclei do not fuse in interphase. Instead the nuclear envelopes break down and parental chromosomes align on a common spindle at the first mitosis (**syngamy** in mammals is thus achieved at metaphase of the first cleavage).
- **DNA replication** occurs within each pronucleus during the first cell cycle in mammals.
- **Rodents** inherit the centrosome from the egg (sperm centrioles degenerate) and build the first spindle from acentriolar microtubule organizing centers.

**Parental genome reprogramming:** after fertilization, the paternal genome in mammals undergoes active demethylation (**TET3**-mediated oxidation of 5-methylcytosine), while the maternal genome loses methylation more passively through replication. **Imprinted loci** are protected from this erasure by factors such as **STELLA (DPPA3)** and **ZFP57**. The details vary by species.

#### Special Cases and Variants

| Phenomenon | Description |
| --- | --- |
| **Parthenogenesis** | Development from an unfertilized egg (natural in some insects, reptiles, and fish; induced artificially in some animals). In mammals, imprinting requirements generally prevent development to term |
| **Gynogenesis and androgenesis** | Embryos with only maternal or only paternal genomes; in mouse these are non-viable because of imprinting |
| **Internal vs. external fertilization** | External in many aquatic species (sea urchin, frog, most fish); internal in mammals, birds, reptiles |
| **Mitochondrial inheritance** | Paternal mitochondria are generally eliminated in mammals (ubiquitin-mediated degradation and autophagy-related processes), producing maternal inheritance of mtDNA, with rare reported exceptions |
| **Sperm entry point** | Sets the dorsoventral axis in *Xenopus* via cortical rotation |
| **Intracytoplasmic sperm injection (ICSI)** | Clinical technique that bypasses binding and fusion by injecting a sperm into the oocyte |

### Cleavage: General Principles

#### Features of Cleavage

- Rapid cell cycles alternating **S phase** and **M phase**, with very short or absent **G1** and **G2** gap phases during early cycles (in many species).
- No net growth: the embryo volume stays about constant, while cell number increases and cell size decreases.
- Cell cycles are driven by stored maternal proteins and mRNAs; early embryos largely lack transcription-dependent checkpoint control.
- Cleavage divisions are orchestrated by oscillations in **CDK1–cyclin B** activity (an MPF oscillator) with **APC/C** driving cyclin destruction.

**Nucleocytoplasmic ratio:** the ratio of nuclear (DNA) content to cytoplasmic volume increases with each division. In many species (*Xenopus*, zebrafish, *Drosophila*) the rising ratio is a trigger for the **mid-blastula transition**.

$$\text{Nucleocytoplasmic ratio} = \frac{\text{amount of DNA (or number of nuclei)}}{\text{cytoplasmic volume}}$$

#### The Cleavage Furrow and Spindle Orientation

- In animal cells, the **mitotic spindle** position determines the **cleavage plane**: the contractile ring of actin and myosin II assembles in the cortex midway between the spindle poles, directed by signals from the central spindle and astral microtubules (RhoA activation by the centralspindlin–Ect2 pathway).
- **Hertwig's rules:** (1) the nucleus tends to lie in the center of its protoplasmic mass, and (2) the spindle's long axis tends to lie along the long axis of the cell, so cells divide perpendicular to their long axis. Yolk, which impedes furrowing, influences these planes.

#### Effect of Yolk on Cleavage Patterns

| Egg Type | Yolk Distribution | Cleavage Pattern | Examples |
| --- | --- | --- | --- |
| **Isolecithal (oligolecithal)** | Little yolk, evenly distributed | **Holoblastic** (complete), radial or rotational or spiral | Sea urchin, mammals, *C. elegans* (small yolk), annelids, mollusks |
| **Mesolecithal** | Moderate yolk concentrated toward vegetal pole | **Holoblastic, unequal** | Amphibians (*Xenopus*) |
| **Telolecithal** | Dense yolk throughout most of the cell | **Meroblastic** (incomplete), discoidal | Fish (zebrafish), reptiles, birds |
| **Centrolecithal** | Yolk in central mass surrounded by cytoplasm | **Meroblastic**, superficial | Most insects (*Drosophila*) |

**Holoblastic cleavage** divides the entire egg. **Meroblastic cleavage** divides only the yolk-free cytoplasm at the animal pole (discoidal) or periphery (superficial), leaving the yolk undivided.

### Cleavage Patterns by Type

| Pattern | Description | Example |
| --- | --- | --- |
| **Radial holoblastic** | Division planes are parallel or perpendicular to the animal–vegetal axis, producing tiers of blastomeres | Sea urchin, *Xenopus* |
| **Spiral holoblastic** | Spindles oblique to the axis, producing quartets of micromeres that sit in the furrows between macromeres, with alternating clockwise and counterclockwise tilts | Mollusks, annelids, flatworms |
| **Bilateral holoblastic** | First cleavage plane defines the future bilateral symmetry axis | Ascidians |
| **Rotational holoblastic** | Meridional first division, then one blastomere divides meridionally and the other equatorially | Mammals, *C. elegans* |
| **Discoidal meroblastic** | Cleavage furrows restricted to a cap of cytoplasm at the animal pole, forming a **blastoderm** | Zebrafish, birds, reptiles |
| **Superficial meroblastic** | Nuclei divide without cytokinesis, then migrate to the periphery | *Drosophila* |

### Cleavage in Model Organisms

#### Sea Urchin

- **Radial holoblastic** cleavage after a pronuclear fusion in a 20 to 40 minute cycle range (dependent on temperature and species).
- First two cleavages are **meridional** (through the animal–vegetal axis), giving four equal blastomeres. The third cleavage is **equatorial**, giving an animal tier of eight cells.
- The fourth cleavage is distinctive: the **animal four cells divide meridionally** into eight equal **mesomeres**, while the **vegetal four cells divide equatorially but unequally** into four large **macromeres** and four small **micromeres** at the vegetal pole.
- Micromeres are the **primary mesenchyme** (skeletogenic) precursors and act as a signaling center (the "organizer-like" micromere signal).
- By about 120 cells the embryo forms a hollow **blastula** with a single layer of cells around the **blastocoel**, hatches from the fertilization envelope, and swims by cilia.
- Experiments by Driesch showed that separating early blastomeres can yield complete small larvae (regulative development), while later stages are more restricted.

#### *Xenopus laevis* (Amphibian)

- Mesolecithal egg, with a pigmented animal hemisphere and vegetal yolk.
- Sperm entry in the animal hemisphere triggers **cortical rotation**: the cortex rotates about 30° relative to the cytoplasm, transporting **dorsal determinants** (such as Wnt pathway components, including **Dishevelled** and **Wnt11** mRNA) toward the future dorsal side opposite the sperm entry point. This establishes the dorsal side and the **Nieuwkoop center**.
- Cleavage is holoblastic and unequal: the first two divisions are meridional, the third is **latitudinal but displaced toward the animal pole**, creating four small animal blastomeres and four large vegetal ones.
- The cell cycle is about 30 minutes at room temperature and is synchronous during early cycles.
- The **mid-blastula transition (MBT)** occurs around cycle 12 (about 4096 cells), when cycles lengthen, asynchrony appears, zygotic transcription starts, and cells become motile.
- The blastocoel forms in the animal hemisphere, displaced from center.

#### Zebrafish (Danio rerio)

- Telolecithal egg with a yolk cell. After fertilization, cytoplasm streams to the animal pole to form the **blastodisc**.
- **Discoidal meroblastic** cleavage: first divisions are synchronous at about 15 minute intervals at 28.5 °C, producing a cap of cells above the yolk.
- Early cleavages are incomplete at the base, so cells remain cytoplasmically connected to the yolk until about the 8th or 9th division.
- Around the 10th cycle (**MBT**, about 1000 cells), cycles lengthen, zygotic transcription begins (with the earliest transcripts, such as *miR-430* and homeodomain genes, activated slightly before), and the **yolk syncytial layer (YSL)** forms from marginal cells fusing with the yolk cell.
- The blastoderm differentiates into the **enveloping layer (EVL)**, **deep cells**, and then undergoes **epiboly** (spreading over the yolk), preparing for gastrulation.
- Pioneer factors **Nanog, Pou5f3 (Oct4 homolog), and Sox19b** drive zygotic genome activation.

#### *Drosophila melanogaster*

- Centrolecithal egg with central yolk. After fertilization, the zygote nucleus undergoes **13 rapid synchronous mitoses** with no cytokinesis, producing a **syncytial blastoderm**. Cycles take about 8 to 10 minutes initially (cycles 1 to 8 near 8 minutes, lengthening later).
- Nuclei migrate to the cortex around cycle 9 to 10, and pole cells (future germ cells) form at the posterior.
- During interphase 14, membranes invaginate between the nuclei to form the **cellular blastoderm** (**cellularization**), about 6000 cells. The MBT coincides with this stage: cycle 14 lengthens, zygotic genome activation is widespread, and the cell cycle acquires gap phases.
- Maternal gradients (for example **Bicoid** anterior, **Nanos** posterior, **Dorsal** ventral) pattern the syncytial embryo before cellularization.

#### *Caenorhabditis elegans*

- **Rotational holoblastic** cleavage that is asymmetric: the first division produces a larger anterior **AB** cell and a smaller posterior **P1** cell. Cell fates follow a largely invariant **lineage**.
- **PAR proteins** (partitioning-defective) establish polarity. After sperm entry, the sperm-derived centrosome triggers actomyosin cortical flow, which segregates anterior PAR-3, PAR-6, and PKC-3 from posterior PAR-1 and PAR-2.
- **P granules** (germline RNA-protein granules) are segregated to the P lineage through liquid-liquid phase separation and directed flows.
- AB divides transversely to the long axis, whereas P1 divides longitudinally, giving a characteristic arrangement. Later divisions form EMS, which gives rise to endoderm and mesoderm, and P2, whose Wnt signal specifies the EMS fate.

#### Mouse and Human (Mammals)

Mammalian cleavage is slow, asynchronous, and begins with the largest alteration in developmental programs.

| Feature | Description |
| --- | --- |
| **Cell cycle length** | About 12 to 24 hours per division (mouse about 12 to 14 h early; human about 16 to 24 h) |
| **Cleavage mode** | **Rotational holoblastic**: the first division is meridional; one blastomere then divides meridionally while the other divides equatorially |
| **Asynchrony** | Blastomeres divide at different times, so odd cell numbers (3, 5, 7 cells) are seen |
| **Genome activation** | **Minor ZGA** begins at the pronuclear stage; **major ZGA** occurs at the 2-cell stage in mouse and around the 4- to 8-cell stage in human |
| **Location** | Moves along the oviduct as the embryo cleaves; reaches the uterus around the morula or early blastocyst stage |
| **Zona pellucida** | Remains around the embryo until hatching at the blastocyst stage |

**Timeline (approximate; mouse unless noted):**

| Stage | Approximate Time After Fertilization |
| --- | --- |
| **Zygote (pronuclei)** | 0 to about 20 h |
| **2-cell** | About 1 day (human about day 1.5) |
| **4-cell** | About 2 days (human about day 2) |
| **8-cell** | About 2.5 days (human about day 3) |
| **Compaction (8- to 16-cell)** | About 2.5 to 3 days (human about day 3 to 4) |
| **Morula** | About 3 days (human about day 4) |
| **Early blastocyst** | About 3.5 days (human about day 5) |
| **Hatching and implantation** | About 4.5 days (mouse), about day 6 to 7 (human) |

##### Compaction and Polarization

At the 8-cell stage the loosely attached blastomeres undergo **compaction**: they flatten against one another, maximizing contact. This depends on **E-cadherin (CDH1)** adhesion and on actomyosin-driven changes in cortical tension (increased contractility at the cell–medium interface). Cells become **apicobasally polarized**: an apical domain (microvilli, **PAR3, PAR6, aPKC**) faces the outside, and a basolateral domain faces other cells. Tight junctions form in the outer cells later.

##### Formation of the Blastocyst: First Cell Fate Decision

At the 16- to 32-cell stage, divisions of polarized cells produce **outer** and **inner** cells.

| Lineage | Position | Marker | Fate |
| --- | --- | --- | --- |
| **Trophectoderm (TE)** | Outer cells | **CDX2**, **GATA3**, **TEAD4** | Placenta and extra-embryonic tissue |
| **Inner cell mass (ICM)** | Inner cells | **OCT4 (POU5F1)**, **SOX2**, **NANOG** | Embryo proper and some extra-embryonic tissue |

**Hippo signaling** converts cell position into fate. In inner (apolar) cells, the Hippo pathway is active, so **LATS1/2** phosphorylates **YAP/TAZ**, retaining it in the cytoplasm. In outer (polar) cells, apical polarity inhibits Hippo signaling, so YAP enters the nucleus and, with **TEAD4**, activates *CDX2*, driving trophectoderm identity.

- The TE pumps ions (through Na⁺/K⁺-ATPase) and water (via aquaporins) into the interior, forming the fluid-filled **blastocoel**. A **blastocyst** has a TE shell, a blastocoel, and an ICM at one pole.
- The ICM then divides into **epiblast** (pluripotent, future embryo) and **primitive endoderm (hypoblast)** around day 3.5 to 4.5 in mouse, mediated by **FGF4/FGFR/ERK** signaling and mutual repression between **NANOG** (epiblast) and **GATA6** (primitive endoderm) in a "salt-and-pepper" pattern that then sorts.
- In human embryos, some factors differ (for example TE initiation and the roles of FGF signaling), so mouse mechanisms do not translate directly.
- **Hatching** from the zona pellucida occurs through TE-secreted proteases and blastocoel expansion, allowing implantation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="900" height="260" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="900" height="260" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Mammalian Preimplantation Development (svg_diagram)</text>
<circle cx="70" cy="110" r="34" fill="#cfe2f3" stroke="#333333" stroke-width="2" />
<circle cx="62" cy="108" r="8" fill="#ffffff" stroke="#333333" />
<circle cx="80" cy="114" r="8" fill="#ffffff" stroke="#333333" />
<text x="70" y="170" text-anchor="middle" font-size="12" fill="#1a1a1a">Zygote</text>
<text x="70" y="186" text-anchor="middle" font-size="11" fill="#555555">pronuclei</text>
<circle cx="200" cy="96" r="22" fill="#cfe2f3" stroke="#333333" stroke-width="2" />
<circle cx="200" cy="140" r="22" fill="#cfe2f3" stroke="#333333" stroke-width="2" />
<text x="200" y="190" text-anchor="middle" font-size="12" fill="#1a1a1a">2-cell</text>
<circle cx="330" cy="86" r="17" fill="#cfe2f3" stroke="#333333" stroke-width="2" />
<circle cx="360" cy="108" r="17" fill="#cfe2f3" stroke="#333333" stroke-width="2" />
<circle cx="330" cy="130" r="17" fill="#cfe2f3" stroke="#333333" stroke-width="2" />
<circle cx="300" cy="108" r="17" fill="#cfe2f3" stroke="#333333" stroke-width="2" />
<text x="330" y="190" text-anchor="middle" font-size="12" fill="#1a1a1a">4-cell</text>
<circle cx="470" cy="110" r="38" fill="#fff2cc" stroke="#333333" stroke-width="2" />
<circle cx="470" cy="110" r="22" fill="#fce5cd" stroke="#333333" />
<text x="470" y="190" text-anchor="middle" font-size="12" fill="#1a1a1a">Morula</text>
<text x="470" y="206" text-anchor="middle" font-size="11" fill="#555555">compacted</text>
<circle cx="640" cy="110" r="50" fill="#ffffff" stroke="#2b6cb0" stroke-width="6" />
<ellipse cx="620" cy="90" rx="22" ry="16" fill="#f4cccc" stroke="#333333" />
<text x="640" y="190" text-anchor="middle" font-size="12" fill="#1a1a1a">Blastocyst</text>
<text x="640" y="206" text-anchor="middle" font-size="11" fill="#555555">TE shell, blastocoel, ICM</text>
<line x1="700" y1="60" x2="760" y2="40" stroke="#333333" stroke-width="1" />
<text x="765" y="44" font-size="11" fill="#1a1a1a">Trophectoderm (CDX2+)</text>
<line x1="640" y1="90" x2="760" y2="74" stroke="#333333" stroke-width="1" />
<text x="765" y="78" font-size="11" fill="#1a1a1a">Inner cell mass (OCT4+, NANOG+)</text>
<line x1="660" y1="125" x2="760" y2="120" stroke="#333333" stroke-width="1" />
<text x="765" y="124" font-size="11" fill="#1a1a1a">Blastocoel</text>
<line x1="108" y1="110" x2="170" y2="110" stroke="#333333" stroke-width="2" />
<line x1="230" y1="110" x2="290" y2="110" stroke="#333333" stroke-width="2" />
<line x1="380" y1="110" x2="428" y2="110" stroke="#333333" stroke-width="2" />
<line x1="512" y1="110" x2="586" y2="110" stroke="#333333" stroke-width="2" />
<text x="450" y="245" text-anchor="middle" font-size="12" fill="#555555">Cell number rises while overall embryo size stays roughly constant until blastocoel expansion</text>
</svg>

### Quantitative Aspects of Cleavage

#### Cell Number

If all blastomeres divide synchronously, the number of cells after $n$ divisions is:

$$N = 2^n$$

**Example (hypothetical, idealized synchronous divisions)**

Starting from a single zygote, find the cell number after 10 divisions, and the volume of each cell if the embryo volume is constant at $V=1.0\ \text{mm}^3$ (approximating a sea urchin or frog scale for illustration).

$$N = 2^{10} = 1024$$



$$V_{cell} = \frac{1.0}{1024}\approx 9.8\times10^{-4}\ \text{mm}^3$$

Treating cells as spheres, the radius decreases as the cube root of the volume ratio:

$$\frac{r_{n}}{r_{0}} = 2^{-n/3}$$

For $n=10$: $2^{-10/3}\approx 0.099$, so the cell radius is about one tenth of the zygote radius.

```python
import math

n = 10
N = 2 ** n
V_total = 1.0  # mm^3
V_cell = V_total / N
r_ratio = 2 ** (-n / 3)

print(f"Cells after {n} divisions: {N}")
print(f"Volume per cell: {V_cell:.2e} mm^3")
print(f"Radius ratio r_n / r_0: {r_ratio:.3f}")
```

**Output**



```
Cells after 10 divisions: 1024
Volume per cell: 9.77e-04 mm^3
Radius ratio r_n / r_0: 0.099
```

Real cleavage is not perfectly synchronous or equal, so actual counts differ (for example unequal divisions, asynchrony in mammals, and non-cleaved yolk in meroblastic embryos).

#### Cleavage Cycle Timing and the MBT

Early cycles are short because S phase is brief and there are no gaps. At the MBT the cycle lengthens, which can be explained by two models:

| Model | Idea |
| --- | --- |
| **Nucleocytoplasmic ratio titration** | A maternal inhibitor of cell cycle progression or replication (for example a replication factor) is titrated by the increasing DNA, extending S phase and activating **Chk1** |
| **Time-dependent / transcriptional clock** | Transcriptional activation or a developmental timer, independent of the ratio, triggers the transition |

In *Xenopus*, experimentally reducing the DNA amount (by removing nuclei) delays MBT, and adding DNA advances it. In *Drosophila*, *Chk1* activation by replication stress lengthens S phase, which then contributes to the slowing of cycles.

**Example (hypothetical values for illustration)**

A frog embryo cleaves at a constant cycle time of 30 minutes. Estimate the time to reach the MBT at cycle 12 (4096 cells), ignoring the longer first cycle.

$$t \approx 12 \times 30\ \text{min} = 360\ \text{min} = 6\ \text{h}$$

### Maternal-to-Zygotic Transition

The **maternal-to-zygotic transition (MZT)** is the switch from control by maternal mRNAs and proteins to control by the zygotic genome.

| Component | Process |
| --- | --- |
| **Maternal mRNA clearance** | Degradation by maternal pathways (for example **Smaug** in *Drosophila*, **miR-430** in zebrafish, **MZT**-related deadenylation and m⁶A-mediated decay) and later by zygotic pathways |
| **Zygotic genome activation** | Pioneer factors open chromatin and activate transcription (zebrafish **Nanog, Pou5f3, Sox19b**; *Drosophila* **Zelda**; mammalian **DUX/Dux4**, **OBOX**, **NR5A2** and others) |
| **Chromatin remodeling** | Histone modifications (for example **H3K4me3**, **H3K27ac**), nucleosome positioning, **DNA methylation** reprogramming |
| **Cell cycle remodeling** | Lengthening of the cell cycle, appearance of gap phases and checkpoints |
| **Cell morphology changes** | Acquisition of motility and adhesion changes |

Maternal-effect genes encode products required in the egg for early development. Mutations produce **maternal-effect phenotypes**, in which the genotype of the mother (not the embryo) determines the phenotype. Examples include *bicoid* and *nanos* in *Drosophila*, and *Mater* (*Nlrp5*) and *Zar1* in mouse, where females are sterile because early embryos arrest.

### Axis Specification and Cytoplasmic Determinants

Cleavage partitions localized maternal factors among blastomeres, setting initial differences in cell fate.

| Organism | Determinant or Mechanism |
| --- | --- |
| ***Drosophila*** | *bicoid* mRNA (anterior), *nanos* (posterior), *oskar* (pole plasm), *torso* receptor signaling at the poles, *Toll/Dorsal* gradient (dorsoventral) |
| ***Xenopus*** | **Cortical rotation** and dorsal determinants (Wnt pathway, β-catenin stabilization on the dorsal side); **VegT** and **Vg1** at the vegetal pole for endoderm and mesoderm; **Germ plasm** (Xdazl, Xpat) for germline |
| **Zebrafish** | Maternal Wnt/β-catenin signals in the dorsal blastomeres; **Bucky ball** for Balbiani body and germ plasm |
| ***C. elegans*** | PAR protein polarity, **PIE-1**, **MEX-5/6** gradients, P granules |
| **Ascidian** | **Postplasmic/PEM RNAs**, **macho-1** (muscle determinant) |
| **Mouse** | No clear maternally determined axis at the zygote stage; polarity arises later, with influences of sperm entry position and embryo geometry debated [Inference; ongoing research] |

#### Regulative versus Mosaic Development

| Feature | Regulative | Mosaic |
| --- | --- | --- |
| **Response to blastomere removal** | Remaining cells compensate (for example mammals, sea urchin early stages, vertebrates) | Missing parts are not replaced (for example ascidians, *C. elegans*) |
| **Basis** | Fate depends on cell interactions and position | Fate depends on inherited cytoplasmic determinants |
| **Experimental evidence** | Driesch's sea urchin blastomere separation; mammalian twinning and chimeras | Chabry's ascidian experiments; *C. elegans* lineage ablations |

Most embryos have a mix of both modes. Mammalian blastomeres can be combined to form **chimeras** and separated to produce twins, which indicates early regulative capacity.

### Twinning in Mammals

| Type | Cause | Features |
| --- | --- | --- |
| **Dizygotic (fraternal)** | Two oocytes fertilized by two sperm | Genetically as different as siblings |
| **Monozygotic (identical)** | One embryo splits | Genetically near identical; chorionicity and amnionicity depend on the stage of splitting |

Approximate timing of splitting in humans determines the placental arrangement, in a widely used rule of thumb: splitting before about day 3 usually gives **dichorionic diamniotic** twins; days 4 to 8 usually **monochorionic diamniotic**; days 8 to 13 **monochorionic monoamniotic**; and later splitting risks **conjoined** twins. These are general guidelines and not exact thresholds.

### Clinical and Applied Relevance

| Topic | Description |
| --- | --- |
| **In vitro fertilization (IVF)** | Oocytes are fertilized outside the body, and embryos are cultured to the cleavage or blastocyst stage before transfer |
| **ICSI** | Single sperm injected into the oocyte, used for male factor infertility |
| **Embryo grading** | Assessment of cell number, symmetry, fragmentation at the cleavage stage, and blastocyst expansion, ICM, and TE quality |
| **Preimplantation genetic testing (PGT)** | Biopsy of a few trophectoderm cells to test for aneuploidy (PGT-A) or monogenic disease (PGT-M) |
| **Aneuploidy and mosaicism** | Errors in meiosis and early mitoses are common in human embryos and are associated with implantation failure and miscarriage; mosaic embryos present difficult clinical interpretation |
| **Fertilization failure** | Causes include sperm defects, PLCζ deficiency, oocyte activation deficiency (sometimes treated with assisted oocyte activation using Ca²⁺ ionophores) |
| **Contraception** | Targeting capacitation, acrosome reaction, or sperm-zona binding are research areas |
| **Cloning (SCNT)** | A donor nucleus is transferred into an enucleated oocyte and then artificially activated to mimic fertilization |
| **Embryo research limits** | Many jurisdictions regulate human embryo research, with limits on culture duration (for example the 14-day rule in several countries; verify current law) |

### Experimental Methods

| Method | Use |
| --- | --- |
| **Live imaging (confocal, light-sheet)** | Track nuclear divisions, Ca²⁺ waves, and cell lineages in living embryos |
| **Ca²⁺ indicators (Fura-2, Fluo-4, GCaMP)** | Visualize Ca²⁺ dynamics during activation |
| **Microinjection of mRNA, morpholinos, CRISPR reagents** | Gain or loss of function in early embryos |
| **Maternal-zygotic mutants and germline clones** | Separate maternal from zygotic gene functions |
| **Blastomere isolation, transplantation, and ablation** | Test cell autonomy and potency |
| **Lineage tracing (dyes, fluorescent proteins, Cre-lox, photoconversion)** | Follow cell descendants |
| **Single-cell RNA-seq and ATAC-seq** | Profile transcriptional and chromatin states during ZGA and lineage specification |
| **In vitro fertilization of model organisms** | Control timing of fertilization for synchronous cohorts |
| **Embryo culture and stem-cell derived embryo models (blastoids)** | Study preimplantation events and implantation in vitro |

### Practical Workflow Example: Imaging Ca²⁺ Dynamics at Fertilization and Early Cleavage in Sea Urchin Eggs

**Example**

1. **Obtain gametes:** induce spawning of adult sea urchins by intracoelomic injection of 0.5 M KCl; collect eggs in filtered seawater and sperm "dry" (undiluted) on ice.
2. **Prepare eggs:** wash eggs in filtered seawater, and remove the jelly coat by briefly passing through fine mesh or brief acid wash if desired (this also affects sperm interaction and should be controlled).
3. **Load indicator:** microinject or incubate eggs with a Ca²⁺-sensitive dye (for example Fluo-4 dextran) and a nuclear marker (for example Hoechst, at low dose to limit toxicity).
4. **Mount:** place eggs on a protamine sulfate–coated coverslip dish in filtered seawater at constant temperature (about 15 to 18 °C, depending on species).
5. **Start imaging:** begin time-lapse confocal imaging at 1 to 2 s intervals.
6. **Add sperm:** dilute sperm (about 1:1000 or more in seawater) and add to the dish while imaging.
7. **Record events:** note the Ca²⁺ wave initiation point, wave speed, elevation of the fertilization envelope, pronuclear migration, and first cleavage timing.
8. **Quantify:** plot fluorescence relative to baseline over time, and calculate wave velocity from the position of the wavefront.
9. **Controls:** test with a Ca²⁺ chelator (for example BAPTA) to confirm Ca²⁺ dependence, and with an IP₃R inhibitor (for example heparin injection) to test dependence on IP₃ signaling.
10. **Follow cleavage:** continue imaging at lower frequency to record the first through fourth cleavages, including the unequal fourth division that produces micromeres.

The wave speed is calculated by:

$$v=\frac{\Delta x}{\Delta t}$$

**Example (hypothetical values for illustration)**

A wavefront moves 120 µm across the egg in 6 seconds:

$$v = \frac{120\ \mu\text{m}}{6\ \text{s}} = 20\ \mu\text{m/s}$$

### Common Pitfalls and Troubleshooting

| Problem | Likely Cause | Mitigation |
| --- | --- | --- |
| Low fertilization rate | Poor gamete quality, over-diluted or aged sperm, wrong ionic conditions | Use fresh gametes, optimize sperm concentration, confirm medium composition |
| Polyspermy (multiple sperm entry) | Excess sperm concentration, immature or damaged eggs | Dilute sperm further, use healthy eggs, check for fertilization envelope elevation |
| Failed egg activation (ICSI or parthenogenesis) | Lack of sperm factor or Ca²⁺ signaling | Assisted activation with Ca²⁺ ionophore or strontium (mouse) |
| Abnormal or arrested cleavage | Culture stress, temperature fluctuation, toxic reagents, maternal-effect defects | Maintain stable temperature and osmolarity, test medium on control batches |
| Asynchronous cleavage in embryos expected to be synchronous | Mixed-age fertilization, uneven temperature | Fertilize synchronously, use temperature control |
| Embryo damage during microinjection | Needle too large, excessive volume | Use fine needles, inject small volumes (typically below about 1 to 5% of egg volume), include recovery steps |
| Phototoxicity during live imaging | High laser power or frequent exposure | Reduce intensity, use light-sheet or spinning disk systems, longer intervals |
| Misidentification of cleavage stage | Not counting asynchrony or fragmentation (mammals) | Use nuclear markers and 3D imaging |
| Mammalian embryos failing to reach blastocyst in vitro | Suboptimal culture medium, oxygen tension, or oocyte quality | Use low-oxygen (about 5%) culture, optimized sequential media, and quality-controlled gametes |
| Interpretation of mouse results applied to humans | Species differences in ZGA timing, cell-fate regulators | Verify findings with human-relevant data and note species differences |

### Summary

**Key Points**

- Fertilization combines sperm and egg genomes, activates the egg, and triggers developmental events. Its major steps are sperm guidance, acrosome reaction, binding and fusion, egg activation, polyspermy blocks, and pronuclear development.
- A rise in egg cytosolic Ca²⁺, triggered by PLCζ and IP₃ signaling in mammals, is the central signal of egg activation. It leads to cortical granule exocytosis, release from metaphase II arrest, and metabolic activation.
- Blocks to polyspermy include fast electrical changes in some species, and a slow block through cortical granule release and, in mammals, cleavage of ZP2.
- Cleavage consists of rapid mitotic divisions with little growth that subdivide the egg into blastomeres. Yolk amount and distribution determine whether cleavage is holoblastic or meroblastic and its geometry (radial, spiral, rotational, discoidal, superficial).
- Early cell cycles are driven by maternal factors. The mid-blastula transition and zygotic genome activation mark the shift to embryonic control, with details varying by species.
- Cytoplasmic determinants and polarity cues (cortical rotation, PAR proteins, maternal gradients) are partitioned during cleavage and help establish axes and germ layers, with regulative and mosaic modes of development lying along a spectrum.
- Mammalian cleavage is slow and asynchronous, followed by compaction, polarization, and the first fate decision (trophectoderm versus inner cell mass), controlled by position-dependent Hippo signaling, then formation of the blastocyst.
- Fertilization and cleavage are central to assisted reproduction, embryo selection, cloning, and developmental research.

**Conclusion**

Fertilization and cleavage convert two highly specialized gametes into a developing multicellular embryo. Fertilization ensures the right genetic complement and awakens the egg through a conserved Ca²⁺-dependent signaling cascade, while cleavage rapidly subdivides the egg and distributes maternal information to build the blastula. Differences in yolk content, timing, and genome activation produce the diverse cleavage patterns seen across species, but the underlying logic is shared: maternal programs initiate development, and the embryonic genome gradually assumes control. Understanding these steps provides the foundation for studying gastrulation, axis formation, and cell fate specification.

**Related Topics**

- Oogenesis and spermatogenesis, including meiotic arrest and maturation
- Calcium signaling and IP₃ receptor biology
- Egg coat structure and sperm–egg recognition molecules
- Maternal-to-zygotic transition and zygotic genome activation
- Cell cycle control: MPF, APC/C, and checkpoints in early embryos
- Epigenetic reprogramming and genomic imprinting in early embryos
- Axis specification and maternal determinants in *Drosophila*, *Xenopus*, and zebrafish
- Mammalian preimplantation development, Hippo signaling, and lineage specification
- Gastrulation and germ layer formation
- Assisted reproductive technologies and preimplantation genetic testing
- Stem cell–derived embryo models (blastoids, gastruloids)
- Regulative versus mosaic development and cell fate plasticity