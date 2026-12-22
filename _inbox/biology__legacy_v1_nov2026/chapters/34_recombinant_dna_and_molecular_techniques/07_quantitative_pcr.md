## Quantitative PCR


### Overview

**Quantitative PCR (qPCR)**, also called **real-time PCR**, is a polymerase chain reaction format in which the accumulation of amplicon is monitored by fluorescence during every cycle, rather than only at the end. Because the cycle at which fluorescence becomes detectable depends on how much target was present at the start, qPCR converts amplification into a quantitative measurement of nucleic acid. When the template is RNA, a reverse transcription step is added first (**RT-qPCR**) to measure transcript abundance.

**Key Points**

- Fluorescence is recorded each cycle, and the **quantification cycle (Cq**, also written Ct or Cp) is the cycle at which the signal crosses a defined threshold.
- A lower Cq means more starting template. Each 10-fold difference in template shifts Cq by about 3.32 cycles at 100% efficiency.
- Quantification is most reliable in the **exponential phase**, not at the plateau, which is why endpoint gel band intensity is not quantitative.
- Results can be **absolute** (copies, using a standard curve) or **relative** (fold change, normalized to reference genes).
- Specificity depends on primer design and detection chemistry. Validation (efficiency, linearity, melt curve, controls) is part of the method, not an optional extra.

---

### Principle of Real-Time Detection

A thermal cycler with an optical module excites a fluorophore and measures emission at a defined point of each cycle (usually the end of annealing or extension). The raw fluorescence is plotted against cycle number to produce an **amplification curve**.

#### Components of an amplification curve

| Region | Description |
| --- | --- |
| **Baseline** | Early cycles in which fluorescence reflects background noise rather than product. The baseline is estimated and subtracted |
| **Threshold** | A fluorescence level placed within the exponential phase, well above baseline noise |
| **Cq** | The fractional cycle number at which the curve crosses the threshold |
| **Exponential phase** | Product roughly doubles each cycle; the log-linear region used for quantification |
| **Linear and plateau phases** | Reagent depletion and product inhibition reduce efficiency; not used for quantification |

The fluorescence signal after baseline correction is commonly described as $R_n$ (normalized reporter), with ΔRn being $R_n$ minus the baseline. Many instruments normalize to a passive reference dye (for example, ROX) to correct for well-to-well volume and optical differences.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="100%" role="img" aria-label="Schematic qPCR amplification curves showing baseline, threshold, and Cq">
<title>qPCR Amplification Curve (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">qPCR Amplification Curve (svg_diagram)</text>
<line x1="80" y1="60" x2="80" y2="320" stroke="#333333" stroke-width="2" />
<line x1="80" y1="320" x2="710" y2="320" stroke="#333333" stroke-width="2" />
<text x="28" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111" transform="rotate(-90 28 190)">Fluorescence (relative units)</text>
<text x="395" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cycle number</text>
<line x1="80" y1="250" x2="710" y2="250" stroke="#c53030" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="705" y="243" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#c53030">Threshold</text>
<path d="M 80 312 C 200 312 250 311 290 305 C 330 295 350 250 375 200 C 395 150 410 105 440 90 C 470 80 520 78 700 77" fill="none" stroke="#2b6cb0" stroke-width="3" />
<path d="M 80 313 C 250 313 330 312 370 308 C 410 300 430 265 455 215 C 475 165 490 125 520 108 C 550 98 600 95 700 94" fill="none" stroke="#2f855a" stroke-width="3" />
<line x1="353" y1="250" x2="353" y2="320" stroke="#2b6cb0" stroke-width="1.5" stroke-dasharray="3 3" />
<line x1="436" y1="250" x2="436" y2="320" stroke="#2f855a" stroke-width="1.5" stroke-dasharray="3 3" />
<text x="353" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#2b6cb0">Cq (high template)</text>
<text x="436" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#2f855a">Cq (low template)</text>

<text x="170" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Baseline</text>

<text x="560" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Plateau</text>

<text x="400" y="180" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Exponential phase</text>

</svg>

---

### Detection Chemistries

#### Intercalating dyes

**SYBR Green I** (and related dyes such as EvaGreen) fluoresces strongly when bound to double-stranded DNA. Signal rises as amplicon accumulates.

- **Advantages:** inexpensive, only primers needed, flexible for many targets, and compatible with melt-curve analysis.
- **Limitations:** the dye binds any double-stranded DNA, including primer-dimers and nonspecific products, so specificity must be verified by melt curve and, when needed, gel or sequencing. Multiplexing in one tube is not generally possible.

#### Sequence-specific probes

| Probe type | Mechanism | Notes |
| --- | --- | --- |
| **Hydrolysis (TaqMan) probe** | An oligonucleotide labeled with a 5′ reporter dye and a 3′ quencher anneals between the primers. During extension, the 5′→3′ exonuclease activity of Taq polymerase cleaves the probe, separating reporter from quencher and raising fluorescence | Highly specific; each cycle adds irreversible signal; supports multiplexing with different reporters; minor groove binder (MGB) and locked nucleic acid (LNA) modifications allow shorter probes with higher specificity |
| **Molecular beacon** | Hairpin probe with reporter and quencher held together in the stem; hybridization to target opens the hairpin and restores fluorescence | Good discrimination of single-nucleotide differences; more demanding design |
| **Scorpion primer** | Probe covalently linked to a primer; target-specific intramolecular hybridization after extension separates reporter from quencher | Fast kinetics; complex design |
| **FRET hybridization probes (for example, LightCycler)** | Two adjacent probes bring a donor and acceptor dye together on the target | Useful for melt-based genotyping |

**Key Points**

- Probe-based assays add a third level of specificity (primers plus probe) and are generally preferred for diagnostics and for distinguishing closely related sequences.
- Probe assays do not report primer-dimers, because those lack the probe-binding site.
- Reporter and quencher choices must match the instrument's optical channels, and multiplexed assays need dyes with minimal spectral overlap.

#### Comparison

| Feature | SYBR Green (dye) | Hydrolysis probe |
| --- | --- | --- |
| Specificity | Primer-dependent; needs melt curve | Primers plus probe |
| Cost per reaction | Lower | Higher |
| Setup effort | Low | Higher (probe design and validation) |
| Multiplexing | Not practical in one tube | Yes, with distinct fluorophores |
| Detects primer-dimers | Yes | No |
| Typical use | Expression screening, assay development | Diagnostics, genotyping, multiplex assays |

---

### Assay Design

#### Primer and probe design

| Parameter | Guideline |
| --- | --- |
| Amplicon length | 70–150 bp (short amplicons favor efficiency near 100%) |
| Primer length | 18–25 nt |
| Primer $T_m$ | About 58–62°C, with forward and reverse within about 1–2°C |
| GC content | 40–60% |
| Probe $T_m$ | About 5–10°C above the primer $T_m$ |
| Probe design | Avoid a G at the 5′ end (it can quench the reporter); avoid long runs of a single base |
| Specificity | Check for unique binding (for example, BLAST) and for secondary structure and dimers |
| RNA targets | Span an **exon-exon junction** or place primers in different exons so genomic DNA amplicons are longer or not produced |

#### Reverse transcription for RT-qPCR

| Format | Description | Considerations |
| --- | --- | --- |
| **One-step** | Reverse transcription and PCR in one tube with a single reaction mix | Less handling, lower contamination risk, suited to high-throughput; limited ability to run multiple targets from one cDNA |
| **Two-step** | cDNA is synthesized first, then aliquots are used in separate qPCR reactions | Flexible; cDNA can be stored and reused for many targets |

Priming for the reverse transcription step can use **oligo(dT)** (poly-A mRNA, 3′ bias), **random hexamers** (all RNA, including rRNA unless depleted), or **gene-specific primers** (most specific). [Inference] Different priming methods can change the apparent abundance of the same transcript, so one method should be used consistently across comparisons.

---

### Quantification Strategies

#### Efficiency and the standard curve

Per-cycle efficiency $E$ describes how much the amount of amplicon increases each cycle ($E = 1$ is a perfect doubling):

$$N_n = N_0 \times (1 + E)^n$$

A **standard curve** is built from a serial dilution of known template quantity. Cq is plotted against $\log_{10}$ of the starting quantity, and a straight line is fitted:

$$C_q = m \cdot \log_{10}(Q) + b$$

Efficiency is derived from the slope $m$:

$$E = 10^{-1/m} - 1$$

| Slope | Efficiency |
| --- | --- |
| −3.32 | 100% |
| −3.58 | about 90% |
| −3.10 | about 110% |

**Example**

A five-point 10-fold dilution series gives $m = -3.40$ and $R^2 = 0.998$.

$$E = 10^{-1/(-3.40)} - 1 = 10^{0.294} - 1 \approx 0.97$$

**Output**

Efficiency is about 97%, within the commonly used acceptance range of roughly 90–110%. An $R^2$ of at least about 0.98–0.99 indicates good linearity.

Efficiency above 110% often suggests inhibitors in concentrated samples, pipetting error in the dilution series, or primer-dimer signal (for dye assays). Efficiency well below 90% suggests poor primer design or suboptimal reaction conditions.

#### Absolute quantification

An unknown sample's quantity is read from the standard curve:

$$Q_{unknown} = 10^{(C_{q,unknown} - b)/m}$$

Standards are typically **plasmids** carrying the target, **synthetic gBlocks or oligonucleotides**, **in vitro transcribed RNA** (for RT-qPCR), or **purified amplicons** of known concentration.

Copy number of a double-stranded standard from its mass:

$$\text{copies} = \frac{m_{DNA}\ (\text{g}) \times 6.022 \times 10^{23}}{L\ (\text{bp}) \times 650\ \text{g/mol}}$$

**Example**

A 4,000 bp plasmid standard is prepared at 10 ng.

$$\text{copies} = \frac{10 \times 10^{-9} \times 6.022 \times 10^{23}}{4000 \times 650} = \frac{6.022 \times 10^{15}}{2.6 \times 10^{6}} \approx 2.3 \times 10^{9}$$

**Output**

About 2.3 × 10⁹ copies in 10 ng. A dilution series from this stock can span many orders of magnitude to build the standard curve.

#### Relative quantification

Relative quantification expresses the amount of target in a test sample compared with a calibrator (for example, an untreated control), normalized to one or more **reference (housekeeping) genes**.

**Livak ($2^{-\Delta\Delta C_q}$) method.** Valid when target and reference assays both have efficiency close to 100% (or at least equal):

$$\Delta C_q = C_{q,\text{target}} - C_{q,\text{reference}}$$



$$\Delta\Delta C_q = \Delta C_{q,\text{test}} - \Delta C_{q,\text{calibrator}}$$



$$\text{Fold change} = 2^{-\Delta\Delta C_q}$$

**Example**

| Sample | $C_q$ target | $C_q$ reference | $\Delta C_q$ |
| --- | --- | --- | --- |
| Control | 26.0 | 19.0 | 7.0 |
| Treated | 23.5 | 19.5 | 4.0 |

$$\Delta\Delta C_q = 4.0 - 7.0 = -3.0 \qquad \text{Fold change} = 2^{3.0} = 8$$

**Output**

The target transcript is about 8-fold higher in the treated sample than in the control after normalization.

**Pfaffl method.** Corrects for different efficiencies of target and reference assays:

$$\text{Ratio} = \frac{(1 + E_{target})^{\Delta C_{q,target}(\text{control} - \text{test})}}{(1 + E_{ref})^{\Delta C_{q,ref}(\text{control} - \text{test})}}$$

**Example**

Target efficiency is 0.92, reference efficiency is 0.98. The target $C_q$ drops from 26.0 (control) to 23.5 (treated), a difference of 2.5. The reference $C_q$ changes from 19.0 (control) to 19.5 (treated), a difference of −0.5.

$$\text{Ratio} = \frac{(1.92)^{2.5}}{(1.98)^{-0.5}} = \frac{5.12}{0.711} \approx 7.2$$

**Output**

The efficiency-corrected fold change is about 7.2, compared with 8 from the simple Livak calculation, showing why efficiency should be measured rather than assumed.

#### Choosing and validating reference genes

- Classic housekeeping genes (for example, *GAPDH*, *ACTB*, *18S rRNA*) can vary across tissues, treatments, and disease states, so stability under the actual experimental conditions must be demonstrated.
- Best practice is to test several candidates with algorithms such as geNorm, NormFinder, or BestKeeper, and to normalize to the **geometric mean** of two or more stable reference genes.
- [Inference] Using a single unvalidated reference gene is a common source of incorrect fold-change conclusions.

---

### Melt-Curve Analysis (Dye Assays)

After cycling, temperature is raised gradually (for example, from about 60°C to 95°C) while fluorescence is recorded. As double-stranded DNA melts, dye is released and fluorescence drops. The negative first derivative of fluorescence with respect to temperature, $-dF/dT$, yields peaks at the melting temperature $T_m$ of each product.

| Observation | Interpretation |
| --- | --- |
| One sharp peak at the expected $T_m$ | Likely a single specific product |
| A lower-$T_m$ peak (often about 70–80°C) | Likely primer-dimers |
| Multiple peaks | Nonspecific products or multiple isoforms |
| Broad or shifted peak | Heterogeneous products or inhibitors |

**High-resolution melt (HRM)** analysis uses saturating dyes and tight temperature ramps to detect sequence variants (SNPs, methylation differences) from small shifts in melt profiles.

---

### Standard Protocol

**Example**

A 20 µL SYBR Green RT-qPCR (two-step) to measure a transcript relative to a reference gene.

1. **RNA extraction and quality control.** Extract total RNA, treat with DNase, and confirm purity (A₂₆₀/A₂₈₀ about 2.0) and integrity (for example, RNA integrity number by microfluidic electrophoresis).
2. **cDNA synthesis.** Use the same RNA input mass for every sample (for example, 500 ng–1 µg), with a reverse transcriptase and a chosen priming strategy. Include a **no-RT control** for each sample.
3. **Assay validation.** Run a serial dilution of pooled cDNA for each primer pair to determine efficiency and linear range.
4. **Reaction assembly.** For each well combine the master mix, primers, template, and nuclease-free water.

| Component | Volume (20 µL reaction) |
| --- | --- |
| 2× SYBR Green master mix (contains hot-start polymerase, dNTPs, Mg²⁺, buffer) | 10 µL |
| Forward primer (10 µM) | 0.4–0.8 µL (final about 200–400 nM) |
| Reverse primer (10 µM) | 0.4–0.8 µL |
| cDNA template (diluted) | 2–5 µL |
| Nuclease-free water | To 20 µL |

5. **Plate layout.** Run each sample in **technical triplicate** for each target, plus no-template controls (NTC) and no-RT controls. Place samples compared in the same plate where possible.
6. **Cycling program** (follow master mix instructions):

| Stage | Temperature | Time | Cycles |
| --- | --- | --- | --- |
| Polymerase activation / initial denaturation | 95°C | 2–10 min | 1 |
| Denaturation | 95°C | 5–15 s | 40 |
| Annealing and extension (combined) | 60°C | 30–60 s (fluorescence read) |  |
| Melt curve | 65°C to 95°C ramp | Instrument default | 1 |

7. **Analysis.** Set baseline and threshold consistently, inspect amplification and melt curves, exclude failed wells with justification, then compute $\Delta C_q$ and fold changes.

**Output**

Amplification curves for each sample, a single melt peak per assay, NTC wells with no amplification or very late Cq, and fold-change values with an appropriate measure of variability.

---

### Controls and Quality Criteria

| Control | Purpose | Expected result |
| --- | --- | --- |
| **No-template control (NTC)** | Detects contamination of reagents or primer-dimer signal | No amplification (or Cq much later than samples; in dye assays, a primer-dimer melt peak is distinguishable) |
| **No-RT control** | Detects genomic DNA carryover in RT-qPCR | No amplification, or Cq at least about 5 cycles later than the +RT sample |
| **Positive control / calibrator** | Confirms assay performance and allows run-to-run comparison | Reproducible Cq |
| **Inter-run calibrator** | Corrects for differences between plates | Same sample on each plate |
| **Spike-in control** | Detects inhibition or extraction loss | Expected Cq for the spike |
| **Standard curve** | Establishes efficiency, dynamic range, and limits | Slope near −3.32, $R^2 > 0.98$ |

**Assay performance parameters to document**

- **Efficiency** and **linear dynamic range** (commonly 5–7 log₁₀ units).
- **Limit of detection (LOD)**: the lowest concentration detected in a stated fraction of replicates (often 95%).
- **Limit of quantification (LOQ)**: the lowest concentration quantified with acceptable precision.
- **Precision**: repeatability of technical replicates (a standard deviation of Cq of about 0.2 or less is often considered good).
- **Specificity**: single melt peak or probe-specific signal, and confirmation by sequencing during development.

**Reporting standards.** The **MIQE guidelines** (Minimum Information for Publication of Quantitative Real-Time PCR Experiments) specify the experimental details that should be reported, including sample handling, RNA quality, assay design, validation data, and data analysis. The related **dMIQE** guidelines cover digital PCR.

---

### Multiplex qPCR

Multiplex qPCR amplifies and detects several targets in one well using probes labeled with spectrally distinct fluorophores (commonly FAM, HEX/VIC, Cy5, ROX-like dyes).

- Common designs include a target plus an **internal control** or **endogenous reference** in the same well.
- Primer and probe sets must be optimized together, because competition for reagents can reduce efficiency for low-abundance targets. Limiting primer concentrations of the more abundant target can help.
- Instrument filters must match the chosen dyes, and crosstalk correction (color compensation) may be needed.

---

### Digital PCR Compared with qPCR

| Feature | qPCR | Digital PCR (dPCR / ddPCR) |
| --- | --- | --- |
| Quantification | Relative to a standard curve or reference | Absolute counting by endpoint partitioning, with Poisson correction |
| Dependence on efficiency | Strong | Reduced |
| Tolerance to inhibitors | Lower | Often higher, because endpoint calls are binary |
| Sensitivity to rare variants | Moderate | High |
| Throughput and cost | High throughput, lower cost per sample | Lower throughput, higher cost per sample |

The mean copies per partition follows from the fraction of negative partitions:

$$\lambda = -\ln\left(\frac{N_{neg}}{N_{total}}\right)$$



---

### Applications

| Area | Examples |
| --- | --- |
| **Gene expression** | Validating RNA-seq or microarray results; measuring transcript changes after treatment |
| **Clinical diagnostics** | Detecting and quantifying viral RNA/DNA (for example, viral load), bacterial pathogens, and tumor-associated markers |
| **Genotyping** | Allelic discrimination by dual-probe assays or HRM; SNP detection |
| **Copy number variation** | Comparing target dosage with a reference locus |
| **Transgene and GMO analysis** | Quantifying transgene copy number or percentage of modified content |
| **Microbiology and environmental work** | Quantifying microbial communities (for example, 16S rRNA gene copies), pathogen load in water, food, and soil |
| **Epigenetics** | Methylation-specific qPCR, ChIP-qPCR for protein-DNA association, and MeDIP-qPCR |
| **Gene editing and cell engineering** | Measuring knockdown (siRNA, shRNA), editing outcomes, and vector copy number |
| **miRNA analysis** | Stem-loop RT or poly-A tailing approaches followed by qPCR |

---

### Workflow Overview

```mermaid
flowchart TD
    A["Define question: absolute or relative quantification"] --> B["Collect samples and extract nucleic acid"]
    B --> C["Assess quantity, purity, and integrity"]
    C --> D{"RNA target?"}
    D -->|Yes| E["Reverse transcription: one-step or two-step"]
    D -->|No| F["Use DNA template directly"]
    E --> G["Design and validate assays: efficiency, specificity"]
    F --> G
    G --> H["Assemble reactions with replicates and controls"]
    H --> I["Run real-time cycling with fluorescence read"]
    I --> J["Set baseline and threshold; determine Cq"]
    J --> K["Check melt curve and controls"]
    K --> L{"Quality criteria met?"}
    L -->|No| M["Troubleshoot: primers, template, inhibitors, pipetting"]
    M --> G
    L -->|Yes| N["Normalize: standard curve or reference genes"]
    N --> O["Calculate copies or fold change with statistics"]
```

---

### Data Analysis and Statistics

- **Technical replicates** measure pipetting and instrument variation. **Biological replicates** (independent samples) support statistical inference about the experimental question. Statistics should be performed on biological replicates.
- Cq values are on a logarithmic scale. Fold changes are typically analyzed on the **log₂ scale**, where variation is closer to symmetric, and tests are applied to $\Delta C_q$ values (or log-transformed relative quantities), not to back-transformed fold changes.
- Report variability (standard deviation or confidence intervals) and the number of biological replicates.
- Cq values above about 35 are often near the limit of reliable quantification for standard assays. [Inference] The exact cutoff depends on the validated LOQ of the specific assay.
- Undetermined wells should be handled by a predefined rule (for example, assigning a Cq at the maximum cycle number, or treating them as below detection) and stated in the methods.

---

### Troubleshooting

| Symptom | Likely causes | Remedies |
| --- | --- | --- |
| Late or no amplification | Degraded RNA or DNA; inhibitors; poor primers; wrong annealing temperature; omitted reagent | Check template integrity; dilute template to reduce inhibitors; redesign or re-validate primers; include a positive control |
| Amplification in NTC | Contamination; primer-dimers (dye assays) | Replace reagents; clean workspace; use filter tips and separate pre- and post-PCR areas; use UNG; check the melt curve |
| Multiple melt peaks | Nonspecific amplification; primer-dimers; multiple isoforms | Raise annealing temperature; redesign primers; reduce primer concentration |
| Efficiency above 110% | Inhibitors at high concentration; pipetting error; primer-dimer signal | Use more dilute samples; improve pipetting technique; run melt curve; purify template |
| Efficiency below 90% | Poor primer design; suboptimal conditions; secondary structure | Redesign primers; optimize annealing temperature and primer concentration |
| High variation between replicates | Pipetting error; poor mixing; low template (stochastic effects at low copy number) | Use master mixes; calibrate pipettes; increase template; use more replicates |
| Signal in no-RT control | Genomic DNA contamination | DNase treatment; intron-spanning primers; purify RNA again |
| Curves with irregular shape or jagged baseline | Bubbles, evaporation, poor sealing, instrument issues | Centrifuge plates; use proper optical seals; check the instrument |
| Reference gene Cq varies across samples | Unstable reference gene; unequal input or RT efficiency | Validate multiple references; normalize input; standardize RT |

---

### Limitations and Pitfalls

- Reported fold changes depend on **assay efficiency**, reference gene stability, and the quality of the RNA, so poor controls can produce numerically precise but biologically wrong results.
- qPCR measures the amount of a nucleic acid sequence, which does not by itself show protein levels, viable organisms, or clinical activity.
- Inhibitors from samples (heme, heparin, humic substances, high salt) can shift Cq without any change in template amount.
- Amplicon-specific and sample-specific effects (GC content, secondary structure) can cause different assays to behave differently, so comparing Cq values between different assays is not a measure of relative abundance.
- Behavior of specific polymerases, master mixes, and instruments varies, so vendor documentation and local validation take priority over generic parameters.

---

### Conclusion

Quantitative PCR measures nucleic acids by monitoring fluorescence during amplification and relating the cycle of detection (Cq) to the amount of starting template. Dye-based and probe-based chemistries offer trade-offs between cost, specificity, and multiplexing, while standard-curve and reference-gene approaches allow absolute and relative quantification. Trustworthy data depend on careful assay design, measured efficiency, validated reference genes, appropriate controls (NTC, no-RT, calibrators), replicates at the biological level, and transparent reporting following MIQE. Specific efficiencies, thresholds, cycling conditions, and detection limits vary with the assay, reagents, and instrument, so empirical validation should guide final protocol decisions.

---

**Related Topics**

- Reverse transcription and cDNA synthesis strategies
- Reference gene selection and normalization algorithms (geNorm, NormFinder)
- MIQE and dMIQE reporting guidelines
- Digital PCR and Poisson statistics
- High-resolution melt analysis and SNP genotyping
- Multiplex assay design and probe chemistry
- Viral load quantification and diagnostic assay validation
- miRNA quantification methods
- ChIP-qPCR and epigenetic analysis
- Isothermal amplification methods (LAMP, RPA)
- Statistical analysis of qPCR data