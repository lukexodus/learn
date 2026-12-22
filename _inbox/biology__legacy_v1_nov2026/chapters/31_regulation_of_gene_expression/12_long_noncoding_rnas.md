## Long Noncoding RNAs


### Overview and Definition

**Long noncoding RNAs (lncRNAs)** are RNA transcripts longer than 200 nucleotides that do not encode a functional protein as their primary product. The 200-nt cutoff is an operational convention. It separates lncRNAs from small regulatory RNAs (miRNAs, siRNAs, piRNAs, snoRNAs) and from the size range retained by standard RNA purification protocols. It is not a biological boundary.

Key conceptual points:

- **Pervasive transcription:** Only about 1–2% of the human genome encodes protein-coding exons, yet a large majority of the genome is transcribed at some level. Much of this output consists of noncoding transcripts.
- **Annotation scale:** Curated annotations such as GENCODE list roughly 18,000–20,000 human lncRNA genes (the count varies by release). Aggregated catalogs (for example LncBook and NONCODE) list far more, often exceeding 100,000 genes, with substantially lower confidence per entry.
- **Functional status is heterogeneous:** A small fraction of lncRNAs has been rigorously characterized. Many annotated lncRNAs may be transcriptional by-products, regulatory DNA elements that happen to be transcribed, or functional RNAs. Distinguishing these cases is a central methodological challenge.
- **Coding/noncoding is a spectrum:** Some transcripts annotated as lncRNAs are translated into small peptides (micropeptides), and some mRNAs have RNA-level functions independent of the encoded protein (bifunctional or "coding RNA with noncoding function").

### Historical Context

| Year (approx.) | Milestone |
| --- | --- |
| 1991 | *Xist* (X-inactive specific transcript) is identified as a noncoding transcript expressed only from the inactive X chromosome. *H19* had been described earlier as an imprinted noncoding transcript. |
| 1990s–2000s | Early noncoding transcripts (*Air*/*Airn*, *Kcnq1ot1*, *roX* in *Drosophila*) are linked to imprinting and dosage compensation. |
| 2002–2005 | Genome-scale cDNA (FANTOM) and tiling-array projects reveal widespread noncoding transcription. |
| 2007–2009 | *HOTAIR* is shown to regulate a distant locus in trans. Chromatin signatures (K4–K36 domains) are used to discover large intergenic noncoding RNAs (lincRNAs). |
| 2012 | The ENCODE project reports pervasive transcription and catalogs thousands of lncRNAs. |
| 2010s | Genetic models, CRISPR-based screens, and RNA–chromatin mapping methods (ChIRP, CHART, RAP) mature. |
| 2010s–2020s | Discovery of lncRNA-encoded micropeptides, RNA–protein condensates (paraspeckles), and antisense oligonucleotide (ASO) therapies targeting lncRNAs. |

### Nomenclature

HUGO Gene Nomenclature Committee (HGNC) naming conventions often encode genomic context:

| Symbol pattern | Meaning | Example |
| --- | --- | --- |
| `LINC####` | Long intergenic noncoding RNA | `LINC00473` |
| `-AS1`, `-AS2` | Antisense to a named gene | `CDKN2B-AS1` (ANRIL) |
| `-IT1` | Intronic transcript | `—` |
| `-OT1` | Overlapping transcript | `KCNQ1OT1` |
| `MIR###HG` | miRNA host gene | `MIR17HG` |
| `SNHG#` | Small nucleolar RNA host gene | `SNHG14` |

Many historically named lncRNAs (XIST, HOTAIR, MALAT1, NEAT1) keep their original names.

### Genomic Classification

lncRNAs are classified by their position relative to neighboring genes.

| Class | Definition | Examples |
| --- | --- | --- |
| **lincRNA** (long intergenic) | Transcribed from regions between protein-coding genes, with no overlap | *XIST*, *lincRNA-p21* (*TP53COR1*), *FIRRE* |
| **Antisense (NAT)** | Overlaps a gene on the opposite strand | *TSIX*, *ANRIL*, *BACE1-AS*, *Airn* |
| **Intronic** | Entirely within an intron of another gene | *COLDAIR* (Arabidopsis, intronic sense) |
| **Sense-overlapping** | Overlaps exons of a gene on the same strand | Various |
| **Bidirectional / divergent** | Transcribed from a promoter shared with, and opposite to, a neighboring gene | PROMPTs; *PANDA* (near *CDKN1A*) |
| **Enhancer RNAs (eRNAs)** | Transcribed from active enhancers. Usually short-lived, often non-polyadenylated, and frequently bidirectional. They straddle the size cutoff. | Enhancer-derived transcripts |
| **Pseudogene-derived** | Transcribed from pseudogenes | *PTENP1* |
| **Host-gene lncRNAs** | Host snoRNAs or miRNAs processed from introns | *GAS5*, *SNHG* family, *MIR155HG* |
| **Telomeric** | Transcribed from subtelomeric regions with repeat sequences | *TERRA* |
| **Circular RNAs (circRNAs)** | Covalently closed circles from back-splicing. They are sometimes classed separately from linear lncRNAs. | *CDR1as*/*ciRS-7* |
| **TUCP** | Transcripts of uncertain coding potential | Ambiguous cases |

### Biogenesis and Processing

**Transcription.** Most lncRNAs are transcribed by RNA polymerase II (Pol II). They are typically 5′-capped and often spliced and polyadenylated, like mRNAs. Their promoters carry the active mark H3K4me3, and gene bodies carry H3K36me3, but promoter strength and Pol II density are usually lower than at mRNA genes. A smaller set is transcribed by RNA polymerase III or generated by other routes.

**Splicing and termination.** Compared with mRNAs, lncRNAs generally show:

- Fewer exons on average [approximate].
- Less efficient co-transcriptional splicing.
- Weaker enrichment for splicing enhancer motifs.
- More frequent early termination, which couples to nuclear surveillance (the NEXT/PAXT adaptors and the nuclear exosome).

This is consistent with the observation that U1 snRNP (a spliceosome component that also suppresses premature cleavage and polyadenylation, called "telescripting") engages lncRNAs differently from mRNAs. The magnitude of this effect varies across transcripts and datasets.

**Non-canonical 3′ end formation.** Several well-studied lncRNAs avoid canonical polyadenylation:

| lncRNA | 3′ end mechanism |
| --- | --- |
| *MALAT1* | RNase P cleaves a downstream tRNA-like element (releasing the small mascRNA). A triple-helix structure at the mature 3′ end protects it from exonucleases. |
| *NEAT1_2* (long isoform) | Non-polyadenylated, with a triple-helix 3′ end and tRNA-like processing. The short isoform *NEAT1_1* is polyadenylated. |
| Sno-lncRNAs | Capped by snoRNA sequences at both ends (derived from introns). Examples come from the Prader–Willi region. |
| SPA lncRNAs | 5′ snoRNA-capped and 3′ polyadenylated. |
| circRNAs | Back-splicing generates covalently closed transcripts resistant to exonucleases. |

**RNA modifications.** *N*6-methyladenosine (m6A, installed by METTL3/METTL14 and read by YTH-domain proteins) and other modifications (m5C, pseudouridine, A-to-I editing) regulate lncRNA stability, localization, and protein binding. For example, m6A methylation of XIST (via RBM15/RBM15B) contributes to its silencing function.

**RNA structure.** lncRNAs frequently fold into modular domains with local secondary structures (stem-loops, tetraloops, G-quadruplexes, triple helices). Sequence conservation is often weak, but local structural motifs can be conserved, which is why structure-probing methods are valuable.

### Distinguishing Features Relative to mRNAs

| Property | Typical lncRNA | Typical mRNA |
| --- | --- | --- |
| Expression level | Lower (median) | Higher |
| Tissue/cell-type specificity | Higher | Lower |
| Sequence conservation | Lower, with strongest conservation at promoters and splice sites | Higher |
| Exon number | Fewer on average | More |
| Subcellular enrichment | Frequently nuclear or chromatin-associated | Predominantly cytoplasmic |
| Half-life | Often shorter (many exceptions) | Often longer |
| Coding potential | No long conserved ORF | Long conserved ORF |
| Evolutionary turnover | Rapid; positional (syntenic) conservation is common | Slow |

### Subcellular Localization

Localization is tightly connected to function.

- **Nuclear retention:** Mediated in part by C-rich motifs (for example the SIRLOIN element) bound by hnRNPK, by inefficient export-factor recruitment, by U1 snRNP and splicing-related features, and by chromatin tethering. m6A readers such as YTHDC1 also influence nuclear fate.
- **Chromatin-associated:** Examples include XIST, HOTTIP, and many cis-acting lncRNAs.
- **Nuclear bodies:** *MALAT1* localizes to nuclear speckles, and *NEAT1* is the architectural scaffold of paraspeckles.
- **Cytoplasmic:** Examples include *NORAD*, *TINCR*, and Alu-containing lncRNAs that control mRNA stability or translation.
- **Mitochondria:** Some nuclear-encoded and mitochondrial lncRNAs regulate organelle function. Evidence is gene-specific and sometimes debated.

### Mechanisms of Action

The four-archetype framework (signal, decoy, guide, scaffold) is widely used to organize lncRNA mechanisms. Many lncRNAs combine several modes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" aria-labelledby="lnc-title lnc-desc">
<title id="lnc-title">lncRNA Mechanistic Archetypes (svg_diagram)</title>
<desc id="lnc-desc">Four panels showing signal, decoy, guide and scaffold modes of lncRNA action.</desc>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" stroke="#cccccc" />
<g font-family="Arial, Helvetica, sans-serif" fill="#222222">
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">lncRNA Mechanistic Archetypes (svg_diagram)</text>
<rect x="15" y="45" width="350" height="170" rx="8" fill="#f2f7fc" stroke="#7a9cc6" />
<text x="30" y="68" font-size="14" font-weight="bold" fill="#111111">1. Signal</text>
<text x="30" y="90" font-size="11">Transcription reports cell state or marks</text>
<text x="30" y="104" font-size="11">a regulatory event (e.g., induction).</text>
<line x1="35" y1="195" x2="345" y2="195" stroke="#333333" stroke-width="3" />
<rect x="60" y="183" width="80" height="24" fill="#cfe3f7" stroke="#333333" />
<text x="100" y="199" text-anchor="middle" font-size="10">lncRNA gene</text>
<path d="M140,183 C160,140 180,170 200,145 S235,130 250,150" fill="none" stroke="#c0392b" stroke-width="2.5" />
<text x="205" y="128" text-anchor="middle" font-size="10" fill="#c0392b">lncRNA</text>
<rect x="270" y="183" width="65" height="24" fill="#d8f0d8" stroke="#333333" />
<text x="302" y="199" text-anchor="middle" font-size="10">Target gene</text>
<line x1="255" y1="152" x2="298" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#lnc-arrow)" />
<rect x="395" y="45" width="350" height="170" rx="8" fill="#fcf5f0" stroke="#c99a6b" />
<text x="410" y="68" font-size="14" font-weight="bold" fill="#111111">2. Decoy</text>
<text x="410" y="90" font-size="11">RNA sequesters a protein or miRNA,</text>
<text x="410" y="104" font-size="11">keeping it from its normal target.</text>
<line x1="415" y1="195" x2="725" y2="195" stroke="#333333" stroke-width="3" />
<rect x="640" y="183" width="70" height="24" fill="#d8f0d8" stroke="#333333" />
<text x="675" y="199" text-anchor="middle" font-size="10">Promoter</text>
<ellipse cx="480" cy="150" rx="28" ry="15" fill="#f9d9a8" stroke="#333333" />
<text x="480" y="154" text-anchor="middle" font-size="10">TF</text>
<path d="M508,150 C525,125 540,175 556,150 S585,125 600,150" fill="none" stroke="#c0392b" stroke-width="2.5" />
<text x="560" y="122" text-anchor="middle" font-size="10" fill="#c0392b">lncRNA</text>
<line x1="490" y1="165" x2="636" y2="188" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#lnc-arrow)" />
<text x="563" y="182" text-anchor="middle" font-size="16" font-weight="bold" fill="#c0392b">×</text>
<rect x="15" y="225" width="350" height="170" rx="8" fill="#f3faf3" stroke="#7fb27f" />
<text x="30" y="248" font-size="14" font-weight="bold" fill="#111111">3. Guide</text>
<text x="30" y="270" font-size="11">RNA directs a protein complex to a specific</text>
<text x="30" y="284" font-size="11">genomic locus (cis or trans).</text>
<line x1="35" y1="375" x2="345" y2="375" stroke="#333333" stroke-width="3" />
<rect x="250" y="363" width="85" height="24" fill="#d8f0d8" stroke="#333333" />
<text x="292" y="379" text-anchor="middle" font-size="10">Target locus</text>
<path d="M50,335 C65,310 80,360 95,335 S120,310 135,335" fill="none" stroke="#c0392b" stroke-width="2.5" />
<text x="92" y="305" text-anchor="middle" font-size="10" fill="#c0392b">lncRNA</text>
<ellipse cx="170" cy="335" rx="32" ry="16" fill="#f9d9a8" stroke="#333333" />
<text x="170" y="339" text-anchor="middle" font-size="10">Effector</text>
<line x1="195" y1="347" x2="275" y2="360" stroke="#333333" stroke-width="1.5" marker-end="url(#lnc-arrow)" />
<rect x="395" y="225" width="350" height="170" rx="8" fill="#f6f2fa" stroke="#9b86bd" />
<text x="410" y="248" font-size="14" font-weight="bold" fill="#111111">4. Scaffold</text>
<text x="410" y="270" font-size="11">RNA domains bind several proteins at once,</text>
<text x="410" y="284" font-size="11">assembling a functional complex.</text>
<path d="M420,325 C445,305 470,345 495,325 S545,305 570,325 S620,345 645,325 S695,305 720,325" fill="none" stroke="#c0392b" stroke-width="2.5" />
<text x="570" y="300" text-anchor="middle" font-size="10" fill="#c0392b">lncRNA</text>
<line x1="480" y1="334" x2="480" y2="348" stroke="#333333" stroke-width="1.5" />
<line x1="660" y1="334" x2="660" y2="348" stroke="#333333" stroke-width="1.5" />
<ellipse cx="480" cy="362" rx="34" ry="14" fill="#f9d9a8" stroke="#333333" />
<text x="480" y="366" text-anchor="middle" font-size="10">Protein A</text>
<ellipse cx="660" cy="362" rx="34" ry="14" fill="#c9e4f5" stroke="#333333" />
<text x="660" y="366" text-anchor="middle" font-size="10">Protein B</text>
<text x="380" y="416" text-anchor="middle" font-size="11">Archetypes are not mutually exclusive; one lncRNA can use several modes.</text>
</g>
</svg>

#### 1. Signal

The lncRNA's expression is a readout of a cellular state, developmental stage, or stimulus, and its transcription or transcript marks a regulatory event. Some lncRNAs of this type act primarily through the *act of transcription* (for example, Pol II passage altering local chromatin or interfering with a neighboring promoter), not through the RNA molecule itself.

#### 2. Decoy

The lncRNA binds a regulatory factor (transcription factor, chromatin modifier, RNA-binding protein, or miRNA) and titrates it away from its normal targets.

- ***GAS5***: Contains a hairpin that mimics the DNA response element for the glucocorticoid receptor and binds its DNA-binding domain. This prevents the receptor from activating target genes under growth arrest.
- ***IPS1*** (Arabidopsis): A target mimic for miR399. It contains a motif with a bulge that is not cleaved, thereby sequestering the miRNA.
- ***NORAD***: A cytoplasmic lncRNA with multiple Pumilio response elements that sequesters PUMILIO RNA-binding proteins and thereby maintains genome stability.

**Competing endogenous RNA (ceRNA) hypothesis.** The proposal that lncRNAs (and circRNAs or pseudogene transcripts) broadly regulate mRNAs by competing for shared miRNA binding sites is controversial. Quantitative studies indicate that, for most physiological expression levels, a single lncRNA contributes only a small fraction of total miRNA binding sites, so strong effects require unusually high abundance (see the quantitative section below). Specific cases, such as target-mimic regulation in plants and *CDR1as*/*ciRS-7* with miR-7, are better supported than generalized ceRNA networks.

#### 3. Guide

The lncRNA directs a ribonucleoprotein (RNP) complex to specific genomic sites, in cis (near its own site of transcription) or in trans (at distant loci). Targeting can occur via:

- **RNA–DNA triplex formation:** Triplex-forming sequences in RNA bind purine-rich DNA via Hoogsteen base pairing (examples include *MEG3* and *Khps1*).
- **R-loops:** RNA–DNA hybrids formed at the target locus (for example, TERRA at telomeres).
- **Protein-mediated targeting:** RNA-binding proteins carry the RNA to chromatin.
- **3D proximity:** The lncRNA is transcribed near its target in the folded genome and spreads locally (the dominant mode for cis-acting lncRNAs).

#### 4. Scaffold

The lncRNA provides a platform on which multiple proteins assemble, either to form a complex or to bring distinct enzymatic activities into proximity.

- ***HOTAIR*** (reported model): The 5′ region binds Polycomb Repressive Complex 2 (PRC2, the histone methyltransferase complex whose catalytic subunit EZH2 deposits the repressive H3K27me3 mark), and the 3′ region binds the LSD1/CoREST/REST complex (an H3K4 demethylase assembly), coupling two repressive activities.
- ***NEAT1_2***: Scaffolds paraspeckle assembly through the proteins NONO, SFPQ, and PSPC1.
- ***Firre***: Interacts with hnRNPU and has been proposed to mediate interchromosomal contacts.

### Mechanisms by Regulatory Level

#### Chromatin and Epigenetic Regulation

- **Recruitment of chromatin modifiers:** Polycomb (PRC1/PRC2), MLL/WDR5 (H3K4 methyltransferase), DNA methyltransferases, histone deacetylases.
- **Imprinting:** Allele-specific lncRNAs regulate imprinted clusters (*H19*, *Kcnq1ot1*, *Airn*, *Meg3*, *UBE3A-ATS*).
- **Dosage compensation:** *Xist* in mammals; *roX1*/*roX2* in *Drosophila*, which assist the MSL complex in upregulating the male X chromosome.
- **Vernalization (plants):** *COOLAIR* (antisense) and *COLDAIR* (intronic sense) regulate *FLC* during winter cold through Polycomb-mediated repression.
- **Transcriptional interference:** Transcription through a promoter represses it. Examples include *SRG1* (yeast, represses *SER3*) and mouse *Airn* (silences *Igf2r* through transcription over the promoter, independent of the mature RNA product).

#### Transcriptional Regulation

- **Enhancer-like lncRNAs/eRNAs:** Help assemble Mediator and cohesin at enhancer–promoter loops, or modulate Pol II pause release. Whether eRNAs are functional molecules or by-products of enhancer activity is disputed on a locus-by-locus basis.
- **Promoter competition:** *PVT1* locus elements compete with the *MYC* promoter for enhancer contacts, acting as a DNA element that restrains *MYC* expression.
- **Cofactor modulation:** *Evf2* modulates Dlx transcription factors; *PANDA* sequesters NF-YA (a transcription factor) to limit apoptosis gene expression.

#### Post-transcriptional Regulation

- **Splicing:** *MALAT1* modulates the phosphorylation and distribution of SR splicing factors in nuclear speckles. (*Malat1* knockout mice show mild phenotypes, indicating redundancy or context dependence.)
- **mRNA stability:** Alu-containing lncRNAs (half-STAU1-binding-site RNAs, "1/2-sbsRNAs") base pair with Alu elements in mRNA 3′ UTRs and trigger Staufen1-mediated decay.
- **Translation:** *TINCR* promotes differentiation mRNA stability and translation via STAU1. Antisense lncRNAs can enhance or inhibit translation of overlapping sense mRNAs.
- **miRNA regulation:** Hosting miRNA precursors (*H19* → miR-675), sponging (limited cases), or competing at target sites.

#### Nuclear Architecture and Condensates

- **Paraspeckles:** *NEAT1_2* nucleates assembly, with phase-separation-like properties of core proteins.
- **Nuclear speckles:** *MALAT1* and speckle-associated proteins.
- **Xist condensates:** Xist RNA assembles proteins (SPEN, hnRNPK, and others) into focal compartments on the X chromosome. The role of liquid–liquid phase separation in this process is an active area of research.

#### Micropeptide-encoding Transcripts

Some transcripts annotated as lncRNAs contain short ORFs that produce functional small peptides (typically fewer than 100 amino acids). Examples include myoregulin and DWORF, both regulators of the SERCA calcium pump in muscle. Ribosome profiling (Ribo-seq) and mass spectrometry are used to evaluate such cases.

### Case Studies

#### XIST and X-chromosome Inactivation

In female placental mammals, one of the two X chromosomes is transcriptionally silenced to equalize X-linked gene dosage with males. *XIST* (about 19 kb in human and about 17 kb in mouse) is transcribed from the future inactive X (Xi) and coats it in cis.

Key functional modules:

- **A-repeat:** Binds SPEN (also called SHARP), which recruits the NCoR/HDAC3 corepressor complex. SPEN is required for early gene silencing.
- **B/C repeats:** Recruit hnRNPK, which in turn recruits the non-canonical PRC1 (PCGF3/5-PRC1) to deposit H2AK119ub. This promotes PRC2 recruitment and H3K27me3.
- **Maintenance:** Later layers include DNA methylation, macroH2A incorporation, and SMCHD1-mediated chromosome compaction.
- **Regulation:** The antisense lncRNA *Tsix* represses *Xist* on the active X in mouse; *Jpx* and *Ftx* are positive regulators.

```mermaid
flowchart TD
    A["XIST transcribed from future inactive X"] --> B["XIST RNA spreads in cis across X"]
    B --> C["A-repeat recruits SPEN"]
    C --> D["NCoR / HDAC3 recruited: histone deacetylation and Pol II silencing"]
    B --> E["B/C repeats recruit hnRNPK"]
    E --> F["PCGF3/5-PRC1 deposits H2AK119ub"]
    F --> G["PRC2 recruited: H3K27me3"]
    D --> H["Gene silencing established"]
    G --> H
    H --> I["Maintenance: DNA methylation, macroH2A, SMCHD1 compaction"]
```

#### HOTAIR

*HOTAIR* (about 2.2 kb) is transcribed from the *HOXC* locus but was reported to repress the *HOXD* cluster in trans by scaffolding PRC2 and LSD1/CoREST. It is also overexpressed in several cancers and associated with metastasis. Reports from mouse knockout studies conflict regarding its *in vivo* role in repressing *Hoxd* genes, and PRC2 binds many RNAs with low specificity *in vitro*. For these reasons, HOTAIR is a prominent example of the need for careful, orthogonal validation.

#### H19 and Imprinted Loci

*H19* (about 2.3 kb) is maternally expressed from the *H19/IGF2* imprinted cluster. A differentially methylated imprinting control region (bound by CTCF on the maternal allele) controls enhancer access. *H19* also hosts miR-675. Imprinted lncRNAs such as *Kcnq1ot1* and *Airn* silence neighboring genes on the paternal allele, with distinct mechanisms (chromatin recruitment versus transcriptional interference).

#### MALAT1 and NEAT1

- ***MALAT1*:** About 7–8 kb, highly abundant, nuclear speckle-localized, with a triple-helix 3′ end. Knockout mice are viable with limited phenotypes. It is nonetheless a widely studied cancer-associated biomarker.
- ***NEAT1*:** Two isoforms (*NEAT1_1* of about 3.7 kb and *NEAT1_2* of about 22.7 kb in human). *NEAT1_2* is essential for paraspeckle formation.

#### NORAD, GAS5, and Cytoplasmic Decoys

*NORAD* sequesters PUMILIO proteins to prevent excessive repression of mitotic and DNA-repair mRNAs, protecting chromosomal stability. *GAS5* acts as a glucocorticoid receptor decoy (see above).

#### TERRA

*TERRA* (telomeric repeat-containing RNA) is transcribed from subtelomeric promoters through the telomeric UUAGGG repeats. It forms R-loops at telomeres and interacts with shelterin components, contributing to telomere maintenance and heterochromatin.

#### PVT1

At the 8q24 locus near *MYC*, the *PVT1* promoter competes with the *MYC* promoter for shared enhancers. Experiments indicate that the DNA element has regulatory effects independent of the transcript, illustrating how an annotated lncRNA locus can function as DNA.

### Evolution

- **Rapid turnover:** lncRNA genes are frequently species-specific, and primary sequences are poorly conserved compared with protein-coding exons.
- **Positional (syntenic) conservation:** Some lncRNAs are conserved by genomic position relative to neighboring genes even when sequence similarity is low (for example, *HOTAIR* and *Xist* across mammals).
- **Transposable elements (TEs):** TEs contribute substantially to lncRNA exons and promoters. TE-derived sequences can function as protein-binding modules (repeat insertion domains of lncRNAs).
- **Origin of Xist:** Xist evolved in eutherians from a protein-coding gene (*Lnx3*) through pseudogenization and the insertion of repeat elements.
- **Implication:** Conservation scores are weak evidence for or against function. Methods such as k-mer similarity (for example, SEEKR) compare lncRNAs by shared sequence composition instead of alignment.

### Experimental Toolkit

#### Identification and Annotation

| Goal | Method |
| --- | --- |
| Discover transcripts | Strand-specific RNA-seq (ribo-depleted total RNA plus poly(A)-selected libraries), long-read sequencing (PacBio, Nanopore), CAGE and 3′-end sequencing for ends |
| Assess coding potential | CPAT, CPC2, PhyloCSF, Pfam/HMMER searches |
| Test translation | Ribo-seq, mass spectrometry for micropeptides |
| Define ends | 5′/3′ RACE, CAGE, long reads |

#### Localization

- **Single-molecule RNA FISH (smFISH):** Quantifies copies per cell and subcellular distribution.
- **Subcellular fractionation:** Separates nuclear, chromatin, and cytoplasmic RNA, with fractionation controls (for example *MALAT1* as nuclear and *GAPDH* mRNA as cytoplasmic markers).

#### Interaction Mapping

| Interaction | Methods |
| --- | --- |
| RNA–protein | RIP, CLIP/eCLIP, RNA pull-down with mass spectrometry (for example RAP-MS, ChIRP-MS) |
| RNA–chromatin | ChIRP-seq, CHART-seq, RAP-DNA, iMARGI, GRID-seq |
| RNA–RNA | RNA interactome methods (for example PARIS, SPLASH, LIGR-seq) |
| RNA structure | SHAPE-MaP, DMS-MaP, icSHAPE |

#### Functional Perturbation

| Perturbation | Targets | Interpretation |
| --- | --- | --- |
| **ASO gapmers** | The RNA transcript (RNase H1 cleaves the RNA in the DNA:RNA hybrid, active in the nucleus) | Effect implies a role for the RNA product |
| **siRNA/shRNA** | The RNA (RISC-mediated, more efficient in the cytoplasm but also active in the nucleus) | Same as above, with limitations for nuclear transcripts |
| **CRISPRi** (dCas9-KRAB) | The promoter or transcription (guide RNAs typically placed from −50 to +300 bp around the TSS) | Effect implies the transcription, promoter, or DNA element mattered; may also affect neighboring genes |
| **Poly(A) signal insertion** | Truncates transcription downstream of the insertion | Tests the requirement for full-length transcription |
| **CRISPR deletion** | The DNA element | Removes both RNA and any embedded DNA regulatory element |
| **CRISPR-Cas13** | RNA | Alternative RNA knockdown |
| **Overexpression/rescue** | RNA delivered in trans | Success implies a trans-acting RNA; failure suggests cis action or a DNA element |

**Reading the logic of perturbations.**

| Result pattern | Likely interpretation |
| --- | --- |
| ASO knockdown and CRISPRi both produce the phenotype | RNA is functional (or at least required) |
| CRISPRi and poly(A) insertion produce the phenotype, but ASO does not | Act of transcription, promoter, or DNA element |
| Only DNA deletion produces the phenotype | DNA element within the locus |
| Phenotype rescued by ectopic expression | RNA acts in trans |

Best-practice controls include at least two independent ASOs or guides, non-targeting or mismatched controls, checking expression of neighboring genes (especially for bidirectional promoters), and orthogonal confirmation of the phenotype.

#### Pooled Screens

CRISPRi/CRISPRa libraries and CRISPR deletion libraries targeting lncRNA promoters or exons enable systematic identification of lncRNAs required for proliferation or other phenotypes. Hits require follow-up to separate RNA-dependent effects from DNA-element effects.

### Computational Annotation and Analysis

#### Typical Discovery Workflow

```mermaid
flowchart LR
    A["Stranded RNA-seq reads"] --> B["Splice-aware alignment (STAR/HISAT2)"]
    B --> C["Transcript assembly (StringTie)"]
    C --> D["Merge and compare to reference (gffcompare)"]
    D --> E["Filter: length > 200 nt, class codes, expression"]
    E --> F["Coding potential: CPAT/CPC2, Pfam, PhyloCSF"]
    F --> G["Remove overlaps with known mRNA, rRNA, tRNA, snoRNA, miRNA precursors"]
    G --> H["Candidate lncRNAs"]
    H --> I["Validation: RT-qPCR, RACE, RNA FISH, perturbation"]
```

**Example**

```bash
# 1. Align stranded paired-end RNA-seq
STAR --runThreadN 8 --genomeDir star_index \
     --readFilesIn R1.fq.gz R2.fq.gz --readFilesCommand zcat \
     --outSAMtype BAM SortedByCoordinate --outFileNamePrefix sample_

# 2. Assemble transcripts (--rf = fr-firststrand library)
stringtie sample_Aligned.sortedByCoord.out.bam \
          -G gencode.annotation.gtf --rf -p 8 -o sample.gtf

# 3. Merge across samples and compare to the reference
stringtie --merge -G gencode.annotation.gtf -o merged.gtf gtf_list.txt
gffcompare -r gencode.annotation.gtf -o cmp merged.gtf

# 4. Keep candidate class codes: u (intergenic), x (antisense exonic),
#    i (intronic), j (novel isoform); then filter by length and coding potential
```

Command-line options differ between tool versions, so confirm flags against the installed release. In `gffcompare` output, class code `u` denotes an unknown intergenic transcript, `x` an exonic overlap on the opposite strand, `i` a transcript fully within an intron, and `j` a potentially novel isoform sharing at least one splice junction with a reference transcript.

**Example**

Extract annotated lncRNA transcripts and their lengths from a GENCODE GTF (recent releases label them `lncRNA`; older releases used separate biotypes such as `lincRNA` and `antisense`):

```python
import gzip, re
from collections import defaultdict

attr_re = re.compile(r'(\w+) "([^"]*)"')
exon_len = defaultdict(int)
tx_info = {}

with gzip.open("gencode.annotation.gtf.gz", "rt") as fh:
    for line in fh:
        if line.startswith("#"):
            continue
        f = line.rstrip("\n").split("\t")
        if f[2] != "exon":
            continue
        a = dict(attr_re.findall(f[8]))
        tid = a["transcript_id"]
        exon_len[tid] += int(f[4]) - int(f[3]) + 1
        tx_info[tid] = (
            a["gene_id"],
            a.get("gene_name", ""),
            a.get("transcript_type", a.get("transcript_biotype", "")),
        )

lnc = {
    tid: (g, name, exon_len[tid])
    for tid, (g, name, biotype) in tx_info.items()
    if biotype in {"lncRNA", "lincRNA", "antisense"} and exon_len[tid] > 200
}
print(len(lnc), "lncRNA transcripts >200 nt")
```

**Output**

```text
<N> lncRNA transcripts >200 nt
```

The count depends on the GENCODE release and species. The biotype set should be adapted to the annotation version in use.

#### Tissue Specificity Index

The tissue specificity index $\tau$ ranges from 0 (ubiquitous expression) to 1 (expression in a single tissue):

$$\tau = \frac{\sum_{i=1}^{N}(1-\hat{x}_i)}{N-1}, \qquad \hat{x}_i = \frac{x_i}{\max_j x_j}$$

Here $x_i$ is the expression in tissue $i$ and $N$ is the number of tissues.

**Example**

```python
import numpy as np

def tau(x):
    x = np.asarray(x, dtype=float)
    if x.max() == 0:
        return np.nan
    xhat = x / x.max()
    return (1 - xhat).sum() / (len(x) - 1)

print(round(tau([10, 10, 10, 10]), 3))  # ubiquitous
print(round(tau([10, 0, 0, 0]), 3))     # single-tissue
print(round(tau([10, 5, 0, 0]), 3))     # intermediate
```

**Output**

```text
0.0
1.0
0.833
```

#### Databases and Resources

| Resource | Content |
| --- | --- |
| GENCODE / Ensembl | Reference-quality human and mouse gene annotation, including lncRNAs |
| RefSeq | NCBI curated transcripts |
| LNCipedia | Human lncRNA sequence and annotation compendium |
| LncBook, NONCODE | Large integrated catalogs of lncRNAs across species |
| RNAcentral | Unified noncoding RNA sequence database |
| FANTOM CAT | CAGE-based lncRNA annotations with expression atlas |
| lncRNAdb and literature-curated sets | Experimentally characterized lncRNAs |

### Quantitative Considerations

#### Steady-state Abundance

For a transcript synthesized at rate $k_{syn}$ and degraded with first-order rate constant $k_{deg}$:

$$\frac{d[R]}{dt} = k_{syn} - k_{deg}[R]$$

At steady state:

$$[R]_{ss} = \frac{k_{syn}}{k_{deg}}, \qquad t_{1/2} = \frac{\ln 2}{k_{deg}}$$

A transcript with a short half-life needs high synthesis to remain abundant. Many lncRNAs have low steady-state copy numbers (often well below one copy per cell for the median annotated lncRNA, with highly abundant exceptions such as *MALAT1* and *NEAT1*), which constrains which mechanisms are plausible.

#### Stoichiometry and the ceRNA Model

Under a simplified equilibrium model in which free target concentrations approximate total target concentrations (a model assumption, valid when targets are in excess of the miRNA-loaded silencing complex), the fraction of a miRNA-loaded RISC occupied by target $i$ is:

$$f_i = \frac{[T_i]/K_{d,i}}{1+\sum_j [T_j]/K_{d,j}}$$

where $[T_j]$ is the concentration of binding sites of target $j$ and $K_{d,j}$ is its dissociation constant. A lncRNA can only meaningfully compete when its own term $[T_{lnc}]/K_{d,lnc}$ is a substantial share of the sum, which usually requires high abundance and multiple high-affinity sites. This explains why decoy models are better supported for abundant or repeat-rich RNAs (for example, *CDR1as* with many miR-7 sites) than for the typical low-abundance lncRNA.

The same stoichiometric reasoning applies to chromatin-modifier recruitment. Roughly tens to hundreds of Xist molecules per inactive X are sufficient because the RNA acts as a localized, cooperative nucleation scaffold and does not need to bind every gene directly [approximate].

### Disease Associations

| Area | Examples |
| --- | --- |
| **Cancer** | *HOTAIR* and *MALAT1* overexpression associated with metastasis; *PVT1* at the 8q24 amplicon; *SChLAP1* (interacts with the SWI/SNF chromatin remodeling complex) in aggressive prostate cancer; *PCA3* as a prostate cancer biomarker |
| **Cardiovascular** | *ANRIL* (*CDKN2B-AS1*) at the 9p21 coronary-artery-disease risk locus; developmental lncRNAs such as *Braveheart* and *Fendrr* in heart and lateral plate mesoderm development |
| **Neurological** | *BACE1-AS* (antisense to *BACE1*, linked to amyloid processing); repeat-expansion RNAs in *C9orf72* disease; antisense transcripts at the fragile X locus |
| **Imprinting disorders** | Prader–Willi syndrome (*SNORD116*/*SNHG14* region); Angelman syndrome (*UBE3A-ATS* silences the paternal *UBE3A* allele); Beckwith–Wiedemann syndrome (*KCNQ1OT1*, *H19*) |
| **Immune and metabolic** | Immune-regulating lncRNAs (for example *lincRNA-Cox2*, *NEAT1* in inflammasome and paraspeckle responses) |
| **GWAS** | A large proportion of non-coding disease-associated variants fall in regulatory regions, including lncRNA loci, but linking a variant to the lncRNA (instead of an enhancer or nearby gene) requires functional follow-up |

### Therapeutic and Diagnostic Applications

- **Biomarkers:** *PCA3* is measured in urine to assist biopsy decisions in prostate cancer (an FDA-approved test since 2012). Other lncRNAs are investigated as circulating or tissue biomarkers.
- **Antisense oligonucleotides (ASOs):** Because lncRNAs are often nuclear, RNase H1-recruiting gapmers are effective. In Angelman syndrome, ASOs against *UBE3A-ATS* are intended to unsilence the paternal *UBE3A* allele and have advanced into clinical development [trial status may have changed; verify current registries].
- **Small molecules:** Topoisomerase inhibitors were shown experimentally to reduce *Ube3a-ATS* transcription and unsilence the paternal allele in neurons, a proof of concept.
- **Delivery and specificity challenges:** Tissue targeting, off-target hybridization, and the presence of overlapping genes or DNA regulatory elements at the target locus.

### Controversies and Open Questions

- **Noise versus function:** How many annotated lncRNAs have a biological role? Estimates differ, and evidence for function should accumulate from independent perturbation modes.
- **RNA versus DNA element versus transcription:** Many apparent lncRNA phenotypes arise from the DNA sequence or act of transcription.
- **Cis versus trans:** Most validated lncRNAs act in cis near their site of transcription. Trans-acting examples exist but require stringent rescue evidence.
- **Promiscuous binding:** Chromatin-modifier proteins such as PRC2 bind many RNAs in vitro, so binding does not by itself demonstrate specific regulation.
- **ceRNA networks:** Predicted regulatory networks frequently exceed physiologically plausible stoichiometry.
- **Coding/noncoding boundary:** Translation of small ORFs complicates annotation, and the number of functional micropeptides remains uncertain.
- **Phase separation:** The extent to which lncRNA-nucleated condensates are functionally liquid-like is an open question.

### Best Practices for Studying a Candidate lncRNA

1. Confirm the transcript structure (RACE, long reads) and strand.
2. Assess coding potential with multiple tools and Ribo-seq or mass spectrometry evidence.
3. Determine subcellular localization (smFISH, fractionation) and copy number per cell.
4. Perturb at multiple levels (ASO or Cas13, CRISPRi, poly(A) insertion, deletion), using at least two independent reagents per approach.
5. Check neighboring genes for off-target or cis effects.
6. Perform rescue experiments (trans expression) and, when applicable, allele-specific analyses.
7. Map interactions (CLIP, ChIRP/CHART) and test whether binding is necessary for the phenotype using mutant constructs.
8. Interpret results in light of abundance and stoichiometry.

**Key Points**

- lncRNAs are transcripts longer than 200 nt with no major protein-coding function, classified by genomic position (intergenic, antisense, intronic, bidirectional, enhancer-derived, and others).
- They are generally lower in abundance, more tissue-specific, less conserved in sequence, and more nuclear than mRNAs.
- Mechanisms are summarized by four archetypes: signal, decoy, guide, and scaffold. Many lncRNAs combine modes, and some function through the act of transcription or as DNA elements.
- Well-characterized examples include XIST (X inactivation), HOTAIR (scaffolding, with debated in vivo roles), MALAT1 and NEAT1 (nuclear bodies), NORAD and GAS5 (decoys), and imprinted lncRNAs such as H19 and Airn.
- Rigorous functional claims require orthogonal perturbations, rescue experiments, and attention to stoichiometry.
- lncRNAs are emerging as biomarkers and therapeutic targets (for example, ASOs targeting *UBE3A-ATS*).

**Conclusion**

Long noncoding RNAs form a diverse regulatory layer that shapes chromatin state, transcription, RNA processing, nuclear architecture, and translation. Their study is difficult because annotation is uncertain, abundance is often low, and the RNA, the DNA element, and the act of transcription are experimentally entangled. A combination of careful annotation, localization, interaction mapping, multi-level perturbation, and quantitative reasoning separates functional lncRNAs from transcriptional by-products.

**Related Topics**

- X-chromosome inactivation and dosage compensation
- Genomic imprinting
- Polycomb repressive complexes and histone methylation
- MicroRNAs and RNA interference
- Circular RNAs
- Enhancer RNAs and enhancer–promoter looping
- Nuclear bodies and RNA-based phase separation
- RNA modifications (m6A) and the epitranscriptome
- CRISPR interference and activation screens
- Antisense oligonucleotide therapeutics
- RNA structure probing (SHAPE, DMS-MaP)
- Micropeptides and small ORF translation