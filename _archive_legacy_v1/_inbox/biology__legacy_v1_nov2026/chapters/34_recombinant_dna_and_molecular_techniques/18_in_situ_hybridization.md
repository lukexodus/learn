## In Situ Hybridization


### Overview

**In situ hybridization (ISH)** is a family of techniques that uses a labeled, single-stranded nucleic acid **probe** to locate a complementary DNA or RNA sequence directly within fixed cells, tissue sections, or whole-mount specimens. Because the specimen's morphology is preserved, ISH reports not only whether a sequence is present but also **where**: in which cell type, in which subcellular compartment, and on which chromosome or chromosomal region.

ISH has two major branches:

- **RNA ISH** detects transcripts (mRNA, noncoding RNA, viral RNA, microRNA) and maps gene expression patterns in tissues and embryos.
- **DNA ISH** detects genomic sequences on chromosomes or in nuclei, including **fluorescence in situ hybridization (FISH)** for gene copy number, translocations, and chromosome identification.

**Key Points**

- ISH relies on Watson-Crick base pairing between a probe and its target under controlled temperature, salt, and denaturant conditions called **stringency**.
- Probes may be RNA (riboprobes), DNA (oligonucleotides, PCR products, plasmid inserts, BACs), or synthetic analogs (LNA, PNA). Labels may be haptens (digoxigenin, biotin, DNP), fluorophores, or enzymes, and detection may be chromogenic (CISH) or fluorescent.
- Specimen preparation (fixation, permeabilization, and protease or heat treatment) is as important as the probe because it controls target retention and probe accessibility.
- Controls (sense probe, positive-control probe, RNase or DNase pretreatment, no-probe) are required to interpret specificity.
- Modern methods (RNAscope, HCR, smFISH, MERFISH, seqFISH, spatial transcriptomics) extend ISH to single-molecule sensitivity and highly multiplexed, transcriptome-scale readouts.
- Signal intensity, background, and optimal conditions vary with tissue type, fixation, probe design, and target abundance, so the numerical values below are typical starting points rather than guarantees.

### Historical Background

| Milestone | Contribution |
| --- | --- |
| 1969 | Gall and Pardue, and John and colleagues, report in situ hybridization with radiolabeled probes to localize ribosomal DNA in *Xenopus* oocytes |
| 1970s | Radioactive ISH (³H, ³⁵S, ¹²⁵I) used to map repetitive DNA and genes on chromosomes |
| 1977–1981 | Rudkin and Stollar, and Langer-Safer and colleagues, develop non-radioactive labeling (antibody-based and biotin-based detection) |
| 1980s | Digoxigenin labeling and enzyme-linked detection become widespread; FISH adopted in cytogenetics |
| 1989–1990s | Riboprobe-based whole-mount ISH becomes standard in developmental biology (*Drosophila*, zebrafish, mouse, chick) |
| 1990s | Comparative genomic hybridization (CGH), spectral karyotyping (SKY), and multicolor FISH (M-FISH) introduced |
| 1998 | Femino and colleagues demonstrate single-molecule detection of mRNA with multiple fluorescent oligonucleotides |
| 2008 | Raj, Tyagi, and colleagues popularize smFISH with multiple singly labeled oligonucleotide probes |
| 2012–2014 | Branched DNA amplification (RNAscope) and hybridization chain reaction (HCR) improve sensitivity and specificity in tissues |
| 2015 onward | Multiplexed error-robust FISH (MERFISH), seqFISH, and related imaging-based spatial transcriptomics expand ISH to thousands of genes |

### Principles of Nucleic Acid Hybridization

**Refreshers for terms used below:** *hybridization* is the annealing of complementary single-stranded nucleic acids through base pairing; the *melting temperature* $T_m$ is the temperature at which half of a duplex is dissociated; *stringency* describes how strictly mismatched hybrids are discriminated, increased by higher temperature, lower salt, and higher denaturant concentration.

A widely used approximation for the $T_m$ of DNA–DNA hybrids longer than about 100 bases in the presence of formamide is:

$$T_m = 81.5 + 16.6\log_{10}[\mathrm{Na}^+] + 0.41(\%\mathrm{GC}) - \frac{600}{L} - 0.63(\%\,\text{formamide})$$

where $[\mathrm{Na}^+]$ is the monovalent cation concentration in mol/L, $\%\mathrm{GC}$ is the percent guanine plus cytosine of the probe, and $L$ is the duplex length in base pairs. RNA–RNA and RNA–DNA hybrids are more stable than DNA–DNA hybrids of the same sequence, so the effective $T_m$ is higher (commonly cited as about 10 to 15 °C higher for RNA–RNA hybrids; this is approximate). For short oligonucleotides (below about 30 nt), nearest-neighbor thermodynamic models are more accurate than this equation.

Hybridization is generally performed at about 15 to 25 °C below the calculated $T_m$ and washed at or near $T_m - 5$ to $T_m - 10$ °C equivalent stringency to remove imperfectly matched probes.

**Factors controlling hybridization**

| Factor | Effect |
| --- | --- |
| Temperature | Higher temperature increases stringency and reduces mismatched hybrids |
| Salt (SSC, NaCl) | Lower salt increases stringency by weakening duplex stabilization |
| Formamide | Lowers $T_m$ so that high-stringency hybridization can be done at lower, tissue-friendly temperatures (commonly 30 to 50% formamide) |
| Probe length | Longer probes anneal more stably but penetrate tissue less well |
| Probe concentration | Higher concentration speeds hybridization but raises background |
| Dextran sulfate | Excluded-volume agent that increases effective probe concentration and rate |
| Blocking nucleic acids (Cot-1 DNA, tRNA, salmon sperm DNA) | Reduce nonspecific binding; Cot-1 suppresses repetitive-sequence signal in DNA FISH |
| Time | Typically overnight (12 to 20 h) for riboprobes; shorter for oligonucleotide probes |

### Types of ISH

```mermaid
flowchart TD
    A["In situ hybridization"] --> B["RNA ISH"]
    A --> C["DNA ISH"]
    B --> B1["Radioactive ISH"]
    B --> B2["Chromogenic ISH: DIG or biotin probes with AP or HRP"]
    B --> B3["Fluorescent RNA ISH: smFISH, HCR, RNAscope"]
    B --> B4["Multiplexed imaging: MERFISH, seqFISH, STARmap"]
    C --> C1["FISH on metaphase chromosomes"]
    C --> C2["Interphase FISH on nuclei"]
    C --> C3["Chromogenic ISH: CISH, SISH"]
    C --> C4["Oligopaint and chromosome painting"]
    C --> C5["Fiber-FISH and DNA halo"]
```

| Type | Target | Readout | Typical use |
| --- | --- | --- | --- |
| Radioactive ISH | RNA or DNA | Autoradiography (³⁵S, ³H, ³³P) | Legacy; sensitive for low-abundance transcripts in sections |
| Chromogenic ISH (CISH) | RNA or DNA | Brightfield color deposit (e.g., NBT/BCIP purple, DAB brown) | Whole-mount embryos, clinical pathology, permanent slides |
| Fluorescence ISH (FISH) | DNA or RNA | Fluorescence microscopy | Cytogenetics, copy number, translocations, subcellular RNA |
| Single-molecule FISH (smFISH) | RNA | Individual fluorescent spots | Absolute transcript counts per cell, transcriptional bursting |
| Branched DNA / RNAscope | RNA | Chromogenic or fluorescent spots | Formalin-fixed paraffin-embedded (FFPE) tissue with high specificity |
| HCR RNA-FISH | RNA | Fluorescent amplification | Whole-mount and thick specimens, multiplexing |
| Multiplexed FISH (MERFISH, seqFISH) | RNA | Combinatorial barcoding across imaging rounds | Spatial transcriptomics at single-cell resolution |
| Oligopaint | DNA | Fluorescent chromosome territories or loci | Chromosome painting, 3D genome architecture |

### Probe Design and Labeling

#### Probe Types

| Probe type | Length | Advantages | Limitations |
| --- | --- | --- | --- |
| **Riboprobes (cRNA)** made by in vitro transcription (T7, T3, SP6 RNA polymerase) | 300–1500 nt | Very stable RNA–RNA hybrids; high specificity; RNase digestion after hybridization removes unhybridized probe | RNase-sensitive; require a template with a polymerase promoter; poor tissue penetration if too long |
| **DNA probes** (nick translation, random-primed, PCR-labeled, plasmid or BAC) | 100 bp to >100 kb | Easy labeling; BAC/fosmid probes for locus-specific FISH | Double-stranded DNA probes require denaturation and can reanneal with themselves |
| **Synthetic oligonucleotide probes** | 20–100 nt | Reproducible; sequence-specific; allow discrimination of closely related sequences; excellent tissue penetration | Single probe gives weak signal, so tiling sets of many oligos (e.g., 20–48 per transcript) are used for smFISH |
| **LNA (locked nucleic acid) probes** | 18–25 nt | Higher affinity and mismatch discrimination; used for microRNAs | Higher cost; $T_m$ must be carefully tuned |
| **PNA (peptide nucleic acid) probes** | 15–18 nt | Neutral backbone gives strong, salt-independent binding; used for telomere and centromere FISH | Limited length; specialized |
| **Padlock and rolling-circle probes** | ~70–100 nt | Highly specific detection of single-nucleotide variants | More complex enzymology |

#### Probe Design Principles

- Select target regions with unique sequence; check by BLAST or alignment against the transcriptome or genome to avoid cross-hybridization with paralogs and repetitive elements.
- For **riboprobes**, avoid regions with long repeats or high homology to related genes; 3′ UTR regions are often chosen to improve specificity for gene family members, although this depends on the gene.
- For **smFISH oligonucleotides**, target about 20-nt segments, spaced at least 2 nt apart, with GC content of roughly 40 to 60% and uniform predicted $T_m$; avoid secondary structure and sequences that overlap repeats.
- For **DNA FISH**, include Cot-1 DNA (to block human repetitive elements) when the probe contains repeats.
- Include a **sense (control) probe** with the same sequence as the target mRNA (not complementary to it) to evaluate nonspecific binding.

#### Labeling Strategies

| Label | Type | Detection |
| --- | --- | --- |
| **Digoxigenin (DIG)** | Hapten (steroid from *Digitalis*) | Anti-DIG antibody conjugated to alkaline phosphatase (AP), peroxidase (HRP), or a fluorophore |
| **Biotin** | Hapten | Streptavidin/avidin conjugates; endogenous biotin in some tissues (e.g., liver, kidney) can cause background |
| **Fluorescein (FITC), DNP** | Hapten | Anti-hapten antibodies |
| **Direct fluorophores** (Cy3, Cy5, Alexa dyes, Quasar) | Fluorescent | Direct imaging; no antibody step |
| **Radioisotopes** (³⁵S, ³H, ³²P, ³³P) | Radioactive | Film or emulsion autoradiography |
| **Quantum dots, gold particles** | Particle | Fluorescence or electron microscopy |

**Labeling methods**

- **In vitro transcription** with labeled UTP (e.g., DIG-11-UTP) generates riboprobes.
- **Nick translation or random priming** incorporates labeled dUTP into DNA probes.
- **PCR labeling** incorporates labeled nucleotides during amplification.
- **Terminal transferase tailing or chemical conjugation** labels the ends of oligonucleotides.

### Principle and Workflow of RNA ISH

```mermaid
flowchart TD
    A["Collect tissue or embryos"] --> B["Fix: 4% paraformaldehyde"]
    B --> C["Embed and section, or keep whole-mount"]
    C --> D["Permeabilize: proteinase K or heat, detergent"]
    D --> E["Post-fix; acetylation to reduce background"]
    E --> F["Prehybridize with blocking agents"]
    F --> G["Hybridize with labeled probe overnight at defined temperature"]
    G --> H["Stringency washes: SSC, formamide; RNase A for riboprobes"]
    H --> I["Block; incubate with antibody or amplification reagents"]
    I --> J["Develop signal: chromogen or fluorophore"]
    J --> K["Counterstain, mount, and image"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 360" width="820" height="360" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="820" height="360" fill="#ffffff" stroke="#999999" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Probe Hybridization and Indirect Detection (svg_diagram)</text>

<text x="30" y="60" font-weight="bold" fill="`#111111`">1. Probe anneals to target RNA in fixed tissue</text>

<line x1="40" y1="100" x2="440" y2="100" stroke="`#333333`" stroke-width="4" />

<text x="30" y="92" fill="`#333333`">5′</text>

<text x="446" y="92" fill="`#333333`">3′</text>

<text x="240" y="125" text-anchor="middle" fill="`#333333`">Target mRNA</text>

<line x1="140" y1="82" x2="340" y2="82" stroke="`#d9534f`" stroke-width="4" />

<text x="240" y="72" text-anchor="middle" fill="`#a02020`">Labeled antisense probe (DIG)</text>

<circle cx="140" cy="82" r="7" fill="`#f9d29d`" stroke="`#333333`" />

<circle cx="340" cy="82" r="7" fill="`#f9d29d`" stroke="`#333333`" />

<text x="30" y="175" font-weight="bold" fill="`#111111`">2. Antibody-enzyme conjugate binds the hapten</text>

<path d="M330 215 L340 195 L350 215" fill="none" stroke="`#333333`" stroke-width="2" />

<rect x="318" y="215" width="44" height="22" fill="`#9ec9f5`" stroke="`#333333`" />

<text x="340" y="231" text-anchor="middle" fill="`#111111`" font-size="11">AP</text>

<circle cx="340" cy="190" r="7" fill="`#f9d29d`" stroke="`#333333`" />

<text x="380" y="210" fill="`#333333`">Anti-DIG antibody-AP</text>

<text x="30" y="275" font-weight="bold" fill="`#111111`">3. Enzyme converts substrate to a colored precipitate</text>

<rect x="30" y="288" width="140" height="36" fill="`#e8e8e8`" stroke="`#333333`" />

<text x="100" y="311" text-anchor="middle" fill="`#111111`">NBT/BCIP</text>

<text x="185" y="311" fill="`#333333`">→ AP →</text>

<rect x="245" y="288" width="200" height="36" fill="`#c9b6e8`" stroke="`#333333`" />

<text x="345" y="311" text-anchor="middle" fill="`#111111`">Insoluble purple product</text>

<text x="800" y="348" text-anchor="end" fill="`#555555`" font-size="11">Not drawn to scale. Colors are illustrative only.</text>

</svg>

#### 1. Fixation

Fixation stabilizes morphology and retains nucleic acids.

- **4% paraformaldehyde (PFA)** in PBS is the standard cross-linking fixative; duration depends on tissue size (minutes for cultured cells, hours to overnight for tissue). Over-fixation reduces probe access, and under-fixation loses RNA and morphology.
- **Methanol, ethanol, or Carnoy's fixative** are precipitating fixatives sometimes used for specific applications (e.g., chromosome spreads use methanol:acetic acid 3:1).
- **FFPE tissue** is widely used in pathology; formalin cross-linking and heat during embedding require **antigen/target retrieval** (heat in citrate or EDTA buffer) and protease digestion before hybridization.
- **RNase control:** for RNA ISH, use RNase-free solutions (DEPC-treated or nuclease-free water), clean glassware, and wear gloves, because RNases degrade targets and riboprobes.

#### 2. Sectioning and Mounting

- **Cryosections** (about 5–20 µm) retain RNA well; mount on charged (e.g., Superfrost Plus) slides.
- **Paraffin sections** (about 3–7 µm) preserve morphology for archival samples.
- **Whole-mount specimens** (embryos, larvae, dissected organs) are processed intact; extended permeabilization and washing times are needed because of limited probe penetration.

#### 3. Permeabilization and Pretreatment

- **Proteinase K** digestion (typically on the order of 1–20 µg/mL for minutes) removes proteins that mask the target; over-digestion damages morphology and under-digestion reduces signal.
- **Heat-induced epitope/target retrieval** can replace or supplement protease treatment.
- **Detergents** (Triton X-100, Tween-20, SDS) assist penetration.
- **Acetylation** with acetic anhydride in triethanolamine reduces electrostatic background by blocking positively charged groups.
- For DNA FISH, **RNase A treatment** removes RNA to prevent cross-hybridization, followed by pepsin treatment and denaturation.

#### 4. Hybridization

- **Hybridization buffer** commonly contains 50% formamide, 5× SSC, blocking nucleic acids (tRNA, salmon sperm DNA), Denhardt's solution or blocking reagent, and dextran sulfate.
- Probe concentration is typically on the order of 0.1–1 µg/mL for riboprobes, and low nanomolar for oligonucleotide sets (e.g., 5–25 nM total in smFISH); optimize by titration.
- Hybridize overnight (about 12–20 h) at the optimized temperature (commonly 55–70 °C for riboprobes, lower for DNA oligos with formamide); use humidified chambers and coverslips or hybridization chambers to prevent evaporation.

#### 5. Post-Hybridization Washes

- Stringency washes in decreasing SSC concentration (e.g., 2× to 0.1× SSC) at elevated temperature remove imperfect hybrids.
- **RNase A** treatment digests unhybridized single-stranded riboprobe, decreasing background; hybridized RNA–RNA duplexes are protected under suitable salt conditions.

#### 6. Detection and Signal Development

- **Chromogenic:** blocking (e.g., with serum or blocking reagent), incubation with anti-DIG-AP or anti-DIG-HRP, followed by substrate development. AP substrates include **NBT/BCIP** (blue-purple precipitate) and **Fast Red** (red); HRP substrates include **DAB** (brown). Levamisole is added to inhibit endogenous alkaline phosphatase (except intestinal isoforms insensitive to it).
- **Fluorescent direct detection:** fluorophore-labeled probes are imaged directly.
- **Fluorescent amplified detection:** **tyramide signal amplification (TSA)** uses HRP to deposit many fluorophore-tyramide molecules near the target, greatly increasing signal at the cost of possible loss of spatial precision and requirement for careful quenching in multiplexing.
- Counterstains: DAPI or Hoechst (nuclei) for fluorescence; hematoxylin or nuclear fast red for brightfield.

#### 7. Mounting and Imaging

Use aqueous antifade mounting medium for fluorescence and permanent mounting medium for chromogenic samples developed with solvent-resistant precipitates. Image by brightfield, widefield epifluorescence, confocal, light-sheet (for cleared whole-mount specimens), or super-resolution microscopy.

### Fluorescence In Situ Hybridization (FISH) for DNA

#### Chromosomal FISH Workflow

1. **Prepare chromosomes:** arrest cells in metaphase (colcemid), hypotonic swelling, fixation in methanol:acetic acid (3:1), and dropping onto slides; or use interphase nuclei from cultured cells, blood smears, or tissue sections.
2. **Pretreat** with RNase A and pepsin, then dehydrate through an ethanol series.
3. **Co-denature** probe and target DNA by heating (commonly about 70–75 °C for a few minutes) in formamide-containing buffer.
4. **Hybridize** overnight at about 37 °C in a humidified chamber.
5. **Wash** at stringent conditions (e.g., 0.4× SSC at 72 °C, then 2× SSC with detergent at room temperature).
6. **Counterstain** with DAPI and mount with antifade.
7. **Image and score** with a fluorescence microscope or automated scanning system; analyze a defined number of nuclei or metaphases.

#### Probe Categories in Cytogenetics

| Probe class | Target | Interpretation |
| --- | --- | --- |
| **Centromeric (alpha-satellite) probes** | Repetitive centromere DNA | Chromosome enumeration (aneuploidy, e.g., chromosomes 13, 18, 21, X, Y) |
| **Locus-specific probes** | Unique genes or regions (BAC, fosmid, oligo) | Deletions, amplifications, localization |
| **Whole-chromosome paint (WCP)** | Entire chromosome | Translocations, complex rearrangements |
| **Telomeric probes (PNA)** | TTAGGG repeats | Telomere length, telomere fusions |
| **Break-apart probes** | Flanking regions of a gene (two colors) | Split signals indicate rearrangement (e.g., *ALK*, *ROS1*, *KMT2A*) |
| **Dual-fusion probes** | Two genes in a translocation (e.g., *BCR::ABL1*) | Fusion signal indicates translocation |
| **Multicolor FISH (M-FISH, SKY)** | All chromosomes with combinatorial labeling | Karyotype-wide rearrangement screening |
| **Oligopaint** | Libraries of oligonucleotides tiling defined genomic regions | Programmable painting of loci, chromosome territories, TADs |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="800" height="330" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Interphase FISH Signal Patterns (svg_diagram)</text>

<text x="30" y="60" font-weight="bold" fill="`#111111`">A. Normal</text>

<circle cx="110" cy="130" r="45" fill="`#dce6f5`" stroke="`#333333`" />

<circle cx="95" cy="125" r="6" fill="`#d9534f`" />

<circle cx="125" cy="135" r="6" fill="`#d9534f`" />

<circle cx="100" cy="148" r="6" fill="`#5cb85c`" />

<circle cx="128" cy="115" r="6" fill="`#5cb85c`" />

<text x="110" y="200" text-anchor="middle" fill="`#333333`">2 red + 2 green</text>

<text x="230" y="60" font-weight="bold" fill="`#111111`">B. Amplification</text>

<circle cx="310" cy="130" r="45" fill="`#dce6f5`" stroke="`#333333`" />

<circle cx="290" cy="115" r="5" fill="`#d9534f`" />

<circle cx="305" cy="108" r="5" fill="`#d9534f`" />

<circle cx="320" cy="118" r="5" fill="`#d9534f`" />

<circle cx="298" cy="130" r="5" fill="`#d9534f`" />

<circle cx="318" cy="135" r="5" fill="`#d9534f`" />

<circle cx="305" cy="148" r="5" fill="`#d9534f`" />

<circle cx="330" cy="145" r="5" fill="`#5cb85c`" />

<circle cx="285" cy="145" r="5" fill="`#5cb85c`" />

<text x="310" y="200" text-anchor="middle" fill="`#333333`">Many red + 2 green</text>

<text x="430" y="60" font-weight="bold" fill="`#111111`">C. Deletion</text>

<circle cx="510" cy="130" r="45" fill="`#dce6f5`" stroke="`#333333`" />

<circle cx="495" cy="130" r="6" fill="`#d9534f`" />

<circle cx="500" cy="148" r="6" fill="`#5cb85c`" />

<circle cx="528" cy="122" r="6" fill="`#5cb85c`" />

<text x="510" y="200" text-anchor="middle" fill="`#333333`">1 red + 2 green</text>

<text x="630" y="60" font-weight="bold" fill="`#111111`">D. Break-apart</text>

<circle cx="710" cy="130" r="45" fill="`#dce6f5`" stroke="`#333333`" />

<circle cx="695" cy="125" r="6" fill="`#f0ad4e`" />

<circle cx="725" cy="135" r="6" fill="`#d9534f`" />

<circle cx="700" cy="148" r="6" fill="`#5cb85c`" />

<circle cx="722" cy="112" r="6" fill="`#f0ad4e`" />

<text x="710" y="200" text-anchor="middle" fill="`#333333`">Separated red and green signals</text>

<text x="30" y="250" fill="`#333333`">Red = target locus probe; green = reference (e.g., centromere) probe; yellow/orange = fused (overlapping) signals.</text>

<text x="30" y="272" fill="`#333333`">Scoring thresholds for clinical interpretation are assay-specific and validated by each laboratory.</text>

<text x="780" y="316" text-anchor="end" fill="`#555555`" font-size="11">Illustrative only; not drawn to scale.</text>

</svg>

#### Copy Number Ratio

In clinical amplification testing (for example, *HER2* in breast cancer), the target-to-reference ratio is calculated per nucleus:

$$\text{Ratio}=\frac{\text{mean target signals per nucleus}}{\text{mean reference signals per nucleus}}$$

Interpretation thresholds are defined by professional guidelines and may change over time, so the current laboratory guidelines should always be consulted rather than relying on fixed numbers here.

### Single-Molecule and Amplified RNA FISH Methods

#### smFISH

A set of about 20–48 short (about 20 nt) oligonucleotides, each carrying one fluorophore (or a common secondary-label binding handle), tiles along one transcript. Each mRNA appears as a diffraction-limited spot, and spots are counted computationally.

**Advantages:** absolute quantification of transcripts per cell, subcellular localization (e.g., nuclear versus cytoplasmic), and transcriptional bursting in single cells (nascent transcription sites appear as bright nuclear foci).

**Limitations:** requires many probes per target (long enough transcripts); short or low-complexity transcripts give weaker signals; autofluorescence of some tissues complicates detection (mitigated with clearing, quenching, or far-red dyes).

#### RNAscope (Branched DNA Amplification)

Pairs of "Z" probes hybridize adjacent to each other on the target; only when both are bound does a pre-amplifier hybridize across them, followed by amplifiers and labeled detection probes. The requirement for dual-probe binding provides high specificity and strong signal amplification in FFPE and fresh-frozen tissue, with chromogenic or fluorescent readouts and multiplexing.

#### Hybridization Chain Reaction (HCR)

Initiator-bearing probes hybridize to the target; metastable DNA hairpins then assemble in an enzyme-free polymerization chain reaction triggered by the initiator, producing a fluorescent amplification polymer. HCR v3 uses split-initiator probe pairs for improved specificity and suits whole-mount embryos and thick cleared tissue with multiplexing of several orthogonal initiator systems.

#### Other Amplification Strategies

- **Tyramide signal amplification (TSA)** for enzyme-based deposition.
- **Rolling circle amplification (RCA)** with padlock probes, as in in situ sequencing.
- **Clamped or catalytic hairpin assembly (CHA)** and related DNA nanotechnology amplification schemes.

#### Multiplexed Imaging-Based Spatial Transcriptomics

| Method | Principle |
| --- | --- |
| **MERFISH** | Each RNA is assigned a binary barcode read out across multiple rounds of hybridization with fluorescent readout probes; error-correcting codes tolerate misread bits |
| **seqFISH / seqFISH+** | Sequential rounds of hybridization with color-sequence barcodes, using super-resolution or many pseudocolors to decode thousands of genes |
| **STARmap / in situ sequencing (ISS)** | Padlock probes plus rolling circle amplification, followed by in situ sequencing of barcodes |
| **Commercial platforms (e.g., Xenium, MERSCOPE, CosMx)** | Automated implementations of multiplexed imaging-based approaches, with panel-based gene targets |

These approaches produce a table of RNA spot coordinates with gene identities, which is then combined with cell segmentation to build single-cell expression matrices with preserved spatial coordinates.

```mermaid
flowchart LR
    A["Tissue section"] --> B["Hybridize encoding probes against many genes"]
    B --> C["Round 1: readout probes, image, strip"]
    C --> D["Round 2: readout probes, image, strip"]
    D --> E["Further rounds"]
    E --> F["Spot detection and barcode decoding"]
    F --> G["Cell segmentation with nuclear and membrane stains"]
    G --> H["Single-cell by gene matrix with x-y coordinates"]
    H --> I["Clustering, spatial domains, cell-cell interactions"]
```

### Detection of Small and Specialized Targets

- **MicroRNA ISH:** LNA-modified DNA probes, often DIG-labeled, with EDC (1-ethyl-3-(3-dimethylaminopropyl)carbodiimide) cross-linking to retain short RNAs in the tissue and hybridization at temperatures adjusted to each probe's $T_m$.
- **Viral nucleic acid detection:** RNAscope and conventional ISH identify viral RNA/DNA in infected tissues (e.g., HPV E6/E7 mRNA, EBV-encoded small RNAs, SARS-CoV-2 RNA).
- **Bacterial identification:** **FISH for rRNA (e.g., EUB338 and species-specific 16S/23S rRNA probes)** identifies bacteria in biofilms, the gut, or clinical samples without culture; rRNA is abundant, giving strong signal.
- **Long noncoding RNA and nuclear retained RNA:** ISH reveals nuclear foci (e.g., *XIST* coating the inactive X chromosome).
- **Single-nucleotide variant detection:** padlock probes, BaseScope, or allele-specific designs, with signal depending on a single mismatch being discriminated.
- **Combined RNA–protein detection:** immunofluorescence combined with ISH (e.g., after protease treatment adjustments) links transcript and protein localization.

### Controls and Validation

| Control | Purpose | Expected result |
| --- | --- | --- |
| **Sense or scrambled probe** | Tests nonspecific probe binding | No signal |
| **Positive-control probe** (housekeeping gene such as *PPIB*, *POLR2A*, *UBC*) | Confirms RNA integrity and assay success | Strong, widespread signal |
| **Negative-control probe** (bacterial gene such as *dapB*) | Estimates background | No or negligible signal |
| **RNase A pretreatment (RNA ISH)** | Demonstrates RNA target specificity | Signal abolished |
| **DNase pretreatment** | Distinguishes DNA from RNA signals | RNA signal retained |
| **No-probe / no-antibody control** | Detects detection-reagent background | No signal |
| **Competition with unlabeled probe** | Demonstrates specificity | Signal reduced |
| **Known positive and negative tissues or cells (knockout or knockdown)** | Biological specificity | Signal absent in null tissue |
| **Orthogonal validation** | Confirms expression pattern | Concordance with RT-qPCR, RNA-seq, or immunostaining |

### Quantification and Image Analysis

- **Chromogenic ISH:** semi-quantitative scoring (e.g., intensity categories), H-score, or optical density measurement after color deconvolution.
- **Fluorescent spot-based assays (smFISH, RNAscope, HCR spots):** count spots per cell after nuclear segmentation and spot detection (Laplacian of Gaussian, Gaussian fitting; tools include FISH-quant, Cellpose, StarDist, and Bigfish), and optionally normalize to cell area.
- **Normalization and thresholds:** subtract background, use negative-control probe spot densities to set detection thresholds, and correct for chromatic aberration in multi-color work.
- **Statistical comparison:** counts per cell are non-negative integers and are often over-dispersed, so negative binomial models are common; for small counts, Poisson assumptions may fail:

$$P(X=k)=\frac{\lambda^{k}e^{-\lambda}}{k!}$$

where $\lambda$ is the mean spot count per cell. Over-dispersed data (variance greater than the mean) indicate bursty transcription or cell-to-cell heterogeneity, and the **Fano factor** $F=\sigma^2/\mu$ summarizes this (F = 1 for Poisson).

### Worked Quantitative Example

Suppose an smFISH experiment counts mRNA spots per cell in two conditions:

- Control: mean = 12.0, variance = 30.0
- Treated: mean = 28.0, variance = 70.0

1. Fold change in mean: $28.0/12.0 \approx 2.33$.
2. Fano factors: control $F = 30.0/12.0 = 2.5$; treated $F = 70.0/28.0 = 2.5$.
3. Interpretation: both conditions are over-dispersed (F > 1), consistent with bursty transcription, and the same Fano factor suggests that the treatment increased the mean expression without changing the relative noise structure [Inference: burst frequency or size modulation cannot be distinguished from these summaries alone].

A related melting temperature calculation for a 500-bp riboprobe with 50% GC hybridized in 5× SSC (about 0.75 M Na⁺) and 50% formamide using the formula above gives:

$$T_m = 81.5 + 16.6\log_{10}(0.75) + 0.41(50) - \frac{600}{500} - 0.63(50)$$



$$T_m = 81.5 - 2.07 + 20.5 - 1.2 - 31.5 \approx 67.2\ ^\circ\text{C}$$

Hybridization is then performed roughly 15 to 25 °C below this value (about 42 to 52 °C) for DNA–DNA hybrids; for RNA–RNA hybrids the effective $T_m$ is higher, so riboprobe protocols commonly use higher temperatures (about 55 to 70 °C), consistent with the approximate shifts noted earlier.

### Code Example: Probe Design and Spot Statistics

The following Python sketch calculates GC content and an approximate $T_m$ for candidate oligonucleotide probes using the Wallace and salt-adjusted formulas, tiles oligonucleotides along a transcript with a minimum spacing, and computes mean, variance, and Fano factor for spot counts.

**Example**

```python
import math
import statistics

def gc_percent(seq):
    seq = seq.upper()
    return 100.0 * (seq.count("G") + seq.count("C")) / len(seq)

def tm_basic(seq, na_molar=0.05):
    """Basic salt-adjusted Tm for short oligos (approximate)."""
    seq = seq.upper()
    gc = gc_percent(seq)
    return 81.5 + 16.6 * math.log10(na_molar) + 0.41 * gc - 675.0 / len(seq)

def tile_probes(transcript, length=20, spacing=2, gc_min=40, gc_max=60):
    """Tile non-overlapping candidate probes with a minimum gap."""
    probes = []
    i = 0
    while i + length <= len(transcript):
        cand = transcript[i:i + length]
        gc = gc_percent(cand)
        if gc_min <= gc <= gc_max and "AAAAA" not in cand and "GGGG" not in cand:
            probes.append((i, cand, gc))
            i += length + spacing
        else:
            i += 1
    return probes

# Illustrative transcript fragment (not a real gene)
transcript = (
    "ATGGCTAGCAAGGAGGAACTGTTCACCGGCGTGGTGCCCATCCTGGTCGAGCTGGACGGCGACGTAAACGGCCACAAGTTCAGC"
    "GTGTCCGGCGAGGGCGAGGGCGATGCCACCTACGGCAAGCTGACCCTGAAGTTCATCTGCACCACCGGCAAGCTGCCCGTGCCC"
)

probes = tile_probes(transcript, length=20, spacing=2)
print(f"{'Start':>5}  {'Probe (5->3, target-complementary needed)':<24}{'GC%':>6}{'Tm(C)':>8}")
for start, seq, gc in probes[:5]:
    print(f"{start:>5}  {seq:<24}{gc:>6.1f}{tm_basic(seq):>8.1f}")
print(f"\nCandidate probes found: {len(probes)}")

# Spot count statistics
control = [8, 14, 10, 20, 6, 15, 12, 9, 18, 8]
treated = [30, 22, 40, 18, 35, 25, 28, 45, 20, 17]

for name, data in [("Control", control), ("Treated", treated)]:
    mu = statistics.mean(data)
    var = statistics.variance(data)
    print(f"{name:<8} mean = {mu:5.1f}  var = {var:6.1f}  Fano = {var / mu:4.2f}")
```

**Output**

```text
Start  Probe (5->3, target-complementary needed)   GC%   Tm(C)
    0  ATGGCTAGCAAGGAGGAACT          50.0    41.5
   22  GTTCACCGGCGTGGTGCCCA          70.0    ...
```

The sketch demonstrates the logic of probe tiling and Fano factor calculation. Actual probes are the reverse complement of the selected target segments, and dedicated tools (e.g., Stellaris Probe Designer or Oligostan, plus BLAST specificity filtering) should be used for real experiments. The exact printed values depend on the sequence entered and filtering rules, and the output block above is truncated for illustration [Unverified: the script was not executed here, so numeric output is not confirmed].

### Troubleshooting

| Symptom | Likely causes | Mitigation |
| --- | --- | --- |
| No signal | RNA degraded (RNase contamination, over-fixation or under-fixation), probe failure, insufficient permeabilization, wrong orientation of probe (sense instead of antisense) | Use a positive-control probe; verify probe integrity on a gel; check RNase-free technique; optimize protease time; confirm probe orientation |
| Weak signal | Low-abundance target, inadequate amplification, over-stringent washes, short probe | Use amplified methods (TSA, RNAscope, HCR); lengthen hybridization; reduce wash stringency; use more probe or a tiling set |
| High diffuse background | Probe concentration too high, insufficient stringency, nonspecific antibody binding, drying of sections, endogenous enzyme activity | Titrate probe; increase wash temperature or reduce SSC; add blocking; keep sections hydrated; add levamisole or H₂O₂ quench for endogenous enzymes |
| Edge artifacts or uneven staining | Evaporation, air bubbles under coverslip, uneven reagent coverage | Use humidity chambers, hybridization sealing, adequate volumes |
| Poor morphology | Over-digestion with protease, heating damage, tissue detachment | Reduce protease time or concentration; use charged slides; gentler retrieval |
| Nonspecific nuclear or granular signal | Probe sticking to repetitive or abundant sequences, endogenous biotin, autofluorescence | Add Cot-1 or competitor nucleic acids; block endogenous biotin; use Sudan Black or other autofluorescence quenchers; switch fluorophore |
| Cross-hybridization to paralogs | Insufficiently unique probe | Redesign to unique regions; increase stringency; verify with sense probe and knockout tissue |
| FISH signals missing in metaphase spreads | Poor denaturation, probe degradation, poor chromosome preparation | Optimize denaturation temperature and time; check probe labeling; prepare fresh spreads |
| Photobleaching during imaging | Excess excitation, fluorophore choice | Antifade medium, reduce illumination, use photostable dyes |
| Multiplex spillover | Spectral overlap | Use spectral unmixing, sequential acquisition, optimized fluorophore sets |

### Applications in Biology

- **Developmental biology:** mapping gene expression patterns in embryos (e.g., *Hox* genes, segmentation genes in *Drosophila*, morphogens in zebrafish and mouse) by whole-mount ISH.
- **Neuroscience:** identifying cell types by marker mRNA, activity-dependent immediate early gene expression (e.g., *Fos*, *Arc*), and spatial transcriptomic atlases of brain regions.
- **Cytogenetics and clinical diagnostics:** detection of aneuploidy (prenatal and postnatal), microdeletion syndromes (e.g., 22q11.2 deletion), gene amplification (*HER2*, *MYCN*), and translocations (*BCR::ABL1*, *ALK*, *KMT2A*) in cancer.
- **Cancer biology and pathology:** assessment of gene expression, viral oncogenes (HPV), and tumor heterogeneity in FFPE specimens.
- **Genome organization:** chromosome territories, nuclear positioning of loci, and 3D chromatin architecture with Oligopaint and DNA-FISH.
- **Microbiology and ecology:** rRNA-targeted FISH for community composition, biofilm structure, and uncultured microbes.
- **Infectious disease:** localization of viral replication, latency markers, and host response genes in infected tissue.
- **Plant biology:** gene expression in meristems, floral organs, and root tissues, including whole-mount ISH adapted to plants.
- **Reproductive biology and genetics:** sex chromosome identification, X inactivation (*XIST* RNA FISH), and meiotic chromosome pairing.
- **Evolutionary developmental biology:** comparing expression of conserved genes across species with cross-species riboprobes.

### Limitations and Considerations

- **Sensitivity versus specificity:** chromogenic ISH with a single long probe may miss low-abundance transcripts; amplification methods raise sensitivity but may risk background and quantification bias.
- **Quantification:** chromogenic and amplified assays are typically semi-quantitative, whereas smFISH provides absolute counts, with detection efficiency estimates generally below 100% [Inference: efficiencies vary by probe set and tissue].
- **Tissue effects:** fixation, autofluorescence (lipofuscin, collagen, red blood cells), and section thickness change results; thick tissue limits probe access and optical clarity.
- **Spatial resolution of detection:** enzymatic precipitates can diffuse slightly, and TSA can spread signal beyond the target's immediate location.
- **Throughput and cost:** multiplexed imaging methods need specialized instrumentation, large data storage, and computational pipelines.
- **RNA versus protein:** mRNA presence does not guarantee protein abundance or activity; complementary protein detection may be necessary.
- **Reproducibility:** hybridization conditions require optimization for every new probe, tissue type, and fixation, and batch-to-batch probe differences can occur.

### Biosafety and Ethical Notes

- **Chemical hazards:** formamide is a teratogen and PFA, DAB, and many other reagents are toxic or carcinogenic; use a fume hood, appropriate PPE, and dispose of waste per institutional rules.
- **Radioactive probes** (when used) require licensed handling and waste disposal.
- **Infectious specimens:** tissues from infected patients or animals must be handled at the appropriate biosafety level; fixation generally inactivates pathogens but verification is required per institutional policy.
- **Human samples:** require ethics approval, consent, and privacy protection (FISH results can reveal sensitive genetic information, especially in prenatal and hereditary testing).
- **Animal work:** tissue collection must comply with animal-care regulations.
- **Clinical use:** FISH assays used for diagnosis must be validated and performed in accredited laboratories following current professional guidelines.

**Conclusion**

In situ hybridization links nucleic acid sequence to physical location. From the original radioactive probes on frog oocytes to smFISH and multiplexed spatial transcriptomics, the core principle of specific base pairing in preserved tissue has stayed the same, while amplification chemistries, probe design, labeling, and imaging have extended its sensitivity and scale. Successful experiments rely on careful fixation and permeabilization, unique and well-controlled probes, appropriately stringent hybridization and washing, rigorous negative and positive controls, and quantitative image analysis matched to the question being asked.

**Related Topics**

- Fluorescence in situ hybridization in clinical cytogenetics
- Single-molecule RNA FISH and transcriptional bursting
- RNAscope and branched DNA amplification
- Hybridization chain reaction (HCR) and DNA nanotechnology amplification
- MERFISH, seqFISH, and imaging-based spatial transcriptomics
- Sequencing-based spatial transcriptomics (Visium, Slide-seq)
- Oligopaint and 3D genome imaging
- Riboprobe synthesis by in vitro transcription
- LNA probes and microRNA detection
- Comparative genomic hybridization and karyotyping
- Immunohistochemistry and combined RNA–protein detection
- Image segmentation and spot detection algorithms