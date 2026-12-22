## Epigenetic Inheritance


### Overview

**Epigenetic inheritance** is the transmission of information that influences gene expression or phenotype without a change in DNA sequence. It is usually divided into two scales:

| Scale | Definition | Mechanism examples |
| --- | --- | --- |
| **Mitotic (cellular) inheritance** | Transmission of a chromatin or expression state from a mother cell to its daughter cells within one organism | DNA methylation maintenance, histone mark recycling, Polycomb memory |
| **Meiotic (transgenerational) inheritance** | Transmission of a state through the germline from one organismal generation to the next | Small RNAs in *C. elegans*, paramutation in maize, *FWA* epialleles in *Arabidopsis*, agouti viable yellow in mouse |

Mitotic inheritance is well established and is the basis of stable cell identity. Meiotic inheritance is well documented in plants, fungi, nematodes, and flies, but its extent and mechanisms in mammals, especially humans, remain limited and debated.

**Key Points**

- Carriers of epigenetic information include **DNA methylation**, **histone modifications and variants**, **non-coding RNAs**, **nucleosome positioning**, **transcription factor "bookmarking"**, and **prions or self-templating proteins**.
- A mark can be inherited only if a **copying mechanism** exists: a pathway that restores the mark on newly synthesized DNA or histones after replication, typically through a read-write feedback loop.
- Between generations, mammals undergo two waves of epigenetic **reprogramming** (in primordial germ cells and in the pre-implantation embryo) that erase most marks, which limits transgenerational inheritance.
- **Intergenerational** effects (exposure of a parent or fetus directly affecting offspring) must be distinguished from true **transgenerational** inheritance (persistence in generations never directly exposed).
- Causal evidence requires that the effect persist in the absence of the original trigger, that DNA sequence differences be excluded, and that other routes (behavior, microbiome, seminal fluid, maternal environment) be controlled.

### Criteria and Terminology

| Term | Meaning |
| --- | --- |
| **Epiallele** | A genomic locus with alternative, heritable epigenetic states (for example, methylated vs unmethylated) that produce different expression with identical DNA sequence |
| **Epimutation** | A spontaneous or induced change in epigenetic state at a locus |
| **Metastable epiallele** | An epiallele whose state is set stochastically in early development and varies between genetically identical individuals (for example, murine *Avy* and *AxinFu*) |
| **Paramutation** | An interaction between alleles in which one allele heritably changes the expression of the other |
| **Intergenerational inheritance** | Effects in F1 (and F2 if the F1 germ cells or fetus were exposed). For an exposed pregnant female (F0), the embryo (F1) and its germline (F2) are directly exposed, so F3 is the first unexposed generation |
| **Transgenerational inheritance** | Effects persisting in the first generation with no direct exposure (F3 after maternal exposure during pregnancy, F2 after paternal-only exposure or exposure of a non-pregnant female) |
| **Bookmarking** | Retention of some transcription factors or marks on mitotic chromosomes so that expression resumes promptly after division |

The generation counting rule can be summarized as:

$$G_{\text{first unexposed}} = \begin{cases} F3 & \text{if a pregnant female is exposed} \\ F2 & \text{if a male or non-pregnant female is exposed} \end{cases}$$

### Mitotic Inheritance Mechanisms

#### DNA Methylation Maintenance

After replication, CpG sites are hemimethylated (parental strand methylated, daughter strand unmethylated). **UHRF1** binds hemimethylated CpG through its SRA domain, ubiquitinates histone H3 (and PAF15), and recruits **DNMT1**, which methylates the new strand. This copies methylation patterns with high but imperfect fidelity (commonly estimated at about 95–99.9% per CpG per division), and the residual errors produce **epigenetic drift**.

#### Histone Mark Recycling

During replication, parental histones are segregated to the two daughter strands, with the help of the MCM2 subunit of the replicative helicase, POLE3/4, and the chaperones ASF1 and CAF-1. Newly synthesized histones are interspersed with old ones. Marks on old histones can seed re-modification of new neighbors through **read-write** enzymes:

| Mark | Writer–reader feedback |
| --- | --- |
| H3K27me3 | EED (PRC2) binds H3K27me3 and stimulates EZH2 |
| H3K9me3 | HP1 binds H3K9me3 and recruits SUV39H; in fission yeast, Swi6 and Clr4 (Clr4's chromodomain reads H3K9me) |
| H3K4me3 | Weaker evidence; transcription-linked and partly dependent on recruited MLL/COMPASS |
| DNA methylation and H3K9me2/3 | UHRF1 reads H3K9me2/3 and hemimethylated DNA, linking the two systems |

#### Mathematical View of Dilution and Restoration

If a fraction $m_n$ of nucleosomes carry a mark, and each replication retains old (marked) histones on half the sites and adds unmarked new histones on the other half, then restoration with probability $p$ on unmarked sites gives:

$$m_{n+1} = \frac{m_n}{2} + \left(1 - \frac{m_n}{2}\right)p$$

The steady state is

$$m^* = \frac{2p}{1+p}$$

**Example**

If $p = 0.9$ then $m^* = \frac{1.8}{1.9} \approx 0.95$, and if $p = 0.3$ then $m^* = \frac{0.6}{1.3} \approx 0.46$. This is a simplified model that omits cooperativity and bistability. Real marks such as H3K27me3 and H3K9me3 show switch-like behavior at a threshold of feedback strength, which is what allows two stable states to coexist.

```python
def steady_state(p):
    return 2 * p / (1 + p)


def run(p, m0=1.0, n=12):
    m = m0
    for _ in range(n):
        m = m / 2 + (1 - m / 2) * p
    return m


for p in (0.3, 0.6, 0.9):
    print(f"p={p}: after 12 divisions m = {run(p):.3f}, steady state = {steady_state(p):.3f}")
```

**Output**



```
p=0.3: after 12 divisions m = 0.462, steady state = 0.462
p=0.6: after 12 divisions m = 0.750, steady state = 0.750
p=0.9: after 12 divisions m = 0.947, steady state = 0.947
```

#### Other Mitotic Carriers

- **Transcription factor bookmarking**: Factors such as GATA1, FOXA1, ESRRB, and SOX2 remain at least partly bound to mitotic chromosomes and help re-establish transcription after division.
- **Self-sustaining transcriptional circuits**: Positive feedback loops of transcription factors (for example, MyoD in muscle) maintain a state without any chromatin mark.
- **Nucleosome positioning and 3D architecture**: Regions of accessible chromatin and some topological domains are re-established after mitosis.
- **Prions and self-templating proteins**: In yeast, [*PSI+*] (Sup35) and [*URE3*] are protein-based epigenetic elements inherited through cytoplasm.

### Meiotic and Transgenerational Inheritance

#### Reprogramming Barriers in Mammals

```mermaid
flowchart LR
    A["Gametes: parental methylation patterns"] --> B["Fertilization"]
    B --> C["Pre-implantation embryo: genome-wide demethylation; imprints and some repeats protected"]
    C --> D["Implantation: de novo methylation by DNMT3A/B"]
    D --> E["Somatic lineages"]
    D --> F["Primordial germ cells: second wave of demethylation and imprint erasure"]
    F --> G["Germline: new sex-specific methylation and imprints established"]
    G --> A
```

Two major resets limit inheritance in mammals:

1. **Pre-implantation reprogramming**: After fertilization, the paternal genome is rapidly and actively demethylated (largely through TET3), and the maternal genome is passively diluted. Imprinting control regions are protected (for example, by ZFP57/TRIM28 and DNMT1 maintenance), as are some retrotransposons such as IAP elements.
2. **Primordial germ cell reprogramming**: Methylation is erased to very low levels, including imprints, followed by sex-specific re-establishment in the germline.

The escape of some loci (IAP retrotransposons, a subset of imprints, and some CpG-rich regions) from these waves is the route by which certain epialleles can pass between generations in mammals.

#### Non-Mammalian Models

| System | Phenomenon | Mechanism |
| --- | --- | --- |
| ***Arabidopsis thaliana*** | Epialleles such as *FWA* (late flowering) and *Lcyc* in *Linaria* | DNA methylation lost at a tandem repeat promoter, inherited stably for many generations. Plants have no early germline segregation and have less complete erasure, so methylation is frequently inherited (especially CG methylation, maintained by MET1) |
| **Maize** | Paramutation at *b1*, *r1*, *p1* | Small RNAs (RdDM pathway) from a silencing allele convert the partner allele |
| ***C. elegans*** | Inheritance of RNAi-triggered silencing and of small RNAs for multiple generations (commonly 3 to more than 10, depending on the system) | Heritable RNAi requires Argonautes (HRDE-1), RNA-dependent RNA polymerases that amplify secondary siRNAs, and H3K9 methylation. Silencing typically fades unless re-established, and the TEI duration is regulated by "germline resetting" factors |
| **Fission yeast** | Stable epigenetic states of H3K9me domains | Self-propagating read-write loops, in some cases independent of the original DNA sequence trigger after it is removed |
| ***Drosophila*** | Transgenerational effects on Polycomb-regulated genes; maternal piRNA inheritance for transposon control | Maternally deposited piRNAs set the transposon-silencing state of the next generation (hybrid dysgenesis explains why maternal piRNA provision matters) |
| **Fungi (*Neurospora*)** | Repeat-induced point mutation and MSUD (meiotic silencing) | Sequence-based pairing and silencing mechanisms |

The *C. elegans* observations have been reported to persist for varying numbers of generations, and the number depends on the experimental design, trigger, and strain. Reproducibility across laboratories and the physiological relevance of some of these effects (for example, inherited learned pathogen avoidance through small RNAs) are still being evaluated.

#### Mammalian Evidence

| Model | Observation | Proposed carrier and notes |
| --- | --- | --- |
| **Agouti viable yellow (*A^vy*) mouse** | Coat color (yellow to pseudoagouti) tracks methylation of an IAP retrotransposon upstream of *Agouti*; maternal methylation state influences offspring distribution | Incomplete erasure of the IAP methylation; maternal diet (methyl donors) shifts the distribution, but the effect is mostly intergenerational |
| ***Axin^Fu* mouse** | Kinky tail variation with methylation of an IAP in *Axin1* | Similar metastable epiallele |
| **Paternal diet or stress studies in mice** | Offspring show altered metabolism or stress responses | Sperm small RNAs (tRNA fragments, miRNAs) and sperm RNA modifications are implicated. Microinjection of sperm RNA from exposed males into zygotes has reproduced some phenotypes, but results vary and effect sizes can be modest |
| **Maternal diet and gestational exposures** | Altered phenotypes in F1 and F2 | Largely intergenerational because the fetus and its germ cells are exposed |
| **Vinclozolin (endocrine disruptor) rat studies** | Reported adult disease and sperm methylation changes over several generations | Controversial; independent replication has been inconsistent |
| **Fear conditioning (odor) in mice** | Reported transmission of sensitivity to an odor across generations, with altered methylation of the corresponding receptor gene in sperm | Mechanism unclear and not widely reproduced **[Unverified]** |
| **Human epidemiology** | The Dutch Hunger Winter, Överkalix (Sweden) cohort, and others show associations between ancestor exposure and descendant outcomes | Cannot separate epigenetic transmission from socioeconomic, cultural, behavioral, and genetic factors. Direct evidence for transgenerational epigenetic inheritance of disease in humans is limited |

Because a developing fetus and its germline are directly exposed to maternal conditions, many mammalian examples that are described as transgenerational are better classified as **intergenerational** until a generation without direct exposure is shown to carry the effect.

### Germline Epigenetic Carriers

| Carrier | Role in the germline |
| --- | --- |
| **DNA methylation** | Imprints, retrotransposon silencing, and the few loci that resist reprogramming |
| **Retained histones in sperm** | A small fraction of histones (roughly 1–10% in humans, depending on the estimate) persists, enriched at some developmental gene promoters; modifications such as H3K4me3 and H3K27me3 are present, but whether they instruct the embryo is not established |
| **Sperm RNAs** | tRNA-derived fragments (tRFs), miRNAs, piRNAs, and rRNA fragments are delivered to the zygote |
| **RNA modifications** | m5C, m6A, and others on sperm RNA reported to influence offspring phenotypes |
| **Oocyte cytoplasmic factors** | Maternal proteins, mRNAs, and mitochondria; the oocyte also carries H3K27me3-dependent non-canonical imprints |
| **Chromatin accessibility, protamine retention, and 3D structure** | Possible but less studied carriers |
| **Seminal fluid and epididymosomes** | Extracellular vesicles from the epididymis deliver small RNAs and proteins to maturing sperm |

### Genomic Imprinting as an Epigenetic Inheritance Model

**Genomic imprinting** is the best-characterized example of mammalian transgenerational epigenetic inheritance. Imprinted genes are expressed from only one parental allele, set by methylation at **differentially methylated regions (DMRs)** that is established in the germline, maintained through post-fertilization reprogramming, and erased and reset in the next generation's germline.

| Step | Process |
| --- | --- |
| 1. Erasure | Primordial germ cells erase imprints |
| 2. Establishment | DNMT3A/DNMT3L methylate maternal or paternal imprinting control regions during gametogenesis (oocyte: transcription-dependent, H3K36me3-guided; sperm: prospermatogonia) |
| 3. Protection | ZFP57 and TRIM28 and DNMT1 protect methylated imprints after fertilization |
| 4. Maintenance | Imprints are copied through somatic divisions |
| 5. Reading | Imprinted expression, for example of *IGF2* and *H19* through the CTCF-dependent insulator on the unmethylated maternal allele |

Imprinting disorders arise from loss or gain of methylation at DMRs: Prader–Willi and Angelman syndromes (15q11–q13), Beckwith–Wiedemann syndrome (11p15), and Silver–Russell syndrome. Assisted reproductive technologies have been associated with a slightly increased incidence of some imprinting disorders, and the underlying causes (technique vs underlying infertility) are still studied.

### Environmental Effects and Epigenetic Memory in Somatic Cells

Beyond germline transmission, environmental exposures can leave somatic epigenetic traces:

- **Trained immunity**: Innate immune cells (and hematopoietic progenitors) retain enhanced responsiveness after a primary stimulus (for example, BCG vaccination or β-glucan), through persistent H3K4me1/H3K27ac changes at enhancers and metabolic rewiring.
- **Stress and early-life experience**: Altered methylation of the glucocorticoid receptor gene (*Nr3c1*) promoter in rat offspring depends on maternal licking and grooming behavior, a non-genomic route of "inheritance" through behavior that is not germline-based.
- **Vernalization memory in plants**: Cold exposure establishes H3K27me3-mediated stable repression of *FLC*, maintained through mitosis and reset in the next generation.
- **Transcriptional memory**: Genes previously induced (for example, by interferon or galactose in yeast) respond faster upon re-induction, involving H2A.Z, H3K4me2, and nuclear pore association.

### Methods to Study Epigenetic Inheritance

| Method | Use |
| --- | --- |
| **Pedigree design with controls** | Distinguish intergenerational from transgenerational transmission; use in vitro fertilization and embryo transfer, cross-fostering, and outcrossing to control for maternal and behavioral effects |
| **Isogenic lines and genetic mapping** | Exclude DNA sequence variants and *cis*/*trans* genetic effects |
| **Whole-genome bisulfite sequencing, EM-seq, and arrays** | Methylation in gametes, embryos, and offspring |
| **Allele-specific analysis** | Separate parental alleles using SNPs to detect imprints and parent-of-origin effects |
| **ChIP-seq, CUT&RUN, CUT&Tag with low-input protocols** | Histone modifications in sperm, oocytes, and early embryos |
| **Small RNA sequencing** | Profiling sperm and oocyte small RNAs, including tRFs |
| **Microinjection of RNA or purified factors into zygotes** | Test sufficiency of specific carriers |
| **Epigenome editing (dCas9–DNMT3A, dCas9–TET1, dCas9–KRAB)** | Create or erase marks and test whether they are inherited |
| **Single-cell and single-embryo multi-omics** | Heterogeneity in germ cells and early embryos |
| **Lineage tracing and live reporters** | Follow stability of silencing across divisions |

**Example: Designing a Transgenerational Experiment in Mice**

An exposure is given to a pregnant female (F0). F1 embryos and their primordial germ cells (which become F2) are directly exposed. The first generation without direct exposure is **F3**, so phenotypes and sperm or oocyte marks must be assessed in F3 (using F2 sperm or oocytes as an intermediate readout). For a paternal-only exposure, F1 is the offspring and F2 is the first generation not directly formed from exposed gametes. Additional controls typically include in vitro fertilization to remove seminal-fluid and behavioral effects, outbred versus inbred comparisons, large sample sizes, litter as the unit of analysis, and blinded phenotyping.

### Evolutionary and Biological Significance

- **Adaptive plasticity**: Epigenetic inheritance may allow rapid, reversible responses to fluctuating environments faster than genetic mutation, but evidence for adaptive transgenerational effects in animals is limited, and theoretical models show that it is favored mainly when environments are predictable across generations.
- **Genome defense**: Inherited piRNA and methylation systems maintain transposon silencing across generations. This is the best-established adaptive role of germline epigenetic inheritance.
- **Epimutations as a source of variation**: In plants, spontaneous epimutation rates (for example, in *Arabidopsis* methylation) are several orders of magnitude higher than DNA mutation rates, and epialleles can contribute to natural phenotypic variation.
- **Genetic assimilation and interaction with DNA sequence**: Many apparent epigenetic effects are linked to underlying genetic variants (methylation quantitative trait loci, meQTLs), so epigenetic and genetic inheritance cannot always be separated.

### Disease and Health Relevance

- **Imprinting disorders**: Direct consequences of germline epigenetic inheritance errors.
- **Cancer predisposition through constitutional epimutations**: Constitutional methylation of *MLH1* has been reported in some Lynch-like syndrome patients, and in a few cases it can be transmitted in a non-Mendelian way, though most are reset in the next generation.
- **Developmental Origins of Health and Disease (DOHaD)**: Prenatal and early-life exposures are associated with later metabolic and cardiovascular disease. Epigenetic mechanisms are one proposed mediator.
- **Paternal factors and fertility**: Age, obesity, and diet relate to sperm methylation and small RNA changes, with possible effects on offspring metabolic health in animal models.
- **Epigenetic clocks**: Reset in the germline and embryo, so biological age shows reprogramming across generations.
- **Aging and rejuvenation**: Reprogramming to a pluripotent state resets many marks, and the extent to which epigenetic changes drive aging is under investigation.

### Common Misconceptions

- **"Epigenetic inheritance means Lamarckian inheritance of acquired traits."** Some environment-induced epigenetic states can be transmitted in some organisms, but the effects are generally partial and reversible, they usually fade over a few generations, and they do not replace Darwinian inheritance.
- **"All epigenetic marks are inherited."** Most marks are erased or reset during germline and embryo reprogramming, and most mitotic memory requires an active copying mechanism.
- **"Intergenerational effects are transgenerational."** Direct exposure of the fetus and germline must be excluded before a result is classified as transgenerational.
- **"Human epidemiological associations prove epigenetic inheritance."** Social, cultural, and genetic confounders usually cannot be excluded.
- **"DNA methylation is the only mechanism."** Histones, RNAs, protein states, and 3D architecture all contribute.
- **"Sperm methylation changes are always transmitted."** Many changes are erased in the embryo, and sperm RNA is currently the more plausible carrier for some paternal effects.
- **"C. elegans results apply directly to mammals."** Worms have RNA-dependent RNA polymerases and germline mechanisms that amplify small RNAs, which mammals lack in the same form.

**Conclusion**

Epigenetic inheritance spans two levels: the faithful copying of chromatin and expression states through cell division, which is well understood and essential for cell identity, and the transmission of states between organismal generations, which is robust in plants, fungi, and nematodes but constrained and debated in mammals by extensive germline and embryonic reprogramming. DNA methylation, histone marks, small RNAs, and self-templating proteins carry information, and read-write feedback allows marks to be restored after replication. Imprinting is the clearest mammalian example, while claims of transgenerational inheritance of environmentally induced traits require careful controls to distinguish true transmission from direct exposure and confounders. Major open questions include the identity and sufficiency of sperm carriers, the relevance of results across species, and the extent to which epigenetic inheritance matters for human health and evolution.

**Related Topics**

- DNA methylation maintenance and reprogramming
- Genomic imprinting and imprinting disorders
- Histone modifications and read-write feedback
- Polycomb and Trithorax cellular memory
- Germline reprogramming and primordial germ cells
- Small RNAs, piRNAs, and transposon silencing
- RNA-directed DNA methylation and paramutation in plants
- Transgenerational RNAi in *C. elegans*
- Developmental Origins of Health and Disease (DOHaD)
- Sperm RNA and paternal effects
- Metastable epialleles (*Avy*, *AxinFu*)
- Trained immunity and innate immune memory
- Epigenetic clocks and aging
- Epigenome editing with dCas9 fusions