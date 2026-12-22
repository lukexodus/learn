## Gene Duplication and Divergence


### Prerequisites

Each term below is defined briefly before the main content builds on it.

| Prerequisite | One-to-two-sentence refresher |
| --- | --- |
| **Gene structure** | A gene includes coding exons, introns, and regulatory regions (promoters, enhancers). Duplication can copy all of these, or only some of them. |
| **Mutation types** | Base substitutions, insertions, deletions, and rearrangements alter DNA. Substitutions in coding sequence can be synonymous (no amino acid change) or nonsynonymous (amino acid change). |
| **Meiosis and homologous recombination** | During meiosis, homologous chromosomes pair and exchange segments (crossing over). Misalignment of similar but non-allelic sequences during pairing can produce duplications and deletions. |
| **Natural selection and genetic drift** | Selection changes allele frequencies according to fitness effects, whereas drift changes them by chance, and drift is stronger in small populations. Neutral and weakly selected variants can persist or fix by drift. |
| **Transposable elements and reverse transcription** | Transposable elements are mobile DNA sequences, and reverse transcriptase makes a DNA copy from RNA. Retrotransposon machinery can copy cellular mRNAs back into the genome. |
| **Gene expression and regulation** | Genes are transcribed in specific tissues and times, controlled by cis-regulatory elements. A duplicate gene can differ from its ancestor in expression pattern as well as in protein function. |
| **Allele and gene families** | Alleles are variants at one locus. Related genes at different loci that share a common ancestor form a gene family. |

We need these first because duplication produces a **redundant copy**, and the fate of that copy depends on mutation, selection, and drift acting on both its coding sequence and its regulation.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| **Gene duplication** | Any process that creates an additional copy of a gene or gene-containing DNA segment in a genome. |
| **Paralogs** | Genes in the same or different species that are related by a **duplication event**. |
| **Orthologs** | Genes in different species that are related by a **speciation event**, descending from a single gene in the last common ancestor. |
| **Ohnologs** | Paralogs that arose from a **whole-genome duplication** (named in honor of Susumu Ohno). |
| **Homologs** | The general term for genes sharing common ancestry, which includes both orthologs and paralogs. |
| **Gene family** | A set of paralogous genes derived from a common ancestral gene. |
| **Pseudogene** | A sequence that resembles a gene but has lost protein-coding ability, usually through disabling mutations. |
| **Divergence** | The accumulation of sequence and functional differences between duplicate copies over time. |
| **Copy number variation (CNV)** | Variation among individuals in the number of copies of a DNA segment. |
| **Neofunctionalization** | One copy acquires a new function while the other retains the ancestral function. |
| **Subfunctionalization** | The ancestral functions are partitioned between the two copies. |
| **Concerted evolution** | Homogenization of paralogous sequences within a species by gene conversion or unequal crossing over. |

**Key Points**

- Orthologs and paralogs are distinguished by **how they diverged** (speciation versus duplication), not by how similar they are.
- Orthologs tend to retain the same function across species, while paralogs have more opportunity to diverge in function, though this "ortholog conjecture" is a general tendency with documented exceptions.
- Gene duplication is the main route by which new genes arise from existing ones.

---

### Historical Background

| Year | Milestone |
| --- | --- |
| 1936 | Calvin Bridges describes the duplicated *Bar* region in *Drosophila* (the *Bar* eye phenotype), an early cytological example of duplication. |
| 1970 | Susumu Ohno publishes *Evolution by Gene Duplication*, arguing that duplication supplies the raw material for new gene functions and that vertebrate ancestors underwent genome duplications ("2R hypothesis"). |
| 1990s | Comparative genomics reveals multigene families (globins, Hox clusters, olfactory receptors) and clarifies their duplication histories. |
| 1999 | Force, Lynch, and colleagues propose the **duplication–degeneration–complementation (DDC)** model of subfunctionalization. |
| 1997–2004 | Whole-genome duplication in yeast is inferred from the genome sequence (*Saccharomyces cerevisiae* and related yeasts), and polyploid ancestry is recognized in the *Paramecium*, *Arabidopsis*, and teleost fish genomes. |
| 2000s | Genome-wide surveys show that duplications are frequent, with high rates of birth and loss of duplicates. |
| 2010s onward | Long-read sequencing resolves segmental duplications and copy number variation, and de novo gene origination is characterized as an additional route to new genes. |

---

### Mechanisms of Gene Duplication

```mermaid
flowchart TD
    A["Gene duplication mechanisms"] --> B["Small-scale duplication"]
    A --> C["Large-scale duplication"]
    B --> D["Unequal crossing over"]
    B --> E["Replication slippage and break-induced replication"]
    B --> F["Retrotransposition (RNA-mediated)"]
    B --> G["Transposon-mediated duplication"]
    C --> H["Segmental duplication"]
    C --> I["Whole-chromosome duplication (aneuploidy)"]
    C --> J["Whole-genome duplication (polyploidy)"]
    J --> K["Autopolyploidy"]
    J --> L["Allopolyploidy (hybridization plus doubling)"]
```

#### 1. Unequal Crossing Over

When similar sequences (repeats or earlier duplicates) misalign during meiosis, crossing over between the misaligned copies produces one chromosome with an extra copy and one with a deletion.

```plaintext
Unequal crossing over (text only)

Chromosome 1:  ──[A]──[G]──[B]──────        ← one copy of gene G flanked by repeats A, B
Chromosome 2:  ──[A]──[G]──[B]──────

Misaligned pairing (shifted by one repeat unit):

Chromosome 1:  ──[A]──[G]──[B]────────
                           ╳   crossover between misaligned repeats
Chromosome 2:  ────────[A]──[G]──[B]──

Products:
  Recombinant 1:  ──[A]──[G]──[B]──[G]──[B]──   duplication (two copies of G)
  Recombinant 2:  ──[A]──────────── (G deleted)   deletion (no copy of G)
```

- Once a duplication is present, the tandem copies make further misalignment more likely, so tandem arrays can expand and contract rapidly.
- This process generates **tandem duplicates** adjacent to each other.
- It is also a cause of disease. Examples include Charcot–Marie–Tooth disease type 1A (*PMP22* duplication) and red–green color vision defects, which arise from unequal recombination between the adjacent, highly similar *OPN1LW* and *OPN1MW* genes.

#### 2. Replication-Based Mechanisms

- **Replication slippage:** The polymerase dissociates and reanneals at a different repeat copy, leading to duplication or deletion of the intervening sequence.
- **Break-induced replication (BIR) and microhomology-mediated break-induced replication (MMBIR):** After a replication fork collapses, the broken end can invade a different template and copy a segment. MMBIR is associated with complex rearrangements and is thought to be a source of non-recurrent duplications (this attribution rests on junction sequence evidence rather than direct observation of the events).
- **FoSTeS (fork stalling and template switching)** is a related proposed model for complex rearrangements.

#### 3. Retroduplication (Retrotransposition of mRNA)

Cellular mRNAs can be reverse-transcribed and inserted into the genome by retrotransposon machinery (for example, LINE-1 enzymes in mammals).

**Hallmarks of a retrocopy:**

- Lacks introns (they were spliced out of the mRNA)
- Has a poly(A) tail remnant at the 3' end
- Is flanked by short **target site duplications**
- Usually lacks the original promoter, since the promoter is outside the transcribed region
- Typically inserts at a **distant, unlinked** genomic position (unlike tandem duplication)

**Consequence:** Most retrocopies lack regulatory sequences and become **processed pseudogenes**. A minority acquire expression by landing near an existing promoter or by recruiting a new one, and become functional **retrogenes**.

**Example:** The human gene *PGK2* (testis-specific phosphoglycerate kinase) is a retrogene that arose from retrotransposition of the X-linked *PGK1*. It is expressed in spermatogenesis, which is consistent with a hypothesis that autosomal retrogenes can provide function that is silenced on the X chromosome during male meiosis (this "out of the X" pattern is supported by gene-content surveys, though its interpretation continues to be examined).

#### 4. Segmental Duplication

- **Segmental duplications (SDs)**, also called low-copy repeats, are DNA segments of at least 1 kb that occur in two or more copies with at least 90% sequence identity.
- In the human genome, roughly 5% of the sequence falls within SDs, and many are clustered in pericentromeric and subtelomeric regions. Estimates vary by genome assembly and method.
- SDs often include whole genes and are a major source of recent, lineage-specific gene family expansions.
- They are hotspots for **non-allelic homologous recombination (NAHR)**, which causes recurrent genomic disorders (e.g., deletions and duplications at 22q11.2 and 17p11.2).

#### 5. Whole-Chromosome and Whole-Genome Duplication

| Event | Description | Notes |
| --- | --- | --- |
| **Aneuploidy** | Gain of a single chromosome (e.g., trisomy) | Usually deleterious because of dosage imbalance. Trisomy 21 is compatible with live birth in humans |
| **Autopolyploidy** | Whole-genome duplication within a species | Arises through unreduced gametes or failure of cell division |
| **Allopolyploidy** | Hybridization of two species followed by genome doubling | Restores fertility to the sterile hybrid, and is common in plants (e.g., bread wheat, which is hexaploid, and cultivated cotton) |

- Polyploidy is very common in plants and is thought to have occurred in the ancestry of most flowering plant lineages.
- Whole-genome duplications (WGDs) are documented in vertebrate ancestry (the "2R" hypothesis proposes two rounds early in vertebrate evolution, while the teleost-specific third round is better established), in yeast, in *Paramecium*, and in several other lineages. The exact number and timing of the early vertebrate rounds has been debated, and the 2R hypothesis remains under active discussion.
- After WGD, genomes undergo **diploidization**: large-scale gene loss and rearrangement that returns the genome to a functionally diploid state while retaining a subset of duplicates.

#### Comparison of Duplication Types

| Feature | Tandem (unequal crossing over) | Retroduplication | Segmental | Whole-genome |
| --- | --- | --- | --- | --- |
| Location of copy | Adjacent | Dispersed | Variable (often nearby or pericentromeric) | Entire genome |
| Introns retained | Yes | No | Yes | Yes |
| Regulatory sequences copied | Yes | Usually not | Often | Yes |
| Dosage balance among interacting genes | Not preserved | Not preserved | Partially | Preserved (all genes duplicated together) |
| Typical fate | Gene family expansion or loss | Pseudogene (usually) | Copy number variation, family expansion | Large-scale loss, retention of selected duplicates |

---

### Population Genetics of New Duplicates

Most new duplicates do not persist. A duplication arises in one individual, and its fate depends on selection and drift.

#### Initial fate

- A new duplicate begins at a very low frequency, equal to $1/(2N)$ in a diploid population of size $N$.
- If the duplicate is selectively neutral, its probability of fixation is approximately $1/(2N)$, the standard result for a neutral new mutation.
- If it carries a fitness cost (from dosage imbalance or disruption of nearby sequence), it is eliminated, and if it confers a benefit, it has a higher chance of spreading.

**Worked Example: Fixation probability of a neutral duplicate**

In a diploid population of $N = 5{,}000$:

$$P_{\text{fix}} = \frac{1}{2N} = \frac{1}{10{,}000} = 1 \times 10^{-4}$$

If duplications of a specific gene arise at a rate $\mu_d$ per gene per generation, the substitution rate (rate of fixation) of neutral duplicates equals the rate of origin, $\mu_d$, following the neutral theory argument: $2N\mu_d$ new duplicates per generation, each with fixation probability $1/(2N)$.

#### Estimated duplication rates

- Studies of mutation accumulation lines and of population data in yeast, *Drosophila*, *C. elegans*, and humans suggest that the rate of gene duplication is on the order of $10^{-9}$ to $10^{-7}$ per gene per generation, with large uncertainty and substantial variation by locus and method.
- Estimates of the **half-life** of a duplicate gene (time for half of the duplicates to be lost or pseudogenized) are of the order of several million years in several lineages, though estimates differ among taxa and methods.

#### Dosage and selection

- For genes whose product is dosage-sensitive (for instance, subunits of multiprotein complexes), duplicating a single gene unbalances stoichiometry and is selected against. This is the **gene balance hypothesis**.
- Whole-genome duplication preserves relative dosage, which is thought to explain why WGD-derived duplicates are enriched for dosage-sensitive classes such as transcription factors, signaling components, and members of protein complexes, while small-scale duplicates are enriched for other categories such as enzymes involved in environmental response, immune genes, and sensory receptors.
- Duplications can be directly advantageous when **higher dosage** is beneficial, such as increased production of a protein under selection (the "gene amplification" scenario).

---

### Evolutionary Fates of Duplicate Genes

After duplication, the two copies are initially redundant. Several outcomes are possible.

```mermaid
flowchart TD
    A["Ancestral gene (function F)"] --> B["Duplication: copy 1 and copy 2, both with F"]
    B --> C{"Fate"}
    C --> D["Nonfunctionalization: one copy loses function and becomes a pseudogene"]
    C --> E["Conservation: both copies keep F (dosage benefit or gene balance)"]
    C --> F["Neofunctionalization: one copy keeps F, the other gains new function F'"]
    C --> G["Subfunctionalization: F is split, copy 1 keeps F1, copy 2 keeps F2"]
    C --> H["Concerted evolution: copies kept identical by gene conversion"]
```

#### 1. Nonfunctionalization (Pseudogenization)

- Because one copy is redundant, selection against deleterious mutations in it is relaxed, so loss-of-function mutations (premature stop codons, frameshifts, deletions of regulatory regions) can accumulate and fix by drift.
- This is the **most common** fate of a duplicate gene. Pseudogenes accumulate mutations at roughly the neutral rate.

**Example: Vitamin C synthesis.** In the lineage leading to humans and other haplorrhine primates, the gene for L-gulonolactone oxidase (*GULO*) became a pseudogene, which is consistent with dietary vitamin C availability reducing selection. (This case involves loss of a single-copy gene rather than a duplicate, but illustrates pseudogenization by relaxed selection.)

**Example: Olfactory receptor genes.** Humans retain roughly 400 intact olfactory receptor genes and a comparable number of olfactory receptor pseudogenes, which is consistent with relaxed selection on olfaction in the primate lineage (counts vary by annotation).

#### 2. Neofunctionalization (Ohno's Model)

- One copy retains the original function, which frees the other copy from selective constraint, so it can accumulate mutations. Rarely, a mutation confers a novel, beneficial function, which is then fixed by positive selection.
- Ohno's original view emphasized this as a major source of new gene functions, though it is a slow process because beneficial mutations are rare and the redundant copy is more likely to be lost first.

**Example: Pancreatic ribonuclease in colobine monkeys.** In leaf-eating monkeys, a duplicated pancreatic ribonuclease gene (*RNASE1*) acquired amino acid changes that adapted the enzyme to function at the lower pH of the foregut (where bacterial fermentation of leaves occurs). The new enzyme (RNASE1B) digests bacterial RNA more efficiently, which is consistent with a digestive role.

**Example: Opsin genes.** Duplication of an ancestral long-wavelength opsin gene on the X chromosome in Old World primates, followed by divergence, produced separate red-sensitive and green-sensitive opsins and trichromatic color vision. Spectral tuning is attributed to a small number of amino acid differences.

**Example: Antifreeze glycoproteins in Antarctic notothenioid fishes.** The antifreeze glycoprotein gene is thought to have arisen from a duplicated trypsinogen-like gene, with the evolution of a repetitive sequence encoding the glycoprotein. This case also illustrates how a new gene can arise from fragments of an ancestral gene (and in some accounts involves non-coding sequence), and the details of the origin are discussed in the literature.

#### 3. Subfunctionalization (the DDC Model)

**Duplication–degeneration–complementation (DDC):** If the ancestral gene had several independent functions or expression domains, each copy can lose a different subset by degenerative mutations. Together the two copies are required to perform the full ancestral repertoire, so selection preserves both.

```plaintext
Subfunctionalization (text only)

Ancestral gene:        [enhancer A][enhancer B] ═══ coding region
                         (expressed in tissue A and tissue B)

After duplication:     Copy 1: [enhancer A][enhancer B] ═══ coding
                       Copy 2: [enhancer A][enhancer B] ═══ coding

After degeneration:    Copy 1: [enhancer A][   ✗    ] ═══ coding   → tissue A only
                       Copy 2: [   ✗    ][enhancer B] ═══ coding   → tissue B only

Result: neither copy alone can supply the full ancestral expression pattern,
        so both are preserved by purifying selection.
```

- Subfunctionalization can occur through degeneration of **regulatory elements** (expression subfunctionalization) or of **protein activities** (functional subfunctionalization).
- A key feature of the model is that it requires **no beneficial mutation**. Preservation arises from complementary loss of function, which can occur by drift and is more likely in small populations (where weak selection against degenerative mutations is overwhelmed).

**Example: Zebrafish *engrailed* genes and the teleost genome duplication.** Teleost fish have many paralogs (for example, duplicated *Hox* clusters) that partition ancestral expression domains between copies. In zebrafish, *engrailed* paralogs and several other developmental genes show complementary expression patterns that are consistent with subfunctionalization after the teleost-specific genome duplication.

#### 4. Subfunctionalization and Neofunctionalization Combined (EAC and Related Models)

- **Escape from adaptive conflict (EAC):** An ancestral gene performs two functions with a trade-off, so improving one compromises the other. After duplication, each copy can specialize without the conflict, which means both copies are favored by selection and adaptation is positively selected rather than neutral.
- **Innovation–amplification–divergence (IAD):** A gene with a weak side activity is selected for higher dosage under environmental pressure, so duplication (amplification) raises the activity, and in the amplified population, mutations that improve the side activity are selected. Extra copies are then lost, leaving a specialized gene. This model is supported by experimental evolution in bacteria.
- **Dosage-based preservation:** Both copies are retained because the increased total expression is beneficial.

#### 5. Concerted Evolution

- In multigene families with many tandem copies (e.g., ribosomal RNA genes, histone genes), **gene conversion** and **unequal crossing over** homogenize sequences within a species, while species diverge from each other. This produces a pattern in which paralogs within a species are more similar to one another than to the orthologs of related species.
- This contrasts with **birth-and-death evolution**, in which family members diverge independently, with some lost and some maintained (as in immune genes such as MHC and many olfactory receptor families).

#### Summary of Models

| Model | Requires beneficial mutation? | Main driver | Result |
| --- | --- | --- | --- |
| **Nonfunctionalization** | No | Relaxed selection and drift | Pseudogene |
| **Neofunctionalization** | Yes | Positive selection on a rare mutation | New function in one copy |
| **Subfunctionalization (DDC)** | No | Complementary degenerate mutations and drift | Two partially specialized copies |
| **EAC** | Yes, to resolve the conflict | Positive selection | Two specialized copies |
| **IAD** | Yes | Selection for dosage then for new function | Specialized copy; extra copies lost |
| **Dosage conservation** | No | Selection for higher or balanced dosage | Both copies retained |
| **Concerted evolution** | No | Gene conversion and unequal crossing over | Homogenized copies |

**Key Points**

- The models are not mutually exclusive. Real genes can follow combinations, and the relative importance of each model is still debated and is probably gene- and lineage-dependent.
- Large-scale comparative studies suggest that subfunctionalization is common, particularly for regulatory regions, whereas clear neofunctionalization events are documented but are comparatively rare.

---

### Divergence After Duplication

#### Sequence divergence

Two copies diverge in their coding sequence. Comparing nonsynonymous and synonymous substitution rates gives a measure of selective pressure.

- $K_a$ (or $d_N$) is the number of nonsynonymous substitutions per nonsynonymous site.
- $K_s$ (or $d_S$) is the number of synonymous substitutions per synonymous site.
- The ratio $\omega = K_a/K_s$ is interpreted as follows:

| $\omega$ | Interpretation |
| --- | --- |
| $\omega < 1$ | Purifying selection (most protein-coding genes) |
| $\omega \approx 1$ | Neutral evolution (e.g., pseudogenes) |
| $\omega > 1$ | Positive (diversifying) selection |

**Worked Example: Interpreting $K_a/K_s$ after duplication**

Two paralogs have $K_a = 0.06$ and $K_s = 0.40$.

$$\omega = \frac{K_a}{K_s} = \frac{0.06}{0.40} = 0.15$$

This indicates strong purifying selection, so both copies are likely functional and constrained. If a branch immediately after the duplication instead showed $K_a = 0.35$ and $K_s = 0.30$:

$$\omega = \frac{0.35}{0.30} \approx 1.17$$

then the value is consistent with positive selection or relaxed constraint (statistical testing is needed to distinguish these and to determine significance, since a single branch estimate can be noisy).

#### Dating a duplication using $K_s$

Because synonymous sites evolve nearly neutrally, $K_s$ between paralogs is used as a molecular clock for duplication age:

$$T = \frac{K_s}{2r}$$

where $r$ is the synonymous substitution rate per site per year. A **$K_s$ distribution** across all paralog pairs in a genome shows **peaks** corresponding to bursts of duplication, including whole-genome duplications.

**Worked Example: Dating a duplication**

If $K_s = 0.40$ and $r = 5 \times 10^{-9}$ substitutions per synonymous site per year:

$$T = \frac{0.40}{2 \times 5 \times 10^{-9}} = \frac{0.40}{1.0 \times 10^{-8}} = 4.0 \times 10^{7}$$

years, or about 40 million years. The estimate depends on the assumed rate, which varies among lineages. At high $K_s$ values (above about 1), multiple substitutions at the same site cause saturation, so estimates become unreliable.

#### Asymmetric divergence

- In many paralog pairs, one copy evolves faster than the other. This asymmetry is often taken as evidence that one copy retains the ancestral role under constraint while the other is released to change, which is consistent with neofunctionalization. It is not by itself proof, as relaxed constraint on one copy can also reflect drift.
- Divergence in **expression** often happens faster than divergence in coding sequence, and expression divergence of duplicates is commonly observed.

#### Regulatory divergence

- Duplicates can diverge by gain or loss of enhancers, shifts in tissue specificity, or altered response to signals.
- **Dosage compensation among paralogs:** In some cases, loss of one paralog is compensated by upregulation of the other, a phenomenon called **genetic buffering**. Duplicate genes are overrepresented among genes whose single deletion produces little phenotype, though the proportion due to paralog compensation versus other buffering mechanisms is debated.

---

### Whole-Genome Duplication and Its Aftermath

#### Genomic consequences

1. **Immediate doubling** of all genes, with relative dosage preserved.
2. **Diploidization**: extensive loss of redundant genes and chromosomal rearrangement. After WGD in yeast, only a modest fraction of duplicates (on the order of 10 to 15%) remain in the genome, though exact fractions differ among reports.
3. **Biased retention:** dosage-sensitive genes (transcription factors, ribosomal proteins, kinases, and signaling genes) tend to be retained in duplicate after WGD, while other gene classes are lost more frequently.
4. **Biased fractionation:** In allopolyploids, one subgenome often loses more genes than the other and may show lower expression. This pattern is documented in maize and in *Brassica* species.

#### Proposed evolutionary significance

- WGD events have been linked to the origin of evolutionary novelty and diversification in several lineages, including vertebrates, teleost fish, and flowering plants. Proposals include the origin of vertebrate complexity and the diversification of angiosperms. Causal links remain debated, as the correlation of WGD with diversification can have other explanations, and extinction patterns may also be affected by WGD (some analyses suggest WGD lineages survived mass extinction events better).

**Worked Example: Hox clusters and genome duplications**

- The ancestral chordate had a single Hox cluster (as seen in amphioxus).
- Most tetrapods have four Hox clusters (HoxA, HoxB, HoxC, HoxD), consistent with two rounds of genome duplication early in vertebrate evolution followed by loss of many duplicated genes.
- Many teleost fishes have up to seven or eight Hox clusters, consistent with an additional teleost-specific genome duplication followed by cluster loss.
- This is a classic example showing that **cluster number matches duplication history**, though the exact number of rounds in early vertebrate evolution is debated.

---

### Classic Gene Families Illustrating Duplication and Divergence

#### Globin family

- Ancestral globin gene duplication separated **myoglobin** (a monomeric oxygen-storage protein) from the **hemoglobin** lineage roughly 450 million years ago or earlier (approximate, estimated from comparative sequence data).
- A later duplication in the hemoglobin lineage separated **α-globin** and **β-globin** genes.
- Further tandem duplications gave rise to clusters: the α-like cluster (on human chromosome 16) and the β-like cluster (on human chromosome 11).
- The β-like cluster includes embryonic (ε), fetal (γ), and adult (δ and β) genes, ordered along the chromosome in the order of expression during development. This is an example of **developmental stage specialization after duplication**.
- The β-cluster also contains a pseudogene (ψβ), illustrating nonfunctionalization.
- **Clinical relevance:** Unequal crossing over between the adjacent, similar $\delta$ and $\beta$ genes produces **Hb Lepore**, a fusion gene associated with a form of thalassemia. Deletions in the α-globin cluster, where unequal crossing over is facilitated by homologous segments, are a common cause of α-thalassemia.

```plaintext
Globin gene family history (text only)

                    Ancestral globin
                         │
              ┌──────────┴──────────┐
         Myoglobin            Ancestral hemoglobin gene
                                  │
                       ┌──────────┴──────────┐
                  α-globin lineage      β-globin lineage
                   (chr 16 cluster)      (chr 11 cluster)
                  ζ, α2, α1, pseudogenes   ε, Gγ, Aγ, ψβ, δ, β
```

#### Hox genes

- Hox genes pattern the anterior–posterior body axis, and their duplications are linked to vertebrate genome duplications.
- Retention of clustered organization, with expression order matching chromosomal order (**collinearity**), has been maintained across duplicated clusters.

#### Immunoglobulin, MHC, and olfactory receptor families

- These families are examples of **birth-and-death evolution**, with frequent duplication and loss.
- The human olfactory receptor family is among the largest gene families (roughly 400 intact genes), and mice have a larger repertoire (more than 1,000 intact genes), which is consistent with greater emphasis on olfaction (counts vary by annotation).
- MHC genes show extensive polymorphism maintained by balancing selection, in addition to duplication and divergence.

#### Amylase gene copy number

- Humans carry a variable number of salivary amylase gene (*AMY1*) copies, and populations with historically higher-starch diets show a higher average copy number than populations with lower-starch diets, according to a widely cited study. The strength of the connection to diet and its effect on fitness have been discussed and are not fully resolved. Salivary amylase copy number correlates with salivary amylase protein level.

#### Human-specific duplications

- Genes such as *SRGAP2* and *NOTCH2NL* have undergone human-lineage-specific duplications. The human-specific *SRGAP2C* copy is a truncated duplicate that inhibits the ancestral gene's function and is proposed to influence neuronal migration and spine development. *NOTCH2NL* paralogs have been linked to cortical neural progenitor proliferation. These associations are based on cell-culture and model-organism experiments, and their roles in human brain evolution are under active investigation. Segmental duplications at these loci also predispose to recurrent genomic disorders.

---

### Gene Duplication in Medicine and Disease

| Condition or area | Mechanism | Notes |
| --- | --- | --- |
| **Charcot–Marie–Tooth disease type 1A** | Duplication of *PMP22* (17p12), caused by NAHR between flanking repeats | Dosage-sensitive gene, with duplication causing disease and deletion causing a different neuropathy (HNPP) |
| **Red–green color blindness** | Unequal crossing over or gene conversion between *OPN1LW* and *OPN1MW* | Common X-linked trait |
| **Cancer: oncogene amplification** | Somatic amplification of genes such as *MYCN* (neuroblastoma), *ERBB2/HER2* (breast cancer), *EGFR* | Amplification can occur as extrachromosomal circular DNA (ecDNA), and *HER2* amplification is a therapeutic target |
| **Drug resistance in cancer and microbes** | Amplification of the drug target (e.g., *DHFR* amplification conferring methotrexate resistance) or efflux pumps | Gene amplification is a common route to rapid adaptation |
| **Insecticide resistance** | Amplification of esterase genes in mosquitoes (*Culex*) and of detoxification genes in other insects | Copy number increase raises detoxification capacity |
| **Genomic disorders** | NAHR between segmental duplications causes recurrent deletions and duplications | Examples: 22q11.2 deletion (DiGeorge/velocardiofacial syndrome), 15q11-q13 rearrangements |
| **Gene dosage and neurodevelopment** | Recurrent copy number variants confer risk for neurodevelopmental conditions | Effects are variable (variable expressivity and incomplete penetrance) |

**Key Points**

- Duplication of a dosage-sensitive gene can cause disease directly, because both gain and loss of copies disturb the balance.
- Gene amplification is a general mechanism of rapid, reversible adaptation, found in bacteria, yeast, insects, and cancer cells.

---

### Detecting and Analyzing Duplications

#### Computational approaches

| Approach | Principle | Notes |
| --- | --- | --- |
| **All-vs-all sequence comparison** | Compare all proteins in a genome (BLAST, DIAMOND, or similar) and cluster similar sequences into families | Standard first step for identifying paralogs |
| **Phylogenetic reconciliation** | Compare a gene tree with a species tree to infer duplication and loss events | Distinguishes orthologs from paralogs |
| **Ortholog inference tools** | Cluster genes into orthogroups across species | Examples: OrthoFinder, OrthoMCL, eggNOG, among others. Tool names and versions change, so check current documentation |
| **$K_s$ distributions** | Plot synonymous divergence among all paralog pairs | Peaks indicate bursts of duplication (e.g., WGD) |
| **Synteny analysis** | Identify blocks of conserved gene order within or between genomes | Duplicated blocks within a genome suggest WGD or segmental duplication (MCScanX is one example tool) |
| **Read-depth analysis** | Map sequencing reads and look for regions with excess coverage | Detects copy number gains in resequencing data |
| **Split-read and paired-end analysis** | Look for read pairs whose mapping orientation or distance indicates tandem duplication | Complementary to read-depth methods |
| **Long-read assembly** | Resolve highly similar duplicated sequences | Short reads can collapse near-identical copies into one, causing duplicated regions to be underrepresented in assemblies |

#### Experimental approaches

- **Array comparative genomic hybridization (aCGH) and SNP arrays:** Detect copy number variants (older, still in use).
- **Quantitative PCR and digital droplet PCR:** Measure the copy number of a particular locus.
- **Fluorescence in situ hybridization (FISH):** Visualizes duplicated regions on chromosomes.
- **Functional tests of divergence:** Gene knockouts of one or both paralogs (double knockouts reveal redundancy), expression profiling, and heterologous expression of ancestral (reconstructed) and derived proteins.
- **Ancestral sequence reconstruction:** Infer the sequence of the ancestral protein, synthesize it, and test its biochemical properties. This approach has been used to study how steroid hormone receptors diversified after duplication of an ancestral receptor gene, showing that a small number of historical substitutions altered ligand specificity (a well-studied case, though interpretation of each step is continuing to be refined).

**Worked Example: Distinguishing duplication types from sequence features**

Two similar genes are found on different chromosomes. Gene B lacks all introns present in gene A, has a poly(A) remnant at its 3' end, is flanked by 12-bp direct repeats, and has no recognizable promoter.

**Interpretation:**

1. Absence of introns, a poly(A) remnant, and target site duplications are hallmarks of **retroduplication**.
2. The missing promoter and the dispersed location are consistent with this mechanism.
3. Gene B is likely a **processed pseudogene**, unless transcription data show that it is expressed, in which case it could be a **retrogene**.
4. A $K_a/K_s$ ratio near 1 for gene B (relative to gene A) would support pseudogene status, while a ratio well below 1 would suggest functional constraint.

---

### Related Routes to New Genes

Duplication is not the only source of new genes.

| Route | Description | Example type |
| --- | --- | --- |
| **Exon shuffling** | Recombination or retrotransposition combines exons from different genes to make new protein domain combinations | Many multidomain proteins |
| **Gene fusion and fission** | Two genes join into one, or one splits into two | Fusion genes in bacteria and eukaryotes |
| **Retrotransposition of mRNA** | See the retroduplication section above | Retrogenes |
| **Horizontal gene transfer** | Acquisition of genes from other species | Common in bacteria, with documented cases in eukaryotes |
| **Domestication of transposable elements** | TE-derived genes are co-opted for host functions | Syncytins, CENP-B |
| **De novo gene origination** | Genes arise from previously non-coding sequence | Documented in yeast, *Drosophila*, and mammals, and their prevalence and functional importance are an active research topic |
| **Gene loss** | Not a source, but shapes gene repertoires and can produce adaptive phenotypes | Loss of function in some lineages can be adaptive |

---

### Quantitative Concepts

#### Gene family size and the birth–death model

Gene family size can be modeled as a **birth–death process**, in which each gene in a family duplicates at rate $\lambda$ and is lost at rate $\delta$ per unit time. The expected family size changes as:

$$\frac{dE[n]}{dt} = (\lambda - \delta) E[n]$$

so that, starting from $n_0$ genes,

$$E[n(t)] = n_0 \, e^{(\lambda - \delta)t}$$

- If $\lambda > \delta$, families tend to expand on average, and if $\lambda < \delta$, they tend to contract.
- This model underlies software that detects lineage-specific expansions and contractions (for example, CAFE), and it assumes duplication and loss rates that are homogeneous among families, which is often an oversimplification.

**Worked Example**

A family starts with 4 genes. With $\lambda = 0.0020$ and $\delta = 0.0012$ events per gene per million years, over $t = 100$ million years:

$$E[n] = 4 \times e^{(0.0020 - 0.0012) \times 100} = 4 \times e^{0.08} \approx 4 \times 1.083 \approx 4.3$$

so the expected family size changes only slightly (about 4.3 genes). This calculation is illustrative, since real birth and loss rates vary and the realized family size has high variance.

#### Gene dosage and expression

If a gene's expression level scales with copy number, then the total transcript abundance of a gene with $c$ copies and per-copy expression $e$ is:

$$T = c \times e$$

In practice, expression often does not scale linearly because of dosage compensation and regulatory feedback.

**Worked Example: Subfunctionalization and expression**

Suppose an ancestral gene is expressed at level 100 in tissue A and 60 in tissue B. After duplication and subfunctionalization, copy 1 is expressed only in tissue A (100) and copy 2 only in tissue B (60). Total expression in each tissue is unchanged, which illustrates how subfunctionalization can preserve the ancestral pattern while distributing it between two loci, making both copies necessary.

#### Probability of subfunctionalization versus loss

In the DDC model, the relative likelihood of subfunctionalization depends on the number of independently mutable regulatory subfunctions and the population size. Larger populations have more effective selection against degenerative mutations, which makes subfunctionalization less likely, whereas smaller populations make it more likely. The model predicts that the number of independently mutable regulatory elements influences retention, so genes with more regulatory subfunctions are more likely to be preserved. These are theoretical predictions, and empirical tests give mixed support.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Gene duplicates always gain new functions." | Most duplicates are lost or become pseudogenes. Neofunctionalization is only one of several possible outcomes, and it is relatively uncommon. |
| "Paralogs and orthologs are the same thing." | Orthologs diverge by speciation and paralogs by duplication. A gene can have both orthologs in other species and paralogs in its own genome. |
| "Duplicate genes are redundant and therefore useless." | Redundancy is often temporary. Duplicates may be preserved by subfunctionalization, dosage benefits, or buffering against mutation. |
| "Sequence similarity alone shows two genes are orthologs." | High similarity indicates homology but not the type of relationship. Phylogenetic analysis is needed to tell orthologs from paralogs. |
| "Retrocopies are always nonfunctional." | Most are, but some acquire expression and function as retrogenes. |
| "Whole-genome duplication creates many new genes that all persist." | After WGD, most duplicates are lost over time (diploidization), and the retained ones are a biased subset. |
| "A $K_a/K_s$ below 1 means a gene has no change." | It means that nonsynonymous changes are less frequent than synonymous changes, due to purifying selection, but some amino acid changes still occur. |
| "More gene copies always means more protein." | Expression may not scale linearly with copy number because of feedback, epigenetic silencing, and dosage compensation. |

---

### Checkpoint Questions

**Check your understanding before moving on.**

1. What is the difference between orthologs and paralogs, and how would you recognize each in a gene tree?

   *Answer:* Orthologs are genes in different species that diverged at a speciation event, while paralogs diverged at a duplication event. In a gene tree reconciled with the species tree, a node corresponding to speciation separates orthologs, and a node corresponding to duplication separates paralogs.
2. Why is nonfunctionalization the most common fate of a new duplicate?

   *Answer:* After duplication, one copy is redundant, so mutations that disable it are not harmful, and they can accumulate and fix by drift. Beneficial new functions require rare mutations, and the redundant copy is usually lost before one occurs.
3. Explain how subfunctionalization can preserve both copies without any beneficial mutation.

   *Answer:* If an ancestral gene had two independent regulatory elements, each copy may lose a different one by degenerative mutation. Together the copies provide the full ancestral function, so loss of either copy would now be harmful, and purifying selection preserves both.
4. A retrocopy lacks introns, has a poly(A) remnant, and is flanked by target site duplications. Why is it often a pseudogene?

   *Answer:* The mRNA template did not include the gene's promoter and distant enhancers, so the new copy usually lacks the regulatory sequences needed for expression. Without expression, it accumulates mutations neutrally.
5. Why do dosage-sensitive genes tend to be retained after whole-genome duplication but are rarely retained after single-gene duplication?

   *Answer:* WGD duplicates all members of a pathway or complex together, preserving their stoichiometric balance, whereas duplicating a single gene disturbs the balance and is selected against (gene balance hypothesis).
6. Two paralogs have $K_s = 0.30$, and the synonymous substitution rate is $5 \times 10^{-9}$ per site per year. Estimate the age of the duplication.

   *Answer:* $T = 0.30 / (2 \times 5 \times 10^{-9}) = 3.0 \times 10^{7}$ years, or about 30 million years.
7. How does unequal crossing over produce both a duplication and a deletion in the same event?

   *Answer:* When repeated sequences misalign during meiosis and a crossover occurs between them, one recombinant chromosome receives an extra copy of the intervening region (duplication) and the reciprocal recombinant lacks it (deletion).

---

**Conclusion**

Gene duplication creates additional copies of genes through unequal crossing over, replication-based errors, retrotransposition, segmental duplication, and whole-genome duplication. A new duplicate is initially redundant, so its fate depends on mutation, drift, and selection: most copies are lost or pseudogenized, while others persist through dosage benefits, subfunctionalization (the duplication–degeneration–complementation model), neofunctionalization, or escape from adaptive conflict. Divergence is measured at the level of sequence ($K_a/K_s$, $K_s$ dating) and expression, and it shapes gene families such as globins, Hox genes, and olfactory receptors. Whole-genome duplication preserves relative dosage and leaves biased patterns of gene retention, whereas single-gene duplications tend to affect different gene classes. Duplications also have consequences for disease, including genomic disorders, oncogene amplification, and drug resistance. They can be detected through phylogenetics, synteny, read-depth analysis, and long-read sequencing, and they are one of several routes by which new genes arise.

**Related Topics**

- Transposable elements and retrotransposition
- Orthology inference and gene tree–species tree reconciliation
- Whole-genome duplication and polyploidy in plants
- Hox genes and developmental patterning
- Pseudogenes and their functional roles
- Copy number variation and structural variation in human populations
- Non-allelic homologous recombination and genomic disorders
- De novo gene origination
- Gene balance hypothesis and dosage sensitivity
- Ancestral sequence reconstruction and protein evolution
- Neutral theory and molecular clocks
- Oncogene amplification and extrachromosomal DNA in cancer