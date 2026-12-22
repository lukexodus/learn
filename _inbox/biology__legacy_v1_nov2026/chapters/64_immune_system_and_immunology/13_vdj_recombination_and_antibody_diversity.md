## VDJ Recombination and Antibody Diversity


### Overview

**V(D)J recombination** is a programmed, site-specific DNA rearrangement. It assembles the exons that encode the antigen-binding variable regions of immunoglobulins (antibodies, the B cell receptor) and T-cell receptors from separate germline gene segments: **V** (variable), **D** (diversity) and **J** (joining). Because the genome cannot hold a separate gene for every antigen specificity, the immune system uses this somatic process to build a very large repertoire from a limited set of inherited segments.

**Foundations refresher**

- An **antibody** is a heterotetramer of two heavy chains and two light chains (κ or λ). Each chain has an N-terminal **variable (V) domain** that includes three hypervariable **complementarity-determining regions (CDR1–CDR3)** and a **constant (C) region**.
- The **heavy chain** variable domain is encoded by V, D and J segments. The **light chain** variable domain is encoded by V and J segments only.
- **CDR3** spans the junction of the joined segments and is the most diverse region. In the heavy chain it falls at the V–D–J junctions.
- **B cell development** proceeds from hematopoietic stem cells through pro-B, pre-B and immature B stages to a mature naive B cell. Rearrangement of Ig genes takes place in the bone marrow before any contact with foreign antigen.

**Historical milestones**

| Year | Contribution |
| --- | --- |
| 1965 | Dreyer and Bennett proposed that variable and constant regions are encoded by separate genes joined at the DNA level. |
| 1976 | Hozumi and Tonegawa showed that Ig gene segments are rearranged in B cells. Tonegawa received the 1987 Nobel Prize in Physiology or Medicine. |
| 1989–1990 | Schatz, Oettinger and Baltimore identified the **recombination-activating genes RAG1 and RAG2**. |
| 1990s–2000s | The non-homologous end joining (NHEJ) factors required for joining were identified, together with immunodeficiencies caused by their loss (for example Artemis and DNA ligase IV). |
| 2010s–present | Structures of the RAG complexes, models of chromatin loop extrusion in locus regulation, and high-throughput repertoire sequencing. |

### Germline Organization of the Immunoglobulin Loci

The numbers below are approximate. They depend on database version, haplotype and individual (copy number variation and allelic polymorphism are common), and only functional segments contribute to the expressed repertoire.

| Locus (human) | Chromosome | V segments | D segments | J segments | Constant genes |
| --- | --- | --- | --- | --- | --- |
| **IGH** (heavy) | 14q32.33 | More than 100 in total, about 40–50 functional | 27 total, about 23 functional | 9 total, 6 functional | 9 functional (Cμ, Cδ, Cγ3, Cγ1, Cα1, Cγ2, Cγ4, Cε, Cα2) |
| **IGK** (κ light) | 2p11.2 | About 76 total, about 35–40 functional (proximal and distal clusters) | None | 5 | 1 (Cκ) |
| **IGL** (λ light) | 22q11.2 | About 70–75 total, about 30–33 functional | None | J–C pairs, about 4 functional | Several Cλ genes (4–5 functional) |

- **Mouse** loci are on chromosome 12 (Igh), 6 (Igk) and 16 (Igl). The mouse has a larger number of functional V genes for heavy and κ chains, and λ chains make up only about 5% of mouse light chains, compared with about 40% in humans.
- **Gene nomenclature (IMGT):** names such as `IGHV3-23*01`, `IGHD3-10*01` and `IGHJ4*02` give the locus and segment type (IGHV, IGHD, IGHJ, IGKV, IGLV), the subgroup and gene number, and the allele after the asterisk. Functionality is labeled F (functional), ORF (open reading frame) or P (pseudogene).
- **Non-random usage:** gene segments are not used equally. Certain V genes (for example IGHV3-23 and IGHV1-69) are common in many repertoires, reflecting position in the locus, recombination efficiency and antigen selection.

### Recombination Signal Sequences and the 12/23 Rule

Each rearranging segment is flanked by **recombination signal sequences (RSSs)**, which direct RAG proteins to cut at the right place.

- **Structure:** a conserved **heptamer** (consensus `CACAGTG`) adjacent to the coding segment, a **spacer** of either **12 or 23 base pairs** (±1), and a conserved **nonamer** (consensus `ACAAAAACC`).
- **12/23 rule:** recombination occurs only between a segment flanked by a 12-bp spacer RSS and one flanked by a 23-bp spacer RSS.
- **Beyond-12/23 restriction:** in the heavy chain, direct V–J joining and D–D joining are suppressed even though some of these pairs satisfy the 12/23 rule. This restriction helps enforce the order D to J first, then V to DJ.

| Locus | V RSS | D RSS | J RSS |
| --- | --- | --- | --- |
| **IGH** | 23 | 12 on both sides | 23 |
| **IGK** | 12 | None | 23 |
| **IGL** | 23 | None | 12 |

- **Orientation:** if the two segments are in the same transcriptional orientation, joining **deletes** the intervening DNA as a **signal-joint excision circle**. If they are in opposite orientations, joining **inverts** the intervening DNA, which is retained in the chromosome. Most heavy-chain joining is deletional, but inversional events do occur, notably in the κ locus (where a cluster of V genes is in inverted orientation).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 350" width="780" height="350" font-family="Arial, sans-serif" font-size="12">

<rect width="780" height="350" fill="`#ffffff`" />

<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Heavy Chain V(D)J Recombination Steps (svg_diagram)</text>

<text x="30" y="50" font-weight="bold">1. Germline configuration (IGH locus)</text>

<line x1="20" y1="70" x2="640" y2="70" stroke="#999" stroke-width="1" />

<rect x="30" y="57" width="44" height="26" fill="`#90caf9`" stroke="`#1565c0`" />

<text x="52" y="74" text-anchor="middle">V1</text>

<polygon points="78,64 86,70 78,76" fill="#333" />

<rect x="96" y="57" width="44" height="26" fill="`#90caf9`" stroke="`#1565c0`" />

<text x="118" y="74" text-anchor="middle">V2</text>

<polygon points="144,64 152,70 144,76" fill="#333" />

<text x="168" y="75">...</text>

<rect x="190" y="57" width="44" height="26" fill="`#90caf9`" stroke="`#1565c0`" />

<text x="212" y="74" text-anchor="middle">Vn</text>

<polygon points="238,64 246,70 238,76" fill="#333" />

<polygon points="258,64 266,70 258,76" fill="`#ffffff`" stroke="#333" />

<rect x="270" y="57" width="34" height="26" fill="`#a5d6a7`" stroke="`#2e7d32`" />

<text x="287" y="74" text-anchor="middle">D1</text>

<polygon points="316,64 308,70 316,76" fill="`#ffffff`" stroke="#333" />

<polygon points="324,64 332,70 324,76" fill="`#ffffff`" stroke="#333" />

<rect x="336" y="57" width="34" height="26" fill="`#a5d6a7`" stroke="`#2e7d32`" />

<text x="353" y="74" text-anchor="middle">D2</text>

<polygon points="382,64 374,70 382,76" fill="`#ffffff`" stroke="#333" />

<polygon points="398,64 406,70 398,76" fill="#333" />

<rect x="410" y="57" width="34" height="26" fill="`#ffe08a`" stroke="`#b08900`" />

<text x="427" y="74" text-anchor="middle">J1</text>

<text x="458" y="75">...</text>

<polygon points="488,64 496,70 488,76" fill="#333" />

<rect x="500" y="57" width="34" height="26" fill="`#ffe08a`" stroke="`#b08900`" />

<text x="517" y="74" text-anchor="middle">J6</text>

<rect x="556" y="57" width="70" height="26" fill="`#cfcfcf`" stroke="#555" />

<text x="591" y="74" text-anchor="middle">Cμ</text>

<text x="30" y="150" font-weight="bold">2. D to J joining (D1 joined to J2)</text>

<line x1="20" y1="170" x2="640" y2="170" stroke="#999" stroke-width="1" />

<rect x="30" y="157" width="44" height="26" fill="`#90caf9`" stroke="`#1565c0`" />

<text x="52" y="174" text-anchor="middle">V1</text>

<polygon points="78,164 86,170 78,176" fill="#333" />

<rect x="96" y="157" width="44" height="26" fill="`#90caf9`" stroke="`#1565c0`" />

<text x="118" y="174" text-anchor="middle">V2</text>

<polygon points="144,164 152,170 144,176" fill="#333" />

<text x="168" y="175">...</text>

<rect x="190" y="157" width="44" height="26" fill="`#90caf9`" stroke="`#1565c0`" />

<text x="212" y="174" text-anchor="middle">Vn</text>

<polygon points="238,164 246,170 238,176" fill="#333" />

<polygon points="258,164 266,170 258,176" fill="`#ffffff`" stroke="#333" />

<rect x="270" y="157" width="64" height="26" fill="`#b388eb`" stroke="`#5a189a`" />

<text x="302" y="174" text-anchor="middle">D-J</text>

<polygon points="350,164 358,170 350,176" fill="#333" />

<rect x="362" y="157" width="34" height="26" fill="`#ffe08a`" stroke="`#b08900`" />

<text x="379" y="174" text-anchor="middle">J3</text>

<text x="410" y="175">...</text>

<polygon points="440,164 448,170 440,176" fill="#333" />

<rect x="452" y="157" width="34" height="26" fill="`#ffe08a`" stroke="`#b08900`" />

<text x="469" y="174" text-anchor="middle">J6</text>

<rect x="508" y="157" width="70" height="26" fill="`#cfcfcf`" stroke="#555" />

<text x="543" y="174" text-anchor="middle">Cμ</text>

<text x="592" y="166" font-size="11" fill="#555">D2, J1 and the DNA between</text>

<text x="592" y="181" font-size="11" fill="#555">are lost as an excision circle</text>

<text x="30" y="250" font-weight="bold">3. V to DJ joining (V2 joined to the DJ unit)</text>

<line x1="20" y1="270" x2="640" y2="270" stroke="#999" stroke-width="1" />

<rect x="30" y="257" width="44" height="26" fill="`#90caf9`" stroke="`#1565c0`" />

<text x="52" y="274" text-anchor="middle">V1</text>

<polygon points="78,264 86,270 78,276" fill="#333" />

<rect x="110" y="257" width="110" height="26" fill="`#7b2cbf`" stroke="`#3c096c`" />

<text x="165" y="274" text-anchor="middle" fill="`#ffffff`">V-D-J</text>

<polygon points="236,264 244,270 236,276" fill="#333" />

<rect x="248" y="257" width="34" height="26" fill="`#ffe08a`" stroke="`#b08900`" />

<text x="265" y="274" text-anchor="middle">J3</text>

<text x="296" y="275">...</text>

<polygon points="322,264 330,270 322,276" fill="#333" />

<rect x="334" y="257" width="34" height="26" fill="`#ffe08a`" stroke="`#b08900`" />

<text x="351" y="274" text-anchor="middle">J6</text>

<rect x="390" y="257" width="70" height="26" fill="`#cfcfcf`" stroke="#555" />

<text x="425" y="274" text-anchor="middle">Cμ</text>

<text x="480" y="266" font-size="11" fill="#555">Vn and other V segments between</text>

<text x="480" y="281" font-size="11" fill="#555">V2 and the DJ unit are excised</text>

<polygon points="30,304 38,310 30,316" fill="#333" />

<text x="44" y="314" font-size="11">23-bp spacer RSS</text>

<polygon points="170,304 178,310 170,316" fill="`#ffffff`" stroke="#333" />

<text x="184" y="314" font-size="11">12-bp spacer RSS</text>

<text x="390" y="338" text-anchor="middle" font-size="11" fill="#555">RSS pairs must be 12 + 23 (the 12/23 rule). A further restriction favors D-J joining before V to DJ.</text>

</svg>

### Molecular Mechanism

#### Steps of Cleavage and Joining

```mermaid
flowchart TD
    A["RAG1/RAG2 with HMGB1 bind one RSS (12 or 23)"] --> B["Capture of the partner RSS: synaptic complex obeying the 12/23 rule"]
    B --> C["Nick at the 5' end of the heptamer, leaving a 3'-OH on the coding flank"]
    C --> D["Hairpin formation on coding ends; blunt, 5'-phosphorylated signal ends"]
    D --> E["Ku70/Ku80 and DNA-PKcs bind the ends; Artemis opens the hairpins"]
    E --> F["Exonuclease trimming, P and N nucleotides (TdT), gap filling by Pol mu and Pol lambda"]
    F --> G["XRCC4, XLF and DNA ligase IV seal the coding joint; signal ends form a precise signal joint"]
```

1. **Recognition and synapsis:** the **RAG1/RAG2** complex (assisted by the high-mobility-group protein **HMGB1/2**) binds an RSS and then captures a partner RSS, forming a paired complex.
2. **Nicking:** RAG1 (the catalytic subunit) introduces a single-strand nick between the coding segment and the heptamer.
3. **Hairpin formation:** the free 3′-OH attacks the opposite strand (transesterification), producing a **hairpin-sealed coding end** and a **blunt, 5′-phosphorylated signal end**.
4. **End processing:** the coding hairpins are opened by **Artemis** (activated by **DNA-PKcs**). Asymmetric opening leaves a short single-strand overhang, which becomes palindromic **P nucleotides** after fill-in.
5. **Diversification of the junction:** exonucleases remove nucleotides, and **terminal deoxynucleotidyl transferase (TdT)** adds random non-templated **N nucleotides**.
6. **Repair:** the classical **NHEJ** pathway completes joining. **Signal ends** are usually joined precisely into the signal joint (which is typically lost with the excised circle), while the **coding joint** is imprecise by design.

#### Key Proteins

| Protein | Function | Deficiency or relevance |
| --- | --- | --- |
| **RAG1** | Catalytic core and RSS recognition (with RAG2) | Complete loss causes T–B–NK+ SCID. Hypomorphic mutations can cause Omenn syndrome or other leaky phenotypes. |
| **RAG2** | Cofactor required for cleavage. Its C-terminal PHD finger reads histone H3 trimethylated at lysine 4 (H3K4me3). It is degraded at the G1–S transition. | Same spectrum of phenotypes as RAG1 deficiency |
| **HMGB1/2** | DNA-bending proteins that facilitate RSS binding and synapsis | Required for efficient cleavage in vitro |
| **Ku70/Ku80** | Bind broken DNA ends, recruit NHEJ factors | Essential for NHEJ |
| **DNA-PKcs** | Kinase activated by Ku-bound DNA ends, activates Artemis | Loss causes severe combined immunodeficiency in mice (*scid*) |
| **Artemis (DCLRE1C)** | Endonuclease that opens hairpins | Causes radiosensitive T–B–NK+ SCID in humans |
| **TdT (DNTT)** | Template-independent addition of N nucleotides | Reduced N additions and shorter CDR3 in deficient mice. Expression is limited mainly to early lymphocyte stages. |
| **Pol μ and Pol λ** | Gap-filling polymerases | Fine-tune junction structure |
| **XRCC4, XLF (Cernunnos), PAXX, DNA ligase IV** | Ligation complex | Defects cause radiosensitive immunodeficiency, often with microcephaly and developmental defects |
| **ATM** | Kinase in the DNA damage response. It stabilizes the post-cleavage complex and helps prevent aberrant joining. | Ataxia-telangiectasia: immunodeficiency and increased lymphoid malignancy risk |

### Junctional Diversity

Junctional diversity is generated at the coding joints and is the major source of diversity in CDR3.

- **Nucleotide loss:** exonuclease trimming removes a variable number of nucleotides from each coding end.
- **P nucleotides:** short palindromic additions from asymmetric hairpin opening.
- **N nucleotides:** random additions by TdT. Heavy-chain junctions typically contain more N additions than light-chain junctions, because TdT expression decreases by the time light-chain genes rearrange. Fetal and neonatal repertoires have fewer N additions and shorter CDR3 regions.
- **Microhomology:** in the absence of TdT, short sequence homologies at the ends are more often used to align the joint.
- **D segment variability:** a D segment can be used in more than one reading frame, can be inverted, and is often trimmed at both ends. Multiple D segments occasionally join to each other.

**Reading frame and productive rearrangement**

- The V, D and J segments must be joined so that the resulting exon is **in frame** with the constant region. Because junctional processing adds or removes nucleotides at random, only about **one in three** rearrangements is in frame.
- Out-of-frame (nonproductive) transcripts are degraded by nonsense-mediated mRNA decay, and the cell can attempt rearrangement on the other allele.
- The probability that at least one of two alleles produces a productive heavy chain, if each independently has a one-in-three chance, is

$$P_{\text{heavy}} = 1 - \left(\frac{2}{3}\right)^{2} = \frac{5}{9} \approx 0.56$$

This is a simplified estimate that treats each allele as having a single, independent attempt.

**CDR3 properties**

- The IMGT definition of CDR3 excludes the conserved cysteine at its start and the conserved tryptophan (heavy chain) or phenylalanine (light chain) at its end.
- Human heavy-chain CDR3 length in the naive repertoire is typically around 12–16 amino acids but varies widely (approximate and dataset dependent). Light-chain CDR3 is more constrained, with nine residues common in κ chains.
- Some antibodies (for example certain broadly neutralizing antibodies and the "ultralong" CDR3 of cattle antibodies) use unusually long CDR3 loops that reach recessed epitopes.

### Order and Regulation During B Cell Development

```mermaid
flowchart TD
    A["Hematopoietic progenitor"] --> B["Pro-B cell: IGH D to J, then V to DJ (RAG1/RAG2, TdT)"]
    B --> C{"Productive mu heavy chain?"}
    C -- "No: try second IGH allele" --> B
    C -- "Yes" --> D["Pre-B cell: pre-BCR with surrogate light chain; allelic exclusion; proliferation"]
    D --> E["Small pre-B cell: IGK V to J rearrangement, then IGL if needed"]
    E --> F{"Productive light chain?"}
    F -- "No: other kappa allele, then lambda" --> E
    F -- "Yes" --> G["Immature B cell: surface IgM"]
    G --> H{"Self-reactive?"}
    H -- "Yes: receptor editing" --> E
    H -- "Yes: deletion or anergy" --> I["Eliminated or silenced"]
    H -- "No" --> J["Mature naive B cell: IgM and IgD"]
```

#### Stage-Specific Order

- **Pro-B:** D to J joining occurs on both IGH alleles, then V to DJ joining. A productive μ heavy chain pairs with the **surrogate light chain** (VpreB and λ5) and Igα/Igβ to form the **pre-B cell receptor**.
- **Pre-BCR signaling** drives proliferation, down-regulates RAG expression and heavy-chain rearrangement (feedback that enforces **allelic exclusion**), and prepares the locus for light chain rearrangement.
- **Pre-B (small):** the κ locus rearranges first. If this fails or the result is self-reactive, rearrangement continues on the other κ allele and then at λ. A rearrangement of the **kappa deleting element (Kde)** can remove the Cκ region, which contributes to λ usage in cells that fail κ. Because several Vκ–Jκ attempts can occur on one allele, the true chance of producing a productive light chain is higher than a single-attempt model suggests.
- **Immature B:** surface IgM is tested for self-reactivity (see central tolerance).

#### Accessibility, Chromatin and Cell Cycle

- **Lineage and stage specificity:** RAG1/RAG2 are expressed only in developing lymphocytes. Within these cells, the heavy-chain locus is opened at the pro-B stage and light-chain loci at the pre-B stage. This depends on **germline transcription**, histone modifications such as H3K4me3 and acetylation, DNA demethylation and enhancers (for example the intronic Eμ and the 3′ regulatory region for IGH, and Eκ for κ).
- **Transcription factors:** E2A, EBF1, PAX5, IKAROS, YY1 and, for the light chain, IRF4 and IRF8 contribute to accessibility and to bringing distant V genes close to D–J segments.
- **Locus contraction:** the large IGH locus is folded in pro-B cells so that distal V genes can approach the DJ region. Models based on **CTCF-bound elements and cohesin-mediated loop extrusion**, in which RAG scans chromatin within a loop domain, are an active area of research, and the details are still debated.
- **Cell cycle control:** RAG2 is phosphorylated and degraded at the G1–S transition, so RAG activity is restricted to G0/G1. This reduces the risk of breaks being repaired by pathways that favor translocations.

#### Allelic and Isotypic Exclusion

- **Allelic exclusion:** a B cell expresses a heavy chain from only one of its two IGH alleles, and a light chain from only one allele. Feedback from the pre-BCR, together with the low efficiency of rearrangement, produces this monoallelic outcome in most cells.
- **Isotypic exclusion:** a B cell expresses either κ or λ, not both.
- Together these ensure each B cell expresses a **single antigen specificity**, which is the basis of clonal selection.

#### Receptor Editing

- If an immature B cell recognizes self-antigen strongly, it can resume RAG expression and **replace its light chain** by secondary rearrangement, using upstream V and downstream J segments on the same allele or switching to the other κ allele or λ. A substantial fraction of immature B cells is thought to undergo editing (estimates vary, roughly 20–50% in some studies).
- This rescues cells that would otherwise be eliminated, and contributes to diversity as well as tolerance.
- Heavy-chain replacement through cryptic RSS sites in V genes ("VH replacement") also occurs but is much rarer.

### Sources of Antibody Diversity

| Source | When and where | Contribution |
| --- | --- | --- |
| **Multiple germline segments** | Inherited | Tens of V, D and J segments per locus |
| **Combinatorial V(D)J joining** | Pro-B and pre-B cells | Roughly $10^3$ heavy-chain and $10^2$ light-chain combinations from functional segments (approximate) |
| **Combinatorial heavy–light pairing** | Pre-B and immature B cells | Multiplies heavy and light combinations (about $10^6$ in the simple estimate) |
| **Junctional diversity** (exonuclease loss, P and N nucleotides) | During joining | Multiplies the combinatorial number by several orders of magnitude (approximate) |
| **Receptor editing** | Immature B cells | Alternative light chains for self-reactive cells |
| **Somatic hypermutation (SHM)** | Germinal centers, after antigen | Point mutations at about $10^{-3}$ per base pair per division (approximate) |
| **Gene conversion** | Chicken, rabbit and some other species | Templated insertion of pseudogene sequence into the V region |
| **Class switch recombination** | Germinal centers | Changes constant region only, not specificity |

**Combinatorial estimate (simplified)**

$$N_{\text{comb}} = (N_{V_H}N_{D}N_{J_H}) \times (N_{V_\kappa}N_{J_\kappa} + N_{V_\lambda}N_{J_\lambda})$$

With about 40 functional VH, 23 D, 6 JH, 35 Vκ, 5 Jκ, 30 Vλ and 4 Jλ: heavy = 5,520, light = 175 + 120 = 295, total ≈ $1.6\times10^6$.

**Total repertoire:** adding junctional diversity and somatic hypermutation, the *potential* repertoire is commonly quoted as exceeding $10^{11}$ and some estimates are far higher. The number of distinct antibodies present in a person at one time is much smaller and is limited by the number of B cells, with estimates ranging widely from roughly $10^{9}$ to $10^{12}$ depending on the method [approximate, estimates vary].

### Diversification After Recombination

- **Somatic hypermutation:** after antigen exposure, **activation-induced cytidine deaminase (AID)** introduces mutations in the rearranged V region of germinal center B cells. Selection for affinity produces **affinity maturation**.
- **Class switch recombination (CSR):** AID-induced breaks in switch regions upstream of constant genes allow the rearranged VDJ exon to be joined to Cγ, Cα or Cε, changing effector function without altering specificity.
- **Gene conversion** (chicken, rabbit): a small number of rearranged V genes are diversified by templated copying from upstream pseudogenes, mainly in specialized organs (the bursa of Fabricius in chickens, appendix in rabbits).

### Comparison with the T-Cell Receptor

The same RAG-dependent machinery rearranges T-cell receptor (TCR) genes in the thymus.

| Feature | B cell receptor (Ig) | T-cell receptor (αβ) |
| --- | --- | --- |
| Loci (human) | IGH 14q32, IGK 2p11, IGL 22q11 | TRA/TRD 14q11, TRB 7q34, TRG 7p14 |
| Chains with D segments | Heavy chain | β chain (and δ chain) |
| V-J only chains | κ and λ | α chain (and γ chain) |
| RAG and NHEJ | Yes | Yes |
| Somatic hypermutation | Yes (germinal centers) | No |
| Class switching | Yes | No |
| Source of CDR3 diversity | Junctional diversity plus SHM | Junctional diversity only |
| Recognition | Native antigen (3D shape) | Peptide–MHC |

Because TCRs do not undergo somatic hypermutation, their diversity arises entirely from rearrangement and junctional processing, with the β-chain and δ-chain CDR3 loops being the most diverse. The TRD locus lies within the TRA locus, so TRA rearrangement deletes TRD.

### Species Differences and Evolutionary Origins

| Species or group | Strategy |
| --- | --- |
| **Human and mouse** | Many V genes, combinatorial joining, junctional diversity and SHM |
| **Chicken** | One functional V and one J gene for each of heavy and light chains, with diversity from gene conversion using upstream pseudo-V genes |
| **Rabbit** | Preferential use of a few V genes, with gene conversion and SHM in gut-associated lymphoid tissue |
| **Cattle** | Very long CDR3 regions in a subset of antibodies, formed from specific D segments and V genes |
| **Camelids** | Heavy-chain-only antibodies whose single variable domain (VHH) can bind cavities |
| **Cartilaginous fish** | Multiple "mini-cluster" loci with VDJ segments in close proximity, some partially pre-joined in the germline, and distinct IgNAR antibodies |
| **Jawless vertebrates (lamprey, hagfish)** | No RAG system. **Variable lymphocyte receptors (VLRs)** are assembled from leucine-rich-repeat modules by gene conversion-like events involving cytidine deaminases, with potential diversity commonly cited as exceeding $10^{14}$ |

- RAG1/RAG2 are thought to derive from an ancient **transposon** (of the Transib family). A related transposon system, ProtoRAG, has been found in the lancelet (amphioxus) genome, supporting this origin (well supported, though details of how it was domesticated remain under study).

### Clinical and Disease Correlations

| Condition | Mechanism | Features |
| --- | --- | --- |
| **RAG-deficient SCID** | Null mutations in *RAG1* or *RAG2* | T–B–NK+ SCID. No functional B or T cells. |
| **Omenn syndrome** | Hypomorphic RAG (or other V(D)J factor) mutations leave residual recombination | Oligoclonal activated T cells, erythroderma, eosinophilia, high IgE, lymphadenopathy, few or no B cells |
| **Artemis, DNA ligase IV, XLF, DNA-PKcs deficiency** | Defective NHEJ | Radiosensitive SCID or combined immunodeficiency. Ligase IV and XLF deficiency are often associated with microcephaly and growth defects. |
| **Ataxia-telangiectasia** | *ATM* mutation | Immunodeficiency, neurodegeneration, lymphoid malignancy risk |
| **Follicular lymphoma** | t(14;18) places *BCL2* under the IGH enhancer. The *BCL2* breakpoint is thought to involve RAG-mediated cleavage in many cases. | Overexpression of BCL2 and impaired apoptosis |
| **Burkitt lymphoma** | t(8;14) joins *MYC* to IGH | Mechanism can involve errors in CSR, SHM or V(D)J processes depending on the subtype |
| **Acute lymphoblastic leukemia** | Aberrant RAG-mediated deletions at cryptic RSS-like sequences (for example *SIL-TAL1* in T-ALL, and deletions affecting genes such as *IKZF1*) | Illustrates off-target RAG activity |
| **Chronic lymphocytic leukemia** | Mutational status of the rearranged IGHV (unmutated, defined by 98% or greater identity to germline, versus mutated) | Unmutated status is generally associated with a worse prognosis |
| **Autoimmunity** | Defective editing, deletion or anergy of self-reactive B cells | Autoantibody production |

### Applications and Repertoire Analysis

- **Clonality testing:** the rearranged IGH, IGK or IGL sequence acts as a molecular **fingerprint** of a B cell clone. PCR-based assays (for example the EuroClonality/BIOMED-2 protocols) and next-generation sequencing are used to distinguish clonal from polyclonal proliferations and to follow **minimal residual disease** (assays such as clonoSEQ use clone-specific sequences).
- **Adaptive immune receptor repertoire sequencing (AIRR-seq):** amplicon or single-cell sequencing of BCR and TCR genes, often with unique molecular identifiers (UMIs) to correct PCR and sequencing errors.
- **Annotation tools:** IMGT/HighV-QUEST, IgBLAST and MiXCR assign V, D and J genes, identify CDR3, and measure somatic mutations. Lineage reconstruction and clone definition (often same V gene, J gene and CDR3 length with at least 80% CDR3 nucleotide identity) are common conventions, though definitions vary between studies.
- **Vaccine and infection studies:** convergent antibody classes recur between individuals (for example antibodies using IGHV3-53 or IGHV3-66 against SARS-CoV-2, and VRC01-class HIV antibodies built on IGHV1-2 with a five-residue light chain CDR3).
- **Germline-targeting immunogens:** vaccines designed to engage rare germline B cells that can mature into broadly neutralizing antibodies.
- **Antibody engineering:** transgenic mice with human Ig loci, phage display libraries (natural or CDR3-randomized synthetic repertoires) and other platforms replicate or exploit V(D)J diversity.

**Repertoire diversity metrics** (for clone frequencies $p_i$):

$$H = -\sum_i p_i \ln p_i, \qquad D = \sum_i p_i^2, \qquad {}^{1}D = e^{H}$$

where $H$ is Shannon entropy, $D$ is the Simpson index (probability that two randomly chosen sequences belong to the same clone) and $e^{H}$ is the Hill number of order 1 (effective number of clones). Pielou's evenness is $J = H/\ln S$ where $S$ is the number of clones.

### Practical Examples

#### Example 1: Applying the 12/23 Rule

```python
RSS_SPACER = {
    "IGH-V": 23, "IGH-D5": 12, "IGH-D3": 12, "IGH-J": 23,
    "IGK-V": 12, "IGK-J": 23,
    "IGL-V": 23, "IGL-J": 12,
}

def can_join(a, b):
    """12/23 rule only; the beyond-12/23 restriction is not modeled."""
    return {RSS_SPACER[a], RSS_SPACER[b]} == {12, 23}

pairs = [
    ("IGH-D5", "IGH-J"), ("IGH-V", "IGH-D5"), ("IGH-V", "IGH-J"),
    ("IGH-D3", "IGH-D5"), ("IGK-V", "IGK-J"), ("IGL-V", "IGL-J"),
]
for a, b in pairs:
    print(f"{a:<7} + {b:<7} -> {can_join(a, b)}")
```

**Output**



```
IGH-D5  + IGH-J   -> True
IGH-V   + IGH-D5  -> True
IGH-V   + IGH-J   -> False
IGH-D3  + IGH-D5  -> False
IGK-V   + IGK-J   -> True
IGL-V   + IGL-J   -> True
```

The 12/23 rule alone permits V + D, but in vivo V to D joining is restricted until D–J joining has occurred (the beyond-12/23 restriction). V + J directly in the heavy chain and D + D are blocked by the rule.

#### Example 2: Building a Junction and Checking the Reading Frame

The sequences are illustrative rather than real germline sequences.

```python
CODON = {a + b + c: aa for (a, b, c), aa in zip(
    ((x, y, z) for x in "TCAG" for y in "TCAG" for z in "TCAG"),
    "FFLLSSSSYY**CC*WLLLLPPPPHHQQRRRRIIIMTTTTNNKKSSRRVVVVAAAADDEEGGGG")}

def translate(dna):
    return "".join(CODON[dna[i:i + 3]] for i in range(0, len(dna) - len(dna) % 3, 3))

def junction(v, d, j, v_trim, d5, d3, j_trim, n1, n2):
    return v[:len(v) - v_trim] + n1 + d[d5:len(d) - d3] + n2 + j[j_trim:]

v = "TATTACTGTGCGAGA"        # illustrative V 3' end
d = "GGTATAGCAGCTGGTAC"      # illustrative D segment
j = "ACTACTTTGACTAC"         # illustrative J 5' end

seq = junction(v, d, j, v_trim=2, d5=3, d3=4, j_trim=1, n1="CC", n2="T")
print(seq)
print(f"{len(seq)} nt, mod 3 = {len(seq) % 3}, {'in frame' if len(seq) % 3 == 0 else 'out of frame'}")
print(translate(seq))

alt = junction(v, d, j, v_trim=2, d5=3, d3=4, j_trim=1, n1="CC", n2="")
print(f"{len(alt)} nt, mod 3 = {len(alt) % 3}, {'in frame' if len(alt) % 3 == 0 else 'out of frame'}")
```

**Output**



```
TATTACTGTGCGACCATAGCAGCTGTCTACTTTGACTAC
39 nt, mod 3 = 0, in frame
YYCATIAAVYFDY
38 nt, mod 3 = 2, out of frame
```

Dropping a single N nucleotide (`n2` empty) shifts the reading frame, which is why only about one-third of junctions are productive.

#### Example 3: Chance of a Productive Rearrangement

```python
p_frame = 1 / 3                      # chance a junction is in frame
heavy = 1 - (1 - p_frame) ** 2       # two IGH alleles, one attempt each
light = 1 - (1 - p_frame) ** 4       # kappa and lambda on two alleles, one attempt each
print(f"P(productive heavy) = {heavy:.3f}")
print(f"P(productive light) = {light:.3f}")
print(f"P(both) = {heavy * light:.3f}")
```

**Output**



```
P(productive heavy) = 0.556
P(productive light) = 0.802
P(both) = 0.446
```

This is a simplified model. In reality light chains can attempt multiple successive rearrangements, receptor editing adds further chances, and selection at the pre-BCR and immature stages also removes cells.

#### Example 4: Repertoire Diversity Metrics

```python
import math

counts = [50, 30, 10, 5, 5]          # clone sizes in a toy repertoire
n = sum(counts)
p = [c / n for c in counts]

shannon = -sum(x * math.log(x) for x in p)
simpson = sum(x * x for x in p)

print(f"Shannon H = {shannon:.3f} nats")
print(f"Simpson sum p^2 = {simpson:.3f}")
print(f"Inverse Simpson = {1 / simpson:.2f}")
print(f"Hill number q=1 = {math.exp(shannon):.2f}")
print(f"Pielou evenness = {shannon / math.log(len(p)):.3f}")
```

**Output**



```
Shannon H = 1.238 nats
Simpson sum p^2 = 0.355
Inverse Simpson = 2.82
Hill number q=1 = 3.45
Pielou evenness = 0.769
```

### Common Misconceptions

- **"Each antibody is encoded by a single gene."** The variable region exon is assembled during B cell development from separate segments, so each B cell has a unique rearranged gene.
- **"Somatic hypermutation is the main source of the primary repertoire."** The primary repertoire is created by V(D)J recombination before antigen exposure. Somatic hypermutation refines antibodies afterward.
- **"V(D)J recombination happens in mature, antigen-activated B cells."** It occurs in developing lymphocytes (and during receptor editing in immature B cells). Mature B cells down-regulate RAG, although secondary rearrangement in the periphery has been proposed in some contexts and is debated.
- **"Class switching changes the antigen-binding site."** Class switch recombination changes only the constant region and keeps the VDJ exon.
- **"The signal joint is imprecise."** Signal joints are usually precise. The imprecision that diversifies the repertoire occurs at the coding joint.
- **"All rearrangements produce a functional receptor."** Many are out of frame or encode non-functional receptors, and these cells are eliminated or retried.
- **"Total diversity equals the number of germline combinations."** Junctional diversity and somatic hypermutation increase the potential repertoire by many orders of magnitude, although the realized repertoire in a person is limited by cell numbers.

### Key Points

- V(D)J recombination is a **somatic, RAG-dependent DNA rearrangement** that assembles variable-region exons from V, D and J segments (V and J only for light chains) in developing B and T lymphocytes.
- RAG1/RAG2 recognize **RSSs** (heptamer, 12- or 23-bp spacer, nonamer) and cut according to the **12/23 rule**, creating hairpin coding ends and blunt signal ends.
- **NHEJ** factors (Ku70/Ku80, DNA-PKcs, Artemis, XRCC4, XLF, DNA ligase IV) repair the breaks. **TdT** and exonucleases make the coding joint imprecise, producing **junctional diversity** concentrated in **CDR3**.
- About **one in three** joints is in frame, so productive rearrangement is a matter of probability. This ties into **allelic exclusion**, **isotypic exclusion** and **receptor editing**.
- Diversity arises from multiple germline segments, combinatorial joining, heavy–light pairing, junctional diversity and, after antigen, **somatic hypermutation**.
- Defects in RAG or NHEJ genes cause **SCID** or **Omenn syndrome**, while errors in the process contribute to **lymphoid cancers** through translocations and deletions.
- Repertoire sequencing of rearranged genes is used for clonality testing, minimal residual disease monitoring, vaccine research and antibody discovery.

### Conclusion

V(D)J recombination reconciles two opposing requirements: a genome of limited size and an immune system that must recognize a virtually unlimited range of antigens. By assembling receptor genes from a modest set of segments through a controlled but error-prone DNA rearrangement, developing lymphocytes generate a huge repertoire of unique specificities. Regulation of accessibility, cell cycle and allelic exclusion keeps the process safe and ensures one specificity per cell, and the consequences of its failure explain a set of immunodeficiencies and malignancies. The same principles underlie modern repertoire sequencing and antibody engineering.

### Related Topics

- B cell development, pre-BCR signaling and central tolerance
- T-cell receptor gene rearrangement and thymic selection
- Somatic hypermutation, class switch recombination and AID biology
- Non-homologous end joining and DNA double-strand break repair
- Primary immunodeficiencies of V(D)J recombination (SCID, Omenn syndrome)
- Lymphoid malignancies and chromosomal translocations
- Antibody structure, CDR loops and antigen recognition
- Adaptive immune receptor repertoire sequencing and bioinformatic analysis
- Germline-targeting vaccine design and broadly neutralizing antibodies
- Evolution of adaptive immunity (RAG transposon origin, VLR systems)