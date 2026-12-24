## Southern, Northern and Western Blots


### Overview

A **blot** is a technique in which biomolecules that have been separated by gel electrophoresis are transferred to a solid membrane and then detected with a specific probe. The membrane acts as a permanent, accessible replica of the gel. Molecules on the membrane are bound at the surface, so probes (nucleic acid sequences or antibodies) can reach their targets far more easily than they could inside a gel matrix.

The three classical blots are named by analogy. **Southern blotting** (developed by Edwin Southern in 1975) detects specific **DNA** sequences. **Northern blotting** detects specific **RNA** sequences. **Western blotting** (also called immunoblotting) detects specific **proteins** using antibodies. The "Southern" name comes from the inventor's surname, and the other names were coined as wordplay on compass directions. A related technique, the **Eastern blot**, is used loosely for post-translational modification analysis, but it has no single standardized definition.

**Key Points**

- All three blots share the same logic: **separate** by size, **transfer** to a membrane, **block** nonspecific binding, **probe** for the target, **wash**, and **detect**.
- Southern and Northern blots detect targets by **nucleic acid hybridization** (base pairing between a labeled probe and the target). Western blots detect targets by **antibody-antigen recognition**.
- Blots report **presence, size, and relative abundance** of a specific target in a complex mixture. Size information is a major advantage over methods that only report presence or amount.
- Blotting is lower throughput and more labor-intensive than PCR, qPCR, RNA-seq, or mass spectrometry, but it remains widely used for **orthogonal validation**, because it directly shows the size and integrity of the target.
- Optimal conditions (gel percentage, membrane type, transfer time, probe concentration, antibody dilution, stringency) vary by target, reagent lot, and equipment, so empirical optimization and manufacturer documentation should guide final protocols.

---

### Comparison of the Three Blots

| Feature | Southern blot | Northern blot | Western blot |
| --- | --- | --- | --- |
| Target | DNA | RNA | Protein |
| Typical question | Is a sequence present? What is its size, copy number, or restriction pattern? | Is a gene expressed? What are transcript size and isoforms? | Is a protein present? What is its size and relative abundance? |
| Separation | Agarose gel (native, after restriction digestion) | Denaturing agarose gel (formaldehyde) or denaturing polyacrylamide (urea) for small RNA | SDS-PAGE (denaturing), or native PAGE |
| Transfer method | Capillary, vacuum, or electro-transfer | Capillary, vacuum, or electro-transfer | Electro-transfer (wet, semi-dry, or dry) |
| Membrane | Nylon (positively charged) or nitrocellulose | Nylon (positively charged) | Nitrocellulose or PVDF |
| Immobilization | UV cross-linking or baking | UV cross-linking or baking (chemical cross-linking for small RNA) | Adsorption (hydrophobic and electrostatic); no cross-linking |
| Probe | Labeled DNA or RNA complementary to the target | Labeled DNA, RNA, or oligonucleotide complementary to the target | Primary antibody, then labeled secondary antibody |
| Specificity determined by | Hybridization stringency | Hybridization stringency | Antibody specificity |
| Detection | Radioactivity, chemiluminescence, fluorescence, colorimetric | Radioactivity, chemiluminescence, fluorescence | Chemiluminescence, fluorescence, colorimetric |
| Main applications | Gene copy number, restriction mapping, RFLP, transgene verification, rearrangements, methylation analysis | Transcript size, expression level, splice variants, miRNA detection | Protein expression, modification, processing, protein-protein interaction follow-up |

---

### Shared Principles

#### Why a membrane?

Probes and antibodies are large molecules that diffuse slowly into a gel and may not reach all targets. Transferring to a thin membrane places all molecules on an exposed surface, allowing short incubation times and low reagent consumption. The membrane also allows the same blot to be **stripped and reprobed** for a different target, which supports loading controls and multi-target analysis.

#### Membrane properties

| Membrane | Binding mechanism | Binding capacity (approximate) | Notes |
| --- | --- | --- | --- |
| **Nitrocellulose** | Hydrophobic interactions; binds proteins and single-stranded nucleic acids | About 80–100 µg/cm² for protein | Brittle when dry; fine pore sizes (0.2 and 0.45 µm); not suitable for harsh stripping; low background |
| **PVDF** (polyvinylidene fluoride) | Hydrophobic interactions | About 150–300 µg/cm² for protein | Must be pre-wetted in methanol; more durable; tolerates stripping and reprobing; used for protein sequencing and mass spectrometry |
| **Nylon** (neutral) | Hydrophobic and ionic interactions | Up to about 400–600 µg/cm² for nucleic acid | Strong, reusable |
| **Positively charged nylon** | Electrostatic attraction to the negatively charged nucleic acid backbone, plus hydrophobic interactions | High (comparable to or exceeding neutral nylon) | Preferred for Southern and Northern blots; requires cross-linking for covalent attachment |

**Key Points**

- Nucleic acids are negatively charged, so positively charged nylon retains them strongly, even small fragments.
- Proteins in SDS-PAGE are coated with SDS and bind membranes through hydrophobic interactions. Methanol in the transfer buffer helps strip SDS and increases protein binding to the membrane, although it can reduce transfer efficiency of large proteins.
- Membranes must be handled with gloves and forceps, since oils and contaminants from fingers cause background and blank spots.

#### Blocking

After transfer, unoccupied binding sites on the membrane must be saturated so that the probe or antibody does not stick nonspecifically.

| Blot | Common blocking agents |
| --- | --- |
| Southern and Northern | Salmon sperm DNA or other heterologous DNA, Denhardt's solution (Ficoll, polyvinylpyrrolidone, BSA), SDS, or commercial hybridization buffers |
| Western | 3–5% nonfat dry milk or 3–5% bovine serum albumin (BSA) in TBS or PBS with a mild detergent (for example, Tween-20 at about 0.05–0.1%) |

[Inference] Milk contains phosphoproteins (casein) and biotin, so it can interfere with some phospho-specific antibodies and with avidin-biotin detection systems. BSA is generally preferred in those situations.

---

### Southern Blotting

#### Principle

Genomic DNA is cut with one or more **restriction endonucleases**, which cut at specific recognition sequences, producing a collection of fragments. The fragments are separated by size on an agarose gel, denatured so that they become single-stranded, and transferred to a membrane in the same pattern. A labeled, single-stranded **probe** complementary to the sequence of interest hybridizes to the matching fragment(s). The position of the signal indicates the size of the fragment, and the signal intensity indicates relative amount.

#### Workflow

1. **Isolate genomic DNA** of high molecular weight and purity (typically 5–20 µg per lane for single-copy genes in a mammalian genome; far less for plasmids or small genomes).
2. **Digest** with a restriction enzyme (or enzyme combination) to completion. Incomplete digestion produces extra, higher-molecular-weight bands that complicate interpretation.
3. **Separate** the fragments by agarose gel electrophoresis (commonly 0.7–1.0% agarose, run at low voltage for good resolution of large fragments). Include a size marker.
4. **Depurinate** (optional, for fragments larger than about 10 kb): soak the gel briefly in dilute HCl (for example, 0.25 M) to partially remove purine bases, causing strand breaks that shorten large fragments so they transfer efficiently.
5. **Denature** in an alkaline solution (for example, 0.5 M NaOH with 1.5 M NaCl) to separate the DNA strands and expose bases for hybridization.
6. **Neutralize** in a buffered high-salt solution (for example, Tris-HCl pH 7.5 with 1.5 M NaCl) before transfer if nitrocellulose is used. Nylon can also be transferred directly in alkaline buffer.
7. **Transfer** the DNA to the membrane:
   - **Capillary transfer:** buffer flows upward by capillary action through the gel, carrying DNA onto the membrane, with a stack of absorbent paper pulling the buffer. The classical method, requiring about 12–24 hours.
   - **Vacuum transfer:** a vacuum draws buffer through the gel and membrane, taking about 1–2 hours.
   - **Electrotransfer:** an electric field moves DNA onto the membrane, mainly used for polyacrylamide gels.
8. **Immobilize** DNA onto the membrane by UV cross-linking or baking (for example, about 80°C for nitrocellulose, or according to the manufacturer's instructions for nylon).
9. **Prehybridize** (block) the membrane in hybridization buffer containing blocking agents.
10. **Hybridize** with a labeled probe, commonly overnight at a defined temperature.
11. **Wash** at defined stringency to remove unbound and weakly bound probe.
12. **Detect** the signal and document.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="100%" role="img" aria-label="Southern blot workflow from digestion to detection">
<title>Southern Blot Workflow (svg_diagram)</title>
<rect x="0" y="0" width="800" height="440" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Southern Blot Workflow (svg_diagram)</text>
<rect x="20" y="55" width="140" height="90" rx="8" fill="#eef4ff" stroke="#2b6cb0" stroke-width="2" />
<text x="90" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">1. Digest DNA</text>
<text x="90" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Restriction enzyme</text>
<text x="90" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">cuts genomic DNA</text>
<text x="90" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">into fragments</text>
<rect x="180" y="55" width="140" height="90" rx="8" fill="#fdf3e1" stroke="#c07a00" stroke-width="2" />
<text x="250" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">2. Electrophoresis</text>
<text x="250" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Agarose gel separates</text>
<text x="250" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">fragments by size</text>
<rect x="340" y="55" width="140" height="90" rx="8" fill="#e9f7ec" stroke="#2f855a" stroke-width="2" />
<text x="410" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">3. Denature</text>
<text x="410" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Alkali makes DNA</text>
<text x="410" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">single-stranded</text>
<rect x="500" y="55" width="140" height="90" rx="8" fill="#f6eefb" stroke="#6b46c1" stroke-width="2" />
<text x="570" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">4. Transfer</text>
<text x="570" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Capillary flow moves</text>
<text x="570" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">DNA to nylon membrane</text>
<rect x="660" y="55" width="120" height="90" rx="8" fill="#fde8e8" stroke="#c53030" stroke-width="2" />
<text x="720" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">5. Fix</text>
<text x="720" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">UV cross-link or</text>
<text x="720" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">bake to bind DNA</text>
<line x1="160" y1="100" x2="178" y2="100" stroke="#111111" stroke-width="2" />
<line x1="320" y1="100" x2="338" y2="100" stroke="#111111" stroke-width="2" />
<line x1="480" y1="100" x2="498" y2="100" stroke="#111111" stroke-width="2" />
<line x1="640" y1="100" x2="658" y2="100" stroke="#111111" stroke-width="2" />
<rect x="140" y="190" width="160" height="90" rx="8" fill="#eef4ff" stroke="#2b6cb0" stroke-width="2" />
<text x="220" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">6. Prehybridize</text>
<text x="220" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Block nonspecific</text>
<text x="220" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">binding sites</text>
<rect x="320" y="190" width="160" height="90" rx="8" fill="#fdf3e1" stroke="#c07a00" stroke-width="2" />
<text x="400" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">7. Hybridize</text>
<text x="400" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Labeled single-strand</text>
<text x="400" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">probe pairs with target</text>
<rect x="500" y="190" width="160" height="90" rx="8" fill="#e9f7ec" stroke="#2f855a" stroke-width="2" />
<text x="580" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">8. Wash and detect</text>
<text x="580" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Stringent washes, then</text>
<text x="580" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">image the signal</text>
<line x1="300" y1="235" x2="318" y2="235" stroke="#111111" stroke-width="2" />
<line x1="480" y1="235" x2="498" y2="235" stroke="#111111" stroke-width="2" />

<text x="400" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Result: bands appear only where DNA fragments are complementary to the probe</text>

<text x="400" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Band position gives fragment size (compared with markers); intensity gives relative amount</text>

<text x="400" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">(Schematic; the sequence of steps 3 and 4 can vary with membrane type and transfer method)</text>

</svg>

#### Capillary transfer setup

A typical capillary setup layers, from the bottom: a reservoir of transfer buffer (commonly 10× SSC, a sodium chloride and sodium citrate solution, or an alkaline buffer for nylon), a wick of filter paper that carries buffer upward, the gel (face down), the membrane (cut to gel size and pre-wet), filter papers, a stack of paper towels, and a weight. Buffer is drawn through the gel and membrane by capillary action, eluting DNA from the gel and trapping it on the membrane. Air bubbles between layers block transfer and must be removed. Parafilm or plastic placed around the gel prevents buffer from bypassing the gel.

#### Probes and labeling

| Probe type | How it is made | Notes |
| --- | --- | --- |
| **Double-stranded DNA probe** | Random-primer labeling, nick translation, or PCR with labeled nucleotides; denatured before use | Common and sensitive; long probes give strong signals but can cross-hybridize with related sequences |
| **RNA probe (riboprobe)** | In vitro transcription from a template carrying an RNA polymerase promoter (for example, T7, SP6) | Single-stranded; RNA-DNA hybrids are more stable than DNA-DNA hybrids, supporting high stringency |
| **Oligonucleotide probe** | Chemically synthesized, end-labeled | Short (about 20–50 nt); useful for detecting point mutations or when only a short sequence is known |

**Label types**

| Label | Detection | Notes |
| --- | --- | --- |
| **³²P** (radioactive phosphorus) | Autoradiography on film or phosphor imaging | Very sensitive; short half-life (about 14 days); requires radiation safety training and licensing |
| **Digoxigenin (DIG)** | Anti-DIG antibody conjugated to alkaline phosphatase, then chemiluminescent or colorimetric substrate | Non-radioactive; widely used |
| **Biotin** | Streptavidin conjugated to an enzyme or fluorophore | Sensitive; endogenous biotin can cause background |
| **Fluorescent dyes** | Direct fluorescence imaging | Allows multiplexing with different colors |

#### Hybridization stringency

**Stringency** describes how closely a probe must match the target to remain bound. It is increased by raising temperature, lowering salt concentration, and adding denaturants such as formamide. Under high stringency, only perfect or nearly perfect matches survive the wash. Under low stringency, probes bind related, partially matched sequences (useful for finding homologs in other species).

The melting temperature of a DNA-DNA hybrid can be estimated with the following approximation for long probes:

$$T_m = 81.5 + 16.6\log_{10}[\text{Na}^+] + 0.41\,(\%\text{GC}) - \frac{600}{L} - 0.63\,(\%\text{formamide})$$

where $[\text{Na}^+]$ is the monovalent cation concentration in mol/L, $\%\text{GC}$ is the GC content of the probe, $L$ is the length of the hybrid in base pairs, and $\%\text{formamide}$ is the formamide percentage in the buffer.

**Example**

A 500 bp probe has 50% GC content. The hybridization buffer contains 0.9 M Na⁺ and no formamide.

$$T_m = 81.5 + 16.6\log_{10}(0.9) + 0.41(50) - \frac{600}{500} = 81.5 - 0.76 + 20.5 - 1.2 \approx 100^\circ\text{C}$$

**Output**

The estimated $T_m$ is about 100°C. Hybridization is typically done at about 15–25°C below $T_m$ for perfect matches (here about 75–85°C, though in practice formamide is often included to lower the working temperature). Each 1% of mismatch lowers $T_m$ by roughly 1–1.5°C, so washing temperature can be tuned to tolerate or reject mismatches. [Inference] These equations are approximations, and observed behavior depends on buffer composition and probe design.

**Typical wash series (high stringency example)**

| Wash | Buffer | Temperature |
| --- | --- | --- |
| Low stringency | 2× SSC, 0.1% SDS | Room temperature |
| Medium stringency | 0.5× SSC, 0.1% SDS | About 42–55°C |
| High stringency | 0.1× SSC, 0.1% SDS | About 55–68°C |

The progression is guided by the probe and the signal-to-background ratio.

#### Interpreting a Southern blot

| Observation | Interpretation |
| --- | --- |
| A single band of the expected size | The target sequence is present as a single copy at the expected genomic arrangement |
| A band of unexpected size | Rearrangement, insertion, deletion, or restriction site polymorphism |
| Multiple bands | Multiple copies, a gene family, or partial digestion |
| Different band patterns between individuals | **Restriction fragment length polymorphism (RFLP)**: sequence variation changes restriction sites or fragment lengths |
| No band | Target absent, insufficient DNA, failed transfer, or probe failure |
| Intensity that scales with copy number | Estimation of **gene copy number** by comparison with standards of known copy number |

#### Applications

| Application | Notes |
| --- | --- |
| **Gene copy number estimation** | Intensity compared with dilution series of the cloned gene |
| **Restriction mapping** | Using multiple digests to determine the arrangement of restriction sites around a gene |
| **Transgenic and knock-out verification** | Confirms correct integration, copy number, and structure of transgenes or targeted alleles |
| **RFLP analysis and DNA fingerprinting** | Historically used in forensics and paternity testing, now largely replaced by PCR-based methods |
| **Detection of gene rearrangements** | Clonality of lymphocyte populations by immunoglobulin or T-cell receptor gene rearrangements |
| **Methylation analysis** | Use of methylation-sensitive and methylation-insensitive restriction enzymes (such as HpaII and MspI) to infer CpG methylation status |
| **Detection of repeat expansions** | Sizing large repeats (for example, in fragile X syndrome) |
| **Library screening** | Colony and plaque hybridization (a related membrane-based method) |

---

### Northern Blotting

#### Principle

Total RNA or poly(A)-selected mRNA is separated by size on a **denaturing** gel, which prevents RNA from folding into secondary structures that would alter mobility. The RNA is transferred to a membrane and hybridized with a labeled probe complementary to the transcript of interest. Unlike a Southern blot, no restriction digestion is needed because RNA molecules are already discrete species.

#### Workflow

1. **Isolate RNA** with care to avoid degradation. RNases are ubiquitous and stable, so use RNase-free reagents, filter tips, gloves, and dedicated equipment, and work quickly on ice.
2. **Assess RNA quality.** Intact eukaryotic total RNA shows two prominent ribosomal RNA bands (28S and 18S), with the 28S band approximately twice as intense as the 18S band. Smearing or loss of the 28S band suggests degradation. Typical loading is about 5–20 µg of total RNA per lane (less if poly(A) RNA is used).
3. **Denature the sample** (for example, with formaldehyde and formamide, heated to about 65°C for several minutes), then cool on ice and add loading dye.
4. **Separate by electrophoresis** on a denaturing agarose gel (commonly 1–1.5% agarose with formaldehyde in MOPS buffer) or on a denaturing polyacrylamide gel with urea (for small RNAs such as miRNAs).
5. **Rinse the gel** to remove formaldehyde (for formaldehyde gels), and optionally photograph the ribosomal RNA bands as a loading and integrity check.
6. **Transfer to a membrane** (typically positively charged nylon) by capillary, vacuum, or electrotransfer.
7. **Immobilize** by UV cross-linking or baking. For small RNAs, chemical cross-linking with EDC (1-ethyl-3-(3-dimethylaminopropyl)carbodiimide) can improve retention.
8. **Prehybridize, hybridize, wash, and detect** as for a Southern blot, usually with a probe designed to be complementary to the RNA (an antisense probe).

**Safety:** Formaldehyde is toxic and a suspected carcinogen, so formaldehyde gels should be prepared and run in a chemical fume hood. Formamide is a teratogen and should be handled with gloves. Alternative denaturants such as glyoxal avoid formaldehyde, and some modern protocols use non-denaturing gels with denaturing sample treatment. [Inference] Compatibility with these alternatives varies by RNA size and protocol.

#### Normalization and loading controls

Northern blots measure relative RNA abundance, so equal loading must be verified.

| Strategy | Description |
| --- | --- |
| **rRNA staining** | Visualize 28S and 18S rRNA on the gel or membrane (for example, with ethidium bromide, methylene blue staining of the membrane) |
| **Housekeeping transcript reprobing** | Strip and reprobe with a probe for a constitutively expressed gene (for example, *GAPDH*, *ACTB*, or *18S rRNA*) |
| **Total RNA staining and normalization** | Use total lane signal as a reference |

[Inference] Housekeeping genes are not always stable across tissues or treatments, so normalization strategies should be verified for the experimental condition.

**Quantification** uses densitometry of band intensities. For relative expression between a treated sample (T) and a control (C):

$$\text{Relative expression} = \frac{I_{\text{target,T}} / I_{\text{loading,T}}}{I_{\text{target,C}} / I_{\text{loading,C}}}$$

where $I$ is the background-subtracted band intensity.

**Example**

Target intensity in treated and control lanes is 8000 and 2000. The corresponding loading-control intensities are 4000 and 5000.

$$\text{Relative expression} = \frac{8000/4000}{2000/5000} = \frac{2.0}{0.4} = 5.0$$

**Output**

The target transcript is about 5-fold higher in the treated sample after normalization to the loading control.

#### Size estimation

The distance migrated by RNA in a denaturing gel is approximately linear in the logarithm of length. A standard curve of $\log_{10}(\text{length})$ against migration distance using an RNA ladder allows estimation of transcript size. Ribosomal RNA bands (for example, 28S at about 5 kb and 18S at about 1.9 kb in mammalian cells) can serve as internal size markers.

#### Interpreting a Northern blot

| Observation | Interpretation |
| --- | --- |
| A single band of the expected size | One main transcript of the predicted length |
| Multiple bands | Alternative splicing, alternative polyadenylation, alternative promoters, related genes, or precursors |
| Smear or low-molecular-weight signal | RNA degradation, or a heterogeneous population of transcripts (for example, variable poly(A) tails) |
| A band at a higher size than expected | Unspliced precursor, polycistronic transcript, or longer 3′ untranslated region |
| No band | Gene not expressed in the sample, low abundance below detection, or technical failure |

#### Applications

| Application | Notes |
| --- | --- |
| **Transcript size and isoform detection** | Reveals alternative splicing and polyadenylation patterns |
| **Tissue and condition-specific expression** | Compares expression across tissues, developmental stages, or treatments |
| **microRNA and small RNA detection** | High-percentage urea polyacrylamide gels with LNA-modified or DNA oligonucleotide probes |
| **Validation of RNA-seq or qPCR results** | An orthogonal method that confirms transcript size and integrity |
| **Characterization of knockouts and transgenes** | Verifies absence of full-length transcript or presence of truncated transcript |
| **Study of RNA processing and stability** | Time-course studies after transcription inhibition |

#### Limitations compared with other methods

- Lower sensitivity than RT-qPCR, and it needs more RNA.
- Lower throughput than RNA-seq or qPCR.
- Requires intact RNA and careful handling.
- Quantification is semi-quantitative (relative) unless carefully calibrated.

These limitations are why RT-qPCR and RNA-seq largely replaced Northern blotting for routine expression analysis. Northern blots remain valuable where **transcript length and integrity** matter or when an independent confirmation is required.

---

### Western Blotting

#### Principle

Proteins in a sample are denatured and separated by size using **SDS-PAGE**, in which the detergent sodium dodecyl sulfate binds proteins at a roughly constant ratio, giving them a uniform negative charge density so that migration depends mainly on size. Proteins are then transferred to a membrane by an electric field. The membrane is blocked and incubated with a **primary antibody** that binds the target protein. A **secondary antibody**, conjugated to an enzyme or fluorophore and directed against the primary antibody, provides detection and signal amplification.

#### Workflow

1. **Sample preparation.** Lyse cells or tissue in a buffer suitable for the protein of interest (for example, RIPA buffer for whole-cell lysates), supplemented with **protease inhibitors** and, when studying phosphorylation, **phosphatase inhibitors**. Keep samples cold. Measure total protein (for example, with BCA or Bradford assays).
2. **Denature** in sample buffer containing SDS and a reducing agent (β-mercaptoethanol or dithiothreitol, DTT) by heating (commonly about 70–95°C for 5–10 minutes). Some membrane proteins aggregate on boiling and are heated more gently.
3. **SDS-PAGE.** Load equal amounts of protein per lane (commonly about 10–50 µg of whole-cell lysate) and a pre-stained molecular weight marker. Choose the gel percentage by target size.

| Resolving gel (%) | Approximate protein size range |
| --- | --- |
| 6–8% | About 50–250 kDa |
| 10% | About 15–100 kDa |
| 12% | About 10–70 kDa |
| 15% | About 5–45 kDa |
| 4–20% gradient | Broad range, about 5–250 kDa |

4. **Electrotransfer** to a nitrocellulose or PVDF membrane.

| Transfer format | Description | Notes |
| --- | --- | --- |
| **Wet (tank) transfer** | Gel and membrane sandwich submerged in a buffer tank | Flexible; good for large proteins with extended time or adjusted buffer; commonly performed in the cold |
| **Semi-dry transfer** | Gel and membrane sandwiched between buffer-soaked filter papers on plate electrodes | Fast (about 10–60 minutes); less buffer; can be less efficient for large proteins |
| **Dry transfer** | Pre-assembled stacks with built-in gel matrices | Very fast (a few minutes); convenient |

The common transfer buffer is **Tris-glycine with methanol (about 10–20%)**. For large proteins (above about 150 kDa), lowering methanol and adding a small amount of SDS (about 0.01–0.05%) can improve transfer. Pre-wet PVDF membranes in methanol.

5. **Verify transfer** with a reversible total-protein stain such as Ponceau S (a red stain), which also provides a loading control, or with stain-free technology.
6. **Block** with milk or BSA in TBS-T or PBS-T for about 1 hour at room temperature (or overnight at 4°C).
7. **Primary antibody incubation.** Dilute in blocking buffer (commonly 1:500 to 1:5000, guided by the antibody datasheet) and incubate (for example, 1–2 hours at room temperature or overnight at 4°C).
8. **Wash** several times with TBS-T or PBS-T to remove unbound antibody.
9. **Secondary antibody incubation.** Use an antibody against the host species and isotype of the primary (for example, anti-mouse IgG), conjugated to horseradish peroxidase (HRP), alkaline phosphatase (AP), or a fluorophore. Typical dilutions are about 1:2000 to 1:20,000.
10. **Wash** again, then **detect** and image.
11. **Strip and reprobe** if needed, or cut the membrane before probing for multiple targets of different sizes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="100%" role="img" aria-label="Western blot detection with primary and secondary antibodies">
<title>Western Blot Detection Principle (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Western Blot Detection Principle (svg_diagram)</text>
<rect x="60" y="300" width="680" height="24" fill="#cbd5e0" stroke="#4a5568" stroke-width="2" />
<text x="400" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Membrane (nitrocellulose or PVDF) with immobilized proteins</text>
<ellipse cx="200" cy="288" rx="28" ry="14" fill="#a0aec0" stroke="#4a5568" stroke-width="2" />
<text x="200" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Other protein</text>
<ellipse cx="400" cy="288" rx="28" ry="14" fill="#f6ad55" stroke="#c05621" stroke-width="2" />
<text x="400" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Target protein</text>
<ellipse cx="600" cy="288" rx="28" ry="14" fill="#a0aec0" stroke="#4a5568" stroke-width="2" />
<text x="600" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Other protein</text>
<path d="M 385 275 L 370 230 M 415 275 L 430 230 M 370 230 L 400 215 L 430 230" stroke="#2b6cb0" stroke-width="4" fill="none" />
<text x="520" y="228" text-anchor="start" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2b6cb0">Primary antibody</text>
<text x="520" y="244" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#333333">binds the target epitope specifically</text>
<path d="M 380 205 L 360 160 M 420 205 L 440 160 M 360 160 L 400 142 L 440 160" stroke="#2f855a" stroke-width="4" fill="none" />
<text x="520" y="150" text-anchor="start" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2f855a">Secondary antibody</text>
<text x="520" y="166" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#333333">recognizes the primary antibody (host species)</text>
<circle cx="400" cy="120" r="16" fill="#c53030" stroke="#742a2a" stroke-width="2" />
<text x="400" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" font-weight="bold" fill="#ffffff">HRP</text>
<text x="520" y="110" text-anchor="start" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c53030">Enzyme or fluorophore label</text>
<text x="520" y="126" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#333333">HRP converts substrate to emit light</text>

<text x="400" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Light or fluorescence appears only where the target protein is bound</text>

<text x="400" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">(Schematic; not to scale)</text>

</svg>

#### Detection methods

| Method | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| **Enhanced chemiluminescence (ECL)** | HRP oxidizes luminol in the presence of peroxide, emitting light captured by film or a digital imager | High sensitivity; widely available | Signal is transient and enzyme-dependent, so linear dynamic range is narrow; can saturate easily |
| **Fluorescence** | Secondary antibody labeled with a near-infrared or visible fluorophore, imaged on a scanner | Wide linear range; stable signal; multiplexing with spectrally distinct dyes | Requires a fluorescence imager; slightly lower sensitivity than the most sensitive ECL |
| **Colorimetric** | Enzyme (HRP or AP) converts a substrate to an insoluble colored product | Simple, inexpensive | Lower sensitivity and quantitative range |
| **Radioactive** | ¹²⁵I-labeled secondary reagents | Highly quantitative | Rarely used now |

#### Controls

| Control | Purpose |
| --- | --- |
| **Positive control** | Lysate or recombinant protein known to express the target; confirms the antibody and detection work |
| **Negative control** | Lysate lacking the target (for example, knockout or knockdown cells); confirms antibody specificity |
| **Loading control** | Verifies equal loading and transfer across lanes (see below) |
| **Secondary-only control** | Omit the primary antibody to detect nonspecific secondary binding |
| **Molecular weight marker** | Estimates target size |
| **Peptide competition or blocking control** | Preincubating the antibody with its immunizing peptide should abolish specific bands |

#### Loading controls and normalization

| Approach | Description | Notes |
| --- | --- | --- |
| **Housekeeping proteins** | Probe for β-actin, GAPDH, α-tubulin, or others | Very abundant proteins can saturate; expression can change under some treatments; target and control should be of different sizes to resolve on the same blot |
| **Total protein normalization** | Stain total protein on the membrane (Ponceau S, stain-free gels, or fluorescent total protein stains) | Increasingly preferred, since it is less sensitive to treatment-induced changes and has a broader linear range |

Relative quantification by densitometry (after background subtraction) follows the same ratio as for Northern blots:

$$\text{Normalized signal} = \frac{I_{\text{target}}}{I_{\text{loading control}}}$$

**Example**

A target band has intensity 6000 in a treated lane and 3000 in the control lane. The loading-control intensities are 10000 and 12000.

$$\text{Treated: } \frac{6000}{10000} = 0.60 \qquad \text{Control: } \frac{3000}{12000} = 0.25$$



$$\text{Fold change} = \frac{0.60}{0.25} = 2.4$$

**Output**

The target is about 2.4-fold higher in the treated sample after normalization. Quantitation is reliable only if signals fall within the **linear dynamic range** of the detection method (not saturated and not at background level), which should be validated with a dilution series of the lysate.

#### Estimating molecular weight

On SDS-PAGE, the log of molecular weight is approximately linear with relative mobility ($R_f$):

$$\log_{10}(M_r) = a - b\,R_f$$

where $R_f$ is the distance migrated by the protein divided by the distance migrated by the dye front, and $a$, $b$ are constants fitted from the marker proteins.

**Example**

Markers of 100 kDa and 25 kDa have $R_f$ values of 0.30 and 0.70. An unknown has $R_f = 0.50$.

$$b = \frac{\log_{10}(100) - \log_{10}(25)}{0.70 - 0.30} = \frac{2.000 - 1.398}{0.40} = 1.505$$



$$a = 2.000 + 1.505 \times 0.30 = 2.4515$$



$$\log_{10}(M_r) = 2.4515 - 1.505 \times 0.50 = 1.699 \quad\Rightarrow\quad M_r \approx 50\ \text{kDa}$$

**Output**

The unknown protein has an apparent molecular weight of about 50 kDa. [Inference] Post-translational modifications, strong charge, or incomplete denaturation can cause proteins to migrate anomalously, so apparent mass can differ from the predicted mass.

#### Interpreting a Western blot

| Observation | Interpretation |
| --- | --- |
| A single band at the expected size | Specific detection of the target |
| Multiple bands | Isoforms, proteolytic fragments, post-translational modifications, nonspecific binding, or dimers and multimers |
| Band shifted upward | Modification (phosphorylation, glycosylation, ubiquitination, SUMOylation) or incomplete reduction |
| Band shifted downward | Cleavage, truncation, or proteolysis |
| Ladder or smear at high molecular weight | Polyubiquitination or aggregation |
| No band | Target not expressed, low abundance, antibody failure, poor transfer, or epitope lost on denaturation |
| High background | Insufficient blocking, antibody concentration too high, inadequate washing, or contaminated buffers |

#### Specialized Western blot approaches

| Approach | Description |
| --- | --- |
| **Phospho-specific Western blot** | Antibodies recognize phosphorylated residues; use phosphatase inhibitors and BSA blocking, and compare with total protein |
| **Native Western blot** | Samples run without SDS or reducing agents, preserving complexes and conformation-dependent epitopes |
| **Far-Western blot** | Membrane-bound proteins are probed with a labeled or tagged **protein** (not an antibody) to detect protein-protein interactions |
| **Capillary and automated Western systems** | Microfluidic or capillary-based instruments automate separation and immunodetection with small sample volumes |
| **Two-dimensional Western blot** | Proteins separated by isoelectric point and then size, followed by immunodetection, to resolve isoforms and modification variants |
| **Multiplex fluorescent Western blot** | Different fluorophores detect several targets, or a target and control, on the same membrane |

#### Applications

| Application | Notes |
| --- | --- |
| **Detecting protein expression** | Tissue-, condition-, or treatment-dependent expression changes |
| **Post-translational modification analysis** | Phosphorylation, acetylation, ubiquitination, and cleavage (for example, caspase-cleaved fragments in apoptosis) |
| **Confirming recombinant protein expression** | Detection of tagged proteins (His, FLAG, HA, GST) in bacterial, yeast, insect, or mammalian systems |
| **Validating genome editing and knockdown** | Confirms reduced or absent protein after CRISPR knockout or RNA interference |
| **Immunoprecipitation and co-immunoprecipitation readout** | Detects proteins that were pulled down |
| **Clinical diagnostics** | Confirmatory testing in some infectious disease diagnostics (for example, historically in HIV confirmation) |
| **Monitoring protein purification** | Following target protein through fractions |

---

### Comparison of Detection Strategies for Nucleic Acid Blots

| Feature | Radioactive (³²P) | Chemiluminescent (DIG, biotin) | Fluorescent |
| --- | --- | --- | --- |
| Sensitivity | Very high | High | Moderate to high |
| Safety and regulation | Radiation safety, waste, licensing | Standard laboratory safety | Standard laboratory safety |
| Signal stability | Decays with isotope half-life | Decays over hours to days | Stable for long periods |
| Dynamic range | Wide (phosphor imaging) | Moderate | Wide |
| Multiplexing | Limited | Limited | Good, with distinct dyes |
| Time to result | Hours to days (film exposure) | Minutes to hours | Minutes to hours |

---

### Overall Workflow Comparison

```mermaid
flowchart TD
    A["Sample: DNA, RNA, or protein"] --> B{"Target molecule"}
    B -->|DNA| C["Southern: restriction digest"]
    B -->|RNA| D["Northern: denature RNA with formaldehyde"]
    B -->|Protein| E["Western: lyse and denature with SDS"]
    C --> F["Agarose gel electrophoresis"]
    D --> G["Denaturing agarose or urea PAGE"]
    E --> H["SDS-PAGE"]
    F --> I["Denature gel DNA with alkali; capillary or vacuum transfer"]
    G --> J["Capillary or vacuum transfer to nylon"]
    H --> K["Electrotransfer to nitrocellulose or PVDF"]
    I --> L["UV cross-link or bake"]
    J --> L
    K --> M["Block with milk or BSA"]
    L --> N["Prehybridize and hybridize with labeled nucleic acid probe"]
    M --> O["Primary antibody, then labeled secondary antibody"]
    N --> P["Stringent washes"]
    O --> Q["Washes"]
    P --> R["Detect: autoradiography, chemiluminescence, fluorescence"]
    Q --> R
    R --> S["Analyze band size and intensity; normalize to controls"]
```

---

### Troubleshooting

| Symptom | Blot | Likely causes | Remedies |
| --- | --- | --- | --- |
| No signal | All | Failed transfer; inactive probe or antibody; target absent or too low; wrong detection reagents | Check transfer with a reversible stain (Ponceau S for protein) or ethidium bromide of the gel after transfer; test probe or antibody on a positive control; load more sample; verify substrate |
| High uniform background | All | Insufficient blocking; probe or antibody concentration too high; inadequate washing; membrane dried out; contaminated buffers | Increase blocking time; titrate reagents; increase wash number, duration, or stringency; keep membrane wet; use fresh buffers |
| Speckled background | All | Particulates in blocking solution or antibody; aggregated probe; dirty equipment | Filter blocking solution; centrifuge antibodies; clean trays |
| Multiple unexpected bands | Southern | Partial digestion; related sequences with low stringency; probe containing repetitive elements | Ensure complete digestion; raise stringency; use unique-sequence probes or block repeats with Cot-1 DNA |
| Multiple unexpected bands | Northern | Degraded RNA; cross-hybridization to rRNA; isoforms | Check RNA integrity; raise stringency; use probes avoiding rRNA similarity |
| Multiple unexpected bands | Western | Nonspecific antibody; proteolysis; modifications; isoforms | Validate the antibody with knockout controls; use fresh protease inhibitors; optimize antibody dilution; compare with the predicted isoform sizes |
| Smeared bands | Southern and Northern | Degraded nucleic acid; overloaded lane; high voltage during electrophoresis | Use intact starting material; load less; run at lower voltage |
| Smeared bands | Western | Overloaded lane; high salt or insoluble material; protein degradation; excess voltage | Load less protein; clarify lysate; add protease inhibitors; reduce voltage |
| Poor transfer of large molecules | Southern | Large fragments (above about 10 kb) do not elute efficiently | Depurinate briefly; extend transfer time; use a lower-percentage gel |
| Poor transfer of large proteins | Western | Large proteins transfer slowly | Use lower methanol, add SDS to the transfer buffer, extend time, use wet transfer or a lower-percentage gel |
| Poor retention of small molecules | Northern (small RNA), Western (small proteins) | Small molecules pass through the membrane or are lost during washes | Use smaller pore membrane (0.2 µm), chemical cross-linking for small RNA, shorter transfer times, or double membranes |
| Uneven or patchy signal | All | Air bubbles in transfer sandwich; uneven contact; membrane touched with bare fingers | Roll out bubbles; ensure uniform contact; handle with forceps and gloves |
| "Ghost" or white-center bands | Western (ECL) | Excess HRP depletes substrate locally | Reduce antibody or protein amounts; shorten exposure |
| Smiling bands | All | Uneven heating during electrophoresis | Run at lower voltage; use a cooled apparatus |
| Probe or antibody does not strip cleanly | All | Strong binding; harsh membrane type | Optimize stripping buffer and time; use PVDF or nylon for repeated stripping; verify by re-exposure |
| Saturated bands | Western (ECL) | Over-exposure or too much protein or antibody | Reduce exposure, use serial dilutions; use fluorescent detection for wider linear range |

---

### Quality, Reproducibility, and Reporting

- **Antibody validation is a central issue.** A single band at the expected size does not by itself prove specificity. Genetic validation (knockout or knockdown) and independent antibodies against different epitopes strengthen conclusions.
- Quantification should stay within the **linear range** of detection, which depends on both signal intensity and imaging system. Run a dilution series of the sample to confirm linearity for each target and loading control.
- **Uncropped images** should be retained and, according to many journal policies, provided as supplementary material, with molecular weight or size markers shown.
- Report reagents with identifiers (antibody catalog numbers and dilutions, probe sequences, membrane type), conditions (gel percentage, transfer parameters, blocking and wash conditions), and the quantification and normalization method.
- Use **biological replicates** (independent samples) for statistical inference, not only repeated imaging of the same blot.
- Avoid selective adjustments of contrast and brightness that obscure bands. Adjust the whole image uniformly and disclose any processing.

---

### Safety Summary

| Hazard | Mitigation |
| --- | --- |
| Radioactive probes (³²P) | Follow institutional radiation safety; use shielding, monitoring, and approved waste disposal |
| Ethidium bromide and DNA stains | Wear gloves; consider safer alternatives; dispose of waste according to rules |
| UV cross-linking and imaging | Use enclosed instruments or protective shields |
| Formaldehyde and formamide (Northern) | Work in a fume hood; wear gloves and eye protection; dispose as hazardous waste |
| Acrylamide (SDS-PAGE) | Use gloves; acrylamide monomer is neurotoxic; consider pre-cast gels |
| Methanol (Western transfer and PVDF activation) | Flammable and toxic; use in ventilated areas |
| Strong acids and bases (depurination, denaturation) | Wear gloves and eye protection |
| Electricity | Turn off power before touching electrodes; keep liquids away from power supplies |

---

### Choosing the Right Method

| Question | Preferred approach |
| --- | --- |
| Is a DNA sequence present, and what is its genomic arrangement or copy number? | Southern blot (or PCR, qPCR, and sequencing for higher throughput) |
| What is the size and abundance of a specific transcript? | Northern blot (or RT-qPCR and RNA-seq for broader or more sensitive measures) |
| Is a protein present, and what is its size and modification state? | Western blot (or ELISA, mass spectrometry, or flow cytometry depending on the question) |
| Need high-throughput genome-wide data? | Sequencing-based methods |
| Need precise absolute quantification? | Digital PCR, targeted mass spectrometry, or ELISA with standards |

---

### Conclusion

Southern, Northern, and Western blots share a common architecture: size-based separation, transfer to a membrane, blocking, specific probing, and detection. Southern blotting probes DNA by hybridization after restriction digestion and shows gene structure, copy number, and rearrangements. Northern blotting probes RNA after denaturing electrophoresis and shows transcript size, isoforms, and relative abundance. Western blotting probes proteins with antibodies after SDS-PAGE and shows protein size, abundance, and modification. Reliable results depend on high-quality starting material, efficient and verified transfer, appropriate membranes, optimized stringency or antibody dilution, validated reagents, suitable controls, and quantification within the linear range. Although higher-throughput methods have taken over many routine tasks, blotting remains an important orthogonal method for confirming target size, integrity, and identity. Specific conditions vary with the target, reagents, and equipment, so manufacturer documentation and empirical optimization should guide final protocols.

---

**Related Topics**

- Gel electrophoresis: agarose, denaturing, and SDS-PAGE systems
- Restriction endonucleases and restriction mapping
- Nucleic acid hybridization, melting temperature, and stringency
- Probe design and labeling methods
- RFLP analysis and DNA fingerprinting
- Colony and plaque hybridization
- In situ hybridization (FISH and RNA FISH)
- RNA extraction and integrity assessment
- Antibody production, validation, and epitope mapping
- Immunoprecipitation and co-immunoprecipitation
- ELISA and other immunoassays
- Mass spectrometry-based proteomics
- Quantitative PCR and RNA-seq as alternatives to Northern blotting