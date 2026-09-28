## Phage Genetics


### Overview

Phage genetics is the study of bacteriophage genome organization, replication strategies, gene regulation, and the classical genetic tools that phages provided for foundational molecular biology. Bacteriophages (phages) are viruses that infect bacteria, and their comparatively small, tractable genomes made them historically central to establishing core principles of molecular genetics, including the nature of the gene, mechanisms of recombination, and the logic of gene regulation.

### Phage Genome Organization

**Key Points**

- Phage genomes can be composed of double-stranded DNA (dsDNA), single-stranded DNA (ssDNA), double-stranded RNA (dsRNA), or single-stranded RNA (ssRNA), though dsDNA phages are the most extensively studied and most relevant to bacterial genetics
- Genome architecture is typically highly compact, with overlapping genes, operons, and minimal intergenic space to maximize coding capacity within a limited capsid volume
- Genes are frequently organized by function and temporal expression class (early, middle, late) rather than strictly by physical order alone, though physical clustering by function is also common
- Genomes may be linear or circular; linear genomes are often packaged with terminal redundancy (repeated sequences at both ends) or cohesive (cos) ends that allow circularization upon injection

### Lytic versus Lysogenic Life Cycles

#### Lytic (Virulent) Cycle

**Key Points**

- Results in the production of new phage progeny and lysis (destruction) of the host cell
- Occurs with virulent phages (e.g., T4, T7) that have no lysogenic option, and also occurs when a temperate phage's lytic program is chosen over lysogeny
- Proceeds through defined temporal stages of gene expression

**Mechanism**

1. **Adsorption**: phage tail fibers or analogous structures bind specific receptors on the bacterial cell surface (e.g., outer membrane proteins, lipopolysaccharide, or pili).
2. **DNA injection**: the phage genome is injected into the host cytoplasm, often through a specialized tail apparatus, while the capsid remains outside.
3. **Early gene expression**: host RNA polymerase (or a phage-encoded polymerase in some systems, such as T7) transcribes early genes, which typically shut off host transcription/translation and redirect cellular machinery toward phage replication.
4. **Genome replication**: phage-encoded or host-assisted replication machinery amplifies the phage genome, often via unique strategies such as rolling-circle replication or concatemer formation.
5. **Middle/late gene expression**: middle genes typically encode replication and recombination proteins; late genes encode structural (capsid, tail) proteins and lysis proteins.
6. **Assembly**: capsid proteins self-assemble into procapsids, DNA is packaged (often via a headful or *cos*-site mechanism), and tails attach to completed heads.
7. **Lysis**: phage-encoded holin and endolysin proteins permeabilize and degrade the cell envelope, releasing mature virions.

#### Lysogenic Cycle

**Key Points**

- Restricted to temperate phages (e.g., lambda)
- The phage genome integrates into the host chromosome (or is maintained as a stable plasmid-like episome in some systems) as a **prophage**, replicating passively along with the host genome
- The lysogenic state is maintained by a phage-encoded repressor protein (e.g., CI repressor in lambda) that blocks transcription of lytic genes
- Lysogeny can be disrupted by **induction**, typically triggered by host DNA damage and activation of the SOS response, leading to repressor cleavage (often RecA-facilitated autocleavage) and derepression of the lytic program

**Mechanism**

1. Phage injects its DNA into the host cell.
2. A genetic decision point determines lytic versus lysogenic pathway commitment, often governed by a molecular switch involving competing regulatory proteins (e.g., CI versus Cro in lambda).
3. If lysogeny is established, phage-encoded integrase mediates site-specific recombination between the phage attachment site (*attP*) and the bacterial attachment site (*attB*), integrating the phage genome into the host chromosome.
4. The CI repressor is expressed and maintains repression of lytic genes, including repression of its own antagonist, Cro.
5. Upon an inducing signal (e.g., UV damage activating RecA), the repressor is cleaved, deregulating lytic gene expression.
6. The prophage excises (ideally precisely, via the same integrase plus an excisionase) and enters the lytic cycle, ultimately producing progeny phage and lysing the cell.

### Diagram: Lambda Phage Genetic Switch (Lytic/Lysogenic Decision)

```mermaid
flowchart TD
    A[Phage lambda injects DNA into host] --> B{Lytic/lysogenic decision}
    B -->|CI repressor dominates| C[Lysogeny established]
    B -->|Cro protein dominates| D[Lytic cycle proceeds]
    C --> E[Integrase mediates attP-attB recombination]
    E --> F[Prophage integrated, CI represses lytic genes]
    F --> G{SOS response induced by DNA damage?}
    G -->|Yes| H[RecA-facilitated CI autocleavage]
    H --> I[Derepression of lytic genes, prophage excision]
    I --> D
    G -->|No| F
    D --> J[Early, middle, late gene expression]
    J --> K[Virion assembly and cell lysis]
```

### Classical Phage Genetics Tools and Discoveries

**Key Points**

- **Plaque assays**: phages are quantified and isolated by their ability to form clear zones of lysis (plaques) on a bacterial lawn; plaque morphology (size, turbidity, edge clarity) serves as a phenotypic marker analogous to bacterial colony morphology
- **Rapid lysis (r) mutants**: classical T4 mutants (e.g., rII mutants) produce larger, sharper-edged plaques and were central to Seymour Benzer's fine-structure mapping of the gene, which established that a gene consists of a linear array of mutable sites (functional complementation units, or "cistrons") rather than being an indivisible unit
- **Complementation testing (cis-trans test)**: co-infecting a host cell with two different mutant phages allows determination of whether the mutations lie in the same or different functional genes, based on whether wild-type function is restored
- **Conditional lethal mutants**: temperature-sensitive and amber (nonsense) mutants allowed the study of genes essential for phage replication or lysis, since these mutants can be propagated under permissive conditions (e.g., low temperature or a suppressor host strain) and studied under restrictive conditions
- **Suppressor strains**: bacterial strains carrying suppressor tRNAs (e.g., amber suppressors) can read through nonsense codons, enabling propagation of otherwise lethal phage mutants and providing a genetic tool for probing gene function

### Phage Gene Regulation Strategies

**Key Points**

- Temporal control of transcription is a hallmark of phage genetics, achieved through several recurring mechanistic strategies
- **Sigma factor substitution**: some phages encode alternative sigma factors that redirect host RNA polymerase to phage-specific promoters (e.g., SPO1 phage of *Bacillus subtilis*)
- **Phage-encoded RNA polymerases**: some phages (e.g., T7) encode their own single-subunit RNA polymerase with high specificity for phage promoters, enabling selective, robust transcription of phage genes independent of host transcription machinery; the T7 RNA polymerase system has been widely adapted as a biotechnological tool for high-level recombinant protein expression
- **Antitermination**: phage-encoded antiterminator proteins (e.g., lambda N and Q proteins) allow RNA polymerase to read through intrinsic or Rho-dependent terminators, enabling controlled progression from one temporal gene class to the next
- **Negative and positive autoregulation**: repressor proteins (e.g., lambda CI) often regulate their own expression, providing feedback stability to maintain the lysogenic state

### Phage DNA Replication Strategies

**Key Points**

- **Theta replication**: bidirectional replication from a single origin on a circular genome, similar to bacterial chromosome replication
- **Rolling-circle replication**: generates long, linear concatemers of tandemly repeated genome copies from a circular template, which are subsequently cleaved during packaging (common in phages using *cos*-site or headful packaging mechanisms)
- **Protein-primed replication**: some phages (e.g., phi29) use a terminal protein covalently attached to the 5' end of the genome to prime replication, avoiding the need for RNA primers at the genome termini [Inference: this strategy is a well-documented but less universal mechanism compared to theta and rolling-circle replication among characterized bacterial dsDNA phages]

### Practical Example

**Example: Using Phage T4 rII Mutants for Fine-Structure Mapping (Conceptual Outline)**

1. Isolate independent rII mutants of phage T4, identified by their characteristic plaque morphology on a permissive host strain.
2. Co-infect an *E. coli* strain restrictive for rII mutants (e.g., strain K, where wild-type rII function is required) with pairs of different rII mutants.
3. Assess whether progeny phage form plaques on the restrictive host: if wild-type function is restored (a "complementation" result), the two mutations likely lie in different cistrons (genes); if not, they likely lie within the same cistron.
4. Separately, cross pairs of mutants on a permissive host and score for recombinant (wild-type) progeny by plating on the restrictive host, using recombination frequency as a measure of physical distance between mutation sites within a gene.
5. Aggregate pairwise recombination frequencies to construct a fine-structure linear map of mutable sites within the rII region.

### Significance to Molecular Biology

- Phage genetics established the operational definition of the gene as a linear sequence of mutable, recombinable sites, replacing earlier, less precise concepts of the gene as an indivisible unit.
- The lambda repressor/operator system became a paradigmatic model for understanding gene regulation, cooperative DNA binding, and genetic switches, influencing the conceptual framework later applied broadly across molecular biology.
- Techniques and components derived from phage genetics (e.g., T7 RNA polymerase, lambda Red recombination system, phage-derived cloning vectors such as lambda and M13) remain foundational tools in modern recombinant DNA technology.

**Related Topics**

- Bacteriophage lytic and lysogenic cycle regulation (lambda repressor/Cro switch)
- Generalized and specialized transduction
- T7 RNA polymerase-based expression systems
- Lambda Red recombineering
- Plaque assay technique and phage titering
- Fine-structure genetic mapping and the cistron concept
- Phage therapy and bacteriophage applications in biotechnology