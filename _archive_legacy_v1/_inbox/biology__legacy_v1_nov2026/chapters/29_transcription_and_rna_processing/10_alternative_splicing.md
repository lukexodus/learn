## Alternative Splicing


### Overview

**Alternative splicing (AS)** is the regulated process by which a single pre-mRNA (the primary RNA polymerase II transcript of a gene) is spliced in more than one way, so that different combinations of exons, or different portions of exons and introns, are retained in the mature mRNA. Splicing itself is the removal of introns and joining of exons by the **spliceosome**, a dynamic ribonucleoprotein machine composed of five small nuclear RNAs (U1, U2, U4, U5, U6) and numerous proteins. Alternative splicing decides which splice sites that machinery uses.

The result is that one gene can encode multiple transcript isoforms, which may encode proteins with different domains, localizations, activities or stabilities, or may produce transcripts targeted for degradation.

**Key Points**

- High-throughput sequencing studies indicate that the large majority (commonly cited as roughly 90–95%) of human multi-exon genes produce more than one isoform. Exact figures depend on sequencing depth, annotation version and thresholds used to call a minor isoform functional.
- Alternative splicing expands transcriptome and proteome diversity without increasing gene number. Humans have roughly 20,000 protein-coding genes, yet the number of annotated transcript isoforms is several-fold larger.
- Splice-site choice is governed by a combinatorial **splicing code**: cis-acting RNA elements, trans-acting RNA-binding proteins, RNA secondary structure, transcription kinetics and chromatin context.
- Misregulated splicing contributes to many inherited diseases and cancers, and splicing is a therapeutic target.
- Not every detected isoform is functional. Some low-abundance isoforms may reflect splicing noise [Inference].

### Historical Background

- **1977:** Introns were discovered in adenovirus transcripts by the groups of Phillip Sharp and Richard Roberts.
- **1980–1981:** Alternative processing of a single transcript was documented in the immunoglobulin heavy chain gene (membrane-bound versus secreted forms of IgM) and in the calcitonin/CGRP gene, in which tissue-specific processing yields calcitonin in thyroid C cells and CGRP in neurons.
- **1990s–2000s:** Discovery of SR proteins and hnRNPs as antagonistic regulators; identification of enhancer and silencer elements.
- **2000s onward:** Microarrays and then RNA sequencing enabled genome-wide profiling; CLIP-based methods mapped regulator binding sites in vivo.

### Core Concepts: How a Splice Site Is Chosen

A **constitutive** exon is included in essentially all transcripts, while an **alternative** exon is included in only a fraction. The same basic machinery acts on both, so differences arise from the strength of splice sites and the surrounding regulatory landscape.

#### Splice-Site Signals

| Element | Approximate human consensus | Recognized by |
| --- | --- | --- |
| 5′ splice site (5′SS) | `MAG│GURAGU` (M = A/C, R = A/G) | U1 snRNA (initial), later U6 snRNA |
| Branch point | `YNYURAY` | SF1, then U2 snRNA |
| Polypyrimidine tract | ~15–20 nt rich in U/C | U2AF2 (U2AF65) |
| 3′ splice site (3′SS) | `YAG│G` | U2AF1 (U2AF35) |

Weak splice sites, meaning ones that deviate from consensus, are characteristic of many alternative exons. They depend more heavily on auxiliary elements and are more readily altered by regulators or mutations.

#### Exon Definition and Intron Definition

- **Intron definition:** Common in organisms with short introns (such as yeast). Splicing factors assemble across the intron.
- **Exon definition:** Common in vertebrates, where exons are short (median about 120–150 nt) and introns long. U1 snRNP at the downstream 5′SS and U2AF/U2 at the upstream 3′SS communicate across the exon, with SR proteins stabilizing these contacts. Exon-spanning complexes are later converted to cross-intron interactions to permit catalysis.

Exon definition explains why mutations within an exon can cause its skipping and why regulators bound within an exon can have strong effects.

### Basic Patterns of Alternative Splicing

| Pattern | Description | Typical frequency (approximate) |
| --- | --- | --- |
| Cassette exon (skipped exon) | An exon is either included or skipped | Most frequent in vertebrates |
| Alternative 5′ splice site | A different donor within the same exon changes the exon's 3′ boundary | Common |
| Alternative 3′ splice site | A different acceptor changes the exon's 5′ boundary | Common |
| Mutually exclusive exons | One of two (or more) exons is included, never both | Less common |
| Intron retention | An intron is left in the mature transcript | Relatively more frequent in plants and fungi; also physiologically regulated in animals |
| Alternative first exon | Different 5′-terminal exon, usually linked to alternative promoters | Common |
| Alternative last exon (with alternative polyadenylation) | Different 3′-terminal exon | Common |

Frequencies differ by species, tissue and annotation method. As a general trend, exon skipping dominates in vertebrates (particularly mammals), whereas intron retention and alternative 3′/5′ site use account for a larger share in plants and fungi.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 560" width="800" height="560" font-family="sans-serif" font-size="13">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Basic Alternative Splicing Patterns (svg_diagram)</text>

<text x="20" y="66" fill="currentColor" font-weight="bold">1. Cassette exon</text>

<rect x="160" y="48" width="70" height="28" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<rect x="320" y="48" width="70" height="28" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<rect x="480" y="48" width="70" height="28" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<polyline points="230,62 245,40 305,40 320,62" fill="none" stroke="currentColor" stroke-width="1.5" />

<polyline points="390,62 405,40 465,40 480,62" fill="none" stroke="currentColor" stroke-width="1.5" />

<path d="M195,48 C260,6 520,6 515,48" fill="none" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" />

<text x="600" y="66" fill="currentColor">Inclusion vs. skipping of the middle exon</text>

<text x="20" y="146" fill="currentColor" font-weight="bold">2. Alt. 5′ site</text>

<rect x="160" y="128" width="70" height="28" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<rect x="230" y="128" width="40" height="28" fill="`#cfe6ff`" stroke="`#1f4e8c`" stroke-width="2" stroke-dasharray="4,3" />

<rect x="480" y="128" width="70" height="28" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<polyline points="230,142 330,118 480,142" fill="none" stroke="currentColor" stroke-width="1.5" />

<polyline points="270,142 380,112 480,142" fill="none" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" />

<text x="600" y="146" fill="currentColor">Donor site shifted downstream</text>

<text x="20" y="226" fill="currentColor" font-weight="bold">3. Alt. 3′ site</text>

<rect x="160" y="208" width="70" height="28" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<rect x="440" y="208" width="40" height="28" fill="`#ffe9c7`" stroke="`#8c5a1f`" stroke-width="2" stroke-dasharray="4,3" />

<rect x="480" y="208" width="70" height="28" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<polyline points="230,222 335,198 480,222" fill="none" stroke="currentColor" stroke-width="1.5" />

<polyline points="230,222 335,192 440,222" fill="none" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" />

<text x="600" y="226" fill="currentColor">Acceptor site shifted upstream</text>

<text x="20" y="306" fill="currentColor" font-weight="bold">4. Mutually exclusive</text>

<rect x="160" y="288" width="70" height="28" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<rect x="300" y="288" width="60" height="28" fill="`#b9e4b0`" stroke="`#2e7d32`" stroke-width="2" />

<rect x="400" y="288" width="60" height="28" fill="`#e6b9e6`" stroke="`#7b3f7b`" stroke-width="2" />

<rect x="520" y="288" width="70" height="28" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<path d="M230,302 C250,260 280,260 300,302" fill="none" stroke="currentColor" stroke-width="1.5" />

<path d="M360,302 C380,330 520,330 520,302" fill="none" stroke="currentColor" stroke-width="1.5" />

<path d="M230,302 C300,350 380,350 400,302" fill="none" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" />

<path d="M460,302 C480,260 500,260 520,302" fill="none" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" />

<text x="610" y="306" fill="currentColor">Green OR purple exon</text>

<text x="20" y="406" fill="currentColor" font-weight="bold">5. Intron retention</text>

<rect x="160" y="388" width="70" height="28" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<rect x="230" y="388" width="220" height="28" fill="`#eeeeee`" stroke="#666" stroke-width="2" stroke-dasharray="4,3" />

<rect x="450" y="388" width="70" height="28" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<text x="340" y="407" text-anchor="middle" fill="#000">retained intron</text>

<path d="M195,388 C260,350 420,350 485,388" fill="none" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" />

<text x="560" y="406" fill="currentColor">Intron kept in mRNA</text>

<text x="20" y="486" fill="currentColor" font-weight="bold">6. Alt. first / last exon</text>

<rect x="160" y="468" width="60" height="28" fill="`#b9e4b0`" stroke="`#2e7d32`" stroke-width="2" />

<rect x="160" y="508" width="60" height="28" fill="`#e6b9e6`" stroke="`#7b3f7b`" stroke-width="2" />

<rect x="400" y="488" width="70" height="28" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<polyline points="220,482 310,462 400,502" fill="none" stroke="currentColor" stroke-width="1.5" />

<polyline points="220,522 310,530 400,502" fill="none" stroke="`#c0392b`" stroke-width="1.5" stroke-dasharray="5,3" />

<text x="540" y="506" fill="currentColor">Alternative promoter / terminal exon</text>

</svg>

### Regulatory Machinery

#### Cis-Acting Regulatory Elements

| Element | Abbreviation | Typical location | Effect |
| --- | --- | --- | --- |
| Exonic splicing enhancer | ESE | Within exon | Promotes inclusion |
| Exonic splicing silencer | ESS | Within exon | Promotes skipping |
| Intronic splicing enhancer | ISE | Within flanking introns | Promotes inclusion |
| Intronic splicing silencer | ISS | Within flanking introns | Promotes skipping |

Elements are short, degenerate motifs (typically 4–8 nt) that are often redundant. Computational methods identify them by enrichment analysis (for example, RESCUE-ESE and FAS-hex3 approaches) and by massively parallel splicing reporter assays.

#### Trans-Acting Factors

**SR proteins** (SRSF1–SRSF12) contain one or two RNA recognition motifs (RRMs) and a C-terminal arginine/serine-rich (RS) domain. When bound to exonic enhancers, they typically recruit U1 snRNP and U2AF to adjacent splice sites and promote inclusion. Their activity is controlled by phosphorylation (by SRPK and CLK kinases), which affects localization and function.

**hnRNPs** (heterogeneous nuclear ribonucleoproteins), such as hnRNP A1, hnRNP A2/B1, hnRNP H/F and PTBP1 (hnRNP I), often bind silencers and promote skipping. Mechanisms include steric blocking, cooperative spreading along the RNA ("zippering"), and looping out of an exon.

**Tissue-specific regulators**

| Regulator | Primary tissue | Example targets |
| --- | --- | --- |
| RBFOX1/2/3 | Neurons, heart, muscle | Many exons in brain and muscle |
| NOVA1/2 | Neurons | GABA receptor and glycine receptor transcripts |
| PTBP1 / PTBP2 | Broadly expressed (PTBP1); neurons (PTBP2) | Neuronal exons repressed by PTBP1 in non-neuronal cells |
| MBNL1/2/3 | Muscle, heart, brain | Postnatal splicing transitions |
| CELF1 | Heart, muscle (developmentally regulated) | Fetal splicing patterns |
| ESRP1/2 | Epithelial cells | Epithelial isoforms of *FGFR2*, *CD44* |
| RBM20 | Heart | *TTN* (titin) isoforms |
| TRA2A/B, SRSF3 | Broad | Various |

**Position-dependent activity ("RNA maps").** CLIP-seq and RNA-seq data show that the effect of many regulators depends on where they bind relative to the regulated exon. For example, RBFOX binding downstream of an alternative exon commonly promotes inclusion, while binding upstream commonly promotes skipping. Similar position rules have been described for NOVA and PTBP1. Effects are statistical trends and individual exceptions exist.

#### Mechanisms of Enhancer and Silencer Action

- **Enhancers:** SR proteins bound to an ESE recruit U2AF to a weak upstream 3′SS and/or stabilize U1 snRNP at the downstream 5′SS, increasing the probability of exon definition.
- **Silencers:** hnRNPs can compete with U2AF for the polypyrimidine tract (PTBP1 is a canonical example), sterically occlude splice sites, or multimerize across an exon.
- **Antagonistic balance:** Splicing outcome often reflects the relative concentrations and activities of SR proteins and hnRNPs. Changing their ratio can shift the use of competing splice sites in a concentration-dependent way.

### Cotranscriptional and Chromatin-Level Control

Most splicing in mammalian cells begins while the pre-mRNA is still being synthesized, so transcription and splicing influence one another.

- **Kinetic coupling:** Slow RNA polymerase II elongation can widen the time window in which a weak upstream splice site is available before a stronger downstream site is transcribed, often favoring inclusion of weak exons. Fast elongation can favor skipping. The direction of effect is context-dependent and not universal [Inference for any specific exon].
- **Recruitment coupling:** The C-terminal domain (CTD) of RNA polymerase II recruits splicing factors. Promoter identity can influence splicing outcome by changing the complement of factors loaded onto the nascent transcript.
- **Chromatin marks:** Histone modifications such as H3K36me3 are enriched on exons and can recruit splicing regulators through adaptor proteins (for example, the MRG15–PTBP1 link). Nucleosome positioning is enriched at exons relative to introns.
- **DNA methylation and CTCF:** Binding of CTCF to DNA can slow polymerase elongation and promote inclusion of weak upstream exons, and DNA methylation can block this effect. CD45 exon 5 has been used as a model for this mechanism.
- **RNA secondary structure:** Local hairpins can sequester or expose splice sites and regulatory motifs. Long-range pairing is important in some systems (such as the *Dscam* exon 6 cluster).

### Signaling-Dependent and Condition-Dependent Regulation

Splicing responds to cellular state.

- **Phosphorylation cascades:** Signaling through pathways such as PI3K/AKT and MAPK modulates SR protein phosphorylation (for example, AKT phosphorylates SRSF1 and SRPK1) and thereby alters splicing of targets.
- **Membrane depolarization:** Neuronal activity can change splicing of a subset of exons, such as the *STREX* exon in the *KCNMA1* (BK channel) transcript, through CaMK IV-dependent mechanisms.
- **Stress and temperature:** Heat shock and other stresses can cause widespread intron retention and altered splicing.
- **Hypoxia and metabolic state:** Changes in splicing factor levels or modification occur in response to metabolic and oxygen conditions.
- **Regulated intron retention:** In some systems (such as granulocyte differentiation and neuronal activity), retained introns with weak splice sites serve as a transcript-level switch, with nuclear retention and degradation of the unspliced transcript.

### Functional Consequences of Alternative Splicing

#### Effects on the Encoded Protein

- Inclusion or exclusion of **domains** (for example, a transmembrane segment, a kinase domain, a DNA-binding region).
- Changes in **subcellular localization** signals.
- Changes in **protein–protein interaction** surfaces.
- Alterations in **catalytic activity** or **ligand specificity** (for example, *FGFR2* IIIb versus IIIc isoforms bind different FGF ligands).
- Changes in **protein stability** or post-translational modification sites.
- Insertion or deletion of residues in **intrinsically disordered regions**, which are enriched among alternatively spliced segments and can alter regulatory function.
- **Reading-frame changes:** An exon whose length is not divisible by 3 shifts the frame of downstream codons when included or skipped, often producing a premature termination codon (PTC).

#### Effects on the mRNA

- **5′ and 3′ untranslated regions (UTRs):** Alternative first and last exons can alter translational efficiency, microRNA binding sites and mRNA stability elements.
- **Nonsense-mediated decay (NMD) coupling:** Inclusion of a PTC-containing "poison exon," or an out-of-frame skipping event, can direct transcripts to NMD. The rule of thumb in mammals is that a stop codon more than about 50–55 nt upstream of the last exon–exon junction triggers NMD.
- **Regulated unproductive splicing and translation (RUST):** Many splicing factors, notably SR proteins and several hnRNPs, autoregulate by promoting inclusion of poison exons in their own transcripts or by promoting exon skipping that creates a PTC.
- **Nuclear retention and export:** Retained introns can cause transcripts to be held in the nucleus.

The frame-effect of a cassette exon of length $L$ nucleotides can be summarized as:

$$\Delta_{\text{frame}} = L \bmod 3$$

If $\Delta_{\text{frame}} = 0$, inclusion or skipping preserves the downstream reading frame (and adds or removes $L/3$ amino acids). If $\Delta_{\text{frame}} \neq 0$, the frame downstream is shifted, and a PTC is likely to appear within a short distance.

```mermaid
flowchart TD
    A["Pre-mRNA with alternative exon"] --> B{"Regulatory context"}
    B -->|"Enhancers + SR proteins bound; strong U1/U2AF recruitment"| C["Exon included"]
    B -->|"Silencers + hnRNPs bound; weak site recognition"| D["Exon skipped"]
    C --> E{"Exon length divisible by 3?"}
    D --> F{"Skipped exon length divisible by 3?"}
    E -->|"Yes"| G["In-frame isoform with extra domain"]
    E -->|"No"| H["Frameshift: PTC likely"]
    F -->|"Yes"| I["In-frame isoform lacking domain"]
    F -->|"No"| J["Frameshift: PTC likely"]
    H --> K["NMD if PTC is more than ~50-55 nt upstream of last junction"]
    J --> K
    G --> L["Functional protein variant"]
    I --> L
```

### Classic Model Systems

**Example: Drosophila sex determination**

A hierarchical splicing cascade controls somatic sex in *Drosophila melanogaster*.

1. In XX embryos, the *Sex-lethal* (*Sxl*) gene is activated early, and Sxl protein is produced. Sxl binds polyuridine tracts and blocks the use of a default 3′SS in *transformer* (*tra*) pre-mRNA, forcing use of an alternative downstream 3′SS.
2. The resulting functional Tra protein, together with Tra2, binds enhancers in *doublesex* (*dsx*) pre-mRNA and promotes use of a female-specific 3′SS (female exon 4).
3. In XY embryos, Sxl is not produced, *tra* is spliced by default to a form containing a stop codon, and *dsx* is spliced in the male mode, producing DsxM.
4. Female DsxF and male DsxM are transcription factors that direct sex-specific differentiation.

**Example: Dscam**

*Drosophila Dscam* (Down syndrome cell adhesion molecule) contains four clusters of mutually exclusive exons with 12 alternatives (exon 4), 48 (exon 6), 33 (exon 9) and 2 (exon 17). The theoretical number of isoforms is:

$$12 \times 48 \times 33 \times 2 = 38{,}016$$

Each isoform shows isoform-specific homophilic binding, which neurons use to distinguish self from non-self processes (self-avoidance). Selection of exactly one exon per cluster is achieved by long-range RNA base pairing between a docking site and exon-specific selector sequences, together with regulators such as hnRNP proteins and the nonsense-mediated decay pathway, which removes some inappropriately spliced mRNAs.

**Example: Immunoglobulin heavy chain (membrane versus secreted IgM)**

Alternative polyadenylation-site choice and alternative splicing are coupled. In resting B cells, the membrane-bound form (including exons encoding a transmembrane segment) predominates. After activation and differentiation into plasma cells, use of an upstream polyadenylation site and a skipped splice yields the secreted form. Changes in polyadenylation factor levels (such as CstF-64) contribute to this switch.

**Example: Other well-studied cases**

- *FAS* (CD95) exon 6: Inclusion yields the membrane receptor that mediates apoptosis; skipping yields a soluble form that can inhibit apoptosis. Regulated by TIA-1 (promotes inclusion) and PTBP1 (promotes skipping).
- *MAPT* (tau) exon 10: Controls the ratio of 3-repeat to 4-repeat tau (3R:4R, normally about 1:1 in adult human brain). Mutations that alter the ratio cause frontotemporal dementia with parkinsonism (FTDP-17).
- *BCL2L1* (BCL-X): A choice of alternative 5′SS in exon 2 yields the anti-apoptotic Bcl-xL (long) or pro-apoptotic Bcl-xS (short).
- *CD44*: Variable exons (v1–v10) are included in epithelial and cancer cells, with the standard isoform predominating in many other cell types.
- *PKM*: Mutually exclusive exons 9 and 10 yield PKM1 and PKM2. The PKM2 isoform is prominent in many proliferating and cancer cells.
- *TPM1* (α-tropomyosin) and *CALCA* (calcitonin/CGRP): Tissue-specific processing produces distinct proteins.

### Alternative Splicing in Development, Differentiation and Evolution

- **Tissue-specific signatures:** Brain, heart and skeletal muscle show the highest levels of tissue-specific alternative exon inclusion, with brain generally having the highest.
- **Developmental transitions:** Neuronal differentiation, spermatogenesis, cardiac maturation and stem-cell differentiation each involve broad splicing reprogramming. A well-studied example is the PTBP1-to-PTBP2 switch during neuronal differentiation, which is promoted by microRNA-124 repression of PTBP1.
- **Evolution:** Alternative exon usage evolves faster than gene expression levels among closely related species, and species-specific exons often derive from intronic sequences (for example, exonization of *Alu* elements). Exonization of *Alu* sequences typically begins as a low-inclusion "minor" form, which allows new exons to be tested without immediately disrupting the ancestral protein.
- **Gene duplication versus splicing:** Alternative splicing and gene duplication are partly alternative routes to functional diversification.

### Methods for Studying Alternative Splicing

#### Experimental

| Method | Purpose | Notes |
| --- | --- | --- |
| RT-PCR with flanking primers | Detects inclusion and skipping isoforms by amplicon size | Simple and quantitative if cycles are kept in the linear range |
| Quantitative RT-PCR with isoform-specific primers | Measures a specific junction | Requires careful primer design across junctions |
| Minigene reporter assay | Tests effect of cis mutations or trans factors | Context removed from native locus; results may not fully mirror endogenous behavior |
| Massively parallel splicing reporter assay (MPSA) | Measures effects of thousands of variants | Provides data for splicing-code models |
| RNA-seq (short read) | Genome-wide junction-level quantification | Isoform assembly from short reads can be ambiguous |
| Long-read sequencing (PacBio Iso-Seq, Oxford Nanopore) | Full-length isoform structures | Lower throughput; error profiles differ by platform |
| CLIP-seq (HITS-CLIP, PAR-CLIP, iCLIP, eCLIP) | Maps in vivo RNA-binding protein sites | Antibody quality is a limiting factor |
| Splice-switching antisense oligonucleotides | Tests the function of a cis element or redirects splicing | Also therapeutic modality |
| CRISPR genome editing or base editing of splice sites | Introduces precise changes to splice sites or regulatory elements | Can reveal endogenous regulation |

#### Computational

- **Junction-based tools:** rMATS, MAJIQ, LeafCutter, SUPPA2 (transcript-quantification-based), and DEXSeq (exon-usage-based) identify differential splicing between conditions. Statistical models differ among tools, and default parameters vary by version, so results should be validated.
- **Variant effect predictors:** SpliceAI and Pangolin predict splice-altering effects of variants. MaxEntScan scores splice-site strength.
- **Splicing-code models:** Machine learning models trained on sequence features, such as early "splicing code" models and later deep-learning approaches, predict inclusion levels from sequence.

#### Percent Spliced In (PSI)

For a cassette exon, PSI ($\Psi$) estimates the fraction of transcripts that include the exon. A length-normalized estimator from junction reads is:

$$\Psi = \frac{I/\ell_I}{I/\ell_I + S/\ell_S}$$

where $I$ and $S$ are the numbers of reads supporting inclusion and skipping, respectively, and $\ell_I$ and $\ell_S$ are the numbers of distinct junction positions that can generate informative reads for each isoform (commonly 2 for inclusion and 1 for skipping). The change between conditions is:

$$\Delta\Psi = \Psi_{B} - \Psi_{A}$$

Differential splicing analyses commonly require a minimum $|\Delta\Psi|$ (for example, 0.1) and a statistical significance threshold, though cutoffs are arbitrary conventions.

**Example**

The script below computes PSI for two conditions, estimates a binomial-based 95% confidence interval for the inclusion fraction using the Wilson method, and classifies the event. All counts are hypothetical.

```python
import math

def psi(inc, skip, inc_len=2, skip_len=1):
    a, b = inc / inc_len, skip / skip_len
    return a / (a + b)

def wilson_interval(k, n, z=1.96):
    """Wilson 95% interval for a proportion k/n (read-level, not length-normalized)."""
    if n == 0:
        return (float("nan"), float("nan"))
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return center - half, center + half

samples = {"control": (120, 30), "knockdown": (60, 90)}
results = {}
for name, (inc, skip) in samples.items():
    p = psi(inc, skip)
    lo, hi = wilson_interval(inc, inc + skip)
    results[name] = p
    print(f"{name:<10} PSI={p:.3f}  raw inclusion fraction 95% CI=({lo:.3f}, {hi:.3f})")

d = results["knockdown"] - results["control"]
direction = "more skipping" if d < 0 else "more inclusion"
print(f"dPSI = {d:.3f}  ->  {direction} after knockdown")
```

**Output**



```
control    PSI=0.667  raw inclusion fraction 95% CI=(0.723, 0.863)
knockdown  PSI=0.250  raw inclusion fraction 95% CI=(0.320, 0.485)
dPSI = -0.417  ->  more skipping after knockdown
```

The confidence interval is computed on the raw inclusion read fraction (120/150 and 60/150), so it does not bracket the length-normalized PSI. A rigorous analysis would apply the interval to the normalized quantity, or use a count-based model with replicates. The hypothetical data indicate that depleting the factor increases skipping of this exon.

### Alternative Splicing and Disease

Estimates of the share of disease-associated variants that act through splicing vary widely by study (commonly cited ranges extend from roughly 15% to over 30%) [Unverified for any single figure]. Variants can disrupt splice sites, create cryptic splice sites, alter enhancers or silencers, or change splicing factor genes.

| Disease | Gene/Factor | Splicing mechanism |
| --- | --- | --- |
| Spinal muscular atrophy | *SMN1* / *SMN2* | A C→T change at position 6 of *SMN2* exon 7 (c.840C>T) causes frequent exon 7 skipping and a truncated, unstable protein. The underlying mechanism (loss of an ESE versus gain of an ESS) is debated |
| Myotonic dystrophy types 1 and 2 | *DMPK* CUG repeats, *CNBP* CCUG repeats | Repeat RNA sequesters MBNL1 and alters CELF1 activity, reverting many transcripts to fetal splicing patterns (such as *CLCN1* and *INSR* exon 11) |
| Frontotemporal dementia (FTDP-17) | *MAPT* | Mutations alter exon 10 inclusion and the 3R:4R tau ratio |
| Hutchinson–Gilford progeria | *LMNA* | c.1824C>T activates a cryptic 5′SS in exon 11, producing progerin |
| β-thalassemia | *HBB* | Mutations create cryptic splice sites (for example, IVS1-110) or inactivate canonical ones |
| Duchenne muscular dystrophy | *DMD* | Frame-disrupting deletions; therapeutic exon skipping restores frame |
| Familial dysautonomia | *ELP1* (*IKBKAP*) | A splice-site mutation causes tissue-specific exon 20 skipping, especially in neurons |
| Retinitis pigmentosa | *PRPF8*, *PRPF31*, *PRPF3* | Mutations in core tri-snRNP proteins cause retina-specific disease |
| Cancers | *SF3B1* (K700E), *U2AF1* (S34F), *SRSF2* (P95 mutations), *ZRSR2* | Recurrent mutations alter 3′SS selection and exon inclusion. *SF3B1* mutants commonly use cryptic 3′SS approximately 10–30 nt upstream of the canonical site |
| Cancers (isoform switching) | *PKM*, *CD44*, *BCL2L1*, *MKNK2* and others | Shift toward isoforms favoring proliferation, survival or invasion |
| Cystic fibrosis | *CFTR* | Some variants (such as 3849+10kbC>T and certain exon 9 splicing variants) alter splicing; the (TG)m(T)n tract modulates exon 9 skipping |

#### Splicing-Targeted Therapeutics

| Approach | Example | Mechanism |
| --- | --- | --- |
| Splice-switching ASO | Nusinersen (SMA) | Binds the intronic splicing silencer ISS-N1 in *SMN2* intron 7, increasing exon 7 inclusion |
| Small-molecule splicing modifier | Risdiplam (SMA) | Stabilizes U1 snRNP interaction with the *SMN2* exon 7 5′SS |
| Exon-skipping ASO | Eteplirsen (exon 51), golodirsen and viltolarsen (exon 53), casimersen (exon 45) | Skip exons to restore the *DMD* reading frame |
| SF3b modulators | Pladienolide B, spliceostatin A, E7107, H3B-8800 | Bind SF3B1; studied in spliceosome-mutant cancers, with development limited by toxicity for some agents |
| Modified U1 snRNA / exon-specific U1 | Experimental | Strengthens recognition of weak 5′SS |
| CRISPR-based splice-site editing | Experimental | Alters splice-site sequences to change isoform ratios |

### Practical Analysis Workflow

A typical differential alternative splicing study follows these stages.

1. **Experimental design:** Include at least three biological replicates per condition, use stranded poly(A) or ribo-depleted libraries, and aim for sufficient depth (often at least 50–100 million paired-end reads per sample for robust junction detection, though the requirement varies by goal).
2. **Alignment:** Use a splice-aware aligner such as STAR or HISAT2 against a reference genome and annotation.
3. **Event quantification:** Use a tool such as rMATS, LeafCutter or MAJIQ to produce per-event $\Psi$ or intron-cluster usage.
4. **Filtering:** Remove low-coverage events, and apply thresholds on $|\Delta\Psi|$ and false discovery rate.
5. **Annotation:** Classify events by type, predict effects on reading frame, annotate domain changes and NMD susceptibility.
6. **Motif and binding analysis:** Test enrichment of regulator motifs or overlay CLIP-seq data around regulated exons (RNA-map analysis).
7. **Validation:** Confirm key events by RT-PCR or targeted sequencing. Test mechanism with minigenes, mutagenesis and factor perturbation.

```mermaid
flowchart LR
    A["RNA extraction and library preparation"] --> B["Sequencing"]
    B --> C["Splice-aware alignment (STAR / HISAT2)"]
    C --> D["Event quantification (rMATS / LeafCutter / MAJIQ)"]
    D --> E["Filtering: coverage, dPSI, FDR"]
    E --> F["Annotation: frame, domains, NMD"]
    F --> G["Motif enrichment and RNA maps"]
    G --> H["Validation: RT-PCR, minigene, perturbation"]
```

### Common Misconceptions and Caveats

**Key Points**

- **Not every isoform is functional.** Detection of an isoform by RNA-seq does not prove that it is translated or biologically meaningful. Some low-level events likely reflect imperfect splicing fidelity.
- **Protein-level evidence is more limited than transcript-level evidence.** Mass spectrometry detects fewer alternative isoforms than RNA-seq predicts, and the extent to which most alternative isoforms contribute stable, functional proteins remains debated.
- **Inclusion or skipping of an exon does not by itself define the outcome.** The effect of a regulator is context-dependent, including binding position, local RNA structure and competing factors.
- **Minigene results may not translate to endogenous genes.** Missing distant elements or chromatin context can change behavior.
- **Quantitative values depend on method.** PSI estimates can vary with the tool, annotation and read length, so cross-study comparisons need caution.
- **Conservation of splicing patterns is lower than conservation of gene expression** between distantly related species, so findings in one organism should not be assumed to hold in another.

### Conclusion

Alternative splicing is a central layer of gene regulation in which the same pre-mRNA is processed into multiple mRNAs and proteins. Isoform choice is determined by splice-site strength, auxiliary enhancer and silencer elements, antagonistic SR protein and hnRNP activities, tissue-specific regulators, transcription kinetics, chromatin features and RNA structure. The consequences include altered protein domains, changed localization, rewired UTRs and coupling to nonsense-mediated decay. Because it is widespread and finely tuned, misregulation of splicing contributes to many diseases, and splice-switching therapeutics such as nusinersen and risdiplam demonstrate that it can be pharmacologically redirected.

**Related Topics**

- Spliceosome assembly and the catalytic cycle
- Nonsense-mediated mRNA decay and the exon junction complex
- Alternative polyadenylation and 3′ end processing
- Alternative promoter usage and transcription start site selection
- SR protein and hnRNP families
- RNA-binding protein CLIP-seq methods and RNA maps
- Long-read isoform sequencing and transcript annotation
- Splice-altering variants and clinical variant interpretation (SpliceAI, MaxEntScan)
- Antisense oligonucleotide and small-molecule splicing therapeutics
- Cotranscriptional splicing and chromatin regulation
- Circular RNAs and back-splicing
- Trans-splicing and spliced leader RNAs