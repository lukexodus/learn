## Epigenetics and Disease


### Overview and Scope

**Epigenetics** is the study of heritable (mitotically stable, sometimes meiotically transmissible) changes in gene activity and chromatin state that do not alter the underlying DNA sequence. **Epigenetic disease** is any condition in which disrupted chromatin regulation is a primary cause, a driver of progression, a mediator of environmental risk, or a usable biomarker or therapeutic target.

Disease-relevant epigenetic disruption falls into four categories:

1. **Genetic lesions in the epigenetic machinery.** Mutations in writers, erasers, readers, or remodelers cause Mendelian syndromes and somatic cancer drivers.
2. **Primary epimutations.** Aberrant methylation or histone states arise at normal DNA sequences, such as imprinting defects and tumor suppressor promoter silencing.
3. **Environmentally induced shifts.** Diet, toxicants, stress, infection, and metabolic state alter chromatin through metabolite availability and signaling.
4. **Age-associated drift.** Stochastic and programmed changes accumulate across the lifespan and correlate with disease risk.

**Key Points**

- Epigenetic marks are reversible, which makes them attractive therapeutic targets.
- Many metabolites (S-adenosylmethionine, acetyl-CoA, α-ketoglutarate, NAD⁺) are cofactors for chromatin enzymes, linking metabolism directly to the epigenome.
- Cause versus consequence is the central interpretive challenge in human epigenetic association studies.
- Epigenetic biomarkers (cell-free DNA methylation, tumor classifiers, episignatures) are already in clinical use or late-stage evaluation.

### Foundational Concepts

**Chromatin** is the DNA–protein complex of nucleosomes (about 147 bp of DNA wrapped around an octamer of histones H2A, H2B, H3, and H4). It exists in transcriptionally permissive (euchromatin) and repressive (heterochromatin) states.

| Layer | Description | Key Enzymes or Factors |
| --- | --- | --- |
| DNA methylation | Methyl group added to cytosine (5-methylcytosine, 5mC), mostly at CpG dinucleotides | Writers: DNMT1 (maintenance), DNMT3A/3B (de novo). Erasers: TET1/2/3 (oxidize 5mC to 5hmC, 5fC, 5caC). Readers: MBD proteins, MeCP2 |
| Histone modifications | Acetylation, methylation, phosphorylation, ubiquitination on histone tails | Writers: HATs (p300/CBP), HMTs (EZH2, KMT2A–D, NSD1, EHMT1/2). Erasers: HDACs, KDMs (LSD1, KDM6A). Readers: bromodomain (BRD4), chromodomain (HP1), PHD proteins |
| Chromatin remodeling | ATP-dependent repositioning or ejection of nucleosomes | SWI/SNF (BAF), ISWI, CHD, INO80 complexes |
| Histone variants | Replacement of canonical histones | H3.3, H2A.Z, macroH2A, CENP-A |
| Non-coding RNA | RNA-guided chromatin regulation | XIST (X-inactivation), lncRNAs, piRNAs, miRNAs |
| 3D genome | Loops, topologically associating domains (TADs), compartments | CTCF, cohesin (NIPBL, SMC1A, SMC3, RAD21) |

Common histone marks and their general associations:

| Mark | Typical Association |
| --- | --- |
| H3K4me3 | Active promoters |
| H3K4me1 | Enhancers |
| H3K27ac | Active enhancers and promoters |
| H3K36me3 | Transcribed gene bodies |
| H3K27me3 | Polycomb-mediated repression |
| H3K9me3 | Constitutive heterochromatin |

CpG islands (CGIs) are CG-rich regions, often at promoters, that are normally unmethylated. Methylation of a CGI promoter generally silences the gene, whereas methylation of CpG-poor regions and gene bodies is the typical background state.

### Mechanisms Linking Epigenetic Disruption to Disease

```mermaid
flowchart LR
    A[Triggers: mutation, diet, toxins, stress, infection, aging] --> B[Epigenetic machinery: writers, erasers, readers, remodelers]
    B --> C[Altered chromatin state: DNA methylation, histone marks, accessibility, 3D contacts]
    C --> D[Altered transcription: silencing or aberrant activation]
    D --> E[Cellular phenotype: proliferation, differentiation, identity, senescence]
    E --> F[Disease: cancer, imprinting disorders, neurological, metabolic, immune]
    G[Metabolites: SAM, acetyl-CoA, alpha-KG, NAD+, 2-HG] -.-> B
    F -.-> A
```

Below is a raw SVG overview of the same logic.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 770 250" width="770" height="250" role="img">
<text x="385" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">From Epigenetic Perturbation to Disease (svg_diagram)</text>
<rect x="10" y="55" width="140" height="80" rx="8" fill="#e8f1fb" stroke="#3b6ea5" />
<text x="80" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Triggers</text>
<text x="80" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">Mutation, environment,</text>
<text x="80" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">aging, stochastic drift</text>
<rect x="162" y="55" width="140" height="80" rx="8" fill="#eaf6ea" stroke="#4c8c4a" />
<text x="232" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Machinery</text>
<text x="232" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">Writers, erasers,</text>
<text x="232" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">readers, remodelers</text>
<rect x="314" y="55" width="140" height="80" rx="8" fill="#fff4e0" stroke="#c98a1b" />
<text x="384" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Chromatin State</text>
<text x="384" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">DNA methylation, histone</text>
<text x="384" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">marks, accessibility, 3D</text>
<rect x="466" y="55" width="140" height="80" rx="8" fill="#fdeaea" stroke="#b04a4a" />
<text x="536" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Transcription</text>
<text x="536" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">Silencing or</text>
<text x="536" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">aberrant activation</text>
<rect x="618" y="55" width="140" height="80" rx="8" fill="#f1e8f8" stroke="#7a4aa0" />
<text x="688" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Phenotype</text>
<text x="688" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">Cancer, imprinting,</text>
<text x="688" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">neuro, metabolic, immune</text>
<line x1="150" y1="95" x2="162" y2="95" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="302" y1="95" x2="314" y2="95" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="454" y1="95" x2="466" y2="95" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="606" y1="95" x2="618" y2="95" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="162" y="170" width="292" height="50" rx="8" fill="#f5f5f5" stroke="#888888" stroke-dasharray="5,3" />
<text x="308" y="191" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#222222">Metabolic input</text>
<text x="308" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#222222">SAM, acetyl-CoA, alpha-KG, NAD+, 2-HG tune enzyme activity</text>
<line x1="232" y1="170" x2="232" y2="137" stroke="#444444" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arr)" />
</svg>

#### Metabolite–Enzyme Coupling

| Metabolite | Enzyme Family Affected | Disease Relevance |
| --- | --- | --- |
| S-adenosylmethionine (SAM) | DNMTs, histone methyltransferases | Folate and methionine status modulate methylation capacity |
| Acetyl-CoA | Histone acetyltransferases | Nutrient and growth-factor signaling alters histone acetylation |
| α-Ketoglutarate (α-KG) | TET enzymes, JmjC histone demethylases | Required cofactor; its depletion promotes hypermethylation |
| 2-Hydroxyglutarate (2-HG) | TET enzymes, JmjC demethylases (competitive inhibition) | Produced by mutant IDH1/2; causes a hypermethylator phenotype |
| Succinate and fumarate | TET enzymes, JmjC demethylases | Accumulate in SDH- or FH-deficient tumors |
| NAD⁺ | Sirtuin deacetylases | Links energy state to deacetylation; declines with age |
| Ascorbate (vitamin C) | TET enzymes | Enhances TET activity |

### Cancer Epigenetics

Cancer is the best-characterized epigenetic disease. Nearly every tumor shows altered DNA methylation, and a large fraction carry mutations in chromatin regulators. Non-mutational epigenetic reprogramming is also considered a contributor to phenotypic plasticity and therapy resistance.

#### Global and Local DNA Methylation Changes

- **Global hypomethylation** occurs largely in repeats and partially methylated domains. It promotes genomic instability, retrotransposon (for example LINE-1) activation, and loss of imprinting (for example IGF2 loss of imprinting in colorectal cancer).
- **Focal CGI promoter hypermethylation** silences tumor suppressors, acting as a "second hit" in Knudson's model.

| Silenced Gene | Tumor Context | Functional Consequence |
| --- | --- | --- |
| CDKN2A (p16) | Many solid tumors | Loss of cell cycle control |
| MLH1 | Sporadic microsatellite-unstable colorectal and endometrial cancer | Mismatch repair deficiency |
| BRCA1 | Subsets of breast and ovarian cancer | Homologous recombination deficiency |
| MGMT | Glioblastoma, colorectal | Loss of O⁶-methylguanine repair; predicts temozolomide benefit in glioblastoma |
| VHL | Clear cell renal carcinoma | HIF pathway activation |
| GSTP1 | Prostate cancer | Reduced detoxification |
| CDH1 | Gastric and breast cancer | Loss of cell adhesion |

A **CpG island methylator phenotype (CIMP)** describes tumors with coordinated hypermethylation at many CGIs. It is seen in colorectal cancer and in glioma (G-CIMP, associated with IDH mutation).

#### Mutations in Chromatin Regulators

| Gene or Alteration | Role | Associated Diseases |
| --- | --- | --- |
| DNMT3A (for example R882) | De novo DNA methyltransferase, dominant-negative hotspot | AML, clonal hematopoiesis |
| TET2 (loss of function) | 5mC oxidation | Myeloid neoplasms, clonal hematopoiesis |
| IDH1 R132, IDH2 R140/R172 | Neomorphic enzymes producing 2-HG | AML, glioma, cholangiocarcinoma, chondrosarcoma |
| EZH2 (gain of function, for example Y641) | PRC2 catalytic subunit, H3K27 methyltransferase | Follicular lymphoma, DLBCL |
| EZH2 (loss of function) | PRC2 inactivation | MDS, T-ALL |
| KMT2D (MLL2), CREBBP, EP300 | H3K4 methylation, acetyltransferases | Lymphomas |
| KMT2A (MLL) rearrangements | Fusion proteins aberrantly recruit DOT1L and other cofactors | Infant and therapy-related leukemias |
| ARID1A, SMARCB1, SMARCA4, SS18-SSX | SWI/SNF (BAF) subunits or fusions | Ovarian clear cell carcinoma, rhabdoid tumors, synovial sarcoma |
| H3 K27M (H3F3A, HIST1H3B) | Oncohistone inhibiting PRC2 and reducing global H3K27me3 | Diffuse midline glioma |
| H3.3 G34R/V, H3 K36M | Oncohistones altering H3K36 methylation | Pediatric high-grade glioma, chondroblastoma |
| BRD4-NUT | Fusion forming hyperacetylated chromatin domains | NUT carcinoma |

Epigenetic regulators are among the most frequently mutated gene classes across cancers, and the SWI/SNF complex is mutated in roughly a fifth of tumors overall [approximate; varies by study and cohort].

#### Therapeutic Strategies

| Class | Examples | Approved Uses | Mechanism |
| --- | --- | --- | --- |
| DNMT inhibitors | Azacitidine, decitabine, oral decitabine/cedazuridine | MDS, CMML, AML | Incorporate into DNA or RNA, trap DNMT, cause hypomethylation |
| HDAC inhibitors | Vorinostat, romidepsin, belinostat, panobinostat | T-cell lymphomas, multiple myeloma | Increase histone and non-histone acetylation |
| EZH2 inhibitor | Tazemetostat | Epithelioid sarcoma, follicular lymphoma | Inhibits PRC2 catalytic activity |
| IDH inhibitors | Ivosidenib, enasidenib, olutasidenib, vorasidenib | IDH-mutant AML, cholangiocarcinoma, low-grade glioma | Block 2-HG production |
| Menin inhibitors | Revumenib, ziftomenib | KMT2A-rearranged or NPM1-mutant acute leukemia | Disrupt menin–KMT2A interaction |
| Investigational | BET, LSD1, PRMT5, DOT1L inhibitors | Clinical trials | Target readers and writers of histone marks |

Regulatory status varies by jurisdiction and changes over time, so verify current labeling.

**Key Points**

- DNMT inhibitors can induce "viral mimicry": demethylation of endogenous retroviruses produces double-stranded RNA that triggers interferon signaling, which may sensitize tumors to immunotherapy.
- Epigenetic drugs are broadly acting and cause dose-limiting toxicity such as cytopenias.
- Efficacy in solid tumors has been more limited than in hematologic malignancies.
- Resistance can arise through compensatory chromatin pathways and drug-tolerant persister states.

#### Clonal Hematopoiesis

Somatic mutations in DNMT3A, TET2, and ASXL1 in blood stem cells expand clones with age (clonal hematopoiesis of indeterminate potential, CHIP). CHIP raises the risk of hematologic malignancy and is associated with atherosclerotic cardiovascular disease, with proposed mechanisms involving heightened inflammatory signaling (for example IL-1β) in mutant macrophages.

### Genomic Imprinting Disorders

**Genomic imprinting** is parent-of-origin-specific monoallelic expression controlled by differentially methylated regions (DMRs) or imprinting control regions (ICRs). Disruption by deletion, uniparental disomy (UPD), or epimutation (loss or gain of methylation at an ICR) produces characteristic syndromes.

| Disorder | Locus | Typical Mechanisms | Core Features |
| --- | --- | --- | --- |
| Prader–Willi syndrome | 15q11.2–q13 | Loss of paternal expression: paternal deletion (about 70%), maternal UPD15 (about 25%), imprinting defect (a few percent) | Neonatal hypotonia, hyperphagia, obesity, hypogonadism |
| Angelman syndrome | 15q11.2–q13 (UBE3A) | Loss of maternal UBE3A: maternal deletion, paternal UPD15, imprinting defect, UBE3A mutation | Severe developmental delay, absent speech, ataxia, seizures |
| Beckwith–Wiedemann syndrome | 11p15.5 | Loss of methylation at IC2/KCNQ1OT1 (about half), gain of methylation at IC1/H19-IGF2 (small fraction), paternal UPD11 | Overgrowth, macroglossia, abdominal wall defects, embryonal tumor predisposition |
| Silver–Russell syndrome | 11p15.5, 7 | IC1 hypomethylation, maternal UPD7 | Pre- and postnatal growth restriction |
| Temple and Kagami–Ogata syndromes | 14q32 | Maternal UPD14 (Temple), paternal UPD14 (Kagami–Ogata) | Growth, developmental, and skeletal anomalies |
| Transient neonatal diabetes | 6q24 (PLAGL1) | Paternal duplication, paternal UPD6, hypomethylation | Neonatal diabetes that remits |
| Pseudohypoparathyroidism 1B | 20q13 (GNAS) | Loss of methylation at GNAS DMRs | Hormone resistance |

Percentages are approximate and differ among cohorts. Assisted reproductive technologies have been associated with a modestly increased relative incidence of some imprinting disorders. Absolute risk remains low, and the causal contributions of the procedures versus underlying infertility are debated.

### Mendelian Disorders of the Epigenetic Machinery (Chromatinopathies)

More than 80 genes encoding chromatin regulators cause neurodevelopmental syndromes, collectively called Mendelian disorders of the epigenetic machinery (MDEMs). Many produce characteristic genome-wide DNA methylation signatures, called **episignatures**, useful for diagnosis and for classifying variants of uncertain significance.

| Syndrome | Gene(s) | Machinery Affected | Notes |
| --- | --- | --- | --- |
| Rett syndrome | MECP2 | Methyl-CpG reader that recruits the NCoR/SMRT–HDAC3 complex | X-linked, mostly affects girls. Duplication causes a distinct syndrome |
| ICF syndrome | DNMT3B, ZBTB24, CDCA7, HELLS | De novo methylation | Pericentromeric hypomethylation, immunodeficiency |
| Fragile X syndrome | FMR1 (CGG repeat >200) | Repeat expansion triggers promoter hypermethylation and silencing | FMRP loss, intellectual disability |
| FSHD | D4Z4 contraction (FSHD1), SMCHD1/DNMT3B/LRIF1 (FSHD2) | Hypomethylation of D4Z4 permits DUX4 expression in muscle | Progressive muscle weakness |
| Kabuki syndrome | KMT2D, KDM6A | H3K4 methylation, H3K27 demethylation | Distinctive facies, intellectual disability |
| Rubinstein–Taybi syndrome | CREBBP, EP300 | Histone acetyltransferases | Broad thumbs, intellectual disability |
| Coffin–Siris syndrome | ARID1A/B, SMARCB1, SMARCA4, SOX11 | SWI/SNF (BAF) | Hypoplastic fifth digit, intellectual disability |
| Cornelia de Lange syndrome | NIPBL, SMC1A, SMC3, RAD21, HDAC8 | Cohesin loading and 3D genome organization | Growth and limb anomalies |
| Sotos syndrome | NSD1 | H3K36 methyltransferase | Overgrowth |
| Weaver syndrome | EZH2 | PRC2 | Overgrowth |
| Tatton-Brown–Rahman syndrome | DNMT3A | De novo methylation | Overgrowth, intellectual disability |
| Kleefstra syndrome | EHMT1 | H3K9 methyltransferase | Intellectual disability |
| CHARGE syndrome | CHD7 | ATP-dependent remodeler | Multisystem malformations |
| ATR-X syndrome | ATRX | H3.3 deposition | α-Thalassemia, intellectual disability |

**Example: Rett Syndrome Reversibility**

In mouse models, restoring Mecp2 expression after symptom onset reversed many neurological deficits. This was a landmark demonstration that some chromatin-based neurodevelopmental disorders are not irreversible. Trofinetide is approved for Rett syndrome, and gene-replacement approaches are under investigation.

### Neurological and Psychiatric Disease

- **Alzheimer's disease.** Epigenome-wide studies report cortical methylation differences at loci such as ANK1, RHBDF2, and BIN1, along with altered histone acetylation (for example H3K27ac and H4K16ac). In preclinical models, HDAC inhibition improved memory phenotypes, but human translation remains unproven.
- **Huntington's disease.** Mutant huntingtin interacts with transcriptional coactivators such as CBP, and altered H3K4me3 and acetylation profiles are reported. HDAC inhibitors have shown benefit in animal models.
- **Early-life stress and depression.** In rats, low maternal licking and grooming was associated with increased methylation of the hippocampal glucocorticoid receptor (Nr3c1) promoter and heightened stress reactivity. Human studies of NR3C1 methylation after childhood adversity are suggestive but often small, tissue-limited (usually blood), and need replication.
- **Schizophrenia.** Differential methylation at genes such as GAD1 and RELN has been reported, but findings are inconsistent across cohorts.
- **Addiction.** Drugs of abuse alter histone acetylation and methylation in the nucleus accumbens, including HDAC5-dependent regulation and ΔFosB-linked chromatin changes in rodent models.
- **Parkinson's disease.** Hypomethylation of SNCA intron 1 has been reported, with inconsistent replication.

**Key Points**

- Brain tissue is rarely accessible in living patients, so peripheral surrogates (blood, saliva) may not reflect neuronal epigenomes.
- Post-mortem studies are vulnerable to reverse causation, because disease and medication can alter the epigenome.

### Metabolic and Cardiovascular Disease

- **Developmental origins of health and disease (DOHaD).** Prenatal and early-life nutrition can program later risk. In people exposed to famine during the Dutch Hunger Winter of 1944–45 periconceptionally, reduced methylation of the IGF2 DMR was observed decades later.
- **Agouti viable yellow (Avy) mouse.** A transposon insertion upstream of Agouti varies in methylation. Maternal methyl-donor supplementation shifted offspring coat color and metabolic phenotype toward the methylated, lean state, illustrating nutrient-sensitive epigenetic states.
- **Type 2 diabetes and obesity.** Altered methylation of genes such as PDX1 in islets and hypomethylation at TXNIP are associated with glycemia. Many obesity-associated GWAS variants (for example in FTO) act through regulatory elements and chromatin, not protein-coding changes.
- **Metabolic memory.** Transient hyperglycemia can leave persistent chromatin changes (for example altered H3K4 methylation at inflammatory gene promoters) that may contribute to continued vascular complications after glucose normalization.
- **Cardiovascular disease.** Histone acetylation and BET readers drive pathological gene programs in heart failure and inflammation. The BET inhibitor apabetalone has been tested in cardiovascular outcome trials. CHIP (TET2, DNMT3A) is an independent cardiovascular risk factor.

### Autoimmune and Inflammatory Disease

- **Systemic lupus erythematosus (SLE).** CD4⁺ T cells show global DNA hypomethylation and reduced DNMT1 activity, with demethylation of autoreactivity-related genes such as CD70 and ITGAL (CD11a). Drugs that inhibit DNA methylation (procainamide, hydralazine) can cause drug-induced lupus.
- **Rheumatoid arthritis.** Fibroblast-like synoviocytes carry stable epigenetic changes that maintain an aggressive, invasive phenotype.
- **Sex bias in autoimmunity.** X-chromosome inactivation and incomplete silencing (escape) of immune genes such as TLR7 are proposed contributors to higher autoimmune prevalence in females [Inference].
- **Regulatory T cells.** Demethylation of the FOXP3 Treg-specific demethylated region (TSDR) is required for stable Treg identity and is used as a quantitative marker of Treg abundance.

### Infectious Disease and Host–Pathogen Interactions

| System | Epigenetic Mechanism | Relevance |
| --- | --- | --- |
| HIV | Provirus integrated in repressive chromatin establishes latency | HDAC inhibitors (for example vorinostat) tested as latency-reversing agents ("shock and kill"). Reactivation has been shown, but measurable reservoir reduction has been limited |
| Hepatitis B virus | Covalently closed circular DNA (cccDNA) forms a histone-bound minichromosome regulated by acetylation and methylation | Epigenetic silencing of cccDNA is a therapeutic concept |
| Epstein–Barr virus | Latency programs governed by viral genome methylation | EBV-associated cancers show extensive host hypermethylation |
| Human papillomavirus | E7 interacts with DNMT1 and HDACs | Methylation of host and viral genes (for example CADM1, MAL) is investigated for cervical triage |
| Helicobacter pylori | Chronic inflammation induces CGI methylation (for example CDH1) | Linked to gastric cancer risk |
| Plasmodium falciparum | Mutually exclusive var gene expression via H3K9me3 and HP1 | Antigenic variation and immune evasion |
| Bacterial effectors | Secreted proteins modify host histones (for example Legionella RomA) | Pathogen manipulation of host transcription |

### Aging and Epigenetic Clocks

Aging is accompanied by epigenetic drift, including global hypomethylation, focal CGI hypermethylation, loss of heterochromatin, and altered histone marks. **Epigenetic clocks** are regression models that predict biological or chronological age from DNA methylation at selected CpG sites.

| Clock Generation | Examples | Basis |
| --- | --- | --- |
| First generation | Horvath (pan-tissue, 353 CpGs), Hannum (blood, 71 CpGs) | Trained to predict chronological age |
| Second generation | PhenoAge, GrimAge | Trained on mortality and clinical biomarkers, with GrimAge incorporating DNAm surrogates for plasma proteins and smoking |
| Pace-of-aging | DunedinPACE | Trained on longitudinal decline in organ-system biomarkers |

Horvath-style clocks use a linear predictor transformed to age. With $y$ as the linear combination of CpG beta-values and $F$ the age transform:

$$y = b_0 + \sum_{i=1}^{n} b_i \beta_i$$



$$F(a) = \begin{cases} \ln(a+1) - \ln(21) & a \le 20 \\ \dfrac{a-20}{21} & a > 20 \end{cases}$$

The inverse transform returns predicted age: $a = 21e^{y} - 1$ for $y < 0$, and $a = 21y + 20$ for $y \ge 0$.

**Epigenetic age acceleration** is typically the residual of DNAm age regressed on chronological age:

$$\text{AgeAccel}_i = \text{DNAmAge}_i - (\hat{\gamma}_0 + \hat{\gamma}_1 \cdot \text{Age}_i)$$

Positive acceleration is associated with higher all-cause mortality and several age-related diseases in cohort studies. Whether clocks reflect causal drivers of aging or correlated biomarkers is unresolved [Speculation].

Other age-related links:

- **Progeria (Hutchinson–Gilford).** Progerin, an aberrant lamin A, disrupts nuclear architecture and is associated with loss of H3K9me3 and H3K27me3 heterochromatin marks.
- **Partial reprogramming.** Transient expression of Yamanaka factors (OCT4, SOX2, KLF4) has restored tissue function and youthful methylation patterns in mouse models (for example optic nerve injury). Safety and translation to humans remain open questions.

### Environmental Exposures and the Epigenome

| Exposure | Observed Epigenetic Effect | Notes |
| --- | --- | --- |
| Tobacco smoking | Hypomethylation at AHRR (cg05575921) and other sites | Persists for years after cessation and partially reverts. Used in smoking-status predictors |
| Maternal smoking | Altered offspring methylation (for example MYO1G) | Detectable at birth in cord blood |
| Arsenic | Disrupted SAM metabolism and methylation | Associated with cancer and cardiometabolic risk |
| Bisphenol A | Altered methylation in rodents (for example Avy) | Human evidence is mixed |
| Air pollution (PM2.5) | Altered methylation at repeat elements and inflammatory genes | Cohort associations |
| Folate and methyl donors | Alter one-carbon metabolism and SAM availability | Context- and dose-dependent |
| Alcohol | Altered methylation, reduced folate availability | Methylation signatures reported |
| Psychosocial stress | HPA axis gene methylation changes | Effect sizes modest, replication variable |

**Transgenerational inheritance.** Transmission of epigenetic states across generations is well documented in plants and *C. elegans* (including small RNA inheritance). In mammals, most epigenetic marks are reset in the germline and early embryo. Evidence for transgenerational transmission of disease risk in humans (for example from the Överkalix famine cohorts) is epidemiological and the mechanism is unproven [Inference].

### Measurement and Analysis

#### Assay Landscape

| Technology | What It Measures | Notes |
| --- | --- | --- |
| Whole-genome bisulfite sequencing (WGBS) | Single-base 5mC genome-wide | Bisulfite converts unmethylated C to U (read as T), while 5mC and 5hmC are protected. It degrades DNA and cannot distinguish 5mC from 5hmC |
| Reduced-representation bisulfite sequencing (RRBS) | CpG-dense regions | Lower cost, partial coverage |
| Enzymatic methyl-seq (EM-seq) | 5mC and 5hmC protection via TET2 and APOBEC | Less DNA damage than bisulfite |
| oxBS-seq, TAB-seq | Separate 5mC from 5hmC | Specialized |
| Methylation arrays (450K, EPIC, EPIC v2) | Roughly 450,000 to 930,000 CpG sites | Standard for large cohorts and EWAS |
| Nanopore, PacBio long-read | Direct detection of modifications from signal | Phasing, repeats, imprinting, haplotype-specific methylation |
| cfDNA methylation (cfMeDIP-seq, targeted bisulfite) | Tissue-of-origin and tumor-derived methylation | Liquid biopsy |
| ChIP-seq, CUT&RUN, CUT&Tag | Histone marks and transcription factor binding | CUT&Tag requires far fewer cells |
| ATAC-seq | Chromatin accessibility | Open-chromatin profiling, single-cell versions available |
| Hi-C, HiChIP, Micro-C | 3D genome contacts | TADs, loops |
| Mass spectrometry | Histone modification stoichiometry | Quantitative, antibody-independent |

Array beta-values and M-values:

$$\beta = \frac{M}{M + U + \alpha}$$

where $M$ and $U$ are methylated and unmethylated signal intensities and $\alpha$ is a small offset (commonly 100 on Illumina arrays). Beta-values are bounded between 0 and 1 and are easy to interpret, but they are heteroscedastic. The M-value is preferred for statistical testing:

$$M_{value} = \log_2\!\left(\frac{\beta}{1-\beta}\right)$$

Differential methylation is usually reported as the effect size and tested with false discovery rate control:

$$\Delta\beta = \bar{\beta}_{case} - \bar{\beta}_{control}$$

#### Epigenome-Wide Association Study (EWAS) Workflow

```mermaid
flowchart TD
    A[Sample collection: cases, controls, covariates] --> B[Array or sequencing-based methylation profiling]
    B --> C[Quality control: detection p-values, sex check, probe filtering]
    C --> D[Normalization and batch correction]
    D --> E[Estimate cell-type composition by reference-based deconvolution]
    E --> F[Linear model: M-values vs phenotype + age, sex, smoking, cell fractions, batch]
    F --> G[Multiple-testing correction: FDR or stringent genome-wide threshold]
    G --> H[Annotation: CpG islands, enhancers, genes, mQTLs]
    H --> I[Replication, causal inference e.g. Mendelian randomization]
```

#### Interpretive Pitfalls

- **Cell-type heterogeneity.** Blood methylation differences can reflect shifts in leukocyte proportions rather than within-cell changes.
- **Reverse causation.** Disease state, medication, or lifestyle can change methylation.
- **Genetic confounding.** Methylation quantitative trait loci (mQTLs) mean sequence variants strongly influence methylation. Mendelian randomization using mQTLs can help assess causality.
- **Multiple testing.** Commonly used genome-wide significance thresholds are on the order of $10^{-7}$ to $10^{-8}$ for array-based EWAS.
- **Tissue specificity.** Blood is a convenient proxy but may not represent the disease-relevant tissue.

**Example: Beta-Value, M-Value, and a Toy Clock Calculation**

The following illustrative Python code converts intensities to beta and M-values, then applies a toy linear clock with invented coefficients (not a validated model).

```python
import numpy as np

# --- Beta and M-value from raw intensities ---
M, U, alpha = 800, 200, 100
beta = M / (M + U + alpha)
m_value = np.log2(beta / (1 - beta))
print(f"beta = {beta:.4f}")
print(f"M-value = {m_value:.4f}")

# --- Toy epigenetic clock (illustrative coefficients only) ---
b0 = 0.2
weights = np.array([1.1, -0.8, 0.6])
betas = np.array([0.8, 0.3, 0.5])
y = b0 + weights @ betas

def anti_trafo(y, adult_age=20):
    """Inverse of the Horvath-style age transform."""
    if y < 0:
        return (adult_age + 1) * np.exp(y) - 1
    return (adult_age + 1) * y + adult_age

dnam_age = anti_trafo(y)
chron_age = 38
print(f"linear predictor = {y:.2f}")
print(f"DNAm age = {dnam_age:.2f} years")
print(f"age acceleration (raw difference) = {dnam_age - chron_age:.2f} years")
```

**Output**



```
beta = 0.7273
M-value = 1.4150
linear predictor = 1.14
DNAm age = 43.94 years
age acceleration (raw difference) = 5.94 years
```

In real analyses, acceleration is computed as a regression residual across a cohort, not a raw difference for one individual.

### Clinical Biomarkers and Diagnostics

| Application | Epigenetic Readout | Use |
| --- | --- | --- |
| MGMT promoter methylation | Tumor DNA methylation | Predicts response to temozolomide in glioblastoma |
| SEPT9 methylation in plasma | Circulating tumor DNA | Colorectal cancer screening blood test |
| Stool DNA tests | Methylated markers (for example BMP3, NDRG4) combined with mutation and hemoglobin assays | Colorectal cancer screening |
| Blood-based colorectal screening | cfDNA methylation with other features | FDA-cleared blood test for average-risk screening |
| Multi-cancer early detection | cfDNA methylation patterns with machine learning | Under evaluation, regulatory and clinical-utility questions remain |
| Methylation-based CNS tumor classification | Genome-wide array methylation profile | Refines brain tumor diagnosis beyond histology |
| Episignature testing | Constitutional methylation signatures | Diagnosis of neurodevelopmental syndromes, reclassification of variants of uncertain significance |
| FOXP3 TSDR demethylation | Treg quantification | Immune monitoring |

### Epigenetic Editing and Emerging Therapeutics

**Epigenetic editors** fuse a programmable DNA-binding module (catalytically dead Cas9, zinc finger, or TALE) to a chromatin-modifying effector domain, enabling targeted gene regulation without changing DNA sequence.

| Effector | Function | Application |
| --- | --- | --- |
| KRAB | Recruits H3K9me3 machinery | Transcriptional repression |
| DNMT3A/3L | Targeted CpG methylation | Silencing |
| TET1 catalytic domain | Targeted demethylation | Reactivation |
| p300 core | Histone acetylation | Activation |
| CRISPRoff and CRISPRon | Combined methylation or demethylation modules | Durable silencing or activation through cell divisions in cultured cells |

Candidate applications include silencing PCSK9 for hypercholesterolemia, silencing hepatitis B cccDNA, reactivating FMR1 in Fragile X, silencing DUX4 in FSHD, and reactivating the paternal UBE3A allele in Angelman syndrome. As of the knowledge cutoff, several programs had entered early clinical development, but status may have changed [Unverified]. Challenges include delivery (lipid nanoparticles, AAV), off-target methylation, durability of the edit, and immunogenicity of bacterial-derived components.

Other emerging approaches:

- **Antisense oligonucleotides** to unsilence the paternal UBE3A allele in Angelman syndrome, in clinical development.
- **Combination regimens** pairing DNMT or HDAC inhibitors with immune checkpoint blockade, targeted agents, or venetoclax.
- **Fetal hemoglobin reactivation** in sickle cell disease and β-thalassemia by manipulating repressors such as BCL11A, an epigenetic-style de-repression strategy, although approved gene-editing therapies act through genetic edits of an enhancer.

### Challenges and Open Questions

- **Causality.** Distinguishing driver epimutations from passenger changes requires experimental perturbation or genetic instruments.
- **Specificity.** Systemic epigenetic drugs affect thousands of loci. Target selectivity and therapeutic windows are limiting.
- **Heterogeneity and plasticity.** Epigenetic states vary between cells and over time, enabling therapy escape.
- **Tissue accessibility.** Disease-relevant tissues are often unavailable, so surrogates and single-cell methods are needed.
- **Standardization.** Reproducibility across platforms, normalization pipelines, and cohorts remains an issue.
- **Equity.** Most EWAS and clock training cohorts have been of European ancestry, and generalizability to other populations is limited.
- **Behavior variation.** Reported effect sizes and drug responses vary by tissue, cohort, genotype, and assay, so findings should be interpreted in context.

**Conclusion**

Epigenetics and disease is a unifying framework in which chromatin regulation links genotype, environment, metabolism, and age to phenotype. Disease can arise from mutated chromatin regulators, primary epimutations, or exposure-driven drift. Epigenetic marks serve as diagnostic biomarkers and as targets of approved drugs, and programmable epigenetic editors are an emerging next step.

**Related Topics**

- DNA methylation dynamics and reprogramming in germline and early embryo
- Polycomb and Trithorax group complexes
- X-chromosome inactivation and XIST
- Imprinting control regions and allele-specific expression
- Oncohistones and chromatin-based cancer drivers
- Single-cell and spatial epigenomics
- Cell-free DNA methylation and liquid biopsy design
- Mendelian randomization with methylation QTLs
- CRISPR-based epigenome engineering and delivery systems
- Metabolism–epigenome coupling and nutrient-sensing
- Epigenetic clocks, biological aging, and rejuvenation strategies
- Transposable element silencing and viral mimicry
- 3D genome architecture and enhancer–promoter communication in disease