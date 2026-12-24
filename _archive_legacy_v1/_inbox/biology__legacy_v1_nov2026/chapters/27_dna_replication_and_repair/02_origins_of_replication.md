## Origins of Replication


### Overview

An **origin of replication** is a specific genomic locus at which DNA replication is initiated. At an origin, the double helix is locally opened, replicative helicases are loaded onto the DNA, and two **replication forks** are established that move away from the origin (bidirectional replication). The structure unit replicated from a single origin is called a **replicon**.

Origins solve two problems at once: they control **where** replication begins and **when** it begins, and they ensure that the genome is copied **exactly once per cell cycle**. Their organization differs substantially among the domains of life, but the same logical steps apply everywhere: recognition of the origin by initiator proteins, local melting of DNA, loading of helicases, and recruitment of the replisome.

**Key Points**

- Bacterial chromosomes typically have a single origin (*oriC*), recognized by the initiator protein DnaA.
- Eukaryotic genomes have thousands of origins, recognized by the Origin Recognition Complex (ORC), and activated in a regulated temporal program.
- Archaea use Orc1/Cdc6-family initiators and often have one to a few origins per chromosome.
- Origin function is split into two temporally separated steps in eukaryotes: **licensing** (G1 phase, no kinase activity) and **firing** (S phase, requires kinases). This separation prevents re-replication.
- Plasmids, mitochondrial DNA, and many viruses use specialized origins and initiation mechanisms.
- Origins are defined genetically (a sequence that supports replication in a plasmid assay) and genomically (mapped by methods such as SNS-seq, Ori-seq, or OK-seq); the two definitions do not always coincide, particularly in metazoans.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Origin | Site where DNA replication initiates |
| Replicon | DNA segment replicated from a single origin |
| Replicator | Cis-acting genetic element sufficient to direct initiation (term from the replicon model of Jacob, Brenner, and Cuzin, 1963) |
| Initiator | Trans-acting protein that recognizes the replicator (DnaA, ORC, large T antigen, and others) |
| Terminus | Region where converging forks meet and replication ends (*ter* sites in *E. coli*) |
| Licensing | Loading of inactive MCM2-7 double hexamers onto origin DNA in G1 |
| Firing | Activation of loaded helicases (CMG assembly) and start of DNA synthesis |
| DUE | DNA unwinding element, an AT-rich region that melts first |
| ARS | Autonomously replicating sequence, a yeast origin assayed on plasmids |
| Replication timing | The time during S phase at which a given origin or region replicates |

**The replicon model.** Jacob, Brenner, and Cuzin proposed that initiation requires (1) a *cis*-acting replicator and (2) a *trans*-acting initiator that recognizes it. This framework remains the basis of origin biology, although the "replicator" turns out to be a single short sequence in some organisms (bacteria, budding yeast) and a distributed set of chromatin features in others (metazoans).

### Bidirectional Replication and Replicon Geometry

Most cellular origins support **bidirectional** replication: two forks depart in opposite directions. In a circular chromosome with one origin, the forks travel around the circle and converge at the terminus, producing the theta ($\theta$)-shaped intermediate seen by autoradiography.

```mermaid
flowchart LR
    A["Origin recognized by initiator"] --> B["Local DNA melting at AT-rich DUE"]
    B --> C["Helicase loaded onto each single strand"]
    C --> D["Two forks established"]
    D --> E["Forks move in opposite directions"]
    E --> F["Forks converge at terminus or merge with neighboring replicons"]
```

For a bacterial chromosome of length $L$ replicated at a fork rate $v$, the minimum time to copy the chromosome from one origin with two forks is:

$$t_{\text{rep}} = \frac{L}{2v}$$

For *E. coli* ($L \approx 4.64 \times 10^6$ bp, $v \approx 1000$ nt/s per fork), this gives roughly 40 minutes, a value that can exceed the cell's doubling time in rich medium. Fast-growing cells resolve this by **multifork replication**, where new rounds of initiation begin before the previous round has finished, so a cell can carry more than two copies of the origin region.

For a eukaryotic genome, many origins act in parallel. If $N$ origins fire and are spaced a mean distance $d$ apart, the time to replicate the inter-origin distance by two forks is:

$$t \approx \frac{d}{2v}$$

Human cells have on the order of $10^4$ to $10^5$ initiation events per S phase, and a mean inter-origin distance on the order of 100 kb, with fork rates of roughly 1–2 kb per minute [Inference: these are approximate, cell-type-dependent values].

### Bacterial Origins: *oriC* and DnaA

#### Structure of *E. coli oriC*

The minimal *E. coli* *oriC* is about 245 bp and contains several functional elements:

- **DnaA boxes**: 9-mer sequences (consensus approximately 5'-TTATNCACA-3') recognized by DnaA. *oriC* contains several high-affinity and lower-affinity boxes (R1, R2, R4, and others, plus I-sites, τ-sites, and C-sites).
- **DUE (13-mers)**: three tandem AT-rich 13-bp repeats (L, M, R) where the duplex first melts.
- **GATC sites**: sequences methylated by Dam methylase on the adenine N6 position, important for timing and for preventing re-initiation (see SeqA below).
- **Binding sites for IHF and Fis**: DNA-bending proteins that help organize the origin.

#### DnaA Protein

DnaA is an AAA+ ATPase with four domains:

| Domain | Function |
| --- | --- |
| I | Interacts with DnaB helicase and with regulatory proteins |
| II | Flexible linker |
| III | AAA+ ATPase domain; ATP binding, oligomerization, and ssDNA binding |
| IV | Helix-turn-helix domain; binds DnaA boxes |

DnaA is active for initiation in its **ATP-bound** form. DnaA-ATP assembles into a right-handed helical filament at *oriC*, which bends and stretches the DNA, promoting melting of the DUE. [Inference: the exact balance of DNA-wrapping versus ssDNA-binding models is still discussed in the literature, and details may vary by species.]

#### Initiation Steps

1. **Binding.** DnaA binds high-affinity DnaA boxes throughout the cell cycle. As DnaA-ATP accumulates, it occupies lower-affinity sites and forms an oligomeric nucleoprotein complex.
2. **Melting.** The complex, assisted by the DNA-bending protein IHF, destabilizes the AT-rich DUE and generates an open complex.
3. **Helicase loading.** DnaC (a helicase loader, also an AAA+ ATPase) delivers DnaB helicase, as a DnaB–DnaC complex, to each of the two exposed single strands. DnaC is released after ATP hydrolysis, leaving DnaB encircling a single strand.
4. **Primer synthesis.** DnaB recruits DnaG primase, which synthesizes RNA primers.
5. **Replisome assembly.** DNA polymerase III holoenzyme is loaded, and bidirectional synthesis begins.

```mermaid
flowchart TD
    A["DnaA-ATP binds DnaA boxes in oriC"] --> B["DnaA oligomer forms and bends DNA"]
    B --> C["IHF assists; AT-rich DUE melts"]
    C --> D["DnaB-DnaC complexes delivered to each strand"]
    D --> E["DnaC released; DnaB helicase active"]
    E --> F["DnaG primase makes RNA primers"]
    F --> G["DNA Pol III holoenzyme loaded"]
    G --> H["Two forks move bidirectionally"]
```

#### Regulation of Bacterial Initiation

Initiation is tightly coupled to cell mass and cell cycle. The key mechanisms in *E. coli* are:

| Mechanism | Description |
| --- | --- |
| **RIDA** (regulatory inactivation of DnaA) | The β-clamp on newly synthesized DNA, together with the Hda protein, stimulates hydrolysis of DnaA-bound ATP, converting DnaA-ATP to inactive DnaA-ADP |
| **DDAH** (*datA*-dependent DnaA-ATP hydrolysis) | The chromosomal locus *datA*, with IHF, promotes DnaA-ATP hydrolysis |
| **DARS** (DnaA-reactivating sequences) | *DARS1* and *DARS2* loci promote nucleotide exchange, regenerating DnaA-ATP |
| **SeqA sequestration** | SeqA binds hemimethylated GATC sites that appear transiently after replication; this blocks Dam methylation and DnaA binding at *oriC* for a period (about one-third of a cell cycle in fast-growing cells) |
| ***dnaA* autoregulation** | DnaA represses transcription of its own gene; the *dnaA* promoter region is also a SeqA target |

Together these mechanisms prevent a second initiation from a freshly replicated origin and link DnaA-ATP levels to growth conditions. The details are well characterized for *E. coli*; other bacteria use different regulators (for example, *Caulobacter crescentus* uses CtrA, and *Bacillus subtilis* uses YabA and Soj/Spo0J).

#### Other Bacterial Features

- *Vibrio cholerae* and some other bacteria have two chromosomes with distinct origin systems. In *V. cholerae*, chromosome 1 uses DnaA-dependent initiation, while chromosome 2 uses a plasmid-like RctB-dependent mechanism timed to chromosome 1 replication.
- Multiple-origin bacterial chromosomes are rare, but a small number of species are reported to have more than one active origin.
- Strand composition skew (GC skew, $\text{skew} = (G-C)/(G+C)$) typically changes sign at the origin and terminus because leading and lagging strands have different mutational and compositional biases. This makes skew analysis a common computational method for predicting bacterial origins.

### Archaeal Origins

Archaea use initiator proteins homologous to eukaryotic ORC subunits and to Cdc6, collectively **Orc1/Cdc6**, together with a MCM helicase related to the eukaryotic MCM2-7 (often a homohexamer or homododecamer). Features include:

- One to three origins on a typical circular chromosome (for example, *Sulfolobus* species have multiple origins, while many euryarchaea use one or a small number).
- **Origin recognition boxes (ORBs)**: conserved inverted-repeat sequences bound by Orc1/Cdc6, adjacent to an AT-rich DUE and a helicase-binding region.
- Some archaea (certain *Haloferax* species) can replicate without defined origins using recombination-dependent initiation, which shows that origins are not strictly required in every system [Inference: the physiological relevance is debated].

Archaea are therefore a useful evolutionary bridge: bacterial-like circular genomes with eukaryotic-like replication proteins.

### Eukaryotic Origins

#### Budding Yeast ARS Elements

In *Saccharomyces cerevisiae*, origins are well-defined **autonomously replicating sequences** (ARSs), approximately 100–200 bp long:

- **ACS** (ARS consensus sequence), an essential, 11-bp, T-rich element, approximately 5'-WTTTAYRTTTW-3' (W = A or T, Y = pyrimidine, R = purine).
- **B elements** (B1, B2, B3): auxiliary elements that contribute to origin efficiency, including binding of MCM2-7 and, for B3, the protein Abf1.
- **Nucleosome-depleted region** flanking the ACS, which facilitates ORC binding.

ORC binds the ACS in an ATP-dependent manner throughout the cell cycle. Roughly 300 to 400 origins are annotated in the *S. cerevisiae* genome, but only a subset fire in every cycle, so origin **efficiency** varies.

#### Other Fungi and Higher Eukaryotes

Beyond budding yeast, a single consensus sequence is absent in most eukaryotes.

| Organism | Origin characteristics |
| --- | --- |
| Fission yeast (*Schizosaccharomyces pombe*) | AT-rich, extended regions (approximately 0.5–1 kb) lacking a strict consensus; ORC binds through AT-hook motifs in Orc4 |
| *Drosophila* | ORC binds many sites; origins correlate with open chromatin, promoters, and nucleosome-depleted regions; chorion gene amplification loci are well-studied specialized origins |
| Mammals | Tens of thousands of origins, often in broad **initiation zones** (up to tens of kb); enriched near transcription start sites, CpG islands, and G-quadruplex-forming motifs; no universal consensus [Inference: sequence determinants are probabilistic rather than strict] |
| *Xenopus* early embryo | Origins essentially sequence-independent; spacing approximately every 10 kb, set by the biochemical availability of licensing factors |
| Plants | Origins associated with open chromatin and gene-rich regions; consensus not established |

**Metazoan origin specification** is influenced by chromatin accessibility, histone modifications (for example, H4K20me and H3K4me), transcription, and DNA topology, as well as by ORC and its cofactors (Cdc6, Cdt1). Local ORC binding is necessary but not by itself sufficient to define active origins.

#### Excess Licensed Origins and Dormant Origins

Cells license many more origins than they fire in a normal S phase. **Dormant (backup) origins** are licensed but passively replicated by a fork from a neighboring origin before they can fire. If a fork stalls, nearby dormant origins can fire, which provides robustness. Reduced MCM loading (for example, partial MCM depletion) can compromise this backup system and produce genomic instability without grossly altering unperturbed replication [Inference: the effect size varies by cell type and organism].

### Licensing and Firing in Eukaryotes

Eukaryotic initiation is divided into two nonoverlapping phases that depend on cell cycle kinase state.

#### Step 1: Pre-Replicative Complex Assembly (Licensing, Late M and G1)

1. **ORC** (six subunits, Orc1–6) binds origin DNA in an ATP-dependent manner.
2. **Cdc6** (an AAA+ ATPase) binds ORC, forming a ring-like structure.
3. **Cdt1** delivers an MCM2-7 hexamer (a ring-shaped AAA+ helicase, inactive at this stage).
4. ATP hydrolysis by ORC/Cdc6 drives loading of the first MCM2-7 hexamer around double-stranded DNA; a second hexamer is loaded in the opposite orientation, forming a head-to-head **MCM2-7 double hexamer** that encircles dsDNA.
5. Cdc6 and Cdt1 are released. The origin is now **licensed**.

Licensing occurs only when CDK activity is low, which is true in late M and G1. The loaded double hexamer does not unwind DNA by itself.

#### Step 2: Origin Firing (S Phase)

Two kinases, **S-CDK** (cyclin-dependent kinase) and **DDK** (Dbf4-dependent kinase, Cdc7–Dbf4), activate the loaded helicase:

1. **DDK** phosphorylates MCM subunits (Mcm4 and Mcm6, among others).
2. Phosphorylated MCM recruits **Sld3** (human: Treslin/TICRR) and **Cdc45**.
3. **S-CDK** phosphorylates Sld2 (human: RECQL4, which is functionally related but not identical) and Sld3, enabling their interaction with **Dpb11** (human: TopBP1).
4. Together with **GINS** (a four-subunit complex) and DNA polymerase ε, these factors drive formation of the **CMG helicase** (Cdc45–MCM2-7–GINS) and activate it.
5. During activation, each CMG helicase **extrudes the lagging-strand template** and translocates 3'→5' along the leading-strand template. The two CMGs pass each other and move in opposite directions, establishing bidirectional forks.
6. The replisome assembles around CMG, with DNA polymerase α-primase, polymerase ε (leading strand), polymerase δ (lagging strand), PCNA, RFC, and RPA.

```mermaid
flowchart TD
    A["G1 (low CDK): ORC binds origin DNA"] --> B["Cdc6 binds ORC"]
    B --> C["Cdt1 brings MCM2-7 hexamer"]
    C --> D["Head-to-head MCM2-7 double hexamer loaded on dsDNA"]
    D --> E["Origin licensed (pre-RC)"]
    E --> F["G1/S: DDK phosphorylates MCM"]
    F --> G["Sld3/Treslin-Cdc45 recruited"]
    G --> H["S-CDK phosphorylates Sld2 and Sld3; Dpb11/TopBP1 and GINS join"]
    H --> I["Two CMG helicases assemble and activate"]
    I --> J["Bidirectional forks and replisome"]
```

#### Preventing Re-Replication

Because licensing is only possible when CDK activity is low, and firing requires high CDK activity, a given origin can be licensed and fired only once per cell cycle. Multiple redundant mechanisms enforce this:

| Mechanism | Description |
| --- | --- |
| CDK phosphorylation of licensing factors | In yeast, CDK phosphorylates ORC, Cdc6, and MCM subunits, which inhibits or degrades them |
| **Geminin** (metazoans) | Binds and inhibits Cdt1 in S and G2/M |
| Cdt1 degradation | After S phase begins, Cdt1 is targeted for degradation by the SCF$^{\text{Skp2}}$ and CRL4$^{\text{Cdt2}}$ ubiquitin ligases, the latter in a PCNA-dependent manner |
| Cdc6 degradation and nuclear export | Cdc6 is phosphorylated and removed from the nucleus or degraded |
| MCM nuclear export | Reported in budding yeast as a CDK-regulated mechanism |

Failure of these controls, for example by Cdt1 overexpression, causes **re-replication**, which generates DNA damage and genome instability. Deregulated licensing is a recognized feature of many cancers [Inference: its causal role varies among tumor types].

#### Licensing Checkpoint

Mammalian cells monitor how many origins have been licensed in G1. Insufficient licensing delays entry into S phase, which helps ensure that enough origins are available to replicate the genome.

### Replication Timing

Not all origins fire at the same time. Eukaryotic genomes are replicated in a reproducible **replication timing program**:

- **Early-replicating** regions: gene-rich, transcriptionally active, open chromatin, often GC-rich (euchromatin).
- **Late-replicating** regions: gene-poor, heterochromatic, often near the nuclear periphery or centromeres and telomeres.

Timing is controlled by the limiting availability of firing factors (Sld3/Treslin, Sld2, Dpb11, Cdc45, DDK) and by local chromatin features. Regulators include Rif1 (which recruits PP1 to counteract DDK) and chromatin-associated factors such as FKH1/2 in budding yeast. The replication timing program correlates with 3D genome organization, with early and late domains corresponding broadly to A and B compartments of Hi-C maps [Inference: the causal direction is still being explored].

Timing is also **developmentally regulated**. Early embryos of *Xenopus* and *Drosophila* replicate extremely fast, with short S phases and dense origins; later in development, S phase lengthens and origins become more selective.

### Methods for Mapping Origins

| Method | Principle | Notes |
| --- | --- | --- |
| Plasmid ARS assay | Test whether a DNA fragment lets a plasmid replicate autonomously in yeast | Defines genetic replicators; works well in budding yeast |
| 2D gel electrophoresis | Separate replication intermediates by size and shape; bubble arcs mark origins, Y arcs mark passing forks | Locus-specific, historically important |
| Nascent strand abundance (SNS-seq) | Isolate short nascent strands (protected by λ-exonuclease from degradation of contaminating DNA) and sequence them | Genome-wide; sensitive to sequence-specific bias and G-rich contamination |
| Bubble-seq | Capture replication bubbles by agarose-embedded DNA and enzymatic digestion | Provides direct bubble mapping |
| Okazaki fragment sequencing (OK-seq) | Strand polarity of Okazaki fragments reveals fork direction; sign changes mark initiation zones | Gives initiation zones in human cells |
| Ini-seq / EdU- or BrdU-based nascent DNA | Label and capture newly replicated DNA | Resolution depends on labeling window |
| ChIP-seq of ORC, MCM | Binds licensing factors | Marks potential origins, not necessarily active ones |
| Single-molecule methods (DNA combing, DNA fiber analysis, nanopore-based sequencing such as DNAscent/FORK-seq) | Visualize or sequence individual labeled molecules | Reveals cell-to-cell heterogeneity |
| Repli-seq | Measures copy number across S phase | Maps replication timing rather than origins |

**Example**

A simple GC-skew calculation for predicting a bacterial origin and terminus. The cumulative skew reaches a minimum near the origin and a maximum near the terminus for many bacterial genomes. This is a heuristic, and some genomes violate it.

```python
import numpy as np

def cumulative_gc_skew(seq, window=1000, step=1000):
    """Return window start positions and cumulative GC skew (G-C)/(G+C)."""
    seq = seq.upper()
    positions, skew_values = [], []
    cumulative = 0.0
    for start in range(0, len(seq) - window + 1, step):
        w = seq[start:start + window]
        g, c = w.count("G"), w.count("C")
        s = (g - c) / (g + c) if (g + c) > 0 else 0.0
        cumulative += s
        positions.append(start)
        skew_values.append(cumulative)
    return np.array(positions), np.array(skew_values)

# Toy genome: first half is G-rich on the "leading" strand, second half C-rich
rng = np.random.default_rng(0)
half1 = "".join(rng.choice(list("ACGT"), size=50000, p=[0.24, 0.20, 0.32, 0.24]))
half2 = "".join(rng.choice(list("ACGT"), size=50000, p=[0.24, 0.32, 0.20, 0.24]))
genome = half1 + half2

pos, cum = cumulative_gc_skew(genome)
ori_guess = pos[np.argmin(cum)]
ter_guess = pos[np.argmax(cum)]
print("Predicted origin  (cumulative skew minimum):", ori_guess)
print("Predicted terminus (cumulative skew maximum):", ter_guess)
```

**Output**

```text
Predicted origin  (cumulative skew minimum): 0
Predicted terminus (cumulative skew maximum): 49000
```

In this toy genome, the skew is positive in the first half and negative in the second half, so the cumulative curve rises to a maximum near the midpoint and returns toward its start. The result depends on the random seed and on how the toy sequence is constructed; in a real genome the minimum is typically interior to the sequence as annotated.

### Origins in Plasmids, Organelles, and Viruses

| System | Origin and initiator | Notes |
| --- | --- | --- |
| ColE1-type plasmids (for example, pBR322) | Origin transcribes an RNA (RNA II) that forms an R-loop and is processed by RNase H to prime DNA Pol I; RNA I antisense regulates copy number | Initiation does not require a plasmid-encoded initiator protein; copy number is controlled by RNA I and the Rop protein in some derivatives |
| Theta-replicating plasmids (for example, F, P1, R6K) | Origin with iterons (direct repeats) bound by a plasmid-encoded Rep protein | Iteron binding by Rep controls copy number (handcuffing model) [Inference: model details vary among plasmids] |
| Rolling-circle plasmids and phages (for example, ϕX174, pT181) | Initiator nicks one strand at the double-strand origin and the 3'-OH acts as a primer | Produces ssDNA concatemers; the lagging-strand origin is processed separately |
| Mitochondrial DNA (animal) | Two major origins: O$_H$ (heavy-strand) and O$_L$ (light-strand), with strand-displacement or related models | Mitochondrial replication is independent of the nuclear cell cycle and is carried out by Pol γ, Twinkle helicase, and mtSSB; models of mtDNA replication are still debated |
| SV40 virus | Single ori with T-antigen binding sites; large T antigen acts as both the initiator and the helicase | Used as a model for eukaryotic replication; relies on host replication machinery |
| Papillomaviruses | E1 helicase and E2 origin-binding protein | E2 helps recruit E1 to the origin |
| Herpesviruses | Lytic origins (oriLyt) bound by virus-encoded proteins such as UL9 in HSV-1 | Viral replication is cell-cycle independent |
| Bacteriophage λ | *ori* λ with iterons bound by O protein, and P protein that delivers host DnaB | Classic example of exploiting host helicase loading |

### Variations and Special Cases

- **Gene amplification.** In *Drosophila* follicle cells, the chorion gene loci undergo repeated local initiations, producing multiple copies of a segment. This is a regulated, developmentally programmed deviation from once-per-cell-cycle replication.
- **Endoreplication.** Many differentiated cells (for example, plant tissues, *Drosophila* salivary glands, mammalian trophoblast giant cells and hepatocytes) undergo repeated S phases without mitosis, which yields polyploid or polytene cells.
- **Origin-independent replication.** Break-induced replication, recombination-dependent replication in some archaea and in bacteriophage T4, and transcription-dependent replication (for example, R-loop-primed initiation in *E. coli*, termed constitutive stable DNA replication, cSDR) can initiate outside canonical origins.
- **Telomeres and rDNA.** In yeast, the ribosomal DNA repeat has one ARS per repeat, with a replication fork barrier (Fob1-dependent) that enforces unidirectional fork progression in part of the repeat.

### Clinical and Applied Relevance

- **Meier–Gorlin syndrome**, a primordial dwarfism, is caused by mutations in genes encoding licensing and initiation factors (ORC1, ORC4, ORC6, CDT1, CDC6, GMNN, CDC45, MCM5, and others).
- **Cancer.** Oncogene-induced replication stress often involves overactive or untimely origin firing and licensing defects, which contribute to genome instability. Several licensing-related proteins (for example, MCM proteins) are used as proliferation markers.
- **Drug targets.** Inhibitors of CDC7 kinase (DDK) and of CDK activity are under investigation as anticancer agents [Unverified: clinical efficacy and safety are still being evaluated and vary by agent].
- **Biotechnology.** Origins determine plasmid copy number and host range; selecting *ori* elements (for example, pUC, p15A, pSC101 origins) is a central design choice in molecular cloning. Yeast ARS and centromere sequences are used in artificial chromosome constructs (YACs).

### Comparative Summary

| Feature | Bacteria (*E. coli*) | Archaea | Budding yeast | Metazoans |
| --- | --- | --- | --- | --- |
| Number of origins per genome | 1 | 1 to a few | Approximately 300–400 | Tens of thousands |
| Initiator | DnaA | Orc1/Cdc6 | ORC (Orc1–6) | ORC (Orc1–6) |
| Origin sequence | Defined *oriC* (about 245 bp) with DnaA boxes | ORBs with AT-rich DUE | ACS plus B elements (ARS) | No strict consensus; chromatin features and initiation zones |
| Helicase | DnaB (hexamer, loaded by DnaC) | MCM | MCM2-7 (loaded by ORC/Cdc6/Cdt1) | MCM2-7 |
| Helicase loading form | Single hexamer onto ssDNA | MCM loaded; hexamer or double hexamer | Head-to-head double hexamer onto dsDNA | Head-to-head double hexamer onto dsDNA |
| Once-per-cycle control | DnaA-ATP regulation, SeqA, RIDA, DDAH, DARS | Less characterized | CDK-based inhibition of licensing | CDK, geminin, Cdt1 degradation |
| Replication timing program | Not applicable (single origin) | Less characterized | Defined early and late origins | Complex, domain-based timing program |

### Common Misconceptions

- **"Every eukaryotic origin has a conserved sequence."** This is true for budding yeast ARS elements but not generally for metazoans, where origin specification is chromatin-dependent.
- **"Licensed origins always fire."** Many licensed origins remain dormant and are replicated passively; origin firing is probabilistic.
- **"ORC binding and origin activity are the same thing."** ORC binding marks potential origins; activity requires licensing and then firing in S phase.
- **"Prokaryotes have only one replication event per cell cycle."** In fast-growing bacteria, multifork replication starts new rounds before an earlier round finishes.
- **"MCM2-7 is active as soon as it is loaded."** The loaded double hexamer is inactive until DDK, S-CDK, and associated factors drive CMG formation.

### Practice Problems

**Example**

1. An *E. coli* chromosome of $4.64 \times 10^6$ bp is replicated from one origin by two forks, each moving at 1000 nt/s. How long does replication take?
   - $t = L/(2v) = 4.64\times 10^6 / (2 \times 1000) = 2320$ s, which is about 38.7 minutes.
2. A human cell has $3.2 \times 10^9$ bp of haploid DNA and replicates the diploid genome ($6.4 \times 10^9$ bp) with 40,000 active origins firing synchronously, each with two forks at 1.5 kb/min. What is the minimum S-phase duration under this idealization?
   - Each origin must copy $6.4\times 10^9 / 40000 = 1.6\times 10^5$ bp. With two forks, each copies $0.8 \times 10^5$ bp, taking $80{,}000 / 1{,}500 \approx 53$ min. In reality, origins fire asynchronously across S phase (typically several hours), so the real S phase is longer than this idealized minimum.
3. In a cell where Cdt1 is overexpressed in S phase, what is the expected outcome, and why?
   - Cdt1 can re-license origins that have already fired because the normal block on licensing is bypassed, so re-replication and DNA damage are expected.
4. A yeast plasmid carries a DNA fragment of unknown function. It transforms yeast efficiently only when it includes an additional centromere sequence, and without one it is lost rapidly. Does the fragment contain an ARS?
   - Poor stability without a centromere is a typical feature of ARS-only plasmids, which replicate but segregate unevenly, so the observation is consistent with the fragment containing an ARS. Direct confirmation requires transformation of a plasmid lacking other replication elements and a test of replication (for example, 2D gel analysis).
5. Why does a plasmid with a ColE1 origin lacking the *rop* gene reach a higher copy number?
   - Rop stabilizes the RNA I–RNA II interaction that inhibits priming, so removal of Rop weakens this negative control and raises plasmid copy number.

### Quick Reference

| Question | Short answer |
| --- | --- |
| What recognizes a bacterial origin? | DnaA-ATP at DnaA boxes in *oriC* |
| What recognizes a eukaryotic origin? | ORC, with Cdc6 and Cdt1 loading MCM2-7 |
| What is the replicative helicase in bacteria? | DnaB |
| What is the replicative helicase in eukaryotes? | CMG (Cdc45–MCM2-7–GINS) |
| When does licensing occur? | Late M and G1, when CDK activity is low |
| When does firing occur? | S phase, with DDK and S-CDK |
| What prevents re-replication in metazoans? | CDK activity, geminin, and degradation of Cdt1 and Cdc6 |
| How are replicated origins sequestered in *E. coli*? | SeqA binding to hemimethylated GATC sites |

**Conclusion**

Origins of replication are the sites at which the replication program is specified and controlled. Their central logic is conserved: initiator recognition, local DNA melting, helicase loading, and replisome assembly. Bacteria concentrate this process at a single, sequence-defined *oriC* governed by DnaA, whereas eukaryotes distribute it across many origins and separate licensing (G1) from firing (S phase) to guarantee once-per-cycle replication. Variations in origin sequence, chromatin context, and timing explain much of how different organisms and tissues balance speed, accuracy, and genome stability.

**Related Topics**

- Replisome architecture: DNA polymerases α, δ, ε, and III; sliding clamps and clamp loaders
- Replication fork progression, leading and lagging strand synthesis, and Okazaki fragment maturation
- Replication termination, *ter* sites, Tus, and decatenation by topoisomerase IV
- Replication stress, fork stalling, and fork restart
- The S-phase and DNA damage checkpoints (ATR–Chk1)
- Telomere replication and the end-replication problem
- Replication timing and 3D genome organization
- Cell cycle control: CDKs, cyclins, and the G1/S transition
- Plasmid copy number control and cloning vector design
- Mitochondrial DNA replication models
- Key references: Jacob, Brenner, and Cuzin (1963); Bell and Stillman (1992, *Nature*); Costa, Hood, and Berger (2013, *FEBS J.* and related reviews); Bleichert, Botchan, and Berger (2015, *Nature*); Costa and Diffley (2022, *Annu. Rev. Biochem.* and related reviews on eukaryotic helicase loading and activation)