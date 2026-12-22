## Horizontal Gene Transfer


### Prerequisites

Each term below is defined briefly before the main content builds on it.

| Prerequisite | One-to-two-sentence refresher |
| --- | --- |
| **DNA structure and replication** | DNA is a double helix of two antiparallel strands, copied by DNA polymerases. Foreign DNA that enters a cell must either replicate on its own or be integrated into the host chromosome to be inherited. |
| **Vertical inheritance** | Transmission of genetic material from parent to offspring (or from a mother cell to daughter cells during division). Horizontal gene transfer is defined in contrast to this. |
| **Prokaryotic cell biology** | Bacteria and archaea are single-celled organisms without a membrane-bound nucleus. They typically have one circular chromosome and may carry additional small circular DNA molecules called plasmids. |
| **Plasmids** | Extrachromosomal, usually circular DNA molecules that replicate independently of the chromosome. They often carry accessory genes such as antibiotic resistance. |
| **Homologous recombination** | Exchange of DNA between sequences of similar or identical nucleotide sequence, catalyzed in bacteria by RecA. It lets incoming DNA replace the corresponding region of the host chromosome. |
| **Restriction-modification systems** | Bacterial defense systems in which restriction enzymes cut foreign DNA at specific sequences, while the host's own DNA is protected by methylation. |
| **Bacteriophages** | Viruses that infect bacteria. Lytic phages replicate and lyse the host, whereas temperate phages can integrate into the host chromosome as prophages. |
| **Transposable elements** | Mobile DNA sequences that move within genomes. Insertion sequences and transposons often move genes between plasmids and chromosomes. |
| **Mutation and natural selection** | Mutation generates variation and selection changes the frequency of variants by fitness effect. Transferred genes persist only if they are selected for or are neutral enough to be retained. |

We need these first because HGT is a mechanism that moves DNA between cells that are not parent and offspring, and whether the DNA is kept depends on replication, recombination, host defenses, and selection.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| **Horizontal (lateral) gene transfer (HGT/LGT)** | The transfer of genetic material between organisms by means other than vertical descent from parent to offspring. |
| **Donor and recipient** | The cell that supplies DNA and the cell that receives it. |
| **Transformation** | Uptake of free DNA from the environment by a cell, followed by integration or maintenance. |
| **Transduction** | Transfer of DNA from one bacterium to another by a bacteriophage. |
| **Conjugation** | Transfer of DNA from donor to recipient through direct cell-to-cell contact, usually via a specialized pilus and secretion system. |
| **Competence** | The physiological state in which a bacterial cell can take up exogenous DNA. |
| **Mobile genetic element (MGE)** | A DNA segment that can move within a genome or between cells, such as plasmids, transposons, integrons, phages, and integrative conjugative elements. |
| **Pan-genome** | The full set of genes found across all strains of a species, divided into the core genome (present in all strains) and the accessory genome (present in some). |
| **Genomic island** | A large chromosomal region acquired by HGT, often with atypical base composition and flanked by integration sites or repeats. |
| **Xenolog** | A gene whose homology to another gene arises from horizontal transfer. |
| **Transfer of function** | The gene arrives in a new host and is expressed in a way that changes the host's phenotype. |

**Key Points**

- HGT is the **major engine of bacterial and archaeal genome evolution**. It lets a lineage acquire a complete, working trait in one step.
- HGT creates **non-tree-like** relationships among genomes, so the history of life in microbes is better represented as a network than as a strict tree. How much of the tree signal remains in microbial lineages is debated.
- HGT is distinct from **recombination within a population**, which also shares DNA but among members of the same species.

---

### Historical Background

| Year | Milestone |
| --- | --- |
| 1928 | Frederick Griffith observes that heat-killed virulent pneumococci can convert living non-virulent bacteria into virulent ones, a phenomenon later called transformation. |
| 1944 | Avery, MacLeod, and McCarty identify DNA as the transforming principle. |
| 1946 | Lederberg and Tatum demonstrate bacterial conjugation in *E. coli*. |
| 1952 | Zinder and Lederberg discover transduction in *Salmonella*. |
| 1950s–1960s | The F plasmid is characterized, and Hfr strains are used for chromosome mapping by interrupted mating. |
| 1959–1960s | Japanese researchers report multidrug-resistant *Shigella* and show that resistance is transferable between bacteria by plasmids (R factors). |
| 1970s–1980s | Transposons are shown to carry resistance genes between plasmids and chromosomes. |
| 1990s | Whole-genome sequencing reveals atypical-composition islands in bacterial genomes (pathogenicity islands). |
| 1999 | Doolittle and others begin to question the tree of life as the sole model for microbial evolution, citing HGT. |
| 2000s onward | Metagenomics, integrons, integrative conjugative elements, gene transfer agents, and CRISPR-Cas immunity against MGEs are characterized. |

---

### Overview of the Major Mechanisms

```mermaid
flowchart TD
    A["Horizontal gene transfer"] --> B["Transformation: uptake of free DNA"]
    A --> C["Transduction: phage-mediated transfer"]
    A --> D["Conjugation: cell-to-cell contact"]
    A --> E["Other mechanisms"]
    C --> F["Generalized transduction"]
    C --> G["Specialized transduction"]
    C --> H["Lateral transduction"]
    D --> I["Conjugative plasmids"]
    D --> J["Integrative conjugative elements (ICEs)"]
    D --> K["Hfr chromosomal transfer"]
    E --> L["Gene transfer agents (GTAs)"]
    E --> M["Membrane vesicles"]
    E --> N["Nanotubes"]
    E --> O["Endosymbiotic gene transfer"]
    E --> P["Eukaryote-associated transfers (Agrobacterium, viruses)"]
```

| Mechanism | DNA source | Requires cell contact? | Vector or machinery | Typical DNA size transferred |
| --- | --- | --- | --- | --- |
| **Transformation** | Free (released from dead or secreting cells) | No | Competence machinery (type IV pili–like, ComEC) | Fragments, often up to tens of kb |
| **Generalized transduction** | Random host DNA packaged by mistake | No (phage injects) | Phage particle | Up to phage head capacity (about 40 to 100 kb, phage-dependent) |
| **Specialized transduction** | Host DNA adjacent to prophage | No | Temperate phage | Small, adjacent genes |
| **Conjugation** | Plasmid or ICE (sometimes chromosome) | Yes | Type IV secretion system, relaxase | From a few kb to hundreds of kb |

---

### Transformation

#### Principle

Some bacteria take up naked DNA from the surroundings. This is either **natural** (regulated competence) or **artificial** (laboratory treatment).

#### Natural competence

- Over 80 bacterial species have been shown to be naturally transformable, spanning many phyla. Examples include *Streptococcus pneumoniae*, *Bacillus subtilis*, *Haemophilus influenzae*, *Neisseria gonorrhoeae*, *Vibrio cholerae*, *Helicobacter pylori*, and *Acinetobacter baylyi*.
- Competence is often **transient** and induced by conditions such as high cell density (quorum sensing, e.g., competence-stimulating peptide in *S. pneumoniae*), nutrient limitation, DNA damage, or chitin (in *V. cholerae*).

#### Mechanism (generalized)

1. **Binding:** Double-stranded DNA binds to the cell surface, often via type IV pili or related pilus structures (e.g., ComP in *Neisseria*, ComGC in *Bacillus* and *Streptococcus*).
2. **Transport across the outer membrane** (in Gram-negative bacteria), through a pore such as the secretin.
3. **Degradation of one strand:** In most systems, a nuclease (EndA in *S. pneumoniae*) degrades one strand, while the other is transported across the cytoplasmic membrane through the ComEC channel.
4. **Protection and processing:** Single-stranded DNA is bound by proteins such as DprA and SSB, which protect it and load RecA.
5. **Integration:** RecA mediates homologous recombination of the single strand into the chromosome. Alternatively, an incoming plasmid is re-circularized.

```plaintext
Transformation (text only)

 Free DNA ──► binds cell surface ──► crosses outer membrane (Gram-negative)
                                              │
                          one strand degraded, one strand enters cytoplasm
                                              │
                           protected by DprA / SSB, loaded with RecA
                                              │
        ┌─────────────────────────────────────┴───────────────┐
        ▼                                                     ▼
 Homologous recombination                         Plasmid re-circularizes
 into chromosome (needs sequence similarity)      and replicates
 → allele replacement or gene gain                (no homology needed)
```

#### Sequence specificity

- Some species preferentially take up their own DNA, using **uptake signal sequences (USS)** in *Neisseria* (DNA uptake sequence, DUS) and *Haemophilus* (USS). These short, repeated motifs are overrepresented in the genome of the species, which biases uptake toward same-species DNA.
- Other species (e.g., *Acinetobacter*, *Bacillus subtilis*, *S. pneumoniae*) take up DNA with little sequence preference.

#### Integration requires similarity

- Chromosomal integration through RecA depends on homology. Sequences that are **non-homologous** can be integrated only if they are flanked by homologous regions or if they enter as part of a replicating plasmid.
- This is one reason why transformation tends to exchange DNA among relatives more often than among distant species, although occasional cross-species transfer is documented.

#### Artificial transformation

- In the laboratory, **chemical competence** (e.g., CaCl₂ treatment with heat shock in *E. coli*) and **electroporation** make cells permeable to plasmid DNA. These techniques are central tools in molecular cloning, and they are not the same as natural competence.

#### Biological significance

- **Hypotheses for why bacteria take up DNA** include: (1) acquisition of new genes, (2) DNA repair by providing homologous templates, (3) use of DNA as food (nucleotides and phosphorus, carbon, nitrogen), and (4) generation of variation. These are not mutually exclusive, and the relative importance of each is debated.
- Transformation is documented as a route for the spread of antibiotic resistance in *Streptococcus pneumoniae* (mosaic penicillin-binding proteins) and *Neisseria gonorrhoeae*.
- Capsule switching in *S. pneumoniae* by transformation can allow escape from vaccine-induced immunity (serotype replacement).

**Example: Griffith's experiment (simplified)**

| Injected into mice | Outcome |
| --- | --- |
| Live R (non-virulent, rough) strain | Mouse lives |
| Live S (virulent, smooth capsule) strain | Mouse dies |
| Heat-killed S strain | Mouse lives |
| Live R + heat-killed S | **Mouse dies**; live S bacteria recovered |

**Interpretation:** Something from the dead S cells (later shown to be DNA) transformed R cells into S cells, giving them the capsule gene.

---

### Transduction

#### Principle

Bacteriophages sometimes package host DNA instead of, or together with, phage DNA, and inject it into the next cell they infect.

#### Generalized transduction

- Occurs mainly with **phages that degrade the host chromosome and package DNA by a "headful" mechanism** (e.g., P1 in *E. coli*, P22 in *Salmonella*).
- During assembly, the packaging machinery occasionally encapsidates a piece of host DNA of the right size rather than phage DNA. Almost any host gene can be packaged, in a roughly random manner (with some bias).
- The resulting particle is a **transducing particle**. It can adsorb to a new host and inject the donor DNA, but it carries no phage genes and so does **not** initiate infection.
- In the recipient, the donor DNA can be integrated by homologous recombination (a **complete transductant**) or remain as an unintegrated fragment that is transmitted to only one daughter cell at each division (an **abortive transductant**).

**Frequency:** Typically on the order of $10^{-8}$ to $10^{-5}$ transductants per phage particle for a given marker (values vary widely with the phage and host).

```plaintext
Generalized transduction (text only)

 Donor cell infected by lytic phage
        │ phage degrades host chromosome into fragments
        ▼
 Phage assembly: occasional particle packages a host fragment
        │ cell lyses, releasing phage + transducing particles
        ▼
 Transducing particle infects recipient
        │ injects donor DNA (no phage genes)
        ▼
 Recombination into recipient chromosome → transductant
```

#### Specialized transduction

- Occurs with **temperate phages** such as lambda (λ), which integrate at a specific site (*attB*) in the *E. coli* chromosome.
- When the prophage is induced, rare **imprecise excision** takes along adjacent bacterial genes (e.g., *gal* or *bio* for λ) and leaves behind part of the phage genome.
- The resulting particle, called a λdgal or λpbio (defective, carrying *gal* or *bio*), can transfer only the genes next to the integration site.
- Frequency is low for any given event, but a lysate made from induced lysogens can be enriched for such particles (a **high-frequency transducing lysate**).

#### Lateral transduction

- Recent studies on *Staphylococcus aureus* prophages show that, in some phages, replication begins *in situ* in the integrated prophage before excision, and packaging proceeds along the adjacent chromosome. This can transfer very large stretches of host DNA (hundreds of kb) at high frequency. This mechanism is called **lateral transduction**. It was described in recent years, and its prevalence among other phage–host systems is under active investigation.

#### Phage-inducible chromosomal islands (PICIs)

- Mobile elements such as the *Staphylococcus aureus* pathogenicity islands (SaPIs) are **satellites** that exploit helper phages. After induction, SaPIs are packaged into capsids (often of reduced size) and spread, carrying virulence genes such as toxic shock syndrome toxin gene (*tst*).

#### Host range

- Phage host range typically limits transduction to **related strains or species**, though some phages infect broad ranges. Metagenomic work indicates that phages can carry host-derived genes (auxiliary metabolic genes) such as photosynthesis genes in cyanophages.

#### Phage conversion (lysogenic conversion)

- Not transduction in the strict sense, but a related phenomenon: a prophage carries **accessory genes** that change the host phenotype. Examples include:

| Toxin or trait | Phage | Host |
| --- | --- | --- |
| Cholera toxin (*ctxAB*) | CTXφ (a filamentous phage) | *Vibrio cholerae* |
| Diphtheria toxin | β-phage | *Corynebacterium diphtheriae* |
| Shiga toxin (*stx*) | Lambdoid phages | Shiga toxin-producing *E. coli* (e.g., O157:H7) |
| Botulinum neurotoxin (some types) | C1 and D phages | *Clostridium botulinum* |
| Panton–Valentine leukocidin | φSa2 phages | *Staphylococcus aureus* |

---

### Conjugation

#### Principle

DNA is transferred from donor to recipient through **direct contact**, mediated by genes on conjugative plasmids or ICEs.

#### The F plasmid and the *E. coli* model

The **F (fertility) plasmid** (about 100 kb) carries the *tra* genes needed for conjugation.

| Cell state | Description |
| --- | --- |
| **F⁻** | Recipient, without F plasmid |
| **F⁺** | Donor, carrying F as an autonomous plasmid |
| **Hfr** (high-frequency recombination) | F is integrated into the chromosome |
| **F′ (F-prime)** | F plasmid that has excised imprecisely and carries a piece of chromosome |

#### Mechanism of plasmid transfer

1. **Mating pair formation:** The donor produces an F pilus (encoded by *tra* genes) that contacts a recipient and retracts, drawing the cells together.
2. **Relaxosome assembly:** A relaxase (TraI) binds the plasmid's **origin of transfer (*oriT*)** and nicks one strand, remaining covalently attached to the 5' end.
3. **Transfer:** The nicked strand is unwound (by a helicase) and transferred, 5' end first, through a **type IV secretion system (T4SS)** channel into the recipient.
4. **Complementary strand synthesis:** In the donor, the remaining strand is replicated (rolling-circle replication). In the recipient, the incoming single strand is converted to double-stranded DNA and recircularized.
5. **Outcome:** Both cells now carry the plasmid (F⁻ becomes F⁺).

```mermaid
flowchart TD
    A["Donor (F+) and recipient (F-) make contact via pilus"] --> B["Mating pair stabilization and T4SS channel formation"]
    B --> C["Relaxase nicks oriT on the plasmid"]
    C --> D["Single strand transferred 5-prime end first through the T4SS"]
    D --> E["Donor synthesizes replacement strand"]
    D --> F["Recipient synthesizes complementary strand and recircularizes"]
    E --> G["Both cells are F+"]
    F --> G
```

#### Hfr conjugation and chromosome mapping

- In an Hfr cell, F is integrated into the chromosome, and transfer starts at *oriT* within the integrated F and proceeds into the adjacent chromosome. The chromosome is transferred as a linear single strand, in an order determined by the integration site and orientation.
- Transfer of the entire chromosome (about 100 min in *E. coli* under standard conditions) rarely completes, because the mating pair usually breaks apart. The **F factor's remaining portion is at the end**, so recipients seldom become F⁺ or Hfr.
- **Interrupted mating** (disrupting mating pairs at timed intervals, then selecting for markers) provides a **time-of-entry map** of gene order, with distance measured in minutes.

**Worked Example: Interrupted mating**

An Hfr strain is mated with an F⁻ recipient. Samples are taken at intervals and agitated to separate pairs, and recombinants are tested for donor markers.

| Marker | First appears at (min) |
| --- | --- |
| *thr⁺* | 8 |
| *lac⁺* | 18 |
| *gal⁺* | 25 |
| *trp⁺* | 35 |

**Interpretation:** Gene order from the origin of transfer is *thr → lac → gal → trp*. Distances between genes: *thr*–*lac* is 10 min, *lac*–*gal* is 7 min, and *gal*–*trp* is 10 min. The earliest genes are the closest to the integrated F's origin of transfer.

#### Integrative conjugative elements (ICEs)

- ICEs, also called conjugative transposons, are integrated in the chromosome, excise to form a circular intermediate, transfer by conjugation, and integrate in the recipient. They carry genes for integration/excision (integrase and excisionase), conjugation (relaxase and T4SS), and regulation, often plus **cargo genes** such as antibiotic resistance or virulence factors.
- Examples: Tn916 (tetracycline resistance, Gram-positive bacteria), SXT/R391 family (multidrug resistance in *Vibrio cholerae*), ICE*Bs1* of *Bacillus subtilis*.
- ICEs are widespread and may be one of the most abundant classes of conjugative elements.

#### Mobilizable and non-conjugative plasmids

| Plasmid class | Features |
| --- | --- |
| **Conjugative** | Carry all genes for transfer (relaxase, T4SS, *oriT*) |
| **Mobilizable** | Carry *oriT* and a relaxase, but depend on the T4SS from a coresident conjugative element |
| **Non-mobilizable** | Lack *oriT* or the genes for transfer, so they rarely transfer by conjugation (though they may be moved by transformation, transduction, or by cointegration with a conjugative plasmid) |

#### Host range and cross-kingdom conjugation

- **Broad-host-range plasmids** (e.g., those of incompatibility groups IncP and IncW) can transfer and replicate across diverse bacterial genera.
- **Bacteria-to-yeast conjugation** has been demonstrated in the laboratory, with *E. coli* transferring plasmids to *Saccharomyces cerevisiae* via a conjugation-like process.
- *Agrobacterium tumefaciens* uses a T4SS (VirB/VirD4) and the Ti plasmid to transfer **T-DNA** into plant cells, where it integrates in the plant nuclear genome. This is a natural case of inter-kingdom DNA transfer and is the basis for a common plant transformation technique.

---

### Other Mechanisms of Gene Transfer

| Mechanism | Description | Notes |
| --- | --- | --- |
| **Gene transfer agents (GTAs)** | Phage-like particles encoded by a host genome (e.g., RcGTA in *Rhodobacter capsulatus*) that package random fragments of the host genome (about 4 to 14 kb) and release them by lysing a small fraction of cells | The particles are too small to carry the GTA genes themselves, so GTAs are not infectious. Their role in nature is debated, and a proposed function is gene exchange within populations |
| **Membrane vesicles** | Vesicles budded from the cell envelope can contain DNA, and have been shown to transfer genes in laboratory experiments | Importance in natural environments is not established |
| **Nanotubes** | Thin membrane tubes connecting cells have been reported to allow exchange of cytoplasmic material, including plasmids | Reported in laboratory cultures, and their general significance is under investigation |
| **Cell fusion and archaeal mating** | Some archaea (e.g., *Haloferax volcanii*) exchange DNA through cell fusion and **Sulfolobus** by pilus-mediated mating | Archaeal DNA exchange mechanisms differ from bacterial ones |
| **Endosymbiotic gene transfer (EGT)** | Transfer of genes from organelle genomes (mitochondria, chloroplasts) to the nucleus | Many nuclear genes of eukaryotes derive from the bacterial ancestors of organelles |
| **Transfer in eukaryotes** | Documented cases of HGT into eukaryotes from bacteria, fungi, viruses, and endosymbionts | Discussed below |

---

### Mobile Genetic Elements That Drive and Carry Transferred Genes

#### Plasmids

- Plasmids are **vehicles** for accessory genes, and they range from about 1 kb to over 1 Mb (megaplasmids).
- Replication is controlled by plasmid-encoded systems that maintain a characteristic **copy number** (low for large conjugative plasmids, high for small multicopy plasmids).
- **Incompatibility:** Two plasmids with the same replication control cannot stably coexist in the same cell line, so plasmids are classified into incompatibility (Inc) groups.
- Plasmids often carry **addiction systems** (toxin–antitoxin) that kill daughter cells that lose the plasmid, which helps plasmid stability.

#### Transposons and insertion sequences

- Insertion sequences and composite transposons (e.g., Tn5, Tn10) move resistance and other genes between plasmids and chromosomes within a cell, which then lets conjugation or other mechanisms carry them to new hosts.
- Tn3-family transposons use replicative transposition and carry *bla* (β-lactamase) genes.

#### Integrons

- An **integron** is a genetic platform that captures and expresses gene cassettes. It has three core components: a gene encoding an **integrase (IntI)**, a recombination site (*attI*), and a promoter (P_c) that drives expression of captured cassettes.
- **Gene cassettes** are small, mobile elements usually containing a single gene (often without its own promoter) and an *attC* recombination site. IntI inserts cassettes at *attI*, which positions them near the promoter. Cassettes closer to the promoter are expressed more strongly.
- Class 1 integrons are associated with transposons and plasmids and are highly prevalent in clinical Gram-negative bacteria. They typically carry multiple resistance cassettes.
- **Superintegrons** (chromosomal, as in *Vibrio* species) can hold hundreds of cassettes.

```plaintext
Integron structure (text only)

   intI (integrase) ── P_c ── attI ── [cassette 1][cassette 2][cassette 3] ──►
                                       (each: gene + attC)

 New cassettes are integrated at attI, the site closest to the promoter.
 Cassette order therefore affects expression, and cassettes can be shuffled by IntI.
```

#### Genomic islands and pathogenicity islands

- Genomic islands are chromosomal regions of (usually) tens of kb, acquired by HGT. Typical features:
  - **GC content or codon usage** that differs from the rest of the genome
  - Insertion near **tRNA genes** (common integration sites)
  - Flanking **direct repeats**
  - Presence of integrase, transposase, or phage-related genes
  - Cargo genes for virulence, metabolism, symbiosis, antibiotic resistance, or heavy-metal resistance
- **Pathogenicity islands (PAIs)** carry virulence genes. Examples include the locus of enterocyte effacement (LEE) in enteropathogenic and enterohemorrhagic *E. coli* and *Salmonella* pathogenicity islands (SPI-1 and SPI-2) encoding type III secretion systems.

---

### Barriers to Horizontal Gene Transfer

HGT is not unlimited. Barriers act at several stages.

| Barrier | Description |
| --- | --- |
| **Physical and ecological** | Donor and recipient must co-occur in the same habitat, and DNA must survive in the environment (free DNA is degraded by nucleases, and persists longer when adsorbed to particles) |
| **Entry** | Cells must be competent, have the right receptors for phages, or have compatible conjugation machinery |
| **Restriction-modification (R-M) systems** | Cleave incoming DNA that lacks the host's methylation pattern |
| **CRISPR-Cas systems** | Adaptive prokaryotic immune systems that store short sequences (spacers) from past invaders and use them to guide Cas nucleases to cleave matching phage or plasmid DNA |
| **Other defense systems** | Abortive infection, toxin–antitoxin systems, BREX, DISARM, Argonaute-based, and other systems. Many are found in "defense islands," and they are an active area of discovery |
| **Sequence divergence** | Homologous recombination efficiency falls steeply with increasing sequence divergence, and mismatch repair (MutS/MutL) can prevent integration of divergent DNA |
| **Replication compatibility** | A plasmid must be able to replicate in the new host, and a gene must be maintained over generations |
| **Expression compatibility** | Differences in promoters, codon usage, regulatory signals, and tRNA pool can reduce expression of the foreign gene |
| **Functional integration** | A new gene must work with the host's existing networks. Genes encoding peripheral functions (operational genes) transfer more readily than those encoding highly interconnected cores of information-processing machinery, as proposed by the **complexity hypothesis** |
| **Fitness cost** | Foreign DNA may impose costs through resource use, toxic products, or disruption, leading to loss unless selection favors it |

**Key Points**

- The **complexity hypothesis** states that genes with many protein interaction partners (such as ribosomal proteins and components of replication machinery) are less likely to be transferred successfully than metabolic enzymes or transporters. This is supported by comparative genomic data, though there are exceptions.
- Defense systems and MGEs are in an ongoing evolutionary conflict, and many defense systems are themselves transferred horizontally.

---

### Fate of Transferred Genes

```mermaid
flowchart TD
    A["Foreign DNA enters recipient"] --> B{"Stably maintained?"}
    B -->|"No"| C["Degraded or lost"]
    B -->|"Yes (plasmid replication or integration)"| D{"Expressed and useful?"}
    D -->|"Costly, no benefit"| E["Selected against and lost"]
    D -->|"Neutral"| F["Persists by drift or is lost by chance"]
    D -->|"Beneficial"| G["Positive selection increases frequency"]
    G --> H["Fixation in lineage, or maintenance in accessory genome"]
    H --> I["Amelioration: codon usage and GC content drift toward host pattern"]
```

- **Amelioration:** Over evolutionary time, a transferred gene's base composition and codon usage shift toward the host's typical pattern, because the same mutational biases act on it. Amelioration makes older transfers harder to detect by composition-based methods.
- **Selection for gain:** Genes giving access to a new niche (antibiotic resistance in the presence of antibiotics, a new carbon source, or a virulence factor) can spread quickly through populations.
- **Selection for loss:** Costly genes are lost when selection weakens, though **compensatory evolution** can reduce plasmid cost, allowing plasmids to persist even without selection. This has been demonstrated experimentally for several plasmid–host pairs.
- **Selfish gene view:** Some MGEs persist mainly because they transfer themselves efficiently and carry mechanisms (like addiction systems), without necessarily benefiting the host, a perspective that is well supported for some elements but that can be contested for others.

---

### Rates and Extent of Horizontal Gene Transfer

#### Estimating the extent

- **Genome-scale comparisons** show large variation among strains of one species. For *E. coli*, the pan-genome is much larger than any single genome, with a core genome of roughly 2,000 genes and a pan-genome of tens of thousands of genes (numbers depend on the data set and methods used, and vary among analyses).
- The **fraction of a bacterial genome attributable to HGT** differs among lineages. Estimates for some well-sampled genomes suggest that notable proportions of genes have been acquired horizontally (some analyses report 10 to 20% or more of genes in certain *E. coli* strains having been recently acquired, but estimates depend strongly on the detection method).
- Evidence for ancient HGT among the major domains of life exists (for instance, the origin of bacterial-like genes in archaea), but the extent is debated.

#### Rates

- **Conjugation frequency** in the laboratory is usually reported as **transconjugants per donor (or per recipient)**, which can range widely, from $10^{-8}$ to nearly 1 depending on the plasmid, host, and conditions (liquid versus surface mating).
- Natural transformation frequencies for a given marker are often in the range of $10^{-6}$ to $10^{-2}$ per recipient in laboratory conditions for highly competent species (values vary widely).

**Worked Example: Conjugation frequency**

A mating experiment mixes $2.0 \times 10^{8}$ donor cells with $1.0 \times 10^{8}$ recipient cells for 1 hour. Plating on selective medium that permits growth only of recipients that received the plasmid gives $5.0 \times 10^{4}$ transconjugant colonies.

$$\text{Frequency per donor} = \frac{5.0 \times 10^{4}}{2.0 \times 10^{8}} = 2.5 \times 10^{-4}$$



$$\text{Frequency per recipient} = \frac{5.0 \times 10^{4}}{1.0 \times 10^{8}} = 5.0 \times 10^{-4}$$

The frequency is reported per donor or per recipient depending on convention, and the denominator must always be stated.

#### Relative importance of HGT versus mutation

- For many accessory traits such as antibiotic resistance, a single HGT event can deliver a functioning trait, whereas the same trait might need many mutations or be unreachable by point mutation alone.
- Therefore, the timescale of adaptation by HGT can be much shorter than that by mutation, a general principle supported by the rapid emergence of resistance after introduction of new antibiotics, though some resistance (such as fluoroquinolone resistance) arises mainly by chromosomal mutation.

---

### Detecting Horizontal Gene Transfer

#### Methods

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| **Compositional (parametric)** | Detect regions with atypical GC content, codon usage, or oligonucleotide frequencies | Needs only one genome. Fast | Misses ancient or ameliorated transfers, and misses transfers from donors with similar composition. False positives from highly expressed genes |
| **Phylogenetic incongruence** | Compare a gene tree with the species tree and find topologies that conflict | Can detect old transfers, and can identify the likely donor | Needs a reliable species tree and good sampling. Conflicts can arise from gene loss, hidden paralogy, or tree reconstruction error |
| **Best-hit (BLAST-based) approaches** | Flag genes whose best matches are in distant taxa | Simple to apply | Sensitive to database bias and uneven sampling. Not a proof of transfer |
| **Presence/absence patterns (gene content)** | Patchy distribution of a gene across close relatives suggests transfer | Useful for pan-genome analyses | Gene loss can produce the same pattern |
| **Genomic context** | Look for islands, flanking repeats, tRNA insertion sites, mobility genes | Supports compositional signals | Not definitive |
| **Metagenomic and Hi-C approaches** | Link plasmids and MGEs to host cells by proximity ligation | Can assign plasmids to hosts in communities | Technical complexity |

*Software names and versions change frequently, so check current documentation before use.*

**Key Points**

- No single method detects all HGT. Combining compositional and phylogenetic evidence strengthens the case.
- Claims of HGT between distantly related lineages (especially into animals) require **careful exclusion of contamination**, and several early claims were later retracted or revised. Evidence is stronger when the transferred gene shows intron structure, is integrated in assembled chromosomes with flanking host genes, and is supported by long-read data and independent assemblies.

**Worked Example: Compositional screen**

A bacterial genome has an average GC content of 51%. A 38-kb region contains 34 genes with average GC of 38%, is inserted adjacent to a tRNA-Ser gene, is flanked by 18-bp direct repeats, and includes an integrase gene.

**Interpretation:**

1. The GC content deviates by 13 percentage points, which is atypical.
2. Insertion near a tRNA gene, flanking direct repeats, and an integrase gene are hallmarks of an integrative element.
3. Together, these features are consistent with a **genomic island acquired by HGT**, probably from a low-GC donor.
4. Confirmation would come from phylogenetic analysis of the island's genes, the distribution of the island among related strains, and any evidence of mobility.

---

### Antibiotic Resistance and Medicine

HGT is central to the spread of antibiotic resistance.

| Resistance determinant | Typical vehicle | Notes |
| --- | --- | --- |
| **β-lactamases (e.g., TEM, CTX-M, KPC, NDM-1)** | Plasmids, transposons | Extended-spectrum β-lactamases and carbapenemases have spread globally among Enterobacterales |
| ***mecA* (methicillin resistance)** | Staphylococcal cassette chromosome *mec* (SCC*mec*) | A mobile genomic island in *Staphylococcus aureus* that encodes an alternative penicillin-binding protein (PBP2a) |
| ***vanA* (vancomycin resistance)** | Transposon Tn1546 on plasmids in enterococci | Vancomycin-resistant enterococci. Vancomycin-resistant *S. aureus* has arisen when the element transferred in rare cases |
| ***mcr-1* (colistin resistance)** | Plasmids | Reported in 2015, with rapid global detection afterward |
| **Tetracycline resistance (*tet*)** | ICEs, plasmids, transposons | Widely distributed |
| **Integron-borne resistance cassettes** | Class 1 integrons | Often accumulate multiple resistance genes |

- **Multidrug-resistant plasmids** can carry several resistance genes simultaneously, so a single transfer event can confer resistance to multiple drugs.
- **Co-selection:** Using one antibiotic can maintain a plasmid that also carries resistance to other drugs, or to heavy metals and biocides, because the genes are physically linked.
- **Environmental reservoirs:** Wastewater, soil, livestock, and the human gut microbiome are reservoirs of resistance genes, and HGT can move them to pathogens. The gut is thought to be a hot spot of exchange, though its overall quantitative contribution to clinical resistance is difficult to measure.
- Subinhibitory antibiotic concentrations and some stressors have been reported to increase HGT rates in some systems (e.g., induction of the SOS response promotes prophage induction and ICE transfer), though effect sizes vary.

**Virulence:** Toxin genes, adhesins, secretion systems, and iron-acquisition systems are often carried on phages, plasmids, and islands. The emergence of the O104:H4 *E. coli* outbreak strain of 2011 (enteroaggregative background with a Shiga-toxin-encoding phage) is a notable example of a hybrid pathotype produced by acquisition of mobile elements.

---

### Ecological and Evolutionary Significance

#### Microbial adaptation

- **Metabolic innovation:** Acquisition of catabolic operons lets bacteria exploit new substrates. An example is the spread of pathways for degradation of xenobiotic compounds on plasmids in soil bacteria.
- **Niche shifts:** Examples include acquisition of nitrogen-fixation or symbiosis genes in rhizobia, where symbiosis islands or plasmids determine the host plant range.
- **Marine cyanobacteria and phages:** Cyanophages carry photosynthesis genes (*psbA*, *psbD*) that they can exchange among hosts.

#### Pan-genomes

| Concept | Description |
| --- | --- |
| **Core genome** | Genes shared by all (or nearly all) strains of a species, generally encoding essential functions |
| **Accessory (flexible) genome** | Genes present in only some strains, often mobile and encoding niche-specific traits |
| **Open pan-genome** | The total gene pool keeps growing as more genomes are sequenced (as in *E. coli*), typical of species with large effective population sizes and frequent HGT |
| **Closed pan-genome** | The gene pool approaches a limit, typical of specialized, isolated species with little HGT |

#### Species concepts

- Because HGT mixes genes among lineages, defining species in bacteria is difficult. Some propose that **frequent recombination within groups** maintains cohesion, while others emphasize ecological differentiation. This is an open topic.

#### The tree of life

- HGT is a significant factor in discussions of whether microbial evolution should be represented as a tree or a network. Most researchers hold that a vertical signal can still be recovered from conserved core genes (such as ribosomal RNA), while HGT adds many reticulate connections.

---

### Horizontal Gene Transfer in Eukaryotes

HGT is rarer and harder to document in eukaryotes than in prokaryotes, because of the nuclear envelope, the separation of germline from somatic tissues in animals, and the lack of efficient uptake systems. Still, there are documented and proposed cases.

| Example | Description | Confidence |
| --- | --- | --- |
| **Endosymbiotic gene transfer** | Many genes of mitochondrial and chloroplast ancestors moved to the nucleus | Well established |
| ***Agrobacterium* T-DNA** | Natural transfer of T-DNA into plant genomes, with some plants (e.g., *Nicotiana* species) carrying ancient T-DNA sequences in their genomes | Well established |
| **Bacterial-like genes in bdelloid rotifers** | Bdelloid rotifers possess a large fraction of genes of apparent non-metazoan origin | Reported in genomic studies, with the extent debated |
| **Plant-parasitic nematodes** | Acquired genes for plant cell wall-degrading enzymes (cellulases, pectate lyases) of apparent bacterial origin | Well supported by multiple lines of evidence |
| **Carotenoid biosynthesis genes in aphids and spider mites** | Genes of apparent fungal origin for carotenoid synthesis | Supported by phylogenetic and functional evidence |
| **Fungal-origin genes in plants and animals** | Documented in several lineages | Case-by-case |
| **Wolbachia genome fragments in insect and nematode hosts** | Insertions of endosymbiont DNA into host chromosomes (including large insertions in some insects) | Well supported in several systems |
| **Syncytin and other virus-derived genes** | Endogenous retrovirus *env* genes co-opted for placental function in mammals | Well established (this is viral-to-host transfer followed by domestication) |
| **Sea slug (*Elysia chlorotica*) algal genes** | Claimed transfer of algal genes enabling kleptoplast maintenance | Contested, and later genomic analyses did not support the original claim |
| **Human genome bacterial gene claims** | A 2001 claim of many recent bacterial genes in the human genome was shown to be incorrect | Retracted/refuted, which illustrates the need for caution |

**Key Points**

- In eukaryotes, **successful HGT usually requires access to the germline** (or to cells that give rise to the next generation), so unicellular eukaryotes, plants, and animals with early germline exposure are more likely to be recipients.
- Parasites and endosymbionts living in close, intimate association with a host (**"intimacy"** between donor and recipient) have more opportunities for transfer.
- Viruses and **transposable elements** are major vectors, and some TE families appear to have moved between distantly related species (horizontal transposon transfer).

---

### Applications and Tools in Biotechnology

| Tool | Relationship to HGT |
| --- | --- |
| **Plasmid cloning vectors and chemical transformation** | Rely on artificial uptake of DNA by competent cells |
| **Electroporation** | Uses electrical pulses to permeabilize cells |
| **Phage-based tools** | Transduction can move alleles among strains (P1 transduction is used in *E. coli* genetics), and phage display and phage therapy exploit phage biology |
| **Conjugation-based DNA delivery** | Used to move plasmids into hard-to-transform bacteria, and bacteria-to-yeast or bacteria-to-plant transfer is used in genetic engineering |
| ***Agrobacterium*-mediated plant transformation** | Exploits natural T-DNA transfer to generate transgenic plants |
| **Viral vectors (e.g., lentiviral, adeno-associated)** | Use viral transfer mechanisms to deliver genes to eukaryotic cells |
| **Gene drives and CRISPR-based tools** | Not HGT per se, but rely on mobile or spreading genetic elements. Some CRISPR-Cas systems are associated with mobile elements |
| **Environmental risk assessment of GMOs** | Considers the possibility of gene flow from engineered organisms to wild relatives or microbes by HGT, with evidence generally indicating a very low frequency for most transgenes, though assessments are case-specific |

---

### Quantitative Concepts

#### Plasmid transfer kinetics (end-point model)

A common simple description of plasmid spread in a well-mixed population is the **mass-action model**. Let $D$ be the density of plasmid-bearing cells (donors or transconjugants), $R$ the density of plasmid-free recipients, and $\gamma$ the conjugation rate constant (per cell, per unit time).

$$\frac{dT}{dt} = \gamma \, D \, R$$

where $T$ is the density of new transconjugants. The **end-point conjugation efficiency** is often reported as

$$\gamma_{\text{end}} = \frac{T}{D \cdot R} \cdot \frac{1}{\Delta t}$$

with units of mL per cell per hour (when densities are cells per mL). This model assumes well-mixed liquid culture and ignores growth, plasmid loss, and transfer from transconjugants, so it works best in short experiments (a standard caveat of the end-point method).

**Worked Example: Conjugation rate constant**

After 1 hour of mating, a culture has $D = 1.0 \times 10^{7}$ donors/mL, $R = 1.0 \times 10^{7}$ recipients/mL, and $T = 1.0 \times 10^{3}$ transconjugants/mL.

$$\gamma_{\text{end}} = \frac{1.0 \times 10^{3}}{(1.0 \times 10^{7})(1.0 \times 10^{7})} \cdot \frac{1}{1\ \text{h}} = 1.0 \times 10^{-11}\ \text{mL cell}^{-1}\ \text{h}^{-1}$$

This value is in the range reported for some plasmids in liquid mating, although values for other plasmids and conditions span many orders of magnitude.

#### Plasmid persistence without selection

Whether a costly plasmid persists depends on the balance between **segregational loss**, **fitness cost**, and **conjugative transfer**. A common qualitative condition for maintenance of a conjugative plasmid in a population is that the rate of infectious gain must exceed the combined rate of loss and the fitness disadvantage:

$$\gamma \, N \gtrsim s + \ell$$

where $N$ is total population density, $s$ is the selection coefficient against plasmid carriers, and $\ell$ is the loss rate by segregation. This inequality is a simplification (it ignores several terms, including growth dynamics), and it is meant to show how high transfer rates can offset costs.

#### Tracing recent transfer by sequence identity

If two distantly related genomes carry nearly identical copies of a gene (for example, 99% nucleotide identity) while the rest of the genomes differ substantially, this contrast is a hint of recent transfer.

**Worked Example:** Two bacterial species have average nucleotide identity across their core genes of 75%. A resistance gene shared between them has 99.6% identity over 1,000 bp.

- Expected neutral divergence at 75% identity would be about 25% of sites.
- Observed divergence at the resistance gene is 0.4%, or about 4 differences in 1,000 bp.

**Interpretation:** The marked excess of identity is not expected under vertical inheritance from a common ancestor of these species, so recent horizontal transfer (or recent selective sweep after transfer) is the most plausible explanation. Direct support would come from flanking mobile-element sequences and phylogenetic placement.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "HGT is the same as sexual reproduction." | HGT can transfer genes between unrelated organisms and is often unidirectional, without fusion of gametes or an offspring generation. |
| "HGT happens only in bacteria." | It is most frequent in prokaryotes, but documented cases exist in eukaryotes (e.g., nematodes, plants with T-DNA, and endosymbiont DNA in insects). |
| "Transferred DNA always integrates in the recipient chromosome." | It may replicate as a plasmid, remain transient, or be degraded. Integration usually requires homology or an integration machinery. |
| "All bacteria can take up DNA." | Only a subset of species are naturally competent, and competence is usually regulated and transient. |
| "Transduction transfers only phage genes." | Transducing particles carry host DNA, and by definition contain no phage genes (in generalized transduction). |
| "Conjugation transfers the whole chromosome." | Complete chromosome transfer is rare, because the mating pair usually separates. Plasmids transfer much more efficiently. |
| "HGT proves that the tree of life is wrong." | HGT complicates the tree, but vertical descent remains the dominant signal in many core genes, and the extent of the reticulation is a matter of ongoing debate. |
| "A gene with unusual GC content must be horizontally acquired." | Compositional signals can also result from selection, local mutation bias, or high expression. Additional evidence is needed. |
| "Antibiotic resistance arises only by new mutation." | Many clinical resistance genes spread by HGT, and a single transfer can confer high-level resistance. |

---

### Checkpoint Questions

**Check your understanding before moving on.**

1. Distinguish transformation, transduction, and conjugation by the source of DNA and the requirement for cell contact.

   *Answer:* In transformation, a cell takes up free DNA from the environment, with no contact with a donor. In transduction, a bacteriophage carries DNA from a donor cell to a recipient, with no donor–recipient contact, but a phage is required. In conjugation, DNA passes from donor to recipient through direct cell-to-cell contact via a type IV secretion system.
2. Why does an Hfr strain rarely convert an F⁻ recipient to F⁺ or Hfr?

   *Answer:* In an Hfr cell the F plasmid is integrated into the chromosome, and transfer begins at *oriT* within F, with the rest of F positioned at the far end of the transferred chromosome. The mating pair usually breaks before the entire chromosome (and the trailing F genes) is transferred, so recipients seldom receive a complete F.
3. In an interrupted mating experiment, markers *a*, *b*, and *c* enter at 5, 12, and 24 minutes. What is the gene order and the distance between *b* and *c*?

   *Answer:* The order is *a*, *b*, *c* from the origin of transfer, and the distance between *b* and *c* is 24 − 12 = 12 minutes.
4. Why does generalized transduction not produce a phage infection in the recipient?

   *Answer:* The transducing particle packages host DNA instead of phage DNA, so it contains no phage genes and cannot direct phage replication after injection.
5. How does an integron contribute to the accumulation of resistance genes?

   *Answer:* The integron's integrase captures gene cassettes at the *attI* site next to a promoter, allowing multiple cassettes (often resistance genes) to be acquired in an array that is expressed from the common promoter. Integrons associated with transposons and plasmids can then move between cells.
6. List three features of a DNA region that support an inference of horizontal acquisition, and one reason each should be interpreted with caution.

   *Answer:* Examples are atypical GC content or codon usage (can arise from selection or mutational bias), insertion near a tRNA gene with flanking direct repeats (some repeats and sites occur by other processes), and phylogenetic incongruence with the species tree (can result from gene loss, hidden paralogy, or reconstruction error).
7. Why do operational genes (such as metabolic enzymes) tend to transfer more successfully than informational genes (such as ribosomal proteins), according to the complexity hypothesis?

   *Answer:* Informational genes typically encode proteins with many interaction partners within large complexes, so a foreign version is less likely to integrate functionally into the existing network, whereas operational genes encode proteins with fewer interactions that can function more independently.
8. A mating of $4 \times 10^{7}$ donors with $2 \times 10^{7}$ recipients yields $8 \times 10^{3}$ transconjugants. What is the transfer frequency per donor?

   *Answer:* $8 \times 10^{3} / 4 \times 10^{7} = 2 \times 10^{-4}$ transconjugants per donor.

---

**Conclusion**

Horizontal gene transfer moves genetic material between organisms outside of parent-to-offspring inheritance. In bacteria and archaea, the three classical mechanisms are transformation (uptake of free DNA), transduction (phage-mediated transfer, including generalized, specialized, and lateral forms), and conjugation (contact-dependent transfer by plasmids and integrative conjugative elements), supplemented by gene transfer agents, vesicles, and other routes. Mobile genetic elements such as plasmids, transposons, integrons, and genomic islands carry and assemble accessory genes, and they drive the open pan-genomes seen in many species. Barriers (restriction-modification, CRISPR-Cas and other defense systems, sequence divergence, expression and functional incompatibility, and fitness cost) shape which transfers succeed, and transferred genes undergo selection and amelioration. HGT is central to the spread of antibiotic resistance and virulence, and it contributes to ecological adaptation and to the reticulate structure of microbial evolution. In eukaryotes, HGT is rarer but documented, including endosymbiotic gene transfer, *Agrobacterium* T-DNA, and acquisitions in nematodes and insects, and claims require careful exclusion of contamination. Detection combines compositional and phylogenetic evidence, and no single method is sufficient.

**Related Topics**

- Bacterial plasmids: replication, incompatibility, and copy-number control
- Bacteriophage biology and lysogeny
- CRISPR-Cas systems and prokaryotic immunity
- Restriction-modification systems
- Antibiotic resistance mechanisms and epidemiology
- Pathogenicity islands and bacterial virulence
- Bacterial pan-genomes and species concepts
- Endosymbiosis and organelle genome evolution
- Transposable elements and horizontal transposon transfer
- Phylogenetic networks and the tree of life
- Natural competence and quorum sensing
- Metagenomics and the mobilome