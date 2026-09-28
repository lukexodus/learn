## Molecular Evidence


### Overview

Molecular evidence for evolution comes from comparing the chemical composition of living organisms: DNA sequences, RNA, proteins, and the biochemical machinery that reads and uses them. Because genetic information is inherited, the degree of molecular similarity between two species is expected to reflect how recently they shared a common ancestor. Molecular data are now among the most quantitative and testable lines of evidence for **common descent with modification**, complementing anatomical, fossil, developmental, and biogeographic evidence.

Darwin had no knowledge of DNA. The molecular era began in the mid-20th century, when protein sequencing and later nucleic acid sequencing showed that the branching pattern of life inferred from anatomy could be independently reconstructed from molecules.

**Key Points**

- All known life shares the same basic genetic machinery: DNA as hereditary material, a near-universal genetic code, ribosomes, and a common set of core metabolic pathways.
- Sequence similarity generally tracks evolutionary relatedness, so independent molecular trees largely agree with each other and with trees built from morphology and fossils.
- Molecular differences accumulate over time at rates that can be used as approximate "molecular clocks."
- Genomes contain historical traces of ancestry (pseudogenes, endogenous retroviruses, shared mutations) that are difficult to explain without descent from common ancestors.

### Historical Development

| Period | Development | Significance |
| --- | --- | --- |
| 1953 | Watson and Crick propose the double-helix structure of DNA | Established the physical basis of heredity |
| 1960s | Zuckerkandl and Pauling introduce the molecular clock concept and compare hemoglobins | Showed that amino acid differences scale with divergence time |
| 1960s | Genetic code deciphered | Revealed near-universality of the code |
| 1970s | Woese uses ribosomal RNA to define three domains of life | Reorganized the tree of life using molecular data |
| 1977 | Sanger sequencing developed | Enabled routine DNA sequence comparison |
| 1990s to present | Whole-genome sequencing and phylogenomics | Allows comparison of entire genomes across thousands of species |

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Homologous sequence** | A sequence similar because of shared ancestry |
| **Ortholog** | Homologous genes in different species derived from a speciation event |
| **Paralog** | Homologous genes within a genome derived from gene duplication |
| **Conserved sequence** | A sequence that has changed little over evolutionary time, usually because of functional constraint |
| **Substitution** | Replacement of one nucleotide or amino acid by another |
| **Synonymous substitution** | A nucleotide change that does not alter the encoded amino acid |
| **Nonsynonymous substitution** | A nucleotide change that alters the encoded amino acid |
| **Pseudogene** | A non-functional gene copy that retains recognizable similarity to a functional gene |
| **Molecular clock** | The use of substitution rates to estimate divergence times |
| **Phylogenetic tree** | A branching diagram representing inferred evolutionary relationships |
| **Synapomorphy** | A shared derived character that supports grouping taxa as a clade |

### Line 1: Universality of the Genetic Machinery

#### Universal Genetic Code

Nearly all organisms use the same 64-codon table to translate mRNA into protein. For example, the codon AUG codes for methionine and serves as the start codon in bacteria, archaea, and eukaryotes. Some variants exist (e.g., certain mitochondrial genomes and a few nuclear lineages assign codons differently), but these deviations are minor and are themselves best interpreted as derived modifications of the standard code.

**Interpretation:** A shared code across all domains is expected if all life descended from a common ancestor. There is no obvious chemical necessity forcing a particular codon-to-amino-acid mapping, so the near-universal code supports shared ancestry. [Inference] Some researchers argue that partial stereochemical or error-minimization pressures shaped the code's structure, but this does not change the conclusion of a single ancestral code.

#### Shared Core Molecular Components

- **DNA** as the genetic material (RNA in some viruses)
- **The ribosome**, with homologous rRNA and ribosomal proteins across all domains
- **ATP** as the energy currency
- **Core enzymes** in glycolysis, DNA replication, transcription, and translation
- **The same 20 standard amino acids** used in proteins, and predominantly L-amino acids

### Line 2: DNA Sequence Comparison

#### Principle

Two species that diverged recently have had less time to accumulate independent mutations, so their sequences are more similar. Similarity is quantified by percent identity or by evolutionary distance.

#### Example: Human Comparison to Other Primates

Commonly cited genome-wide comparisons report that humans and chimpanzees share roughly 98 to 99% sequence identity in aligned, comparable regions. The exact figure depends on how insertions, deletions, and structural variants are counted, so it should be cited with the method in mind. Identity to gorillas, orangutans, and macaques is progressively lower, matching the accepted branching order of primates.

#### Example: Cytochrome c

Cytochrome c is a protein in the mitochondrial electron transport chain, present in nearly all eukaryotes. Amino acid differences from the human sequence generally increase with evolutionary distance.

| Organism | Approximate amino acid differences from human cytochrome c |
| --- | --- |
| Chimpanzee | 0 |
| Rhesus monkey | about 1 |
| Horse | about 11 to 12 |
| Chicken | about 13 |
| Tuna | about 21 |
| Yeast | about 44 |

[Inference] These numbers are approximate and vary somewhat by source and by species chosen within each group. The general pattern (more differences with more distant relatives) is robust.

#### Basic Distance Calculation

The simplest measure is the proportion of differing sites, the **p-distance**:

$$p = \frac{d}{L}$$

where $d$ is the number of differing sites and $L$ is the number of sites compared.

Because multiple substitutions can occur at the same site (hidden changes), p-distance underestimates true divergence at larger distances. The **Jukes-Cantor correction** accounts for this under an equal-rates model:

$$d_{JC} = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

**Example**

Two aligned sequences of length 1000 differ at 100 sites.

- $p = 100/1000 = 0.10$
- $d_{JC} = -0.75 \ln(1 - 1.3333 \times 0.10) = -0.75 \ln(0.86667) \approx 0.1073$

**Output**

The corrected distance (about 0.107 substitutions per site) is slightly greater than the raw p-distance (0.10), reflecting undetected multiple hits.

```python
import math

def p_distance(seq1, seq2):
    """Proportion of differing sites between two aligned sequences."""
    assert len(seq1) == len(seq2), "Sequences must be aligned and equal length"
    diffs = sum(1 for a, b in zip(seq1, seq2) if a != b)
    return diffs / len(seq1)

def jukes_cantor(p):
    """Jukes-Cantor corrected distance; valid only for p < 0.75."""
    if p >= 0.75:
        raise ValueError("p must be < 0.75 for the Jukes-Cantor correction")
    return -0.75 * math.log(1 - (4.0 / 3.0) * p)

s1 = "ATGGCTAGCTAGGATCCTA"
s2 = "ATGGCTAGCTCGGATCGTA"
p = p_distance(s1, s2)
print(f"p-distance = {p:.4f}")
print(f"Jukes-Cantor distance = {jukes_cantor(p):.4f}")
```

The sequences above are toy examples, and real analyses use model-selection tools and much longer alignments.

### Line 3: Protein Comparison and Homology

Proteins encoded by homologous genes retain similar amino acid sequences and three-dimensional structures. Structure often changes more slowly than sequence, allowing detection of very ancient homology.

#### Example: Hemoglobin

Vertebrate hemoglobin chains show sequence differences that scale with divergence time. Humans and gorillas differ at very few positions in the beta chain, while human and shark globins differ at many more, yet all retain the globin fold. Gene duplications produced the alpha, beta, gamma, and other globin genes within vertebrates, and myoglobin diverged even earlier. This produces a nested pattern of orthologs and paralogs that can be reconstructed as a gene family tree.

#### Example: Hox Genes

Hox genes encode transcription factors that pattern the body axis. Homologous Hox clusters occur in insects, vertebrates, and many other animals, and their conserved arrangement and expression along the body axis point to a common ancestral toolkit. Vertebrates have multiple Hox clusters, consistent with genome duplication events in their ancestry.

### Line 4: Molecular Clocks

#### Concept

If substitutions accumulate at a roughly constant rate, then the genetic distance between two lineages is proportional to the time since they diverged:

$$T = \frac{d}{2r}$$

where $T$ is the divergence time, $d$ is the genetic distance between the two lineages, and $r$ is the substitution rate per site per unit time. The factor of 2 accounts for change occurring independently along both lineages.

**Example**

Suppose $d = 0.02$ substitutions per site between two species, and a calibrated rate of $r = 1 \times 10^{-9}$ substitutions per site per year.

$$T = \frac{0.02}{2 \times 10^{-9}} = 1 \times 10^{7} \text{ years}$$

**Output**

The estimated divergence time is about 10 million years.

#### Calibration and Limitations

- Clocks are calibrated with fossils or geological events of known age, so their accuracy depends on those calibrations.
- Substitution rates vary among lineages, genes, and sites (e.g., generation time, metabolic rate, and DNA repair effects can influence rates). Relaxed-clock methods allow rates to vary across branches.
- Neutral or nearly neutral sites (e.g., synonymous positions, many noncoding regions) are often preferred because functional constraint slows change at selected sites.
- [Inference] Molecular clock estimates carry substantial uncertainty and are best reported with confidence or credible intervals.

### Line 5: Molecular Phylogenetics

Molecular data are used to build phylogenetic trees. Common approaches include:

| Method | Principle |
| --- | --- |
| **Distance-based (e.g., neighbor-joining, UPGMA)** | Builds trees from pairwise distance matrices |
| **Maximum parsimony** | Chooses the tree requiring the fewest changes |
| **Maximum likelihood** | Chooses the tree that maximizes the probability of the data under a substitution model |
| **Bayesian inference** | Estimates a posterior distribution of trees given a model and prior |

**Key test of common descent:** Trees built from unrelated genes (e.g., different chromosomes) and from different types of data (molecular versus morphological) should agree closely if they reflect the same history. Broad agreement is observed, with well-understood exceptions such as horizontal gene transfer, incomplete lineage sorting, and hybridization, which can cause individual gene trees to differ from the species tree.

#### The Tree of Life and rRNA

Carl Woese used small-subunit ribosomal RNA (16S/18S) to show that life divides into three domains: Bacteria, Archaea, and Eukarya. rRNA is suitable because it is universal, functionally constrained, and has both highly conserved and variable regions.

```mermaid
flowchart TD
    LUCA[Last Universal Common Ancestor] --> B[Bacteria]
    LUCA --> AE[Archaea and Eukarya ancestor]
    AE --> A[Archaea]
    AE --> E[Eukarya]
    E --> P[Plants]
    E --> F[Fungi]
    E --> An[Animals]
```

The diagram shows one commonly used representation; the exact placement of Eukarya relative to Archaea (e.g., emerging from within Archaea in some analyses) is an active research area.

### Line 6: Genomic Fossils and Shared Errors

#### Pseudogenes

Pseudogenes are gene copies that have lost function through mutation but remain recognizable.

**Example: The GULO gene.** Most mammals synthesize vitamin C using the enzyme L-gulonolactone oxidase, encoded by *GULO*. Humans and other haplorhine primates (including apes and monkeys) carry a non-functional *GULO* pseudogene and depend on dietary vitamin C. The pseudogene in humans and other primates contains shared disabling mutations, which supports inheritance from a common ancestor in which the gene was already inactivated.

**Example: Olfactory receptor pseudogenes.** Humans carry a large number of olfactory receptor genes that are pseudogenes, with a higher fraction than in many other mammals. [Inference] This is often linked to reduced reliance on olfaction, though the precise causes remain debated.

#### Endogenous Retroviruses (ERVs)

Retroviruses insert copies of their genomes into host DNA. When this occurs in germline cells, the insertion is inherited by offspring. Identical ERV insertions at the same genomic position in different species are very unlikely to arise independently, so they indicate shared ancestry.

**Example:** Numerous ERV insertions are shared at orthologous positions between humans and chimpanzees, with fewer shared with more distant primates, matching primate phylogeny. Insertion sites are effectively random across the genome, so coincident insertion at the same site in independent lineages is improbable.

#### Shared Chromosomal Rearrangements

**Example: Human chromosome 2.** Great apes (chimpanzees, gorillas, orangutans) have 24 chromosome pairs, whereas humans have 23. Human chromosome 2 corresponds to two ape chromosomes fused end to end. Evidence includes:

- A region of inverted telomeric repeat sequences at the fusion site, where telomeres are normally found only at chromosome ends.
- A second, degenerate centromere-like sequence at a position consistent with a former second centromere.
- Sequence alignment showing that the two arms of human chromosome 2 correspond to separate chimpanzee chromosomes.

### Line 7: Molecular Signatures of Selection

Comparing gene sequences can distinguish neutral evolution from selection by comparing rates of nonsynonymous ($d_N$) and synonymous ($d_S$) substitution:

$$\omega = \frac{d_N}{d_S}$$

- $\omega < 1$: purifying (negative) selection removing deleterious changes
- $\omega \approx 1$: neutral evolution
- $\omega > 1$: positive (diversifying) selection favoring amino acid changes

Conserved genes, such as histones, show very low $\omega$. Genes involved in host-pathogen arms races or immune recognition often show elevated $\omega$ at particular sites.

**Example**

For a gene with $d_N = 0.005$ and $d_S = 0.05$:

$$\omega = \frac{0.005}{0.05} = 0.1$$

**Output**

$\omega = 0.1$ indicates strong purifying selection.

### Line 8: Neutral Theory and Genetic Variation

Motoo Kimura's neutral theory (1968) proposed that most fixed molecular differences between species are due to genetic drift of selectively neutral or nearly neutral mutations rather than positive selection. Under neutrality, the substitution rate equals the mutation rate:

$$k = \mu$$

where $k$ is the substitution rate and $\mu$ is the neutral mutation rate per generation. This provided a theoretical basis for the molecular clock. The neutral theory does not deny natural selection as the driver of adaptation; it addresses the fate of the majority of molecular changes. The relative importance of drift versus selection at the molecular level remains a topic of research.

### Line 9: Horizontal Gene Transfer and Endosymbiosis

Molecular data also reveal that evolution is not strictly tree-like.

- **Endosymbiotic origin of organelles:** Mitochondria and chloroplasts have their own circular genomes, 70S-type ribosomes, and gene sequences that group with alpha-proteobacteria (mitochondria) and cyanobacteria (chloroplasts) in phylogenetic analyses. This supports the endosymbiotic theory.
- **Horizontal gene transfer (HGT):** Genes can move between distantly related organisms, especially in prokaryotes. HGT complicates tree reconstruction but is itself explained by evolutionary mechanisms and can be detected by unusual sequence composition or phylogenetic incongruence.

### Worked Example: Building a Simple Distance Matrix

Consider aligned 10-site sequences for four taxa:

| Taxon | Sequence |
| --- | --- |
| A | AAGCTTACGA |
| B | AAGCTTACGT |
| C | AAGGTTCCGT |
| D | TAGGCTCCTT |

Pairwise differences (count of mismatches):

|  | A | B | C | D |
| --- | --- | --- | --- | --- |
| **A** | 0 | 1 | 3 | 6 |
| **B** | 1 | 0 | 2 | 5 |
| **C** | 3 | 2 | 0 | 3 |
| **D** | 6 | 5 | 3 | 0 |

Taxa A and B are closest (1 difference), so they cluster first. C joins next, and D is the most divergent. A tree built from this matrix would be: ((A,B),C),D.

```python
import numpy as np

seqs = {
    "A": "AAGCTTACGA",
    "B": "AAGCTTACGT",
    "C": "AAGGTTCCGT",
    "D": "TAGGCTCCTT",
}
names = list(seqs)
n = len(names)
dist = np.zeros((n, n), dtype=int)
for i in range(n):
    for j in range(n):
        dist[i, j] = sum(a != b for a, b in zip(seqs[names[i]], seqs[names[j]]))
print("Taxa:", names)
print(dist)
```

Real workflows use dedicated software (e.g., MAFFT or MUSCLE for alignment, IQ-TREE or RAxML for maximum likelihood, MrBayes or BEAST for Bayesian inference). Tool behavior and defaults may vary by version.

### SVG Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif">
<title>Sequence Similarity Tracks Common Ancestry (svg_diagram)</title>
<rect width="640" height="320" fill="#fbfbff" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold">Sequence Similarity Tracks Common Ancestry (svg_diagram)</text>

<line x1="60" y1="160" x2="140" y2="160" stroke="#333" stroke-width="2" />
<line x1="140" y1="90" x2="140" y2="230" stroke="#333" stroke-width="2" />
<line x1="140" y1="90" x2="260" y2="90" stroke="#333" stroke-width="2" />
<line x1="140" y1="230" x2="220" y2="230" stroke="#333" stroke-width="2" />
<line x1="220" y1="190" x2="220" y2="270" stroke="#333" stroke-width="2" />
<line x1="220" y1="190" x2="320" y2="190" stroke="#333" stroke-width="2" />
<line x1="220" y1="270" x2="260" y2="270" stroke="#333" stroke-width="2" />
<line x1="260" y1="245" x2="260" y2="295" stroke="#333" stroke-width="2" />
<line x1="260" y1="245" x2="320" y2="245" stroke="#333" stroke-width="2" />
<line x1="260" y1="295" x2="320" y2="295" stroke="#333" stroke-width="2" />

<text x="270" y="94" font-size="13">Taxon D (most divergent)</text>
<text x="330" y="194" font-size="13">Taxon C</text>
<text x="330" y="249" font-size="13">Taxon B</text>
<text x="330" y="299" font-size="13">Taxon A</text>
<text x="62" y="150" font-size="12">Common ancestor</text>
<text x="440" y="200" font-size="12">Fewer differences =</text>
<text x="440" y="218" font-size="12">more recent common ancestor</text>
</svg>

### Predictions and Tests of Common Descent

Molecular biology provides multiple testable predictions:

1. **Nested hierarchy:** Molecular similarity should form a nested pattern of groups within groups. This is observed across genes and genomes.
2. **Congruence:** Trees from independent loci should broadly agree. Broad agreement is observed, and discordance can usually be explained by known processes (incomplete lineage sorting, HGT, hybridization).
3. **Consistency with fossils and geology:** Molecular divergence dates should generally fall in a sensible order relative to the fossil record. Estimates often align, with some discrepancies that stimulate refinement.
4. **Predicted shared "mistakes":** Shared pseudogenes, ERVs, and rearrangements should track phylogeny. They do.
5. **Predicted molecular intermediates:** Comparative genomics can identify conserved regulatory elements and gene families that predate lineages, consistent with inherited toolkits.

### Common Misconceptions

- **Misconception:** "A 98 to 99% DNA similarity means humans descended from chimpanzees."

  **Clarification:** Humans and chimpanzees share a common ancestor that was neither species. Similarity reflects a recent shared ancestor, not descent of one modern species from another.
- **Misconception:** "Molecular similarity could merely reflect a common designer reusing components."

  **Clarification:** Design-based reuse does not predict shared non-functional features such as pseudogene mutations, ERV insertion positions, or the nested hierarchical pattern quantitatively matching independent morphological and fossil trees. Common descent predicts all of these without additional assumptions.
- **Misconception:** "Molecular clocks are unreliable because rates vary."

  **Clarification:** Rate variation is well known and is modeled explicitly (relaxed clocks). Results carry uncertainty but remain useful and are cross-checked against fossils.
- **Misconception:** "Genes with different trees disprove common descent."

  **Clarification:** Gene tree discordance is expected under processes such as incomplete lineage sorting and horizontal transfer, all of which operate within an evolutionary framework.

### Limitations and Caveats

- Alignment errors, model misspecification, and long-branch attraction can distort inferred trees.
- Saturation of substitutions at fast-evolving sites reduces phylogenetic signal at deep divergences.
- Reported percent-identity figures depend on the methods used to handle insertions, deletions, and repetitive regions.
- Molecular clock estimates depend on calibrations and model assumptions and should be interpreted with error ranges.
- Behavior and outputs of computational tools may vary by software version, parameter settings, and dataset.

### Study Summary Table

| Line of Evidence | Observation | Evolutionary Interpretation |
| --- | --- | --- |
| Universal genetic code | Same codon table across life | Single ancestral code |
| DNA and protein similarity | Differences scale with divergence | Descent with modification |
| Molecular clocks | Approximately clock-like accumulation of changes | Time-calibrated divergence |
| rRNA phylogeny | Three domains of life | Deep common ancestry |
| Pseudogenes (e.g., GULO) | Shared inactivating mutations | Inherited from common ancestor |
| Endogenous retroviruses | Shared insertions at identical loci | Inherited germline insertions |
| Chromosome 2 fusion | Fusion markers at the junction | Derived rearrangement in human lineage |
| $d_N/d_S$ analysis | Signatures of purifying and positive selection | Natural selection acting on genes |
| Organelle genomes | Bacterial-like genomes in mitochondria and chloroplasts | Endosymbiotic origin |

**Conclusion**

Molecular evidence provides independent, quantitative, and repeatedly tested support for descent with modification. The universality of the genetic code, the nested pattern of sequence similarity, the agreement among independent gene trees, the presence of shared pseudogenes, endogenous retroviruses, and chromosomal rearrangements, and the approximate clock-like accumulation of substitutions all fit the expectation of common ancestry. Ongoing genomic research continues to refine the details of specific relationships, divergence times, and the roles of drift, selection, and horizontal transfer, while reinforcing the overall framework.

**Related Topics**

- Phylogenetic Tree Construction and Interpretation
- Molecular Clocks and Divergence Time Estimation
- Neutral Theory of Molecular Evolution
- Gene Duplication and Gene Families
- Horizontal Gene Transfer
- Endosymbiotic Theory
- Comparative Genomics and Synteny
- Evo-Devo and Conserved Developmental Genes
- Fossil Evidence and Transitional Forms
- Homology and Analogy in Comparative Anatomy