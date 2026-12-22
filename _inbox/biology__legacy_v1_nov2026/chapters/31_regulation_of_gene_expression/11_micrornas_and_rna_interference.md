## MicroRNAs and RNA Interference


### Introduction and Scope

**RNA interference (RNAi)** is a family of sequence-specific gene-silencing pathways in which short RNAs of about 20-30 nucleotides (nt) guide **Argonaute (AGO)** proteins to complementary RNA targets. The guide RNAs come from two broad sources:

- **MicroRNAs (miRNAs)** are endogenous, genome-encoded regulatory RNAs processed from short hairpin precursors. They fine-tune the expression of large sets of protein-coding genes.
- **Small interfering RNAs (siRNAs)** are processed from long double-stranded RNA (dsRNA), such as viral replication intermediates, transposon transcripts, experimentally introduced dsRNA, or synthetic duplexes. They typically silence perfectly complementary targets.

Both pathways rely on the same core machinery. **Dicer**, an RNase III endonuclease, generates the small RNA duplex. An **Argonaute** protein, the catalytic and binding core of the **RNA-induced silencing complex (RISC)**, retains one strand as the **guide** and uses it to find targets. The degree of complementarity between guide and target largely determines the outcome: near-perfect pairing favors endonucleolytic cleavage ("slicing"), whereas partial pairing recruits factors that repress translation and promote mRNA decay.

Quantitative values here (copy numbers, dissociation constants, fold-repression, half-lives, annotation counts) vary with organism, cell type, assay, and annotation source. They should be read as representative rather than universal.

**Key Points**

- miRNAs are about 22 nt long. In animals they regulate targets mainly through partial pairing at the **seed** (guide nucleotides 2-8) to sites in 3′ untranslated regions (3′ UTRs).
- Animal miRNA silencing usually acts through **GW182/TNRC6-mediated deadenylation and decay**, with translational repression as an additional component. The effect on any single target is often modest (typically below about 2-fold), but a single miRNA can regulate hundreds of targets.
- Plant miRNAs generally pair with near-perfect complementarity and often direct target cleavage.
- siRNAs are produced from long dsRNA by Dicer and guide cleavage by catalytically active Argonaute (human AGO2 is the principal slicer).
- Amplification by RNA-dependent RNA polymerases (RdRPs) occurs in plants, nematodes, and fungi but not in mammals.
- Nuclear RNAi pathways can establish heterochromatin or DNA methylation. Examples are RNA-induced transcriptional silencing (RITS) in fission yeast and RNA-directed DNA methylation (RdDM) in plants.
- Small-RNA pathways are regulated at the levels of biogenesis, Argonaute loading, target-directed degradation, and competition among RNAs for miRNAs.
- Synthetic siRNAs are an established drug class, and miRNA-targeting oligonucleotides are in development.

### Historical Development

| Year | Milestone |
| --- | --- |
| 1990 | Introduction of a chalcone synthase transgene in petunia unexpectedly silenced both the transgene and the endogenous gene ("co-suppression") |
| 1993 | The *lin-4* locus in *C. elegans* was found to produce a small RNA that pairs with the *lin-14* 3′ UTR (Lee, Feinbaum, Ambros; Wightman, Ha, Ruvkun) |
| 1998 | Fire and Mello showed that injected dsRNA silences homologous genes in *C. elegans* far more effectively than either strand alone ("RNAi") |
| 1999 | Hamilton and Baulcombe detected ~25-nt antisense RNAs in plants undergoing post-transcriptional gene silencing |
| 2000 | The second known miRNA, *let-7*, was identified and found to be conserved across animals (Reinhart et al.; Pasquinelli et al.); Zamore and colleagues showed that dsRNA is processed into 21-23 nt species in *Drosophila* extracts |
| 2001 | Dicer was identified (Bernstein et al.); Elbashir, Tuschl, and colleagues showed that synthetic 21-nt siRNA duplexes silence genes in mammalian cells without a strong interferon response; many miRNAs were cloned from worms, flies, and humans |
| 2002-2004 | Argonaute was identified as the slicer; Drosha and DGCR8 were identified as the Microprocessor |
| 2006 | Nobel Prize in Physiology or Medicine to Fire and Mello for RNAi |
| 2018 | First siRNA drug (patisiran) approved by the US FDA |
| 2024 | Nobel Prize in Physiology or Medicine to Ambros and Ruvkun for the discovery of microRNA |

### The Small RNA Landscape

| Class | Typical size | Precursor | Dicer-dependent | Argonaute clade | Main roles |
| --- | --- | --- | --- | --- | --- |
| miRNA | 21-23 nt | Genomic hairpin (pri-/pre-miRNA) | Yes (mostly) | AGO | Post-transcriptional regulation of endogenous genes |
| Exogenous siRNA | 21-23 nt | Long dsRNA (viral, experimental) | Yes | AGO | Antiviral defense, experimental silencing |
| Endogenous siRNA (endo-siRNA) | 21-23 nt (animals) | Convergent transcripts, hairpins, transposon-derived dsRNA | Yes | AGO | Transposon control, gene regulation |
| piRNA | 24-31 nt | Single-stranded transcripts from piRNA clusters | No (processed by PLD6/Zucchini and the ping-pong cycle) | PIWI | Germline transposon silencing |
| tasiRNA / phasiRNA (plants) | 21 or 24 nt | miRNA-cleaved transcripts converted to dsRNA by RDR6 | Yes (DCL4, DCL5) | AGO | Regulation of transcription-factor genes, reproductive development |
| Heterochromatic siRNA (plants) | 24 nt | Pol IV transcripts converted to dsRNA by RDR2 | Yes (DCL3) | AGO4/6 | RNA-directed DNA methylation |
| 22G/26G/21U-RNAs (*C. elegans*) | 22, 26, 21 nt | RdRP products (22G, 26G) or Pol II transcripts (21U piRNAs) | Varies | Many AGO/WAGO | Amplification, genome surveillance, germline regulation |

Other small RNA classes, such as tRNA-derived fragments, are reported. Their Argonaute loading and functions are still under investigation.

### Conceptual Foundations

#### Guide, Target, and Complementarity

The guide strand is numbered from its 5′ end (g1, g2, ...). Within Argonaute, the guide's 5′ phosphate is anchored in the **MID** domain pocket and its 3′ end sits in the **PAZ** domain. The **seed region** (g2-g8) is held in a conformation that favors base pairing, so target recognition begins there. Pairing patterns map to outcomes as follows:

| Pairing pattern | Typical outcome |
| --- | --- |
| Seed (g2-g7 or g2-g8) only | Translational repression and mRNA destabilization via GW182/TNRC6 |
| Extensive pairing across the seed and central region (g2-g16 or more) | Endonucleolytic cleavage by catalytic Argonaute, between target nucleotides opposite g10 and g11 |
| Extensive 3′ pairing with a seed match plus additional features | Can trigger target-directed miRNA degradation rather than target silencing |

#### Quantitative Framework

The fraction of a miRNA's target site occupied by loaded RISC follows a binding isotherm:

$$\theta = \frac{[R]}{K_d + [R]}$$

where $[R]$ is the concentration of free loaded RISC for that miRNA and $K_d$ is the dissociation constant for the site. A simple steady-state model treats the target mRNA as produced at rate $\alpha$ and degraded at a basal rate $\delta_0$, with an additional decay rate $\delta_{miR}$ when the site is occupied:

$$\frac{dm}{dt} = \alpha - \left(\delta_0 + \delta_{miR}\,\theta\right) m, \qquad m_{ss} = \frac{\alpha}{\delta_0 + \delta_{miR}\,\theta}$$

The fold repression relative to the unrepressed state is:

$$\text{Fold repression} = \frac{m_{ss}(\theta=0)}{m_{ss}(\theta)} = 1 + \frac{\delta_{miR}}{\delta_0}\,\theta$$

**Example:** Suppose $\delta_0 = 0.1\ \text{h}^{-1}$ (half-life about 6.9 h) and $\delta_{miR} = 0.1\ \text{h}^{-1}$. At $\theta = 0.5$ the fold repression is $1 + 1 \times 0.5 = 1.5$, so the steady-state mRNA level is about 67% of the unrepressed level. At $\theta = 1$ the fold repression is 2, a 50% reduction. This shows why many miRNA effects are modest even at full occupancy, and why stable mRNAs (small $\delta_0$) are more strongly affected by the same added decay rate. The model ignores translational repression, multiple sites, feedback, and changes in miRNA levels, and real regulation is more complex.

#### Nomenclature

- **miR-21** denotes a mature miRNA, and **mir-21** (or *MIR21*) denotes the gene or precursor.
- A species prefix identifies the organism (hsa-, mmu-, cel-, dme-, ath-).
- Suffix letters (let-7a, let-7b) indicate closely related sequences, and numbered suffixes (miR-181a-1, miR-181a-2) indicate paralogous loci producing identical mature sequences.
- **-5p** and **-3p** indicate the arm of the hairpin from which the mature miRNA is derived.
- A **miRNA family** is a set of miRNAs sharing the same seed sequence, so they are predicted to share targets.
- miRBase lists over two thousand human mature miRNA entries, but curated resources such as MirGeneDB support a much smaller set of high-confidence human miRNA genes (on the order of several hundred), so annotation counts should be treated cautiously.

### miRNA Genes and Biogenesis in Animals

#### Genomic Organization

- miRNA genes lie in intergenic regions, in introns of protein-coding or noncoding genes, or occasionally in exons.
- Many are organized as **polycistronic clusters** transcribed as a single unit (for example *miR-17~92*, which encodes six mature miRNAs).
- Most are transcribed by **RNA polymerase II**, yielding capped, polyadenylated primary transcripts (**pri-miRNAs**). Some miRNAs embedded in repetitive elements have been reported to be transcribed by Pol III.
- **Mirtrons** are miRNAs whose precursors are short introns released by splicing, bypassing Drosha.

#### Canonical Pathway

| Step | Machinery | Location | Product |
| --- | --- | --- | --- |
| 1. Transcription | Pol II | Nucleus | pri-miRNA with a hairpin of about 35 bp stem and flanking single-stranded segments |
| 2. Microprocessor cleavage | Drosha (RNase III) plus a DGCR8 dimer | Nucleus | pre-miRNA of about 55-70 nt with a 2-nt 3′ overhang |
| 3. Export | Exportin-5 (XPO5) with Ran-GTP | Nuclear pore | pre-miRNA in the cytoplasm |
| 4. Dicing | Dicer with TRBP (or PACT) | Cytoplasm | About 22-bp miRNA duplex with 2-nt 3′ overhangs |
| 5. Loading | AGO (AGO1-4 in humans), assisted by HSC70/HSP90 chaperones in an ATP-dependent manner | Cytoplasm | AGO bound to the duplex |
| 6. Strand selection and passenger removal | AGO | Cytoplasm | Mature RISC with one guide strand |

**Microprocessor recognition.** DGCR8 binds the pri-miRNA through its double-stranded RNA-binding domains and recognizes features such as the single-stranded/double-stranded junction at the base of the stem, a basal UG motif, an apical UGU motif, and a downstream CNNC motif bound by SRSF3. Drosha cleaves about 11 bp from the basal junction, and this positioning is why the stem length and flanking segments matter. Features differ among pri-miRNAs, and imperfect-hairpin miRNAs may rely on different determinants.

**Dicer measuring.** Dicer's PAZ domain binds the 2-nt 3′ overhang of the pre-miRNA, and the catalytic sites are positioned about 22 nt away. This ruler-like mechanism sets the miRNA length. Dicer also recognizes the 5′ end and the loop in a way that influences cleavage site selection.

**Strand selection.** The strand whose 5′ end lies at the thermodynamically less stable end of the duplex (**thermodynamic asymmetry**), and often begins with U or A, is preferentially retained as the guide. The other strand (the **passenger** or miRNA*) is ejected and usually degraded. In some cases both arms are functional, and the ratio of 5p to 3p products varies by tissue.

```mermaid
flowchart TD
    A["MIR gene: Pol II transcription"] --> B["pri-miRNA: cap, poly(A), stem-loop"]
    B --> C["Microprocessor: Drosha + DGCR8 cleavage"]
    C --> D["pre-miRNA hairpin, 2-nt 3' overhang"]
    D --> E["Exportin-5 / Ran-GTP: nuclear export"]
    E --> F["Dicer + TRBP cleaves the loop"]
    F --> G["~22-bp miRNA duplex"]
    G --> H["Loading into Argonaute (HSC70/HSP90, ATP)"]
    H --> I{"Which strand is retained?"}
    I -->|"Less stable 5' end, often 5' U/A"| J["Guide strand stays in AGO"]
    I -->|"Other strand"| K["Passenger strand ejected and degraded"]
    J --> L["Mature miRISC scans 3' UTRs"]
```

#### Noncanonical Biogenesis Routes

- **Mirtrons**: Spliceosome and lariat debranching generate a pre-miRNA-like hairpin that enters the pathway at the export step.
- **Drosha-independent miRNAs** can arise from other RNA classes such as short hairpin RNAs and tRNA-like precursors.
- **miR-451**: Its pre-miRNA is too short to be diced. AGO2 cleaves the 3′ arm of the hairpin, and the 3′ end is trimmed by the exonuclease PARN. This is the best-known Dicer-independent miRNA.
- **Editing and tailing**: A-to-I editing by ADAR enzymes can alter processing or target selection. Terminal uridyltransferases (TUT4 and TUT7) and adenylyltransferases (for example TENT2) add nucleotides to precursors and mature miRNAs, affecting stability and processing. Mature miRNA variants that differ at their ends are called **isomiRs**.

#### Turnover and Target-Directed Degradation

Mature miRNAs bound to Argonaute are usually long-lived, with half-lives of many hours to days in many cell types, though some miRNAs turn over rapidly in neurons and during specific signaling states. In **target-directed miRNA degradation (TDMD)**, a target with extensive 3′ complementarity to the miRNA, in addition to the seed match, causes a conformational change in Argonaute that promotes its ubiquitination by a ZSWIM8-containing Cullin-RING E3 ligase and subsequent loss of the miRNA. Examples include the noncoding transcript *Cyrano*, which promotes miR-7 turnover in neurons, and viral transcripts that trigger the degradation of host miRNAs.

### Plant miRNA Biogenesis

Plant miRNA biogenesis occurs largely in the nucleus.

1. Pol II transcribes *MIR* genes to produce pri-miRNAs.
2. **DICER-LIKE 1 (DCL1)**, assisted by the dsRNA-binding protein **HYL1** and the zinc-finger protein **SERRATE (SE)**, processes the pri-miRNA to a pre-miRNA and then to a miRNA/miRNA* duplex, both within nuclear processing bodies. No Drosha homolog exists in plants.
3. **HEN1**, a methyltransferase, adds a 2′-O-methyl group to the 3′ ends of both strands, protecting them from uridylation and degradation.
4. The duplex is exported by **HASTY** (an Exportin-5 homolog) and other factors and loaded onto AGO1 (and other AGOs) in the cytoplasm, although some loading may occur in the nucleus.

Plant miRNAs typically pair with their targets with near-perfect complementarity, often within coding sequences, and cleavage is common. Translational repression also contributes. **Target mimicry** is an additional regulatory layer: noncoding transcripts such as *IPS1* contain bulged binding sites that sequester miR399 without being cleaved.

### Argonaute and the RISC

#### Domain Architecture

| Domain | Function |
| --- | --- |
| N | Duplex unwinding; helps separate guide and passenger |
| PAZ | Binds the 3′ end of the guide |
| MID | Binds the 5′ phosphate of the guide and has a pocket that prefers a 5′ U or A |
| PIWI | RNase H-like fold; contains the catalytic site in slicing-competent Argonautes; also forms the binding surface for GW182/TNRC6 |

Catalytically active Argonautes carry a conserved **DEDH** catalytic tetrad. In humans, **AGO2** is the principal slicer. AGO3 has been reported to cleave some targets in vitro, whereas AGO1 and AGO4 lack catalytic activity. Many organisms encode multiple Argonautes with distinct small-RNA preferences: *Drosophila* Ago1 mainly loads miRNAs and Ago2 mainly loads siRNAs, *Arabidopsis* has ten AGOs, and *C. elegans* has over two dozen.

#### Seed Pre-Organization

Argonaute holds guide nucleotides 2-5 in a helical, solvent-exposed arrangement, which reduces the entropic cost of pairing. Guide nucleotide 1 is kinked away from the seed and does not pair with the target. Instead, a target adenine opposite g1 is recognized by a binding pocket in Argonaute. This explains why the target "A1" position contributes to affinity regardless of the identity of g1. Dissociation constants for AGO2-guide complexes binding to seed-matched sites are reported from roughly the sub-nanomolar to the nanomolar range, depending on site type and guide, and binding to fully complementary targets is tighter (picomolar range). Values are assay-dependent.

#### Loading and Abundance

Loading of small-RNA duplexes into Argonaute requires chaperone-assisted, ATP-dependent conformational opening. Duplexes with perfectly paired centers (typical of siRNAs) allow AGO2 to cleave the passenger strand, which speeds its release. Mismatched miRNA duplexes bypass this cleavage and unwind more slowly. Cultured mammalian cells contain on the order of $10^5$ Argonaute molecules, and abundant miRNAs can reach thousands to tens of thousands of copies per cell, with the liver-specific miR-122 reported at an even higher abundance (roughly 70% of liver miRNA by cloning frequency). These numbers are approximate and cell-type dependent.

### Target Recognition

#### Canonical Site Types

| Site type | Pairing | Relative efficacy |
| --- | --- | --- |
| **8mer** | Match to g2-g8 plus an A opposite g1 | Highest |
| **7mer-m8** | Match to g2-g8 | High |
| **7mer-A1** | Match to g2-g7 plus an A opposite g1 | Moderate |
| **6mer** | Match to g2-g7 | Weak, often marginal |

The usual efficacy ranking is 8mer > 7mer-m8 > 7mer-A1 > 6mer. Offset 6mers (g3-g8) and sites with imperfect seed pairing (including G:U wobbles or single mismatches compensated by 3′ pairing) are weaker, and **non-canonical** sites with extended complementarity have been identified by crosslinking methods.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>miRNA target site types (svg_diagram)</title>
<rect x="0" y="0" width="720" height="330" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Canonical miRNA seed-match site types (svg_diagram)</text>
<text x="220" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">g1</text>
<text x="270" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">g2</text>
<text x="320" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">g3</text>
<text x="370" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">g4</text>
<text x="420" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">g5</text>
<text x="470" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">g6</text>
<text x="520" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">g7</text>
<text x="570" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">g8</text>
<text x="30" y="90" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">8mer</text>
<rect x="200" y="70" width="40" height="30" fill="#ffd699" stroke="#333333" />
<rect x="250" y="70" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="300" y="70" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="350" y="70" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="400" y="70" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="450" y="70" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="500" y="70" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="550" y="70" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<text x="220" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A</text>
<text x="30" y="135" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">7mer-m8</text>
<rect x="200" y="115" width="40" height="30" fill="#eeeeee" stroke="#333333" />
<rect x="250" y="115" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="300" y="115" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="350" y="115" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="400" y="115" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="450" y="115" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="500" y="115" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="550" y="115" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<text x="30" y="180" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">7mer-A1</text>
<rect x="200" y="160" width="40" height="30" fill="#ffd699" stroke="#333333" />
<rect x="250" y="160" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="300" y="160" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="350" y="160" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="400" y="160" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="450" y="160" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="500" y="160" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="550" y="160" width="40" height="30" fill="#eeeeee" stroke="#333333" />
<text x="220" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A</text>
<text x="30" y="225" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">6mer</text>
<rect x="200" y="205" width="40" height="30" fill="#eeeeee" stroke="#333333" />
<rect x="250" y="205" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="300" y="205" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="350" y="205" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="400" y="205" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="450" y="205" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="500" y="205" width="40" height="30" fill="#bfe3b4" stroke="#333333" />
<rect x="550" y="205" width="40" height="30" fill="#eeeeee" stroke="#333333" />
<rect x="40" y="252" width="16" height="16" fill="#bfe3b4" stroke="#333333" />
<text x="64" y="265" font-family="Arial, sans-serif" font-size="11" fill="#111111">Watson-Crick pairing between guide nucleotide and target</text>
<rect x="40" y="274" width="16" height="16" fill="#ffd699" stroke="#333333" />
<text x="64" y="287" font-family="Arial, sans-serif" font-size="11" fill="#111111">Target A opposite g1 (recognized as A regardless of g1 identity)</text>
<rect x="40" y="296" width="16" height="16" fill="#eeeeee" stroke="#333333" />
<text x="64" y="309" font-family="Arial, sans-serif" font-size="11" fill="#111111">Not required for the site type</text>
<text x="360" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Guide positions are numbered from the 5′ end. Typical efficacy: 8mer &gt; 7mer-m8 &gt; 7mer-A1 &gt; 6mer.</text>
</svg>

#### Context Features Influencing Efficacy

Computational predictors such as TargetScan combine the site type with context features:

- **Location within the 3′ UTR**: Sites at least about 15 nt downstream of the stop codon and away from the center of very long UTRs are more effective. Sites in coding regions are generally weaker and may be disfavored by ribosome passage.
- **Local sequence context**: AU-rich flanking sequence increases accessibility and efficacy.
- **Supplementary 3′ pairing**: Additional pairing at g13-g16 can compensate for imperfect seed matches and modestly strengthens canonical sites.
- **Site number and spacing**: Two sites separated by about 8-40 nt can act cooperatively.
- **UTR length and target abundance**: Short UTRs and low target abundance favor stronger repression, and alternative polyadenylation that shortens the 3′ UTR can remove miRNA sites.
- **Evolutionary conservation** of the site and the family. Analyses suggest that a majority of human protein-coding genes have conserved miRNA sites under selection.

Because seed matches are short, **chance occurrences are common** (see the worked example below), so site presence alone is a weak predictor. Crosslinking-based maps (HITS-CLIP, PAR-CLIP, CLASH) show that many AGO-bound sites do not yield measurable repression.

### Mechanisms of Post-Transcriptional Silencing

#### Seed-Mediated Repression in Animals

Argonaute bound to a miRNA recruits **GW182 family proteins (TNRC6A-C in humans)** through tryptophan-binding pockets in the PIWI domain. TNRC6 then recruits deadenylase complexes:

1. **PAN2-PAN3** performs initial poly(A) shortening.
2. **CCR4-NOT** (with catalytic subunits CNOT6/6L and CNOT7/8) continues deadenylation, and TNRC6 also contacts poly(A)-binding protein (PABPC).
3. **Decapping** by DCP2, assisted by DDX6, EDC4, and 4E-T, removes the 5′ cap.
4. **5′→3′ exonucleolytic decay** by XRN1 degrades the body of the mRNA.

CCR4-NOT and DDX6 are also linked to **translational repression**, including interference with translation initiation (eIF4F function, with involvement of the helicase eIF4A reported). In several systems, translational repression is detected early and mRNA decay dominates at steady state. In many mammalian cell datasets, destabilization accounts for roughly two-thirds or more of the repression, though the proportion varies with cell type and developmental stage. **P-bodies** (cytoplasmic RNA granules enriched in decay factors) often contain miRISC components, but evidence indicates that visible P-bodies are not required for silencing.

#### Slicing

When guide-target pairing extends well beyond the seed (generally including the central region), catalytic Argonaute cleaves the target between the nucleotides opposite g10 and g11. The 5′ and 3′ fragments are degraded by exonucleases (XRN1 and the exosome). This is the main mode in plants and the standard mode for siRNAs. A few animal miRNAs, such as miR-196 targeting *HOXB8*, regulate specific targets through cleavage.

```mermaid
flowchart TD
    A["Loaded RISC (AGO + guide RNA) encounters mRNA"] --> B{"Pairing extent"}
    B -->|"Seed-only or partial pairing"| C["AGO binds target; GW182/TNRC6 recruited"]
    C --> D["PAN2-PAN3 then CCR4-NOT: deadenylation"]
    C --> E["DDX6 / 4E-T: translational repression"]
    D --> F["DCP2 decapping"]
    F --> G["XRN1 5'-3' decay"]
    B -->|"Extensive pairing (central region)"| H["Catalytic AGO cleaves between g10 and g11"]
    H --> I["5' and 3' fragments degraded by exonucleases"]
    B -->|"Extensive 3' pairing plus seed match"| J["ZSWIM8-dependent AGO ubiquitination"]
    J --> K["Target-directed miRNA degradation"]
```

### RNA Interference: The siRNA Pathway

#### Core Mechanism

1. **Trigger**: Long dsRNA (viral replicative intermediates, convergent transcripts, transposon transcripts, or experimentally introduced RNA) is recognized in the cytoplasm.
2. **Dicing**: Dicer cleaves it into 21-23 bp duplexes with 5′ phosphates and 2-nt 3′ overhangs. In *Drosophila*, Dicer-2 with the partner protein Loquacious-PD (Loqs-PD) or R2D2 handles siRNAs, while Dicer-1 with Loquacious-PB processes pre-miRNAs. Mammals have a single Dicer.
3. **Loading**: The duplex is loaded into Argonaute. The strand with the less stably paired 5′ end is retained, and AGO2 cleaves the passenger strand of a perfectly paired duplex.
4. **Target cleavage**: The guide-programmed RISC cleaves complementary mRNA, and the guide-bound RISC can undergo multiple rounds of cleavage.

siRNA duplexes introduced as drugs or reagents are designed with a 19-21 bp paired region and 2-nt 3′ overhangs to mimic Dicer products. Synthetic duplexes can enter at the Argonaute loading step.

#### Organism-Specific Features

| System | Dicers and Argonautes | Amplification | Notable features |
| --- | --- | --- | --- |
| *C. elegans* | One Dicer (DCR-1); RDE-1 (primary exo-RNAi AGO); many secondary WAGOs | RdRPs (RRF-1, EGO-1) synthesize secondary 22G-RNAs on the target template | Systemic RNAi: dsRNA is taken up through the SID-1 channel and spread between tissues; feeding with dsRNA-expressing bacteria works; heritable silencing across generations in some contexts |
| *Drosophila* | Dicer-2/Ago2 (siRNA), Dicer-1/Ago1 (miRNA) | No RdRP | Antiviral defense and transposon control; cultured S2 cells take up long dsRNA by endocytosis |
| Plants | 4 DCLs, 10 AGOs, several RDRs | RDR6 and RDR2 generate secondary dsRNA; DCL4 produces 21-nt, DCL2 22-nt, and DCL3 24-nt siRNAs | Antiviral defense; systemic silencing signals move through plasmodesmata and phloem; viruses encode suppressors (for example p19 binds 21-nt siRNA duplexes, and HC-Pro) |
| *S. pombe* | One Dicer (Dcr1), one Argonaute (Ago1), one RdRP (Rdp1) | RdRP complex RDRC | RITS complex (Ago1, Chp1, Tas3) directs H3K9 methylation at centromeric repeats |
| Mammals | One Dicer; four AGOs (AGO2 slicer) | No RdRP | Long dsRNA (about 30 bp or longer) induces the interferon response via PKR and OAS; endo-siRNAs are abundant in oocytes and embryonic stem cells in specific contexts |

**Systemic and environmental RNAi.** The ability of dsRNA to silence genes in cells that did not produce it is robust in *C. elegans* (SID-1, SID-2) and plants but limited or absent in many other animals, including mammals.

#### Mammalian Constraints

Mammalian cells detect long dsRNA through innate immune sensors (PKR, OAS/RNase L, RIG-I/MDA5), triggering interferon responses and global translational shutdown. This is why shorter synthetic siRNAs (21-23 nt) are used. Even these can trigger responses depending on sequence motifs and chemistry (for example through endosomal Toll-like receptors 7/8), and chemical modifications reduce this effect. Antiviral RNAi in differentiated mammalian cells is limited compared with plants and invertebrates, and its extent in mammals is debated [Unverified as a general mechanism].

### Nuclear and Transcriptional Silencing

#### RITS in Fission Yeast

Dicer-generated siRNAs from centromeric repeat transcripts load onto Ago1 within the **RITS** complex. RITS binds nascent transcripts through siRNA pairing and H3K9-methylated chromatin through the chromodomain protein Chp1. It recruits the histone methyltransferase **Clr4** (SUV39H homolog) and the RdRP complex, reinforcing H3K9 methylation and recruiting the HP1 homolog Swi6. This forms a self-reinforcing loop for heterochromatin.

#### RNA-Directed DNA Methylation in Plants

Pol IV transcribes a short RNA that RDR2 converts to dsRNA, which DCL3 processes into 24-nt siRNAs. These are loaded onto AGO4 (or AGO6), which pairs with scaffold RNAs from Pol V. This recruits **DRM2** (a de novo DNA methyltransferase) to methylate cytosines in all sequence contexts (CG, CHG, and CHH), silencing transposons and repeats.

#### Other Systems

*C. elegans* nuclear Argonautes (for example NRDE-3, HRDE-1) mediate transcriptional silencing and heritable epigenetic effects. In mammals, Dicer-dependent nuclear silencing by small RNAs has been reported in some studies, but the extent and generality are unresolved [Unverified as a general mechanism]. In germlines, **piRNAs** silence transposons through a **ping-pong cycle**: PIWI proteins cleave transposon transcripts, with the cleavage products becoming new piRNAs (with characteristic 5′ U bias on primary piRNAs and an adenine bias at position 10 on secondary piRNAs), and in mammals piRNAs also direct DNA methylation of transposons in the male germline.

### Regulation of Small RNA Pathways

| Level | Mechanism | Example |
| --- | --- | --- |
| Transcription | Tissue- and signal-specific control of *MIR* genes | MYC activates the *miR-17~92* cluster; p53 activates miR-34 family genes |
| Microprocessor activity | Autoregulation, RNA-binding protein modulation | DGCR8 stabilizes Drosha, and Drosha cleaves a hairpin in the *DGCR8* mRNA |
| Dicing | Binding of regulatory proteins to precursor loops | **Lin28** binds the let-7 precursor loop, recruiting TUT4/TUT7 to add a poly-U tail, which blocks Dicer processing and targets the precursor for degradation by the exonuclease DIS3L2 |
| Argonaute stability and activity | Post-translational modification | Phosphorylation and hydroxylation of AGO2 influence stability and target binding |
| Mature miRNA stability | Tailing, trimming, and TDMD | Uridylation, adenylation, ZSWIM8-dependent turnover |
| Target competition | RNAs sharing miRNA sites sequester miRNAs | Competing endogenous RNA (ceRNA) hypothesis, circular RNAs, and plant target mimics |
| Feedback loops | miRNAs regulating their own regulators | let-7 targets *LIN28*, and Lin28 blocks let-7; miR-200 and ZEB1 mutually repress each other |

**The ceRNA hypothesis.** It proposes that transcripts with shared miRNA sites regulate each other by competing for a limited miRNA pool. Quantitative studies indicate that for most miRNAs, physiological changes in the abundance of any single competing transcript are too small to titrate the miRNA, and the hypothesis is therefore contested for most cases [Unverified as a general mechanism]. Exceptions are described in settings of very high target abundance or low miRNA levels, and circular RNAs such as *CDR1as/ciRS-7* (rich in miR-7 sites) have been proposed as miRNA sponges in specific tissues.

**Saturation.** High expression of exogenous siRNAs or short hairpin RNAs can saturate Exportin-5 or Argonaute and derepress endogenous miRNA targets. This has caused toxicity in animal studies of high-dose shRNA expression.

### Biological Functions

| Context | Representative miRNAs and roles |
| --- | --- |
| Developmental timing (*C. elegans*) | *lin-4* represses *lin-14* and *lin-28* to advance larval stages; *let-7* represses *lin-41* and *hbl-1* to specify the larval-to-adult transition |
| Neuronal identity | *lsy-6* in the *C. elegans* ASEL neuron; miR-124 in vertebrate neurons promotes neuronal gene expression programs by repressing non-neuronal transcripts |
| Muscle | miR-1 and miR-133 regulate myoblast proliferation and differentiation; miR-208 is encoded in a myosin gene |
| Immune system | miR-155 (lymphocyte and myeloid regulation), miR-146a (negative feedback on NF-κB by targeting *TRAF6* and *IRAK1*), miR-150 (B and T cell development) |
| Liver and metabolism | miR-122 (liver identity, cholesterol and lipid metabolism), miR-33 (cholesterol efflux through *ABCA1*) |
| Stem cells and early development | miR-290 cluster in mouse embryonic stem cells; Dicer-null embryos arrest early (around embryonic day 7.5 in mice) |
| Plant development | miR156/SPL (juvenile-to-adult phase change), miR172/AP2-like (flowering), miR165/166 and HD-ZIP III (adaxial-abaxial polarity), miR159/MYB, miR164/NAC |
| Plant physiology | miR399/PHO2 (phosphate starvation), miR398 (copper homeostasis) |
| Antiviral and host-pathogen | Plant and invertebrate siRNA-mediated antiviral defense; viral miRNAs (herpesviruses); host miR-122 binding the hepatitis C virus genome |
| Robustness | miRNAs buffer expression noise and reinforce cell-fate decisions through feed-forward and feedback loops |

**Loss-of-function phenotypes.** Complete loss of miRNA biogenesis (Dicer or Drosha knockout) is lethal in mice, whereas deletion of individual miRNA genes often produces mild or conditional phenotypes, which is consistent with partial redundancy among family members and a role in robustness. Some single-miRNA knockouts have strong phenotypes (for example *lsy-6* and *let-7* in worms, miR-96 in hearing, and miR-17~92 in lung and heart development).

### Disease Relevance

| Area | Example |
| --- | --- |
| Cancer, oncogenic miRNAs ("oncomiRs") | miR-21 overexpression in many solid tumors; amplification or overexpression of *miR-17~92* in lymphoma; miR-155 in B-cell malignancies |
| Cancer, tumor-suppressive miRNAs | let-7 (targets *RAS*, *HMGA2*, *MYC*) is often reduced; deletion of *miR-15a/16-1* at 13q14 in chronic lymphocytic leukemia reduces repression of *BCL2*; miR-34 is a p53 target |
| Biogenesis defects | Germline *DICER1* mutations cause DICER1 syndrome (predisposition to pleuropulmonary blastoma and other tumors); recurrent somatic mutations in the Dicer RNase IIIb domain impair production of 5p miRNAs |
| Inherited miRNA mutations | *MIR17HG* deletion causes Feingold syndrome type 2; seed mutations in miR-96 cause nonsyndromic hearing loss; seed mutations in miR-184 are linked to corneal and eye disorders |
| Cardiovascular and metabolic | miR-208 and miR-33 as regulators of cardiac and lipid pathways; miR-122 inhibition lowers plasma cholesterol in animal models |
| Infection | Hepatitis C virus depends on miR-122 binding to its 5′ region for replication; herpesviruses encode miRNAs that regulate viral and host genes |
| Biomarkers | Circulating miRNAs (in plasma, bound to Argonaute or in vesicles or lipoproteins) are investigated as biomarkers. Reproducibility depends strongly on sampling and normalization, and the functional significance of extracellular miRNAs in intercellular communication is debated [Unverified as a general mechanism] |

### Therapeutic and Biotechnological Applications

#### siRNA Drugs

Synthetic siRNAs act through the endogenous RISC pathway and are catalytic, with durable effects in the liver after conjugation. The principal delivery systems are **lipid nanoparticles (LNPs)** and **N-acetylgalactosamine (GalNAc) conjugates**, which target the asialoglycoprotein receptor on hepatocytes. Chemical modifications (2′-O-methyl, 2′-fluoro, phosphorothioate linkages, and in some designs 5′-vinylphosphonate) improve stability, reduce immune activation, and reduce seed-mediated off-target effects.

| Drug | First approval | Target | Indication | Delivery |
| --- | --- | --- | --- | --- |
| Patisiran | 2018 | Transthyretin (*TTR*) | Hereditary transthyretin amyloidosis (polyneuropathy) | LNP, intravenous |
| Givosiran | 2019 | *ALAS1* | Acute hepatic porphyria | GalNAc, subcutaneous |
| Lumasiran | 2020 | *HAO1* (glycolate oxidase) | Primary hyperoxaluria type 1 | GalNAc |
| Inclisiran | 2021 | *PCSK9* | Hypercholesterolemia and atherosclerotic cardiovascular disease | GalNAc, dosed at long intervals (about twice yearly after initial doses) |
| Vutrisiran | 2022 | *TTR* | Transthyretin amyloidosis | GalNAc |
| Nedosiran | 2023 | *LDHA* | Primary hyperoxaluria | GalNAc |
| Fitusiran | 2025 | *SERPINC1* (antithrombin) | Hemophilia | GalNAc |

The approval list, indications, and dosing change over time and should be verified against current regulatory labels.

#### Other RNA-Targeting Modalities

- **Antisense oligonucleotides (ASOs)** are single-stranded and commonly act through RNase H1 cleavage or splice modulation, so they do not use Argonaute.
- **Anti-miRs (antagomirs)** are chemically modified oligonucleotides, such as cholesterol-conjugated 2′-O-methyl RNA or locked nucleic acid (LNA) oligomers, that sequester a miRNA. Miravirsen (an anti-miR-122 LNA) reduced hepatitis C viral load in early clinical trials.
- **miRNA mimics** restore loss of tumor-suppressive miRNAs. A liposomal miR-34 mimic (MRX34) was halted in an early trial after serious immune-related adverse events, illustrating delivery and tolerability challenges.
- **Target-site blockers** and **miRNA sponges** are research tools that mask a specific miRNA site or soak up a miRNA.

#### Limitations

- Delivery beyond the liver (for example to the central nervous system, muscle, and tumors) remains the main technical constraint.
- **Off-target effects** arise because seed-only pairing can silence unintended transcripts. Chemical modification of the seed, pooling, and sequence selection reduce this.
- Interferon and innate immune activation depend on sequence and formulation.
- Saturation of endogenous RNAi machinery can perturb miRNA function at high doses.

#### Agriculture and Research

- **RNAi crop traits**: Corn expressing a dsRNA targeting the western corn rootworm *Snf7* gene is commercially cultivated, and sprayable dsRNA products against the Colorado potato beetle have been registered for field use.
- **Genome-wide RNAi screens** are established in *C. elegans* (feeding libraries), *Drosophila* cell lines, and mammalian cells (siRNA and shRNA libraries). CRISPR-based knockout and CRISPRi screens now complement them because RNAi reduces rather than eliminates expression and has seed-mediated off-target effects.
- **shRNA expression**: Pol III promoters (U6, H1) express short hairpins, and miR-30-style "shRNAmir" designs use Pol II promoters and the natural Microprocessor pathway, which supports tissue-specific or inducible expression.

### Experimental Methods

| Method | Application |
| --- | --- |
| Small RNA sequencing | Profiling miRNA, siRNA, and piRNA populations; isomiR detection |
| Northern blot, stem-loop RT-qPCR | Detection and quantification of specific miRNAs |
| Luciferase 3′ UTR reporter assays | Test whether a site is functional; mutate the seed to demonstrate dependence |
| CLIP methods (HITS-CLIP, PAR-CLIP, eCLIP) and AGO RIP | Transcriptome-wide Argonaute-bound sites |
| CLASH / CLEAR-CLIP | Ligation of miRNA to target to identify miRNA-target pairs directly |
| miRNA mimics and inhibitors | Gain- and loss-of-function tests |
| CRISPR knockout of *MIR* genes or target sites | Genetic tests of necessity; mutating a site tests the direct target |
| Degron or inducible Dicer, Drosha, and AGO alleles | Acute loss of the pathway |
| RNA-seq, ribosome profiling, proteomics (for example pulsed SILAC) | Effects on mRNA level, translation, and protein output |
| 5′ RACE and degradome/PARE sequencing | Detect cleavage products from slicing |
| Prediction tools (TargetScan, miRDB, miRanda, RNAhybrid) and databases (miRBase, MirGeneDB, miRTarBase) | Target prediction and annotation |

**Controls for RNAi experiments**: use at least two or more independent siRNAs per target, a non-targeting control, and a **rescue** with an RNAi-resistant cDNA (synonymous mutations in the target site). Confirm knockdown at both RNA and protein levels. Seed-based off-target effects are a frequent source of false positives.

### Worked Example: Seed-Match Scanning and Chance Expectation

Consider the human let-7a-5p guide, 5′-UGAGGUAGUAGGUUGUAUAGUU-3′. The seed (g2-g8) is GAGGUAG. The reverse complement of g2-g7 (GAGGUA) is the 6mer core UACCUC. The target site types, written 5′→3′ in the mRNA, are:

- 8mer: CUACCUCA
- 7mer-m8: CUACCUC (the C pairs with g8, which is G)
- 7mer-A1: UACCUCA
- 6mer: UACCUC

The code below classifies the sites in a short synthetic 3′ UTR and also computes how many matches are expected by chance in a random 1,500-nt UTR.

```python
import math

comp = {"A": "U", "U": "A", "G": "C", "C": "G"}

def revcomp(rna):
    return "".join(comp[b] for b in reversed(rna))

guide = "UGAGGUAGUAGGUUGUAUAGUU"      # let-7a-5p
core = revcomp(guide[1:7])             # pairs with g2-g7 -> "UACCUC"
g8_partner = revcomp(guide[7])         # pairs with g8 -> "C"

utr = ("AUGGCAUU" "CUACCUCA" "GGAUUGCA" "CUACCUCG" "UUAGCCAU"
       "GUACCUCA" "CCGAUUGC" "AUACCUCU" "GGCAAUUG")

start = utr.find(core)
while start != -1:
    prev_nt = utr[start - 1] if start > 0 else ""
    next_nt = utr[start + 6] if start + 6 < len(utr) else ""
    m8 = prev_nt == g8_partner
    a1 = next_nt == "A"
    kind = "8mer" if m8 and a1 else "7mer-m8" if m8 else "7mer-A1" if a1 else "6mer"
    print(f"{kind:>8}: core starts at index {start}")
    start = utr.find(core, start + 1)

L = 1500
for k, name in ((6, "6mer"), (7, "7mer"), (8, "8mer")):
    lam = L / 4**k
    print(f"{name}: expected chance sites per {L} nt = {lam:.4f}; "
          f"P(>=1) = {1 - math.exp(-lam):.4f}")
```

**Output**



```
    8mer: core starts at index 9
 7mer-m8: core starts at index 25
 7mer-A1: core starts at index 41
    6mer: core starts at index 57
6mer: expected chance sites per 1500 nt = 0.3662; P(>=1) = 0.3066
7mer: expected chance sites per 1500 nt = 0.0916; P(>=1) = 0.0875
8mer: expected chance sites per 1500 nt = 0.0229; P(>=1) = 0.0226
```

For a random sequence, the chance of a given $k$-mer at one position is $4^{-k}$, so the expected number of sites in a UTR of length $L$ is about $L/4^{k}$ and the probability of at least one site is $1 - e^{-\lambda}$ with $\lambda = L/4^k$. For a 7mer in a 1,500-nt UTR, $\lambda \approx 0.092$ and $P(\geq 1) \approx 0.088$. Across about 20,000 genes, roughly 1,750 genes would carry such a site by chance alone under this uniform-random assumption. A single miRNA seed therefore matches thousands of transcripts, and only a subset are functionally regulated. This is why evolutionary conservation, site context, and experimental validation are required to identify true targets. The model assumes uniform random nucleotide composition and independence between positions, whereas real UTRs have biased composition and structured sequence, so actual chance rates differ.

### Open Questions and Limits of Current Knowledge

- **Physiological significance of weak sites**: The extent to which many small effects (below 1.5-fold) on hundreds of targets produce meaningful phenotypes, as opposed to a few key targets, varies by miRNA and is actively studied.
- **Order of silencing steps**: The relative timing and contribution of translational repression versus deadenylation and decay differ among systems and over development.
- **Non-canonical sites**: Their prevalence and functional relevance are debated, because crosslinking maps include many binding events without detectable repression.
- **Extracellular miRNAs**: Whether secreted miRNAs transfer regulatory information between cells at physiological concentrations is unresolved [Unverified as a general mechanism].
- **Mitochondrial and nuclear miRNA functions**: Reports exist, but their generality is debated [Unverified as a general mechanism].
- **Transgenerational inheritance via small RNAs**: Well documented in *C. elegans* and some plants, but evidence in mammals remains limited and debated [Unverified as a general mechanism].
- **Delivery**: Efficient, safe delivery of oligonucleotides to tissues outside the liver is the primary barrier to expanding RNAi therapeutics.

### Common Misconceptions

- **"miRNAs and siRNAs are different machineries."** They share Dicer and Argonaute. The difference is the origin of the precursor and the degree of target complementarity.
- **"A miRNA silences a gene completely."** Most animal miRNAs reduce target expression by a modest amount. Switch-like effects arise from combined regulation and feedback.
- **"A seed match means the gene is regulated."** Seed matches occur frequently by chance, and many sites do not mediate repression.
- **"miRNAs act only by blocking translation."** In animals, mRNA destabilization through deadenylation and decay accounts for much of the repression in many systems, and in plants cleavage is common.
- **"RNAi works the same way in all organisms."** Amplification by RdRPs, systemic spread, and nuclear silencing are present in plants, nematodes, and fungi but not in mammals, where long dsRNA triggers an interferon response.
- **"Only AGO proteins that slice can silence."** Non-catalytic Argonautes (for example human AGO1 and AGO4) mediate miRNA repression through TNRC6 and deadenylation.
- **"Knockdown by siRNA is equivalent to a gene knockout."** RNAi reduces transcript levels incompletely and can have seed-mediated off-target effects, so phenotypes should be confirmed with independent reagents or genetic methods.
- **"miRNA genes are always intergenic."** Many lie within introns of host genes, and some are produced by splicing (mirtrons).

**Conclusion**

MicroRNAs and RNA interference form a conserved system of small RNA-guided gene regulation. Dicer produces about 22-nt small RNAs from hairpins or long dsRNA, and Argonaute proteins use these as guides. In animals, miRNAs generally act through seed pairing to 3′ UTR sites and recruit GW182/TNRC6, deadenylases, and decapping factors. siRNAs and plant miRNAs generally direct cleavage through near-perfect pairing. The pathways are regulated at transcription, processing, Argonaute loading, and target-directed degradation, and they integrate with nuclear silencing pathways in yeast, plants, and nematodes. Functionally, miRNAs tune developmental timing, cell identity, immune responses, and metabolism, and their dysregulation contributes to cancer and other diseases. Synthetic siRNAs have become a clinically validated therapeutic class, particularly for liver-expressed targets. The main open problems are the weighting of repression mechanisms, the functional relevance of weak and non-canonical sites, and delivery beyond the liver.

**Related Topics**

- Argonaute and PIWI protein structure and mechanism
- Dicer and Drosha enzymology and RNase III family proteins
- piRNA pathways and transposon silencing
- Heterochromatin formation, H3K9 methylation, and RNA-directed DNA methylation
- Heterochronic pathway and developmental timing in *C. elegans*
- Lin28/let-7 axis and stem cell differentiation
- Post-transcriptional regulation: mRNA decay, deadenylation, and RNA-binding proteins
- P-bodies, stress granules, and RNA granules
- Long noncoding RNAs and circular RNAs as regulators of small RNAs
- Antiviral innate immunity and viral suppressors of RNA silencing
- Oligonucleotide therapeutics: siRNA, ASO, GalNAc and lipid nanoparticle delivery
- CLIP-seq and computational prediction of miRNA targets
- CRISPR interference and genome-wide functional screens
- Plant small RNAs: tasiRNAs, phasiRNAs, and target mimicry