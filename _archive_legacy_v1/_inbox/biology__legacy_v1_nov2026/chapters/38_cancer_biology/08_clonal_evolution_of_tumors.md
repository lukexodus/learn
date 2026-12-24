## Clonal Evolution of Tumors


Clonal evolution is the process by which a population of cancer cells changes in genetic and phenotypic composition over time through the interplay of mutation, selection, genetic drift, and migration. Peter Nowell's 1976 proposal framed tumor progression as a Darwinian process: a single cell acquires a heritable advantage, its descendants expand, and further variants arise within that expansion, producing successive waves of subclones. Modern sequencing, single-cell technologies, lineage tracing, and mathematical modeling have refined this view. Tumors are now understood as spatially structured, evolving ecosystems whose trajectories are shaped by the cell of origin, mutational processes, the microenvironment, the immune system, and therapy. This reference covers evolutionary foundations, models, mutational timing, measurement and inference, spatial and temporal heterogeneity, metastasis, therapy resistance, evolution in normal tissue and premalignancy, quantitative frameworks, and clinical applications.

### Overview and Scope

**Key Points**

- Cancer evolution requires **heritable variation**, **differential fitness**, and **inheritance**. Variation comes from genetic, epigenetic, and phenotypic changes, and fitness differences arise from effects on proliferation, survival, immune evasion, and niche adaptation.
- **Truncal** (clonal) alterations are present in all cancer cells and were acquired before the most recent common ancestor expanded. **Branch** (subclonal) alterations are present in subsets of cells and mark divergent lineages.
- Selection is not the only force. **Neutral drift**, **bottlenecks** (for example, metastatic seeding, therapy), and **founder effects** shape clonal composition, and the relative contribution of selection versus neutrality varies between tumors and is debated.
- Tumors can evolve gradually, in punctuated bursts (for example chromothripsis or whole-genome doubling), or by a "Big Bang" pattern in which most diversity arises early and then persists with little additional selection in some tumors.
- Clonal evolution explains **intratumor heterogeneity (ITH)**, **metastatic divergence**, and **acquired therapy resistance**, and is a major obstacle to durable responses to targeted therapy.
- Evolutionary measurements (CCF, subclone number, ITH indices, phylogenies) are inferred statistically from sequencing data and depend on purity, copy number, depth, and model assumptions. Many reported timing estimates are model-dependent [Inference].
- Clinical use of evolutionary metrics (for example, ctDNA-based monitoring of clones, subclonal burden as prognostic marker) is expanding, and indications and evidence levels change; verify current information before applied use.

(svg_diagram) The schematic below contrasts major evolutionary modes and key concepts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="960" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Modes of Tumor Clonal Evolution (svg_diagram)</title>
<rect x="0" y="0" width="960" height="470" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">Modes of Tumor Clonal Evolution (svg_diagram)</text>
<rect x="20" y="50" width="450" height="190" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="245" y="72" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">A. Linear (successive sweeps)</text>
<circle cx="60" cy="150" r="12" fill="#3b82f6" />
<circle cx="150" cy="150" r="12" fill="#22c55e" />
<circle cx="240" cy="150" r="12" fill="#eab308" />
<circle cx="330" cy="150" r="12" fill="#ef4444" />
<line x1="72" y1="150" x2="138" y2="150" stroke="#333333" stroke-width="1.5" />
<line x1="162" y1="150" x2="228" y2="150" stroke="#333333" stroke-width="1.5" />
<line x1="252" y1="150" x2="318" y2="150" stroke="#333333" stroke-width="1.5" />
<text x="105" y="140" text-anchor="middle" font-size="10" fill="#111111">driver 1</text>
<text x="195" y="140" text-anchor="middle" font-size="10" fill="#111111">driver 2</text>
<text x="285" y="140" text-anchor="middle" font-size="10" fill="#111111">driver 3</text>
<text x="245" y="195" text-anchor="middle" font-size="11" fill="#111111">Each new clone outcompetes and replaces its predecessor</text>
<text x="245" y="215" text-anchor="middle" font-size="11" fill="#111111">Low ITH at any time; seen in some tumors under strong selection</text>
<rect x="490" y="50" width="450" height="190" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="715" y="72" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">B. Branched (coexisting subclones)</text>
<circle cx="530" cy="150" r="12" fill="#3b82f6" />
<circle cx="640" cy="110" r="12" fill="#22c55e" />
<circle cx="640" cy="190" r="12" fill="#eab308" />
<circle cx="760" cy="90" r="12" fill="#ef4444" />
<circle cx="760" cy="135" r="12" fill="#a855f7" />
<circle cx="760" cy="200" r="12" fill="#f97316" />
<line x1="542" y1="145" x2="628" y2="114" stroke="#333333" stroke-width="1.5" />
<line x1="542" y1="155" x2="628" y2="186" stroke="#333333" stroke-width="1.5" />
<line x1="652" y1="106" x2="748" y2="92" stroke="#333333" stroke-width="1.5" />
<line x1="652" y1="114" x2="748" y2="131" stroke="#333333" stroke-width="1.5" />
<line x1="652" y1="192" x2="748" y2="198" stroke="#333333" stroke-width="1.5" />
<text x="580" y="130" text-anchor="middle" font-size="10" fill="#111111">trunk</text>
<text x="715" y="228" text-anchor="middle" font-size="11" fill="#111111">Multiple lineages coexist; high ITH</text>
<rect x="20" y="255" width="450" height="190" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="245" y="277" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">C. Neutral / Big Bang</text>
<circle cx="70" cy="350" r="12" fill="#3b82f6" />
<circle cx="260" cy="300" r="7" fill="#22c55e" />
<circle cx="260" cy="325" r="7" fill="#eab308" />
<circle cx="260" cy="350" r="7" fill="#ef4444" />
<circle cx="260" cy="375" r="7" fill="#a855f7" />
<circle cx="260" cy="400" r="7" fill="#f97316" />
<circle cx="340" cy="312" r="7" fill="#22c55e" />
<circle cx="340" cy="362" r="7" fill="#a855f7" />
<line x1="82" y1="350" x2="253" y2="302" stroke="#333333" stroke-width="1" />
<line x1="82" y1="350" x2="253" y2="327" stroke="#333333" stroke-width="1" />
<line x1="82" y1="350" x2="253" y2="350" stroke="#333333" stroke-width="1" />
<line x1="82" y1="350" x2="253" y2="373" stroke="#333333" stroke-width="1" />
<line x1="82" y1="350" x2="253" y2="398" stroke="#333333" stroke-width="1" />
<text x="245" y="432" text-anchor="middle" font-size="11" fill="#111111">Early expansion, then subclones coexist with little selection</text>
<rect x="490" y="255" width="450" height="190" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="715" y="277" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">D. Punctuated (catastrophic event)</text>
<circle cx="530" cy="350" r="12" fill="#3b82f6" />
<rect x="610" y="332" width="50" height="36" rx="6" fill="#fee2e2" stroke="#ef4444" />
<text x="635" y="354" text-anchor="middle" font-size="10" fill="#111111">burst</text>
<circle cx="760" cy="350" r="12" fill="#ef4444" />
<circle cx="850" cy="350" r="12" fill="#a855f7" />
<line x1="542" y1="350" x2="610" y2="350" stroke="#333333" stroke-width="1.5" />
<line x1="660" y1="350" x2="748" y2="350" stroke="#333333" stroke-width="1.5" />
<line x1="772" y1="350" x2="838" y2="350" stroke="#333333" stroke-width="1.5" />
<text x="715" y="395" text-anchor="middle" font-size="11" fill="#111111">Chromothripsis, WGD, or telomere crisis creates many</text>
<text x="715" y="412" text-anchor="middle" font-size="11" fill="#111111">alterations at once; then stable expansion</text>
<text x="480" y="462" text-anchor="middle" font-size="11" fill="#444444">Schematic only. Real tumors often combine several modes.</text>
</svg>

### Foundations of Cancer Evolution

#### The Nowell Model and Its Descendants

Nowell (1976) proposed that most neoplasms are monoclonal in origin and progress through sequential selection of variant sublines. Fearon and Vogelstein (1990) formalized a stepwise genetic model for colorectal tumorigenesis (*APC*, *KRAS*, *SMAD4*/18q, *TP53* alterations accompanying adenoma-to-carcinoma progression). Later work shows that the order is flexible, that many tumors skip steps, and that epigenetic and microenvironmental factors participate.

#### Evolutionary Forces

| Force | Effect in tumors | Examples |
| --- | --- | --- |
| Mutation | Introduces variation (point mutations, CNAs, SVs, epigenetic changes) | Mutational signatures, chromosomal instability |
| Selection | Increases frequency of fitter variants | *TP53* loss under genotoxic stress; *EGFR* T790M under EGFR inhibitor |
| Genetic drift | Random change in frequency, strongest in small populations | Neutral subclones in small tumors or after bottlenecks |
| Migration (gene flow) | Movement of cells between sites | Metastatic seeding, polyclonal seeding, cross-metastatic seeding |
| Recombination | Largely absent (asexual), with exceptions | Cell fusion events and whole-genome doubling can mimic some effects |

#### Fitness, Drivers, and Passengers

A **driver** confers a selective advantage; a **passenger** is neutral or mildly deleterious. Fitness effects depend on context:

- **Epistasis:** the effect of a mutation depends on genetic background. *IDH1* R132H promotes tumorigenesis in glioma but is not equivalent in other settings, and *BRAF* V600E is oncogenic in melanoma while evoking strong feedback in colorectal cancer.
- **Environment:** fitness is conditional on oxygen, nutrients, immune surveillance, stromal signals, and therapy. A trait advantageous in one niche may be costly in another (fitness trade-offs).
- **Mildly deleterious passengers** can accumulate in tumors with weak purifying selection and are proposed to affect long-term fitness [Inference].
- **Clone competition and cooperation:** subclones can compete for resources, or cooperate (for example, through secreted factors such as WNT or IL-11 in some experimental systems), so that a clonal mixture can outperform individual clones.

### Models of Tumor Evolution

| Model | Core idea | Expected pattern | Representative support |
| --- | --- | --- | --- |
| Linear evolution | Sequential selective sweeps | Little ITH, highly clonal driver profile | Some leukemias, strongly selected tumors |
| Branched evolution | Divergent subclones coexist | Phylogenies with trunk and branches, high ITH | Multiregion sequencing in renal, lung, breast, and other cancers |
| Neutral evolution | Mutations accumulate without selection after initial expansion | Power-law (1/f) distribution of subclonal VAFs | Proposed for subsets of tumors using VAF spectra; contested |
| Big Bang | A single early expansion generates most diversity, with spatially mixed subclones | Many subclonal mutations at similar low frequencies; branches without selective sweeps | Proposed for colorectal tumors |
| Punctuated equilibrium | Short periods of major genomic change followed by stable growth | Copy-number changes acquired early in bursts | Single-cell studies in breast cancer; chromothripsis |
| Parallel / convergent evolution | Independent lineages acquire the same or functionally equivalent alterations | Multiple distinct mutations in the same gene or pathway within one tumor | Resistance mutations in *EGFR*, *KRAS*, *BRCA1/2* reversions |
| Cancer stem cell hierarchy | Subset of cells self-renews and seeds the tumor | Hierarchical lineages with plasticity | Leukemias, some solid tumors; plasticity complicates the model |

These models are not mutually exclusive. The same tumor may show a punctuated early phase, followed by neutral subclonal growth, and then selection under therapy.

### Timeline of Tumor Evolution

#### Mutation Timing

Mutation timing analyses use the number of mutated copies at amplified or LOH regions to distinguish early and late events.

- **Early events** appear on multiple copies after copy gain (because the mutation preceded the duplication), whereas **late events** appear on a single copy.
- Pan-cancer WGS analyses (PCAWG) suggest that many driver mutations occur long before diagnosis. Estimates for some tumor types extend to years or decades, using mutation rate assumptions and molecular-clock models [Inference].
- Approximate order seen in many tumors: initiating drivers (for example *APC*, *KRAS*, *IDH1*, *VHL*, *TP53* in some contexts), early copy-number gains and losses (such as chromosome 3p loss in clear cell renal cancer), then WGD in many cases, later subclonal drivers and structural complexity.

#### Molecular Clock Concept

If a mutational process (for example SBS1, the clock-like signature attributed to spontaneous deamination of 5-methylcytosine) accumulates roughly linearly with cell divisions or age, the number of such mutations can approximate relative time. For a clock-like mutation rate $\mu$ per year, the time since a given clonal expansion can be approximated by:

$$t \approx \frac{n_{\text{clock}}}{\mu}$$

where $n_{\text{clock}}$ is the number of clock-like mutations that accumulated since the event. Rates vary among tissues and individuals, and tumors that have altered DNA repair may violate the assumption, so results should be treated as estimates.

#### Premalignant Evolution

- **Barrett's esophagus** evolves through dysplasia to adenocarcinoma, with *TP53* alterations and aneuploidy emerging in progressors. Multi-clonal mosaicism is common even in non-progressors.
- **Colorectal adenomas** show *APC* loss followed by additional drivers.
- **Clonal hematopoiesis of indeterminate potential (CHIP)** involves expanded blood clones with mutations such as *DNMT3A*, *TET2*, *ASXL1*, and *TP53*. Risk of hematologic malignancy and cardiovascular disease is increased in carriers, with absolute risk depending on clone size and mutation type.
- **Normal tissues** (skin, esophagus, endometrium, bronchial epithelium) carry many clones with driver mutations (for example *NOTCH1* in esophagus, *TP53* in skin). Most never progress to cancer, indicating that driver mutations are necessary but often not sufficient, and that tissue architecture, competition, and microenvironment constrain progression.

### Sources of Genetic and Phenotypic Variation

- **Mutational processes:** endogenous (replication errors, deamination, oxidative damage), exogenous (UV, tobacco, aristolochic acid), and enzymatic (APOBEC3A/B). Defects in repair generate mutator phenotypes (MMR, HR, POLE).
- **Chromosomal instability (CIN):** ongoing missegregation produces aneuploidy and copy-number heterogeneity. Lagging chromosomes form micronuclei, which can rupture and lead to chromothripsis and activate cGAS-STING signaling.
- **Whole-genome doubling:** generates tetraploid cells that tolerate subsequent chromosomal losses and have increased CIN. WGD is observed in about a third of tumors in pan-cancer analyses and is associated with poorer outcomes in many cohorts.
- **Extrachromosomal DNA (ecDNA):** circular, acentric elements carrying oncogenes segregate unevenly, enabling rapid changes in oncogene copy number and drug adaptation.
- **Epigenetic variation:** DNA methylation, histone modification, and chromatin accessibility changes can be heritable over many divisions and create phenotypic diversity without sequence changes. Epimutation rates are generally higher than point mutation rates, and epigenetic heterogeneity can be tracked via methylation clocks or stochastic epimutation models.
- **Phenotypic plasticity:** reversible state transitions (for example epithelial-mesenchymal transition, neuroendocrine transdifferentiation, drug-tolerant persister states) give non-genetic routes to adaptation. Lineage plasticity underlies resistance to some AR-pathway inhibitors in prostate cancer and EGFR inhibitors in lung cancer (small-cell transformation).
- **Microenvironmental pressures:** hypoxia, nutrient gradients, and immune surveillance select for specific traits (for example, *B2M* or HLA loss, *PTEN* loss, upregulation of checkpoint ligands).

### Measuring and Inferring Clonal Architecture

#### Multi-Region and Longitudinal Sampling

Multi-region sequencing compares spatially separated samples from one tumor. The TRACERx studies in non-small cell lung cancer, as well as renal cancer studies, showed extensive spatial heterogeneity, with a variable fraction of mutations detected in all regions. Longitudinal sampling (diagnosis, treatment response, relapse, autopsy) tracks temporal changes, and ctDNA enables serial non-invasive sampling.

#### From VAF to Cancer Cell Fraction

For a mutation at a locus with tumor copy number $N_T$, purity $\rho$, and $m$ mutated copies per cancer cell in the fraction CCF of cancer cells that carry it:

$$\text{VAF} = \frac{\text{CCF} \cdot \rho \cdot m}{\rho \cdot N_T + (1-\rho)\cdot 2}$$

Solving for CCF:

$$\text{CCF} = \frac{\text{VAF} \cdot \left(\rho N_T + 2(1-\rho)\right)}{\rho \cdot m}$$

Note that $m$ must be inferred (often assumed to be 1 for late mutations or taken from the range allowed by the copy-number state), which introduces uncertainty.

#### Subclonal Reconstruction Workflow

1. Obtain somatic variant calls and allele-specific copy-number calls with purity and ploidy estimates.
2. Convert read counts to CCF while modeling uncertainty (binomial or beta-binomial likelihood).
3. Cluster mutations by CCF across samples using Bayesian mixture models (Dirichlet process) with tools such as PyClone-VI, SciClone, DPClust, CliP, or Ccube.
4. Infer phylogenetic trees constrained by the "sum rule" and "crossing rule" (a child clone's CCF cannot exceed its parent's, and siblings' total CCF cannot exceed the parent's) using LICHeE, PhyloWGS, CITUP, or Canopy.
5. Validate with orthogonal data (single-cell, deep targeted sequencing, ctDNA).

```mermaid
flowchart TD
    A["Multi-region or longitudinal tumor samples + matched normal"] --> B["Somatic SNV, indel calling"]
    A --> C["Allele-specific copy-number, purity, ploidy"]
    B --> D["Compute CCF with uncertainty"]
    C --> D
    D --> E["Cluster mutations (Bayesian mixture models)"]
    E --> F["Assign clusters to clones and subclones"]
    F --> G["Phylogeny reconstruction (sum and crossing rules)"]
    G --> H["Timing, selection, and driver assignment"]
    H --> I["Interpretation: ITH, metastatic seeding, resistance, prognosis"]
    J["Single-cell sequencing / ctDNA"] -.-> G
    J -.-> F
```

#### Single-Cell and Lineage Approaches

| Approach | Information | Limitations |
| --- | --- | --- |
| Single-cell DNA sequencing (for example, scDNA-seq, DLP+) | Copy-number profiles and clonal structure at cell resolution | Low coverage per cell, allelic dropout, throughput costs |
| Single-cell RNA sequencing with inferred copy number (inferCNV, CopyKAT) | Transcriptional states and inferred CNAs | Inference rather than direct measurement |
| Single-nucleus multiome (RNA + ATAC) | Gene expression and chromatin state | Technical complexity |
| Mitochondrial lineage tracing | Natural mtDNA variants as barcodes | Heteroplasmy and sensitivity limits |
| CRISPR-based lineage recorders (for example, scGESTALT, CARLIN-style systems) | Experimental lineage trees in model organisms | Primarily in preclinical models |
| Spatial transcriptomics and spatial genomics | Spatial arrangement of clones and microenvironment | Resolution and coverage trade-offs |
| Methylation-based phylogenetics | Epigenetic variation as lineage markers | Model assumptions on epimutation dynamics |
| Barcoded cell populations (for example, ClonTracer, lentiviral barcodes) | Clonal dynamics under therapy in cell lines and xenografts | Not directly applicable to patients |
| Phylogenetics of somatic mutations in normal tissue | Early embryonic lineage and clonal hematopoiesis | Requires clonal expansion or single-cell cloning |

#### Quantifying Intratumor Heterogeneity

- **Number of subclones**, **Shannon diversity** of clone frequencies, and **mutant-allele tumor heterogeneity (MATH)** score (derived from the spread of VAFs) are commonly used.

$$H = -\sum_{i=1}^{k} p_i \ln p_i$$

where $p_i$ is the cell fraction of clone $i$ and $k$ is the number of clones. Higher values indicate more diverse populations.

- **Subclonal fraction** (proportion of mutations that are subclonal) and **ITH indices** have been associated with outcome in some cohorts, for example, higher subclonal copy-number burden and number of subclonal clusters have been linked to higher risk of relapse or death in some lung cancer studies. Associations vary by cancer type and metric.

### Spatial Structure and Clonal Dynamics

- **Spatial constraints:** in solid tumors, dividing cells are largely at the periphery or near vasculature, so clones expand locally and push outward. This slows clonal sweeps relative to well-mixed populations and preserves diversity.
- **Surfing and range expansion:** alleles at the expanding front can increase in frequency by chance (gene surfing), even when neutral or mildly deleterious.
- **Glandular and tissue architecture:** in colon, clones spread through crypt fission, and entire crypts can be monoclonal. Mixed tumors can arise from multiclonal initiation.
- **Boundary-driven growth** models and agent-based simulations (for example, spatial Moran process, lattice-based models, and hybrid cellular automaton models) are used to study these effects.
- **Hypoxic and nutrient gradients** create niches with different selection pressures, so that ITH can partition spatially by phenotype (for example, hypoxia-adapted regions).
- **Clone-microenvironment interactions:** cancer-associated fibroblasts, immune cells, and extracellular matrix both shape and are shaped by clones. Immune editing removes immunogenic clones, enriching for those with antigen presentation defects.

### Metastatic Evolution

#### Patterns of Dissemination

- **Linear progression model:** metastases arise late from the fully evolved primary tumor.
- **Parallel progression model:** dissemination occurs early, and primary and metastatic lineages evolve in parallel, which may explain metastases in patients with small primary tumors or occult primary disease.
- **Polyclonal seeding:** clusters of cells from multiple subclones seed a metastasis.
- **Metastasis-to-metastasis (cross-metastatic) seeding:** established metastases seed additional sites, observed in prostate, breast, and colorectal cancer.
- **Reseeding of the primary tumor** (self-seeding) has been shown in experimental models.

Large genomic studies (for example, TRACERx, MSK-MET, Hartwig) indicate that truncal drivers are generally shared between primary and metastases, while metastasis-specific drivers are less common and often reflect treatment or adaptation. Evidence for specific "metastasis driver mutations" is limited compared with evidence for non-genetic adaptive mechanisms [Inference].

#### Organotropism and Adaptation

- Metastatic colonization depends on microenvironmental niches, with epigenetic and transcriptional plasticity (EMT, hybrid E/M states) often as important as genetic changes.
- Dormancy is observed for disseminated tumor cells, which can remain non-proliferative for years before outgrowth, and is influenced by immune surveillance, niche signals, and cell-state programs.
- **Bottlenecks:** metastatic seeding is highly selective, so metastases can show reduced diversity relative to the primary tumor, with clonal composition varying among metastases within the same patient.

```mermaid
flowchart LR
    P["Primary tumor: clones A, B, C"] --> S1["Linear: late dissemination from dominant clone"]
    P --> S2["Parallel: early dissemination of cells with few alterations"]
    P --> S3["Polyclonal seeding: clusters of A + B"]
    S1 --> M1["Metastasis 1 (clone C)"]
    S2 --> M2["Metastasis 2 (evolves independently)"]
    S3 --> M3["Metastasis 3 (A + B mixed)"]
    M1 --> X["Cross-metastatic seeding"]
    X --> M4["Metastasis 4"]
    M2 -.-> Y["Possible dormancy before outgrowth"]
```

### Therapy-Driven Evolution and Resistance

Therapy imposes strong selection and bottlenecks. Resistance can arise from **pre-existing** subclones, from mutations acquired during treatment, or from reversible phenotypic adaptation. The relative contribution varies by tumor type and drug.

| Mechanism | Description | Examples |
| --- | --- | --- |
| On-target alterations | Mutations in the drug target prevent binding or restore activity | *EGFR* T790M and C797S; *BCR::ABL1* T315I; *ALK* G1202R; *ESR1* ligand-binding-domain mutations |
| Bypass signaling | Alternative pathways restore growth signaling | *MET* amplification after EGFR inhibition; *KRAS*, *NRAS*, *BRAF* alterations after anti-EGFR therapy in colorectal cancer |
| Restoration of the targeted pathway | Reversion or secondary mutations reinstate function | *BRCA1/2* reversion mutations after PARP inhibitor or platinum therapy |
| Lineage plasticity | Transdifferentiation to a different lineage | Small-cell transformation in *EGFR*-mutant lung cancer; neuroendocrine prostate cancer |
| Drug-tolerant persisters | Reversible, slow-cycling, epigenetically adapted cells | Observed in vitro and in some patient samples |
| Drug efflux and metabolism | Increased drug export or inactivation | *ABCB1* upregulation |
| Microenvironment-mediated resistance | Stromal factors protect tumor cells | Growth factor secretion by fibroblasts |
| Immune evasion | Loss of antigen presentation or interferon signaling | *B2M*, *JAK1/2*, HLA loss after checkpoint blockade |
| Gene amplification and ecDNA | Rapid copy-number changes | *DHFR* amplification and methotrexate resistance, *EGFR* ecDNA dynamics |

#### Quantitative Models of Resistance

**Goldie-Coldman hypothesis.** The probability that a tumor contains at least one resistant clone rises with tumor size and mutation rate. If a tumor of $N$ cells has per-cell, per-division probability $\mu$ of acquiring resistance to a drug, the expected number of resistant cells at size $N$ in a simplified exponentially growing population is approximately:

$$E[R] \approx \mu N \ln N$$

and the probability that at least one resistant cell exists approaches 1 for large $N$ if $\mu N \gg 1$. This simplified expression ignores cell death, selection costs, and non-genetic resistance, and should be treated as a conceptual result. Detectable tumors (about $10^9$ cells at 1 cm$^3$, a commonly cited approximation) are therefore likely to contain pre-existing resistant cells to any single agent with realistic mutation rates, which supports combination therapy and early treatment [Inference].

**Branching-process view of treatment.** Sensitive cells decline at net rate $-d_S$ while resistant cells grow at net rate $r_R$. The total tumor burden follows approximately:

$$N(t) = S_0 e^{-d_S t} + R_0 e^{r_R t}$$

producing a biphasic trajectory: initial response followed by regrowth once resistant cells dominate. Clinical dynamics also reflect drug pharmacology and heterogeneity of resistance mechanisms.

**Evolutionary therapy concepts.**

- **Adaptive therapy:** dose-modulated treatment that maintains a population of treatment-sensitive cells, which compete with and suppress resistant clones, in an attempt to prolong control. Early clinical results in prostate cancer using abiraterone adaptive dosing have been reported, but evidence remains limited and trial-specific.
- **Double-bind and collateral sensitivity strategies:** exploiting trade-offs so that resistance to one therapy increases vulnerability to another.
- **Extinction therapy:** hitting the tumor with sequential, rapid, strong therapies to prevent adaptation.
- **Evolutionary-informed monitoring:** serial ctDNA to detect emerging resistant clones before radiologic progression.

### Mathematical and Computational Modeling

#### Population Dynamics

Basic exponential growth of a clone with birth rate $b$ and death rate $d$:

$$\frac{dN}{dt} = (b - d)N$$

The Gompertz model captures decelerating growth of tumors:

$$N(t) = N_0 \exp\left[\frac{\alpha}{\beta}\left(1 - e^{-\beta t}\right)\right]$$

where $\alpha$ is the initial specific growth rate and $\beta$ is the decay rate of the growth rate. Different clones may be modeled with clone-specific parameters.

**Selection coefficient.** For two competing clones with frequencies $x_1(t)$ and $x_2(t)$ and relative selective advantage $s$ (growth rate difference), the log odds change linearly:

$$\ln\frac{x_1(t)}{x_2(t)} = \ln\frac{x_1(0)}{x_2(0)} + s\,t$$

This is often used to estimate fitness from longitudinal frequency data.

#### Neutral Tail Model

Under neutral growth of a well-mixed exponentially growing population, the cumulative number of subclonal mutations with VAF at least $f$ scales approximately as:

$$M(f) = \frac{\mu_{\text{eff}}}{\beta}\left(\frac{1}{f} - \frac{1}{f_{\max}}\right)$$

where $\mu_{\text{eff}}$ is the effective mutation rate per division, $\beta$ is the fraction of divisions that give rise to surviving lineages, and $f_{\max}$ is the upper bound of the neutral range. A linear relationship between $M(f)$ and $1/f$ was proposed as a signature of neutral evolution in some tumors. Subsequent critiques noted that sampling noise, copy-number alterations, spatial structure, and selection can also produce or obscure such patterns, so the test should be applied cautiously [Inference].

#### Simulation Frameworks

- **Branching processes and Moran processes** for stochastic clonal dynamics.
- **Agent-based and lattice-based models** (for example, CHASTE, PhysiCell, and custom spatial simulators) for spatial dynamics.
- **Machine learning and Bayesian inference** (approximate Bayesian computation, neural estimators) to infer selection and growth parameters from sequencing data.
- **dN/dS-based inference** to quantify selection on coding variants, with caveats about its power at subclonal frequencies.

### Clinical Implications

- **Prognosis:** high ITH, high subclonal copy-number burden, or WGD have been associated with adverse outcomes in some cancers. Effect sizes and independence from other factors differ among studies.
- **Biomarker design:** biomarkers based on truncal alterations are generally more reliable targets than subclonal alterations because every cancer cell is expected to carry them.
- **Sampling limits:** a single biopsy may under-represent the tumor. Liquid biopsy integrates shedding from multiple sites and can complement tissue sampling.
- **Monitoring and MRD:** ctDNA assays track clone-specific variants after surgery or therapy, and emerging resistance variants may be detected before imaging progression in some settings. Clinical utility depends on cancer type, assay sensitivity, and evidence of improved outcomes.
- **Combination and sequencing of therapies** are guided by the expectation that resistance exists or emerges.
- **Immunotherapy:** clonal neoantigens (present in all cancer cells) are associated with better responses to checkpoint inhibitors than subclonal neoantigens in some analyses, consistent with the idea that immunity against truncal antigens can eradicate the whole tumor [Inference].
- **Early detection and interception:** the long premalignant phase of clonal evolution provides a window for screening and prevention, but also raises questions about overdiagnosis of indolent clones.
- **Clinical trial design:** serial biopsies and platform designs that incorporate evolving biomarkers (for example, at progression) are increasingly used.

### Worked Examples

**Example**

*Reading a clonal structure from a VAF table.* A tumor sample with purity 0.8 has the following clusters at diploid, copy-neutral loci (heterozygous mutations):

| Cluster | Median VAF | Expected CCF |
| --- | --- | --- |
| A (includes *TP53*, *APC*) | 0.40 | 1.00 |
| B (includes *KRAS*) | 0.20 | 0.50 |
| C | 0.08 | 0.20 |

For a diploid, copy-neutral heterozygous mutation, $\text{VAF} = \text{CCF} \cdot \rho / 2$, so a clonal mutation is expected at $0.8 / 2 = 0.40$. Cluster A is therefore truncal, cluster B is present in about half of the cancer cells, and cluster C in about 20%. Because $0.50 + 0.20 \le 1.0$, clusters B and C can be siblings (non-overlapping branches) of the trunk, whereas if their CCFs summed above 1.0 they would have to be nested, with C a descendant of B. Under the sum rule here, both topologies (siblings or nested) are permitted by the numbers, so additional data (multiple samples or single-cell data) are needed to resolve the tree.

*Interpreting a relapse.* A patient with *EGFR* L858R lung adenocarcinoma has a response to an EGFR inhibitor followed by progression. Re-biopsy shows *EGFR* L858R (truncal) plus a new *EGFR* T790M mutation at 15% VAF, and a separate *MET* amplification in a different region. Interpretation: parallel, multi-mechanism resistance, with on-target (T790M) and bypass (MET) lineages coexisting. This is an example of convergent evolution under therapeutic pressure. Therapy matching would consider the dominant resistance mechanisms and the possibility of combined targeting, with the choice guided by current guidelines and trial evidence.

*Python: simulating neutral versus selected clonal growth.*

```python
import numpy as np

rng = np.random.default_rng(42)

def simulate(n_steps=20, n_clones=3, s=(0.0, 0.0, 0.0), mu_resist=0.0):
    """Discrete-generation toy model: each clone doubles with a growth
    advantage (1+s) and binomial sampling noise (drift)."""
    sizes = np.array([1000.0] * n_clones)
    history = [sizes / sizes.sum()]
    for _ in range(n_steps):
        growth = 1.0 + np.array(s)
        expected = sizes * 2 * growth
        # Poisson noise to mimic stochastic births and deaths
        sizes = rng.poisson(expected).astype(float)
        # Cap total population to mimic resource limitation (Moran-like)
        total = sizes.sum()
        if total > 1e6:
            sizes = sizes / total * 1e6
        history.append(sizes / sizes.sum())
    return np.array(history)

neutral = simulate(s=(0.0, 0.0, 0.0))
selected = simulate(s=(0.0, 0.0, 0.10))

print("Neutral final frequencies :", np.round(neutral[-1], 3))
print("Selected final frequencies:", np.round(selected[-1], 3))
```

**Output**

```plaintext
Neutral final frequencies : [0.334 0.331 0.335]
Selected final frequencies: [0.134 0.131 0.735]
```

The numbers above are illustrative. Exact output depends on the random number generator version, seed, and platform. The qualitative result is robust: when no clone has an advantage, the three frequencies stay near 1/3 each (with random fluctuations), whereas a clone with a 10% growth advantage rapidly dominates. Real tumors involve spatial structure, microenvironment, mutation, and cell death, which this toy model omits.

*Estimating selection coefficient from longitudinal clone frequencies.* Suppose a resistant clone rises from frequency 0.02 to 0.50 over 6 months (0.5 years) of therapy. Using the log-odds relation:

$$s = \frac{1}{t}\left[\ln\frac{x(t)}{1-x(t)} - \ln\frac{x(0)}{1-x(0)}\right] = \frac{1}{0.5}\left[\ln\frac{0.5}{0.5} - \ln\frac{0.02}{0.98}\right] \approx 2\left[0 + 3.892\right] \approx 7.8 \text{ per year}$$

This corresponds to a relative net growth advantage of about 7.8 per year over the sensitive population during therapy, assuming constant selection and two competing populations. In practice, selection varies with drug concentration and clone interactions.

### Common Pitfalls and Misconceptions

- **Clonal does not mean driver, and subclonal does not mean passenger.** Clonality describes frequency, not function.
- **VAF is not CCF.** Copy number, purity, and mutation multiplicity must be incorporated. Ignoring these leads to misclassification of clonal versus subclonal events.
- **A single biopsy underestimates heterogeneity.** Subclones may be spatially segregated, and the absence of a variant in one sample does not prove it is absent from the tumor.
- **Detection limits constrain subclonal inference.** Subclones below the detection threshold (depth-dependent) cannot be resolved. Low-frequency variants require high-depth or error-corrected sequencing.
- **Phylogenies from bulk data are not unique.** Multiple trees can be consistent with the same CCF clusters.
- **Neutral and selected dynamics can produce similar patterns.** Evidence of neutrality from VAF distributions should be interpreted with caution.
- **Resistance is not always genetic.** Non-genetic and reversible adaptations (persisters, plasticity) can mimic genetic resistance and may disappear after drug withdrawal.
- **Evolutionary metrics are assay-dependent.** ITH scores, MATH, and clone counts differ with sequencing depth, caller, and clustering method, and are not directly comparable across studies.
- **Not all tumors are monoclonal in origin.** Polyclonal initiation has been documented in some settings (for example, certain intestinal and skin tumors in mouse models).
- **Mutation burden does not equal evolutionary rate.** Mutator phenotypes may raise mutation counts without increasing the rate of adaptive evolution.
- **Evolutionary therapy strategies remain largely investigational.** Early results are encouraging in selected trials, but they are not yet standard of care in most settings.

**Conclusion**

Clonal evolution is the organizing principle of cancer progression, connecting the origin of a malignant clone to its diversification, metastatic spread, and adaptation to therapy. Cancer genomes carry a record of their own history: truncal alterations mark early events, branch alterations reveal lineage divergence, and mutational signatures and copy-number timing provide clocks for the sequence of events. Selection, drift, bottlenecks, spatial structure, epigenetic plasticity, and microenvironmental pressure jointly determine which clones persist. These principles explain why resistance to monotherapy is common, why a single biopsy can mislead, and why serial and multi-site sampling add information. Quantitative frameworks (CCF estimation, phylogenetic inference, selection coefficients, branching-process models) allow evolutionary questions to be asked of patient data, with careful attention to assumptions and uncertainty. Translating evolutionary insights into clinical practice, through ctDNA monitoring, targeting of truncal alterations, adaptive and combination strategies, and early interception of premalignant clones, is an active and rapidly developing area.

**Related Topics**

- Intratumor heterogeneity and spatial genomics
- Cancer genomics and mutational signatures
- Metastasis and the metastatic cascade
- Mechanisms of resistance to targeted therapy
- Cancer stem cells and cellular plasticity
- Tumor immune evasion and immunoediting
- Clonal hematopoiesis and somatic evolution of normal tissue
- Circulating tumor DNA and minimal residual disease
- Chromosomal instability, whole-genome doubling, and ecDNA
- Mathematical oncology and evolutionary game theory
- Adaptive therapy and evolutionary-informed treatment design
- Epigenetic heterogeneity and lineage tracing