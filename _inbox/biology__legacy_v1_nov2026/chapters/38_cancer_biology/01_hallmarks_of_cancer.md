## Hallmarks of Cancer


### Scope and Definitions

The **Hallmarks of Cancer** are a conceptual framework, introduced by Douglas Hanahan and Robert Weinberg, that organizes the diversity of cancer into a set of acquired functional capabilities. Normal cells must gain these capabilities, and tumors must sustain them, to grow, survive, invade, and spread. The framework is a synthesis of molecular, cellular, and tissue-level knowledge and not a mechanistic law. Mutation frequencies, percentages, and drug approval statuses below are approximate and vary by cancer type, cohort, and jurisdiction.

| Term | Definition |
| --- | --- |
| **Hallmark capability** | An acquired functional trait that contributes to malignant growth and dissemination |
| **Enabling characteristic** | A property of the tumor or host that makes acquisition of hallmark capabilities possible |
| **Oncogene** | A gene whose gain of function (mutation, amplification, translocation) promotes malignant behavior |
| **Tumor suppressor gene** | A gene whose loss of function removes a brake on proliferation, survival, or genome integrity |
| **Driver mutation** | A somatic alteration that confers a selective growth advantage to the cell clone |
| **Passenger mutation** | A somatic alteration with no meaningful selective effect, carried along in the clone |
| **Tumor microenvironment (TME)** | The non-malignant cells, extracellular matrix, vasculature, and signals surrounding and interacting with cancer cells |
| **Clonal evolution** | Darwinian-like selection among genetically or epigenetically distinct cell populations within a tumor |
| **Neoplasm** | An abnormal tissue mass resulting from excessive, uncoordinated cell proliferation |
| **Metastasis** | Spread of cancer cells from a primary tumor to distant organs and colonization there |

**Key Points**

- The framework describes what a cancer must be able to do, not a fixed order in which it acquires these abilities.
- Different tumors reach the same capabilities through different genetic, epigenetic, and microenvironmental routes.
- A single genetic lesion often affects several hallmarks, and a single hallmark can be reached by many different lesions.
- Cancer is an ecosystem of cancer cells and recruited normal cells, not a mass of identical malignant cells.
- Globally, cancer accounts for roughly 20 million new cases and about 10 million deaths per year (GLOBOCAN-type estimates).

### Historical Evolution of the Framework

| Year | Publication or event | Contribution |
| --- | --- | --- |
| 1971 | Knudson two-hit hypothesis (retinoblastoma) | Tumor suppressor genes require inactivation of both alleles |
| 1971 | Folkman angiogenesis hypothesis | Tumor growth depends on new blood vessels |
| 1976 | Nowell clonal evolution model | Tumors evolve through sequential selection of variant subclones |
| 1990 | Fearon and Vogelstein colorectal model | Stepwise accumulation of mutations (*APC*, *KRAS*, *SMAD4*, *TP53*) drives adenoma-to-carcinoma progression |
| 2000 | Hanahan and Weinberg, *Cell* | Six hallmarks proposed |
| 2011 | Hanahan and Weinberg, *Cell* (The Next Generation) | Two emerging hallmarks and two enabling characteristics added, with emphasis on the tumor microenvironment |
| 2022 | Hanahan, *Cancer Discovery* (New Dimensions) | Two further hallmark capabilities and two further enabling characteristics proposed |

**The six original hallmarks (2000)**

1. Self-sufficiency in growth signals
2. Insensitivity to anti-growth signals
3. Evading apoptosis
4. Limitless replicative potential
5. Sustained angiogenesis
6. Tissue invasion and metastasis

**Additions in 2011:** deregulating cellular energetics and avoiding immune destruction (emerging hallmarks); genome instability and mutation, and tumor-promoting inflammation (enabling characteristics).

**Proposed additions in 2022:** unlocking phenotypic plasticity and senescent cells (hallmark capabilities); non-mutational epigenetic reprogramming and polymorphic microbiomes (enabling characteristics). Counting the 2022 proposals, the framework comprises **10 hallmark capabilities and 4 enabling characteristics (14 elements)**. The status of the four newest elements as full hallmarks is still debated in the literature.

```mermaid
flowchart LR
    A["2000: 6 hallmarks"] --> B["2011: + energetics, immune evasion"]
    B --> C["2011: + enabling characteristics: genome instability, inflammation"]
    C --> D["2022: + phenotypic plasticity, senescent cells"]
    D --> E["2022: + epigenetic reprogramming, microbiomes"]
    E --> F["Total: 10 capabilities and 4 enabling characteristics"]
```

### Cancer as a Multistep, Evolutionary Process

Tumorigenesis proceeds through repeated cycles of variation (mutation, epigenetic change) and selection (growth advantage in a given tissue context). The process is not strictly linear. Many tumor cell populations coexist and compete, and therapy can add a new selective pressure.

**Gene classes involved**

| Class | Mechanism | Examples |
| --- | --- | --- |
| **Proto-oncogenes** | Gain of function, often dominant at the cellular level | *KRAS*, *BRAF*, *MYC*, *EGFR*, *ERBB2* (HER2), *PIK3CA*, *BCL2* |
| **Gatekeeper tumor suppressors** | Directly restrain proliferation or trigger death | *RB1*, *TP53*, *APC* (colon), *CDKN2A* |
| **Caretaker tumor suppressors** | Maintain genome integrity; loss raises mutation rate | *BRCA1*, *BRCA2*, *MLH1*, *MSH2*, *ATM* |
| **Landscaper genes** | Alter the stromal environment, affecting neighboring cells | Some *SMAD4* and *PTEN* stromal effects [Inference regarding extent] |

**Knudson two-hit model:** Both copies of a tumor suppressor gene must be inactivated for a tumor to arise. In hereditary forms, one inactivated allele is inherited (germline), so only one somatic hit is needed, explaining earlier onset and multifocal disease (for example, hereditary retinoblastoma and Li-Fraumeni syndrome).

**Colorectal adenoma-carcinoma sequence:** Loss of *APC* (Wnt pathway dysregulation) initiates adenoma formation. Activating *KRAS* mutation, then *SMAD4* loss and *TP53* mutation, drive progression to invasive carcinoma. This model is a useful archetype, but only a subset of colorectal cancers follow this exact order, and other pathways exist (microsatellite instability, serrated pathway).

```mermaid
flowchart LR
    A["Normal tissue"] --> B["Initiating lesion: clonal expansion"]
    B --> C["Hyperplasia or adenoma"]
    C --> D["Additional driver events"]
    D --> E["Carcinoma in situ"]
    E --> F["Invasive carcinoma"]
    F --> G["Metastatic disease"]
    H["Genome instability, epigenetic change, microenvironment"] --> C
    H --> D
    H --> E
    H --> F
```

**Typical numbers:** Sequencing studies estimate that a typical solid tumor carries on the order of a few to several driver mutations, with a larger number of passenger mutations. Mutation burden varies by orders of magnitude: pediatric tumors have few mutations, while melanoma, lung cancer, and mismatch-repair-deficient tumors have many.

### Overview of the Hallmarks

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="100%" role="img" aria-label="Hallmarks of cancer framework overview">
<title>Hallmarks of Cancer Framework (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Hallmarks of Cancer Framework (svg_diagram)</text>
<rect x="20" y="45" width="270" height="305" rx="8" fill="#f7d6d6" stroke="#333" />
<text x="155" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Hallmark capabilities (2011 set)</text>
<g font-family="sans-serif" font-size="12" fill="#111">
<text x="35" y="100">1. Sustaining proliferative signaling</text>
<text x="35" y="132">2. Evading growth suppressors</text>
<text x="35" y="164">3. Resisting cell death</text>
<text x="35" y="196">4. Enabling replicative immortality</text>
<text x="35" y="228">5. Inducing or accessing vasculature</text>
<text x="35" y="260">6. Activating invasion and metastasis</text>
<text x="35" y="292">7. Deregulating cellular metabolism</text>
<text x="35" y="324">8. Avoiding immune destruction</text>
</g>
<rect x="300" y="45" width="200" height="305" rx="8" fill="#fbe9c8" stroke="#333" />
<text x="400" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Emerging capabilities (2022)</text>
<g font-family="sans-serif" font-size="12" fill="#111">
<text x="315" y="115">9. Unlocking phenotypic</text>
<text x="315" y="133">plasticity</text>
<text x="315" y="190">10. Senescent cells</text>
</g>
<text x="400" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Proposed additions; status as</text>
<text x="400" y="336" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">full hallmarks is debated</text>
<rect x="510" y="45" width="230" height="305" rx="8" fill="#d6e6f7" stroke="#333" />
<text x="625" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Enabling characteristics</text>
<g font-family="sans-serif" font-size="12" fill="#111">
<text x="525" y="105">A. Genome instability</text>
<text x="541" y="123">and mutation</text>
<text x="525" y="160">B. Tumor-promoting</text>
<text x="541" y="178">inflammation</text>
<text x="525" y="215">C. Non-mutational epigenetic</text>
<text x="541" y="233">reprogramming (2022)</text>
<text x="525" y="270">D. Polymorphic microbiomes</text>
<text x="541" y="288">(2022)</text>
</g>
<rect x="20" y="370" width="720" height="80" rx="8" fill="#e8e8e8" stroke="#333" />
<text x="380" y="395" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Tumor microenvironment and heterogeneity</text>
<text x="380" y="418" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Cancer cells · cancer-associated fibroblasts · endothelial cells · pericytes</text>
<text x="380" y="436" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Immune cells · extracellular matrix · microbiota · cancer stem cells</text>
</svg>

| # | Hallmark | Core idea | Representative genes or pathways |
| --- | --- | --- | --- |
| 1 | Sustaining proliferative signaling | Cell grows without requiring external mitogens | EGFR, HER2, RAS-RAF-MEK-ERK, PI3K-AKT-mTOR, MYC |
| 2 | Evading growth suppressors | Brakes on proliferation are lost | RB1, TP53, CDKN2A, NF2, LKB1, Hippo-YAP |
| 3 | Resisting cell death | Apoptosis and other death programs are blunted | BCL2 family, TP53, caspases, IAPs |
| 4 | Enabling replicative immortality | Telomere maintenance bypasses senescence and crisis | TERT, TERC, ALT pathway |
| 5 | Inducing or accessing vasculature | Tumor secures blood supply | VEGF-A, HIF-1α, ANGPT2, vessel co-option |
| 6 | Activating invasion and metastasis | Cells leave, travel, and colonize | EMT transcription factors, CDH1, MMPs |
| 7 | Deregulating cellular metabolism | Nutrient uptake and use are reprogrammed | Aerobic glycolysis, glutaminolysis, IDH1/2, SDH, FH |
| 8 | Avoiding immune destruction | Tumor escapes immune surveillance | PD-L1, CTLA-4, B2M, Tregs, MDSCs |
| 9 | Unlocking phenotypic plasticity | Cells escape terminal differentiation or change identity | Dedifferentiation, transdifferentiation, EMT |
| 10 | Senescent cells | Senescent cells can support tumor progression through secreted factors | SASP (IL-6, IL-8, MMPs) |
| A | Genome instability and mutation | Elevated mutation or chromosomal change accelerates evolution | BRCA1/2, mismatch repair genes, TP53 |
| B | Tumor-promoting inflammation | Immune and inflammatory cells provide growth and survival signals | NF-κB, STAT3, IL-6, TNF |
| C | Non-mutational epigenetic reprogramming | Chromatin and DNA methylation changes alter gene expression programs | DNMTs, EZH2, SWI/SNF, TET |
| D | Polymorphic microbiomes | Microbial communities influence tumorigenesis and therapy response | *Fusobacterium*, *pks*+ *E. coli*, *H. pylori* |

### Hallmark Capabilities

#### 1. Sustaining Proliferative Signaling

Normal tissues tightly control entry into the cell cycle through growth factors, receptors, and intracellular transducers. Cancer cells commandeer this circuitry.

**Mechanisms**

- **Autocrine loops:** Cancer cells produce their own ligands (for example, TGF-α with EGFR).
- **Receptor overexpression or constitutive activation:** *ERBB2* (HER2) amplification occurs in roughly 15–20% of breast cancers. *EGFR* activating mutations occur in a subset of lung adenocarcinomas.
- **Constitutive downstream signaling:** RAS proteins are small GTPases. Oncogenic mutations at codons 12, 13, and 61 impair GTP hydrolysis and lock RAS in the active state. *BRAF* V600E constitutively activates the MAPK pathway (about half of melanomas, with a wide range across studies). *PIK3CA* hotspot mutations (E545K, H1047R) and *PTEN* loss activate PI3K-AKT-mTOR signaling.
- **Transcriptional amplification:** The MYC transcription factor is deregulated by amplification or translocation (for example, t(8;14) in Burkitt lymphoma) and drives growth programs.
- **Disruption of negative feedback:** Loss of feedback loops (for example, mTORC1-S6K regulation of upstream receptor signaling) amplifies signaling.
- **Fusion kinases:** *BCR-ABL* in chronic myeloid leukemia.
- **Paracrine support:** Stromal cells supply mitogens to cancer cells.

**Oncogene addiction** is the observation that some tumors depend on one activated oncogene pathway for survival, making that pathway a drug target. Resistance commonly arises through reactivation of the same pathway or through bypass signaling.

#### 2. Evading Growth Suppressors

**The RB pathway (gatekeeper of the G1/S transition):** RB1 protein binds E2F transcription factors and blocks S-phase entry. Cyclin D-CDK4/6 complexes phosphorylate RB, releasing E2F. The inhibitor p16INK4A (encoded by *CDKN2A*) restrains CDK4/6. Disruption of this pathway (RB1 loss, *CDKN2A* deletion, cyclin D amplification, CDK4 activation) occurs in the majority of human cancers.

**The p53 pathway (stress sensor):** TP53 encodes a transcription factor activated by DNA damage, oncogenic signaling (through ARF inhibition of MDM2), hypoxia, and other stresses. It induces cell cycle arrest (for example, via p21), senescence, DNA repair, or apoptosis. *TP53* is mutated in roughly half of human cancers, with the proportion depending on tumor type. Most mutations are missense mutations in the DNA-binding domain, and some confer gain-of-function or dominant-negative effects.

**Contact inhibition and tissue organization:** The NF2 (merlin), LKB1 (*STK11*), and Hippo (YAP/TAZ) pathways enforce density-dependent growth arrest. Loss of these controls permits growth in crowded conditions.

**TGF-β has a dual role:** It is an anti-proliferative signal in early tumors, but cancer cells can lose that response and later use TGF-β signaling to promote EMT and invasion.

#### 3. Resisting Cell Death

**Apoptosis pathways**

- **Intrinsic (mitochondrial):** Stress activates BH3-only proteins (BIM, PUMA, NOXA), which activate BAX and BAK. This causes mitochondrial outer membrane permeabilization (MOMP), cytochrome c release, apoptosome formation (APAF1, caspase-9), and executioner caspase activation (caspase-3, -7). Anti-apoptotic BCL-2, BCL-xL, and MCL-1 restrain the process.
- **Extrinsic:** Death receptors (FAS, TRAIL receptors) engage caspase-8.

**Evasion strategies:** *TP53* loss, BCL-2 overexpression (t(14;18) in follicular lymphoma), *MCL1* amplification, overexpression of inhibitor of apoptosis proteins (IAPs), downregulation of pro-apoptotic proteins, and decoy receptors.

**Other death modalities**

- **Necroptosis** (RIPK1/RIPK3-MLKL) and **ferroptosis** (iron-dependent lipid peroxidation, restrained by GPX4) are regulated cell death processes. Cancer cells can resist or exploit them.
- **Autophagy** has context-dependent effects, restraining early tumorigenesis in some settings and supporting survival under nutrient or therapy stress in established tumors.
- **Necrotic death** releases damage-associated molecular patterns and can promote inflammation, which tumors may exploit.

#### 4. Enabling Replicative Immortality

Normal human somatic cells have a finite replicative lifespan (the **Hayflick limit**, on the order of 50–70 population doublings for cultured fibroblasts). Telomeres, repetitive TTAGGG sequences at chromosome ends bound by the shelterin complex, shorten with each division because of the end-replication problem.

**Sequence of events in culture and tumors**

1. Progressive telomere shortening triggers p53- and RB-dependent **senescence**.
2. Cells lacking these checkpoints continue dividing until **crisis**, with end-to-end fusions, breakage-fusion-bridge cycles, and massive cell death.
3. Rare survivors maintain telomeres by activating **telomerase** (catalytic subunit TERT plus the RNA template TERC) or the **alternative lengthening of telomeres (ALT)** recombination pathway.

**Facts and details**

- Telomerase is detectable in roughly 85–90% of cancers, with ALT accounting for most of the remainder.
- Recurrent *TERT* promoter mutations (C228T and C250T) create new binding sites for ETS transcription factors and increase *TERT* transcription. They are common in melanoma, glioblastoma, bladder cancer, and hepatocellular carcinoma.
- ALT is frequently associated with *ATRX* or *DAXX* loss.
- Telomerase-directed therapy has had limited clinical success overall, though an oligonucleotide telomerase inhibitor (imetelstat) has been approved in some jurisdictions for a hematologic indication.

#### 5. Inducing or Accessing Vasculature

Tumors beyond roughly 1–2 mm in diameter need vasculature for oxygen, nutrients, and waste removal.

- **Angiogenic switch:** A tipping of the balance from anti-angiogenic factors (thrombospondin-1, endostatin) toward pro-angiogenic factors (VEGF-A, FGF, PDGF, angiopoietins). It is demonstrated in transgenic mouse models of multistage tumorigenesis.
- **Hypoxia and HIF-1α:** Low oxygen stabilizes HIF-1α, which induces VEGF-A and glycolytic genes. *VHL* loss (clear cell renal carcinoma) stabilizes HIF constitutively.
- **Abnormal tumor vessels:** Tumor vasculature is leaky, tortuous, poorly perfused, and lacks normal pericyte coverage. This raises interstitial fluid pressure and can impede drug delivery and promote hypoxia.
- **Vessel normalization:** The hypothesis that moderate anti-angiogenic therapy can transiently improve perfusion and drug or immune cell delivery (support is context-dependent).
- **Alternative routes:** Vessel co-option (cancer cells growing along existing vessels), intussusceptive angiogenesis, vasculogenic mimicry, and recruitment of bone-marrow-derived cells. The phrase "accessing" in the 2022 hallmark name reflects these non-sprouting strategies.
- **Therapeutic resistance** to anti-VEGF therapy can involve compensatory angiogenic factors and vessel co-option.

#### 6. Activating Invasion and Metastasis

Metastasis accounts for most cancer-related deaths (commonly cited as about 90%). The **invasion-metastasis cascade** has multiple steps, and each step is inefficient: only a very small fraction of cancer cells that enter circulation form macroscopic metastases.

```mermaid
flowchart TD
    A["Local invasion through basement membrane and stroma"] --> B["Intravasation into blood or lymphatics"]
    B --> C["Survival in circulation: single cells and clusters"]
    C --> D["Arrest and extravasation at distant site"]
    D --> E["Micrometastasis, possible dormancy"]
    E --> F["Colonization and macrometastasis"]
```

**Epithelial-mesenchymal transition (EMT)** is a cell-state change in which epithelial cells lose cell-cell adhesion and polarity (including E-cadherin, encoded by *CDH1*) and gain migratory, mesenchymal traits. Key transcription factors include SNAIL (SNAI1), SLUG (SNAI2), TWIST1, and ZEB1/2. Evidence indicates cancer cells often adopt **partial or hybrid EMT states** and not a full conversion. EMT is reversible, and reversion (mesenchymal-epithelial transition) may assist colonization in some contexts.

**Other mechanisms**

- Matrix metalloproteinases (MMPs) and other proteases remodel extracellular matrix.
- Collective invasion by cohesive cell groups, and circulating tumor cell (CTC) clusters, which have higher metastatic potential than single CTCs in some models.
- **Organotropism:** Preferred metastatic sites reflect circulation patterns and the "seed and soil" concept (Paget), in which compatibility between the cancer cell and the organ microenvironment matters.
- **Pre-metastatic niche:** Primary tumor-derived factors, including extracellular vesicles, can prepare distant sites.
- **Dormancy:** Disseminated cells may remain quiescent for years before outgrowth.
- Comparatively few recurrent metastasis-specific driver mutations have been identified, and transcriptional, epigenetic, and microenvironmental programs are widely implicated [Inference regarding the relative contribution of each].

#### 7. Deregulating Cellular Metabolism

Proliferating cells need ATP, biosynthetic precursors, and redox balance. Cancer cells reprogram nutrient uptake and metabolic pathways to meet these needs.

**The Warburg effect (aerobic glycolysis):** Otto Warburg observed that tumor tissue consumes large amounts of glucose and converts much of it to lactate even when oxygen is available. Glycolysis is a faster though less efficient ATP source, and it provides carbon intermediates for nucleotide, amino acid, and lipid synthesis. Clinically, this increased glucose uptake underlies **FDG-PET imaging**.

**Regulators:** PI3K-AKT signaling, MYC, and HIF-1α upregulate glucose transporters (GLUT1), hexokinase 2, LDHA, and PKM2.

**Other metabolic features**

- **Glutamine dependence:** MYC-driven glutaminolysis supplies α-ketoglutarate for the TCA cycle, nitrogen for nucleotides, and substrates for glutathione.
- **Serine and one-carbon metabolism:** Some tumors amplify *PHGDH* (serine biosynthesis).
- **Lipid synthesis and uptake,** NADPH generation through the pentose phosphate pathway.
- **Macropinocytosis** of extracellular protein, notably in *KRAS*-mutant pancreatic cancer.
- **Metabolic symbiosis** in tumors, in which hypoxic cells export lactate (MCT4) and better-oxygenated cells import and oxidize it (MCT1).
- **Mitochondria remain functional** in most tumors, contrary to an early misinterpretation of Warburg's work.

**Oncometabolites:** Mutant IDH1 or IDH2 produces **2-hydroxyglutarate (2-HG)**, which inhibits α-ketoglutarate-dependent dioxygenases (TET DNA demethylases, histone demethylases) and causes hypermethylation phenotypes (for example, the glioma and AML settings). Loss of succinate dehydrogenase (SDH) causes succinate accumulation, and loss of fumarate hydratase (FH) causes fumarate accumulation. Both can stabilize HIF and inhibit dioxygenases.

#### 8. Avoiding Immune Destruction

The **cancer immunoediting** concept has three phases: elimination (immune destruction of nascent tumors), equilibrium (immune pressure containing residual cells), and escape (outgrowth of variants that evade immunity).

```mermaid
flowchart TD
    A["Transformed cell with neoantigens"] --> B["Elimination: innate and adaptive immunity kill tumor cells"]
    B -->|"Complete clearance"| C["No clinical cancer"]
    B -->|"Incomplete"| D["Equilibrium: immune pressure restrains variants"]
    D --> E["Selection of less immunogenic variants"]
    E --> F["Escape: PD-L1 up, MHC-I loss, Tregs, MDSCs"]
    F --> G["Clinically apparent tumor"]
```

**Escape mechanisms**

- Reduced antigen presentation (loss or downregulation of MHC class I, *B2M* mutations).
- Expression of checkpoint ligands (PD-L1) that engage PD-1 on T cells, and expression of CTLA-4 on T cells that dampens early activation.
- Recruitment of immunosuppressive cells: regulatory T cells (Tregs), myeloid-derived suppressor cells (MDSCs), and tumor-associated macrophages (TAMs).
- Secretion of immunosuppressive cytokines (TGF-β, IL-10) and metabolites (adenosine, lactate, kynurenine).
- Defects in interferon-γ signaling (*JAK1/2* loss).
- Physical exclusion of T cells by stroma. Tumors are often described as **inflamed, immune-excluded, or immune-desert**.

**Predictors of checkpoint inhibitor benefit (imperfect and context-dependent):** PD-L1 expression, tumor mutational burden, and mismatch repair deficiency or high microsatellite instability (MSI-H).

#### 9. Unlocking Phenotypic Plasticity

Normal development progresses through differentiation toward terminal, stable cell states. Cancer cells can escape or reverse this commitment.

- **Dedifferentiation:** Reversion to progenitor-like or stem-like states.
- **Blocked differentiation:** For example, in acute promyelocytic leukemia (APL), the *PML-RARA* fusion (t(15;17)) blocks myeloid differentiation. All-trans retinoic acid (ATRA) overcomes the block, with arsenic trioxide providing complementary degradation of the fusion protein.
- **Transdifferentiation:** Switch to a different lineage. Examples include neuroendocrine transformation in some *EGFR*-mutant lung adenocarcinomas (to small-cell histology, often with *RB1* and *TP53* loss) after targeted therapy, and neuroendocrine prostate cancer after androgen-pathway inhibition.
- **EMT-associated states** overlap with stemness traits in some tumors.
- Plasticity underlies **intratumor heterogeneity** and therapy resistance, since cells can shift into drug-tolerant "persister" states.

#### 10. Senescent Cells

**Cellular senescence** is a stable proliferative arrest triggered by telomere dysfunction, oncogene activation (oncogene-induced senescence), DNA damage, or therapy.

- **Tumor-suppressive aspect:** Senescence is a barrier that restrains premalignant lesions (for example, benign nevi carrying *BRAF* V600E).
- **Tumor-promoting aspect:** Senescent cells secrete the **senescence-associated secretory phenotype (SASP)**: cytokines (IL-6, IL-8), growth factors, and proteases. These can promote proliferation, EMT, angiogenesis, and inflammation in neighboring cells, and may contribute to relapse after therapy.
- **Therapeutic interest:** Senolytic drugs (for example, navitoclax-type BCL-xL inhibition or dasatinib plus quercetin) are studied preclinically and in early trials. Their benefit in human cancer is not established [Inference].

### Enabling Characteristics

#### A. Genome Instability and Mutation

Genomic alterations supply the variation on which selection acts.

| Type of instability | Description | Examples |
| --- | --- | --- |
| **Point mutation instability** | Elevated base substitution rate | *POLE* exonuclease-domain mutations (ultramutated tumors); APOBEC-mediated mutagenesis |
| **Microsatellite instability (MSI)** | Mismatch repair deficiency, with insertion-deletion errors at repeats | Lynch syndrome (*MLH1*, *MSH2*, *MSH6*, *PMS2*); sporadic *MLH1* promoter hypermethylation |
| **Chromosomal instability (CIN)** | Ongoing gain or loss of whole chromosomes or segments | Aneuploidy, found in the majority of solid tumors |
| **Homologous recombination deficiency (HRD)** | Impaired double-strand break repair | *BRCA1*, *BRCA2*, *PALB2* |
| **Structural variation** | Complex rearrangements | Chromothripsis, breakage-fusion-bridge cycles |
| **Extrachromosomal DNA (ecDNA)** | Circular amplicons carrying oncogenes | *MYC*, *EGFR* amplifications |

**Mutational signatures:** Different mutational processes leave characteristic patterns across trinucleotide contexts. Examples are the clock-like signature associated with aging (C>T at CpG sites), UV signature in melanoma, tobacco signature in lung cancer, APOBEC signature, and mismatch repair deficiency signatures.

**Synthetic lethality:** Cells with HRD (*BRCA1/2* loss) depend on PARP-mediated repair for survival. PARP inhibitors (for example, olaparib) exploit this dependency in *BRCA*-mutated ovarian, breast, prostate, and pancreatic cancers.

**Tradeoff:** Too much instability is harmful to the cell (mitotic catastrophe, immune activation), so tumors are thought to operate within a tolerable range of instability [Inference].

#### B. Tumor-Promoting Inflammation

Inflammation can be a cause, a consequence, and a cofactor of cancer. Rudolf Virchow noted leukocytes in tumors, and Harold Dvorak described tumors as "wounds that do not heal."

- **Etiologic links:** *Helicobacter pylori* and gastric cancer, hepatitis B/C viruses and hepatocellular carcinoma, inflammatory bowel disease and colorectal cancer, asbestos and mesothelioma.
- **Signaling hubs:** NF-κB, STAT3, IL-6, TNF, IL-1β, and COX-2/prostaglandin E2.
- **Functions supplied by inflammatory cells:** Growth factors (EGF), survival signals, angiogenic factors (VEGF), proteases (MMP9) that remodel matrix, and reactive oxygen species that are mutagenic.
- **Prevention evidence:** Regular aspirin use is associated with reduced colorectal adenoma and cancer risk in several studies and trials. Risks (bleeding) and the optimal population are subjects of ongoing evaluation.
- **Duality:** Acute, effector-type immune responses can eliminate tumors, as shown by the efficacy of checkpoint inhibitors. Chronic, wound-healing-like responses tend to promote tumors.

#### C. Non-Mutational Epigenetic Reprogramming

Heritable changes in gene expression can occur without changes in DNA sequence.

- **DNA methylation:** Global hypomethylation (genomic instability, activation of repeats) coexists with promoter CpG island hypermethylation that silences tumor suppressor genes (*CDKN2A*, *MLH1*, *BRCA1* in some tumors). A CpG island methylator phenotype (CIMP) occurs in subsets of colorectal cancers and gliomas.
- **Histone modifications:** EZH2 (the catalytic subunit of Polycomb repressive complex 2) deposits the repressive mark H3K27me3. EZH2 is overactive or mutated in some lymphomas. Oncohistones such as H3K27M in diffuse midline glioma disrupt PRC2 function.
- **Chromatin remodelers:** Genes of the SWI/SNF complex (*ARID1A*, *SMARCA4*, *SMARCB1*) are frequently mutated across cancers.
- **3D genome organization:** Disrupted topologically associating domain boundaries can cause **enhancer hijacking** and aberrant oncogene activation.
- **Therapeutic examples:** DNA methyltransferase inhibitors (azacitidine, decitabine) for myelodysplastic syndromes and AML, and the EZH2 inhibitor tazemetostat for certain sarcomas and lymphomas.
- Epigenetic changes are reversible in principle, which makes them attractive targets, but the effects on cell identity are complex.

#### D. Polymorphic Microbiomes

Human microbial communities vary between individuals and tissues, and some have been linked to cancer development or therapy response.

| Microbial factor | Observation |
| --- | --- |
| ***H. pylori*** | Established carcinogen for gastric cancer; CagA and chronic inflammation contribute |
| ***pks*+ *Escherichia coli*** | Produces colibactin, a genotoxin that causes DNA damage; a corresponding mutational signature has been described in human colorectal cancers |
| ***Fusobacterium nucleatum*** | Enriched in some colorectal tumors, associated with poorer outcome in some cohorts; causal role is under study |
| **Gut microbiome composition** | Correlated with response to immune checkpoint inhibitors in several cohorts, but taxa implicated differ between studies [Inference regarding causality] |
| **Intratumoral microbiota** | Reported across tumor types; contamination and interpretation challenges remain active issues |

### Tumor Microenvironment and Heterogeneity

**Stromal participants**

- **Cancer-associated fibroblasts (CAFs):** Deposit and remodel extracellular matrix, secrete TGF-β, IL-6, and growth factors, and can restrict immune cell entry.
- **Endothelial cells and pericytes:** Form and stabilize tumor vasculature.
- **Immune cells:** Cytotoxic T cells, NK cells, B cells, TAMs, MDSCs, Tregs, neutrophils.
- **Extracellular matrix:** Stiffness and composition alter signaling (through integrins) and invasion. Matrix stiffening is associated with progression in several tumor types.
- **Physicochemical conditions:** Hypoxia, acidity from lactate, and nutrient depletion.

**Heterogeneity**

- **Intratumor heterogeneity:** Multiregion sequencing studies (for example, TRACERx in lung cancer) show branched evolution, with truncal (early, present in all cells) and subclonal alterations.
- **Cancer stem cell (CSC) model:** A subpopulation with self-renewal capacity sustains the tumor and gives rise to more differentiated cells. The clonal evolution model proposes that many cells can acquire advantageous traits. Evidence suggests both processes can operate, and CSC states are often plastic and not fixed [Inference regarding how general this is].
- **Consequences:** Heterogeneity complicates biopsy sampling, biomarker use, and therapy, since minor resistant subclones may be present before treatment.

### Convergence of Hallmarks on Common Lesions

Many individual alterations affect several hallmarks, so the number of genetic events needed can be smaller than the number of hallmark capabilities.

| Lesion | Hallmarks affected |
| --- | --- |
| *TP53* loss or mutation | Evading growth suppressors, resisting cell death, genome instability, metabolism, and immune interactions |
| *MYC* deregulation | Proliferative signaling, metabolism, telomerase activation, angiogenesis, immune modulation |
| *PTEN* loss | PI3K-AKT activation (proliferation, survival, metabolism), genome stability effects |
| *VHL* loss (HIF stabilization) | Angiogenesis, metabolic reprogramming |
| Mutant *KRAS* | Proliferative signaling, metabolism (macropinocytosis, glycolysis), inflammation and immune evasion |
| Mutant *IDH1/2* | Metabolism, epigenetic reprogramming, blocked differentiation |
| *ARID1A* loss | Epigenetic reprogramming, DNA repair, interactions with immune response |

### Hallmarks as Therapeutic Targets

| Hallmark | Therapeutic strategy | Examples (approval status varies by jurisdiction and indication) |
| --- | --- | --- |
| Proliferative signaling | Kinase and pathway inhibitors, antibodies | Imatinib (BCR-ABL), trastuzumab (HER2), osimertinib (EGFR), vemurafenib (BRAF V600E), sotorasib (KRAS G12C), alpelisib (PIK3CA) |
| Growth suppressors | CDK4/6 inhibition | Palbociclib and related agents in hormone receptor-positive breast cancer |
| Cell death | BH3 mimetics | Venetoclax (BCL-2) in chronic lymphocytic leukemia and AML |
| Replicative immortality | Telomerase inhibition | Imetelstat (limited indications) |
| Vasculature | Anti-angiogenic agents | Bevacizumab (VEGF-A), sunitinib and related VEGFR-targeting kinase inhibitors |
| Invasion and metastasis | Largely investigational | Agents targeting EMT, bone-targeted therapy (denosumab, bisphosphonates) for skeletal metastases |
| Metabolism | Oncometabolite pathway inhibitors | Ivosidenib (mutant IDH1), enasidenib (mutant IDH2) |
| Immune destruction | Checkpoint inhibitors, cell therapy | Ipilimumab (CTLA-4), pembrolizumab and nivolumab (PD-1), atezolizumab (PD-L1), CD19 CAR-T cells |
| Genome instability | Synthetic lethality | PARP inhibitors (olaparib) in *BRCA*-mutated tumors |
| Epigenetic reprogramming | Epigenetic drugs | Azacitidine, decitabine, tazemetostat |
| Phenotypic plasticity | Differentiation therapy | ATRA plus arsenic trioxide in APL |
| Inflammation | Anti-inflammatory approaches | Aspirin and NSAIDs (chemoprevention in selected settings); cytokine-pathway inhibitors under investigation |

**Therapy resistance and the hallmarks**

- **On-target resistance:** Secondary mutations in the drug target (for example, *EGFR* T790M after first-generation EGFR inhibitors, *BCR-ABL* T315I after imatinib).
- **Bypass signaling:** Activation of parallel pathways (for example, *MET* amplification).
- **Pathway reactivation:** Reactivation of MAPK signaling after BRAF inhibition.
- **Lineage plasticity and persister states:** Transient, non-genetic drug-tolerant cells.
- **Immune escape under checkpoint therapy:** *B2M* and interferon-pathway loss.
- **Microenvironment-mediated resistance:** Stromal secretion of growth factors.
- **Rationale for combinations:** Targeting multiple hallmarks, or a hallmark and its compensatory route, may delay resistance, though toxicity and clinical benefit must be tested empirically.

### Quantitative Perspectives

#### Multistage Incidence (Armitage-Doll)

Cancer incidence in many adult epithelial tumors rises steeply with age. The Armitage-Doll multistage model proposes that cancer arises after $k$ rate-limiting steps, giving incidence that follows a power law:

$$I(t) \approx c\,t^{k-1}$$

Taking logarithms gives a linear relationship, where the slope of $\log I$ against $\log t$ equals $k-1$:

$$\log I = \log c + (k-1)\log t$$

Historic fits suggested roughly 5–7 steps for many carcinomas. Modern interpretations differ: the model does not account for clonal expansion explicitly, and alternative models emphasize stem cell division counts and selection in aging tissues [Inference regarding the biological meaning of $k$].

**Example**

```python
import numpy as np

ages = np.array([30, 40, 50, 60, 70, 80], dtype=float)
k = 6                      # hypothetical number of rate-limiting steps
c = 1e-12                  # arbitrary scale constant
incidence = c * ages ** (k - 1)

slope, intercept = np.polyfit(np.log(ages), np.log(incidence), 1)
print(f"log-log slope = {slope:.2f}")
print(f"implied rate-limiting steps k = {slope + 1:.0f}")
```

**Output**



```
log-log slope = 5.00
implied rate-limiting steps k = 6
```

The incidence values are synthetic and generated from the model itself, so the fit recovers the input $k$ exactly. Real registry data are noisy and require age-standardization and corrections for competing risks.

#### Tumor Growth and Detectability

For idealized exponential growth with doubling time $T_d$, the number of cells after time $t$ is:

$$N(t) = N_0\,2^{t/T_d}$$

Rearranging, the time to grow from $N_0$ to $N$ cells is:

$$t = T_d\,\log_2\!\left(\frac{N}{N_0}\right)$$

A tumor of about $10^9$ cells has a volume of roughly 1 cm³ and is near the limit of detection by many clinical methods. Starting from a single cell, about 30 doublings are needed.

**Example**

```python
import math

cells_detectable = 1e9
doublings = math.log2(cells_detectable)

for td in (30, 60, 120):
    days = doublings * td
    print(f"Td = {td:>3} d -> {days:7.0f} d ({days/365.25:.1f} y)")
```

**Output**



```
Td =  30 d ->     897 d (2.5 y)
Td =  60 d ->    1794 d (4.9 y)
Td = 120 d ->    3588 d (9.8 y)
```

This calculation is illustrative. Real tumors do not grow at a constant exponential rate. Growth often slows with size (Gompertzian kinetics), cell loss and necrosis occur, and doubling times range widely among tumor types and patients.

### Experimental and Computational Approaches

| Approach | Use in hallmark research |
| --- | --- |
| **Large-scale cancer genomics** | TCGA, ICGC/PCAWG, and similar projects catalog mutations, copy number changes, and expression across tumor types |
| **Driver gene catalogs** | COSMIC and Cancer Gene Census annotate recurrent oncogenes and tumor suppressors |
| **Mutational signature analysis** | Infers mutational processes (aging, UV, tobacco, APOBEC, DNA repair deficiency) |
| **CRISPR knockout and screens** | Identify dependencies (for example, DepMap cancer cell line essentiality data) and synthetic lethal pairs |
| **Genetically engineered mouse models (GEMMs)** | Test sufficiency and necessity of genes in tumor initiation and progression |
| **Patient-derived xenografts (PDX) and organoids** | Preserve aspects of patient tumor biology for drug testing |
| **Single-cell and spatial transcriptomics** | Reveal heterogeneity, plasticity states, and TME cell interactions |
| **Lineage tracing and barcoding** | Track clonal dynamics and metastatic origins |
| **Liquid biopsy (ctDNA, CTCs)** | Monitor tumor evolution and resistance non-invasively |
| **Intravital imaging** | Visualize invasion, intravasation, and immune interactions in live tissue |
| **Gene set enrichment** | MSigDB Hallmark gene sets (50 curated sets such as HALLMARK_E2F_TARGETS, HALLMARK_MYC_TARGETS_V1, HALLMARK_P53_PATHWAY, HALLMARK_APOPTOSIS, HALLMARK_HYPOXIA, HALLMARK_GLYCOLYSIS, HALLMARK_ANGIOGENESIS, HALLMARK_EPITHELIAL_MESENCHYMAL_TRANSITION, HALLMARK_INFLAMMATORY_RESPONSE, HALLMARK_DNA_REPAIR) summarize well-defined biological states |

The MSigDB Hallmark collection is named for coherent biological processes and is a distinct resource from the Hallmarks of Cancer framework, though the two overlap thematically.

### Limitations, Criticisms, and Alternative Views

- **Descriptive nature:** The hallmarks catalog capabilities and do not by themselves predict which tumors will progress or respond to therapy.
- **Not exhaustive:** Items can be split, merged, or added. The 2011 and 2022 updates reflect this evolution, and other proposals (for example, on neural interactions with tumors, or mechanical properties) continue to appear in the literature.
- **Pan-cancer generalization:** "Cancer" comprises hundreds of diseases, and a hallmark may be more or less important in a specific tumor type, stage, or tissue context.
- **Somatic mutation theory versus tissue-based views:** The framework largely follows the somatic mutation theory (cancer as a disease of accumulated genetic and epigenetic change in cells). The tissue organization field theory proposes that disrupted tissue architecture and cell-cell interactions are primary. Evidence supports a major role for somatic mutations, and many researchers view tissue context as an essential modifier and not an alternative.
- **Normal tissues carry cancer mutations:** Sequencing of normal skin, esophagus, endometrium, and blood has revealed clones with driver mutations in healthy individuals, showing that mutations alone are not sufficient for cancer and that context and selection matter.
- **Risk and chance:** Statistical analyses linking tissue stem cell division numbers to cancer risk (Tomasetti and Vogelstein) initiated a debate over the contributions of replication errors, heredity, and environment. Interpretation remains disputed.
- **Peto's paradox:** Large, long-lived species do not have proportionally higher cancer rates than small ones, suggesting evolved tumor suppression (for example, elephants carry multiple copies of *TP53*-related sequences).
- **Evolutionary and ecological perspectives:** Some authors argue that cancer is best understood through evolutionary dynamics and ecology (competition, cooperation, niche construction), complementing the hallmark list.

### Common Misconceptions

1. **"Each hallmark corresponds to one gene."** Hallmarks emerge from networks, and one gene can affect several hallmarks.
2. **"Hallmarks are acquired in a fixed order."** Order varies among tumor types and individual tumors.
3. **"All cancers have identical hallmarks to the same degree."** Relative dependence on each capability varies.
4. **"The Warburg effect means cancer cell mitochondria are defective."** Most tumors retain functional mitochondria.
5. **"Inflammation is always harmful in cancer."** Effector immune responses can eliminate tumors, while chronic inflammation can promote them.
6. **"Metastasis requires special metastasis-specific mutations."** Few recurrent metastasis-specific mutations are known, and transcriptional, epigenetic, and microenvironmental programs are major contributors.
7. **"Tumors consist of cancer cells only."** Stromal and immune cells are integral to tumor behavior.
8. **"Targeting one hallmark cures cancer."** Resistance through plasticity, bypass signaling, and heterogeneity commonly limits single-agent therapies.
9. **"Senescence is always protective."** Senescent cells can both block and promote tumor progression through SASP.

**Conclusion**

The Hallmarks of Cancer framework organizes cancer biology around functional capabilities: sustained proliferative signaling, escape from growth suppression and cell death, replicative immortality, access to vasculature, invasion and metastasis, metabolic reprogramming, and immune evasion, together with proposed capabilities of phenotypic plasticity and senescent cell contributions. These are supported by enabling characteristics: genome instability, tumor-promoting inflammation, epigenetic reprogramming, and polymorphic microbiomes. The framework unifies findings from genetics, cell biology, immunology, and clinical oncology, and it provides a rationale for therapeutic strategies from kinase inhibitors to immune checkpoint blockade and synthetic lethality. Its limits are equally important: it is descriptive, varies in application across tumor types, and evolves as new biology (heterogeneity, plasticity, the microbiome, and non-genetic mechanisms) is integrated.

**Key Points**

- The framework has 10 hallmark capabilities and 4 enabling characteristics in its 2022 form, with the newest four elements still debated.
- Cancer develops through multistep clonal evolution driven by mutation, epigenetic change, and selection within a microenvironment.
- Oncogenes, tumor suppressors, and caretaker genes converge on a limited set of capabilities.
- Immunoediting, EMT, the angiogenic switch, and the Warburg effect are central mechanistic concepts.
- Therapies target hallmarks, but resistance via plasticity, bypass pathways, and heterogeneity is common.
- Quantitative models (multistage incidence, tumor growth kinetics) are useful but simplified.

**Related Topics**

- Oncogenes and tumor suppressor genes (RAS, MYC, TP53, RB)
- Cell cycle control and checkpoints
- DNA damage response and repair pathways
- Apoptosis and regulated cell death
- Tumor angiogenesis and the vascular microenvironment
- Epithelial-mesenchymal transition and metastasis biology
- Cancer metabolism and oncometabolites
- Tumor immunology and immunotherapy
- Cancer epigenetics and chromatin regulation
- Cancer genomics, mutational signatures, and clonal evolution
- Targeted therapy and mechanisms of drug resistance
- Cancer stem cells and cellular plasticity
- Microbiome and cancer