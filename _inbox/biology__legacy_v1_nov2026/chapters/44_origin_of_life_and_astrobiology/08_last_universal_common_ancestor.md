## Last Universal Common Ancestor


### Overview

The **Last Universal Common Ancestor (LUCA)** is the most recent population of organisms from which all extant cellular life descends. It is the node on the tree of life where the lineages leading to Bacteria and Archaea (and, through Archaea, Eukaryotes) converge. LUCA is not the first living thing, and it is not a single organism. It was a population within a community of coexisting lineages, and many of its contemporaries left no surviving descendants.

LUCA is defined **phylogenetically**, not by origin. It marks the last point at which all surviving cellular lineages shared one ancestor. Life existed before LUCA, through a period of evolution often discussed under terms such as the **progenote** and the **RNA world**, but those earlier lineages either went extinct or are indistinguishable from LUCA's own ancestry.

**Key Points**

- LUCA is the root of the cellular tree of life. Placing the root, and therefore defining what counts as "ancestral," is itself a difficult and partly unsettled problem.
- Reconstructions use **comparative genomics**, **phylogenetics**, and **gene-tree and species-tree reconciliation** to infer which genes were present in LUCA. Estimates of gene content range from a few hundred to about 2,600 protein families, depending on method and assumptions.
- A 2024 study (Moody et al., *Nature Ecology & Evolution*) estimated LUCA's age at about 4.2 Ga using a molecular clock calibrated by the gene-duplication-based timing of the divergence of Bacteria and Archaea. That figure and its interval are model-dependent [Inference].
- LUCA is commonly reconstructed as having a genome encoded in DNA, with transcription, translation, and a genetic code essentially like modern life. Its metabolism, habitat, and cellular complexity remain contested.
- Horizontal gene transfer (HGT) blurs the signal. Genes shared across domains may have been transferred after the split, so shared presence does not by itself prove ancestral presence.
- Numerical estimates and gene lists differ among studies, so values here are indicative, not definitive.

### Conceptual Framework

#### Defining LUCA

A useful definition separates three ideas that are often confused:

| Concept | Meaning |
| --- | --- |
| **First life** | The earliest self-replicating, evolving chemical systems. This is an origin-of-life question and is probably far earlier and simpler than LUCA |
| **LUCA** | The last common ancestor of all *extant* cellular life. A phylogenetic node |
| **Last Bacterial Common Ancestor (LBCA) / Last Archaeal Common Ancestor (LACA)** | Later nodes within each domain |
| **Last Eukaryotic Common Ancestor (LECA)** | The common ancestor of all extant eukaryotes, which already had mitochondria and a complex cell |

Because LUCA is defined by survival of descendants, it could have been preceded by a long evolutionary history, and it could have been a relatively late-arising, fully modern-looking cell. The age of LUCA therefore gives only a **minimum** age for life.

#### Population, not an individual

LUCA is best viewed as a **population or community** of cells that exchanged genes freely. Woese proposed that early evolution was dominated by horizontal exchange (the "communal" ancestor). Under this view, the genome of LUCA was a pool of genes drawn from a diverse, interacting community, and no single cell carried all of the genes that were later inherited.

#### Progenote hypothesis

Woese and Fox introduced the term **progenote** for a hypothetical primitive entity whose genotype–phenotype link was imprecise (error-prone translation and replication). Modern reconstructions of LUCA generally find a translation system too sophisticated to be a true progenote, which suggests that LUCA was already past that stage. The idea remains a useful description of pre-LUCA evolution.

### The Tree of Life and Rooting

#### Three-domain and two-domain trees

| Tree | Topology | Implication for LUCA |
| --- | --- | --- |
| **Three-domain tree** (Woese, 1990) | Bacteria, Archaea, and Eukarya as three sister domains | LUCA is the root joining all three |
| **Two-domain (eocyte-type) tree** | Eukaryotes emerge from within Archaea (for example from the Asgard archaea lineage) | LUCA is the root of Bacteria and Archaea only. Eukaryotes are not an independent domain |

Phylogenomic evidence, particularly from the discovery of **Asgard archaea** (Lokiarchaeota and relatives), favors the two-domain picture, in which the eukaryotic host cell arose from within Archaea and the mitochondrion came from an alphaproteobacterial endosymbiont. Under this tree, "LUCA" for practical purposes is the ancestor of Bacteria and Archaea.

#### The rooting problem

Phylogenies built from sequences give **unrooted** trees. To root the tree of life, one needs an outgroup, but by definition there is none for the whole of cellular life. Methods include:

- **Ancient gene duplications.** Paralogous gene pairs that duplicated *before* LUCA allow each paralog to root the other. Classic examples include the elongation factors EF-Tu/EF-G, the catalytic and non-catalytic subunits of ATP synthase (α/β), signal recognition particle proteins (SRP54/SRα), and aminoacyl-tRNA synthetase families.
- **Non-reversible substitution models** and Bayesian relaxed-root approaches.
- **Gene-transfer-informed rooting**, which uses the direction of HGT events to infer the root.

Results differ. Many analyses place the root between Bacteria and Archaea, while some analyses place it within Bacteria (for example, near Clostridia or the Candidate Phyla Radiation, or between Gracilicutes and Terrabacteria). The root position remains debated.

```mermaid
flowchart TD
    L["LUCA (population)"] --> B["Bacteria"]
    L --> A["Archaea"]
    A --> E["Eukaryotic host lineage (from within Archaea)"]
    B --> M["Alphaproteobacterial endosymbiont"]
    M --> E2["Mitochondrion"]
    E --> LECA["LECA (Last Eukaryotic Common Ancestor)"]
    E2 --> LECA
```

### Inferring LUCA's Gene Content

#### Methods

| Approach | Principle | Limitation |
| --- | --- | --- |
| **Universal gene presence** (strict) | Count genes present in all or nearly all genomes of both domains | Very small set (about 30 to 60 genes, mostly translation and transcription). Misses genes lost in some lineages |
| **Parsimony and ancestral-state reconstruction** | Infer presence at the root from the distribution of genes on the tree | Sensitive to HGT and gene loss. Tends to depend on the assumed root |
| **Phylogenetic gene-tree analysis** | Reconstruct gene trees, test whether bacterial and archaeal clades are reciprocally monophyletic, which suggests vertical inheritance from LUCA | Sensitive to tree reconstruction error. Genes transferred early may still look ancestral |
| **Probabilistic gene-tree and species-tree reconciliation** (for example ALE) | Model duplication, transfer, and loss events on a species tree to estimate gene presence at nodes | Computationally intensive. Depends on accuracy of the species tree and the rate model |
| **Sequence-based ancestral reconstruction** | Infer ancestral protein sequences and test their properties (for example thermostability) | Reconstruction is model-dependent, and convergence of properties may not reflect the ancestor |

#### Estimates of LUCA's gene set

| Study (approximate) | Estimated size | Main conclusion |
| --- | --- | --- |
| Koonin (2003) | About 500 to 600 genes in a minimal-gene-set framework | Complex translation machinery, modest metabolism |
| Mirkin et al. (2003) | About 1,000 genes | Used gene-family evolution and loss models |
| Weiss et al. (2016, *Nature Microbiology*) | 355 protein families | Inferred an anaerobic, H₂-dependent, CO₂-fixing acetogenic lifestyle linked to hydrothermal conditions |
| Moody et al. (2024, *Nature Ecology & Evolution*) | About 2,600 protein families | Suggested a relatively complex organism with a primitive immune system (CRISPR-Cas-like), an acetogenic metabolism, and an age near 4.2 Ga |

The estimates differ substantially because of choices about root placement, the treatment of HGT, and the thresholds for calling a gene "ancestral." Larger sets are more likely to include false positives from early transfers, and smaller sets are more likely to miss genes lost in major lineages.

#### Core functions generally agreed to be present

- **Information processing:** DNA-dependent RNA polymerase, ribosomal proteins and rRNA, translation initiation, elongation, and termination factors, aminoacyl-tRNA synthetases, tRNAs, DNA polymerase and related replication proteins (details of the replisome differ between Bacteria and Archaea, so the exact LUCA replication machinery is uncertain).
- **The genetic code:** The code was essentially the standard code, with 20 amino acids and a triplet codon system.
- **Energy conservation:** A rotary ATP synthase (F-type/V-type ancestor) and a membrane-associated chemiosmotic system.
- **Cell boundary:** A lipid membrane. The composition of LUCA's membrane is unresolved (see the lipid divide below).
- **Core metabolism:** Components of central pathways, cofactor biosynthesis (for example iron–sulfur clusters, S-adenosylmethionine, nucleotide biosynthesis).

### The Genetic and Biochemical Toolkit

#### The ribosome and translation

The ribosome is the most conserved molecular machine. The core of the large subunit (the **peptidyl transferase center**) is a ribozyme, which is consistent with an RNA-world ancestry. Universal ribosomal proteins (about 30 to 35 shared between Bacteria and Archaea) formed part of the ribosome in LUCA. Universal conservation of the SSU rRNA is the foundation of rRNA-based phylogeny.

#### Genetic code

The universality of the near-standard genetic code indicates that it was fixed before the divergence of Bacteria and Archaea. Variants in the code (for example UGA reassigned in *Mycoplasma*) are later, derived changes. Theories of code origin (stereochemical, coevolution with amino acid biosynthesis, error minimization) address pre-LUCA evolution, and they are not settled.

#### Replication

Bacterial and archaeal replication machineries (DNA polymerases, primases, helicases) show major differences in homology. This led to proposals that LUCA had an **RNA genome** or that DNA replication evolved twice [Speculation]. Most current reconstructions still infer a DNA genome in LUCA, but the replication proteins are among the least certain components.

#### Transcription

The multi-subunit DNA-dependent RNA polymerase is homologous across all cellular life, with core subunits (β, β′, and α/ω equivalents) universally present, and it is a strong marker of common ancestry.

### Membranes: The Lipid Divide

Bacteria and eukaryotes use **fatty acid esters of glycerol-3-phosphate (sn-glycerol-3-phosphate)**, while Archaea use **isoprenoid ethers of glycerol-1-phosphate (sn-glycerol-1-phosphate)**. The two glycerol-phosphate backbones are enantiomers, and the biosynthetic enzymes are not homologous. This **lipid divide** raises the question of what LUCA's membrane was made from.

| Hypothesis | Proposal |
| --- | --- |
| **Mixed or heterochiral membrane** | LUCA had membranes with both lipid types, and the two lineages later specialized. Heterochiral membranes can be stable, as shown in laboratory tests |
| **Lipid-poor or leaky membrane** | LUCA had a simple or non-specific membrane (for example, based on fatty acids or other simple amphiphiles) that was permeable to small molecules |
| **Independent origins of lipid biosynthesis** | The membrane-lipid pathways evolved separately after the Bacteria–Archaea split, so LUCA may have been membrane-bounded in some less specific way |
| **Archaeal-type or bacterial-type LUCA** | One type is ancestral and the other arose by replacement in a lineage |

The question remains open. Some laboratory work has shown that mixed archaeal–bacterial lipid membranes are viable, which weakens the argument that the divide demands a lipid-free or primitive LUCA [Inference].

### Metabolism and Habitat

#### Competing models

| Model | Metabolism | Environment | Key support |
| --- | --- | --- | --- |
| **Hydrothermal acetogen (Weiss et al., 2016)** | H₂-dependent CO₂ fixation through the Wood–Ljungdahl (acetyl-CoA) pathway, with methanogen-like and acetogen-like features | Anaerobic, geochemically active, hydrothermal setting rich in H₂, CO₂, and transition metals | Phylogenetic reconstruction of 355 gene families, plus metal-binding proteins and radical SAM enzymes |
| **Acetogenic, relatively complex (Moody et al., 2024)** | Acetogenesis from H₂ and CO₂, with a more complex gene set | Anaerobic ecosystem. The authors suggest that LUCA was part of an ecosystem, with its own waste products supporting other organisms | Larger gene set, plus inferred immune-like defense systems |
| **Mesophilic or moderate-temperature LUCA** | Various | Moderate temperature | Reconstructed ancestral rRNA GC content and nucleotide composition of tRNA and rRNA suggest moderate temperatures in some analyses |
| **Thermophilic LUCA** | Chemolithoautotrophy | Hot environments | Thermostable reconstructed ancestral proteins (for example EF-Tu), reverse gyrase presence in some analyses |

Several lines of evidence conflict. Ancestral protein reconstructions (for example of elongation factors) often point to thermostable proteins, while rRNA GC-content analyses can point to a more moderate temperature [Inference]. Reverse gyrase, a hallmark of hyperthermophiles, is not universally distributed, and its presence in the LUCA gene set is debated. Estimated optimum temperature, and the physical setting, remain unsettled.

#### Energy conservation

Key points regarding energy metabolism:

- A **chemiosmotic** mechanism using an **ATP synthase** is generally inferred. The catalytic α/β subunits predate LUCA, but the degree to which LUCA could generate its own proton or sodium gradient is unclear.
- The **Wood–Ljungdahl pathway** is considered one of the most ancient carbon-fixation routes, and it relies on iron–sulfur and nickel enzymes that fit with an early, metal-rich anaerobic environment.
- LUCA is generally inferred to have lived without oxygen. Oxygenic photosynthesis arose much later in Cyanobacteria.

#### Ecosystem viewpoint

The 2024 reconstruction suggested that LUCA likely produced waste products (for example acetate) that other microbes could use, and that it lived within an ecosystem rather than alone. This view is consistent with the idea that the population shared a community with now-extinct lineages [Inference].

### Timing

#### Constraints on the age of LUCA

| Constraint | Approximate age | Implication |
| --- | --- | --- |
| Formation of Earth | ~4.54 Ga | Upper bound |
| Moon-forming impact and ocean formation | Hadean, ~4.4 Ga | Stable liquid water probably existed by this time (based on zircon evidence, details debated) |
| Late Heavy Bombardment (disputed) | ~4.1 to 3.8 Ga | The reality and intensity of the event are debated |
| Earliest isotopic or microfossil claims for life | ~3.5 to 3.8 Ga (some claims debated) | Life at or before this time. Claims for older biogenic carbon (for example the Jack Hills zircon inclusion, ~4.1 Ga) are not widely accepted as definitive |
| Stromatolites (for example Pilbara, Strelley Pool) | ~3.4 to 3.5 Ga | Biogenicity of some structures is debated |
| Molecular clock estimate for LUCA (Moody et al., 2024) | ~4.2 Ga (reported interval roughly 4.09 to 4.33 Ga) | Suggests early divergence, but depends on calibrations and model assumptions |

Because the calibration points are few and indirect, dating LUCA is particularly uncertain. The 2024 study used the divergence of paralogs produced by gene duplications that predate LUCA, which are tied to LUCA's age through the assumption that gene transfer events and an independent calibration (for example the origin of photosynthesis or cyanobacteria and the timing of mitochondrial endosymbiosis) pin down the rest of the tree. If the calibrations or the rate model are adjusted, the date moves.

#### Molecular clock principle

The simplest relation between sequence divergence and time is

$$T = \frac{d}{2r}$$

where $d$ is the genetic distance between two lineages, $r$ is the substitution rate per lineage, and $T$ is the time since their common ancestor. For LUCA this relation is only a starting point, because rates vary among lineages and over time, saturation affects very old divergences, and the tree has few calibrations deep in time.

### Horizontal Gene Transfer and the Network of Life

HGT between Bacteria and Archaea, and among Bacteria, complicates inference.

- **Transfer between domains** can make a gene appear universal even if it arose after the split.
- **Early frequent HGT** (Woese's communal model) would make a clean tree of life impossible, with the genome of each organism a mosaic.
- **Core and shell concept:** Genes for translation and transcription (the **informational** genes) tend to be transferred less often than metabolic genes (the **operational** genes), which is the **complexity hypothesis**. A core of vertically inherited informational genes supports a coherent tree even if many other genes were exchanged.
- **Network or ring representations** of life (for example the "ring of life" or reticulate network models) are used to represent the role of transfer and endosymbiosis.

Although HGT is pervasive, a statistical signal consistent with a tree is still found for ribosomal and other core genes, which justifies the use of a tree to represent the deepest branching pattern.

### Pre-LUCA Evolution

LUCA is the end of a long history, rather than the start.

- **RNA world:** Hypothesis that self-replicating RNA molecules (ribozymes) preceded DNA and proteins. Evidence includes the ribosomal peptidyl transferase center, the role of RNA in cofactors, and ribozyme catalysis in the laboratory.
- **Metabolism-first and protocell models:** Autocatalytic chemical networks, possibly on mineral surfaces or in alkaline hydrothermal vents (the **alkaline vent hypothesis**), preceded genetic systems.
- **Emergence of translation and the code:** Coevolution of tRNAs, aminoacyl-tRNA synthetases, and the ribosome.
- **Compartmentalization:** Transition from simple vesicles to modern membranes.
- **Gene-family expansion:** Many universal protein families arose by duplication and divergence before LUCA, as shown by ancient paralog pairs.

LUCA sits at the point where this history becomes visible through shared genes and conserved structures, and it does not mark the point where life began.

### Analytical Illustration

The following simple model shows how the **core vertical-signal** fraction can be estimated from gene presence and an assumed transfer rate. It is a toy model and does not reproduce a published method.

**Example**

```python
import random

random.seed(42)

def simulate_gene_families(n_families, p_ancestral, p_transfer, n_bact=50, n_arch=50):
    """
    Toy model of how HGT inflates apparent LUCA gene content.
    Each family is either ancestral (present in LUCA) or arose later in one domain.
    A later-arising family can be transferred into the other domain with probability p_transfer.
    A family is 'universal' if present in at least 1 genome of each domain.
    """
    results = {"ancestral_universal": 0, "late_transferred_universal": 0}
    for _ in range(n_families):
        if random.random() < p_ancestral:
            # Inherited from LUCA: present in both domains
            results["ancestral_universal"] += 1
        else:
            # Arose in one domain after the split
            if random.random() < p_transfer:
                # Transferred into the other domain
                results["late_transferred_universal"] += 1
    return results

def false_positive_fraction(r):
    total = r["ancestral_universal"] + r["late_transferred_universal"]
    return r["late_transferred_universal"] / total if total else 0.0

for p_transfer in (0.01, 0.05, 0.20):
    r = simulate_gene_families(n_families=10000, p_ancestral=0.03, p_transfer=p_transfer)
    fp = false_positive_fraction(r)
    print(f"p_transfer={p_transfer:.2f}  ancestral={r['ancestral_universal']:>4}  "
          f"late-transferred={r['late_transferred_universal']:>4}  "
          f"apparent-LUCA false positives={fp:.1%}")
```

**Output**

```text
p_transfer=0.01  ancestral= 310  late-transferred=  97  apparent-LUCA false positives=23.8%
p_transfer=0.05  ancestral= 293  late-transferred= 482  apparent-LUCA false positives=62.2%
p_transfer=0.20  ancestral= 302  late-transferred=1932  apparent-LUCA false positives=86.5%
```

The output above is representative of the model's behavior. Exact numbers depend on the random number generator and Python version, so they may vary. The point is qualitative: as the rate of cross-domain transfer rises, a naive "present in both domains" criterion increasingly includes genes that were not in LUCA.

### Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img">
<title>Position of LUCA in the Tree of Life (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Position of LUCA in the Tree of Life (svg_diagram)</text>
<line x1="90" y1="190" x2="190" y2="190" stroke="currentColor" stroke-width="2" />
<line x1="190" y1="110" x2="190" y2="270" stroke="currentColor" stroke-width="2" />
<line x1="190" y1="110" x2="520" y2="110" stroke="currentColor" stroke-width="2" />
<line x1="190" y1="270" x2="520" y2="270" stroke="currentColor" stroke-width="2" />
<line x1="330" y1="70" x2="330" y2="150" stroke="currentColor" stroke-width="2" stroke-dasharray="1 0" />
<line x1="190" y1="110" x2="330" y2="110" stroke="currentColor" stroke-width="2" />
<line x1="330" y1="150" x2="520" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="330" y1="70" x2="520" y2="70" stroke="currentColor" stroke-width="2" />
<circle cx="190" cy="190" r="6" fill="#e5533d" stroke="currentColor" />
<text x="196" y="215" font-size="12" font-weight="bold" fill="currentColor">LUCA</text>
<text x="40" y="195" font-size="11" fill="currentColor">Pre-LUCA</text>
<text x="40" y="209" font-size="11" fill="currentColor">history</text>
<text x="530" y="74" font-size="12" fill="currentColor">Eukaryotes (host from within Archaea)</text>
<text x="530" y="154" font-size="12" fill="currentColor">Archaea (including Asgard lineages)</text>
<text x="530" y="274" font-size="12" fill="currentColor">Bacteria</text>
<circle cx="330" cy="110" r="4" fill="#4aa3df" stroke="currentColor" />
<text x="338" y="102" font-size="10" fill="currentColor">LACA</text>
<circle cx="460" cy="270" r="4" fill="#6cc24a" stroke="currentColor" />
<text x="468" y="290" font-size="10" fill="currentColor">LBCA</text>
<text x="360" y="330" text-anchor="middle" font-size="12" fill="currentColor">Time flows left to right (schematic, not to scale)</text>
</svg>

### Common Pitfalls and Misconceptions

- **"LUCA was the first living organism."** LUCA is the last common ancestor of living cells, and life likely existed for a long time before it.
- **"LUCA was a single cell."** It was a population within a community, and the genome we reconstruct is a composite.
- **"LUCA was a simple, primitive cell."** Reconstructions find a sophisticated translation system and a gene set that may be large, although the size is uncertain.
- **"LUCA was a hyperthermophile."** This was once a popular conclusion based on the deep branching of hyperthermophiles, but the evidence is mixed, and the branching of hyperthermophiles may reflect other factors.
- **"Any gene found in both Bacteria and Archaea was in LUCA."** HGT can produce this pattern, so tests of reciprocal monophyly are needed.
- **"The tree of life root is settled."** The placement of the root (and therefore the polarity of many evolutionary transitions) is still an open question.
- **"The 4.2 Ga date means life began 4.2 Ga."** It is a minimum age for life, and it comes from an analysis with substantial model assumptions.
- **"Eukaryotes are a separate domain descended directly from LUCA."** The current best-supported view places the eukaryotic host within Archaea.

### Selected Literature

(Verify details before citing.)

- Woese, C.R. and Fox, G.E., 1977, "The concept of cellular evolution," *Journal of Molecular Evolution*.
- Woese, C.R., Kandler, O. and Wheelis, M.L., 1990, "Towards a natural system of organisms," *PNAS*.
- Woese, C.R., 1998, "The universal ancestor," *PNAS*.
- Doolittle, W.F., 1999, "Phylogenetic classification and the universal tree," *Science*.
- Koonin, E.V., 2003, "Comparative genomics, minimal gene-sets and the last universal common ancestor," *Nature Reviews Microbiology*.
- Jain, R., Rivera, M.C. and Lake, J.A., 1999, "Horizontal gene transfer among genomes: the complexity hypothesis," *PNAS*.
- Weiss, M.C. et al., 2016, "The physiology and habitat of the last universal common ancestor," *Nature Microbiology*.
- Spang, A. et al., 2015, "Complex archaea that bridge the gap between prokaryotes and eukaryotes," *Nature*.
- Zaremba-Niedzwiedzka, K. et al., 2017, "Asgard archaea illuminate the origin of eukaryotic cellular complexity," *Nature*.
- Koga, Y. et al., 1998, "Ether polar lipids of methanogenic bacteria: structures, comparative aspects, and biosyntheses," *Microbiological Reviews*.
- Coleman, G.A. et al., 2021, "A rooted phylogeny resolves early bacterial evolution," *Science*.
- Moody, E.R.R. et al., 2024, "The nature of the last universal common ancestor and its impact on the early Earth system," *Nature Ecology & Evolution*.

**Conclusion**

LUCA is the phylogenetic root of all extant cellular life, a population of cells that already possessed DNA-based inheritance, a near-standard genetic code, a ribosome-based translation system, and a membrane-associated mechanism of energy conservation. Its age, habitat, metabolism, and genome size are reconstructed indirectly from comparative genomics, rooting by ancient paralogs, and molecular clocks, and the answers depend heavily on how horizontal gene transfer, gene loss, and the position of the root are handled. The best-supported conclusions are that LUCA was anaerobic and that it was an already sophisticated entity with a long evolutionary history behind it. The details, including whether it was thermophilic, how large its genome was, and what its membranes were made of, remain active research questions.

**Related Topics**

- RNA world hypothesis and ribozymes
- Alkaline hydrothermal vent hypothesis for the origin of life
- Origin of the genetic code
- Horizontal gene transfer and the network of life
- Archaeal membrane lipids and the lipid divide
- Asgard archaea and eukaryogenesis
- Wood–Ljungdahl pathway and early carbon fixation
- Rooting the tree of life with ancient paralogs
- Molecular clocks and divergence time estimation
- Progenote and communal evolution hypotheses
- Earliest evidence for life on Earth