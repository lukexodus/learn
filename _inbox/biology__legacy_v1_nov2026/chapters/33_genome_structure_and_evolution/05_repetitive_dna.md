## Repetitive DNA


### Overview and Scope

**Repetitive DNA** consists of nucleotide sequences that occur in multiple copies within a genome, either as tandem arrays of adjacent copies or as copies dispersed (interspersed) across the chromosomes. Repeats are a dominant component of most eukaryotic genomes: roughly half of the human genome is recognizably repetitive, and in many plants (maize, wheat) and amphibians the fraction exceeds 80%. Repeats shape genome size, chromosome structure, gene regulation, genome stability, and evolution, and they are a major source of disease-causing mutations.

Repeats are classified by **organization** (tandem versus interspersed), **unit length** (satellite, minisatellite, microsatellite), **origin** (transposition-derived versus duplication-derived), and **copy number** (highly repetitive, moderately repetitive, unique).

**Key Points**

- Repetitive DNA was first recognized through **reassociation (Cot) kinetics**, in which fast-reannealing fractions reveal sequences present in many copies.
- **Tandem repeats** (satellites, minisatellites, microsatellites) are arrays of head-to-tail units. **Interspersed repeats** (LINEs, SINEs, LTR elements, DNA transposons) are scattered copies derived mainly from transposable elements (TEs).
- Most of the variation in eukaryotic genome size comes from differences in repeat content, especially TEs.
- Repeats are both a hazard (insertional mutagenesis, ectopic recombination, repeat expansion diseases) and a resource (regulatory elements, centromeres, telomeres, co-opted genes).
- Cells restrain repeats through DNA methylation, histone H3K9 methylation, KRAB zinc-finger proteins, and the piRNA pathway.
- Short reads collapse or misplace repeats. Long-read sequencing and telomere-to-telomere (T2T) assemblies are now required to resolve them.

### Classification Overview

```mermaid
flowchart TD
    R["Repetitive DNA"] --> T["Tandem repeats"]
    R --> I["Interspersed repeats"]
    R --> D["Duplication-derived repeats"]
    T --> T1["Satellite DNA: unit 5 bp to several hundred bp, arrays kb to Mb"]
    T --> T2["Minisatellites / VNTRs: unit about 10-60 bp"]
    T --> T3["Microsatellites / STRs: unit 1-6 bp"]
    T --> T4["Telomeric repeats and rDNA arrays"]
    I --> C1["Class I: retrotransposons"]
    I --> C2["Class II: DNA transposons"]
    C1 --> L["LTR retrotransposons and ERVs"]
    C1 --> N["Non-LTR: LINEs, SINEs, SVA"]
    D --> S["Segmental duplications"]
    D --> G["Gene families and pseudogenes"]
```

| Category | Unit Size | Copy Number or Array Size | Examples |
| --- | --- | --- | --- |
| Satellite DNA | 5 bp to several hundred bp | Arrays of kb to tens of Mb | Alpha satellite (171 bp), HSat2, HSat3 |
| Minisatellite (VNTR) | ~10-60 bp | Arrays of ~0.5-30 kb | Hypervariable loci used in DNA fingerprinting |
| Microsatellite (STR, SSR) | 1-6 bp | Typically under ~100 bp per locus | (CA)$_n$, (GATA)$_n$ |
| LINE | ~6 kb full length | ~500,000 copies in humans (mostly truncated) | LINE-1 |
| SINE | ~100-400 bp | >1,000,000 copies in humans | Alu, MIR |
| LTR retrotransposon | ~0.3-10 kb | ~450,000 copies in humans | ERVs, Ty1/copia, Ty3/gypsy |
| DNA transposon | Variable, with terminal inverted repeats | ~300,000 copies in humans (all inactive) | Tc1/mariner, hAT, PiggyBac |
| Segmental duplication | ≥1 kb, ≥90% identity | ~5% of the human genome | Pericentromeric and subtelomeric duplications |

### Historical Discovery: Reassociation Kinetics

Britten and Kohne (1968) denatured sheared genomic DNA and followed its reannealing. The fraction of DNA remaining single-stranded depends on the product of initial concentration ($C_0$) and time ($t$), the **Cot**:

$$\frac{C}{C_0} = \frac{1}{1 + k\,C_0\,t}$$

where $k$ is the second-order rate constant. The **Cot$_{1/2}$** (the Cot at which half the DNA has reannealed) is proportional to sequence complexity, defined as the length of unique sequence in the reacting population:

$$\text{Cot}_{1/2} \propto \text{complexity}$$

Three kinetic classes are typically resolved in eukaryotic DNA:

| Class | Cot$_{1/2}$ | Interpretation |
| --- | --- | --- |
| Fast (highly repetitive) | Very low | Satellites, short tandem repeats, and inverted repeats (foldback DNA) |
| Intermediate (moderately repetitive) | Intermediate | Dispersed TE families, rDNA, and gene families |
| Slow (unique or single-copy) | High | Single-copy genes and most unique DNA |

Reassociation analysis showed that large genomes contain mostly repetitive DNA, and it led to the "Britten-Davidson" ideas about repeat function. It has been superseded by sequencing, but it remains the conceptual basis for k-mer-based repeat analysis.

### Tandem Repeats

#### Satellite DNA

**Satellite DNA** was named for the minor "satellite" bands that appear when genomic DNA is separated by CsCl density gradient centrifugation, because the repeats' base composition differs from bulk DNA.

| Feature | Description |
| --- | --- |
| Unit length | Ranges from a few bp to several kb. Alpha satellite is 171 bp in humans |
| Array size | From hundreds of kb to tens of Mb |
| Location | Centromeres, pericentromeres, and some subtelomeric or interstitial heterochromatic blocks |
| Chromatin | Usually heterochromatic (H3K9me3, HP1) except for the active centromeric core |
| Higher-order repeats (HORs) | Multi-monomer blocks that repeat with high identity |

**Human satellite families**

| Family | Unit | Typical Location |
| --- | --- | --- |
| Alpha satellite | 171 bp monomers in HORs | All centromeres (active centromere core) |
| Beta satellite | 68 bp | Pericentromeric and acrocentric short arms |
| Gamma satellite | ~220 bp | Pericentromeric |
| HSat1 | Divergent AT-rich repeats | Pericentromeric (chromosomes 1, 9, 16, Y) |
| HSat2 and HSat3 | Based on (CATTC)$_n$ | Pericentromeric. Large blocks on chromosomes 1, 9, 16, Y |

HOR size follows:

$$L_{HOR} = n \times 171\ \text{bp}$$

where $n$ is the number of monomers per HOR. Inside a HOR array, HOR copies are typically >99% identical, whereas monomers within one HOR can differ by 20-40%. The standard explanation is that **unequal crossing over** and gene conversion homogenize HORs across the array while monomers within a unit diverge (concerted evolution).

Satellite repeats are expanding or contracting rapidly across species. In *Drosophila*, satellites such as 1.688 g/cm³ and the AAGAG satellite can make up about 30-40% of the genome. Satellite sequence evolves so quickly that closely related species can have entirely different satellite families.

**Functions and roles**

- Alpha satellite provides the DNA context for the human centromere, though centromere identity is defined epigenetically by CENP-A, so satellite is neither necessary nor sufficient.
- Pericentromeric satellites form heterochromatin that supports sister chromatid cohesion and transcriptional silencing.
- Satellite transcripts (RNA) contribute to heterochromatin establishment and kinetochore assembly in some systems [mechanisms remain under investigation].
- Satellite expansion is thought to be driven by centromere drive in female meiosis [a leading hypothesis].

#### Minisatellites (VNTRs)

Minisatellites consist of ~10-60 bp units repeated 5 to several hundred times. They are enriched near telomeres and show very high **length polymorphism** from unequal exchange and replication slippage. Alec Jeffreys introduced **DNA fingerprinting** in 1985 using probes that hybridized to multiple hypervariable minisatellite loci.

| Example | Notes |
| --- | --- |
| *MUC1* VNTR | 20-125 bp units in the mucin gene. A frameshift insertion in the VNTR causes autosomal dominant tubulointerstitial kidney disease (ADTKD-MUC1) |
| *INS* VNTR | Upstream of the insulin gene, associated with insulin expression and type 1 diabetes risk |
| *HRAS1* VNTR | Associated with cancer risk in some studies [association findings vary] |
| *CEB1* | Mutation rate roughly 1% per gamete per generation at some minisatellite loci [approximate] |

#### Microsatellites (STRs, SSRs)

Microsatellites are tracts of 1-6 bp motifs repeated typically 5-50 times. They make up roughly 3% of the human genome.

| Motif Class | Examples | Notes |
| --- | --- | --- |
| Mononucleotide | (A)$_n$, (T)$_n$ | Very abundant, often poly-A tails of retroelements |
| Dinucleotide | (CA)$_n$/(TG)$_n$ | The most abundant human STR class, about 0.5% of the genome |
| Trinucleotide | (CAG)$_n$, (CGG)$_n$, (GAA)$_n$ | Dynamic mutation disease loci |
| Tetranucleotide | (GATA)$_n$, (AAAG)$_n$ | Common in forensic panels |

**Mutation mechanism: replication slippage.** During DNA synthesis, the nascent and template strands transiently dissociate and re-anneal out of register, creating a loop of one or more repeat units. If the loop is on the nascent strand, the repeat expands, and if on the template, the repeat contracts. Mismatch repair normally corrects slippage, so MMR-deficient cells (for example in Lynch syndrome and MSI-high tumors) show extensive microsatellite instability.

Microsatellite mutation rates are roughly $10^{-4}$ to $10^{-2}$ per locus per generation, many orders of magnitude above the point mutation rate (about $10^{-8}$ per bp per generation) [approximate; depends on locus, motif, and length]. A simple step-wise mutation model gives the variance in repeat count after $t$ generations:

$$\text{Var}(n_t) \approx \mu\, t\, \sigma^2_{step}$$

where $\mu$ is the per-generation mutation rate and $\sigma^2_{step}$ is the variance of the step size.

**Applications**

- **Forensics and identity.** The CODIS core panel uses 20 STR loci (tetranucleotide repeats) for human identification.
- **Linkage and population genetics.** STRs are highly polymorphic markers. Y-STR haplotypes are used in paternal lineage studies.
- **Cancer diagnostics.** MSI testing identifies mismatch repair deficiency and predicts response to immune checkpoint inhibitors in some tumors.

#### Telomeric and Ribosomal Repeats

- **Telomeres** consist of (TTAGGG)$_n$ in vertebrates and are maintained by telomerase.
- **rDNA arrays** contain tandem copies of the 45S precursor unit (18S, 5.8S, 28S plus spacers, about 43 kb per unit). Humans carry several hundred copies, distributed across the short arms of the five acrocentric chromosomes (13, 14, 15, 21, 22), and a separate 5S rDNA cluster on chromosome 1. Copy number varies among individuals, and only a fraction of copies are transcriptionally active at a given time.

### Interspersed Repeats: Transposable Elements

**Transposable elements (TEs)** are DNA sequences capable of moving to new genomic positions. They are classified by transposition intermediate.

```mermaid
flowchart TD
    TE["Transposable elements"] --> C1["Class I: retrotransposons (RNA intermediate, copy-and-paste)"]
    TE --> C2["Class II: DNA transposons (DNA intermediate, mostly cut-and-paste)"]
    C1 --> LTR["LTR retrotransposons"]
    C1 --> NL["Non-LTR retrotransposons"]
    LTR --> E1["Gypsy / Ty3"]
    LTR --> E2["Copia / Ty1"]
    LTR --> E3["Endogenous retroviruses (ERVs)"]
    NL --> LINE["LINEs (autonomous)"]
    NL --> SINE["SINEs (non-autonomous): Alu, MIR"]
    NL --> SVA["SVA composites (non-autonomous)"]
    C2 --> TIR["Terminal inverted repeat elements: Tc1/mariner, hAT, PiggyBac"]
    C2 --> HEL["Helitrons (rolling circle)"]
    C2 --> MAV["Mavericks / Polintons (self-synthesizing)"]
```

#### Class I: Retrotransposons

**Transposition by reverse transcription.** The element is transcribed to RNA, reverse-transcribed to cDNA, and inserted at a new site. Each event adds a copy, so the mechanism increases genome size.

| Element | Autonomous? | Structure | Mechanism | Human Genome Share |
| --- | --- | --- | --- | --- |
| **LINE-1 (L1)** | Yes | ~6 kb, 5' UTR with an internal promoter, ORF1 (RNA-binding, chaperone), ORF2 (endonuclease plus reverse transcriptase), 3' UTR, poly(A) tail | **Target-primed reverse transcription (TPRT)**: ORF2 nicks genomic DNA at 5'-TTTT/AA-3' and uses the freed 3'-OH to prime reverse transcription of the L1 RNA | ~17% |
| **Alu** | No (uses L1 machinery) | ~300 bp dimeric, derived from 7SL RNA, with an A-rich linker and poly(A) tail | Retrotransposed in trans by L1 ORF2 | ~10%, over 1 million copies |
| **SVA** | No | Hominid-specific composite (SINE-R, VNTR, Alu-like) | Mobilized in trans by L1 | ~0.2% |
| **LTR elements and ERVs** | Some (retrovirus-like) | Flanking long terminal repeats with gag, pol (and env in ERVs) | Reverse transcription in virus-like particles, integration by integrase | ~8% |

**LINE-1 details.** Most of the ~500,000 L1 copies are 5'-truncated and inactive. An average human genome carries on the order of 80-100 retrotransposition-competent L1s, of which only a few "hot" elements account for most activity [estimates vary by study]. Active L1 insertions occur in the germline and early embryo, in neuronal progenitors, and in many epithelial cancers. De novo L1 insertion is estimated at roughly 1 per 20-200 births [approximate].

**Alu details.** Alu elements are primate-specific and divided into subfamilies by age (AluJ oldest, AluS intermediate, AluY youngest). They are GC-rich and enriched in gene-dense regions, whereas L1 elements are AT-rich and enriched in gene-poor regions. Alu elements contain CpG dinucleotides that readily undergo methylation-driven C-to-T deamination, so many Alu copies have lost CpGs. Alu elements can undergo **A-to-I RNA editing** when transcribed in inverted orientation within transcripts, and they can be exonized to create new exons.

**Endogenous retroviruses (ERVs).** ERVs derive from ancient germline retroviral infections. Most human ERV copies are solo LTRs generated by recombination between the two LTRs of a provirus. HERV-K (HML-2) is the youngest family, and some copies are human-specific. Several ERV-derived genes have been co-opted, notably **syncytin-1 and syncytin-2**, which mediate trophoblast cell fusion in the placenta.

#### Class II: DNA Transposons

DNA transposons move through a DNA intermediate. In the classical **cut-and-paste** mechanism, a transposase recognizes terminal inverted repeats (TIRs), excises the element, and inserts it elsewhere, creating a short **target site duplication (TSD)** flanking the insertion.

| Feature | Description |
| --- | --- |
| Human content | ~3% of the genome. No active families remain in humans |
| Families | Tc1/mariner, hAT, PiggyBac, Mutator, and others |
| Domesticated genes | RAG1 (V(D)J recombination, from a Transib-like transposase), SETMAR, THAP9, CENP-B (from a pogo-like transposase) |
| Helitrons | Rolling-circle replication. Prominent in maize and bats |
| Biotechnology | *Sleeping Beauty* (reconstructed Tc1/mariner) and PiggyBac are used as gene delivery tools |

**Domesticated transposases** are among the clearest examples of how TEs supply raw material for host function: RAG1 and RAG2 generate antibody and T-cell receptor diversity through a mechanism closely related to transposition.

#### Target Site Duplications

Both retrotransposition and DNA transposition leave short direct repeats (TSDs, commonly 4-20 bp) at the insertion boundaries. TSDs are used as signatures to identify true insertions and to date them.

#### TE Insertion Preferences and Dating

- L1 inserts preferentially into AT-rich regions with the endonuclease consensus site. Alu elements accumulate in GC-rich regions mostly through selection or retention rather than insertion preference [debated].
- The age of an element family can be estimated from the divergence of its copies from the consensus. The substitution rate $\mu$ per site per year gives:

$$t \approx \frac{d}{2\mu}$$

where $d$ is the proportion of nucleotide divergence between a copy and its family consensus (divided by 2 if accumulated independently on one lineage after insertion; the standard formulation uses $d/\mu$ for a single lineage since insertion, so the factor depends on the assumptions). CpG sites mutate much faster, so analyses typically correct for CpG decay. For a copy with 10% divergence at a neutral rate of $2.2 \times 10^{-9}$ per site per year, the simple age estimate is about 45 million years.

### Segmental Duplications and Gene Families

**Segmental duplications (SDs)**, also called low-copy repeats (LCRs), are blocks of at least 1 kb with at least 90% sequence identity, found at two or more genomic locations. They constitute about 5% of the human genome in the reference, and more in T2T assemblies.

| Feature | Description |
| --- | --- |
| Distribution | Enriched in pericentromeric and subtelomeric regions, and at sites of recurrent rearrangement |
| Mechanism | Non-allelic homologous recombination (NAHR), replication-based mechanisms, and TE-mediated events |
| Role in disease | NAHR between flanking SDs causes recurrent microdeletion and microduplication syndromes |
| Evolution | Human-specific SDs expanded gene families such as *NOTCH2NL* (linked to cortical neurogenesis) and *SRGAP2* [functional interpretations continue to be investigated] |

**Disease examples of SD-mediated rearrangement**

| Syndrome | Region | Mechanism |
| --- | --- | --- |
| Charcot-Marie-Tooth 1A | 17p12 (*PMP22* duplication) | NAHR between flanking CMT1A-REP repeats |
| HNPP | 17p12 deletion | Reciprocal of CMT1A |
| DiGeorge / 22q11.2 deletion | 22q11.2 | NAHR between LCR22 blocks |
| Williams-Beuren | 7q11.23 | NAHR between flanking LCRs |
| Smith-Magenis | 17p11.2 | NAHR |
| Spinal muscular atrophy | 5q13 (*SMN1* and *SMN2*) | Duplicated region with high homology, with *SMN2* as a modifier |

**Gene families and pseudogenes** arise from duplication followed by divergence. Examples are the olfactory receptor family, globin clusters, and Hox clusters. **Processed pseudogenes** arise by retrotransposition of spliced mRNA (no introns, flanking TSDs, poly(A) tract), while **unprocessed pseudogenes** arise by duplication followed by loss of function.

### Genomic Distribution and Genome Content

#### Human Genome Repeat Content

| Component | Approximate Fraction |
| --- | --- |
| LINEs | ~20% (L1 ~17%) |
| SINEs | ~13% (Alu ~10%, MIR ~2.5%) |
| LTR elements | ~8% |
| DNA transposons | ~3% |
| Satellites and other tandem repeats | ~6-8% in T2T assemblies |
| Segmental duplications | ~5% (overlaps with other categories) |
| Total recognizable repeats | About 50-55% in current reference assemblies, with higher estimates in T2T [estimates depend on the pipeline and thresholds] |

#### Repeat Content Across Species

| Organism | Genome Size (approx.) | Approximate Repeat Content | Dominant Types |
| --- | --- | --- | --- |
| *S. cerevisiae* | 12 Mb | ~3% | Ty1/Ty3 LTR elements |
| *C. elegans* | 100 Mb | ~12-17% | DNA transposons and tandem repeats |
| *D. melanogaster* | ~140 Mb | ~15-30% | LTR retrotransposons, satellites |
| *A. thaliana* | ~135 Mb | ~20% | Centromeric 178 bp satellite, Gypsy elements |
| *H. sapiens* | ~3.1 Gb | ~50% | LINEs, SINEs, LTR |
| *Z. mays* | ~2.3 Gb | ~85% | LTR retrotransposons |
| *T. aestivum* | ~15 Gb | ~85% | LTR retrotransposons |
| Axolotl | ~32 Gb | Majority of the genome | LTR retrotransposons, with large introns |

Values are approximate and depend on assembly completeness and the annotation method.

#### Distribution Patterns in Chromosomes

- Tandem satellites concentrate at **centromeres and pericentromeres**, while interstitial and subtelomeric blocks also occur.
- LINEs accumulate in **AT-rich, gene-poor regions** and Alus in **GC-rich, gene-rich regions**.
- Younger TE insertions are more frequently polymorphic in populations, while older ones are fixed.
- Repeats can show strand-specific orientation relative to genes, reflecting selection against disruptive insertions.

### Mechanisms of Repeat Expansion, Turnover, and Mutation

| Mechanism | Repeat Types Affected | Outcome |
| --- | --- | --- |
| **Replication slippage** | Micro- and minisatellites | Gain or loss of units |
| **Unequal crossing over** | Tandem arrays, SDs | Array expansion or contraction, deletions and duplications. Drives concerted evolution |
| **Gene conversion** | Tandem arrays, HORs | Sequence homogenization |
| **Rolling-circle replication** | Satellite and rDNA arrays | Rapid expansion through extrachromosomal circles |
| **Break-induced replication (BIR)** | SDs, repeats | Large duplications |
| **Retrotransposition** | LINEs, SINEs, LTR | Dispersed insertions |
| **Transposition (cut-and-paste)** | DNA transposons | Dispersal with excision footprints |
| **Ectopic (non-allelic) homologous recombination** | Dispersed repeats | Deletions, duplications, inversions, translocations |
| **Solo-LTR formation** | LTR retrotransposons | Loss of internal sequence, leaving one LTR |

Genome size results from the balance between expansion (bursts of TE amplification, duplication) and DNA loss (deletion bias, unequal recombination). Lineages with a high rate of deletion keep compact genomes, while those with low deletion rates tolerate accumulation.

### Genome Defense Against Repeats

Cells use layered silencing, because uncontrolled TE activity damages the genome.

| Defense Layer | Mechanism | Targets |
| --- | --- | --- |
| **DNA methylation** | DNMT1, DNMT3A/B, and DNMT3C (in rodent germline) methylate CpGs. Most TE-derived CpGs in somatic cells are methylated | LINEs, Alus, LTR elements |
| **KRAB zinc-finger proteins (KZFPs) and TRIM28/KAP1** | KZFPs recognize specific TE sequences. TRIM28 recruits SETDB1 (H3K9me3), HP1, and NuRD | ERVs and L1 elements. KZFP families co-evolve with TE families (an "arms race") |
| **HUSH complex** (TASOR, MPP8, periphilin) | Recognizes transcribed, intronless, long, AT-rich sequences and recruits SETDB1 | Young L1 elements and other transcribed retroelements |
| **piRNA pathway** | PIWI proteins (MIWI, MILI, MIWI2 in mouse, Piwi, Aub, Ago3 in *Drosophila*) with 24-31 nt piRNAs guide cleavage of TE transcripts and direct co-transcriptional heterochromatin | Germline TEs |
| **siRNA and RNAi** | Dicer-processed small RNAs target repeat transcripts. RNAi-directed heterochromatin in *S. pombe* and plants (RdDM) | Centromeric repeats, TEs |
| **APOBEC3 and other restriction factors** | Cytidine deaminases restrict retrotransposition. SAMHD1, MOV10, TREX1, and ADAR1 also limit retroelements | LINE-1, Alu, ERVs |
| **Chromatin remodelers and histone modifiers** | H3K9me2/3, H4K20me3, and lamina association | Satellites and TEs |

**The ping-pong cycle.** In the *Drosophila* germline, antisense piRNAs loaded on Aub cleave sense TE transcripts, producing sense piRNAs that load on Ago3, which in turn cleave antisense precursor transcripts to generate more antisense piRNAs. This amplifies and adapts the response. The signature is a 10 nt overlap between the 5' ends of paired sense and antisense piRNAs, with U at position 1 of antisense piRNAs and A at position 10 of sense piRNAs.

```mermaid
flowchart TD
    A["piRNA cluster transcript (antisense TE fragments)"] --> B["Primary processing yields antisense piRNAs loaded on Aub"]
    B --> C["Aub cleaves sense TE mRNA"]
    C --> D["Cleavage product becomes sense piRNA, loaded on Ago3"]
    D --> E["Ago3 cleaves antisense cluster transcript"]
    E --> B
    B --> F["Nuclear Piwi directs H3K9me3 at TE loci"]
    C --> G["Post-transcriptional TE mRNA destruction"]
```

When silencing fails, repeats are derepressed. Examples include hypomethylation in cancer, reduced KZFP control in aging cells, and loss of piRNA genes causing male sterility in mouse knockouts.

### Functional Roles and Domestication of Repeats

| Role | Examples |
| --- | --- |
| **Structural chromosome elements** | Centromeric satellite arrays, telomeric repeats, rDNA nucleolar organizers |
| **Regulatory elements** | TEs supply promoters, enhancers, insulators (including CTCF binding sites), and polyadenylation signals. Many species-specific regulatory sequences derive from TEs |
| **Rewiring of gene networks** | ERV-derived LTRs contain binding sites for p53, STAT1, and Oct4/Sox2 in the human genome, and have been proposed to spread regulatory motifs [partly inferred from sequence analyses] |
| **Molecular domestication** | Syncytin (placenta), RAG1/RAG2 (adaptive immunity), *Arc* (retrovirus-like gag, neuronal communication), CENP-B, *PEG10* (a gypsy-derived gene in placenta) |
| **Exonization** | Alu insertions in introns can introduce new exons through cryptic splice sites |
| **Non-coding RNA** | Some lncRNAs contain TE-derived sequences important for function (for example, a role for TE-derived repeats in the XIST A-repeat region) |
| **Innate immune sensing** | Dysregulated repeat RNAs and cDNAs activate cGAS-STING and MDA5 pathways ("viral mimicry"), relevant to autoimmunity and cancer immunotherapy |
| **Early embryo regulation** | MERVL and HERVH LTRs drive transcription programs in totipotent and pluripotent cells |
| **Genome evolution** | Substrates for recombination, rearrangement, and gene family expansion |

Whether a given repeat copy has a selected function is a separate question from whether repeats collectively contribute raw material for function, and most individual copies are probably neutral.

### Repeats and Disease

#### Repeat Expansion Disorders

Unstable microsatellite expansions beyond a threshold cause more than 50 human disorders ("dynamic mutations").

| Disorder | Gene | Repeat | Normal vs Pathogenic (approx.) | Mechanism |
| --- | --- | --- | --- | --- |
| Huntington's disease | *HTT* | CAG (coding, polyglutamine) | ≤26 vs ≥36 | Toxic gain of function protein, somatic expansion |
| Spinocerebellar ataxia 1, 2, 3, 6, 7, 17 | *ATXN1*, *ATXN2*, *ATXN3*, *CACNA1A*, *ATXN7*, *TBP* | CAG (polyglutamine) | Varies by gene | Polyglutamine toxicity |
| Spinal and bulbar muscular atrophy | *AR* | CAG | ≤34 vs ≥38 | Polyglutamine toxicity |
| Fragile X syndrome | *FMR1* | CGG (5' UTR) | ≤44 vs >200 (full mutation) | Promoter methylation, silencing, loss of FMRP |
| FXTAS | *FMR1* | CGG | 55-200 (premutation) | RNA toxicity |
| Myotonic dystrophy 1 | *DMPK* | CTG (3' UTR) | ≤34 vs ≥50 | Toxic RNA sequesters MBNL, alters splicing |
| Myotonic dystrophy 2 | *CNBP* | CCTG (intron) | <30 vs up to thousands | Toxic RNA |
| Friedreich ataxia | *FXN* | GAA (intron) | ≤33 vs ≥66 | Heterochromatin formation, reduced frataxin |
| *C9orf72* ALS/FTD | *C9orf72* | GGGGCC (intron) | ≤23 vs hundreds to thousands | RNA foci, dipeptide repeat proteins, haploinsufficiency |
| CANVAS | *RFC1* | AAGGG (intron, biallelic) | Biallelic expansions | Loss of function mechanism under study |

Pathogenic expansions often show **anticipation**, in which successive generations have earlier onset and longer repeats, and **somatic instability** that continues expanding repeats in postmitotic neurons over a lifetime. Repeat instability involves mismatch repair proteins (MSH3, FAN1, PMS1), and genetic modifiers of onset in Huntington's disease map to these DNA repair genes. Thresholds shown are approximate and vary by source and by phase of the allele.

#### Other Repeat-Related Pathology

| Category | Examples |
| --- | --- |
| **TE insertional mutagenesis** | De novo L1 and Alu insertions cause rare cases of hemophilia A, neurofibromatosis, cystic fibrosis, and other disorders. Over 120 disease-causing insertions are catalogued [approximate] |
| **Repeat-mediated rearrangement** | NAHR between SDs or Alu elements causes deletions and duplications (including *BRCA1* Alu-mediated deletions and exon rearrangements) |
| **Cancer** | Somatic L1 retrotransposition in colorectal, lung, and esophageal tumors. Widespread repeat hypomethylation. MSI in mismatch repair-deficient tumors |
| **Satellite hypomethylation** | ICF syndrome (DNMT3B mutations) causes pericentromeric hypomethylation, chromosome instability, and immunodeficiency |
| **Autoimmunity and neuroinflammation** | Aicardi-Goutières syndrome (TREX1, SAMHD1, ADAR mutations) shows interferon responses to endogenous nucleic acids, including retroelement products |
| **Aging** | Increased TE expression and repeat instability are reported in senescent cells and tissues [causal contribution under investigation] |
| **FSHD** | Contraction of the D4Z4 macrosatellite on 4q35 causes hypomethylation and ectopic *DUX4* expression |

### Analysis Methods and Workflows

#### Detection and Annotation

| Task | Approach and Tools |
| --- | --- |
| De novo repeat library construction | RepeatModeler2, EDTA (plants), RepeatScout |
| Genome-wide masking and classification | RepeatMasker with Dfam or RepBase libraries, Tandem Repeats Finder (TRF) |
| LTR element detection | LTR_FINDER, LTRharvest, LTR_retriever |
| Satellite and HOR analysis | HiCAT, Satellite Repeat Finder, StainedGlass (identity dot plots) |
| STR genotyping from short reads | HipSTR, GangSTR, ExpansionHunter |
| STR genotyping from long reads | TRGT (PacBio HiFi), STRique (nanopore) |
| TE insertion polymorphism | MELT, TEMP2, xTea, TLDR (long read) |
| Copy number of high-copy repeats | k-mer counting, read depth, droplet digital PCR |
| Transcribed repeats | TEtranscripts, SQuIRE, Telescope (multi-mapping aware) |
| Epigenomic analysis of repeats | ChIP-seq, CUT&RUN, bisulfite or methylation calling from nanopore with multi-mapping strategies |
| Experimental detection | FISH, Southern blot, Cot analysis, PCR with repeat-flanking primers |

```bash
# Build a de novo repeat library and mask the genome
BuildDatabase -name mygenome -engine ncbi genome.fa
RepeatModeler -database mygenome -threads 16 -LTRStruct
RepeatMasker -lib mygenome-families.fa -pa 8 -xsmall -gff -dir rm_out genome.fa

# Summarize repeat content from the RepeatMasker output
buildSummary.pl -species human -useAbsoluteGenomeSize rm_out/genome.fa.out > repeat_summary.txt

# Tandem Repeats Finder (match, mismatch, indel, PM, PI, minscore, maxperiod)
trf genome.fa 2 7 7 80 10 50 500 -f -d -m -h

# Genotype STRs at known loci from short reads
ExpansionHunter --reads sample.bam --reference ref.fa \
  --variant-catalog catalog.json --output-prefix sample_eh
```

Tool names and command-line options may vary by version and installation.

#### Why Repeats Complicate Genomics

- **Assembly collapse.** Repeats longer than the read length cause ambiguous overlaps and collapsed or fragmented contigs. Long reads (PacBio HiFi at about 15-20 kb, Oxford Nanopore at tens of kb to over 100 kb in ultra-long runs) resolve most repeats, and the T2T-CHM13 assembly used these methods to close all human gaps.
- **Multi-mapping reads.** Short reads from repeats map to many locations, so a fixed uniqueness threshold discards them and biases coverage, while random assignment inflates false positives. Mappability tracks, unique k-mers, and multi-mapping aware tools are used.
- **Read-depth artifacts.** Copy-number analysis in repeats depends on correct reference representation.
- **Reference bias.** A single linear reference misrepresents structural variation in satellite arrays and SDs, motivating pangenome graph references.

#### Workflow

```mermaid
flowchart TD
    A["Assemble genome with long reads (HiFi, ONT, Hi-C scaffolding)"] --> B["Build de novo repeat library (RepeatModeler2, EDTA)"]
    B --> C["Classify families, curate consensus sequences"]
    C --> D["Soft-mask genome (RepeatMasker, TRF)"]
    D --> E["Annotate tandem arrays, satellites, HORs"]
    D --> F["Gene annotation on masked genome"]
    E --> G["Estimate family age and divergence landscape"]
    D --> H["Population-level TE and STR genotyping"]
    G --> I["Interpret expansion history and function"]
    H --> I
```

#### Divergence Landscapes

A **Kimura divergence landscape** plots the proportion of the genome occupied by each repeat family against the divergence of its copies from the family consensus. Young families show peaks at low divergence (recent activity), and old families show peaks at high divergence. Bursts appear as peaks, so the landscape is a compact summary of a genome's TE history. Divergence is corrected for CpG hypermutability.

**Example: Microsatellite Detection and Mutation Simulation**

```python
import re
import random

def find_microsatellites(seq, min_unit=1, max_unit=6, min_copies=4):
    """Find perfect tandem repeats; returns (start, unit, copies)."""
    hits = []
    covered = set()
    for unit_len in range(min_unit, max_unit + 1):
        pattern = re.compile(r"(.{%d}?)\1{%d,}" % (unit_len, min_copies - 1))
        for m in pattern.finditer(seq):
            unit = m.group(1)
            if len(set(unit)) == 1 and unit_len > 1:
                continue  # skip homopolymers counted as longer units
            span = range(m.start(), m.end())
            if any(p in covered for p in span):
                continue
            covered.update(span)
            hits.append((m.start(), unit, len(m.group(0)) // unit_len))
    return sorted(hits)

seq = "GCTAGCACACACACACAGGTTTTTTTTGATCGATCGATCGATCGATCGCCAGCAGCAGCAGCAGAT"
for start, unit, n in find_microsatellites(seq):
    print(f"pos {start:>2}: ({unit})n  copies={n}  length={len(unit) * n} bp")

# Simple stepwise mutation model for a CAG repeat lineage
random.seed(1)
n_repeats, mu = 20, 0.02
trajectory = [n_repeats]
for _ in range(200):
    if random.random() < mu:
        n_repeats = max(1, n_repeats + random.choice([-1, 1]))
    trajectory.append(n_repeats)
print("final repeat count after 200 generations:", trajectory[-1])
```

**Output**



```
pos  9: (CA)n  copies=5  length=10 bp
pos 21: (T)n  copies=8  length=8 bp
pos 29: (GATC)n  copies=5  length=20 bp
pos 49: (CAG)n  copies=5  length=15 bp
final repeat count after 200 generations: 20
```

The detection output follows from the regular expression applied to the toy sequence. The simulated trajectory is stochastic and depends on the random seed and Python version, so the final count may differ in other environments. Real analysis uses dedicated tools that tolerate interruptions and imperfect repeats.

**Example: Repeat Content and Age Estimation**

```python
# Hypothetical repeat annotation summary for a 3.1 Gb genome
families = {
    "LINE":  {"mb": 620, "mean_div": 0.14},
    "SINE":  {"mb": 400, "mean_div": 0.10},
    "LTR":   {"mb": 250, "mean_div": 0.17},
    "DNA":   {"mb": 95,  "mean_div": 0.20},
    "Satellite": {"mb": 190, "mean_div": 0.05},
}
genome_mb = 3100
neutral_rate = 2.2e-9   # substitutions per site per year (assumed)

total = 0
print(f"{'class':10s} {'Mb':>5s} {'% genome':>9s} {'age (Myr)':>10s}")
for name, d in families.items():
    total += d["mb"]
    age_myr = d["mean_div"] / (2 * neutral_rate) / 1e6
    print(f"{name:10s} {d['mb']:>5d} {100 * d['mb'] / genome_mb:>8.1f}% {age_myr:>10.1f}")
print(f"Total repeats: {total} Mb = {100 * total / genome_mb:.1f}% of genome")
```

**Output**



```
class         Mb  % genome  age (Myr)
LINE         620      20.0       31.8
SINE         400      12.9       22.7
LTR          250       8.1       38.6
DNA           95       3.1       45.5
Satellite    190       6.1       11.4
Total repeats: 1555 = 50.2% of genome
```

The input values are invented to resemble the approximate proportions of a mammalian genome, and the age column uses the simple divergence-to-age conversion with an assumed uniform neutral rate. Real dating applies family-specific consensus sequences, CpG correction, and calibration to known divergence times.

### Evolutionary Dynamics

| Concept | Description |
| --- | --- |
| **Concerted evolution** | Repeat copies within an array or family evolve together through unequal crossing over and gene conversion, so copies within a species resemble each other more than they resemble orthologs in other species |
| **Birth-and-death evolution** | Gene or repeat copies are gained by duplication and lost by deletion or pseudogenization, as in some gene families |
| **Selfish DNA** | TEs proliferate because replication within the genome confers a transmission advantage, regardless of host benefit |
| **TE life cycle** | Invasion (often via horizontal transfer), burst of amplification, silencing by host defenses, decay by mutation and deletion, and eventual extinction, unless re-invaded |
| **Host-TE arms race** | KZFPs, piRNA clusters, and restriction factors co-evolve with TE sequences, with positive selection on KZFP zinc-finger arrays |
| **Horizontal transfer of TEs** | TEs can move between species, documented for DNA transposons and LTR elements (for example the *P* element invasion of *D. melanogaster* in the 20th century) |
| **Species-specific repeat landscapes** | Different lineages have distinct dominant TE classes and satellite families, reflecting stochastic invasion and loss |

Population-genetic theory predicts that insertions with weak deleterious effects can persist in species with small effective population size ($N_e$) when $|N_e s| \ll 1$, linking repeat accumulation to the **mutational hazard hypothesis** for genome size [debated as a general explanation].

### Common Misconceptions and Pitfalls

- **"Repetitive DNA is junk."** Repeats include essential structural elements (centromeres, telomeres, rDNA), a large reservoir of regulatory elements, and domesticated genes. Most individual TE copies, however, are probably neutral or mildly deleterious. Both extremes oversimplify.
- **"Repeats are one category."** Tandem repeats and interspersed repeats differ in origin, evolution, and effect. Satellite arrays, microsatellites, and TEs follow different mutational rules.
- **"Short tandem repeats are only a disease issue."** Most STRs are tolerated and polymorphic, and some contribute to normal regulatory variation of gene expression.
- **"All repeats are heterochromatic and silent."** Active centromeric cores, rDNA copies, and many TE-derived enhancers are transcriptionally or functionally active.
- **"The human reference contains all repeats."** Earlier references had gaps at centromeres, acrocentric short arms, and SDs. T2T assemblies closed these gaps, but the diversity of repeat arrays among individuals remains only partly characterized.
- **"Percent identity equals age."** Divergence depends on the substitution rate, which differs by lineage, CpG content, and genomic region. Dating is approximate.
- **"Retrotransposition only happens in germ cells."** L1 activity occurs in early embryos, neurons, and many tumors.
- **Annotation dependence.** Reported repeat fractions depend on library version, thresholds, and assembly completeness, so numbers from different studies are not directly comparable.

**Conclusion**

Repetitive DNA comprises tandem arrays (satellites, minisatellites, microsatellites) and interspersed copies derived from transposable elements, plus duplication-derived segments. Repeats account for most of the variation in eukaryotic genome size, form the structural basis of centromeres, telomeres, and nucleolar organizers, and supply regulatory elements and domesticated genes that shape evolution. They also drive genome instability through expansion disorders, insertional mutagenesis, and ectopic recombination, so hosts maintain layered defenses of DNA methylation, histone methylation, KZFPs, HUSH, and piRNAs. Long-read sequencing, T2T assemblies, and pangenome references are now making it possible to study repeats at base-pair resolution across individuals and species.

**Related Topics**

- Transposable element classification, mobilization mechanisms, and genome defense
- LINE-1 retrotransposition and target-primed reverse transcription
- Centromere satellite arrays, HORs, and centromere drive
- Telomeres and telomere-associated repeats
- Trinucleotide repeat expansion disorders and somatic instability
- Microsatellite instability and mismatch repair deficiency
- Segmental duplications and genomic disorders
- piRNA pathway and the ping-pong cycle
- KRAB zinc-finger proteins and TRIM28-mediated silencing
- Endogenous retroviruses and molecular domestication
- Genome size evolution and the C-value enigma
- Long-read sequencing, T2T assemblies, and pangenome graphs
- Forensic STR profiling and DNA fingerprinting