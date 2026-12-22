## Posttranscriptional Regulation


### Definition and Scope

**Posttranscriptional regulation** is the control of gene expression at the level of RNA after transcription has begun. It covers RNA processing, nuclear export, localization, stability, translation, and RNA-directed regulation by small and long noncoding RNAs. Its endpoint is the amount, location, timing, and isoform of the protein (or functional RNA) a transcript produces. The boundary with posttranslational regulation (protein folding, modification, trafficking, degradation) is conventional.

| Level | Controls | Typical timescale |
| --- | --- | --- |
| Transcriptional | Whether, when, and how often a gene is transcribed | Minutes to hours |
| **Posttranscriptional** | What the RNA looks like, where it goes, how long it lasts, how well it is translated | Seconds to hours |
| Posttranslational | Protein activity, localization, and half-life | Seconds to days |

### Why Posttranscriptional Control Matters

- **Speed and reversibility:** Altering an existing mRNA's translation or stability responds faster than a new round of transcription and protein accumulation.
- **Spatial control:** mRNAs can be transported and translated only where the protein is needed (for example, at synapses or in embryonic poles).
- **Isoform diversity:** Alternative splicing and polyadenylation generate multiple RNA and protein products from one gene. Most multi-exon human genes are alternatively spliced [approximate: reported >90%].
- **Combinatorial and tunable control:** Many RNA-binding proteins (RBPs) and microRNAs act on one transcript, and one regulator can act on hundreds of transcripts.
- **Imperfect mRNA–protein correlation:** In mammalian cell studies, mRNA abundance explains only part of the variance in protein abundance (on the order of 40% in some datasets [approximate]). Translation rates and protein turnover supply much of the rest. The value varies with the cell type and measurement method.

### The mRNA Life Cycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 395" width="800" height="395" role="img" aria-labelledby="ptr-title">
<title id="ptr-title">mRNA Life Cycle and Posttranscriptional Control Points (svg_diagram)</title>
<rect x="0" y="0" width="800" height="395" fill="#ffffff" stroke="#cccccc" />
<g font-family="Arial, Helvetica, sans-serif" fill="#222222">
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">mRNA Life Cycle and Posttranscriptional Control Points (svg_diagram)</text>
<rect x="15" y="45" width="340" height="265" rx="22" fill="#eaf2fb" stroke="#7a9cc6" stroke-width="2" />
<text x="35" y="66" font-size="13" font-weight="bold" fill="#111111">Nucleus</text>
<rect x="375" y="45" width="410" height="265" rx="22" fill="#fbf3e8" stroke="#c99a6b" stroke-width="2" />
<text x="395" y="66" font-size="13" font-weight="bold" fill="#111111">Cytoplasm</text>
<rect x="40" y="80" width="290" height="40" rx="6" fill="#ffffff" stroke="#333333" />
<text x="185" y="105" text-anchor="middle" font-size="12">Pre-mRNA (Pol II transcript)</text>
<rect x="40" y="150" width="290" height="50" rx="6" fill="#ffffff" stroke="#333333" />
<text x="185" y="171" text-anchor="middle" font-size="12">5′ capping, splicing,</text>
<text x="185" y="188" text-anchor="middle" font-size="12">3′ cleavage and polyadenylation</text>
<rect x="40" y="235" width="290" height="50" rx="6" fill="#ffffff" stroke="#333333" />
<text x="185" y="256" text-anchor="middle" font-size="12">Mature mRNP</text>
<text x="185" y="273" text-anchor="middle" font-size="12">(editing, m6A, packaging)</text>
<line x1="185" y1="120" x2="185" y2="150" stroke="#333333" stroke-width="1.5" marker-end="url(#ptr-arrow)" />
<line x1="185" y1="200" x2="185" y2="235" stroke="#333333" stroke-width="1.5" marker-end="url(#ptr-arrow)" />
<line x1="330" y1="260" x2="400" y2="260" stroke="#333333" stroke-width="1.5" marker-end="url(#ptr-arrow)" />
<text x="365" y="250" text-anchor="middle" font-size="10">Export</text>
<text x="365" y="276" text-anchor="middle" font-size="9">NXF1–NXT1</text>
<rect x="400" y="235" width="360" height="50" rx="6" fill="#ffffff" stroke="#333333" />
<text x="580" y="256" text-anchor="middle" font-size="12">Cytoplasmic mRNP</text>
<text x="580" y="273" text-anchor="middle" font-size="12">(localization via RBPs)</text>
<rect x="400" y="150" width="360" height="50" rx="6" fill="#ffffff" stroke="#333333" />
<text x="580" y="171" text-anchor="middle" font-size="12">Translation control</text>
<text x="580" y="188" text-anchor="middle" font-size="12">(eIF4E/4E-BP, eIF2α, uORFs, miRNA–AGO)</text>
<rect x="400" y="80" width="360" height="40" rx="6" fill="#ffffff" stroke="#333333" />
<text x="580" y="105" text-anchor="middle" font-size="12">Decay (deadenylation, decapping, NMD)</text>
<line x1="580" y1="235" x2="580" y2="200" stroke="#333333" stroke-width="1.5" marker-end="url(#ptr-arrow)" />
<line x1="580" y1="150" x2="580" y2="120" stroke="#333333" stroke-width="1.5" marker-end="url(#ptr-arrow)" />
<rect x="15" y="325" width="770" height="55" rx="8" fill="#f3faf3" stroke="#7fb27f" />
<text x="400" y="348" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Regulators acting at every step</text>
<text x="400" y="366" text-anchor="middle" font-size="12">RNA-binding proteins, microRNAs/AGO, RNA modifications (m6A), RNA structure, cis elements in UTRs</text>
</g>
</svg>

| Stage | Location | Key machinery | Typical regulatory inputs |
| --- | --- | --- | --- |
| Capping | Nucleus (co-transcriptional) | RNGTT, RNMT, CMTR1, cap-binding complex | Pol II CTD phosphorylation state |
| Splicing | Nucleus | U1/U2/U4/U5/U6 snRNPs, SR proteins, hnRNPs | cis elements (ESE/ESS/ISE/ISS), chromatin, Pol II speed |
| 3′ end formation | Nucleus | CPSF, CstF, CFIm, poly(A) polymerase | Polyadenylation signal choice |
| Export | Nuclear pore | TREX, NXF1–NXT1 | Exon junction complex, quality control |
| Localization | Cytoplasm | Zip-code-binding RBPs, motor proteins | 3′UTR localization elements |
| Translation | Cytoplasm | eIFs, ribosomes | 5′UTR structure, uORFs, 4E-BPs, eIF2α phosphorylation |
| Decay | Cytoplasm (and nucleus) | CCR4–NOT, DCP2, XRN1, exosome | AU-rich elements, miRNAs, codon optimality, m6A |

### Co-transcriptional and Nuclear Processing

#### 5′ Capping

The 5′ cap is a 7-methylguanosine (m7G) joined to the first transcribed nucleotide by a 5′–5′ triphosphate linkage.

- **Enzymes:** RNGTT (a bifunctional capping enzyme with triphosphatase and guanylyltransferase activities) and RNMT (guanine-N7 methyltransferase). CMTR1 adds 2′-O-methylation to the first transcribed nucleotide (cap1), which helps the cell distinguish its own mRNA from foreign RNA.
- **Timing:** Capping occurs when the nascent RNA is about 20–30 nt long and is coordinated with Pol II C-terminal domain (CTD) phosphorylation.
- **Functions:** Protection from 5′→3′ exonucleases, recruitment of the nuclear cap-binding complex (CBC; CBP80–CBP20) and later cytoplasmic eIF4E, and promotion of splicing and export.

#### Splicing and Alternative Splicing

**Splicing** removes introns from pre-mRNA and joins exons. It is carried out by the spliceosome, a ribonucleoprotein machine built around the U1, U2, U4, U5, and U6 small nuclear RNPs (snRNPs).

**Core signals (major, U2-type introns):**

- 5′ splice site with a conserved GU.
- Branch point adenosine, bound by SF1.
- Polypyrimidine tract, bound by U2AF65.
- 3′ splice site ending in AG, bound by U2AF35.

**Chemistry:** Two sequential transesterification reactions first form a lariat intermediate (the branch-point 2′-OH attacks the 5′ splice site) and then join the exons, releasing a lariat intron. A minor spliceosome (U11/U12/U4atac/U6atac) handles a small fraction of introns (U12-type).

**Exon definition:** In vertebrates, where exons are short and introns long, splice sites are often recognized across the exon. SR proteins bound to exonic splicing enhancers (ESEs) help recruit U2AF and U1 snRNP across the exon.

**Modes of alternative splicing:**

| Mode | Description | Example |
| --- | --- | --- |
| Cassette (skipped) exon | An exon is included or skipped | *Fas* exon 6 (membrane versus soluble receptor) |
| Alternative 5′ splice site | Different donor sites within an exon | *BCL2L1* (Bcl-xL versus Bcl-xS) |
| Alternative 3′ splice site | Different acceptor sites | *Tra* in *Drosophila* sex determination |
| Mutually exclusive exons | One of two exons is used | *Dscam* in *Drosophila* (up to 38,016 isoforms) |
| Intron retention | An intron remains in the mature RNA | Detained introns that delay maturation or trigger decay |
| Alternative first/last exon | Linked to alternative promoters or polyadenylation | Many tissue-specific isoforms |

**Regulation of splice site choice:**

- **cis elements:** ESEs and ISEs (intronic splicing enhancers) promote inclusion. ESSs and ISSs (silencers) promote skipping.
- **trans factors:** SR proteins (Ser/Arg-rich) generally promote inclusion when bound to exons. hnRNP proteins (for example hnRNP A1 and PTBP1) generally repress. The same factor can have opposite effects depending on where it binds (a position-dependent "splicing code"). Tissue-restricted regulators include NOVA, RBFOX, MBNL, and PTBP2.
- **Coupling to transcription:** Pol II elongation rate and chromatin marks influence splice site choice. Slow elongation tends to favor weaker splice sites.
- **Structure:** RNA secondary structure can occlude or present splicing signals.
- **Exon junction complex (EJC):** Deposited about 20–24 nt upstream of exon–exon junctions, it carries a splicing "memory" that influences export, translation, and nonsense-mediated decay.

**Illustrative mechanism (*Drosophila* sex determination):** In females, the RBP Sex-lethal (Sxl) binds a poly-U tract at the *transformer* (*tra*) 3′ splice site and blocks U2AF. This forces use of a downstream 3′ splice site and produces functional Tra protein. In males, the default site is used and the mRNA contains a premature stop codon.

#### 3′ End Formation and Alternative Polyadenylation

Most eukaryotic mRNAs are cleaved and polyadenylated at the 3′ end.

- **Signals:** The AAUAAA hexamer (polyadenylation signal, PAS) is recognized by CPSF (via WDR33 and CPSF30). Downstream GU-rich elements are bound by CstF. UGUA motifs are bound by CFIm (NUDT21/CPSF5).
- **Cleavage:** The endonuclease CPSF73 cuts about 10–30 nt downstream of the PAS.
- **Polyadenylation:** Poly(A) polymerase adds a tail of roughly 200–250 A residues in mammals, stimulated by nuclear poly(A)-binding protein PABPN1. Mature tails are later shortened in the cytoplasm.
- **Histone mRNAs (replication-dependent):** Most lack poly(A) tails and end in a conserved stem-loop bound by SLBP, with U7 snRNP guiding cleavage.

**Alternative polyadenylation (APA):** Many human genes carry more than one PAS [approximate: a majority]. In tandem-3′UTR APA the coding sequence is unchanged but the 3′UTR length differs, which changes the number of miRNA sites, AU-rich elements, and RBP motifs. Proliferating and transformed cells tend toward shorter 3′UTRs, and differentiated and neuronal cells toward longer ones, but the effect on stability and translation is context dependent.

#### RNA Editing

**RNA editing** changes the RNA sequence relative to the genomic template.

| Type | Enzyme | Change | Example |
| --- | --- | --- | --- |
| A-to-I | ADAR1, ADAR2 (act on double-stranded RNA) | Inosine is read as G by the translation machinery | *GRIA2* Q/R editing by ADAR2 reduces Ca²⁺ permeability of AMPA receptors |
| C-to-U | APOBEC1 (with A1CF) | Can create a stop codon | *APOB* editing converts Gln codon CAA to UAA, producing truncated ApoB48 in intestine and full-length ApoB100 in liver |
| U insertion/deletion | Guide RNAs, editosome | Extensive remodeling | Kinetoplastid mitochondrial mRNAs |

In humans, most A-to-I editing occurs in inverted Alu repeats that form double-stranded RNA. ADAR1 editing marks endogenous dsRNA as "self" and prevents inappropriate innate immune activation.

#### RNA Modifications (the Epitranscriptome)

**N6-methyladenosine (m6A)** is the most abundant internal modification of mammalian mRNA.

- **Writers:** METTL3–METTL14 (with WTAP) methylate adenosines in DRACH motifs (D = A/G/U, R = A/G, H = A/C/U), enriched near stop codons and in 3′UTRs.
- **Erasers:** FTO and ALKBH5.
- **Readers:** Nuclear YTHDC1 (splicing, export). Cytoplasmic YTHDF1/2/3 (the extent to which paralogs have distinct functions is debated). IGF2BP proteins (often stabilizing). YTHDF2 recruits CCR4–NOT and promotes decay.
- **Effects:** Stability, translation, splicing, export, and decay, all context dependent.

Other modifications include m5C, pseudouridine (Ψ), and N1-methyladenosine. Synthetic modifications such as N1-methylpseudouridine reduce innate immune sensing and improve translation of therapeutic mRNAs.

#### Nuclear Export and Surveillance

- **Bulk mRNA export:** The TREX complex (THO, the helicase UAP56/DDX39B, and ALYREF) couples to splicing and loads the export receptor NXF1 (TAP) with its partner NXT1 (p15). NXF1 interacts with FG-repeat nucleoporins to cross the nuclear pore. At the cytoplasmic face, the helicase DDX19 (stimulated by Gle1 and inositol hexakisphosphate) remodels the mRNP and releases NXF1.
- **Other export receptors:** Exportin-5 (pre-miRNAs), Exportin-t (tRNAs), and CRM1/XPO1 (snRNAs, ribosomal subunits, and certain mRNAs). Some viruses use CRM1 to export unspliced RNA (HIV Rev–RRE).
- **Surveillance:** Aberrant or unprocessed RNAs are retained and degraded by the nuclear exosome with adaptors such as the NEXT and PAXT complexes (MTR4-based). Some intron-retaining transcripts are held in the nucleus until a signal triggers their splicing.

### RNA-Binding Proteins and cis-Regulatory Elements

RBPs recognize sequence or structural motifs in RNA and assemble messenger ribonucleoprotein particles (mRNPs).

- **Scale:** Roughly 1,500 human proteins are annotated as RBPs [approximate; the count depends on the criteria used].
- **Common domains:** RNA recognition motif (RRM), K-homology (KH), CCCH zinc fingers, double-stranded RNA-binding domain, PUF/Pumilio repeats, DEAD-box helicase core, and intrinsically disordered regions that can promote condensate formation.
- **cis elements:** 5′UTR structures and uORFs, coding-region features (codon usage, m6A), and 3′UTR elements (AU-rich elements, miRNA sites, localization zip codes, cytoplasmic polyadenylation elements).
- **RNA regulon model:** Related mRNAs (for example those encoding functionally linked proteins) may share cis elements and be coordinately regulated by a common RBP or miRNA. This idea has strong support for specific RBPs, but the generality of coordination across all RBPs remains unsettled.

### mRNA Localization

mRNA localization concentrates transcripts, and hence protein synthesis, in specific cellular regions.

**Mechanisms:**

- **Active transport:** RBPs bind zip-code elements (mostly in 3′UTRs) and link the mRNA to kinesin, dynein, or myosin motors that move along microtubules or actin. The mRNA is typically translationally repressed in transit.
- **Diffusion and anchoring:** Random movement followed by capture at the destination.
- **Local protection:** Selective stabilization at the destination with degradation elsewhere.

**Examples:**

| mRNA | System | Role |
| --- | --- | --- |
| *bicoid* | *Drosophila* embryo | Anterior localization sets up the Bicoid morphogen gradient |
| *oskar* | *Drosophila* oocyte | Posterior localization for germ plasm assembly |
| *ASH1* | Budding yeast | She2–She3–Myo4 transports it to the daughter bud, where Ash1 represses mating-type switching |
| β-actin | Fibroblasts, neurons | ZBP1/IMP1 binds a zip code and positions the mRNA at the leading edge or in dendrites |
| *CaMKIIα*, *Arc* | Neuronal dendrites | Local translation supports synaptic plasticity |

### mRNA Stability and Decay

Decay rates differ widely among mRNAs. Median half-lives reported in large-scale studies are roughly tens of minutes in yeast, minutes in bacteria, and several hours in mammalian cells [approximate; values depend on the method and cell type]. Transcripts for regulatory proteins (transcription factors, cytokines, cell-cycle regulators) tend to be less stable, and housekeeping transcripts more stable.

#### Core Decay Pathways

```mermaid
flowchart TD
    A["Mature mRNA: cap + body + poly-A tail"] --> B["Deadenylation: PAN2-PAN3, then CCR4-NOT"]
    B --> C["5′→3′ route: decapping by DCP2 with DCP1, EDC4, Pat1, LSM1-7, DDX6"]
    C --> D["XRN1 degrades body 5′→3′"]
    B --> E["3′→5′ route: exosome with SKI complex"]
    E --> F["DcpS scavenges cap remnant"]
    A --> G["Endonucleolytic cleavage: SMG6, AGO2, RNase L, IRE1"]
    G --> H["Fragments degraded by XRN1 and exosome"]
```

- **Deadenylation-dependent decay (dominant for most mRNAs):** The poly(A) tail is shortened first by PAN2–PAN3 (initial trimming) and then by the CCR4–NOT complex (deadenylases CNOT6/6L and CNOT7/8). The cap is then removed by DCP2, and XRN1 degrades the body 5′→3′. Alternatively, the exosome (with the SKI complex) degrades the body 3′→5′, and DcpS hydrolyzes the cap remnant.
- **Endonucleolytic decay:** SMG6 (in nonsense-mediated decay), AGO2 (RISC "slicer" activity), RNase L (interferon response), and IRE1 (regulated IRE1-dependent decay, RIDD) cleave internally, and the fragments are cleared by XRN1 and the exosome.

#### Determinants of mRNA Stability

| Determinant | Mechanism | Example |
| --- | --- | --- |
| AU-rich elements (AREs, containing AUUUA motifs) in 3′UTRs | TTP (ZFP36), BRF1, KSRP, and AUF1 destabilize, with TTP recruiting CCR4–NOT. HuR (ELAVL1) generally stabilizes | *TNF*, *FOS*, *MYC*. TTP-deficient mice show systemic inflammation through excess TNF |
| Stem-loop elements | Roquin recognizes constitutive decay elements | *TNF* 3′UTR |
| m6A | YTHDF2 recruits CCR4–NOT | Many mRNAs, context dependent |
| miRNAs | AGO–TNRC6 recruits deadenylases (see the small RNA section) | Widespread |
| Codon optimality | Decoding speed of codons influences decay through ribosome–CCR4–NOT interactions | Reported in yeast, zebrafish, *Drosophila*, and human cells |
| Poly(A) tail length and PABPC | Longer tails with PABPC protect from decapping and decay | General |
| 3′UTR length and APA | Changes the repertoire of elements | Tandem APA isoforms |

#### Surveillance Pathways

**Nonsense-mediated decay (NMD):** Degrades mRNAs with premature termination codons (PTCs) and some physiological targets. In mammals, a stop codon located more than about 50–55 nt upstream of the last exon–exon junction typically triggers NMD (the "50–55 nt rule"). A long 3′UTR can also trigger it.

- **Core factors:** UPF1 (an RNA helicase), UPF2, UPF3B, the kinase SMG1 (phosphorylates UPF1), and SMG5/6/7. SMG6 is the endonuclease, and SMG5–SMG7 recruit decapping and deadenylation factors.
- **Physiological role:** Removes truncated-protein-encoding transcripts and regulates a fraction of normal mRNAs. Many splicing factors autoregulate by producing "poison exon" isoforms that are degraded by NMD (alternative splicing coupled to NMD).

**Nonstop decay (NSD):** Targets mRNAs lacking a stop codon, using Ski7/HBS1L-type factors and the exosome.

**No-go decay (NGD) and ribosome-associated quality control (RQC):** Respond to stalled or collided ribosomes. Dom34/PELO–Hbs1/HBS1L factors release stalled ribosomes, an endonucleolytic cleavage occurs near the stall, and factors such as ZNF598 recognize collided ribosomes.

#### Cytoplasmic Granules

- **P-bodies** contain decay and repression factors (DCP1/2, XRN1, LSM1–7, DDX6, CCR4–NOT). Visible P-bodies are not required for decay, and much degradation occurs outside them.
- **Stress granules** (G3BP1, TIA1) accumulate stalled translation initiation complexes during stress and are generally reversible. Both granule types show properties consistent with liquid–liquid phase separation, and the functional importance of the phase-separated state is an active research question.

### Translational Control

Translational control is the regulation of how efficiently an mRNA is translated into protein. It most often acts on initiation, which is typically rate limiting.

#### Canonical Cap-Dependent Initiation

1. **eIF4F assembly at the cap:** eIF4E (cap-binding), eIF4G (scaffold), and eIF4A (DEAD-box helicase). eIF4G also binds poly(A)-binding protein (PABPC), bringing the 5′ and 3′ ends into proximity (the "closed-loop" model).
2. **43S pre-initiation complex:** The 40S subunit with eIF1, eIF1A, eIF3, eIF5, and the ternary complex (eIF2–GTP–Met-tRNAᵢ).
3. **Scanning:** The complex scans 5′→3′ to the first AUG in a favorable Kozak context. The consensus is gccRccAUGG, where the purine at −3 and G at +4 are the most influential.
4. **Subunit joining:** The 60S subunit joins with the help of eIF5B, and elongation begins.

#### Major Regulatory Nodes

| Node | Mechanism | Outcome |
| --- | --- | --- |
| **mTORC1 → 4E-BP** | Hypophosphorylated 4E-BP sequesters eIF4E. mTORC1 phosphorylation of 4E-BP releases it | Growth signals promote cap-dependent translation, especially of 5′TOP mRNAs (via LARP1) and structured 5′UTRs |
| **eIF2α phosphorylation** | Phosphorylation at Ser51 by PERK (ER stress), GCN2 (amino acid shortage), PKR (viral dsRNA), or HRI (heme deficiency) inhibits the GEF eIF2B | Reduces ternary complex, lowers global translation, and selectively increases translation of mRNAs such as *ATF4* (the **integrated stress response**) |
| **uORFs** | Short upstream ORFs capture scanning ribosomes | Usually reduce main-ORF translation. Can create stress-inducible translation (ATF4, yeast GCN4) |
| **IRES elements** | Structured RNA recruits ribosomes without a free 5′ end or full eIF4F | Viral (poliovirus, HCV) and proposed cellular IRESs. Many cellular IRES claims are disputed |
| **IRE/IRP** | Iron regulatory proteins bind iron-responsive elements | See below |
| **Cytoplasmic polyadenylation** | CPEB binds CPE motifs (UUUUAU) and, once phosphorylated, promotes poly(A) tail extension | Activates dormant mRNAs in oocytes, early embryos, and neurons |
| **RBPs and miRNAs** | FMRP, Pumilio/Nanos, and miRNA–AGO complexes repress translation | Local or tissue-specific repression |
| **Elongation control** | eEF2 kinase phosphorylates eEF2 and slows elongation. Codon usage and tRNA supply affect speed | Global and transcript-specific effects |

**ATF4 and delayed reinitiation (a model):** The *ATF4* mRNA has two uORFs, with the second overlapping the main ORF out of frame. When ternary complex is abundant, ribosomes reinitiate at the second uORF and miss the *ATF4* start codon. When eIF2α is phosphorylated and ternary complex is scarce, scanning ribosomes take longer to reacquire it, bypass the second uORF start, and initiate at the *ATF4* ORF. ATF4 then activates stress-response genes. The small-molecule ISRIB (a research tool that reactivates eIF2B) reverses some effects of this pathway.

**Iron homeostasis through IRE–IRP regulation (a classic reciprocal circuit):**

- **Ferritin mRNA** has an iron-responsive element (IRE) in its 5′UTR. When iron is low, iron regulatory proteins (IRPs) bind the IRE and block 43S recruitment, so ferritin is not made. When iron is high, IRP1 acquires an Fe–S cluster and becomes the enzyme cytosolic aconitase, IRP2 is degraded, and ferritin is translated.
- **Transferrin receptor 1 mRNA** has IREs in its 3′UTR. When iron is low, IRP binding stabilizes the mRNA and increases receptor synthesis.

#### Elongation, Termination, and Recoding

- **Programmed ribosomal frameshifting:** Used by retroviruses (HIV *gag-pol*) and coronaviruses (the ORF1a/1b junction) to produce a fusion polyprotein.
- **Stop-codon recoding:** Selenoprotein mRNAs use a SECIS element in the 3′UTR to recode UGA as selenocysteine.
- **Termination and readthrough:** Termination efficiency depends on sequence context. Readthrough can be exploited experimentally and therapeutically for some nonsense mutations [efficacy is variable].

### Small RNA-Mediated Regulation

#### microRNAs

**MicroRNAs (miRNAs)** are about 22-nt RNAs that guide Argonaute (AGO) proteins to target mRNAs. The first miRNA, *lin-4*, was found in *C. elegans* in 1993, followed by *let-7* in 2000. The 2024 Nobel Prize in Physiology or Medicine recognized miRNA discovery (Victor Ambros and Gary Ruvkun). RNA interference by double-stranded RNA (Fire and Mello) was recognized in 2006.

```mermaid
flowchart TD
    A["miRNA gene transcribed by Pol II: pri-miRNA hairpin"] --> B["Microprocessor: Drosha + DGCR8 cleavage"]
    B --> C["pre-miRNA, about 60-70 nt, 2-nt 3′ overhang"]
    C --> D["Exportin-5 + RanGTP: nuclear export"]
    D --> E["Dicer + TRBP cleavage in cytoplasm"]
    E --> F["about 22-nt miRNA duplex"]
    F --> G["Loading onto AGO protein; passenger strand discarded"]
    G --> H["Mature RISC: guide strand + AGO + TNRC6"]
    H --> I{"Pairing with target"}
    I -->|"Extensive complementarity, AGO2"| J["Endonucleolytic slicing"]
    I -->|"Seed pairing, nt 2-8"| K["Deadenylation by CCR4-NOT, decapping, decay, translational repression"]
```

**Target recognition in animals:**

- The miRNA **seed** (nucleotides 2–8 from the 5′ end) pairs with complementary sites, mostly in 3′UTRs. Site types, from strongest to weakest, are 8mer (seed match plus an A opposite nucleotide 1), 7mer-m8 (match to nucleotides 2–8), 7mer-A1, and 6mer.
- Complementarity is partial, so one miRNA can regulate hundreds of mRNAs. A large fraction of human protein-coding genes carry conserved miRNA sites [approximate: reported >60%].
- In plants, near-perfect complementarity typically leads to AGO1 slicing.

**Repression mechanism:** AGO binds the scaffold protein TNRC6 (GW182 family), which recruits CCR4–NOT and PAN2–PAN3. Deadenylation is followed by decapping and decay, and translation is also repressed. In many mammalian datasets, mRNA destabilization accounts for most of the steady-state repression, with translational repression important especially early [relative contributions vary by system]. Typical effects per target are modest (often well under two-fold), consistent with a role in fine-tuning and buffering noise.

**Regulation of miRNA biogenesis:** LIN28 (with the terminal uridylyl transferases TUT4/TUT7) oligouridylates pre-*let-7*, blocking Dicer and marking it for degradation by DIS3L2. *let-7* targets include *RAS*, *MYC*, and *HMGA2*.

**Examples:**

- **miR-122** in liver stimulates hepatitis C virus replication by binding its 5′ region, which is an unusual positive effect.
- **miR-15a/16-1** deletion is common in chronic lymphocytic leukemia (targets include *BCL2*).
- **miR-21** is overexpressed in many cancers.

#### siRNAs and piRNAs

- **siRNAs:** About 21–23-nt duplexes with near-perfect complementarity to a target. AGO2 slices the target mRNA. Synthetic siRNAs are used experimentally and therapeutically (patisiran, approved in 2018, was the first siRNA drug; others include givosiran, lumasiran, and inclisiran, which use GalNAc conjugates to target the liver).
- **piRNAs:** 24–31-nt RNAs bound to PIWI-clade proteins, abundant in the germline. They silence transposons through post-transcriptional slicing (the "ping-pong" amplification cycle) and transcriptional silencing.

### Bacterial Posttranscriptional Control

Bacterial mRNAs generally lack introns and caps, are often polycistronic, and are translated co-transcriptionally. They are short lived (half-lives of minutes).

- **Small regulatory RNAs (sRNAs):** Often act with the chaperone Hfq. They base-pair with target mRNAs, usually near the ribosome-binding site, to block translation and recruit RNase E. Examples include RyhB (iron-sparing response), MicF, and OxyS. Some sRNAs activate: DsrA opens an inhibitory hairpin in the *rpoS* 5′ leader to allow translation.
- **Riboswitches:** RNA elements in the 5′UTR with a ligand-binding aptamer and an expression platform (a terminator or a sequestered Shine–Dalgarno sequence). Ligands include thiamine pyrophosphate (TPP), S-adenosylmethionine, lysine, FMN, and glycine. Eukaryotic TPP riboswitches regulate splicing in some fungi and plants.
- **RNA thermometers:** Temperature-sensitive structures that occlude the ribosome-binding site until heating. In *Listeria monocytogenes*, the *prfA* 5′UTR melts at 37°C to allow translation of the virulence regulator PrfA.
- **Decay machinery:** RNase E initiates decay (within the degradosome, with PNPase, RhlB, and enolase). Polyadenylation in bacteria generally promotes degradation, unlike the stabilizing role of eukaryotic poly(A) tails.

### Quantitative Frameworks

#### mRNA Abundance and Response Time

For an mRNA synthesized at rate $k_{syn}$ and degraded with first-order rate constant $k_{deg}$, with $m$ the mRNA concentration:

$$\frac{dm}{dt} = k_{syn} - k_{deg}\,m$$

The solution is:

$$m(t) = m_{ss} + (m_0 - m_{ss})\,e^{-k_{deg}t}, \qquad m_{ss} = \frac{k_{syn}}{k_{deg}}, \qquad t_{1/2} = \frac{\ln 2}{k_{deg}}$$

**Consequences:**

- Steady-state abundance depends equally on synthesis and decay. Doubling $k_{syn}$ and halving $k_{deg}$ together produce a four-fold change in $m_{ss}$.
- The time to move halfway to a new steady state equals the mRNA half-life, regardless of the size of the change.
- The time to reach 90% of the change is $t_{90} = \ln(10)/k_{deg} \approx 3.32\,t_{1/2}$. For an mRNA with $t_{1/2} = 0.5$ h, $t_{90} \approx 1.66$ h. For $t_{1/2} = 10$ h, $t_{90} \approx 33.2$ h.
- Unstable mRNAs can change level quickly (suited to signaling responses), while stable mRNAs buffer fluctuations.

#### Protein Output

With $p$ the protein concentration, $k_{tl}$ the translation rate per mRNA, and $k_p$ the protein degradation rate constant:

$$\frac{dp}{dt} = k_{tl}\,m - k_p\,p, \qquad p_{ss} = \frac{k_{tl}\,k_{syn}}{k_p\,k_{deg}}$$

This shows that transcription, mRNA decay, translation, and protein turnover contribute multiplicatively to steady-state protein level.

#### Translation Efficiency

Ribosome profiling defines translation efficiency (TE) for a gene as:

$$TE = \frac{\text{normalized ribosome-protected fragment density}}{\text{normalized mRNA abundance}}$$

#### Percent Spliced In

For a cassette exon, the percent spliced in (PSI, $\Psi$) is the fraction of transcripts that include the exon. With length-normalized inclusion reads $I$ and skipping reads $S$:

$$\Psi = \frac{I}{I+S}$$

#### Poly(A) Tail Length and Translation

Newly synthesized mRNA has a tail of roughly 200–250 nt, and steady-state tails in somatic cells are much shorter. In oocytes and early embryos, tail length correlates strongly with translation efficiency. In most somatic cells, the correlation is weak [observations from transcriptome-wide tail-length profiling; may vary by cell type].

### Experimental and Computational Methods

| Question | Methods |
| --- | --- |
| mRNA half-life | Transcription inhibitors (actinomycin D, α-amanitin; these perturb cell physiology), metabolic labeling (4-thiouridine, 5-ethynyluridine; SLAM-seq, TimeLapse-seq), reporter chases |
| Translation efficiency | Polysome profiling, ribosome profiling (footprints of about 28–30 nt with 3-nt periodicity), puromycin-based labeling, reporter assays |
| Splicing | RNA-seq with differential splicing tools (rMATS, MAJIQ, LeafCutter), RT-PCR, minigene assays, long-read isoform sequencing |
| RNA–protein interactions | CLIP variants (HITS-CLIP, PAR-CLIP, iCLIP, eCLIP), RIP, RNA pull-down with mass spectrometry, RNA Bind-n-Seq |
| miRNA targeting | AGO-CLIP, dual-luciferase 3′UTR reporters with mutated seed sites, miRNA mimics and inhibitors, prediction tools (TargetScan, miRDB) |
| Localization | Single-molecule RNA FISH, MS2/PP7 live-cell tagging, subcellular fractionation |
| m6A and modifications | MeRIP-seq, miCLIP, nanopore direct RNA sequencing |
| cis element function | Massively parallel reporter assays, CRISPR editing of UTR elements, saturation mutagenesis |
| Causal tests | RBP knockout or degron depletion, splice-switching antisense oligonucleotides, rescue with wild-type or mutant constructs |

### Worked Examples

**Example**

Estimate an mRNA half-life from a transcription-block time course by fitting $\ln(m) = \ln(m_0) - k_{deg}\,t$:

```python
import numpy as np

t = np.array([0, 1, 2, 4, 8], dtype=float)         # hours after transcription block
m = np.array([1.0, 0.7071, 0.5, 0.25, 0.0625])     # relative mRNA remaining

slope, intercept = np.polyfit(t, np.log(m), 1)
k_deg = -slope
print(f"k_deg     = {k_deg:.4f} per hour")
print(f"half-life = {np.log(2) / k_deg:.2f} hours")
```

**Output**

```text
k_deg     = 0.3466 per hour
half-life = 2.00 hours
```

In real data, fits should include replicates and a check that decay is approximately first order, because many mRNAs show biphasic decay and transcription inhibitors alter cell physiology.

**Example**

Classify miRNA seed-match sites for human *let-7a* (UGAGGUAGUAGGUUGUAUAGUU) in a 3′UTR fragment. The seed core pairs with miRNA nucleotides 2–7. The base immediately 5′ of the core pairs with nucleotide 8 (a C here, complementary to the G at position 8). The base immediately 3′ of the core is the A opposite nucleotide 1.

```python
import re

def revcomp_rna(s):
    comp = {"A": "U", "U": "A", "G": "C", "C": "G"}
    return "".join(comp[b] for b in reversed(s))

mirna = "UGAGGUAGUAGGUUGUAUAGUU"             # let-7a
core = revcomp_rna(mirna[1:7])                # complement of nt 2-7 -> "UACCUC"
m8_base = revcomp_rna(mirna[7])               # complement of nt 8 -> "C"

utr = "GGAUCUACCUCAAGGCUACCUCUUAUACCUCAGC"

for m in re.finditer(f"(?=({core}))", utr):
    i = m.start()
    m8 = i > 0 and utr[i - 1] == m8_base
    a1 = i + 6 < len(utr) and utr[i + 6] == "A"
    kind = "8mer" if (m8 and a1) else "7mer-m8" if m8 else "7mer-A1" if a1 else "6mer"
    print(i, kind)
```

**Output**

```text
5 8mer
16 7mer-m8
25 7mer-A1
```

Each line gives the 0-based start of the 6-nt core and the site type. Seed matches alone are poor predictors of repression. Real prediction tools add features such as conservation, site position within the 3′UTR, local AU content, and site accessibility.

**Example**

Compute PSI for a cassette exon from junction read counts. Two junctions support inclusion, so their counts are averaged to account for the extra length, and one junction supports skipping:

```python
def psi(inc_upstream, inc_downstream, skip):
    inc = (inc_upstream + inc_downstream) / 2
    return inc / (inc + skip)

print(psi(80, 60, 30))   # exon mostly included
print(psi(10, 14, 48))   # exon mostly skipped
```

**Output**

```text
0.7
0.2
```

### Disease and Therapeutics

| Area | Posttranscriptional mechanism | Example |
| --- | --- | --- |
| **Spinal muscular atrophy** | *SMN2* exon 7 is mostly skipped, so little full-length SMN protein is made | Nusinersen (an antisense oligonucleotide blocking an intronic silencer, approved 2016) and risdiplam (a small molecule that promotes U1 snRNP binding at the exon 7 5′ splice site, approved 2020) increase exon 7 inclusion |
| **Myotonic dystrophy type 1** | CUG repeat expansion in *DMPK* 3′UTR RNA sequesters MBNL1 and alters CELF1 activity | Misregulated splicing of targets such as *INSR* and *CLCN1* |
| **Cancer** | Recurrent mutations in splicing factors (for example *SF3B1*), APA shifts, oncogenic miRNAs (miR-21), loss of tumor-suppressor miRNAs (miR-15a/16-1) | SF3B1 mutations alter 3′ splice site choice |
| **Fragile X syndrome** | CGG expansion silences *FMR1*, eliminating the translational repressor FMRP | Excess translation of FMRP targets |
| **Integrated stress response disorders** | eIF2B mutations (vanishing white matter disease); chronic ISR activation implicated in some neurodegenerative models | Altered stress-regulated translation |
| **Inflammation** | Dysregulated ARE-mediated decay | TTP-deficient mice develop excess TNF |
| **Nonsense mutations** | PTCs trigger NMD and reduce protein output | Readthrough and NMD-inhibition strategies are under investigation |
| **Viral subversion** | Host shutoff and cap exploitation | Poliovirus 2A protease cleaves eIF4G. SARS-CoV-2 Nsp1 blocks the 40S mRNA channel. Influenza snatches host caps |

**RNA therapeutics:** Splice-switching oligonucleotides, siRNAs, miRNA mimics and inhibitors, and mRNA vaccines and therapeutics all exploit posttranscriptional biology. For synthetic mRNAs, the cap structure, UTR design, poly(A) tail, and nucleoside modifications (for example N1-methylpseudouridine, recognized in the 2023 Nobel Prize in Physiology or Medicine) determine stability, translation, and immune sensing.

### Controversies and Open Questions

- **mRNA–protein discordance:** How much of protein-level variation reflects translation and protein degradation, and how much reflects measurement noise and technical limits, remains under study.
- **miRNA mechanism:** The relative roles and order of translational repression and mRNA decay are debated and depend on cell type and time point.
- **Cellular IRESs:** Many proposed cellular IRESs may reflect cryptic promoters, splicing, or other artifacts, and rigorous controls are needed.
- **m6A reader specificity:** Whether YTHDF paralogs have distinct or largely redundant functions is actively debated.
- **Condensates:** The functional significance of phase separation for P-bodies, stress granules, and other RNP assemblies is not settled.
- **Ribosome heterogeneity:** Whether "specialized ribosomes" selectively translate subsets of mRNAs is an open question [Inference: evidence is stronger for modifications and associated factors than for distinct ribosome types].
- **Quantitative generality:** Model parameters (half-lives, per-target miRNA effect sizes) differ across organisms, cell types, and methods, so values quoted here are approximate.

### Summary of Regulatory Layers

| Layer | Core machinery | Key cis elements | Typical output |
| --- | --- | --- | --- |
| Capping | RNGTT, RNMT, CMTR1 | 5′ end | Protection, recruitment of cap-binding proteins |
| Splicing | Spliceosome, SR proteins, hnRNPs | Splice sites, ESE/ESS/ISE/ISS | Isoform choice |
| 3′ end processing | CPSF, CstF, CFIm | PAS, GU-rich, UGUA | Tail addition, 3′UTR length |
| Editing and modification | ADARs, APOBEC1, METTL3–METTL14, YTH proteins | Double-stranded regions, DRACH motifs | Sequence change, fate changes |
| Export | TREX, NXF1–NXT1 | EJC deposition | Cytoplasmic access |
| Localization | RBPs and motors | Zip codes (3′UTR) | Spatially restricted protein synthesis |
| Decay | CCR4–NOT, DCP2, XRN1, exosome, NMD | AREs, codon optimality, miRNA sites | Half-life control |
| Translation | eIFs, ribosomes, 4E-BPs, eIF2 kinases | uORFs, IRES, IRE, Kozak, CPE | Protein output |
| Small RNAs | Drosha, Dicer, AGO, TNRC6 | miRNA seed sites | Repression, slicing |

**Key Points**

- Posttranscriptional regulation controls RNA processing, export, localization, stability, and translation, and shapes the final protein output of a gene.
- Alternative splicing and polyadenylation generate isoform diversity, and RNA editing and modifications add further layers.
- mRNA half-life and synthesis rate together set steady-state abundance, and half-life determines how fast an mRNA level can change: $m_{ss} = k_{syn}/k_{deg}$ and $t_{1/2} = \ln 2/k_{deg}$.
- Deadenylation by CCR4–NOT followed by decapping and exonucleolytic decay is the dominant route for eukaryotic mRNA turnover. NMD, NSD, and NGD act as quality control.
- Translation is controlled mainly at initiation (mTORC1–4E-BP, eIF2α phosphorylation, uORFs, IRE–IRP, cytoplasmic polyadenylation).
- miRNAs, siRNAs, and piRNAs guide AGO or PIWI proteins to targets, typically producing modest, widespread repression in animals.
- Splice-switching oligonucleotides, siRNAs, and engineered mRNAs show that posttranscriptional mechanisms are therapeutic targets.

**Conclusion**

Posttranscriptional regulation provides a fast, spatially precise, and combinatorial layer of control that sits between a gene's transcription and its protein product. Regulation at each step is carried out by RBPs, small RNAs, RNA modifications, and cis-acting elements. Together they determine which RNA isoform is made, where it goes, how long it persists, and how efficiently it is translated. Quantitative models of synthesis, decay, and translation clarify how these layers combine, and the experimental toolkit for each layer is increasingly mature. Many mechanisms remain context dependent and incompletely resolved.

**Related Topics**

- Long noncoding RNAs and circular RNAs
- RNA interference and the RISC pathway
- Nonsense-mediated decay and ribosome-associated quality control
- The integrated stress response
- mTOR signaling and translational control
- Spliceosome structure and splicing mechanism
- Alternative polyadenylation and 3′UTR biology
- The epitranscriptome (m6A and other modifications)
- RNA granules and biomolecular condensates
- Ribosome profiling and translatomics
- Riboswitches and bacterial small RNAs
- RNA therapeutics (antisense oligonucleotides, siRNA, mRNA vaccines)