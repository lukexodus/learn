## Nuclear Receptors


### Overview

Nuclear receptors (NRs) are a superfamily of ligand-regulated transcription factors that directly couple small lipophilic signals to changes in gene expression. The human genome encodes 48 nuclear receptors (49 in mouse, 47 in rat; counts vary slightly by classification). Their ligands include steroid hormones, thyroid hormone, retinoids, vitamin D, bile acids, oxysterols, fatty acids, heme, and many xenobiotics. Because these ligands cross the plasma membrane, NRs act as intracellular sensors: ligand binding changes receptor conformation, alters the set of coregulator proteins recruited, and ultimately modulates transcription of target genes.

NRs regulate development, reproduction, metabolism, circadian rhythm, inflammation, and detoxification. They are also among the most successful drug target families, accounting for a substantial share of approved small-molecule drugs.

**Key Points**

- NRs share a modular domain architecture: a variable N-terminal domain (A/B, containing activation function AF-1), a conserved DNA-binding domain (DBD, region C), a hinge (D), and a ligand-binding domain (LBD, region E, containing AF-2). Some members also have a C-terminal F region.
- The DBD contains two zinc-coordinating modules (C4-type zinc fingers) and binds DNA response elements, typically derived from the half-site `AGGTCA` or `AGAACA`.
- The LBD forms a conserved α-helical sandwich with a ligand-binding pocket. Helix 12 (H12) repositions on ligand binding and forms the AF-2 surface for coactivator binding.
- Receptors bind DNA as homodimers, heterodimers (most often with RXR), or monomers, on direct, inverted, or everted repeats of half-sites.
- Unliganded and antagonist-bound receptors tend to recruit corepressors (NCoR, SMRT) with histone deacetylase (HDAC) activity. Agonist-bound receptors recruit coactivators (p160/SRC family, p300/CBP, Mediator) with histone acetyltransferase (HAT) activity.
- Ligand-regulated NRs are drug targets (glucocorticoids, estrogen receptor modulators, PPAR agonists, antiandrogens, retinoids), and the "orphan" NRs have expanded the set of candidate targets.

### Classification

#### Evolutionary Subfamilies

NRs are grouped into seven subfamilies (NR0–NR6) by sequence phylogeny, following the unified nomenclature (NR + subfamily + group + member).

| Subfamily | Representative members | Notes |
| --- | --- | --- |
| NR1 | TRα/β (NR1A), RARα/β/γ (NR1B), PPARα/δ/γ (NR1C), Rev-Erbα/β (NR1D), RORα/β/γ (NR1F), LXRα/β (NR1H), FXR (NR1H4), VDR (NR1I1), PXR (NR1I2), CAR (NR1I3) | Many heterodimerize with RXR |
| NR2 | HNF4α/γ (NR2A), RXRα/β/γ (NR2B), TR2/TR4 (NR2C), TLX (NR2E), COUP-TF (NR2F) | RXR is the central heterodimer partner |
| NR3 | ERα/β (NR3A), ERRα/β/γ (NR3B), GR (NR3C1), MR (NR3C2), PR (NR3C3), AR (NR3C4) | Classical steroid receptors |
| NR4 | Nur77 (NR4A1), Nurr1 (NR4A2), NOR1 (NR4A3) | Immediate early genes; bind as monomers or dimers |
| NR5 | SF-1 (NR5A1), LRH-1 (NR5A2) | Bind phospholipids; bind DNA as monomers |
| NR6 | GCNF (NR6A1) | Germ cell development |
| NR0 | DAX-1 (NR0B1), SHP (NR0B2) | Lack a canonical DBD; act as corepressors |

#### Functional Classification by Mechanism

| Class | Examples | Location without ligand | DNA binding | Typical response element |
| --- | --- | --- | --- | --- |
| Type I (steroid receptors) | GR, AR, MR, PR, ER | Cytoplasm (GR, AR, MR, PR; bound to chaperones) or nucleus (ER) | Homodimers | Inverted repeats (palindromes) separated by 3 bp (IR3) |
| Type II (RXR heterodimers) | TR, RAR, VDR, PPAR, LXR, FXR | Nucleus, already bound to DNA with corepressors | Heterodimers with RXR | Direct repeats (DR1, DR3, DR4, DR5) |
| Type III | HNF4, RXR homodimers, COUP-TF | Nucleus | Homodimers | Direct repeats |
| Type IV | SF-1, NGFI-B (Nur77), ERR, LRH-1 | Nucleus | Monomers or dimers | Single extended half-site |

The classification is a useful simplification, and some receptors cross categories (for example, ER is nuclear in the unliganded state, and GR/AR can bind DNA as part of more complex assemblies).

#### Ligand Dependence

- **Endocrine receptors:** high-affinity binding (nM to pM) to hormones delivered by blood (cortisol, estradiol, thyroxine).
- **Adopted orphan receptors:** receptors originally discovered without known ligands and later paired with metabolite ligands of lower affinity (µM range), including fatty acids for PPARs, oxysterols for LXRs, and bile acids for FXR. These act more as metabolic sensors than as classical hormone receptors.
- **Orphan receptors:** no accepted physiological ligand (for example, some members of NR2F, NR4A, and NR0B). Some may be constitutively active or regulated by posttranslational modification or coregulators.

### Domain Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="100%" role="img" aria-label="Nuclear receptor domain architecture (svg_diagram)">
<title>Nuclear Receptor Domain Architecture (svg_diagram)</title>
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="17" font-weight="bold" fill="#111111">Nuclear Receptor Domain Architecture (svg_diagram)</text>
<rect x="40" y="70" width="170" height="60" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="125" y="97" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">A/B</text>
<text x="125" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">N-terminal, AF-1</text>
<rect x="210" y="70" width="140" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="280" y="97" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">C (DBD)</text>
<text x="280" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">2 zinc fingers</text>
<rect x="350" y="70" width="80" height="60" rx="6" fill="#e5e7eb" stroke="#6b7280" />
<text x="390" y="97" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">D</text>
<text x="390" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Hinge, NLS</text>
<rect x="430" y="70" width="320" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="590" y="97" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">E (LBD)</text>
<text x="590" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Ligand pocket, dimerization, AF-2 (H12)</text>
<rect x="750" y="70" width="110" height="60" rx="6" fill="#f3e8ff" stroke="#6b21a8" />
<text x="805" y="97" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">F</text>
<text x="805" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Variable, C-term</text>
<line x1="40" y1="160" x2="860" y2="160" stroke="#333333" stroke-width="2" />
<text x="40" y="180" font-family="sans-serif" font-size="12" fill="#111111">N-terminus</text>
<text x="860" y="180" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">C-terminus</text>
<text x="125" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Ligand-independent</text>
<text x="125" y="231" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">transactivation;</text>
<text x="125" y="247" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">many phosphorylation sites</text>
<text x="280" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">P-box: response</text>
<text x="280" y="231" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">element recognition;</text>
<text x="280" y="247" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">D-box: dimerization</text>
<text x="590" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">12 helices (H1 to H12), β-sheet;</text>
<text x="590" y="231" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">binds ligand, chaperones,</text>
<text x="590" y="247" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">coactivators and corepressors</text>
<text x="450" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Domain lengths are schematic and vary between receptors.</text>
</svg>

#### N-Terminal Domain (A/B)

The A/B region is the most variable in length and sequence. It carries the ligand-independent activation function AF-1, which is typically intrinsically disordered and is a major site for phosphorylation by kinases such as MAPK and CDKs. In GR and AR, the N-terminal domain provides a large share of transcriptional activity. Alternative promoters and translation start sites produce isoforms with different N-termini (for example, PPARγ1 versus PPARγ2, and ER-α66 versus ER-α46).

#### DNA-Binding Domain (C)

The DBD is about 70 residues and is the most conserved region. It has two C4 zinc fingers, each coordinating one Zn²⁺ ion with four cysteines.

- The **recognition helix** of the first finger inserts into the major groove and reads the half-site. The **P-box** at its base determines the specificity: a `EGCKG` P-box favors `AGGTCA`-type sites (ER, and others), whereas a `GSCKV` P-box favors `AGAACA`-type sites (GR, AR, MR, PR).
- The **D-box** of the second finger contributes to dimerization.
- A C-terminal extension (CTE) in monomeric receptors contacts the 5′ flank of the half-site and enhances specificity.

#### Hinge (D)

The hinge is flexible, contains a nuclear localization signal (NLS) in many receptors, and can be a site of acetylation and other modifications. It affects corepressor binding in some receptors (for example, TR and RAR).

#### Ligand-Binding Domain (E)

The LBD is roughly 250 residues folded into twelve α-helices (H1–H12) arranged as a three-layer antiparallel "helical sandwich", plus a short β-sheet. It performs several functions:

- **Ligand binding** in a hydrophobic pocket formed by H3, H5, H6, H7, H11, and H12.
- **Dimerization** through helices H9–H10 and the loop between H8 and H9 (stronger in heterodimers with RXR).
- **AF-2 formation.** In the agonist-bound state, H12 packs against the core and creates a hydrophobic groove with H3, H4, and H5 that binds the LxxLL (NR box) motif of coactivators.
- **Corepressor binding.** In the unliganded or antagonist-bound state, a longer extended helix motif (the CoRNR box, consensus `LXXI/HIXXXI/L`) binds in a similar groove when H12 is displaced.

### Mechanism of Action

#### Ligand Binding and the Mouse-Trap Model

Binding of an agonist rearranges the LBD. Helix 12 swings from an extended or exposed position to a closed position that caps the ligand pocket (the "mouse-trap" or "spring-loaded" mechanism). This creates the AF-2 coactivator surface and eliminates the corepressor-binding conformation. Partial agonists, antagonists, and selective modulators stabilize alternative H12 positions. For example, the antiestrogen tamoxifen's active metabolite (4-hydroxytamoxifen) has a bulky side chain that displaces H12 into the coactivator groove and prevents coactivator binding.

```mermaid
flowchart TD
    A["Ligand diffuses across plasma membrane"] --> B{"Receptor type"}
    B -->|"Type I (e.g. GR, AR)"| C["Cytoplasmic receptor bound to HSP90 / HSP70 / immunophilins"]
    C -->|"Ligand binding releases chaperones"| D["Conformational change, dimerization, NLS exposure"]
    D --> E["Nuclear import (importins)"]
    E --> F["Binds palindromic HRE as homodimer"]
    B -->|"Type II (e.g. TR, RAR, PPAR)"| G["RXR heterodimer already on DNA with corepressors (NCoR/SMRT-HDAC3)"]
    G -->|"Ligand binding, H12 repositioning"| H["Corepressor release"]
    H --> I["Coactivator recruitment (SRC, p300/CBP, Mediator)"]
    F --> I
    I --> J["Histone acetylation, chromatin remodeling, Pol II recruitment"]
    J --> K["Target gene transcription"]
```

#### Type I Receptor Pathway (Steroid Receptors)

1. In the absence of ligand, GR, AR, MR, and PR are held in the cytoplasm in a complex with chaperones (HSP90, HSP70, p23, and immunophilins such as FKBP51/FKBP52). The chaperone complex keeps the LBD in a ligand-receptive conformation. ERs are mainly nuclear but are also chaperone-associated.
2. Ligand binding triggers an exchange of immunophilins (FKBP51 to FKBP52 in GR), exposure of nuclear localization signals, and release from HSP90.
3. Receptors dimerize and are imported through importin-α/β and the nuclear pore.
4. The homodimer binds hormone response elements (HREs) such as the glucocorticoid response element `GGTACAnnnTGTTCT` (a palindromic arrangement of two half-sites separated by 3 bp).
5. Coactivators and chromatin remodelers are recruited, leading to transcription.

#### Type II Receptor Pathway (RXR Heterodimers)

1. Heterodimers (TR/RXR, RAR/RXR, VDR/RXR, PPAR/RXR, LXR/RXR, FXR/RXR) are often already bound to DNA in the nucleus, in association with NCoR/SMRT and HDAC3. This repressed state is called active repression.
2. Ligand binding to the partner receptor triggers corepressor release and coactivator recruitment.
3. Transcription increases. Depending on the receptor pair, the heterodimer may be **permissive** (activated by ligands for either partner, as with PPAR/RXR, LXR/RXR, and FXR/RXR), **conditionally permissive** (RXR ligand activates only when the partner is liganded, as with RAR/RXR), or **non-permissive** (RXR ligand alone is ineffective, as with TR/RXR and VDR/RXR). [Inference: classification of some pairs can vary between cell types and experimental conditions.]

#### The "Direct Repeat" Rule for Spacing

For RXR heterodimers, the spacing between two half-sites `AGGTCA` determines which receptor binds (Kurokawa's "1–5 rule").

| Element | Spacing | Primary heterodimer | Example target |
| --- | --- | --- | --- |
| DR1 | 1 bp | PPAR/RXR, RXR homodimer | Fatty acid oxidation genes (*ACOX1*) |
| DR2 | 2 bp | RAR/RXR (lower affinity) | Certain retinoid-responsive genes |
| DR3 | 3 bp | VDR/RXR | *CYP24A1*, osteocalcin |
| DR4 | 4 bp | TR/RXR, LXR/RXR, CAR/RXR | *SREBF1*, *ABCA1* (LXRE) |
| DR5 | 5 bp | RAR/RXR | *RARB* |

#### Transcriptional Repression and Transrepression

NRs can also decrease transcription:

- **Active repression by unliganded type II receptors** through corepressor complexes at positive response elements.
- **Negative response elements (nGREs, nTREs)** where the liganded receptor recruits corepressors.
- **Tethered transrepression (tethering).** Ligand-bound GR, for example, interacts with other transcription factors such as NF-κB and AP-1 without binding DNA directly and interferes with their activity. This is a major component of the anti-inflammatory action of glucocorticoids. Details differ between genes and cell types and remain under active investigation.

### Coregulators and Chromatin

| Class | Examples | Function |
| --- | --- | --- |
| p160 coactivators | SRC-1 (NCOA1), SRC-2/TIF2 (NCOA2), SRC-3/AIB1 (NCOA3) | Bind AF-2 through LxxLL motifs; recruit p300/CBP and CARM1 |
| Acetyltransferases | p300, CBP, PCAF | Acetylate histones and non-histone proteins |
| Arginine methyltransferases | CARM1 (PRMT4), PRMT1 | Methylate histone H3 and coactivators |
| Mediator complex | MED1 (TRAP220/DRIP205) and others | Bridges NR to RNA polymerase II machinery; MED1 contains LxxLL motifs |
| SWI/SNF remodelers | BRG1/BRM | ATP-dependent nucleosome remodeling |
| Corepressors | NCoR1, SMRT (NCoR2) | Scaffold HDAC3 and other repressive complexes |
| Other | PGC-1α (PPARGC1A), RIP140 (NRIP1) | PGC-1α coactivates PPARs, ERRs, and others in metabolism; RIP140 is a ligand-dependent corepressor |

Pioneer factors (for example, FOXA1 for ER and AR; GATA3 and others) open chromatin and create accessible sites that define the cell-type-specific NR cistrome. Genome-wide studies (ChIP-seq) show that most NR binding sites lie at distal enhancers rather than promoters, and that the cistrome differs between tissues for the same receptor.

### Major Receptor Families

#### Glucocorticoid Receptor (GR, NR3C1)

- Ligands: cortisol (human), corticosterone (rodents), and synthetic glucocorticoids (dexamethasone, prednisolone).
- Functions: stress response, gluconeogenesis, anti-inflammatory and immunosuppressive effects, and metabolic regulation.
- Isoforms: GRα is the active hormone-binding receptor. GRβ arises from alternative splicing, does not bind glucocorticoids, and is reported to act as a dominant-negative regulator in some contexts.
- Mechanism highlights: DNA-binding-dependent transactivation (for example, of *FKBP5*, *PCK1*, *TSC22D3/GILZ*) and tethering-based transrepression of pro-inflammatory genes.
- Clinical relevance: glucocorticoid therapy and Cushing's syndrome; glucocorticoid resistance; adverse effects of chronic therapy such as osteoporosis, hyperglycemia, and myopathy.

#### Mineralocorticoid Receptor (MR, NR3C2)

Binds aldosterone and cortisol with similar affinity. In aldosterone target tissues (kidney distal nephron), the enzyme 11β-hydroxysteroid dehydrogenase type 2 (11β-HSD2) converts cortisol to inactive cortisone, which protects MR from cortisol and allows aldosterone selectivity. MR regulates sodium reabsorption and blood pressure. Spironolactone and eplerenone are MR antagonists.

#### Androgen Receptor (AR, NR3C4)

- Ligands: testosterone and the more potent 5α-dihydrotestosterone (DHT), formed by 5α-reductase.
- Functions: male sexual differentiation, spermatogenesis, muscle and bone anabolism, and prostate growth.
- Disease: loss-of-function mutations cause androgen insensitivity syndrome. In prostate cancer, AR signaling drives tumor growth, and progression to castration-resistant disease often involves AR amplification, point mutations (for example, T878A, F877L), and splice variants lacking the LBD (for example, AR-V7).
- Drugs: androgen deprivation therapy; AR antagonists (flutamide, bicalutamide, enzalutamide, apalutamide, darolutamide); CYP17A1 inhibitors (abiraterone).

#### Estrogen Receptors (ERα, NR3A1; ERβ, NR3A2)

- Ligands: estradiol (strongest), estrone, estriol, and phytoestrogens.
- Functions: reproductive development and function, bone density, cardiovascular and neural effects.
- Action modes: classical genomic signaling (direct binding to estrogen response elements, EREs, `GGTCAnnnTGACC`), tethered signaling through AP-1 and SP1, ligand-independent activation through growth factor kinases, and rapid, non-genomic effects through membrane-associated receptor pools and GPER (GPR30, a G-protein-coupled receptor). The physiological weight of non-genomic signaling continues to be studied.
- Disease and drugs: ERα-positive breast cancer is treated with selective ER modulators (SERMs, such as tamoxifen and raloxifene), selective ER degraders (SERDs, such as fulvestrant and newer oral agents like elacestrant), and aromatase inhibitors that reduce estrogen synthesis. Activating *ESR1* LBD mutations (for example, Y537S, D538G) are a common mechanism of acquired resistance to aromatase inhibitors.

#### Progesterone Receptor (PR, NR3C3)

Isoforms PR-A and PR-B (from alternative promoters) have different transcriptional properties. PR is essential for uterine and mammary gland function. Mifepristone is a PR (and GR) antagonist, and selective PR modulators such as ulipristal are used clinically.

#### Thyroid Hormone Receptors (TRα, NR1A1; TRβ, NR1A2)

- Ligand: triiodothyronine (T3), the active form generated from thyroxine (T4) by deiodinases.
- TR/RXR heterodimers bind DR4 elements and actively repress target genes without ligand.
- Isoform roles: TRα is prominent in heart, bone, and brain; TRβ is prominent in liver and in pituitary feedback regulation.
- Disease: resistance to thyroid hormone (RTH) arises from dominant-negative *THRB* mutations in the LBD. Thyromimetics that favor TRβ (for example, resmetirom) are used for liver-targeted therapy of metabolic dysfunction-associated steatohepatitis.

#### Retinoid Receptors (RARs and RXRs)

- RARs (α, β, γ) bind all-trans retinoic acid (ATRA) and 9-cis retinoic acid. RXRs (α, β, γ) bind 9-cis retinoic acid and other ligands such as docosahexaenoic acid (DHA) in some contexts.
- RXR is the obligate or preferred heterodimer partner of many NRs, giving it a central position in the superfamily.
- Functions: embryonic patterning (*HOX* genes), differentiation, vision, and epithelial maintenance.
- Clinical relevance: ATRA drives differentiation in acute promyelocytic leukemia (APL), which involves the PML-RARα fusion protein. Bexarotene is an RXR agonist used in cutaneous T-cell lymphoma. Retinoids are teratogenic, which is a major safety consideration.

#### Vitamin D Receptor (VDR, NR1I1)

Binds 1α,25-dihydroxyvitamin D₃ (calcitriol) and heterodimerizes with RXR on DR3-type elements. VDR regulates calcium and phosphate homeostasis, bone metabolism, and immune function. Mutations in VDR cause hereditary vitamin D-resistant rickets type II. VDR also binds the secondary bile acid lithocholic acid.

#### Peroxisome Proliferator-Activated Receptors (PPARs)

| Receptor | Main tissues | Endogenous ligands (examples) | Synthetic agonists | Principal effects |
| --- | --- | --- | --- | --- |
| PPARα (NR1C1) | Liver, heart, kidney, brown fat | Fatty acids, eicosanoids | Fibrates (fenofibrate, gemfibrozil), pemafibrate | Fatty acid oxidation, triglyceride lowering |
| PPARδ/β (NR1C2) | Ubiquitous, muscle | Fatty acids, prostacyclin | GW501516 (research), seladelpar | Fatty acid oxidation, endurance phenotype |
| PPARγ (NR1C3) | Adipose, macrophages, colon | Fatty acid derivatives, 15d-PGJ₂ (reported) | Thiazolidinediones (pioglitazone, rosiglitazone) | Adipogenesis, insulin sensitization, lipid storage |

PPARγ is the master regulator of adipocyte differentiation. Thiazolidinediones improve insulin sensitivity but are associated with weight gain, fluid retention, and (for some members) fracture and cardiovascular concerns. Regulatory status varies by country.

#### Liver X Receptors (LXRα, NR1H3; LXRβ, NR1H2)

Sense oxysterols and intermediates of cholesterol synthesis (for example, desmosterol). LXRs induce genes of reverse cholesterol transport (*ABCA1*, *ABCG1*, *APOE*) and also induce lipogenic genes through SREBP-1c (*SREBF1*), which has made systemic LXR agonists difficult to develop because of hypertriglyceridemia and hepatic steatosis.

#### Farnesoid X Receptor (FXR, NR1H4)

Binds bile acids (chenodeoxycholic acid is the most potent natural ligand). FXR represses bile acid synthesis through SHP (NR0B2) and CYP7A1 repression, induces bile acid transporters, and in intestine induces FGF19 (FGF15 in mice). Obeticholic acid, an FXR agonist, has been used in primary biliary cholangitis, and its use has been constrained by safety findings and regulatory actions in some regions.

#### Xenobiotic Sensors: PXR and CAR

PXR (NR1I2) and CAR (NR1I3) bind a structurally diverse array of drugs and environmental chemicals and induce genes of drug metabolism (*CYP3A4*, *CYP2B6*, *UGT1A1*) and transport (*ABCB1*). PXR has a large, flexible ligand pocket. This is the basis of many drug–drug interactions (for example, rifampicin and St. John's wort induce CYP3A4 through PXR). CAR shows high constitutive activity and is regulated partly through indirect activation involving dephosphorylation and nuclear translocation (for example, phenobarbital acting through EGFR signaling inhibition).

#### Circadian and Heme-Sensing Receptors: REV-ERB and ROR

REV-ERBα/β (NR1D1/2) bind heme and lack the H12 AF-2 helix, so they function as constitutive repressors recruiting NCoR–HDAC3. RORα/β/γ bind sterols (for example, hydroxycholesterols) and activate transcription at ROR response elements (RORE) that overlap those recognized by REV-ERBs. Together they form a core feedback loop of the mammalian circadian clock, regulating *BMAL1* (*ARNTL*) and metabolic genes. RORγt is required for Th17 cell differentiation.

#### Hepatocyte Nuclear Factor 4 (HNF4α, NR2A1) and Others

HNF4α binds DR1 elements as a homodimer and controls hepatic and pancreatic β-cell gene programs. Mutations cause maturity-onset diabetes of the young type 1 (MODY1). Other notable members include SF-1 (adrenal and gonadal development), LRH-1 (bile acid and cholesterol metabolism), ERRα/γ (mitochondrial biogenesis and oxidative metabolism, with PGC-1α), Nur77 family (immediate early response, T-cell apoptosis, stress response), and COUP-TFs (neural development).

### Regulation of Nuclear Receptor Activity

- **Posttranslational modifications:** phosphorylation (altering AF-1 and coregulator binding), acetylation (for example, ER, AR, PPARγ), SUMOylation (often repressive; for PPARγ and GR it contributes to transrepression), ubiquitination and proteasomal degradation (ligand-induced turnover of ER and GR, targeted by SERDs), and O-GlcNAcylation.
- **Ligand availability:** controlled by synthesis, carrier proteins (SHBG, CBG, transthyretin), local metabolism (for example, 5α-reductase for testosterone; 11β-HSD1/2 for cortisol; deiodinases for thyroid hormone), and efflux.
- **Coregulator expression and stoichiometry:** cell-specific levels of coactivators and corepressors determine whether a given ligand is an agonist or antagonist in a given tissue (the basis of SERM tissue selectivity).
- **Chromatin context and pioneer factors:** define accessible binding sites.
- **Receptor expression:** controlled transcriptionally (autoregulation of ER, PR, and TR), through alternative splicing, and through microRNAs.
- **Cross-talk with other signaling pathways:** kinase cascades (MAPK, PI3K–Akt, PKA) phosphorylate receptors and coregulators. NRs also interact with NF-κB, AP-1, Wnt/β-catenin, and Notch signaling.

### Pharmacology

#### Ligand Types

| Ligand class | Effect on receptor | Examples |
| --- | --- | --- |
| Full agonist | Stabilizes active H12 position; strong coactivator recruitment | Dexamethasone (GR), estradiol (ER), rosiglitazone (PPARγ) |
| Partial agonist | Submaximal coactivator recruitment | Some selective PPARγ modulators |
| Antagonist (competitive) | Binds pocket but does not support coactivator binding | Mifepristone (PR/GR), bicalutamide (AR) |
| Selective receptor modulator | Agonist in some tissues, antagonist in others | Tamoxifen, raloxifene (SERMs) |
| Selective degrader | Promotes receptor degradation | Fulvestrant, newer oral SERDs |
| Inverse agonist | Reduces constitutive activity (for example, by recruiting corepressors) | Investigational compounds for ROR and ERR |
| Allosteric or coregulator-binding inhibitors | Block AF-2 or other sites | Experimental |

#### Ligand Binding Affinity and Occupancy

For a simple one-site binding model, the fraction of receptor occupied by a ligand is

$$\theta = \frac{[L]}{K_d + [L]}$$

where $[L]$ is the free ligand concentration and $K_d$ is the dissociation constant. The transcriptional response typically follows a sigmoidal dose–response relationship that is described by an EC₅₀ and a Hill coefficient. Because of amplification downstream of receptor binding (for example, a small fraction of occupied receptors can produce a near-maximal response, called "spare receptors"), the EC₅₀ for a functional response is often lower than the $K_d$ for binding.

**Example: Estimating receptor occupancy**

Suppose a receptor has $K_d = 2\,\text{nM}$ for a hormone. At free hormone concentrations of 0.5, 2, and 10 nM:

| $[L]$ (nM) | $\theta = [L]/(K_d + [L])$ |
| --- | --- |
| 0.5 | $0.5 / 2.5 = 0.20$ |
| 2 | $2 / 4 = 0.50$ |
| 10 | $10 / 12 = 0.83$ |

Only the free (unbound to carrier protein) concentration is available for receptor binding. For steroids and thyroid hormone, which are largely bound to plasma carriers, free fractions are typically a small percentage of total circulating hormone.

### Nuclear Receptor-Related Diseases

| Disease or condition | Receptor | Mechanism |
| --- | --- | --- |
| Hormone-dependent breast cancer | ERα | Estrogen-driven proliferation; *ESR1* LBD mutations cause endocrine therapy resistance |
| Prostate cancer | AR | Androgen-driven growth; amplification, mutation, and splice variants in castration resistance |
| Acute promyelocytic leukemia | RARα | PML-RARα fusion blocks differentiation; ATRA and arsenic trioxide induce degradation and differentiation |
| Androgen insensitivity syndrome | AR | Loss-of-function mutations |
| Resistance to thyroid hormone | TRβ | Dominant-negative mutants |
| Familial partial lipodystrophy type 3 | PPARγ | Dominant-negative or loss-of-function mutations |
| MODY1 | HNF4α | Loss-of-function mutations |
| Vitamin D-resistant rickets type II | VDR | DBD or LBD mutations |
| Cholestatic liver disease | FXR (target) | Bile acid homeostasis; FXR agonists as therapy |
| Metabolic dysfunction-associated steatotic liver disease | PPARs, FXR, TRβ, LXR | Lipid and glucose regulation; multiple agonists in development or approved |
| Glucocorticoid resistance | GR | Receptor mutations, altered isoform ratios, or coregulator changes; multifactorial |

### Experimental Methods

| Method | Application | Notes |
| --- | --- | --- |
| Luciferase reporter assay | Measures transactivation by ligands on a response element | Often performed with a co-transfected receptor and a normalization reporter (for example, Renilla) |
| Electrophoretic mobility shift assay (EMSA) | Receptor–DNA binding, spacing preferences | Supershift with antibodies to confirm receptor identity |
| ChIP-seq / CUT&RUN / CUT&Tag | Genome-wide receptor binding (cistrome) | Often paired with histone marks (H3K27ac, H3K4me1) |
| RNA-seq | Ligand-regulated transcriptome | Time-course designs distinguish primary from secondary targets |
| Coactivator recruitment assays (TR-FRET, AlphaScreen, fluorescence polarization with LxxLL peptides) | Ligand-dependent coregulator binding | High-throughput screening format |
| Hydrogen-deuterium exchange MS, X-ray crystallography, cryo-EM | LBD dynamics, ligand pose, full-length receptor architecture | Full-length multi-domain complexes remain challenging |
| Radioligand binding | $K_d$ and $B_{max}$ | Uses tritiated ligands |
| Cell-based degradation assays | SERD and PROTAC activity | Western blot or reporter-based |
| Conditional knockouts (Cre-lox) | Tissue-specific functions | Global knockouts of some NRs are embryonically lethal |

### Worked Example: Dose–Response Fit for a Ligand-Dependent Reporter

A luciferase reporter assay for a type II receptor gives normalized activation across a range of ligand concentrations. The data are fitted with a four-parameter logistic (Hill) function:

$$y = y_{min} + \frac{y_{max} - y_{min}}{1 + \left(\dfrac{EC_{50}}{[L]}\right)^{n}}$$

```python
import numpy as np
from scipy.optimize import curve_fit

def hill(L, ymin, ymax, ec50, n):
    return ymin + (ymax - ymin) / (1.0 + (ec50 / L) ** n)

# Illustrative synthetic data (ligand in nM, fold activation)
L = np.array([0.01, 0.03, 0.1, 0.3, 1, 3, 10, 30, 100])
y = np.array([1.0, 1.1, 1.6, 3.4, 7.8, 11.5, 13.0, 13.4, 13.5])

p0 = [1.0, 13.0, 1.0, 1.0]
popt, pcov = curve_fit(hill, L, y, p0=p0, maxfev=10000)
ymin, ymax, ec50, n = popt
print(f"ymin = {ymin:.2f}, ymax = {ymax:.2f}, EC50 = {ec50:.2f} nM, Hill n = {n:.2f}")
```

**Output**

The fitted values depend on the data and fitting routine. For the illustrative data above, one would expect a baseline near 1, a plateau near 13 to 14, an EC₅₀ on the order of 0.5 to 1 nM, and a Hill coefficient near 1. Rerun the code to obtain exact values.

**Interpretation notes**

- A Hill coefficient near 1 suggests no strong cooperativity in the reporter response. Values above 1 can reflect cooperative coactivator recruitment or signal amplification, and are not by themselves proof of receptor cooperativity.
- A partial agonist would show a lower $y_{max}$ than a reference full agonist. A competitive antagonist shifts the agonist curve rightward in a Schild analysis without reducing $y_{max}$.
- Compare compounds using fold activation relative to a reference agonist at saturating concentration, and include cell viability controls to avoid false negatives caused by cytotoxicity.

### Conclusion

Nuclear receptors translate lipophilic chemical signals into transcriptional programs through a conserved architecture: a DBD that selects response elements, and an LBD whose ligand-dependent conformational state, especially the position of helix 12, determines whether corepressors or coactivators are recruited. Steroid receptors act mainly as ligand-activated homodimers released from chaperone complexes, whereas RXR heterodimers often sit on DNA as repressors and switch to activators when liganded. Receptor function is shaped by coregulators, chromatin context, posttranslational modifications, and cross-talk with kinase pathways, which together explain tissue-specific and gene-specific responses to the same ligand. Their central role in endocrinology, metabolism, immunity, and cancer has made them a rich source of drug targets, with SERMs, SERDs, glucocorticoids, antiandrogens, PPAR agonists, retinoids, and thyromimetics as established examples. Specific isoform behaviors, drug indications, regulatory status, and quantitative parameters vary by tissue, species, and experimental context.

**Related Topics**

- Steroid hormone biosynthesis and transport
- Thyroid hormone metabolism and action
- Chromatin remodeling and histone modifications
- Transcription factor DNA recognition and zinc finger proteins
- Coactivator and corepressor complexes
- Retinoid signaling and embryonic patterning
- Lipid sensing and metabolic regulation by PPARs, LXR, and FXR
- Xenobiotic metabolism and drug–drug interactions
- Endocrine therapy resistance in cancer
- Circadian clock regulation
- Targeted protein degradation (SERDs and PROTACs)