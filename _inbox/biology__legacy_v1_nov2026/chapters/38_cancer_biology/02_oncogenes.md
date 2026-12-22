## Oncogenes


### Scope and Definitions

An **oncogene** is a gene whose gain of function, through mutation, amplification, translocation, or altered regulation, promotes malignant behavior. Its normal cellular counterpart is a **proto-oncogene**, which encodes a protein that participates in regulated growth, survival, differentiation, or metabolism. Oncogene activation is typically **dominant at the cellular level**, so a single altered allele can be sufficient to change cell behavior. Mutation frequencies, percentages, and drug approval statuses below are approximate and vary by tumor type, cohort, and jurisdiction.

| Term | Definition |
| --- | --- |
| **Proto-oncogene** | Normal gene that regulates cell proliferation, survival, or differentiation |
| **Oncogene** | Activated or deregulated version of a proto-oncogene that contributes to cancer |
| **Viral oncogene (v-onc)** | Oncogene carried by a transforming virus, often captured from a host proto-oncogene |
| **Cellular oncogene (c-onc)** | Proto-oncogene in the host genome |
| **Gain-of-function mutation** | Mutation increasing the activity, stability, or expression of a gene product |
| **Driver mutation** | Somatic alteration conferring a selective growth advantage |
| **Oncogene addiction** | Dependence of a tumor on a single activated oncogene or pathway for survival |
| **Oncogene-induced senescence (OIS)** | Stable growth arrest triggered by aberrant oncogene activation |
| **Oncogenic stress** | Replication and metabolic stress resulting from deregulated oncogene signaling |
| **Cooperation** | Requirement for more than one lesion (for example, an oncogene plus loss of a tumor suppressor) for full transformation |

**Key Points**

- Oncogenes act as accelerators of cell proliferation and survival, in contrast to tumor suppressors, which act as brakes.
- Activation mechanisms include point mutation, gene amplification, chromosomal translocation, insertional mutagenesis, and loss of upstream regulation.
- Most oncogene products are components of growth factor signaling pathways, transcriptional programs, or survival machinery.
- Oncogenes alone are usually insufficient for malignant transformation, and cooperation with other lesions is typical.
- Oncogenic proteins are the targets of many modern precision therapies, though resistance is common.

### Historical Development

| Year | Discovery | Significance |
| --- | --- | --- |
| 1910–1911 | Peyton Rous transmits sarcoma in chickens with cell-free filtrate | First evidence of a transmissible tumor agent (Rous sarcoma virus, RSV) |
| 1970 | *v-src* identified as the transforming gene of RSV | First viral oncogene |
| 1970 | Reverse transcriptase discovered (Temin; Baltimore) | Explained retroviral replication |
| 1976 | Bishop and Varmus show *v-src* has a normal cellular homolog (*c-src*) in avian and other genomes | Concept of the proto-oncogene; Nobel Prize in 1989 |
| 1979 | Gene transfer (transfection) of tumor DNA transforms NIH 3T3 cells | Demonstrated that cellular genes can be oncogenic |
| 1982 | *HRAS* point mutation identified in human bladder carcinoma (Weinberg, Barbacid, Wigler laboratories) | First human oncogene activated by a single-base change |
| 1982 | *MYC* linked to the t(8;14) translocation in Burkitt lymphoma | Translocation as a mechanism of activation |
| 1983 | *Sis* (viral oncogene) found to be derived from PDGF B-chain | Linked oncogenes to growth factors |
| 1984 | *erbB* found to derive from the EGF receptor | Linked oncogenes to receptor tyrosine kinases |
| 1985 | Ras-Myc cooperation in transformation of primary cells (Land, Parada, Weinberg) | Multi-hit model of transformation |
| 1986–1987 | *BCR-ABL* fusion characterized in chronic myeloid leukemia (Philadelphia chromosome) | Chimeric oncoprotein |
| 2001 | Imatinib approved for CML | Proof of principle for oncogene-targeted therapy |
| 2002 | *BRAF* mutations identified in human cancers (Davies and colleagues) | Led to BRAF inhibitors |
| 2004 | *EGFR* kinase domain mutations found in lung adenocarcinoma responsive to gefitinib | Genotype-guided therapy |
| 2021 | Sotorasib approved for *KRAS* G12C-mutant non-small cell lung cancer | First direct KRAS inhibitor approved |

### Classes of Oncogene Products

Oncogene proteins can be organized by their position in signaling or regulatory pathways.

| Class | Normal function | Representative oncogenes |
| --- | --- | --- |
| **Growth factors** | Extracellular mitogens | *PDGFB* (*SIS*), *FGF3*, *WNT1*, *VEGF* |
| **Growth factor receptors** (receptor tyrosine kinases) | Ligand-activated kinases | *EGFR*, *ERBB2* (HER2), *MET*, *KIT*, *RET*, *ALK*, *FLT3*, *PDGFRA* |
| **Non-receptor tyrosine kinases** | Intracellular signal transduction | *SRC*, *ABL1*, *JAK2* |
| **Small GTPases** | Molecular switches cycling between GTP-bound (active) and GDP-bound (inactive) states | *KRAS*, *HRAS*, *NRAS*, *RAC1*, *RHOA* |
| **Serine/threonine kinases** | MAPK and other cascades | *BRAF*, *RAF1*, *AKT1*, *CDK4* |
| **Lipid kinases** | Phosphoinositide signaling | *PIK3CA* |
| **Transcription factors** | Regulate gene expression | *MYC* family (*MYC*, *MYCN*, *MYCL*), *FOS*, *JUN*, *ETS* family, *GLI1*, *TAL1*, *NOTCH1* (receptor with transcriptional effector) |
| **Apoptosis regulators** | Control cell death | *BCL2*, *MCL1* |
| **Cell cycle regulators** | Control cycle progression | *CCND1* (cyclin D1), *CCNE1*, *CDK4*, *CDK6* |
| **Metabolic enzymes** | Alter metabolism | *IDH1*, *IDH2* (neomorphic), *PKM2* (context-dependent role) |
| **Epigenetic regulators** | Modify chromatin | *EZH2* (gain of function in some lymphomas), *DNMT3A* (context-dependent), *H3F3A* K27M (oncohistone) |
| **Signaling adaptors and others** | Pathway modulation | *CTNNB1* (β-catenin), *YAP1*, *TERT* (promoter mutations) |

Some genes have context-dependent roles and can act as oncogenes in one tissue and tumor suppressors in another (for example, *NOTCH1* is activated in T-cell acute lymphoblastic leukemia but inactivated in some squamous carcinomas).

### Mechanisms of Oncogene Activation

```mermaid
flowchart TD
    A["Proto-oncogene"] --> B["Point mutation or small indel"]
    A --> C["Gene amplification"]
    A --> D["Chromosomal translocation"]
    A --> E["Insertional mutagenesis"]
    A --> F["Epigenetic or regulatory deregulation"]
    A --> G["Loss of negative regulation"]
    B --> H["Constitutive activity or altered substrate specificity"]
    C --> I["Protein overexpression"]
    D --> J["Fusion oncoprotein or promoter swap"]
    E --> K["Viral promoter or enhancer drives expression"]
    F --> L["Aberrant transcription"]
    G --> M["Hyperactive pathway"]
    H --> N["Oncogene"]
    I --> N
    J --> N
    K --> N
    L --> N
    M --> N
```

#### 1. Point Mutations and Small Insertions or Deletions

A single amino acid change can lock a protein in an active state or change its function.

| Gene | Common alteration | Consequence | Typical tumors |
| --- | --- | --- | --- |
| *KRAS* | G12 (G12D, G12V, G12C), G13, Q61 | Impaired GTP hydrolysis (reduced GAP sensitivity and intrinsic hydrolysis), constitutive active state | Pancreatic, colorectal, lung adenocarcinoma |
| *HRAS* | G12, G13, Q61 | Same as above | Bladder, head and neck, thyroid |
| *NRAS* | Q61, G12, G13 | Same as above | Melanoma, hematologic malignancies |
| *BRAF* | V600E | Mimics phosphorylation of the activation segment, allowing monomeric signaling independent of RAS | Melanoma, thyroid, hairy cell leukemia, colorectal |
| *EGFR* | Exon 19 deletions, L858R, exon 20 insertions | Ligand-independent kinase activation | Lung adenocarcinoma |
| *PIK3CA* | E542K, E545K (helical domain), H1047R (kinase domain) | Increased lipid kinase activity | Breast, endometrial, colorectal |
| *IDH1/2* | R132 (IDH1), R140 or R172 (IDH2) | Neomorphic activity producing 2-hydroxyglutarate | Glioma, AML, cholangiocarcinoma, chondrosarcoma |
| *KIT* | Exon 11 and 17 mutations | Constitutive kinase activity | GIST, mastocytosis |
| *FLT3* | Internal tandem duplications (ITD), tyrosine kinase domain mutations | Constitutive activation | AML |
| *JAK2* | V617F | Cytokine-independent signaling | Myeloproliferative neoplasms |
| *CTNNB1* | Exon 3 mutations at phosphorylation sites | Loss of degradation, β-catenin stabilization | Hepatocellular carcinoma, endometrial, others |
| *TERT* promoter | C228T, C250T | New ETS binding sites increase transcription | Melanoma, glioblastoma, bladder |

**Hotspot logic:** Oncogenic mutations tend to cluster at specific residues because only certain changes produce gain of function. This contrasts with tumor suppressors, where loss-of-function mutations are distributed along the gene.

#### 2. Gene Amplification

Increased copy number raises expression. Amplification can occur as **homogeneously staining regions (HSRs)** within chromosomes, or as **double minutes** and other **extrachromosomal DNA (ecDNA)** elements.

| Gene | Typical setting |
| --- | --- |
| *MYCN* | Neuroblastoma (amplification correlates with aggressive disease and is used in risk stratification) |
| *ERBB2* (HER2) | Roughly 15–20% of breast cancers, also a subset of gastric cancers |
| *EGFR* | Glioblastoma (often with the truncated EGFRvIII variant) |
| *MYC* | Many carcinomas |
| *CCND1* | Breast, esophageal, head and neck cancers |
| *MDM2* | Sarcomas (liposarcoma) |
| *CDK4* | Glioma, sarcoma |
| *MET* | Gastric cancer and acquired resistance in lung cancer |
| *FGFR1* | Breast and lung squamous carcinoma subsets |

ecDNA allows high copy number, uneven segregation to daughter cells, and rapid evolution of copy number and may contribute to tumor heterogeneity and resistance.

#### 3. Chromosomal Translocations

Translocations activate oncogenes by two principal mechanisms.

**Type A: Promoter or enhancer swapping (regulatory activation).** An intact coding sequence is placed under the control of a strong promoter or enhancer.

| Translocation | Genes | Disease |
| --- | --- | --- |
| t(8;14), t(2;8), t(8;22) | *MYC* with immunoglobulin heavy or light chain loci | Burkitt lymphoma |
| t(14;18) | *BCL2* with *IGH* | Follicular lymphoma |
| t(11;14) | *CCND1* with *IGH* | Mantle cell lymphoma |

**Type B: Fusion genes (chimeric proteins).** Two genes fuse to create a novel protein.

| Translocation or rearrangement | Fusion | Mechanism and disease |
| --- | --- | --- |
| t(9;22) (Philadelphia chromosome) | *BCR-ABL1* | Constitutively active tyrosine kinase; CML and some ALL |
| t(15;17) | *PML-RARA* | Blocks myeloid differentiation; acute promyelocytic leukemia |
| t(12;21) | *ETV6-RUNX1* | Pediatric B-ALL |
| inv(2)(p21p23) or t(2;5) | *EML4-ALK*, *NPM1-ALK* | Constitutively active ALK kinase; lung adenocarcinoma, anaplastic large cell lymphoma |
| t(11;22) | *EWSR1-FLI1* | Aberrant transcription factor; Ewing sarcoma |
| Interstitial deletion or translocation | *TMPRSS2-ERG* | Androgen-regulated promoter drives *ERG* in prostate cancer |
| Various | *NTRK* fusions | Constitutive TRK kinase activity in diverse tumors, targeted by larotrectinib and entrectinib |
| Various | *RET* fusions | Thyroid and lung cancers |

#### 4. Insertional Mutagenesis

Retroviruses lacking their own oncogene can integrate near a proto-oncogene and activate it through the viral long terminal repeat (LTR) promoter or enhancer. Examples include avian leukosis virus insertion near *c-myc* in B-cell lymphomas, and mouse mammary tumor virus (MMTV) insertion activating *Wnt1* and *Fgf3* in mouse mammary tumors. Insertional mutagenesis has also been used experimentally to identify cancer genes (for example, through transposon-based screens such as Sleeping Beauty and PiggyBac).

An adverse clinical illustration occurred in some early gene therapy trials using retroviral vectors, in which insertion near *LMO2* contributed to T-cell leukemia in a subset of patients with X-linked severe combined immunodeficiency. Vector designs have since been modified to reduce this risk.

#### 5. Epigenetic and Regulatory Deregulation

- Promoter hypomethylation or enhancer activation can increase oncogene expression.
- **Enhancer hijacking:** Structural variants relocate enhancers near oncogenes (for example, a *GATA2* enhancer repositioned to activate *EVI1* (*MECOM*) in AML with inv(3) or t(3;3)).
- **Super-enhancer formation** at oncogene loci (for example, *MYC*) is reported in several tumors.
- **TAD boundary disruption** (for example, mutations in CTCF binding sites) can permit enhancer–promoter contacts that activate oncogenes such as *PDGFRA* in some gliomas with *IDH* mutations.
- **Non-coding RNAs:** Overexpression of oncogenic microRNAs ("oncomiRs," such as *miR-21*) and long non-coding RNAs may contribute, though the functional importance varies.

#### 6. Loss of Negative Regulation and Pathway-Level Activation

An oncogenic pathway may become hyperactive through loss of regulators and not through direct mutation of the oncogene. Examples include loss of the RAS GTPase-activating protein *NF1* (hyperactive RAS), loss of *PTEN* (hyperactive PI3K signaling), and loss of *APC* or *AXIN* (stabilization of β-catenin).

### Viral Oncogenes and Tumor Viruses

| Virus | Oncogene or mechanism | Cancer |
| --- | --- | --- |
| Rous sarcoma virus | *v-src* | Chicken sarcoma |
| Simian sarcoma virus | *v-sis* | Primate sarcoma |
| Human papillomavirus (high-risk types 16 and 18) | E6 (promotes p53 degradation) and E7 (inactivates RB) | Cervical, anal, oropharyngeal cancers |
| Epstein-Barr virus | LMP1, EBNA proteins | Burkitt lymphoma, nasopharyngeal carcinoma, others |
| Kaposi sarcoma herpesvirus (KSHV/HHV-8) | Viral cyclin, v-FLIP, LANA | Kaposi sarcoma, primary effusion lymphoma |
| Hepatitis B virus | HBx protein, integration, chronic inflammation | Hepatocellular carcinoma |
| Hepatitis C virus | Chronic inflammation and indirect mechanisms | Hepatocellular carcinoma |
| Human T-cell leukemia virus type 1 | Tax, HBZ | Adult T-cell leukemia/lymphoma |
| Merkel cell polyomavirus | Large T antigen, small T antigen | Merkel cell carcinoma |

DNA tumor virus oncoproteins (HPV E6/E7, SV40 large T antigen, adenovirus E1A/E1B) often act by inactivating tumor suppressors (p53 and RB), a mechanism distinct from direct kinase activation. Viral infection is necessary but generally not sufficient for cancer, since most infected people do not develop tumors.

### Signaling Pathways Driven by Oncogenes

#### The RAS-RAF-MEK-ERK (MAPK) Pathway

RAS is a small GTPase anchored to the plasma membrane by lipid modification (farnesylation and other modifications). Receptor tyrosine kinase activation recruits adaptors (GRB2) and the guanine nucleotide exchange factor SOS, which promotes GDP-to-GTP exchange on RAS. GTP-bound RAS recruits RAF kinases (ARAF, BRAF, CRAF), which phosphorylate MEK1/2, which phosphorylate ERK1/2. ERK phosphorylates numerous substrates and drives transcription (including *FOS*, *MYC*, and *CCND1*).

- **Inactivation of RAS** requires GTPase-activating proteins (GAPs such as NF1 and RASA1) that accelerate GTP hydrolysis.
- Oncogenic RAS mutants resist GAP-stimulated hydrolysis and remain GTP-bound.
- Roughly 20–25% of human tumors carry a *RAS* mutation, with *KRAS* the most frequent isoform (the proportion varies widely: it is common in pancreatic ductal adenocarcinoma, at roughly 90% or more).
- **Isoform and allele differences:** KRAS G12C is common in lung adenocarcinoma, and KRAS G12D is common in pancreatic and colorectal cancer. Allele-specific biochemical properties influence signaling and drug sensitivity.
- **BRAF V600E** signals as a monomer, which explains the paradoxical activation seen when first-generation inhibitors act on RAS-mutant cells (inhibitor-induced RAF dimerization).

#### The PI3K-AKT-mTOR Pathway

Class I PI3K phosphorylates PIP2 to PIP3. PIP3 recruits AKT and PDK1 to the membrane, and AKT is activated by phosphorylation (T308 by PDK1, S473 by mTORC2). AKT promotes survival (inhibition of BAD and FOXO), growth, and metabolism, and activates mTORC1 through inhibition of the TSC complex. *PTEN* dephosphorylates PIP3 and so opposes the pathway. Activating *PIK3CA* mutations or *PTEN* loss both increase flux.

#### Receptor Tyrosine Kinase Signaling

Ligand binding induces receptor dimerization and trans-autophosphorylation, creating docking sites for SH2 and PTB domain proteins that activate RAS-MAPK, PI3K-AKT, PLCγ, and STAT pathways. Oncogenic RTKs are activated by:

- Gain-of-function point mutations (*EGFR* L858R; *KIT*).
- Overexpression or amplification (*ERBB2*).
- Fusion with dimerization domains (*EML4-ALK*).
- Autocrine ligand loops.
- Deletion of regulatory regions (*EGFRvIII* lacks part of the extracellular domain).

#### The WNT/β-catenin Pathway

Without WNT ligand, the destruction complex (APC, AXIN, GSK3β, CK1α) phosphorylates β-catenin, targeting it for proteasomal degradation. WNT signaling or oncogenic mutations in *CTNNB1* (stabilizing) or loss of *APC* lead to nuclear β-catenin accumulation and TCF/LEF-driven transcription (including *MYC* and *CCND1*).

#### The JAK-STAT Pathway

Cytokine receptors activate JAK kinases, which phosphorylate STAT transcription factors. *JAK2* V617F causes myeloproliferative neoplasms (polycythemia vera, essential thrombocythemia, primary myelofibrosis). Ruxolitinib inhibits JAK1/2.

#### The MYC Network

MYC is a basic helix-loop-helix leucine zipper transcription factor that heterodimerizes with MAX and binds E-box sequences (CACGTG). It regulates genes involved in ribosome biogenesis, nucleotide and protein synthesis, metabolism (glycolysis and glutaminolysis), and cell cycle progression. A prevailing view is that MYC acts as a global amplifier of transcription in cells with high MYC levels, though the extent of this universal amplification is debated. MYC is deregulated in a large proportion of cancers. Pharmacological inhibition of MYC directly has been difficult because it lacks a well-defined ligand-binding pocket.

```mermaid
flowchart TD
    A["Growth factor or RTK activation"] --> B["GRB2 and SOS"]
    B --> C["RAS-GTP"]
    C --> D["RAF"]
    D --> E["MEK1/2"]
    E --> F["ERK1/2"]
    F --> G["Transcription: FOS, MYC, CCND1"]
    A --> H["PI3K"]
    C --> H
    H --> I["PIP3"]
    I --> J["AKT"]
    J --> K["mTORC1"]
    J --> L["Survival: BAD and FOXO inhibition"]
    M["PTEN"] -. "removes PIP3" .-> I
    N["NF1 (RAS-GAP)"] -. "inactivates RAS" .-> C
    G --> O["Proliferation"]
    K --> P["Growth and metabolism"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="100%" role="img" aria-label="Oncogene activation mechanisms and downstream pathways">
<title>Oncogene Activation and Downstream Signaling (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Oncogene Activation and Downstream Signaling (svg_diagram)</text>
<rect x="20" y="50" width="200" height="40" rx="6" fill="#fbe9c8" stroke="#333" />
<text x="120" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Point mutation (KRAS G12)</text>
<rect x="20" y="105" width="200" height="40" rx="6" fill="#fbe9c8" stroke="#333" />
<text x="120" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Amplification (ERBB2, MYCN)</text>
<rect x="20" y="160" width="200" height="40" rx="6" fill="#fbe9c8" stroke="#333" />
<text x="120" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Translocation (BCR-ABL1)</text>
<rect x="20" y="215" width="200" height="40" rx="6" fill="#fbe9c8" stroke="#333" />
<text x="120" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Enhancer hijacking, viral LTR</text>
<rect x="290" y="120" width="170" height="70" rx="8" fill="#f7d6d6" stroke="#333" />
<text x="375" y="150" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Active oncoprotein</text>
<text x="375" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">gain of function</text>
<rect x="530" y="50" width="200" height="40" rx="6" fill="#d6e6f7" stroke="#333" />
<text x="630" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">MAPK: proliferation</text>
<rect x="530" y="105" width="200" height="40" rx="6" fill="#d6e6f7" stroke="#333" />
<text x="630" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">PI3K-AKT: survival, growth</text>
<rect x="530" y="160" width="200" height="40" rx="6" fill="#d6e6f7" stroke="#333" />
<text x="630" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">MYC: metabolism, biosynthesis</text>
<rect x="530" y="215" width="200" height="40" rx="6" fill="#d6e6f7" stroke="#333" />
<text x="630" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">JAK-STAT, WNT: self-renewal</text>
<g stroke="#333" stroke-width="1.5" fill="none" marker-end="url(#arr2)">
<line x1="220" y1="70" x2="290" y2="140" />
<line x1="220" y1="125" x2="290" y2="150" />
<line x1="220" y1="180" x2="290" y2="165" />
<line x1="220" y1="235" x2="290" y2="180" />
<line x1="460" y1="140" x2="530" y2="70" />
<line x1="460" y1="150" x2="530" y2="125" />
<line x1="460" y1="165" x2="530" y2="180" />
<line x1="460" y1="180" x2="530" y2="235" />
</g>
<rect x="20" y="290" width="710" height="85" rx="8" fill="#e8e8e8" stroke="#333" />
<text x="375" y="315" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111">Constraints on oncogene activity</text>
<text x="375" y="338" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Oncogene-induced senescence and apoptosis (p53, RB, p16) oppose aberrant signaling</text>
<text x="375" y="356" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Escape requires cooperating lesions such as TP53 loss or CDKN2A deletion</text>
</svg>

### Oncogene Cooperation and Oncogenic Stress

**Cooperation:** Early transformation experiments showed that primary rodent embryo fibroblasts require two cooperating oncogenes. Expression of *Ras* alone caused arrest or senescence, and expression of *Myc* alone induced apoptosis, while both together transformed the cells. This foundational observation supports the idea that cancer requires multiple lesions.

**Oncogene-induced senescence (OIS):** Strong oncogene activation (for example, *HRAS* G12V or *BRAF* V600E) can trigger a durable arrest dependent on the p53 and RB-p16 pathways. Benign nevi carrying *BRAF* V600E are widely used as an example, and escape from OIS (for example, by loss of *CDKN2A*) is needed for melanoma progression.

**Oncogene-induced replication stress:** Aberrant oncogene activity causes premature S-phase entry, depletion of nucleotides, and conflicts between transcription and replication machinery. This produces DNA damage, activating the DNA damage response (ATM/ATR, CHK1/CHK2) and p53, which acts as a barrier to tumor development. Tumors that survive often have defective checkpoints and may depend on ATR/CHK1 pathways, a dependency under investigation as a therapeutic opportunity.

**Oncogene-induced apoptosis:** MYC overexpression sensitizes cells to apoptosis via ARF-MDM2-p53 and BIM. Co-expression of anti-apoptotic factors (*BCL2*) alleviates this barrier, as seen in "double hit" lymphomas with *MYC* and *BCL2* rearrangements.

**Dosage and context dependence:** Oncogene effects depend on expression level (too little or too much may be disadvantageous), tissue of origin, and cell state. Tumor type-specific mutation patterns reflect this selection: *BRAF* V600E is common in melanoma and thyroid cancer, while *KRAS* G12 mutations dominate pancreatic cancer.

### Oncogene Addiction and Synthetic Lethality

**Oncogene addiction** describes tumors whose survival depends on the continued activity of an oncogenic driver despite carrying many other genetic lesions. Withdrawal of the oncogene (genetically or pharmacologically) can cause growth arrest, differentiation, or apoptosis. Evidence comes from conditional transgenic models (for example, doxycycline-regulated *Myc*, *Kras*, or *Erbb2* in mouse tumors, in which tumor regression follows oncogene shutoff) and from clinical responses to targeted inhibitors.

Proposed explanations include:

- **Differential decay of signals:** Survival signals from the oncogene decay more slowly than pro-apoptotic signals when the oncogene is inhibited, or vice versa, creating an imbalance [Inference].
- **Rewiring of signaling:** Chronic oncogene signaling reshapes networks so that cells depend on it.
- **Loss of redundancy:** Compensating pathways have been lost or epigenetically silenced.

**Non-oncogene addiction and synthetic lethality** extend this concept to genes that are not themselves mutated but are required by cancer cells. Examples include dependence on *MCL1*, on stress response pathways (HSF1, proteasome), and on the DNA repair machinery. **Synthetic lethal** interactions between an oncogenic lesion and a second gene offer targets (for example, *RAS*-mutant cells and certain dependencies in mitotic or autophagy pathways, still being investigated in the clinic).

### Oncogene-Targeted Therapies

Approval status, indications, and resistance patterns differ by jurisdiction and over time, and the examples below are illustrative.

| Target | Mechanism | Example agents | Notes |
| --- | --- | --- | --- |
| BCR-ABL1 | ATP-competitive kinase inhibitors | Imatinib, dasatinib, nilotinib, bosutinib, ponatinib, asciminib (allosteric) | Transformed CML outcomes. T315I "gatekeeper" mutation confers resistance to several agents (ponatinib is active against T315I) |
| EGFR | Tyrosine kinase inhibitors | Gefitinib, erlotinib, afatinib, osimertinib | Osimertinib targets T790M resistance and is also used as first-line therapy |
| ALK | Kinase inhibitors | Crizotinib, alectinib, brigatinib, lorlatinib | *EML4-ALK* fusion-positive lung cancer |
| ERBB2 (HER2) | Monoclonal antibodies, antibody-drug conjugates, kinase inhibitors | Trastuzumab, pertuzumab, trastuzumab emtansine, trastuzumab deruxtecan, lapatinib, tucatinib | HER2-positive breast and gastric cancers |
| BRAF V600E | Selective RAF inhibitors, combined with MEK inhibitors | Vemurafenib, dabrafenib, encorafenib with trametinib, cobimetinib, or binimetinib | Combination delays resistance relative to single agent therapy |
| KRAS G12C | Covalent inhibitors binding the inactive GDP-bound state | Sotorasib, adagrasib | Resistance mechanisms and combination strategies under study. Inhibitors for other KRAS variants and pan-RAS agents are in development |
| PIK3CA | Isoform-selective PI3Kα inhibitors | Alpelisib | Used in hormone receptor-positive, *PIK3CA*-mutated breast cancer |
| KIT, PDGFRA | Kinase inhibitors | Imatinib, ripretinib, avapritinib | Gastrointestinal stromal tumors |
| FLT3 | Kinase inhibitors | Midostaurin, gilteritinib, quizartinib | FLT3-mutated AML |
| JAK2 | Kinase inhibitors | Ruxolitinib | Myeloproliferative neoplasms |
| MET | Kinase inhibitors | Capmatinib, tepotinib | *MET* exon 14 skipping and amplification |
| RET | Selective inhibitors | Selpercatinib, pralsetinib | RET fusions and mutations |
| NTRK fusions | TRK inhibitors | Larotrectinib, entrectinib | Tissue-agnostic indication |
| IDH1/2 | Inhibitors of mutant enzyme | Ivosidenib, enasidenib, vorasidenib | Reduce 2-HG production |
| BCL2 | BH3 mimetics | Venetoclax | CLL and AML |
| CDK4/6 | Cell cycle kinase inhibitors | Palbociclib, ribociclib, abemaciclib | Breast cancer |
| EZH2 | Methyltransferase inhibitors | Tazemetostat | Epithelioid sarcoma, follicular lymphoma |
| PML-RARA | Differentiation therapy and degradation | All-trans retinoic acid, arsenic trioxide | Acute promyelocytic leukemia |
| MYC | Indirect approaches (BET inhibitors, CDK9 inhibitors, others) | Investigational | No approved direct MYC inhibitor at the time of writing [Unverified: status may change] |

**Mechanisms of resistance**

- **On-target mutations:** Secondary mutations in the drug-binding site (*EGFR* T790M and C797S, *BCR-ABL1* T315I, *ALK* G1202R).
- **Target amplification:** Increased copy number of the oncogene.
- **Bypass signaling:** Activation of parallel pathways (for example, *MET* amplification in *EGFR*-mutant lung cancer, or *EGFR* feedback activation in *BRAF*-mutant colorectal cancer).
- **Pathway reactivation:** Reactivation of MAPK signaling downstream or upstream of the inhibited node.
- **Lineage plasticity:** Histologic transformation (for example, to small-cell lung cancer).
- **Drug-tolerant persister states:** Transient, reversible non-genetic adaptations.
- **Microenvironment-mediated resistance:** Stromal growth factors, such as HGF activating MET.

**Strategies against resistance:** Next-generation inhibitors, rational combinations, vertical pathway blockade, intermittent dosing in some settings, and monitoring of circulating tumor DNA to detect emerging resistance.

### Detection and Experimental Methods

| Method | Application |
| --- | --- |
| **Transfection (focus formation) assay** | Test whether DNA transforms NIH 3T3 fibroblasts into foci; historic method for oncogene discovery |
| **Soft agar colony formation** | Anchorage-independent growth as a transformation marker |
| **Cooperation assays in primary cells** | Test oncogene combinations for full transformation |
| **Karyotyping, FISH, and break-apart probes** | Detect translocations and amplifications (for example, *ALK*, *MYCN*, *ERBB2*) |
| **Immunohistochemistry (IHC)** | Measure protein overexpression (HER2) or specific mutant proteins (BRAF V600E antibody) |
| **PCR, Sanger and targeted next-generation sequencing** | Detect hotspot and fusion mutations |
| **RNA sequencing and fusion detection** | Identify chimeric transcripts |
| **Whole-genome and whole-exome sequencing** | Catalog drivers, copy number alterations, and structural variants |
| **Liquid biopsy (ctDNA)** | Detect mutations and resistance alleles non-invasively |
| **Genetically engineered mouse models (GEMMs)** | Evaluate oncogene function in vivo (for example, conditional *LSL-Kras G12D* allele) |
| **CRISPR screens** | Identify oncogene dependencies and synthetic lethal partners |
| **Cancer Gene Census, OncoKB, and similar resources** | Curate evidence for oncogenic variants |
| **Computational driver prediction** | Methods identify genes with mutation frequencies or clustering exceeding background (for example, hotspot-based and signal-of-selection approaches) |

**Example (hotspot enrichment test)**

The code below illustrates a simple binomial test of whether a hotspot codon carries more mutations than expected under a uniform distribution along a gene. It uses synthetic numbers chosen for illustration.

```python
from math import comb

def binom_sf(k, n, p):
    """P(X >= k) for X ~ Binomial(n, p)."""
    return sum(comb(n, i) * p**i * (1 - p)**(n - i) for i in range(k, n + 1))

gene_length_codons = 189      # hypothetical protein length
n_mutations = 120             # synthetic count of missense mutations
hotspot_hits = 70             # synthetic mutations at one codon
p_uniform = 1 / gene_length_codons

p_value = binom_sf(hotspot_hits, n_mutations, p_uniform)
expected = n_mutations * p_uniform
print(f"expected hits at one codon (uniform): {expected:.2f}")
print(f"observed hits: {hotspot_hits}")
print(f"P(X >= observed) < 1e-50: {p_value < 1e-50}")
```

**Output**



```
expected hits at one codon (uniform): 0.63
observed hits: 70
P(X >= observed) < 1e-50: True
```

The data are synthetic. Real driver discovery adjusts for mutational context, tumor-type-specific mutation rates, and multiple testing, and it uses more sophisticated statistical models.

### Oncogenes Across Cancer Types

| Cancer type | Frequent oncogenic lesions |
| --- | --- |
| Pancreatic ductal adenocarcinoma | *KRAS* (about 90% or more) |
| Colorectal cancer | *KRAS*, *NRAS*, *BRAF* V600E, *PIK3CA*, *CTNNB1* (via *APC* loss) |
| Lung adenocarcinoma | *KRAS*, *EGFR*, *ALK* and *ROS1* fusions, *MET* alterations, *BRAF*, *RET* |
| Melanoma | *BRAF* V600E (roughly 40–50% of cutaneous melanomas), *NRAS*, *KIT* in acral and mucosal subtypes |
| Breast cancer | *ERBB2* amplification, *PIK3CA*, *CCND1* amplification, *ESR1* mutations in resistance |
| Chronic myeloid leukemia | *BCR-ABL1* in nearly all cases |
| Acute myeloid leukemia | *FLT3*, *NPM1* (mutated), *IDH1/2*, *KIT*, *NRAS*, fusions such as *PML-RARA* |
| Neuroblastoma | *MYCN* amplification, *ALK* mutations |
| Glioma | *IDH1* R132H (lower-grade glioma and secondary glioblastoma), *EGFR* amplification, *PDGFRA* |
| Gastrointestinal stromal tumor | *KIT*, *PDGFRA* |
| Burkitt lymphoma | *MYC* translocation |
| Follicular lymphoma | *BCL2* translocation |
| Thyroid cancer | *BRAF* V600E (papillary), *RAS*, *RET* |
| Ewing sarcoma | *EWSR1-FLI1* |

Frequencies are approximate and differ across cohorts and by population, stage, and testing method.

### Oncogenes Versus Tumor Suppressors

| Feature | Oncogene | Tumor suppressor |
| --- | --- | --- |
| Functional change | Gain of function | Loss of function |
| Genetic effect | Usually dominant at the cellular level (one allele altered) | Generally recessive at the cellular level (both alleles inactivated, per the two-hit model) |
| Mutation pattern | Hotspot mutations, amplification, translocation | Distributed truncating, missense, deletion, promoter methylation |
| Hereditary cancer syndromes | Rare germline activating mutations (for example, *RET* in MEN2, *KIT* in familial GIST, *CDK4* in familial melanoma, *MET* in hereditary papillary renal carcinoma) | More common (for example, *RB1*, *TP53*, *BRCA1/2*, *APC*) |
| Therapeutic approach | Inhibit the activated protein | Restore function (hard) or exploit synthetic lethality |
| Example | *KRAS*, *MYC* | *TP53*, *RB1* |

The distinction is a useful simplification, and some genes show intermediate behavior (for example, haploinsufficient tumor suppressors, or mutant p53 proteins with gain-of-function activities).

### Quantitative Perspectives

#### Oncogene Dosage and Signaling Output

Signaling output from an oncogenic pathway is often modeled with a saturating (Hill-type) dose-response relationship:

$$R = \frac{R_{max}\,S^{n}}{K^{n} + S^{n}}$$

where $S$ is the signal input, $K$ is the half-maximal constant, and $n$ is the Hill coefficient. Ultrasensitivity (high $n$) is characteristic of kinase cascades, while oncogenic mutations can shift the effective input and baseline.

**Example**

```python
def hill(s, rmax=1.0, k=1.0, n=2.0):
    return rmax * s**n / (k**n + s**n)

for label, basal in (("wild-type baseline", 0.1), ("oncogenic baseline", 0.8)):
    out = hill(basal, k=1.0, n=2.0)
    print(f"{label:<20} input={basal:.1f} -> output={out:.3f}")
```

**Output**



```
wild-type baseline   input=0.1 -> output=0.010
oncogenic baseline   input=0.8 -> output=0.390
```

This is a toy model with arbitrary parameters, intended to show how a raised basal signal can produce high output. It does not represent measured pathway behavior.

#### Selective Advantage of Driver Mutations

A clone with growth rate advantage $s$ over its competitors expands in the population approximately as:

$$\frac{n_{mut}(t)}{n_{wt}(t)} = \frac{n_{mut}(0)}{n_{wt}(0)}\,e^{st}$$

Even small selective advantages (a few percent per cell cycle) can cause considerable clonal expansion over many generations, which is consistent with observations of driver-mutant clones in aged normal tissues (skin, esophagus, blood) without overt cancer.

### Common Misconceptions

1. **"An oncogene is a gene whose purpose is to cause cancer."** Proto-oncogenes are normal genes with essential functions, and they become oncogenic only when activated or deregulated.
2. **"Oncogene activation alone causes cancer."** Cooperation with other lesions and escape from senescence and apoptosis are typically required.
3. **"Oncogenes are always mutated."** Overexpression through amplification, translocation, or epigenetic changes can activate them without coding sequence mutations.
4. **"Viral infection by a tumor virus means cancer will develop."** Cancer is a rare outcome of infection, requiring additional factors.
5. **"Oncogene-targeted therapy produces lasting cures."** In many solid tumors, responses are temporary and resistance develops, though some hematologic cancers (CML) show durable control.
6. **"RAS is undruggable."** Historically challenging, but covalent inhibitors for KRAS G12C and other approaches have changed this view, although other KRAS variants remain harder to target.
7. **"All oncogenes are kinases."** Oncogenes include transcription factors, GTPases, apoptosis regulators, metabolic enzymes, and chromatin regulators.
8. **"A gene is either an oncogene or a tumor suppressor."** Context can determine the role (for example, *NOTCH1*).

### Conclusion

Oncogenes arise from proto-oncogenes through gain-of-function changes: point mutation, amplification, translocation, insertional activation, or regulatory deregulation. Their products drive proliferation, survival, metabolism, and altered differentiation through growth factor, kinase, GTPase, transcription factor, and apoptosis-control pathways. Discovery began with retroviral studies and led to the concept of cellular proto-oncogenes, which in turn laid the foundation for targeted cancer therapy. Oncogene activity is constrained by senescence, apoptosis, and the DNA damage response, so cooperating lesions are typically needed. Tumors can become dependent on an activated oncogene, enabling inhibitors such as imatinib, osimertinib, and KRAS G12C inhibitors, but resistance through target mutations, bypass signaling, and lineage plasticity remains a central clinical challenge.

**Key Points**

- Proto-oncogenes become oncogenes by mutation, amplification, translocation, insertional mutagenesis, or regulatory deregulation.
- Oncogene products include growth factors, receptors, kinases, GTPases, transcription factors, apoptosis regulators, and metabolic and epigenetic enzymes.
- Oncogene activation is dominant at the cellular level and often occurs at mutational hotspots.
- Cooperation with other lesions and escape from oncogene-induced senescence are typical requirements for transformation.
- Oncogene addiction provides a therapeutic window, but resistance emerges through on-target, bypass, and plasticity mechanisms.
- Viral oncogenes and tumor virus proteins have been central to the discovery and understanding of cancer genes.

**Related Topics**

- Tumor suppressor genes (TP53, RB1, PTEN)
- RAS signaling and KRAS-targeted therapy
- Receptor tyrosine kinase signaling and inhibitors
- MYC biology and transcriptional amplification
- Chromosomal translocations and fusion oncoproteins
- Oncogene-induced senescence and replication stress
- Targeted therapy resistance mechanisms
- Tumor viruses and viral oncogenesis
- Cancer genomics and driver gene identification
- Synthetic lethality and non-oncogene addiction
- Enhancer hijacking and 3D genome organization in cancer