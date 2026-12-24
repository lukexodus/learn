## Topologically Associating Domains


### Overview

**Topologically associating domains (TADs)** are contiguous genomic regions, typically hundreds of kilobases to about a megabase in mammals, within which DNA sequences contact one another more frequently than they contact sequences outside the region. They were identified in 2012 by chromosome conformation capture studies (Hi-C) in mouse and human cells (Dixon et al.) and in parallel in *Drosophila* (Nora et al. and Sexton et al.).

TADs are visible in Hi-C contact maps as squares or triangles of enriched contact frequency along the diagonal, separated by **boundaries** at which contact frequency drops sharply. They partition the linear genome into insulated neighborhoods that constrain which enhancers and promoters can communicate.

**Key Points**

- TADs are a layer of genome organization between chromatin loops and A/B compartments, and sit within chromosome territories.
- In mammals, the dominant mechanism is **loop extrusion**: the cohesin complex extrudes DNA loops until it is blocked by **CTCF** proteins bound in a convergent orientation at TAD boundaries.
- TAD boundaries are enriched for CTCF binding sites, cohesin, housekeeping genes, tRNA genes, and active promoters.
- TADs help restrict enhancer–promoter communication, and disruption of boundaries can cause developmental disease and cancer through enhancer hijacking.
- TADs are not rigid structures. Single-cell imaging shows that domain-like structures are variable from cell to cell, and the population-averaged TAD in a Hi-C map reflects the statistical preference for contacts, not a fixed fold.
- The definition, number, and functional necessity of TADs remain partly method-dependent, and the field uses several related terms (TADs, contact domains, loop domains, insulated neighborhoods).

### Definition and Related Structures

| Term | Meaning |
| --- | --- |
| **TAD** | Domain with high internal contact frequency relative to neighbors, with boundaries |
| **Contact domain** | Operational term for domains detected in high-resolution Hi-C, often smaller (median around 185 kb in the Rao et al. 2014 human data) |
| **Loop domain** | Domain demarcated by a pair of CTCF/cohesin-anchored loop anchors, seen as a corner dot ("peak") in Hi-C maps |
| **Insulated neighborhood** | CTCF–CTCF loop that encloses a gene and its regulatory elements, and insulates them from outside regulation |
| **Subdomain / sub-TAD** | Nested, smaller domain within a TAD, often tissue-specific, with an enhancer–promoter focus |
| **Compartment domain** | Domain defined by chromatin state (A or B) rather than by CTCF/cohesin, seen as plaid-like patterns in Hi-C |
| **Meta-TAD** | Hierarchical grouping of adjacent TADs |

Hierarchy of Hi-C features, from large to small:

| Scale | Feature | Main driver |
| --- | --- | --- |
| Chromosome | Territory | Polymer constraints, nuclear landmarks |
| Mb to tens of Mb | A/B compartments | Chromatin-state-dependent self-association |
| 100 kb to 1 Mb | TADs | Loop extrusion with CTCF boundaries |
| 10 kb to 1 Mb | Loops and stripes | CTCF/cohesin, transcription factors, Mediator |
| < 10 kb | Enhancer–promoter contacts, nucleosome-scale contacts | Transcription factors, chromatin fibers |

### Identification from Hi-C Data

#### Contact Matrices and Normalization

A Hi-C experiment produces a contact matrix $M_{ij}$ whose entries count read pairs linking genomic bins $i$ and $j$. Raw matrices have biases (GC content, restriction site density, mappability), which are corrected by iterative methods such as **ICE** (iterative correction and eigenvector decomposition) or **KR (Knight-Ruiz)** balancing. Contact frequency also decays with genomic distance $s$, approximately as a power law:

$$P(s) \propto s^{-\gamma}$$

where $\gamma \approx 1$ at intermediate distances in many human data sets, consistent with a fractal-globule-like polymer, although real exponents vary with scale and cell type.

#### Domain-Calling Algorithms

| Algorithm | Principle |
| --- | --- |
| **Directionality index (DI) + hidden Markov model** (Dixon et al. 2012) | DI measures the bias of a bin toward upstream versus downstream contacts. TAD starts and ends appear as sign changes |
| **Insulation score** (Crane et al. 2015) | Sliding square window along the diagonal; local minima of the score mark boundaries |
| **Arrowhead** (Rao et al. 2014) | Transforms the matrix so that domains appear as arrowhead shapes |
| **TopDom, HiCseg, TADtree, 3DNetMod, Armatus, Domaincaller, SpectralTAD** | Variants based on local minima, hierarchical clustering, graph-based partitioning, or change-point detection |
| **Loop callers (HiCCUPS, Mustache, Chromosight)** | Detect focal corner peaks that define loop domains |

Different algorithms often disagree on the exact number, size, and hierarchical level of the domains they call, and results are resolution-dependent, so comparisons use consistent resolution and parameters, and reproducibility across replicates is evaluated.

#### Insulation Score

For a bin $i$, the insulation score averages contacts crossing that bin within a window of $w$ bins on each side:

$$I_i = \frac{1}{w^2}\sum_{a=i-w}^{i-1}\ \sum_{b=i+1}^{i+w} M_{ab}$$

Low values mark positions where few contacts bridge the left and right neighborhoods, which are candidate TAD boundaries. Typically, the score is log-transformed and normalized by its mean, and the boundary strength is the depth of the local minimum relative to flanking maxima.

**Example**

The following Python script builds a synthetic contact matrix with three TADs, computes the insulation score, and finds boundaries.

```python
import numpy as np

rng = np.random.default_rng(0)

# Synthetic TAD structure: three domains of sizes 20, 30, 25 bins
sizes = [20, 30, 25]
n = sum(sizes)
labels = np.concatenate([[k] * s for k, s in enumerate(sizes)])

# Distance decay baseline
idx = np.arange(n)
dist = np.abs(idx[:, None] - idx[None, :]) + 1.0
M = 100.0 / dist

# Boost contacts within the same domain
same = labels[:, None] == labels[None, :]
M = M * np.where(same, 3.0, 1.0)
M = rng.poisson(M).astype(float)
M = (M + M.T) / 2


def insulation(M, w=6):
    n = M.shape[0]
    scores = np.full(n, np.nan)
    for i in range(w, n - w):
        block = M[i - w:i, i + 1:i + w + 1]
        scores[i] = block.mean()
    return scores


scores = insulation(M, w=6)

# Local minima as boundary candidates
boundaries = []
for i in range(1, n - 1):
    if (np.isfinite(scores[i - 1]) and np.isfinite(scores[i + 1]) and
            scores[i] < scores[i - 1] and scores[i] < scores[i + 1]):
        boundaries.append(i)

# Keep only strong minima (deeper than 85% of the median score)
med = np.nanmedian(scores)
strong = [b for b in boundaries if scores[b] < 0.85 * med]
print("True boundaries at bins:", [sizes[0], sizes[0] + sizes[1]])
print("Detected boundary candidates:", strong)
```

**Output**



```
True boundaries at bins: [20, 50]
Detected boundary candidates: [20, 50]
```

The printed candidates depend on the random draw and thresholds, and may include a nearby bin (for example, 19 or 21) or extra weak minima. Real analyses use balanced matrices, multiple window sizes, and statistical significance testing for boundaries.

### Molecular Mechanisms: Loop Extrusion

#### The Model

According to the **loop extrusion model**, an SMC (structural maintenance of chromosomes) complex binds chromatin and progressively enlarges a DNA loop by pulling the two flanking DNA segments through its ring. Extrusion halts when the complex meets a barrier. In vertebrates, the key barrier is **CTCF**, and the effect is directional.

1. **Loading**: Cohesin (SMC1A, SMC3, RAD21, and a STAG1/2 subunit) is loaded onto chromatin by the **NIPBL–MAU2** loader.
2. **Extrusion**: Cohesin's ATPase activity drives loop growth. Single-molecule experiments show that purified human cohesin (with NIPBL) extrudes DNA loops at roughly 0.5–1 kb/s in vitro, and condensin extrudes loops in vitro as well.
3. **Blocking**: A CTCF molecule bound to its motif stops cohesin when the N-terminus of CTCF faces the approaching complex. A pair of CTCF sites in **convergent orientation** (the motifs point toward each other) can anchor a stable loop.
4. **Release**: **WAPL** (with PDS5) removes cohesin from chromatin, limiting loop size and residence time. **ESCO1/2** acetylation of SMC3 and **sororin** stabilize cohesin during S phase.

The expected loop length is approximately the product of extrusion speed $v$ and the residence time $\tau$ of cohesin before it is released or blocked:

$$\ell \approx v\,\tau$$

For $v \approx 0.5$ kb/s and $\tau \approx 5$ min (300 s), $\ell \approx 150$ kb. Real in vivo parameters differ and are estimates, and extruding cohesin can bypass barriers or have two-sided or one-sided extrusion depending on the model, which is debated.

```mermaid
flowchart TD
    A["NIPBL-MAU2 loads cohesin onto chromatin"] --> B["Cohesin extrudes a DNA loop (ATP-dependent)"]
    B --> C{"Encounters bound CTCF?"}
    C -->|"Convergent CTCF site (N-terminus facing)"| D["Extrusion halts: stable loop anchor"]
    C -->|"No barrier"| B
    D --> E["Loop domain / TAD with insulated interior"]
    B --> F["WAPL-PDS5 releases cohesin"]
    E --> F
    F --> A
```

#### Evidence Supporting Loop Extrusion

| Evidence | Observation |
| --- | --- |
| **Convergent CTCF rule** | Most loop anchors have CTCF motifs in convergent orientation, and inverting a CTCF site by CRISPR changes loop and TAD structure |
| **Acute cohesin depletion** | Degradation of RAD21 (for example, with an auxin-inducible degron) removes most TADs and loops within hours, while compartments remain or become stronger |
| **CTCF depletion** | Loss of CTCF weakens TAD insulation and loop anchors, with limited effect on compartments |
| **WAPL or PDS5 depletion** | Longer loops and larger "vermicelli" chromosomes; increased cohesin residence time |
| **NIPBL depletion** | Loss of loops and TADs |
| **Single-molecule imaging** | Direct observation of loop extrusion in vitro |
| **Polymer simulations** | Loop extrusion with CTCF barriers reproduces features of Hi-C maps, including TADs, loop dots, and stripes |

#### Other Contributors

- **Compartmental interactions and chromatin state**: Particularly in *Drosophila*, plants, and other organisms with little CTCF-cohesin looping, domains correspond more closely to chromatin states, such as Polycomb domains and active domains, and arise through homotypic interactions.
- **Transcription**: Active promoters and RNA polymerase II can act as barriers or move cohesin, and transcription has been shown to influence local domain boundaries, especially in species with weak CTCF-based architecture.
- **Other architectural proteins**: **YY1** (enhancer–promoter loops), **ZNF143**, **Mediator**, **LDB1**, **BEAF-32** and **CP190** (in *Drosophila*), and **condensin II** (in some organisms, for example, interphase *C. elegans* X chromosome domains by condensin DC).
- **Supercoiling and DNA topology**: Topoisomerases and transcription-induced supercoiling influence domain formation in bacteria and may contribute in eukaryotes.
- **Phase separation**: Chromatin interactions among similar states and condensates of architectural proteins (for example, CTCF RNA-binding region, cohesin, HP1) may contribute. The extent of its contribution *in vivo* is **[Unverified]**.

### TADs Across Species

| Organism | TAD features |
| --- | --- |
| **Mammals** | Prominent TADs of ~100 kb to 1 Mb; CTCF- and cohesin-dependent; conserved to a fair extent between human and mouse (boundary conservation is generally higher than for random expectation, though many sub-structures vary) |
| ***Drosophila*** | Domains of ~100 kb in median size, defined mainly by chromatin state and by insulator proteins (BEAF-32, CP190, Chromator, and others); CTCF is not the dominant boundary factor, and domains correspond to transcriptional and Polycomb states |
| **Yeast** | Smaller, gene-scale domains (a few kb); a Rabl configuration and cohesin and condensin structure mitotic chromosomes |
| ***C. elegans*** | X-chromosome TADs formed by condensin DC (dosage compensation complex), with autosomes lacking prominent TADs |
| **Plants** | *Arabidopsis* has fewer obvious TADs; larger genomes (maize, rice) show TAD-like or compartmental domains; many plants lack a CTCF ortholog |
| **Bacteria** | Chromosomal interaction domains (CIDs) of 30–400 kb, formed by SMC (MukBEF/SMC-ScpAB) and transcription, and a related concept of supercoiling domains |
| **Zebrafish and other vertebrates** | Mammalian-like CTCF–cohesin-based TADs, which appear during zygotic genome activation |

### Dynamics and Variability

- **Single cells**: Super-resolution chromatin tracing and single-cell Hi-C show that TAD-like domains exist in individual cells but with variable boundary positions; TAD boundaries seen in populations reflect preferred, not fixed, positions.
- **Timescales**: Live-cell imaging suggests that CTCF-anchored loops are transient, with lifetimes on the order of tens of minutes, while CTCF residence on DNA is in the range of minutes and cohesin residence is in the range of tens of minutes (varying by cell type and method).
- **Cell cycle**: TADs and loops dissolve in mitosis (condensin-driven compaction replaces them) and re-form in G1.
- **Development and differentiation**: Core TAD boundaries are fairly stable across cell types, while sub-TAD interactions, loops, and compartment status change. In early mouse and zebrafish embryos, TADs are weak at fertilization and mature over the first divisions and with zygotic genome activation.
- **Reprogramming**: Cell fate conversion and induced pluripotency remodel loops and compartments, though a relatively stable TAD scaffold remains.

### Functional Roles

#### Gene Regulation and Enhancer–Promoter Specificity

TADs favor contacts within the domain and limit them across boundaries, so an enhancer is more likely to regulate genes inside its own TAD. Classic examples:

| Locus | Role of TAD organization |
| --- | --- |
| ***Shh* and the ZRS enhancer** | The limb-specific ZRS enhancer lies about 1 Mb from *Shh* in the same TAD, and structural variants or point mutations affecting this region cause limb malformations such as polydactyly |
| ***Sox9* and *Kcnj2*** | Rearrangements at TAD boundaries produce ectopic enhancer–promoter contacts and disease phenotypes in mouse and human |
| ***Epha4* locus** | Deletions, duplications, and inversions that merge or split TADs cause brachydactyly, F-syndrome, and polydactyly phenotypes depending on which genes gain contact with which enhancers (Lupiáñez et al. 2015) |
| ***HoxD* cluster** | Two flanking TADs, one controlling proximal limb and the other distal limb (digit) expression; the cluster switches between them during development |
| ***Xist/Tsix*** | Located in separate TADs, which supports independent regulation |
| ***H19/Igf2*** | CTCF-dependent insulator between the enhancers and *Igf2* controlled by methylation of the imprinting control region |

#### Replication Timing

Replication domains correspond closely to TADs, with early and late replication reflecting A- and B-compartment status and domains replicating as units.

#### DNA Repair and V(D)J Recombination

In B and T cells, locus contraction and looping at immunoglobulin and T cell receptor loci, mediated by CTCF and cohesin, determine V gene accessibility to RAG recombinase. γH2AX spreading after DNA double-strand breaks tends to be confined to the TAD containing the break, with cohesin-mediated loop extrusion generating the domain.

#### How Strongly Do TADs Control Transcription?

Acute depletion of cohesin or CTCF produces widespread loss of TADs and loops but only modest, selective changes in gene expression over short timescales (hours), with a subset of genes (often those with strong long-range enhancer dependencies or during induction) being sensitive. This indicates that TADs are not universally required for steady-state expression, but they are important for developmental robustness and specific loci, which is consistent with the sensitivity of developmental genes to boundary perturbation.

### Experimental Methods

| Method | Use |
| --- | --- |
| **Hi-C, in situ Hi-C, Micro-C** | Genome-wide contact maps; Micro-C uses micrococcal nuclease for nucleosome resolution |
| **Capture Hi-C, 4C, 5C, Capture-C, Region Capture Micro-C** | Targeted contacts at loci of interest |
| **HiChIP, PLAC-seq, ChIA-PET** | Protein-centered contacts (for example, CTCF, cohesin, H3K27ac) |
| **DNA FISH, Oligopaint, chromatin tracing (multiplexed FISH), super-resolution microscopy** | Single-cell 3D structure and variability |
| **Live-cell imaging of loci (CRISPR-dCas9, ParB-ANCHOR, LacO/TetO)** | Dynamics of loci across boundaries |
| **ChIP-seq, CUT&RUN, CUT&Tag for CTCF, cohesin (RAD21, SMC1/3), NIPBL, WAPL** | Binding sites and occupancy at boundaries |
| **Acute degron systems (AID, dTAG) and inhibitors** | Test causality of CTCF, RAD21, NIPBL, WAPL, and others |
| **CRISPR genome editing** | Delete, invert, or insert CTCF sites and boundaries; engineer rearrangements |
| **Single-cell Hi-C, scHi-C, GAM, SPRITE** | Single-cell and multiway contacts, ligation-free methods |
| **Polymer simulations** | Model loop extrusion and compartment interactions; compare to data |
| **Long-read and optical genome mapping** | Detect structural variants that change TAD structure |

#### Interpreting Convergent CTCF Orientation

Orientation of CTCF motifs is determined by scanning the CTCF position weight matrix on both strands. For two CTCF peaks at positions $x_1 < x_2$, the pair is **convergent** if the first motif is on the forward strand and the second on the reverse strand (→ ←), **divergent** if reversed (← →), and **tandem** if on the same strand. A simple enrichment test compares the fraction of loops with convergent anchors, $f_c$, with the random expectation of 0.25 (for independent orientations):

$$\text{Enrichment} = \frac{f_c}{0.25}$$

**Example**

If 8,000 of 10,000 loops with unambiguous motifs are convergent, then $f_c = 0.8$ and the enrichment is $0.8/0.25 = 3.2$-fold. Observed values in published human data are of this order, with a majority of loops having convergent anchors, though the exact fraction depends on loop-calling stringency and motif calling.

```python
def convergent_fraction(orientations):
    """orientations: list of (strand_left, strand_right) with '+' or '-'."""
    conv = sum(1 for l, r in orientations if l == "+" and r == "-")
    return conv / len(orientations)


loops = ([("+", "-")] * 80 + [("-", "+")] * 4 + [("+", "+")] * 8 + [("-", "-")] * 8)
f = convergent_fraction(loops)
print(f"Convergent fraction = {f:.2f}")
print(f"Enrichment over random (0.25) = {f / 0.25:.1f}x")
```

**Output**



```
Convergent fraction = 0.80
Enrichment over random (0.25) = 3.2x
```

### Disease Relevance

| Mechanism | Examples |
| --- | --- |
| **Enhancer hijacking by structural variants** | Deletions or inversions that remove a boundary place an enhancer near a gene normally insulated from it, for example *GFI1* and *EVI1* in leukemias and medulloblastoma, *TAL1* in T-cell leukemia, *IGH–MYC* in Burkitt lymphoma (an enhancer-translocation example that is not solely a TAD effect) |
| **Boundary disruption by point mutations or epigenetic change** | Hypermethylation of CTCF sites in IDH-mutant gliomas reduces CTCF binding at the *PDGFRA* insulator, allowing enhancer–oncogene contact (Flavahan et al. 2016) |
| **Limb malformations** | *EPHA4* locus rearrangements (brachydactyly, F-syndrome, polydactyly), *SHH* ZRS-region variants |
| **Neurodevelopmental disorders and congenital anomalies** | Deletions and rearrangements disrupting TAD boundaries near *SOX9* (campomelic dysplasia and Pierre Robin sequence), *FOXG1*, *PITX2*, *IHH* |
| **Cohesinopathies** | Mutations in *NIPBL*, *SMC1A*, *SMC3*, *RAD21*, and *HDAC8* cause Cornelia de Lange syndrome with changes in loop and domain organization |
| **CTCF mutations** | Heterozygous *CTCF* variants cause intellectual disability, and somatic *CTCF* mutations occur in several cancers |
| **Cancer genomes** | Frequent TAD boundary alteration, compartment shifts, and neo-TADs formed after rearrangement |
| **Population variation** | Common structural variants and CTCF motif polymorphisms alter local interactions and contribute to variable expression |

The strength of evidence differs between examples. Several of them have been functionally validated by engineering the rearrangement in mice or cell lines, while others are associations from patient data.

### Limitations and Controversies

- **Definition dependence**: The number and size of TADs depend on the algorithm, resolution, and sequencing depth, so "the TAD" is not a single canonical object.
- **Averages versus single cells**: Population Hi-C maps blur heterogeneous single-cell structures.
- **Functional necessity**: Acute loss of TADs causes modest immediate expression change in many genes, so TADs are not an on/off switch for transcription, and compensating mechanisms (compartments, promoter–enhancer specificity, transcription factors) contribute.
- **Boundary insulation is partial**: Contacts and regulatory effects cross boundaries, especially for strong enhancers and long-range regulation, and some boundaries are leaky.
- **Mechanistic differences between species**: Findings in mammals (CTCF–cohesin extrusion) do not directly apply to *Drosophila* or plants.
- **Causality**: Correlations between boundaries and gene features (housekeeping genes, transcription) may reflect transcription itself shaping domains, so perturbation experiments are needed.

### Common Misconceptions

- **"TADs are fixed, rigid, loop-based structures."** They are dynamic, statistical features produced by ongoing extrusion and variable between single cells.
- **"Every TAD boundary is a CTCF site."** Many are, but boundaries also correspond to transcription start sites, tRNA genes, chromatin-state transitions, and CTCF-independent features, and many CTCF sites do not form boundaries.
- **"Loss of TADs means gene expression collapses."** Acute cohesin loss alters expression of a limited subset of genes in the short term.
- **"TADs and A/B compartments are the same thing at different scales."** They arise by different mechanisms (extrusion versus state-dependent self-association) and respond oppositely to cohesin depletion.
- **"Any two CTCF sites form a loop."** The convergent orientation rule, cohesin presence, and chromatin context determine which pairs form loops.
- **"TADs are conserved unchanged across all species."** Mammalian TADs show substantial boundary conservation, but other kingdoms rely on different mechanisms, and even in mammals fine-scale structure varies.
- **"Hi-C shows what a single nucleus looks like."** Hi-C reports pooled contact frequencies from millions of cells.

**Conclusion**

Topologically associating domains are megabase-scale to sub-megabase-scale genomic neighborhoods with enriched internal contacts, defined in Hi-C data and produced in mammals mainly by cohesin-driven loop extrusion halted at convergent CTCF sites. They partition the genome into regulatory neighborhoods, limit enhancer–promoter crosstalk, align with replication domains, and provide a scaffold that structural variants can disrupt, causing developmental disorders and cancer through enhancer hijacking. They are dynamic, heterogeneous in single cells, and only partly necessary for steady-state transcription. Open questions include how loop extrusion is regulated and whether it is one- or two-sided, how much TADs causally contribute to gene regulation compared with other factors, and how organization differs across cell types and species.

**Related Topics**

- Loop extrusion and SMC complex mechanics
- CTCF structure, motif orientation, and insulator function
- Cohesin, NIPBL, WAPL, and cohesinopathies
- A/B compartments and nuclear compartmentalization
- Chromosome territories and nuclear architecture
- Hi-C, Micro-C, and chromosome conformation capture analysis
- Enhancer–promoter communication and enhancer hijacking
- Structural variants and 3D genome disruption in cancer
- Polymer models of chromatin folding
- Replication timing and replication domains
- Lamina-associated domains
- Chromatin tracing and super-resolution imaging
- Mitotic chromosome formation and condensin
- Genomic imprinting and *H19/Igf2* insulation
- 3D genome organization in development and reprogramming