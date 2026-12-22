## Whole Genome Duplication


### Definition and Overview

**Whole genome duplication (WGD)** is an event in which an organism's entire genetic complement is doubled, producing a lineage with two copies of every chromosome set and, initially, every gene. WGD is a form of **polyploidization**. It differs from small-scale duplication (SSD), which duplicates individual genes or segments by unequal crossing over, retrotransposition, or segmental duplication.

Two principal categories of WGD are recognized:

- **Autopolyploidy**: genome doubling within a single species, for example by fusion of unreduced (2n) gametes or by somatic doubling. The resulting genome has multiple homologous chromosome sets and often forms multivalents at meiosis.
- **Allopolyploidy**: genome doubling combined with **interspecific hybridization**. The two (or more) subgenomes are divergent (homoeologous) and tend to pair preferentially with their own partners at meiosis, which gives disomic inheritance.

After WGD, the genome is unstable. Over millions of years it undergoes **diploidization**: gene loss (**fractionation**), chromosomal rearrangement, and divergence in sequence and expression, so the lineage returns to a functionally diploid state. Duplicated regions that persist are detectable as **paralogons** (blocks of duplicated genes in conserved order) and as peaks in the distribution of synonymous divergence between paralogs.

**Key Points**

- WGD is a major source of genetic novelty, especially in plants, and it has occurred at key points in the evolution of vertebrates, yeasts, teleost fishes, and many other lineages.
- Paralogs derived from WGD are called **ohnologs**, named for Susumu Ohno, who proposed in 1970 that genome duplication drives evolutionary innovation.
- Most duplicated genes are lost after WGD, but retained ohnologs are biased toward dosage-sensitive genes such as transcription factors, signaling components, and members of multiprotein complexes.
- The detection and dating of ancient WGD events relies on synteny, phylogenetic placement of duplicates, and distributions of synonymous substitutions ($K_s$).
- The evolutionary consequences of WGD, including links to diversification, stress tolerance, and extinction survival, are debated, and many proposed links are correlational [Inference].

### Ploidy Terminology

| Term | Meaning | Example |
| --- | --- | --- |
| **Haploid (n)** | One chromosome set | Gametes of diploid species |
| **Diploid (2n)** | Two sets | Most animals |
| **Triploid (3n)** | Three sets, often sterile because of unbalanced meiosis | Seedless watermelon, some bananas |
| **Tetraploid (4n)** | Four sets | Potato (cultivated), durum wheat (allotetraploid) |
| **Hexaploid (6n)** | Six sets | Bread wheat (allohexaploid, AABBDD) |
| **Octoploid (8n)** | Eight sets | Cultivated strawberry (allo-octoploid) |
| **Paleopolyploid** | Ancient polyploid, now functionally diploid | Vertebrates, *Saccharomyces cerevisiae* |
| **Neopolyploid** | Recently formed polyploid | Many crop species |
| **Mesopolyploid** | Intermediate age, partly diploidized | Brassicaceae ancestor (some analyses) |
| **Homoeologs** | Duplicate genes in an allopolyploid derived from different parental species | Wheat A, B, and D subgenome copies |
| **Ohnologs** | Paralogs derived from WGD | Hox clusters A, B, C, D in vertebrates |

**Whole-genome multiplication versus triplication**: some events add a single extra copy of the genome rather than doubling it (for example, the *Brassica* lineage experienced a whole-genome triplication). The term "WGD" is commonly used loosely for any such event.

### Mechanisms of Formation

```mermaid
flowchart TD
    A["Routes to whole-genome duplication"] --> B["Unreduced gamete formation"]
    A --> C["Polyspermy or polyspermic fertilization"]
    A --> D["Somatic doubling"]
    A --> E["Endoreduplication or endomitosis in germline"]
    B --> B1["Failure of meiotic division - first division restitution or second division restitution"]
    B1 --> F["Two unreduced gametes fuse - autotetraploid"]
    B1 --> G["Unreduced gamete fuses with reduced gamete - triploid bridge"]
    G --> H["Triploid produces unreduced gametes - tetraploid"]
    D --> D1["Mitotic failure: chromosome doubling in meristem or early embryo"]
    A --> I["Interspecific hybridization plus doubling"]
    I --> J["Allopolyploid"]
```

- **Unreduced (2n) gametes** are the most common route in plants. They arise from defects in meiosis such as failure of spindle formation or cytokinesis, and are promoted by environmental stresses such as temperature extremes [Inference regarding relative frequency in nature].
- **Triploid bridge**: fusion of a 2n gamete with a normal n gamete produces a triploid, which may then generate 2n gametes at low frequency and give rise to a tetraploid.
- **Somatic doubling** results from mitotic errors (failure of cytokinesis or endoreduplication). Doubled sectors can contribute to the germline in plants, because flowers form late from vegetative meristems.
- **Cell fusion and endoreplication** produce polyploid cells within tissues of many organisms. Polyploid cells are normal in some tissues, such as mammalian hepatocytes and megakaryocytes, but this is **somatic polyploidy** and is not WGD of a lineage.
- **Experimental induction** uses antimitotic agents such as **colchicine**, **oryzalin**, and **trifluralin**, which inhibit microtubule polymerization and block chromosome segregation. These are widely used in plant breeding.
- **Allopolyploid formation** typically involves hybridization between two species followed by genome doubling, which restores fertility by providing each chromosome with a homologous partner. It can also occur by fusion of unreduced gametes from the parental species.

#### Polyploid Frequency

Polyploidy is common in plants. Estimates suggest that a large fraction of flowering plant species are recent polyploids (figures such as 30–35% are cited in the literature, with differences by method), and all flowering plants may share ancient WGD in their ancestry. Polyploidy is rarer in animals but occurs in some insects, amphibians (e.g., *Xenopus laevis* is an allotetraploid), reptiles, fishes (salmonids, cyprinids such as goldfish and common carp), and invertebrates. Mammals are almost entirely diploid, with rare exceptions such as the tetraploid red viscacha rat (*Tympanoctomys barrerae*), whose polyploid status is debated [Unverified].

### Known and Proposed Ancient WGD Events

Dates, number of events, and exact phylogenetic placement are active research topics, and values below are approximate.

| Lineage | Proposed Event | Approximate Age | Notes |
| --- | --- | --- | --- |
| Vertebrates | **2R hypothesis**: two rounds of WGD early in vertebrate evolution | ~500–550 Mya | Supported by four Hox clusters and paralogon structure. Number, timing, and mechanism (including whether the two rounds were autopolyploid or allopolyploid) remain debated |
| Teleost fishes | Teleost-specific genome duplication (TGD or 3R) | ~310–350 Mya | Visible in zebrafish and medaka as duplicated syntenic blocks. Duplicate Hox clusters were partly lost |
| Salmonids | Salmonid-specific WGD (Ss4R) | ~80–100 Mya | Residual tetrasomic inheritance at some loci, with ongoing rediploidization |
| Cyprinids | Common carp and goldfish lineage WGD | ~8–14 Mya | Recent allotetraploid origin in some analyses |
| *Xenopus* | *X. laevis* allotetraploidization | ~17–18 Mya | L and S subgenomes show asymmetric gene loss |
| Yeast (Saccharomycetaceae) | Hybridization-linked WGD | ~100 Mya | Duplicated chromosomal blocks in *S. cerevisiae*, with ~10–12% of genes retained as ohnolog pairs |
| *Paramecium tetraurelia* | Three successive WGDs | Spanning tens to hundreds of Mya | Many retained duplicates, with high dosage-related retention |
| Angiosperms | A WGD around the origin of flowering plants (ε) | ~160–200 Mya (debated) | Placement and relation to other early events are active topics |
| Core eudicots | Gamma (γ) whole-genome triplication | ~120 Mya | Shared by many eudicots, observed in grape as triplicated blocks |
| Brassicaceae | At-α (alpha), At-β (beta) events | ~40 and ~70 Mya (approximate) | *Arabidopsis thaliana* shows traces of multiple rounds |
| *Brassica* | Whole-genome triplication | ~10–15 Mya | Subgenomes show biased fractionation |
| Poaceae (grasses) | rho (ρ) WGD | ~70 Mya | Visible in rice, maize, and wheat relatives |
| Maize | Maize-specific WGD | ~5–12 Mya | Subgenome dominance (maize1 versus maize2) |
| Cotton (*Gossypium*) | Allotetraploid formation | ~1–2 Mya | Hybrid of A- and D-genome ancestors, with studies of homoeolog expression bias |
| Wheat | Allotetraploid emmer (AABB), allohexaploid bread wheat (AABBDD) | ~0.5 Mya and ~10,000 years ago | Natural allopolyploidization followed by domestication |
| Cultivated strawberry | Allo-octoploid | Recent | Four subgenomes with dominant subgenome patterns |
| Autotetraploid Atlantic horseshoe and others | Arachnid (horseshoe crab and arachnid) WGD | Proposed ~430 Mya | Interpretation is debated, and the case for WGD in chelicerates is still being assessed [Inference] |

The 2R hypothesis has been supported by synteny analysis and by comparison with the amphioxus genome, which has one Hox cluster and no WGD signature. Some analyses have argued instead for gradual duplication or for different numbers of rounds, so the precise history is disputed.

### Genomic Consequences: The Process of Diploidization

```mermaid
flowchart TD
    A["Genome duplication - two copies of every gene"] --> B["Immediate effects: nuclear and cell size, gene dosage, meiotic and epigenetic instability"]
    B --> C["Subgenome divergence and rearrangement"]
    B --> D["Fractionation - loss of duplicates"]
    D --> E["Dosage-sensitive genes preferentially retained"]
    D --> F["Dosage-insensitive genes often reduced to a single copy"]
    C --> G["Diploid-like meiotic pairing - disomic inheritance"]
    E --> H["Retained ohnologs: neofunctionalization or subfunctionalization"]
    F --> I["Reduced gene content, smaller genome"]
    G --> J["Functionally diploid paleopolyploid"]
    H --> J
    I --> J
```

#### Immediate Effects

- **Increase in nuclear and cell volume** (the "nucleotypic effect"): larger cells, often larger organs, and sometimes slower cell cycles and development.
- **Gene dosage changes**: copy number doubles for all genes. In many cases total expression does not double, because of dosage compensation and regulatory feedback.
- **Meiotic instability** in neopolyploids: multivalent formation can cause missegregation, aneuploidy, and reduced fertility. Polyploid lineages that persist have often evolved mechanisms to stabilize meiosis, as in the *ph1* locus in wheat (Pairing homoeologous 1, which restricts homoeologous pairing) and the *ZIP4* region, and a meiotic adaptation seen in *Arabidopsis arenosa* tetraploids.
- **Genomic shock** (McClintock's term): rapid structural and epigenetic changes, such as transposon activation, DNA methylation changes, and homoeolog expression changes, have been observed in newly synthesized allopolyploids. The extent and generality of genomic shock vary among systems.
- **Reproductive isolation**: polyploids are often reproductively isolated from their diploid progenitors because triploid offspring are sterile, which is a mechanism for **instantaneous sympatric speciation** (a minority cytotype exclusion problem, since rare tetraploids are initially disadvantaged by mating with the common diploid).

#### Fractionation and Biased Retention

After WGD, one of each duplicate pair is frequently lost. Fractionation occurs mostly through small deletions and through pseudogenization.

- **Gene dosage balance hypothesis (GBH)**: genes encoding components of macromolecular complexes, signaling pathways, and transcriptional networks are sensitive to relative stoichiometry. Duplicating a single member of such a complex is deleterious, but duplicating all members at once preserves balance. After WGD, these genes are therefore retained, but they are lost after small-scale duplication. This hypothesis explains why the functional categories of retained WGD duplicates and retained tandem duplicates differ.
- **Subgenome dominance**: in many allopolyploids, one subgenome retains more genes and has higher expression, whereas the other loses more genes ("biased fractionation"). Examples: maize (maize1 is dominant), *Brassica rapa* (the least-fractionated subgenome LF is dominant over MF1 and MF2), allotetraploid *Xenopus laevis* (S subgenome retains more genes than L), and cotton. A leading explanation links dominance to differences in transposable element density near genes and to methylation, which affects expression, but the causes remain under study [Inference].
- **Homoeologous exchange (HE)** in allopolyploids replaces one subgenome segment with another by recombination or gene conversion, as seen in *Brassica napus* and some other polyploids.

#### Quantitative Model of Gene Retention

A simple model describes the persistence of a duplicate under random loss. With a constant loss rate $\lambda$ per duplicate pair per unit time, the fraction of pairs still retained at time $t$ is:

$$S(t) = e^{-\lambda t}$$

**Example**

If a WGD occurred 100 Mya and about 15% of duplicate pairs remain today, then $S = 0.15$ and:

$$\lambda = -\frac{\ln(0.15)}{100\ \text{My}} = \frac{1.897}{100} \approx 0.019\ \text{per pair per My}$$

The half-life of a pair is therefore $t_{1/2} = \ln 2/\lambda \approx 36.5$ My. This is a deliberately simplified model, because loss rates vary among gene classes (dosage-sensitive genes have far lower rates) and the time course is usually biphasic, with rapid early loss followed by slower loss of retained pairs.

### Evolutionary Fates of Duplicated Genes after WGD

| Fate | Description | Example |
| --- | --- | --- |
| **Nonfunctionalization** | One copy decays into a pseudogene or is deleted | Most duplicates |
| **Dosage retention** | Both copies preserved to maintain stoichiometry | Ribosomal protein genes, histones in yeast |
| **Subfunctionalization** | Ancestral roles are partitioned between copies (duplication–degeneration–complementation) | Zebrafish duplicate paralogs with partitioned expression |
| **Neofunctionalization** | One copy gains a new function | Plant secondary metabolism genes, glucosinolate pathway evolution in Brassicaceae |
| **Concerted evolution** | Gene conversion keeps homoeologs similar | Some homoeolog pairs in allopolyploids |

#### Illustrative Cases

- **Hox genes**: four clusters (HOXA, B, C, D) in tetrapods versus one in amphioxus. Teleosts have seven or eight clusters, reflecting an additional round and secondary loss.
- **Yeast glucose metabolism**: after the yeast WGD, duplicated hexokinase, glucose transporter, and glycolytic enzyme genes were retained, and one hypothesis proposes this improved fermentative flux (the "make-accumulate-consume" strategy, which produces ethanol in the presence of oxygen). This link to the Crabtree effect is an interpretation and not proven to be causal [Inference].
- **Plant secondary metabolism and flowering**: retained duplicates in MADS-box genes, which are involved in floral organ identity and are linked to angiosperm diversification, along with glucosinolate and other defense pathways.
- **Teleost vision and pigmentation**: duplicated opsin and pigment-cell genes in teleosts.
- **Wheat**: polyploidy buffers deleterious mutation, since homoeologs can compensate for loss of function. This affects mutation screening, because a phenotype often needs mutations in all three homoeologs.

### Detection and Dating of WGD

#### Evidence Types

```mermaid
flowchart LR
    A["Genomic data"] --> B["Synteny and paralogon analysis"]
    A --> C["Ks age distribution of paralogs"]
    A --> D["Gene tree and species tree reconciliation"]
    A --> E["Chromosome number and cytogenetics"]
    A --> F["Subgenome phasing in allopolyploids"]
    B --> G["Duplicated blocks with interleaved gene loss"]
    C --> H["Peak at a characteristic Ks value"]
    D --> I["Many duplications mapped to the same branch"]
    G --> J["WGD inference"]
    H --> J
    I --> J
    E --> J
    F --> J
```

1. **Synteny-based detection**: duplicated chromosomal segments with conserved gene order, such as paralogons. Tools: MCScanX, SynMap/CoGe, DAGchainer, i-ADHoRe, SynMap2.
2. **$K_s$ distributions**: for all paralogous gene pairs within a genome, a histogram of synonymous distance $K_s$ is built. A WGD event creates a burst of duplicates at one time, producing a **peak** (in addition to the continuous decaying background from small-scale duplication). Tools: wgd, KaKs_Calculator, codeml.
3. **Phylogenomic placement**: gene trees are reconciled with a species tree. If many duplication nodes map to one branch, a WGD is supported. Tools: ASTRAL-based methods, DupTree, GRAMPA, Notung, and gene-count approaches in WGDgc, MAPS, and PUG.
4. **Comparison to a non-duplicated outgroup**: a 2:1 or 1:2 gene ratio between a duplicated and non-duplicated genome (as in amphioxus versus vertebrates, or *Kluyveromyces* versus *Saccharomyces*) pinpoints the event.
5. **Cytogenetics**: chromosome counting, flow cytometry for genome size, FISH, and genomic in situ hybridization (GISH) to identify subgenome origin.
6. **Subgenome phasing**: in allopolyploids, subgenomes are assigned using diagnostic repeats or progenitor k-mers (tools such as SubPhaser).

#### Dating a WGD with $K_s$

If the WGD paralogs diverged at time $T$ and the neutral substitution rate at synonymous sites is $r$ per site per year per lineage, the peak of the $K_s$ distribution gives:

$$T = \frac{K_s}{2r}$$

**Example**

For a WGD peak at $K_s = 0.65$ and an illustrative synonymous rate of $r = 6.5\times10^{-9}$ substitutions per synonymous site per year:

$$T = \frac{0.65}{2\,(6.5\times10^{-9})} = 5.0\times10^{7}\ \text{years}$$

That corresponds to about 50 million years. The estimate has these known limits:

- Synonymous substitution saturates when $K_s$ exceeds about 1–2, which makes older events difficult to date.
- Rates vary across lineages (for example, annuals versus perennials), so the same $K_s$ may represent different ages in different species.
- Gene conversion between paralogs lowers observed $K_s$, shifting the peak younger.
- Recently fractionated genomes have few paralogs left to analyze.
- Allopolyploid peaks include **speciation divergence** (the divergence between parental genomes) and not only the time of polyploidization, so interpretation needs a comparison with orthologous $K_s$ between species.

#### Computing a $K_s$ Peak

```python
import numpy as np

def ks_peak(ks_values, bins=60, ks_min=0.05, ks_max=2.0):
    """Estimate the mode of a Ks distribution using a histogram.

    Real analyses fit a mixture model (for example Gaussian or lognormal
    components over an exponential background) to separate WGD peaks
    from small-scale duplication.
    """
    ks = np.asarray(ks_values, dtype=float)
    ks = ks[(ks >= ks_min) & (ks <= ks_max)]
    counts, edges = np.histogram(ks, bins=bins, range=(ks_min, ks_max))
    centers = (edges[:-1] + edges[1:]) / 2
    return centers[np.argmax(counts)]

def wgd_age_my(ks_peak_value, rate_per_site_per_year):
    """T = Ks / (2r), returned in millions of years."""
    return ks_peak_value / (2 * rate_per_site_per_year) / 1e6

# Simulated data: exponential SSD background plus a WGD peak near Ks = 0.65
rng = np.random.default_rng(42)
ssd = rng.exponential(scale=0.25, size=4000)
wgd = rng.normal(loc=0.65, scale=0.08, size=1500)
ks_all = np.concatenate([ssd, wgd])

peak = ks_peak(ks_all)
age = wgd_age_my(peak, 6.5e-9)
print(f"Estimated Ks peak ~ {peak:.2f}; age ~ {age:.0f} My (illustrative rate)")
```

**Output**

```text
Estimated Ks peak ~ 0.65; age ~ 50 My (illustrative rate)
```

The exact output depends on the random seed and the binning. The simulation is illustrative, and the decaying SSD background can shift the apparent peak in real data, so mixture modeling is preferred over a simple histogram mode.

#### Example Workflow

```bash
# 1. All-versus-all protein search within the genome, then synteny detection
diamond makedb --in proteins.faa -d genomeDB
diamond blastp -d genomeDB -q proteins.faa -o self.blast \
    --outfmt 6 --max-target-seqs 5 --evalue 1e-10 --threads 8
MCScanX genome   # expects genome.gff and genome.blast in the working directory

# 2. Ks distribution for paralogs and anchor pairs (wgd package, version-dependent)
wgd dmd proteins.cds -o wgd_dmd
wgd ksd wgd_dmd/proteins.cds.tsv proteins.cds -o wgd_ksd
wgd syn -f gene -a mcl proteins.gff wgd_dmd/proteins.cds.tsv -o wgd_syn

# 3. Dot plot of synteny blocks from MCScanX output
python -m jcvi.graphics.dotplot genome.anchors
```

Command syntax and defaults vary among software versions, so consult the documentation of the installed release.

### Subgenome Structure and Allopolyploid Genomics

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img" aria-label="Allopolyploid formation and diploidization">
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Allopolyploid Formation and Diploidization (svg_diagram)</text>
<rect x="60" y="50" width="130" height="44" rx="4" fill="#cfe2f3" stroke="currentColor" />
<text x="125" y="70" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Species A (2n = AA)</text>
<text x="125" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">gametes: A</text>
<rect x="570" y="50" width="130" height="44" rx="4" fill="#d9ead3" stroke="currentColor" />
<text x="635" y="70" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Species B (2n = BB)</text>
<text x="635" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">gametes: B</text>
<line x1="125" y1="94" x2="320" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#wgdArrow)" />
<line x1="635" y1="94" x2="440" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#wgdArrow)" />
<rect x="300" y="140" width="160" height="44" rx="4" fill="#fff2cc" stroke="currentColor" />
<text x="380" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Hybrid (AB), sterile</text>
<text x="380" y="176" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">no homologous pairing</text>
<line x1="380" y1="184" x2="380" y2="214" stroke="currentColor" stroke-width="1.5" marker-end="url(#wgdArrow)" />
<text x="392" y="204" font-family="sans-serif" font-size="11" fill="currentColor">genome doubling</text>
<rect x="290" y="214" width="180" height="44" rx="4" fill="#fce5cd" stroke="currentColor" />
<text x="380" y="234" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Allotetraploid (AABB)</text>
<text x="380" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">fertile, disomic pairing</text>
<line x1="380" y1="258" x2="380" y2="286" stroke="currentColor" stroke-width="1.5" marker-end="url(#wgdArrow)" />
<text x="392" y="278" font-family="sans-serif" font-size="11" fill="currentColor">millions of years</text>
<text x="380" y="304" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Fractionation, biased subgenome loss, rearrangement, functional diploid</text>
<text x="380" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Schematic only. Real genomes carry many chromosomes per subgenome.</text>
</svg>

Features of allopolyploid genomes:

- **Homoeolog expression bias**: homoeologous gene pairs are often expressed unequally, and bias can be tissue-specific and environment-specific. Expression bias can be inherited from parental differences ("parental legacy") or arise from the new genome context.
- **Expression-level dominance**: the total expression of a homoeolog pair resembles that of one parent, a pattern reported in cotton and other polyploids.
- **Subgenome-specific epigenomes**: DNA methylation and small RNA (siRNA) landscapes differ between subgenomes, partly reflecting transposable element content.
- **Homoeolog silencing and neofunctionalization** contribute to phenotypic novelty.
- **Cytonuclear coordination**: nuclear subgenomes from different parents may be matched to organelle genomes from only one parent (the maternal progenitor), and biased expression or retention of the nuclear genes whose products interact with organelle proteins has been reported [Inference regarding generality].
- **Synthetic allopolyploids** (such as resynthesized *Brassica napus* and *Arabidopsis suecica*) allow study of early events in real time, though they may differ from natural polyploids that have been selected for thousands of generations.

### Comparison of Duplication Types

| Feature | Whole-Genome Duplication | Tandem Duplication | Retroduplication | Segmental Duplication |
| --- | --- | --- | --- | --- |
| Scale | Entire genome | Adjacent gene copies | Single mRNA-derived copy | Blocks from 1 kb to Mb |
| Mechanism | Meiotic or mitotic failure, hybridization | Unequal crossing over | Reverse transcription and integration | Non-allelic recombination, replication errors |
| Gene dosage balance | Preserved (all genes duplicated) | Disrupted | Disrupted | Disrupted |
| Regulatory context copied | Yes | Usually | Usually not | Often partial |
| Typical retained functions | Transcription factors, signaling, complexes | Stress response, immunity, environment interaction | Testis-expressed retrogenes | Lineage-specific genes |
| Chromosomal context | Syntenic blocks | Clusters | Dispersed | Often pericentromeric and subtelomeric |

### Evolutionary and Ecological Significance

#### Evolutionary Hypotheses

- **Source of evolutionary novelty**: Ohno's hypothesis proposed that duplicated genes escape selective constraint and can acquire new functions. WGD supplies thousands of such opportunities at once.
- **Gene regulatory innovation**: duplicated regulators and developmental genes enable partitioning of expression domains. The vertebrate WGDs have been linked to the expansion of developmental gene families and to complexity in the nervous system and immune system, although causation is difficult to test [Inference].
- **Adaptive radiation**: WGD in teleost fishes, angiosperms, and other groups has been correlated with high diversity. A statistical association between polyploidy and diversification rates has been reported in some groups and not others. Polyploids may also have higher extinction rates in some analyses, so net effects are context-dependent [Inference].
- **Survival through crisis**: some studies found a cluster of plant WGDs near the Cretaceous–Paleogene (K–Pg) boundary (~66 Mya), leading to proposals that polyploids were better able to survive environmental upheaval. This is a hypothesis, and clustering of event estimates may be affected by dating uncertainty [Inference].
- **Heterosis and buffering**: allopolyploids combine divergent genomes and may show fixed heterozygosity and hybrid vigor, and duplicate genes can buffer deleterious mutations.
- **Niche expansion and stress tolerance**: polyploids often have wider ecological ranges, and tolerance of drought, salinity, or cold has been reported in several systems, although effects vary and are not universal.
- **Evolutionary dead end hypothesis**: older arguments considered polyploids to be evolutionary dead ends because of lost genetic diversity and low adaptability. Counterexamples such as angiosperms and the vertebrate lineage argue that polyploidization can open long-term opportunities.

#### Agriculture and Biotechnology

- **Crop polyploids**: bread wheat (hexaploid), cotton (allotetraploid), oilseed rape (*Brassica napus*, allotetraploid), potato (autotetraploid), sugarcane (highly polyploid and aneuploid), strawberry (octoploid), banana (triploid cultivars), peanut (allotetraploid), tobacco, oat, and coffee (*Coffea arabica*, allotetraploid).
- **Seedless triploid fruit**: triploid watermelon and banana are sterile because of unbalanced meiosis, and they are propagated vegetatively or by crossing tetraploids with diploids.
- **Induced polyploidy** with colchicine or oryzalin is used to increase organ size, to restore fertility in wide hybrids (as with the cereal *Triticale*, a wheat–rye hybrid), and to create bridge crosses.
- **Genome editing in polyploids** needs multiplexed guides or conserved target sequences to alter all homoeologs at once, which complicates breeding.
- **Aquaculture**: induced triploidy is used for sterile fish and shellfish, such as triploid oysters and salmon, to reduce reproduction and escape risk.

#### Medical Relevance

- **Somatic polyploidy and tumors**: whole-genome doubling (WGD) is a common event in cancer, occurring in roughly a third of tumors in large pan-cancer studies (estimates differ by cancer type and method). It is associated with chromosomal instability, tolerance of aneuploidy, and poor prognosis in several analyses. Tumor WGD is somatic and is distinct from heritable WGD in evolution, but it is mechanistically related (cytokinesis failure, endoreduplication, cell fusion, mitotic slippage).
- **Polyploid tissues**: normal polyploid cells exist in the liver (hepatocytes), heart, megakaryocytes, and trophoblast giant cells, and polyploidy is linked to tissue repair, tolerance of stress, and genome-damage resistance.
- **Chemotherapy relevance**: WGD in tumors can increase tolerance of genotoxic stress and alter drug response. Therapeutic approaches that target WGD-associated vulnerabilities are being explored [Speculation].

### Practical Analysis: Summary of a WGD Inference Pipeline

1. **Obtain a high-quality assembly** (preferably chromosome-scale, haplotype-resolved for polyploids) and a consistent gene annotation.
2. **Compute within-genome paralogs** by all-versus-all protein alignment and cluster into gene families.
3. **Detect syntenic blocks** and identify anchor pairs of paralogs within collinear regions.
4. **Build $K_s$ distributions** for all paralogs and for anchor pairs. Fit a mixture model with components for background SSD and WGD.
5. **Compare to relatives**: compute orthologous $K_s$ between species to place the WGD relative to speciation events and to calibrate the rate.
6. **Test with phylogenomics**: reconcile gene trees with the species tree and test for an excess of duplications on a branch relative to a null model.
7. **Date and cross-check** using fossil-calibrated molecular clocks, and interpret ages with their uncertainty.
8. **Characterize subgenomes** in allopolyploids: assign homoeologs, measure fractionation bias and expression bias, and check for homoeologous exchange.

**Key Points**

- A single line of evidence rarely proves an ancient WGD. Convergent support from synteny, $K_s$, and phylogenomics is preferred.
- Genome assembly and annotation quality control is critical, because incomplete assemblies can fragment synteny blocks and underestimate paralog counts.
- Old events are harder to detect because of fractionation, rearrangement, and $K_s$ saturation.

### Limitations and Pitfalls

- **Segmental duplication or large-scale duplication versus WGD**: block duplications can mimic a partial genome duplication in $K_s$ histograms.
- **Variable substitution rates** across lineages produce inconsistent ages from the same $K_s$.
- **Hybridization and introgression** create apparent duplications with ages that reflect speciation and not genome doubling.
- **Gene conversion** between homoeologs or paralogs homogenizes sequences and biases age estimates downward.
- **Assembly collapse** in autopolyploid or highly similar subgenomes can merge duplicated regions, and haplotype-resolved assemblies reduce this.
- **Incomplete lineage sorting and gene tree error** affect phylogenomic duplication counts.
- **Causal claims about adaptation**: linking WGD to a trait or diversification burst remains largely correlative, so statements need caveats [Inference].

### Common Misconceptions

- WGD is not the same as gene duplication in general. WGD duplicates all genes together, preserving relative dosage, whereas small-scale duplication affects individual genes and tends to perturb dosage balance.
- Polyploid does not mean "more complex" or "better." Polyploids may have larger cells and sometimes higher stress tolerance, but many neopolyploids go extinct quickly.
- Humans and other mammals are not recent polyploids, but they descend from ancient vertebrate WGD events, and many human gene families have 2–4 members as a result.
- A polyploid genome is not necessarily twice the size of its diploid relative. Genome downsizing and gene loss often reduce size after doubling.
- Autopolyploids and allopolyploids are not the same. They differ in meiotic behavior, in inheritance pattern (polysomic versus disomic), and in the divergence between their subgenomes.
- All duplicates are not retained. Typically a small minority of duplicates persist, and those that do are biased toward dosage-sensitive functional classes.
- A $K_s$ peak is not direct proof of WGD. It is evidence that needs synteny or phylogenetic support.

**Conclusion**

Whole genome duplication doubles an organism's entire gene set at once, either within a species (autopolyploidy) or together with hybridization (allopolyploidy). It arises through unreduced gametes, somatic doubling, and related mechanisms, and it has shaped the genomes of vertebrates, teleost fishes, yeasts, many plants, and some other lineages. After duplication, genomes undergo diploidization, in which most duplicates are lost, dosage-sensitive genes are retained, subgenomes become biased in gene content and expression, and chromosomes rearrange. These processes generate raw material for neofunctionalization and subfunctionalization and may influence diversification, though many such links remain correlative. Detecting and dating WGD uses synteny, $K_s$ distributions, and phylogenomic reconciliation, each with known limits. WGD also underlies major crops, informs breeding and genome editing strategies, and has a somatic counterpart that is common in cancer.

**Related Topics**

- Gene families and pseudogenes
- Gene dosage balance hypothesis and dosage sensitivity
- Ohnologs and vertebrate Hox cluster evolution
- Autopolyploidy, allopolyploidy, and meiotic stabilization
- Subgenome dominance and biased fractionation
- Homoeolog expression bias and genomic shock
- Synteny analysis and paralogon reconstruction
- $K_s$ distributions and molecular clock dating
- Polyploidy and speciation
- Polyploid crop genomics (wheat, cotton, *Brassica*, strawberry)
- Genome editing in polyploid organisms
- Whole-genome doubling in cancer evolution
- Comparative genomics and ancestral karyotype reconstruction
- Yeast whole-genome duplication and metabolic evolution
- Polyploidy and the K–Pg mass extinction hypothesis