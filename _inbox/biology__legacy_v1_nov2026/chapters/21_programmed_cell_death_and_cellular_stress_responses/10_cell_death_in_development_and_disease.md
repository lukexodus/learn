## Cell Death in Development and Disease


### Definition and Scope

**Regulated cell death (RCD)** is cell death driven by dedicated molecular machinery that can be modulated genetically or pharmacologically. **Accidental cell death (ACD)** is the uncontrolled collapse of a cell exposed to overwhelming physical, chemical, or mechanical injury. **Programmed cell death (PCD)** usually means RCD that occurs as a built-in part of development or physiology, in the absence of exogenous insult.

The same machinery serves both settings. Apoptosis sculpts a mouse paw during embryogenesis, and the same pathway, when disabled or hyperactivated, contributes to cancer, autoimmunity, and neurodegeneration. A useful organizing principle is that tissue size and composition reflect a balance among proliferation, differentiation, and death, and that disease often reflects a shift in that balance or a change in the mode or clearance of death.

| Modality | Defining features | Core effectors | Typical roles |
| --- | --- | --- | --- |
| Intrinsic apoptosis | Mitochondrial outer membrane permeabilization (MOMP), caspase cascade, cell shrinkage, membrane blebbing, DNA fragmentation, phosphatidylserine (PS) exposure | BCL-2 family, APAF1, caspase-9, caspase-3/7 | Development, immune selection, DNA damage response, chemotherapy |
| Extrinsic apoptosis | Death receptor ligation activates caspase-8 | FAS, TNFR1, TRAIL-R1/2, FADD, caspase-8 | Lymphocyte homeostasis, cytotoxic killing, inflammation |
| Necroptosis | Lytic, caspase-independent, inflammatory | RIPK1, RIPK3, MLKL, ZBP1 | Antiviral defense, inflammatory disease, ischemic injury |
| Pyroptosis | Lytic, gasdermin pores, IL-1β/IL-18 release | Inflammasomes, caspase-1/4/5/11, gasdermins D and E | Host defense, autoinflammation, sepsis |
| Ferroptosis | Iron-dependent phospholipid peroxidation | GPX4, FSP1, ACSL4, SLC7A11 | Ischemic organ injury, cancer vulnerability, neurodegeneration |
| Parthanatos | PARP1 hyperactivation, NAD⁺ depletion, nuclear AIF translocation | PARP1, AIF, MIF | Excitotoxic and ischemic neuronal injury |
| NETosis | Neutrophil chromatin extrusion with granule proteins | PAD4, neutrophil elastase | Infection, thrombosis, autoimmunity |
| Cuproptosis | Copper-induced aggregation of lipoylated TCA enzymes | FDX1, DLAT | Copper overload states [Inference: disease relevance still being defined] |
| Autophagy-dependent death | Death requiring autophagy genes | ATG proteins | Drosophila salivary gland and midgut removal; limited mammalian evidence |
| Lysosome-dependent death | Lysosomal membrane permeabilization, cathepsin release | Cathepsins | Mammary gland involution |
| Anoikis | Death after loss of matrix attachment | BIM, integrin signaling | Epithelial homeostasis, metastasis barrier |
| Entosis | Cell-in-cell internalization followed by lysosomal killing | Rho–ROCK, autophagy machinery | Observed in tumors |
| Mitotic catastrophe | Death or senescence after failed mitosis | Cell cycle and p53 machinery | Tumor suppression |

**PANoptosis** is a proposed integrated inflammatory death program in which apoptotic, pyroptotic, and necroptotic components assemble on shared platforms (the PANoptosome, with ZBP1, AIM2, pyrin, RIPK3, caspase-8, and ASC). Whether it is a distinct modality or coordinated crosstalk among existing pathways remains debated [Inference].

### Core Machinery Refresher

#### Apoptosis

**Caspases** are cysteine proteases that cleave after aspartate residues. Initiator caspases (2, 8, 9, 10) activate executioner caspases (3, 6, 7). Executioner caspases cleave hundreds of substrates, including ICAD, which frees the nuclease CAD (DFF40) and produces oligonucleosomal DNA fragments of about 180 bp multiples.

**Intrinsic pathway.** The BCL-2 family controls MOMP:

| Class | Members | Function |
| --- | --- | --- |
| Anti-apoptotic | BCL-2, BCL-xL, BCL-W, MCL-1, BFL-1/A1 | Sequester activators and effectors |
| Pore-forming effectors | BAX, BAK (and BOK) | Oligomerize in the outer mitochondrial membrane |
| BH3-only activators | BIM, BID (tBID), PUMA | Directly or indirectly activate BAX/BAK |
| BH3-only sensitizers | BAD, NOXA, BMF, HRK | Neutralize anti-apoptotic proteins |

After MOMP, cytochrome c binds APAF1 with dATP to form the apoptosome, which activates caspase-9. SMAC/DIABLO is released and antagonizes inhibitor of apoptosis proteins (IAPs, notably XIAP). MOMP is a point of commitment in most contexts, though cells can sometimes recover from limited MOMP.

**Extrinsic pathway.** Ligands such as FASL, TNF, and TRAIL engage FAS (CD95), TNFR1, and TRAIL-R1/2. Receptor engagement recruits FADD and procaspase-8 (or -10) into the death-inducing signaling complex (DISC). Cellular FLIP (cFLIP) regulates caspase-8 activity. In **type I cells**, DISC signaling is strong enough to activate executioner caspases directly. In **type II cells**, caspase-8 cleaves BID to tBID, which engages the mitochondrial pathway, and XIAP restrains the response.

#### Necroptosis

When caspase-8 activity is blocked or absent, RIPK1 and RIPK3 interact through RHIM domains and form the **necrosome**. RIPK3 phosphorylates the pseudokinase **MLKL**, which oligomerizes and permeabilizes the plasma membrane. ZBP1, which senses Z-form nucleic acids, can also nucleate RIPK3 activation. The caspase-8–cFLIP_L heterodimer cleaves RIPK1, RIPK3, and CYLD and so suppresses necroptosis.

#### Pyroptosis

**Inflammasomes** (NLRP1, NLRP3, NLRC4, AIM2, pyrin) activate caspase-1, which cleaves pro-IL-1β, pro-IL-18, and **gasdermin D (GSDMD)**. The GSDMD N-terminal fragment forms pores of roughly 10–20 nm inner diameter in the plasma membrane. Human caspase-4/5 and mouse caspase-11 detect cytosolic LPS and cleave GSDMD directly. Caspase-3 can cleave gasdermin E (GSDME), and granzymes can cleave gasdermins in target cells. The membrane protein NINJ1 mediates the final plasma membrane rupture that releases large intracellular contents.

#### Ferroptosis

Ferroptosis results from iron-dependent peroxidation of polyunsaturated fatty acid–containing phospholipids (synthesis promoted by ACSL4 and LPCAT3). The selenoenzyme **GPX4**, using glutathione (GSH), reduces lipid hydroperoxides. Cystine import through system xc⁻ (SLC7A11) sustains GSH. Parallel defenses include FSP1 with coenzyme Q10, GCH1 with tetrahydrobiopterin, and mitochondrial DHODH. Ferroptosis requires neither caspases nor MLKL.

(svg_diagram) Comparison of four major regulated cell death modalities:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Regulated Cell Death Modalities (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" stroke="#999999" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Regulated Cell Death Modalities (svg_diagram)</text>
<rect x="20" y="44" width="170" height="250" rx="8" fill="#eaf2ff" stroke="#4a78b5" />
<text x="105" y="68" text-anchor="middle" font-size="14" font-weight="bold" fill="#1d3f6e">Apoptosis</text>
<text x="105" y="100" text-anchor="middle" font-size="11" fill="#111111">Intrinsic: BAX/BAK, MOMP</text>
<text x="105" y="132" text-anchor="middle" font-size="11" fill="#111111">Extrinsic: death receptors</text>
<text x="105" y="164" text-anchor="middle" font-size="11" fill="#111111">Executioners: caspase-3/7</text>
<text x="105" y="196" text-anchor="middle" font-size="11" fill="#111111">PS exposure, blebbing</text>
<text x="105" y="228" text-anchor="middle" font-size="11" fill="#111111">Membrane intact until late</text>
<text x="105" y="260" text-anchor="middle" font-size="11" fill="#111111">Usually non-inflammatory</text>
<rect x="210" y="44" width="170" height="250" rx="8" fill="#fdeaea" stroke="#b54a4a" />
<text x="295" y="68" text-anchor="middle" font-size="14" font-weight="bold" fill="#6e1d1d">Necroptosis</text>
<text x="295" y="100" text-anchor="middle" font-size="11" fill="#111111">Triggers: TNFR1, TLRs, ZBP1</text>
<text x="295" y="132" text-anchor="middle" font-size="11" fill="#111111">Caspase-8 activity blocked</text>
<text x="295" y="164" text-anchor="middle" font-size="11" fill="#111111">RIPK1/RIPK3 necrosome</text>
<text x="295" y="196" text-anchor="middle" font-size="11" fill="#111111">Executioner: MLKL</text>
<text x="295" y="228" text-anchor="middle" font-size="11" fill="#111111">Lytic membrane rupture</text>
<text x="295" y="260" text-anchor="middle" font-size="11" fill="#111111">Inflammatory (DAMPs)</text>
<rect x="400" y="44" width="170" height="250" rx="8" fill="#fff1e6" stroke="#c0713a" />
<text x="485" y="68" text-anchor="middle" font-size="14" font-weight="bold" fill="#7a3d10">Pyroptosis</text>
<text x="485" y="100" text-anchor="middle" font-size="11" fill="#111111">Inflammasome sensors</text>
<text x="485" y="132" text-anchor="middle" font-size="11" fill="#111111">Caspase-1, -4, -5, -11</text>
<text x="485" y="164" text-anchor="middle" font-size="11" fill="#111111">Executioner: gasdermin D/E</text>
<text x="485" y="196" text-anchor="middle" font-size="11" fill="#111111">Pores; IL-1β, IL-18 release</text>
<text x="485" y="228" text-anchor="middle" font-size="11" fill="#111111">NINJ1-assisted rupture</text>
<text x="485" y="260" text-anchor="middle" font-size="11" fill="#111111">Strongly inflammatory</text>
<rect x="590" y="44" width="170" height="250" rx="8" fill="#eaf8ee" stroke="#4f9a63" />
<text x="675" y="68" text-anchor="middle" font-size="14" font-weight="bold" fill="#1f5a30">Ferroptosis</text>
<text x="675" y="100" text-anchor="middle" font-size="11" fill="#111111">Iron-driven lipid peroxides</text>
<text x="675" y="132" text-anchor="middle" font-size="11" fill="#111111">Defenses: GPX4, FSP1, GSH</text>
<text x="675" y="164" text-anchor="middle" font-size="11" fill="#111111">PUFA-phospholipids, ACSL4</text>
<text x="675" y="196" text-anchor="middle" font-size="11" fill="#111111">No caspase or MLKL needed</text>
<text x="675" y="228" text-anchor="middle" font-size="11" fill="#111111">Membrane damage, rupture</text>
<text x="675" y="260" text-anchor="middle" font-size="11" fill="#111111">Inflammatory (DAMPs)</text>
<rect x="20" y="306" width="740" height="56" rx="8" fill="#f0f0f0" stroke="#777777" />
<text x="390" y="330" text-anchor="middle" font-size="12" fill="#111111">Shared principles: genetically encoded effectors · crosstalk among pathways (PANoptosis) · outcome shaped by clearance</text>
<text x="390" y="350" text-anchor="middle" font-size="12" fill="#111111">Development relies mainly on apoptosis · Disease engages all four, often in combination</text>

<text x="390" y="386" text-anchor="middle" font-size="11" fill="`#333333`">The mode of death determines the immunological consequence for surrounding tissue</text>

</svg>

#### The TNFR1 Fate Decision

TNF signaling shows how one receptor can produce survival, apoptosis, or necroptosis depending on regulatory checkpoints. This decision is central to inflammatory disease, development, and cancer.

```mermaid
flowchart TD
    A["TNF binds TNFR1"] --> B["Complex I: TRADD, RIPK1, TRAF2, cIAP1/2, LUBAC"]
    B --> C{"RIPK1 ubiquitination and checkpoint kinases (TAK1, IKK, TBK1)"}
    C -- "Intact" --> D["NF-kB and MAPK signaling: survival and inflammation"]
    C -- "Compromised: cIAP loss, TAK1 loss, LUBAC defect" --> E["Cytosolic Complex II: FADD, caspase-8, RIPK1"]
    E -- "Caspase-8 active, low cFLIP" --> F["Caspase-3/7 activation: RIPK1-dependent apoptosis"]
    E -- "Caspase-8 inhibited or absent" --> G["RIPK3 recruited: necrosome"]
    G --> H["MLKL phosphorylation and oligomerization: necroptosis"]
    E -- "Caspase-8 with cFLIP-L heterodimer" --> I["Cleavage of RIPK1, RIPK3, CYLD: necroptosis restrained"]
```

### Cell Death in Development

#### Functions of Developmental Cell Death

| Function | Example | Notes |
| --- | --- | --- |
| Sculpting | Interdigital tissue removal in the limb bud | BMP signaling promotes death; FGF signaling from the apical ectodermal ridge opposes it; macrophages clear corpses |
| Deleting structures | Müllerian duct regression in male embryos; Wolffian duct regression in females | Anti-Müllerian hormone (AMH) signals through AMHR2 in males; lack of androgen support causes Wolffian regression |
| Metamorphosis | Tadpole tail regression; insect larval tissue removal | Thyroid hormone and ecdysone, respectively, are the triggers |
| Matching cell numbers | Neuron–target matching in the nervous system | Neurotrophic hypothesis: neurons compete for limited target-derived trophic factors |
| Selection | Thymocyte negative selection and death by neglect | Commonly cited: more than 90% of thymocytes die during selection |
| Error removal | Elimination of cells with DNA damage, aneuploidy, or mis-specified fate | p53-dependent apoptosis, cell competition |
| Germ cell regulation | Oocyte attrition and spermatogenic waves | Human oocyte number peaks at roughly 6–7 million during fetal life and falls to about 1–2 million at birth (approximate) |
| Cavity formation | Proamniotic cavity, lumen formation | Death of central cells with survival of outer cells |
| Cyclic regression | Hair follicle catagen; mammary gland involution | Mammary involution involves lysosome-dependent death plus epithelial shedding |

#### Model Organisms

**Caenorhabditis elegans.** The hermaphrodite generates 1,090 somatic cells during development, and exactly 131 undergo PCD, leaving 959 in the adult. The genetic pathway, whose discovery was recognized by the 2002 Nobel Prize, runs as:

$$\text{EGL-1} \dashv \text{CED-9} \dashv \text{CED-4} \rightarrow \text{CED-3}$$

EGL-1 is a BH3-only protein, CED-9 is a BCL-2 homolog, CED-4 is an APAF1 homolog, and CED-3 is the executioner caspase. Loss of *ced-3* or *ced-4* leaves the 131 cells alive. Engulfment genes (*ced-1*, *ced-6*, *ced-7*, *ced-2*, *ced-5*, *ced-10*, *ced-12*) act in the neighboring cells that clear corpses.

**Drosophila melanogaster.** The proteins Reaper, Hid, and Grim bind and antagonize DIAP1, freeing the initiator caspase Dronc (an APAF1-dependent caspase-9-like enzyme, activated with the APAF1 homolog Dark) and executioner caspases (Drice, Dcp-1). Deletion of the genomic region containing *reaper*, *hid*, and *grim* (the H99 deficiency) eliminates most developmental apoptosis and is embryonic lethal. Salivary glands and midgut are removed in metamorphosis by a process that requires both caspases and autophagy genes.

**Mouse.** Phenotypes of knockout mice show which pathways are essential in development. Details depend on genetic background and may reflect compensation.

| Gene(s) | Phenotype | Interpretation |
| --- | --- | --- |
| *Bim* (*Bcl2l11*) | Lymphoid hyperplasia, autoimmunity | Critical for negative selection and lymphocyte contraction |
| *Bax* | Excess neurons; male infertility; lymphoid abnormalities | Key effector for neuronal trophic death and germ cell turnover |
| *Bax* and *Bak* double knockout | Most die perinatally; survivors show persistent interdigital webbing and excess neurons and lymphocytes | Functionally redundant effectors that are essential for much of developmental apoptosis |
| *Mcl1* | Peri-implantation lethality | Essential survival factor in early embryogenesis |
| *Bcl2l1* (BCL-xL) | Embryonic lethal around E13.5 with death of neurons and immature hematopoietic cells | Required for survival of specific lineages |
| *Bcl2* | Postnatal polycystic kidneys, hair hypopigmentation, lymphocyte loss | Lineage-specific survival roles |
| *Apaf1*, *Casp9* | Perinatal lethality, brain overgrowth or exencephaly, interdigital webbing (background dependent) | Intrinsic pathway required for neural and limb apoptosis |
| *Casp3* | Strain-dependent; on some backgrounds perinatal lethality with brain hyperplasia | Executioner role in brain development |
| *Casp8*, *Fadd* | Embryonic lethal at about E10.5–11.5 | Rescued by deleting *Ripk3* (or *Mlkl*): the lethality is caused by unrestrained necroptosis |
| *Ripk1* | Perinatal lethality with widespread cell death | Rescue requires combined loss of caspase-8 and RIPK3 (or MLKL) |
| *Fas* (*lpr*), *Faslg* (*gld*) | Lymphoproliferation and autoimmunity | Extrinsic pathway is required for peripheral lymphocyte deletion |
| *Gpx4* | Embryonic lethal around E7.5 | Ferroptosis suppression is essential in early embryos |
| *Mlkl*, *Gsdmd*, *Casp1* | Viable, no overt developmental defects in laboratory conditions | These effectors are dispensable for normal development |

The *Casp8* and *Fadd* results show that a death pathway can be essential for development because it prevents a different death pathway.

**Plants.** Developmental PCD occurs in xylem tracheary elements, the root cap, tapetum, and aerenchyma, and pathogens trigger the hypersensitive response. Plants lack BCL-2-family proteins and canonical caspases. Metacaspases and vacuolar processing enzymes (VPEs) participate in some programs.

#### Specific Developmental Contexts

**Limb interdigital death.** BMP signaling in interdigital mesenchyme promotes death while FGF signaling from the apical ectodermal ridge restrains it. Intrinsic apoptosis predominates, with macrophage clearance, but caspase-independent and lysosomal contributions are reported. Failure produces syndactyly (webbing).

**Nervous system.** In many neuronal populations, a large fraction (often cited as 20–80%) of postmitotic neurons die during development. Survival depends on trophic factors (NGF, BDNF, NT-3, and others) that act through Trk receptors. Trophic factor withdrawal in sympathetic neurons triggers a JNK–c-Jun program that upregulates BIM and HRK, followed by BAX activation, apoptosome formation, and caspases. The neurotrophin receptor p75NTR can promote death in some contexts. Local caspase activity in axons and dendrites can prune processes without killing the cell. Axon degeneration also proceeds through a separate pathway centered on the NADase SARM1, which is activated when NMNAT2 is depleted.

**Immune system.** Thymocytes that fail positive selection die by neglect. Those with high-affinity autoreactive receptors undergo BIM-dependent negative selection. After infection, most effector T cells die in a contraction phase that depends on BIM. Repeated stimulation can trigger activation-induced cell death through FAS–FASL. Neutrophil lifespan is short (hours to a few days; estimates vary and are debated) and depends on MCL-1.

**Gonad.** Germ cell apoptosis shapes both ovary and testis. BAX is required for normal spermatogenesis in mice. Oocyte loss across fetal and postnatal life sets the size of the ovarian reserve.

**Mammary involution.** After weaning, involution proceeds in two phases: an initial reversible phase involving LIF–STAT3 signaling and lysosomal permeabilization, then an irreversible phase with extensive epithelial death and remodeling.

#### Cell Competition

In **cell competition**, cells that are viable alone are eliminated when neighbors are fitter. Examples include *Minute* ribosomal mutants losing to wild-type cells in Drosophila and cells with lower Myc levels losing to higher-Myc neighbors. Fitness comparison involves Flower-code proteins and other signals. Competition removes suboptimal cells during development, and tumor cells can exploit it by acting as "supercompetitors" that induce death in neighboring normal cells.

#### Non-Lethal Roles of Caspases and Death Machinery

Caspase activity is not always fatal. Sublethal activation contributes to differentiation (for example muscle, erythroid, keratinocyte, and sperm maturation), synaptic plasticity, and axon pruning. In Drosophila, dying cells can release mitogens (such as Wingless and Dpp) that drive **compensatory proliferation**, and "undead" cells (caspase-active but kept alive by caspase inhibition) can drive overgrowth. In mammals, prostaglandin E2 signaling from dying cells can promote regeneration ("phoenix rising") [Inference: breadth of this mechanism across tissues is still being defined]. **Anastasis** is the reported recovery of cells after caspase activation; its frequency in vivo is debated.

### Clearance of Dying Cells (Efferocytosis)

**Efferocytosis** is the phagocytic clearance of dying cells. It is typically fast: in healthy tissue, apoptotic cells are rarely seen because they are engulfed within hours, which is why morphological apoptosis is hard to detect in situ.

| Stage | Signals and receptors | Notes |
| --- | --- | --- |
| Find-me | ATP/UTP (released through pannexin-1 channels opened by caspase cleavage), CX3CL1, lysophosphatidylcholine, sphingosine-1-phosphate | Attract phagocytes along gradients |
| Eat-me | Phosphatidylserine (PS) exposure on the outer leaflet | Caspase-3 cleaves and activates the scramblase XKR8 and cleaves flippases ATP11A/ATP11C, which both drives and locks in PS exposure |
| Recognition | MERTK, TYRO3, AXL (bind PS through the bridging proteins GAS6 and Protein S); TIM-4; BAI1; stabilin-2; integrins αvβ3/αvβ5 with MFG-E8 | Receptors vary by phagocyte type |
| Engulfment | ELMO1–DOCK180–RAC1 signaling, actin remodeling | Mirrors the CED-2/CED-5/CED-12/CED-10 module of *C. elegans* |
| Processing | Phagosome maturation (including LC3-associated phagocytosis), metabolism of corpse-derived lipids, amino acids, and nucleotides | Metabolic reprogramming of the phagocyte supports repeated engulfment |
| Resolution | Anti-inflammatory mediators (IL-10, TGF-β, specialized pro-resolving lipid mediators) | Promotes tissue repair |
| Don't-eat-me | CD47 (binds SIRPα), CD24 (binds Siglec-10), others | Healthy cells and some tumors use these to avoid phagocytosis |

**Clearance defects and disease.** Impaired efferocytosis is linked to autoimmunity (systemic lupus erythematosus; deficiencies in C1q, MFG-E8, MERTK, and DNase1L3 predispose), chronic inflammation, and atherosclerosis (advanced plaques accumulate uncleared apoptotic cells, forming a necrotic core, with CD47 upregulation and MERTK cleavage reported as contributors). *MERTK* mutations cause retinal degeneration because retinal pigment epithelium cannot clear shed photoreceptor outer segments. Uncleared apoptotic cells undergo **secondary necrosis**, releasing DAMPs. In tumors, macrophage efferocytosis of dying tumor cells can be immunosuppressive.

### Tissue Homeostasis and Turnover

Adult tissues replace cells continuously. Estimates of daily whole-body turnover range from about 50–70 billion cells (older, commonly cited figure) to roughly 300 billion (a more recent estimate dominated by blood and gut cells). Values are approximate.

| Tissue or cell type | Approximate turnover | Notes |
| --- | --- | --- |
| Intestinal epithelium | 3–5 days | Shedding at villus tip; anoikis-like extrusion |
| Epidermis | About 4–6 weeks | Terminal differentiation through cornification, a regulated death distinct from apoptosis |
| Red blood cells | About 120 days | Cleared by splenic and hepatic macrophages at about two million cells per second |
| Platelets | About 7–10 days | BCL-xL acts as a molecular timer that restrains BAK |
| Neutrophils | Hours to a few days | Estimates vary; MCL-1 dependent |
| Cardiomyocytes | About 1% per year in young adults, declining with age (reported) | Largely long-lived |
| Most cortical neurons | Essentially lifelong | Loss is largely irreversible |

#### Quantitative Relations

A population of $N$ cells with per-cell birth (proliferation) rate $b$ and death rate $d$ obeys

$$\frac{dN}{dt} = (b-d)N, \qquad N(t) = N_0e^{(b-d)t}, \qquad t_d = \frac{\ln 2}{b-d}$$

Tissue size is constant when $b=d$. Net growth requires $b>d$, which can result from increased proliferation or from decreased death. For first-order death, mean cell lifetime is $1/d$.

The **apoptotic index** is $AI = N_{apo}/N_{total}$, the fraction of cells with morphological apoptosis in a section. If apoptotic cells remain visible for a duration $T_{vis}$ before clearance, then at steady state the visible apoptotic number equals death flux times duration, giving

$$AI = d \cdot T_{vis}, \qquad d = \frac{AI}{T_{vis}}$$

Because $T_{vis}$ is short (typically a few hours, tissue- and method-dependent), small apoptotic indices correspond to substantial cell loss. For a tissue losing 5% of neurons per year, $d \approx 1.4\times10^{-4}$ per day. With $T_{vis}=3$ hours (0.125 day), $AI \approx 1.7\times10^{-5}$, or about one apoptotic cell per 58,000 cells. Chronic neurodegeneration can therefore be driven by cell death even when almost no dying cells are seen in any given section.

### Cell Death in Disease: Organizing Framework

```mermaid
flowchart LR
    S["Cell fate balance: survival signals versus death signals"] --> I["Too little death"]
    S --> X["Too much death"]
    S --> Q["Wrong mode or failed clearance"]
    I --> I1["Cancer: BCL2 translocation, TP53 loss, IAP and MCL1 amplification"]
    I --> I2["Autoimmunity: FAS pathway defects (ALPS)"]
    I --> I3["Developmental persistence: syndactyly, excess neurons"]
    X --> X1["Neurodegeneration"]
    X --> X2["Ischemia-reperfusion: stroke, MI, AKI"]
    X --> X3["Sepsis: lymphocyte loss and tissue injury"]
    Q --> Q1["Inflammatory disease: necroptosis, pyroptosis, NETosis"]
    Q --> Q2["Defective efferocytosis: lupus-like disease, atherosclerosis"]
```

#### Cancer: Too Little Death

Evasion of cell death is a recognized hallmark of cancer. Oncogenic signaling (for example by MYC) primes cells for apoptosis, so tumors must acquire blocks to survive.

| Lesion | Mechanism | Example |
| --- | --- | --- |
| *BCL2* overexpression | t(14;18) places *BCL2* under the immunoglobulin heavy chain enhancer | About 85–90% of follicular lymphomas |
| *MCL1* amplification | Increased anti-apoptotic capacity at 1q21 | Frequent across solid tumors |
| Loss of p53 function | Loss of PUMA and NOXA induction and DNA damage signaling | *TP53* mutated in roughly half of human cancers |
| *BAX* inactivation | Frameshift mutations at microsatellite repeats | Microsatellite-unstable colorectal cancer |
| IAP overexpression | Caspase inhibition | *BIRC2/BIRC3* amplification, XIAP upregulation |
| Death receptor pathway loss | *CASP8* silencing or mutation, high cFLIP, decoy receptors | Some neuroblastomas and head and neck cancers |
| Survival kinase signaling | PI3K–AKT phosphorylates BAD and stabilizes MCL-1; RAS–ERK modulates BIM | Many carcinomas |
| Anoikis resistance | Survival signaling independent of attachment | Metastatic dissemination |

**Therapeutic consequences.** Many cytotoxic and targeted therapies kill by engaging the mitochondrial pathway. Cells that are "primed" (BCL-2-family proteins poised close to MOMP, measurable by BH3 profiling) tend to respond better. Resistance arises through loss of BAX/BAK or p53, upregulation of MCL-1 or BCL-xL, and mutations in the BH3-binding groove of BCL-2 (for example G101V).

**Complexities.**

- **Minority MOMP.** Limited MOMP with sublethal caspase activation can cause DNA damage and genomic instability, which may promote tumor evolution.
- **Compensatory proliferation.** Dying tumor cells can release mitogens that support repopulation after therapy.
- **Necroptosis.** *RIPK3* is epigenetically silenced in many cancers. Effects of necroptosis on tumor progression are context-dependent.
- **Ferroptosis.** Drug-tolerant persister cells and some mesenchymal-state cancer cells are reported to depend on GPX4, which suggests a therapeutic vulnerability.
- **Immunogenic cell death.** Certain agents (anthracyclines, oxaliplatin, radiation) induce calreticulin exposure, ATP release, and HMGB1 release, which can promote antitumor immunity. Cytotoxic lymphocytes kill through perforin and granzymes, and granzyme B cleavage of GSDME or granzyme A cleavage of GSDMB can convert killing to pyroptosis in target cells.

#### Autoimmunity: Failed Deletion and Clearance

**Autoimmune lymphoproliferative syndrome (ALPS)** is caused by defects in the FAS pathway (most commonly heterozygous *FAS* mutations, also *FASLG* and *CASP10*). Features include lymphadenopathy, splenomegaly, autoimmune cytopenias, expanded CD3⁺TCRαβ⁺CD4⁻CD8⁻ ("double-negative") T cells, elevated serum vitamin B12, soluble FAS ligand and IL-10, and increased lymphoma risk. Mouse *lpr* and *gld* mutants model the disease.

In **systemic lupus erythematosus**, impaired clearance of apoptotic material exposes nuclear antigens to the immune system, and NET formation contributes to interferon signaling. In **type 1 diabetes**, β-cell loss reflects cytotoxic T cell killing and cytokine- and ER stress–driven apoptosis.

#### Neurodegeneration: Too Much Death

Neurons are long-lived and non-renewing, so even slow excess death accumulates into loss of function.

| Disease | Cell death–related findings | Caveats |
| --- | --- | --- |
| Alzheimer disease | Caspase cleavage of tau and APP; reports of phosphorylated MLKL in human brain; iron accumulation | Causal contribution of each modality is not established [Inference] |
| Parkinson disease | Dopaminergic neuron loss with mitochondrial dysfunction, α-synuclein pathology, oxidative stress; *PINK1* and *PRKN* mutations impair mitochondrial quality control | Ferroptosis proposed; iron chelation trials have not been uniformly beneficial (see therapeutics) |
| Huntington disease | Caspase cleavage of mutant huntingtin (caspase-6 implicated) | Mixed death mechanisms |
| ALS | Mutations in *TBK1*, *OPTN*, *SQSTM1*, *VCP*; reports of necroptotic signaling and axonal degeneration | Motor neuron death is partly non-cell-autonomous (glia contribute) |
| Glaucoma, optic nerve injury | BAX-dependent retinal ganglion cell death after axonal injury | Axon degeneration (SARM1) is separable from soma death |
| Ischemic stroke | Excitotoxicity and necrosis in the core; delayed apoptosis, parthanatos, and other forms in the penumbra | Neuroprotectants have largely failed to translate clinically |

A general theme is that neuron loss in chronic disease usually involves mixed mechanisms, and apoptosis evidence is often correlative.

#### Ischemia and Reperfusion

During ischemia, ATP depletion and calcium overload cause necrosis. On reperfusion, a burst of mitochondrial reactive oxygen species (ROS) and calcium opens the **mitochondrial permeability transition pore (mPTP)**, regulated by cyclophilin D, which causes matrix swelling and necrosis-like death. Contributions of apoptosis, necroptosis (RIPK3–MLKL, CaMKII), and ferroptosis are reported in myocardial infarction, stroke, and acute kidney injury (AKI). In ischemic AKI, ferroptosis and necroptosis of tubular cells are both reported, and ferroptosis inhibitors protect in mouse models. Cyclosporine A, which inhibits the mPTP, did not improve outcomes in a large clinical trial in myocardial infarction (CIRCUS).

#### Infection and Sepsis

**Cell death as host defense.** Dying infected cells deprive pathogens of a replication niche, and inflammasome-dependent pyroptosis exposes intracellular bacteria to phagocytes. Pathogens therefore target the machinery. Viruses encode BCL-2 homologs (adenovirus E1B-19K, Epstein–Barr virus BHRF1, Kaposi sarcoma herpesvirus vBCL-2), viral FLIPs, caspase inhibitors (poxvirus CrmA/SPI-2, cytomegalovirus vICA), the BAX inhibitor vMIA, and RHIM-containing proteins that block RIPK3 and ZBP1 signaling (cytomegalovirus M45/vIRA). *Yersinia* YopJ inhibits TAK1 and IKK, which triggers RIPK1- and caspase-8-dependent death in macrophages.

**Sepsis.** Widespread lymphocyte apoptosis (CD4⁺ T cells, B cells, follicular dendritic cells) is reported in patients and animal models, contributing to immunosuppression. Excessive GSDMD-dependent pyroptosis, NETosis, and PANoptosis-like activation contribute to hyperinflammation and organ injury in mouse models.

**HIV.** Depletion of CD4⁺ T cells involves direct infection-related death and bystander death; abortive infection of quiescent lymphoid CD4⁺ T cells is reported to trigger IFI16- and caspase-1-dependent pyroptosis.

#### Inflammatory and Autoinflammatory Disease

Several monogenic disorders arise from mutations that disturb death and inflammation checkpoints.

| Condition | Gene | Mechanism |
| --- | --- | --- |
| Cryopyrin-associated periodic syndromes (CAPS) | *NLRP3* gain of function | Excess inflammasome and IL-1β activity; IL-1 blockade is effective |
| Familial Mediterranean fever | *MEFV* (pyrin) | Pyrin inflammasome activation |
| CRIA syndrome | *RIPK1* variants resistant to caspase-8 cleavage | Enhanced RIPK1-dependent apoptosis and necroptosis, with autoinflammation |
| OTULIN-related autoinflammatory syndrome | *OTULIN* | LUBAC dysregulation, TNF-driven death |
| LUBAC deficiency (HOIP, HOIL-1) | *RNF31*, *RBCK1* | Impaired linear ubiquitination, TNF-induced death and inflammation |
| Haploinsufficiency of A20 | *TNFAIP3* | Impaired NF-κB and RIPK1 regulation |

Mouse models reinforce the point. *Sharpin* mutant (cpdm) dermatitis is rescued by loss of TNF, RIPK1 kinase activity, or combined deletion of *Casp8* and *Ripk3*. Epithelium-specific deletion of *Casp8* or *Fadd* in the intestine causes Crohn-like ileitis through necroptosis, with Paneth cell and epithelial death, and human IBD tissue shows necroptotic markers. In skin, severe drug reactions (Stevens–Johnson syndrome and toxic epidermal necrolysis) involve extensive keratinocyte death, with granulysin, FASL, and necroptosis implicated.

#### Other Systems

- **Liver.** Acetaminophen overdose depletes glutathione, forms protein adducts, and activates JNK-dependent mitochondrial injury, leading to hepatocyte necrosis; contributions from other RCD forms are debated. In non-alcoholic steatohepatitis, hepatocyte apoptosis and inflammation promote fibrosis.
- **Cardiovascular.** Macrophage and smooth muscle cell death shapes atherosclerotic plaques. Early lesions clear dead cells efficiently, while advanced lesions accumulate a necrotic core.
- **Metabolic.** Pancreatic β-cell death in diabetes involves ER stress, cytokines, and islet amyloid, and dead adipocytes organize crown-like macrophage structures in obese fat.
- **Hematology.** Ineffective erythropoiesis in myelodysplastic syndromes and some anemias involves excess apoptosis of precursors, and aplastic anemia involves T cell–mediated loss of progenitors.

#### Developmental Disorders from Altered Death

| Disorder | Defect | Mechanism |
| --- | --- | --- |
| Syndactyly | Persistent interdigital tissue | Insufficient interdigital cell death |
| Persistent Müllerian duct syndrome | Retained Müllerian structures in 46,XY individuals | Mutations in *AMH* or *AMHR2* |
| Microcephaly (several forms) | Reduced neural progenitor numbers | Centrosome and mitotic defects trigger a p53-dependent mitotic surveillance response (53BP1–USP28–p53) that causes apoptosis or arrest |
| Ribosomopathies (Treacher Collins, Diamond–Blackfan anemia) | Tissue-restricted hypoplasia | Nucleolar stress activates p53, with apoptosis of neural crest or erythroid progenitors |
| Fetal alcohol spectrum | Neuronal loss | Ethanol-induced neuronal apoptosis in developing brain models |

Embryonic cells tend to be highly "primed" for apoptosis, which is why DNA-damaging agents and irradiation cause p53-dependent death at doses tolerated by adult tissue.

#### Aging and Senescence

Senescent cells accumulate with age and are often dependent on anti-apoptotic BCL-2 family members (BCL-xL, BCL-2, BCL-W) for survival, which is the basis of **senolytic** strategies. Aging tissues also show impaired clearance, thymic involution, and loss of post-mitotic cells such as muscle fibers and neurons. The causal weight of cell death in aging is under investigation [Inference].

### Immunological Consequences of Cell Death

The immunological result of cell death depends on the mode and on clearance.

| Feature | Apoptosis with efficient clearance | Lytic death (necroptosis, pyroptosis, ferroptosis, secondary necrosis) |
| --- | --- | --- |
| Membrane integrity | Preserved until clearance | Lost; intracellular contents released |
| DAMPs | Minimal (HMGB1 retained, ATP actively released only during early phase) | HMGB1, ATP, S100A8/A9, mitochondrial DNA, IL-1α, IL-33 |
| Cytokine output | Anti-inflammatory (IL-10, TGF-β) after engulfment | IL-1β/IL-18 (pyroptosis), TNF, chemokines |
| Typical effect | Tolerance, resolution | Inflammation, adaptive immune priming |

Apoptotic caspases actively restrain innate sensing: caspase-9, -3, and -7 suppress cGAS–STING-driven interferon responses triggered by mitochondrial DNA released through BAX/BAK pores. When caspases are blocked or IAPs are depleted, mitochondrial DNA can drive interferon production, so apoptosis can be immunologically silent by design. These distinctions are context-dependent, and apoptosis can be immunogenic (for example immunogenic cell death in cancer).

### Therapeutic Modulation

Approval and trial status change rapidly. Confirm current labeling and trial status before relying on any entry.

| Strategy | Examples | Notes |
| --- | --- | --- |
| BH3 mimetics | Venetoclax (BCL-2) | Approved for chronic lymphocytic leukemia and, in combination regimens, for certain patients with acute myeloid leukemia; indications vary by region |
| BH3 mimetics (BCL-xL/BCL-W) | Navitoclax | On-target thrombocytopenia because platelets depend on BCL-xL |
| MCL-1 inhibitors | Several investigational compounds | Cardiac safety signals have limited development [Unverified: current status] |
| SMAC mimetics | Birinapant, xevinapant | Antagonize IAPs; clinical setbacks reported [Unverified: current status] |
| Death receptor agonists | Recombinant TRAIL, DR4/DR5 antibodies | Limited clinical efficacy so far |
| p53 pathway | MDM2 inhibitors | Hematologic toxicity and limited efficacy as monotherapy |
| IL-1 pathway blockers | Anakinra, canakinumab, rilonacept | Treat CAPS and related disease by blocking downstream of pyroptosis |
| NLRP3 and gasdermin inhibitors | MCC950 (tool compound), disulfiram (reported to inhibit GSDMD pores), others | Mostly preclinical or early clinical |
| RIPK1 inhibitors | Necrostatin-1s (tool), GSK2982772, others | Clinical results in inflammatory disease and ALS modest or negative so far [Unverified: check current trials] |
| MLKL inhibitors | Necrosulfonamide (human MLKL, tool) | Preclinical |
| Pan-caspase inhibitors | Emricasan | Did not show benefit on primary endpoints in phase 2 studies in chronic liver disease |
| Ferroptosis inhibitors | Ferrostatin-1, liproxstatin-1 (tool compounds); iron chelators | Deferiprone worsened outcomes in a randomized trial in early Parkinson disease (FAIRPARK-II), so iron chelation is not a general neuroprotective strategy |
| Ferroptosis inducers | Erastin, RSL3 (tools); sulfasalazine (xc⁻ inhibition) | Preclinical cancer strategies |
| mPTP inhibition | Cyclosporine A | Neutral in a large myocardial infarction trial (CIRCUS) |
| Efferocytosis modulation | Anti-CD47 antibodies | Several late-stage trials discontinued [Unverified: current status] |
| Senolytics | Navitoclax, dasatinib plus quercetin | Early clinical investigation |

A recurring lesson is that blocking a single death pathway often shifts cells to another modality or fails because death is not the sole driver of disease.

### Experimental Methods

| Goal | Method | Notes |
| --- | --- | --- |
| Morphology | H&E histology; transmission electron microscopy | Apoptosis: cell shrinkage, chromatin condensation (pyknosis), nuclear fragmentation (karyorrhexis), apoptotic bodies |
| DNA fragmentation | TUNEL; DNA laddering; sub-G1 flow cytometry | TUNEL labels 3′-OH DNA ends and is not specific for apoptosis; necrotic and repairing cells can also stain |
| Caspase activation | Cleaved caspase-3 immunohistochemistry or blot; fluorogenic DEVD substrates; FLICA probes; cleaved PARP | Cleaved caspase-3 can reflect sublethal activity |
| PS exposure and membrane integrity | Annexin V with propidium iodide (PI) by flow cytometry | Annexin V⁺/PI⁻ early apoptosis, double positive late apoptosis or necrosis; requires calcium and gentle detachment of adherent cells |
| Mitochondrial pathway | Cytochrome c release assays; BAX/BAK activation antibodies; BH3 profiling | BH3 profiling measures mitochondrial priming |
| Necroptosis | Phospho-MLKL (human S358, mouse S345), phospho-RIPK3, phospho-RIPK1 (S166); TNF plus SMAC mimetic plus pan-caspase inhibitor (TSZ) induction; Nec-1s, GSK'872, necrosulfonamide | Combine markers with genetic knockouts |
| Pyroptosis | GSDMD cleavage (N-terminal fragment of about 31 kDa); LDH and IL-1β release; ASC speck imaging; VX-765, MCC950 | Glycine can reduce NINJ1-dependent rupture and LDH release |
| Ferroptosis | C11-BODIPY 581/591 lipid peroxidation reporter; 4-HNE and malondialdehyde; oxidized phospholipid lipidomics; RSL3 or erastin induction; ferrostatin-1, liproxstatin-1 rescue | Marker genes such as *PTGS2* are not specific |
| Clearance | pHrodo-labeled apoptotic cell engulfment assays; in situ efferocytosis index | Accounts for rate of corpse removal |
| In vivo reporters | Caspase activity reporters (for example SCAT3, CasExpress, CaspaseTracker) | Distinguish lethal from sublethal activation |
| Genetics | Conditional knockouts of *Bax*, *Bak*, *Casp3*, *Casp8*, *Ripk3*, *Mlkl*, *Gsdmd*, *Gpx4*; CRISPR screens | Test cross-pathway compensation |
| Viability | ATP assays, resazurin | Report viability, not mode of death |

**Practical cautions**

- Define the mode of death with at least two independent assays and genetic validation, not a single marker or inhibitor.
- Pan-caspase inhibitors such as zVAD-fmk can sensitize some cells to necroptosis.
- In vitro, apoptotic cells are not cleared, so they progress to secondary necrosis and appear lytic.
- Mechanical or enzymatic detachment can cause false Annexin V staining.
- Ferroptosis is sensitive to cell density, serum lipids, culture oxygen, and cystine availability.
- Lack of a cleaved caspase-3 signal at one time point does not exclude apoptosis, because clearance is fast.

### Worked Quantitative Model of Tissue Cell Number

The model uses the birth–death equation and the apoptotic index relation to show how modest changes in death rate shift tissue size, and how clearance-limited detection can mask large cell losses.

**Example**

```python
import math

B = 0.10        # per-cell proliferation rate (1/day)
N0 = 1.0e6      # starting cell number
T = 30          # observation time (days)

scenarios = [
    ("Homeostasis", 0.10),
    ("Mild apoptosis deficit", 0.09),
    ("Moderate apoptosis deficit", 0.08),
    ("Severe apoptosis deficit", 0.05),
    ("Excess cell death", 0.12),
]

def population(n0, b, d, t):
    return n0 * math.exp((b - d) * t)

def doubling_or_half_life(b, d):
    r = b - d
    if r == 0:
        return None
    return math.log(2) / abs(r)

print(f"{'Scenario':<28}{'d':>6}{'r':>8}{'N30 (x1e6)':>12}{'t_2 (days)':>12}")
for name, d in scenarios:
    r = B - d
    n = population(N0, B, d, T) / 1e6
    t2 = doubling_or_half_life(B, d)
    t2_text = "n/a" if t2 is None else f"{t2:.1f}"
    print(f"{name:<28}{d:>6.2f}{r:>8.3f}{n:>12.2f}{t2_text:>12}")

# Death rate inferred from the apoptotic index and visibility time
AI = 0.005          # 0.5% of cells morphologically apoptotic
N_TISSUE = 1.0e9    # cells in tissue

print()
print(f"{'T_vis (h)':>10}{'d (1/day)':>12}{'cells lost/day':>16}")
for t_vis_h in [1, 3, 6]:
    d = AI / (t_vis_h / 24.0)
    print(f"{t_vis_h:>10}{d:>12.3f}{d * N_TISSUE:>16.2e}")
```

**Output**

```text
Scenario                         d       r  N30 (x1e6)  t_2 (days)
Homeostasis                   0.10   0.000        1.00         n/a
Mild apoptosis deficit        0.09   0.010        1.35        69.3
Moderate apoptosis deficit    0.08   0.020        1.82        34.7
Severe apoptosis deficit      0.05   0.050        4.48        13.9
Excess cell death             0.12  -0.020        0.55        34.7

 T_vis (h)   d (1/day)  cells lost/day
         1       0.120        1.20e+08
         3       0.040        4.00e+07
         6       0.020        2.00e+07
```

Values are rounded and the parameters are illustrative, not measured. In the first table, $t_2$ is a doubling time when $r>0$ and a half-life when $r<0$. A reduction of the death rate from 0.10 to 0.08 per day, with proliferation unchanged, yields net growth that doubles the population in about 35 days. This shows how a modest apoptosis deficit can drive tumor expansion without any increase in proliferation. The second table shows that the same apoptotic index of 0.5% corresponds to a sixfold range of daily loss depending on how long dying cells remain visible. The model assumes constant first-order rates, a single homogeneous population, and no spatial or immune effects, so real tissues differ.

### Common Pitfalls

- Treating apoptosis as the only form of cell death. Several regulated modalities operate in the same tissues and can substitute for one another.
- Equating caspase activation with death. Sublethal caspase activity has roles in differentiation, pruning, and plasticity.
- Inferring a low death rate from a low apoptotic index without considering how fast dying cells are cleared.
- Interpreting knockout phenotypes without considering compensation between death pathways, such as the necroptosis-driven lethality of *Casp8* and *Fadd* loss.
- Ignoring genetic background, since phenotypes of *Casp3*, *Casp9*, and *Apaf1* mutants vary across strains.
- Relying on TUNEL or Annexin V alone to define apoptosis.
- Assuming that blocking one death pathway rescues tissue, when cells may die through another.
- Using BCL-xL inhibitors or pan-caspase inhibitors without considering platelet or immune effects.
- Overlooking the immunological consequence of the mode of death when interpreting inflammation.
- Equating loss of viability with a specific death mechanism.

**Key Points**

- Regulated cell death includes apoptosis, necroptosis, pyroptosis, ferroptosis, and other forms that share components and cross-regulate each other.
- Apoptosis is the dominant program in development: it sculpts organs, matches cell numbers, selects lymphocytes, and removes defective cells. Genetic models (*C. elegans*, *Drosophila*, mouse) established the BCL-2 family, apoptosome, and caspase pathway.
- Caspase-8 and FADD protect embryos by suppressing necroptosis, so one death pathway can be essential to prevent another.
- Efficient efferocytosis, driven by PS exposure, find-me signals, and phagocyte receptors, keeps apoptosis non-inflammatory. Failure leads to secondary necrosis and autoimmunity.
- Too little death contributes to cancer (BCL-2, MCL-1, p53, IAP lesions) and autoimmunity (ALPS). Too much death contributes to neurodegeneration, ischemia–reperfusion injury, sepsis, and inflammatory disease.
- The mode of death determines the immunological outcome, with lytic modalities releasing DAMPs and apoptosis normally being silent.
- Death rate cannot be read from morphology alone: $AI = d \cdot T_{vis}$ links the apoptotic index to the cell loss rate through the visibility time.
- Therapeutic success so far is strongest where death is promoted (BH3 mimetics) or downstream inflammation is blocked (IL-1 inhibitors), and weaker for blocking death directly.

**Conclusion**

Cell death is a constructive biological process in development and a driver of pathology when its balance, mode, or clearance goes wrong. Development uses a conserved apoptotic core with built-in safeguards against alternative modalities. Disease reveals the cost of failure in either direction: survival pathways that are too strong sustain tumors and autoreactive lymphocytes, and death pathways that are too active erode neurons, ischemic organs, and immune cell pools. Understanding which modality is engaged, how fast corpses are removed, and what signals the dying cells emit is central to interpreting phenotypes and designing therapies that adjust death without displacing it into a more harmful form.

**Related Topics**

- BCL-2 family regulation and mitochondrial outer membrane permeabilization
- Caspase biochemistry and substrate cleavage
- Necroptosis signaling: RIPK1, RIPK3, MLKL, and ZBP1
- Inflammasomes, gasdermins, and pyroptosis
- Ferroptosis: lipid peroxidation and GPX4 biology
- Efferocytosis and apoptotic cell clearance
- Immunogenic cell death and damage-associated molecular patterns
- Lymphocyte selection and homeostasis
- Neurotrophic signaling and neuronal survival
- BH3 mimetics and mitochondrial priming in cancer therapy
- Ischemia–reperfusion injury and the mitochondrial permeability transition
- Cell competition and developmental tissue quality control
- Cellular senescence and senolytic strategies
- Autoinflammatory syndromes and ubiquitin regulation of TNF signaling