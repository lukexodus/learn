## Molecular Evidence


### Overview

**Molecular evidence** for evolution comes from comparing the biological macromolecules of different organisms: DNA, RNA, and proteins. Because all cellular life stores hereditary information in nucleic acids and builds its machinery from proteins, sequences of these molecules carry a record of ancestry. Mutations accumulate in lineages over time, so the amount and pattern of sequence difference between species reflects how recently they shared a common ancestor and how their lineages branched.

Molecular evidence is powerful for several reasons:

- It is **quantitative**: differences can be counted and statistically analyzed.
- It is **independent** of anatomy, fossils, and development, so agreement between these datasets is a strong test of common descent.
- It is **universal**: the same genetic code and many of the same core genes are found in bacteria, archaea, and eukaryotes.
- It is **abundant**: complete genomes provide millions to billions of characters for comparison.
- It can resolve relationships that anatomy cannot, such as among microbes or among morphologically similar species.

**Key Points**

- Sequence similarity tracks evolutionary relatedness: more closely related species generally have more similar DNA and proteins.
- Phylogenetic trees built from independent molecules tend to agree with each other and with trees built from anatomy and fossils.
- The universal genetic code, shared core genes, pseudogenes, endogenous retroviruses, and conserved synteny are all expected under common descent.
- Molecular clocks use rates of sequence change to estimate divergence times, and are calibrated with fossils and geological events.
- Molecular evidence both confirms and refines conclusions drawn from other lines of evidence.

---

### Core Concepts and Definitions

| Term | Definition |
| --- | --- |
| **Homologous sequences** | Sequences that share ancestry, regardless of how similar they currently are |
| **Orthologs** | Homologous genes in different species that diverged through speciation |
| **Paralogs** | Homologous genes within a genome that arose through gene duplication |
| **Substitution** | Replacement of one nucleotide or amino acid by another over evolutionary time |
| **Synonymous substitution** | A nucleotide change that does not alter the encoded amino acid |
| **Nonsynonymous substitution** | A nucleotide change that alters the encoded amino acid |
| **Sequence alignment** | Arrangement of sequences to identify positions that descend from a common ancestral position |
| **Phylogenetic tree** | A branching diagram representing inferred evolutionary relationships |
| **Molecular clock** | The idea that substitutions accumulate at a roughly regular rate, permitting estimation of divergence times |
| **Pseudogene** | A genomic sequence resembling a gene but unable to produce a functional product |
| **Endogenous retrovirus (ERV)** | Viral DNA integrated into a host germline genome and inherited as part of it |
| **Synteny** | Conservation of gene order along chromosomes in different species |
| **Conserved sequence** | A sequence that has changed little over evolutionary time, usually due to purifying selection |
| **Horizontal gene transfer (HGT)** | Transfer of genetic material between organisms other than by parent-to-offspring inheritance |
| **Phylogenomics** | Inference of evolutionary relationships using genome-scale data |
| **Incomplete lineage sorting (ILS)** | Retention of ancestral genetic polymorphism through successive speciation events, causing some gene trees to differ from the species tree |

---

### The Universal Genetic Code and Shared Biochemistry

#### Universal Features

All known cellular life shares fundamental molecular features:

- **DNA** (or RNA in some viruses) as the hereditary material.
- A **triplet genetic code** in which three-nucleotide codons specify amino acids.
- **Ribosomes** that translate messenger RNA into proteins.
- The same **20 standard amino acids** (with rare additions such as selenocysteine and pyrrolysine in some organisms).
- Use of **ATP** as the main energy currency.
- Shared core metabolic pathways such as glycolysis.
- **Left-handed (L) amino acids** in proteins and **right-handed (D) sugars** in nucleic acids.

The genetic code is nearly universal. A small number of variants exist (for example, in mitochondrial genomes and in some ciliates and bacteria), and these variants are themselves consistent with derivation from the standard code. The code also shows a non-random structure in which similar codons tend to encode chemically similar amino acids, which reduces the effect of point mutations.

**Example: expression across species**

A human gene for insulin, when inserted into bacteria, is translated into functional human proinsulin (with additional processing steps for the mature hormone). This works because bacteria and humans use the same codon assignments. The same principle underlies recombinant production of many therapeutic proteins.

**Key Points**

- A shared code is expected if all life descended from a common ancestor population. Independent origins would not be expected to converge on identical assignments for 61 sense codons.
- Many alternative codes are theoretically possible, so the shared code is not forced by chemistry alone, though some stereochemical or error-minimization constraints may have shaped it [Inference regarding the relative roles of chance and selection in code origin].

---

### Sequence Comparison and Molecular Homology

#### Protein Sequence Similarity

Proteins performing the same function in different species have similar amino acid sequences, and the degree of similarity generally decreases with evolutionary distance.

| Protein | Function | Observation |
| --- | --- | --- |
| **Cytochrome c** | Electron transport in mitochondria | Highly conserved across eukaryotes. Humans and chimpanzees have identical sequences, and differences increase for more distant species |
| **Hemoglobin and myoglobin** | Oxygen binding and storage | Amino acid differences among vertebrates correlate with divergence time |
| **Histone H4** | DNA packaging | Extremely conserved between plants and animals, with very few amino acid differences |
| **Ribosomal proteins and rRNA** | Translation | Universally present and used to build the tree of life |
| **Actin** | Cytoskeleton | Highly conserved across eukaryotes |
| **Ubiquitin** | Protein tagging | Nearly identical across eukaryotes |

#### Nucleotide-Level Comparison

DNA sequences can be compared at many levels:

- **Protein-coding regions**, which are constrained by function.
- **Non-coding regulatory regions**, some of which are highly conserved (ultraconserved elements).
- **Neutral regions** such as synonymous sites and many intergenic sequences, which evolve closer to the neutral rate.

The distinction between coding and non-coding changes is useful because functional sequences are expected to change more slowly than neutral ones, and the contrast reveals selection.

#### Human and Chimpanzee Comparison

Comparisons of human and chimpanzee genomes show very high overall sequence identity in alignable regions, with single-nucleotide differences on the order of one percent and additional differences due to insertions, deletions, and duplications. The precise percentage reported depends on how insertions and deletions are counted and on the version of the genome assemblies used, so the commonly cited figures vary by study [Inference for the exact figure]. Humans have 23 pairs of chromosomes and chimpanzees have 24. Human chromosome 2 corresponds to the fusion of two ancestral ape chromosomes (see the section on chromosomal evidence).

---

### Building and Reading Phylogenies from Molecular Data

#### Workflow

```mermaid
flowchart TD
    A["Collect homologous sequences from many species"]
    A --> B["Multiple sequence alignment"]
    B --> C["Choose substitution model"]
    C --> D{"Tree inference method"}
    D --> E["Distance methods: UPGMA, neighbor-joining"]
    D --> F["Maximum parsimony"]
    D --> G["Maximum likelihood"]
    D --> H["Bayesian inference"]
    E --> I["Candidate tree"]
    F --> I
    G --> I
    H --> I
    I --> J["Assess support: bootstrap or posterior probability"]
    J --> K["Compare with trees from independent genes, anatomy, fossils"]
```

#### Distance Corrections

Raw counts of differences underestimate the true amount of evolutionary change because multiple substitutions can occur at the same site (**saturation**) and some substitutions revert to the original state. Models correct for this.

The **p-distance** is the proportion of sites that differ:

$$p = \frac{n_d}{L}$$

where $n_d$ is the number of differing sites and $L$ is the number of compared sites.

The **Jukes–Cantor (JC69)** model assumes equal base frequencies and equal substitution rates among all nucleotides. The corrected distance is:

$$d = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

This formula is valid only for $p < 0.75$, since at $p = 0.75$ sequences are effectively random relative to each other.

More complex models, such as Kimura two-parameter (distinguishing transitions from transversions), HKY85, and the general time-reversible (GTR) model, relax these assumptions.

**Example: worked calculation**

Two aligned sequences of 500 sites differ at 60 sites. Then $p = 60/500 = 0.12$, and the Jukes–Cantor distance is:

$$d = -\frac{3}{4}\ln\left(1 - \frac{4}{3}(0.12)\right) = -0.75\ln(0.84) \approx 0.75 \times 0.1744 \approx 0.131$$

The corrected distance (about 0.131 substitutions per site) is slightly larger than the raw proportion (0.12), as expected.

#### Python Example: Distances and Neighbor-Joining

The following code computes Jukes–Cantor distances for toy sequences and builds a simple tree with the neighbor-joining algorithm using Biopython. The sequences are invented for illustration and are not real genes. Output formatting may vary slightly with the library version.

```python
import math
from Bio.Phylo.TreeConstruction import DistanceMatrix, DistanceTreeConstructor
from Bio import Phylo

seqs = {
    "Human":   "ATGGCTAAGTCCGTACGA",
    "Chimp":   "ATGGCTAAGTCCGTACGA",
    "Gorilla": "ATGGCTAAGTCAGTACGT",
    "Mouse":   "ATGGCAAAGTCTGTTCGT",
    "Chicken": "ATGGCAAGGTCTGATCAT",
}
names = list(seqs)

def jc_distance(a, b):
    p = sum(x != y for x, y in zip(a, b)) / len(a)
    return -0.75 * math.log(1 - (4.0 / 3.0) * p)

# Lower-triangular matrix required by Biopython
matrix = []
for i, n1 in enumerate(names):
    row = [jc_distance(seqs[n1], seqs[names[j]]) for j in range(i)] + [0.0]
    matrix.append(row)

dm = DistanceMatrix(names, matrix)
tree = DistanceTreeConstructor().nj(dm)
Phylo.draw_ascii(tree)
```

**Output**

The exact tree layout and branch lengths depend on the algorithm and library version. The expected topology groups Human and Chimp most closely, then Gorilla, then Mouse, with Chicken as the most distant.

```text
(Human, Chimp) joined first
-> joined with Gorilla
-> joined with Mouse
-> Chicken at the base
```

Interpretation: the tree recovers the relationships expected from anatomy and the fossil record. In real analyses, thousands of sites, model selection, and statistical support values are used.

#### Statistical Support

- **Bootstrap support**: the alignment columns are resampled with replacement many times, a tree is built from each resample, and the percentage of replicates containing a given branch is reported.
- **Posterior probability**: in Bayesian analysis, the probability of a clade given the data, model, and priors.
- **Congruence**: independent genes producing the same branching pattern is stronger evidence than support from a single gene.

---

### Congruence of Independent Data

One of the strongest arguments for common ancestry is that trees constructed from independent datasets converge on very similar topologies.

| Dataset | Typical Contribution |
| --- | --- |
| **Morphology and fossils** | Classical groupings and timing of divergences |
| **Mitochondrial DNA** | Maternally inherited, rapidly evolving, useful for recent divergences |
| **Nuclear genes** | Biparental inheritance, wide range of evolutionary rates |
| **Ribosomal RNA** | Universal and slowly evolving, used for the deepest relationships |
| **Whole genomes** | Genome-scale analyses for resolving difficult nodes |
| **Rare genomic changes** | Insertions of transposable elements, gene order changes, and indels that act as characters with low homoplasy |

Where molecular and morphological trees disagree, the conflict often reflects convergent evolution in morphology, incomplete lineage sorting, hybridization, or horizontal gene transfer, and these can be tested with additional data. For example, molecular data placed whales within even-toed hoofed mammals (artiodactyls), and later fossil discoveries of early whales with artiodactyl-type ankle bones supported this placement.

**Key Points**

- If species had been created independently, no particular reason exists for different molecules to yield the same nested hierarchy.
- Statistical measures of congruence among independent genes show strong agreement for most major vertebrate relationships, with a few well-studied exceptions.

---

### Molecular Evidence from Genome Features

#### Pseudogenes

A **pseudogene** is a disabled copy of a functional gene. Shared pseudogenes with the same disabling mutations in related species are best explained by inheritance from a common ancestor in which the mutation first arose.

| Example | Description |
| --- | --- |
| ***GULO*** | The gene for L-gulonolactone oxidase, the last enzyme of vitamin C synthesis, is functional in most mammals but is a pseudogene in haplorrhine primates (including humans), guinea pigs, and some bats. Shared disabling mutations among primates indicate inheritance from a common ancestor |
| **Olfactory receptor pseudogenes** | Humans carry a large proportion of olfactory receptor genes that are pseudogenes, many of which are functional in other mammals. The exact percentages vary by study and species [Unverified for exact figures] |
| **Enamel-related genes in toothless taxa** | Genes such as *ENAM* and *AMEL* are degraded in toothless baleen whales and modern birds |
| **Vitellogenin remnants** | Placental mammals retain degraded vitellogenin (yolk protein) gene remnants |

Pseudogenes are also a molecular counterpart of vestigial structures. A functional designer building each species independently would have little reason to include broken copies of genes whose working versions occur in relatives.

#### Endogenous Retroviruses and Transposable Elements

Retroviruses integrate DNA copies of their genomes into host chromosomes. When integration occurs in germline cells, the viral sequence is inherited as a normal part of the host genome. Insertion sites are largely random, so finding the **same insertion at the same genomic position** in two species is strong evidence that they inherited it from a common ancestor.

```mermaid
flowchart TD
    A["Ancestral primate genome without insertion"]
    A --> B["Retroviral insertion in germline at one chromosomal site"]
    B --> C["Insertion inherited by all descendants of this ancestor"]
    C --> D["Species 1: insertion present at the same site"]
    C --> E["Species 2: insertion present at the same site"]
    C --> F["Species 3: insertion present at the same site"]
    A --> G["Lineage that diverged earlier: insertion absent"]
```

Humans carry thousands of ERV insertions, together making up roughly 8 percent of the genome, though the figure depends on the annotation method [Inference for the exact percentage]. Many are shared with chimpanzees and other apes at identical positions. Other transposable elements such as **Alu** elements (primate-specific short interspersed elements) and **LINEs** (long interspersed nuclear elements) are used in the same way. Insertions rarely precisely excise, so presence and absence patterns form characters with very low chance of independent origin (low homoplasy), which makes them useful for resolving phylogenies.

A well-studied case is the placental protein **syncytin**, encoded by genes derived from endogenous retroviral *env* genes and co-opted for placenta formation in mammals. Different mammal lineages acquired different syncytin genes from different retroviral sources, which is an example of independent co-option [Inference regarding the exact number of independent events].

**Example: testing shared insertions**

Suppose a retroviral insertion occurs at the identical chromosomal coordinate in human, chimpanzee, and gorilla genomes but is absent from the orangutan genome. The most parsimonious interpretation is a single insertion event in the common ancestor of humans, chimpanzees, and gorillas after the lineage leading to orangutans diverged. Independent insertions at the same nucleotide position in three separate lineages would be extraordinarily unlikely.

The probability of independent insertion of an element at the same site in two lineages can be approximated for a genome of $G$ possible insertion sites as:

$$P \approx \frac{1}{G}$$

For a genome with $G = 3 \times 10^9$ possible positions (treating each as equally likely, which is a simplification), $P \approx 3.3 \times 10^{-10}$ for one specific match, and it decreases multiplicatively for matches at multiple independent loci. Real insertion sites are not uniform, as some regions are preferred, so this is a rough illustration and not an exact estimate.

#### Conserved Synteny and Chromosomal Evidence

Gene order along chromosomes is often conserved over long evolutionary times, allowing comparison of chromosome structure among species.

- **Human chromosome 2 fusion**: Humans have 46 chromosomes, and other great apes have 48. Human chromosome 2 shows features of a head-to-head fusion of two ancestral ape chromosomes: remnants of telomere sequences at the fusion point in the middle of the chromosome, a vestigial second centromere, and gene order matching two separate chimpanzee chromosomes (2A and 2B).
- **Conserved gene blocks**: large regions of the human genome correspond to regions of the mouse genome in the same gene order. These are called conserved syntenic blocks.
- **Sex chromosome evolution**: therian mammal X chromosomes share extensive conserved gene content, and the mammalian Y chromosome has degenerated, showing a progressive loss of genes.

#### Gene Families and Duplication

Gene duplication provides raw material for new functions, and the pattern of duplicated genes mirrors evolutionary history.

| Gene Family | Pattern |
| --- | --- |
| **Globins** | Ancestral gene duplicated to give myoglobin and hemoglobin lineages, and further duplications produced alpha and beta globin genes. Fetal and adult globins in mammals arise from duplicates |
| **Hox clusters** | A single ancestral cluster in early animals, expanded to four clusters in vertebrates through whole-genome duplications |
| **Opsins** | Duplications and divergence in visual pigment genes underlie color vision. Old World primates have trichromatic vision because of a duplication of the X-linked opsin gene [Inference regarding the exact timing of the duplication] |
| **Olfactory receptors** | A very large gene family with lineage-specific expansions and losses |

---

### Molecular Clocks

#### Principle

Zuckerkandl and Pauling (1960s) observed that the number of amino acid differences in hemoglobin between species increased roughly in proportion to their divergence time as estimated from fossils. This led to the **molecular clock hypothesis**: for a given molecule, the rate of substitution is approximately constant over time.

Under the **neutral theory of molecular evolution** (Kimura), most substitutions that become fixed are selectively neutral, and the rate of substitution equals the mutation rate for neutral mutations:

$$k = \mu$$

where $k$ is the substitution rate per site per generation and $\mu$ is the neutral mutation rate per site per generation. This result follows because the number of new neutral mutations per generation in a diploid population ($2N\mu$) multiplied by the probability of fixation of each ($1/2N$) gives $\mu$, independent of population size.

#### Estimating Divergence Time

If two lineages diverged $T$ years ago and each has evolved independently at rate $r$ substitutions per site per year, the expected genetic distance between them is:

$$d = 2rT$$

Rearranging gives the divergence time:

$$T = \frac{d}{2r}$$

**Example: worked calculation**

Two species show a corrected distance of $d = 0.06$ substitutions per site at neutral sites. The substitution rate, calibrated from a fossil-dated divergence, is $r = 1.0 \times 10^{-9}$ per site per year. Then:

$$T = \frac{0.06}{2 \times 1.0 \times 10^{-9}} = 3.0 \times 10^{7} \text{ years}$$

The estimated divergence time is about 30 million years. This calculation assumes a constant rate, accurate calibration, and a neutral locus, and results change when these assumptions are violated.

#### Calibration and Relaxed Clocks

The clock must be calibrated with independent dates, usually from fossils or biogeographic events (such as the formation of an island or the splitting of continents).

| Issue | Description |
| --- | --- |
| **Rate variation among lineages** | Generation time, metabolic rate, and DNA repair efficiency can differ, causing different substitution rates |
| **Rate variation among sites and genes** | Functional constraint varies, so different loci evolve at different rates |
| **Calibration uncertainty** | Fossils give minimum ages for clades, and the true divergence is older than the oldest known fossil |
| **Saturation** | At large distances, multiple hits at the same site obscure the signal |
| **Generation-time effects** | Rates per year may differ from rates per generation |

Modern **relaxed molecular clock** methods allow rates to vary across branches according to statistical distributions (for example uncorrelated lognormal or autocorrelated models), and calibrate with multiple fossil constraints in a Bayesian framework. Estimates of deep divergence times still carry large uncertainty, and results differ by method and calibration choices [Inference regarding the size of uncertainty in individual studies].

**Key Points**

- The clock is a statistical tool and not a precise stopwatch. Its power comes from agreement with independent dating methods.
- Molecular divergence dates are generally consistent with fossil ordering. In several well-studied cases, such as some mammal and bird groups, molecular estimates of origin are older than the oldest fossils, and this is expected because the first fossil of a group postdates its origin.
- Disagreements between molecular and fossil dates are actively researched and are not typically regarded as undermining common descent.

---

### Molecular Evidence for Selection and Adaptation

Molecular data not only reveal ancestry but also show the signatures of natural selection.

#### The $d_N/d_S$ Ratio

For a protein-coding gene, the ratio of the nonsynonymous substitution rate ($d_N$) to the synonymous substitution rate ($d_S$) is:

$$\omega = \frac{d_N}{d_S}$$

| Value | Interpretation |
| --- | --- |
| $\omega < 1$ | Purifying (negative) selection removes harmful changes |
| $\omega \approx 1$ | Neutral evolution |
| $\omega > 1$ | Positive (diversifying) selection favors amino acid changes |

Most protein-coding genes have $\omega$ well below 1, which indicates that selection maintains function. Genes under positive selection, such as some immune genes, reproductive proteins, and genes involved in host–pathogen arms races, show elevated $\omega$ at specific sites.

**Example**

A gene has $d_N = 0.02$ and $d_S = 0.20$ between two species. Then $\omega = 0.02 / 0.20 = 0.10$, which indicates strong purifying selection. Another gene has $d_N = 0.15$ and $d_S = 0.10$, which gives $\omega = 1.5$, which suggests positive selection (though statistical tests across sites and lineages are needed before concluding this).

#### Other Signatures

- **Convergent molecular evolution**: the same amino acid changes arising independently in distantly related lineages facing similar pressures. For example, changes in the *Prestin* gene have been reported in both echolocating bats and toothed whales [Inference regarding the extent and significance of this convergence].
- **Selective sweeps**: reduced variation around a beneficial allele that rose quickly in frequency.
- **Experimental evolution**: laboratory populations such as the long-term *Escherichia coli* experiment track mutations as they arise and spread over tens of thousands of generations, providing direct observation of molecular evolution.

---

### Molecular Evidence for the Tree of Life

#### Three Domains

Comparison of small-subunit ribosomal RNA (16S in prokaryotes and 18S in eukaryotes) by Carl Woese and colleagues in the 1970s led to the proposal that life is divided into three domains: **Bacteria**, **Archaea**, and **Eukarya**. Later genome-scale analyses refined this picture, and the relationship between archaea and eukaryotes remains an active area, with many analyses placing eukaryotes as emerging from within, or as a sister lineage to, certain archaeal groups (the Asgard archaea) [Inference regarding the exact placement].

```mermaid
flowchart TD
    A["Last universal common ancestor (LUCA)"]
    A --> B["Bacteria"]
    A --> C["Archaea"]
    C --> D["Asgard archaea lineage"]
    D --> E["Eukarya: nucleus, cytoskeleton, mitochondria through endosymbiosis"]
    B --> F["Alphaproteobacterial ancestor of mitochondria"]
    F -.->|"Endosymbiosis"| E
    B --> G["Cyanobacterial ancestor of chloroplasts"]
    G -.->|"Endosymbiosis in the lineage leading to algae and plants"| E
```

#### Endosymbiosis

Molecular data support the endosymbiotic origin of mitochondria and chloroplasts:

- Mitochondria and chloroplasts have their own circular genomes.
- Their ribosomes resemble bacterial ribosomes and are sensitive to some antibiotics that inhibit bacterial translation.
- Phylogenetic analyses place mitochondrial genes within alphaproteobacteria and chloroplast genes within cyanobacteria.
- Many organellar genes have been transferred to the nuclear genome (endosymbiotic gene transfer), which can be detected by their bacterial ancestry.

#### Horizontal Gene Transfer

In bacteria and archaea, horizontal gene transfer complicates tree construction because different genes can have different histories. Core informational genes (for example ribosomal genes) tend to follow vertical descent, while many metabolic and antibiotic resistance genes move horizontally. This does not undermine the evidence for common descent, but means that a single bifurcating tree is an incomplete representation of microbial genome history, and network-like models may be needed for some questions. Horizontal transfer is also documented in some eukaryotes, though rarely compared with prokaryotes.

---

### Molecular Evidence in Human Evolution

| Evidence | Observation |
| --- | --- |
| **Genome comparison** | Humans are most similar to chimpanzees and bonobos in genome sequence, then gorillas, then orangutans, in agreement with anatomical and fossil evidence |
| **Chromosome 2 fusion** | The human karyotype with 23 pairs of chromosomes is explained by an end-to-end fusion event, with telomere and centromere remnants |
| **Pseudogenes** | *GULO* and many olfactory genes are pseudogenes shared with other primates |
| **Shared ERVs** | Many ERV insertions are shared among humans and other apes at identical sites |
| **Ancient DNA** | DNA from Neanderthals and Denisovans shows that these groups interbred with ancestors of many modern humans. Non-African human populations commonly carry a small percentage of Neanderthal-derived sequence |
| **Mitochondrial and Y-chromosome lineages** | Patterns of variation trace to common maternal and paternal ancestors, and population structure reflects past migrations |
| **Population genetic variation** | Humans have relatively low genetic diversity compared with other great apes, consistent with a history of smaller effective population size [Inference regarding historical demography] |

#### Ancient DNA

Advances in sequencing technology allow recovery of DNA from fossils preserved in cold or dry conditions. Genomes from Neanderthals, Denisovans, and extinct species such as woolly mammoths have been sequenced. These data provide direct genetic comparison with extinct relatives and help test predictions from fossil-based phylogenies. DNA degrades over time, so recovery from deep time is limited, and the oldest sequences recovered come from samples on the order of one million years old, with record limits changing as methods improve [Unverified for the exact current limit]. Ancient proteins can survive longer, and fragments of enamel proteins have been recovered from specimens several million years old.

---

### Molecular Tests of Evolutionary Predictions

| Prediction from Common Descent | Observation |
| --- | --- |
| All life shares a common genetic code and core machinery | Universal triplet code, ribosomes, and ATP-based metabolism |
| Sequence divergence should correlate with other measures of relatedness | Cytochrome c, hemoglobin, and genome-wide comparisons track phylogeny |
| Independent genes should give congruent trees | Strong agreement among many nuclear genes and mitochondrial data for major groups |
| Shared pseudogenes should carry shared disabling mutations | *GULO* and olfactory receptor pseudogenes in primates |
| Shared ERV insertions should occur at identical sites in related species | Thousands of shared insertions among primates |
| Chromosome number differences should be explained by identifiable rearrangements | Human chromosome 2 fusion |
| Molecular dates should broadly agree with the fossil record | Molecular clocks calibrated by fossils yield consistent ordering of divergences |
| Fossil-predicted relationships should be corroborated by molecules | Whales within artiodactyls, birds within dinosaurs (consistent with protein sequences from fossil material in some studies) [Inference regarding the evidential weight of ancient protein data] |
| Organelle genomes should resemble bacterial genomes | Mitochondria with alphaproteobacteria and chloroplasts with cyanobacteria |
| Gene families should show duplication and divergence | Globin, Hox, and opsin families |

---

### Limitations and Caveats

| Issue | Explanation |
| --- | --- |
| **Saturation and long-branch attraction** | Rapidly evolving lineages can group together artifactually in tree inference |
| **Model misspecification** | Incorrect substitution models can bias trees and divergence times |
| **Paralogy** | Mistaking paralogs for orthologs produces incorrect species trees |
| **Incomplete lineage sorting** | Different genes can tell different stories, particularly for rapid radiations (for example human, chimpanzee, and gorilla relationships differ at a minority of genomic loci) |
| **Hybridization and introgression** | Gene flow between species creates reticulate patterns |
| **Horizontal gene transfer** | Genes moving between distant lineages obscure the species history |
| **Rate heterogeneity** | Violations of the clock assumption bias dates |
| **Sampling and alignment error** | Poor taxon sampling and misaligned sequences can mislead inference |
| **Contamination in ancient DNA** | Modern DNA can contaminate ancient samples and requires strict authentication |

These issues are well recognized and are addressed through improved models, genome-scale data, explicit models of coalescence and introgression, and congruence testing. They affect the details of specific relationships and dates, not the overall pattern of common descent.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Humans evolved from chimpanzees." | Humans and chimpanzees share a common ancestor that lived millions of years ago, and neither species is the ancestor of the other |
| "A ~1% genome difference means humans are almost identical to chimpanzees." | The difference includes many regulatory and structural changes, and small percentages translate into millions of nucleotide differences with large biological effects |
| "The molecular clock is a precise stopwatch." | It is a statistical model requiring calibration and with substantial uncertainty |
| "Similar DNA only shows a common designer or common function." | Shared functionless features such as pseudogenes, shared ERV insertions at identical sites, and chromosome fusion remnants are not explained by function alone, and nested hierarchical patterns are predicted by branching descent |
| "Horizontal gene transfer disproves the tree of life." | Transfer affects many microbial genes, but a large core of genes shows vertical inheritance, and eukaryotic evolution is largely tree-like |
| "Conserved genes mean no evolution has occurred." | Conservation indicates purifying selection, and conserved genes still diverge in sequence over deep time |
| "All mutations are harmful." | Most new mutations in functional regions are neutral or slightly harmful, but some are beneficial, and many in non-functional regions are neutral |
| "Different molecules should give the same distances." | Different genes evolve at different rates, but the branching order is generally congruent |
| "Ancient DNA exists for dinosaurs." | DNA does not survive tens of millions of years, so no dinosaur DNA has been recovered |

---

### Practice Problems

1. Two aligned sequences of 400 sites differ at 48 sites. Calculate the p-distance and the Jukes–Cantor corrected distance.
2. A neutral locus has a corrected distance between two species of $d = 0.09$ substitutions per site. The calibrated rate is $r = 1.5 \times 10^{-9}$ substitutions per site per year. Estimate the divergence time.
3. A gene has $d_N = 0.01$ and $d_S = 0.25$. Compute $\omega$ and interpret.
4. Species A, B, and C share an ERV insertion at the identical chromosomal position, and species D lacks it. What does this indicate about the relationships among the four species?
5. Explain why the shared *GULO* pseudogene in humans and other haplorrhine primates is better explained by common ancestry than by independent disabling mutations.
6. Why might a molecular tree and a morphological tree disagree for a group of species, and what could resolve the conflict?

**Solutions**

1. $p = 48/400 = 0.12$. $d = -0.75\ln\left(1 - \tfrac{4}{3}(0.12)\right) = -0.75\ln(0.84) \approx 0.131$.
2. $T = d/(2r) = 0.09 / (2 \times 1.5 \times 10^{-9}) = 3.0 \times 10^{7}$ years, or about 30 million years.
3. $\omega = 0.01 / 0.25 = 0.04$, which indicates strong purifying selection and a functionally constrained gene.
4. The shared insertion indicates that A, B, and C form a clade that inherited the insertion from a common ancestor in which it arose after the lineage leading to D diverged. D is an outgroup to the A, B, C clade with respect to this character.
5. Independent disabling mutations in separate lineages would be expected to occur at different positions and take different forms. Finding the same disabling mutations at the same positions across the group is most simply explained by a single mutation in a common ancestor, which was then inherited by all descendants.
6. Disagreement can arise from convergent morphological evolution, long-branch attraction, incomplete lineage sorting, hybridization, horizontal gene transfer, paralogy, or model misspecification. It can be investigated by adding more genes or whole genomes, using better substitution models, applying coalescent-based species-tree methods, examining rare genomic changes such as shared insertions, and incorporating fossil evidence.

---

### Conclusion

Molecular evidence shows that the genetic material and protein machinery of living organisms carry a measurable signature of common descent. The universal genetic code, quantitative sequence similarity that tracks relatedness, congruent phylogenies from independent genes, shared pseudogenes and endogenous retroviral insertions, conserved synteny, chromosome fusion remnants, and the bacterial origins of organelles all follow from descent with modification. Molecular clocks tie these patterns to a timeline, and selection statistics such as $d_N/d_S$ show how adaptation operates at the sequence level. Limitations such as incomplete lineage sorting, horizontal gene transfer, and rate variation are recognized and handled with improved methods, and they refine the details of the tree of life without changing the pattern of common ancestry. Combined with fossil, anatomical, developmental, and biogeographic evidence, molecular evidence forms one of the strongest pillars of Darwinian evolutionary theory.

**Related Topics**

- Phylogenetics and cladistic analysis
- Neutral theory of molecular evolution
- Molecular clocks and divergence time estimation
- Pseudogenes and genome decay
- Endogenous retroviruses and transposable elements
- Horizontal gene transfer and the web of life
- Ancient DNA and paleogenomics
- Population genetics and the Hardy–Weinberg principle
- Endosymbiotic theory and the origin of eukaryotes
- Evolutionary developmental biology and the genetic toolkit