## Sanger Sequencing


### Overview

**Sanger sequencing**, also called the **chain-termination method** or **dideoxy sequencing**, is a method for determining the nucleotide order of a DNA fragment. It was developed by Frederick Sanger and colleagues in 1977. The method uses a DNA polymerase to synthesize new strands complementary to a template, and it includes a small proportion of chain-terminating **dideoxynucleotides (ddNTPs)** that stop synthesis at specific bases. The resulting collection of fragments, each ending at a known base, is separated by size, and the sequence is read from the order of the terminated fragments.

Sanger sequencing was the dominant sequencing technology for roughly three decades, including the Human Genome Project. Although high-throughput next-generation sequencing (NGS) has largely replaced it for large-scale work, Sanger sequencing remains the standard for verifying cloned constructs, confirming variants, sequencing PCR products, and generating high-accuracy reads of short, defined targets.

**Key Points**

- A **ddNTP** lacks the 3′-hydroxyl group needed to form a phosphodiester bond with the next nucleotide, so incorporation terminates extension.
- Each reaction contains a mixture of normal dNTPs and a low proportion of fluorescently labeled ddNTPs, producing fragments of every possible length that end at each base.
- Fragments are separated by size with single-base resolution, using **capillary electrophoresis** in modern instruments.
- Typical read lengths are about **500–1000 bases**, with per-base accuracy commonly above 99.9% in the high-quality central region of a read (instrument- and chemistry-dependent).
- Quality is lowest at the **first 20–50 bases** after the primer and declines toward the end of the read.

---

### Principle of Chain Termination

DNA polymerase extends a primer annealed to a single-stranded template by catalyzing a phosphodiester bond between the 3′-OH of the growing strand and the 5′-phosphate of the incoming dNTP.

A **2′,3′-dideoxynucleotide** has hydrogen atoms at both the 2′ and 3′ positions of the ribose. Without a 3′-OH, no further nucleotide can be added, and the strand terminates.

| Nucleotide | 2′ position | 3′ position | Effect on extension |
| --- | --- | --- | --- |
| dNTP (deoxy) | H | OH | Chain continues |
| ddNTP (dideoxy) | H | H | Chain terminates |
| NTP (ribo) | OH | OH | Not used by DNA polymerase for DNA synthesis |

#### Statistics of termination

At each position where the template calls for a given base, the polymerase incorporates either the normal dNTP (chain continues) or the corresponding ddNTP (chain terminates). The probability of termination at each such position is determined by the molar ratio of ddNTP to dNTP and by the polymerase's relative preference for the two. If the effective termination probability per position is $p$, the fraction of strands that survive to a position $n$ bases from the primer without terminating is approximately:

$$S_n = (1 - p)^{n}$$

and the fraction terminating at position $n$ is:

$$T_n = p\,(1 - p)^{n-1}$$

**Example**

Suppose $p = 0.01$ (1% termination probability per base, averaged over the base type). The fraction of strands that reach 500 bases:

$$S_{500} = (0.99)^{500} \approx 0.0066$$

**Output**

About 0.7% of strands extend 500 bases without terminating, so signal in the longest fragments is weak. This is why ddNTP concentration is tuned to balance the signal across the read length. [Inference] Real reactions deviate from this model because polymerases incorporate different ddNTPs with different efficiencies and because the local sequence context affects incorporation.

---

### Classical (Original) Method

In the original radioactive format, four separate reactions were run, each containing all four dNTPs plus one of the four ddNTPs (ddATP, ddCTP, ddGTP, or ddTTP) and a radioactive label (for example, ³²P or ³⁵S). The products were separated side by side in four lanes of a denaturing polyacrylamide gel, and the sequence was read from autoradiography, from the shortest fragment at the bottom to the longest at the top.

| Lane | ddNTP added | Fragments terminate at |
| --- | --- | --- |
| A | ddATP | Positions where the new strand has A |
| C | ddCTP | Positions where the new strand has C |
| G | ddGTP | Positions where the new strand has G |
| T | ddTTP | Positions where the new strand has T |

The sequence read from the gel is that of the **newly synthesized strand** (5′→3′, reading from the bottom of the gel upward). The template sequence is the complement.

---

### Modern Automated Sanger Sequencing

#### Dye-terminator chemistry

Modern sequencing uses a single reaction tube containing all four ddNTPs, each labeled with a different fluorescent dye (**dye terminators**). The polymerase is typically an engineered variant of Taq or related enzymes with reduced discrimination against ddNTPs, which produces more even peak heights.

| Component | Role |
| --- | --- |
| Template DNA | Plasmid, PCR product, or other purified DNA to be sequenced |
| Single sequencing primer | Anneals to one strand and defines the start of the read |
| Thermostable DNA polymerase (engineered) | Extends the primer and incorporates ddNTPs |
| dNTPs | Normal building blocks |
| Fluorescent ddNTPs (four dyes) | Terminate extension and identify the terminal base |
| Buffer with Mg²⁺ | Supports polymerase activity |

#### Cycle sequencing

Unlike exponential PCR, **cycle sequencing** uses a **single primer**, so product accumulates linearly. Thermal cycling (typically 25–30 cycles) repeatedly denatures the template, anneals the primer, and extends it. Many cycles generate enough labeled product from small amounts of template.

| Step | Typical temperature | Typical duration |
| --- | --- | --- |
| Denaturation | 96°C | 10–30 s |
| Primer annealing | 50–55°C | 5–15 s |
| Extension and termination | 60°C | 2–4 min |

[Inference] Exact times and temperatures depend on the kit chemistry, so the supplier's recommended program should be used.

#### Post-reaction cleanup

Unincorporated dye terminators migrate with small fragments and produce broad "dye blobs" that obscure the early sequence. They are removed before electrophoresis by methods such as:

- **Ethanol/EDTA or ethanol/sodium acetate precipitation**
- **Magnetic bead cleanup** (SPRI-type)
- **Gel filtration spin columns**
- **Enzymatic cleanup** (for example, shrimp alkaline phosphatase plus exonuclease I, used to clean PCR templates before the sequencing reaction, which is a separate step from dye-terminator removal)

#### Capillary electrophoresis detection

The labeled fragments are injected into thin capillaries filled with a flowable polymer. An electric field drives the negatively charged DNA fragments toward the anode, with shorter fragments migrating faster. Near the end of the capillary, a laser excites the dyes, and a detector records fluorescence in four spectral channels.

The output is a **chromatogram** (also called an electropherogram or trace file): four colored traces of fluorescence intensity against time (equivalent to fragment length). A base-calling algorithm converts each peak to a nucleotide and assigns a **quality value** to each base.

| Base | Conventional chromatogram color |
| --- | --- |
| A | Green |
| C | Blue |
| G | Black |
| T | Red |

[Inference] Colors are a software convention rather than a physical property, and some programs use different schemes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 430" width="100%" role="img" aria-label="Principle of Sanger chain-termination sequencing">
<title>Sanger Chain-Termination Principle (svg_diagram)</title>
<rect x="0" y="0" width="780" height="430" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Sanger Chain-Termination Principle (svg_diagram)</text>

<text x="30" y="68" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Template (3' to 5'):</text>

<rect x="190" y="52" width="540" height="22" fill="`#e2e8f0`" stroke="`#4a5568`" />

<text x="460" y="68" text-anchor="middle" font-family="Courier New, monospace" font-size="13" fill="`#111111`">3'- T A C G T A G C T A G C -5'</text>

<text x="30" y="108" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Primer annealed:</text>

<rect x="190" y="92" width="130" height="22" fill="`#bee3f8`" stroke="`#2b6cb0`" />

<text x="255" y="108" text-anchor="middle" font-family="Courier New, monospace" font-size="13" fill="`#111111`">5'- A T G -3'</text>

<text x="30" y="160" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Terminated products:</text>

<rect x="190" y="175" width="400" height="22" fill="#fde8e8" stroke="#c53030" />
<text x="390" y="191" text-anchor="middle" font-family="Courier New, monospace" font-size="12" fill="#111111">ATG C A T C G A T C G (ends at ddG: 11 nt)</text>
<rect x="190" y="205" width="340" height="22" fill="#fde8e8" stroke="#c53030" />
<text x="360" y="221" text-anchor="middle" font-family="Courier New, monospace" font-size="12" fill="#111111">ATG C A T C G A T C (ends at ddC: 10 nt)</text>
<rect x="190" y="235" width="300" height="22" fill="#fde8e8" stroke="#c53030" />
<text x="340" y="251" text-anchor="middle" font-family="Courier New, monospace" font-size="12" fill="#111111">ATG C A T C G A T (ends at ddT: 9 nt)</text>
<rect x="190" y="265" width="260" height="22" fill="#fde8e8" stroke="#c53030" />
<text x="320" y="281" text-anchor="middle" font-family="Courier New, monospace" font-size="12" fill="#111111">ATG C A T C G A (ends at ddA: 8 nt)</text>
<rect x="190" y="295" width="220" height="22" fill="#fde8e8" stroke="#c53030" />
<text x="300" y="311" text-anchor="middle" font-family="Courier New, monospace" font-size="12" fill="#111111">ATG C A T C G (ends at ddG: 7 nt)</text>

<text x="390" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Each ddNTP stops synthesis at every position where its base is called for</text>

<text x="390" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Fragments are sorted by size by capillary electrophoresis; the last base of each fragment is read by its dye</text>

<text x="390" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">(Schematic, shortened for clarity; fragments shown are illustrative)</text>

</svg>

---

### Sample Preparation and Reaction Design

#### Template requirements

| Template | Typical amount per reaction (varies by facility and kit) | Notes |
| --- | --- | --- |
| Plasmid DNA | About 150–300 ng (for example, 200–500 ng for 5–10 kb plasmids) | High purity needed; avoid RNA, salts, and ethanol carryover |
| Purified PCR product | About 1–3 ng per 100 bp of amplicon (roughly 10–40 ng for 500–1000 bp) | Remove primers and dNTPs first (column, bead, or enzymatic cleanup) |
| Cosmid or BAC DNA | Several hundred ng to a few µg | Needs special protocols and longer cycling |
| Genomic DNA (direct) | Generally not suitable | Complex templates need amplification first or specialized protocols |

[Inference] These amounts are typical ranges used by many sequencing cores. The sequencing provider or kit manual should be followed for exact values.

#### Primer requirements

| Parameter | Guideline |
| --- | --- |
| Length | 18–25 nt |
| Melting temperature | About 50–60°C (higher for some kits) |
| GC content | About 40–60% |
| Quantity | About 3–10 pmol (for example, 3.2 pmol) per reaction |
| Specificity | Must bind a single site on the template |
| Design | Avoid hairpins, repeats, and runs of identical bases; position at least 50 bases upstream of the region of interest because the first 20–50 bases are unreliable |

Universal primers (M13 forward and reverse, T7, T3, SP6) bind vector sequences flanking cloning sites. Gene-specific primers are used for PCR products and for "primer walking."

#### Common template problems

| Problem | Effect on trace | Cause or remedy |
| --- | --- | --- |
| Residual PCR primers | Overlapping sequences, mixed peaks | Clean PCR product thoroughly |
| Mixed templates (two plasmids, mixed colonies) | Double peaks throughout | Re-pick single colonies; sequence a single clone |
| Salt, ethanol, or EDTA carryover | Weak or failed reaction | Re-purify; elute in water or low-salt buffer |
| Primer binds at multiple sites | Messy overlapping reads | Redesign primer |
| Secondary structure or GC-rich regions | Abrupt signal loss or compression | Use additives (such as betaine or DMSO), a different dye chemistry, or specialized "difficult template" protocols |
| Homopolymer runs (for example, long polyA) | Signal drops or polymerase slippage after the run | Sequence from the opposite strand |
| Contamination | Unexpected peaks | Use clean technique and fresh reagents |

---

### Reading and Interpreting Chromatograms

#### Features of a good trace

- Evenly spaced, sharp, well-resolved peaks of **single color** at each position.
- Low, flat baseline noise.
- Peak heights are not identical (the polymerase incorporates different dye terminators with different efficiency, producing characteristic height patterns), but they are consistent enough to call.
- A gradual decline in peak height and resolution toward the end of the read.

#### Typical regions of a read

| Region | Characteristics |
| --- | --- |
| **Start (about 1–40 bases)** | Unresolved dye blobs and poor-quality peaks; discard |
| **High-quality region (about 40–700 bases)** | Clean, well-spaced peaks; most reliable data |
| **Tail (after about 700–900 bases)** | Peaks broaden and overlap; signal declines; lower accuracy |

#### Quality values

Base-calling software commonly assigns a **Phred quality score** $Q$ to each base, related to the estimated error probability $P_{err}$:

$$Q = -10 \log_{10}(P_{err})$$

| Phred score | Error probability | Base-call accuracy |
| --- | --- | --- |
| 10 | 1 in 10 | 90% |
| 20 | 1 in 100 | 99% |
| 30 | 1 in 1,000 | 99.9% |
| 40 | 1 in 10,000 | 99.99% |

**Example**

A base has a Phred score of 35.

$$P_{err} = 10^{-35/10} = 10^{-3.5} \approx 3.2 \times 10^{-4}$$

**Output**

The estimated error probability is about 0.03%, meaning about 99.97% accuracy for that base call.

A common quality-trimming practice is to keep the region where a sliding window of bases averages Q20 or Q30 or higher.

#### Detecting heterozygous positions and mixed signals

- At a **heterozygous single-nucleotide variant** in diploid DNA amplified from both alleles, two peaks of different colors appear at the same position, each at roughly half the height of neighboring single peaks. Software often labels the position with an IUPAC ambiguity code (for example, R = A/G, Y = C/T).
- **Heterozygous insertions or deletions** cause the trace to become mixed and out of register downstream of the variant, because the two alleles are offset by the length of the indel. The shifted overlap can be deconvolved with specialized software, or the alleles can be separated by cloning individual PCR products before sequencing.
- **Mixed-template** or **contaminated** traces show multiple overlapping peaks throughout the read, unlike the localized double peak of a true heterozygous site.

#### Common artifacts

| Artifact | Appearance | Cause |
| --- | --- | --- |
| **Dye blobs** | Broad peaks near bases 70–90, often one color | Residual unincorporated dye terminators |
| **Compressions** | Peaks bunched together, then a gap (typical in GC-rich stretches) | Secondary structure causes aberrant mobility in the capillary |
| **Stutter or slippage** | Mixed peaks after homopolymer or short tandem repeat | Polymerase slippage on repeats |
| **Signal decay** | Gradual drop in peak height | Natural limit of the method; excess ddNTP; template quantity |
| **Early termination** | Trace ends abruptly | Strong secondary structure, a homopolymer, or a bad template |
| **Pull-up (bleed-through)** | Small peaks of one color under large peaks of another | Spectral overlap of dyes, usually corrected by instrument calibration |

---

### Strategies for Sequencing Longer Targets

| Strategy | Description |
| --- | --- |
| **Primer walking** | A new primer is designed from the end of a previous high-quality read to extend sequence along a longer fragment |
| **Bidirectional sequencing** | Both strands are sequenced (forward and reverse primers) so each base is read twice, increasing confidence and covering primer-proximal low-quality regions |
| **Nested deletion or subcloning** | The insert is cut into overlapping pieces and subcloned for sequencing with universal primers |
| **Transposon-mediated sequencing** | A transposon inserts randomly into the target, providing priming sites for sequencing outward |
| **Shotgun sequencing** | The target (or whole genome) is randomly fragmented, fragments are cloned, many clones are sequenced, and overlapping reads are assembled computationally (this approach underlies early genome projects) |

The number of reads required for shotgun coverage follows the **Lander-Waterman** approach. Average coverage is:

$$c = \frac{N \cdot L}{G}$$

where $N$ is the number of reads, $L$ is the read length, and $G$ is the target (genome) length. The expected fraction of the target covered by at least one read is approximately:

$$f = 1 - e^{-c}$$

**Example**

A 50 kb cosmid is shotgun-sequenced with 600-base reads. How many reads give 8× coverage?

$$N = \frac{c \cdot G}{L} = \frac{8 \times 50{,}000}{600} \approx 667$$

Expected fraction covered at $c = 8$:

$$f = 1 - e^{-8} \approx 0.99966$$

**Output**

About 670 reads give 8× average coverage and an expected fraction covered of about 99.97%, leaving roughly 0.03% (about 17 bases) uncovered on average, which is why finishing often requires targeted extra reads.

---

### Applications

| Application | Notes |
| --- | --- |
| **Verification of cloned constructs** | Confirms insert sequence, orientation, and junctions; checks for PCR-introduced mutations |
| **Sequencing PCR amplicons** | Identification of species (for example, barcoding with 16S rRNA, COI, ITS), confirmation of expected products |
| **Variant confirmation** | Validating variants found by NGS; testing family members for a known mutation |
| **Clinical single-gene testing** | Targeted analysis of small genes or hotspots, such as in some inherited disorders |
| **Genotyping and microsatellite analysis** | Sizing STR alleles by capillary electrophoresis fragment analysis (a related use of the same instruments) |
| **Mutagenesis confirmation** | Checking site-directed mutants and CRISPR edits at the target locus |
| **Editing outcome analysis** | Decomposition of mixed traces from edited cell pools to estimate indel frequencies (using computational tools such as TIDE or ICE) |
| **Sequencing of vector and plasmid backbones** | Quality control of plasmid stocks |
| **Historic genome projects** | Clone-by-clone and whole-genome shotgun sequencing |

---

### Sanger Sequencing versus Next-Generation Sequencing

| Feature | Sanger sequencing | Next-generation sequencing (short-read, for example) |
| --- | --- | --- |
| Reads per run | One read per reaction (96 to 384 reads per plate per run, instrument-dependent) | Millions to billions of reads per run |
| Read length | About 500–1000 bases | About 50–300 bases (short-read); much longer for long-read platforms |
| Per-read accuracy | Very high in the good region (often above 99.9%) | High per-base, with accuracy achieved by consensus of many reads |
| Cost per sample for a single short target | Low | Higher for a single target |
| Cost per base for large targets | High | Very low |
| Detection of low-frequency variants | Poor (limit about 15–20% allele fraction, [Inference] varies with software and trace quality) | Good, depending on depth |
| Typical use | Confirmation, small targets, clones | Genomes, exomes, transcriptomes, panels, metagenomics |
| Turnaround for single samples | Often same day to a few days | Typically batch-based, longer |

**Key Points**

- Sanger sequencing is often used as an orthogonal confirmation for important findings, although some laboratories have moved to validated NGS workflows for confirmation, depending on local policies.
- For a single clone or amplicon, Sanger sequencing is usually faster and cheaper than setting up an NGS run.

---

### Workflow Overview

```mermaid
flowchart TD
    A["Template: plasmid, cleaned PCR product"] --> B["Add primer, polymerase, dNTPs, fluorescent ddNTPs"]
    B --> C["Cycle sequencing: denature, anneal, extend and terminate"]
    C --> D["Cleanup: remove unincorporated dye terminators"]
    D --> E["Capillary electrophoresis: size separation"]
    E --> F["Laser excitation and four-color detection"]
    F --> G["Base calling and quality scores"]
    G --> H{"Trace quality acceptable?"}
    H -->|No| I["Troubleshoot: template, primer, cleanup, chemistry"]
    I --> A
    H -->|Yes| J["Trim low-quality ends"]
    J --> K["Align to reference or assemble contigs"]
    K --> L["Interpret: confirm sequence, find variants"]
```

---

### Data Analysis

1. **Inspect the chromatogram** visually, especially around positions of interest, instead of relying on the text sequence alone.
2. **Trim** low-quality ends and the early primer-proximal region.
3. **Align** the read to the expected reference sequence (for example, with BLAST, pairwise alignment, or desktop sequence-analysis software). Differences are examined in the trace file to separate true variants from base-calling errors.
4. **Assemble** overlapping forward and reverse reads into a **consensus** (contig). Agreement between strands provides independent confirmation. Where reads disagree, the trace quality and peak shape determine which call is correct.
5. **Annotate and interpret.** For clones, confirm reading frame, start and stop codons, and junctions. For variants, describe changes using standard nomenclature (for example, HGVS) and consider functional consequences.

Typical file formats include **.ab1** (raw trace and base calls from Applied Biosystems-type instruments), **.scf**, **FASTA** (sequence only), and **FASTQ** (sequence plus quality scores).

---

### Troubleshooting

| Symptom | Likely causes | Remedies |
| --- | --- | --- |
| No signal or very weak signal | Too little template or primer; failed reaction; inhibitors; wrong primer orientation or no binding site | Quantify DNA accurately; check primer sequence against the template; re-purify the template |
| Sequence starts clean but dies abruptly | Secondary structure, GC-rich stretch, or homopolymer | Sequence from the other strand; use difficult-template chemistry or additives |
| Mixed peaks from the start | Multiple templates; primer-dimer; leftover PCR primers; multiple primer binding sites | Re-pick a single colony; clean PCR product; redesign primer |
| Broad dye blobs around base 70–90 | Inefficient removal of dye terminators | Repeat cleanup (more careful bead or column cleanup, correct ethanol wash) |
| High background noise | Poor-quality template; too much template; low instrument performance | Reduce template amount; re-purify; check instrument calibration |
| Excess signal and early peak saturation (off-scale peaks) | Too much template | Dilute template; reduce reaction amount |
| Sequence quality drops quickly after about 300 bases | Low template quantity or quality; older polymerase or dye reagents | Increase template within recommended range; use fresh reagents |
| Double peaks at a single position with the rest of the trace clean | Heterozygous variant (diploid sample), or mixed population | Check against a reference and sequence the opposite strand to confirm |
| Reads do not match expected sequence | Wrong template; contamination; sample swap; unexpected mutation | Verify sample identity; compare with a reference using BLAST; repeat with a fresh colony or extraction |
| Poor results from PCR products | Residual primers, non-specific bands, multiple products | Gel-purify the target band; optimize PCR for a single product |

---

### Limitations

- Each reaction yields **one read** from one primer, so throughput is low compared with NGS.
- The first 20–50 bases and bases beyond about 800–1000 are unreliable.
- Poor sensitivity for **mixed samples**, mosaic variants, and low-frequency alleles (generally detects variants only above about 15–20% of the signal, depending on the trace and software).
- Difficult sequences (long homopolymers, repeats, GC-rich secondary structure, and strong hairpins) can stop or distort reads.
- Cost per base is high for large genomic regions, and scaling to whole genomes is impractical compared with NGS.
- Requires a **pure single template** for clean interpretation.

---

### Safety and Good Practice

- Fluorescent dye terminators and formamide (used to denature samples in some protocols) require standard chemical-handling precautions. Consult the safety data sheets for the reagents in use.
- Wear gloves and avoid cross-contamination between samples. Use filter tips when setting up reactions.
- Record sample IDs, primers, kit lot numbers, and instrument runs for traceability, especially in clinical and regulated settings.
- Retain raw trace files (.ab1), not only the text sequence, since they are the primary evidence for variant calls.

---

### Conclusion

Sanger sequencing reads DNA by generating a nested set of fragments, each terminated at a known base by a fluorescent dideoxynucleotide, then separating them by size and reading the terminal dye. Automated cycle sequencing with capillary electrophoresis provides accurate reads of roughly 500–1000 bases from a single primer, making it the standard for confirming plasmid constructs, PCR products, and individual variants. Reliable results depend on pure single templates, appropriate primer design, thorough removal of unincorporated dye terminators, careful trace inspection, and bidirectional coverage. Next-generation sequencing has replaced Sanger sequencing for large-scale projects, but Sanger sequencing remains valuable for targeted, high-accuracy work. Read lengths, accuracy, and optimal template amounts vary with the instrument, chemistry, and facility, so supplier documentation and local validation should guide final protocol decisions.

---

**Related Topics**

- Next-generation sequencing platforms and library preparation
- Capillary electrophoresis and fragment analysis
- Phred quality scores and base-calling algorithms
- Genome assembly and shotgun sequencing
- PCR product purification and template preparation
- Heterozygous indel detection and trace decomposition (TIDE, ICE)
- Barcoding and species identification by amplicon sequencing
- Long-read sequencing technologies
- DNA cloning verification workflows
- Variant nomenclature and clinical interpretation
- Quality management in clinical sequencing laboratories