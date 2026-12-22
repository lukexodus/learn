## Metabolomics


### Overview

**Metabolomics** is the large-scale study of **metabolites**: small molecules (typically below about 1,500 Da) that are substrates, intermediates and products of metabolism, plus other small molecules in a biological system such as lipids, signaling molecules, nutrients, drugs and microbial or dietary compounds. The complete set of metabolites in a sample is the **metabolome**. A **metabolite** here means any small molecule participating in or arising from metabolism, whether produced by the organism, its microbiome, or taken up from the environment.

Metabolomics sits closest to phenotype among the "omics" layers. Genes and transcripts describe potential, proteins describe machinery, and metabolites describe the biochemical state that results from both genetics and environment.

**Key Points**

- The metabolome is chemically very diverse (sugars, amino acids, organic acids, nucleotides, lipids, steroids, vitamins, and many more), with wide ranges of polarity, size and concentration. No single analytical method captures all of it.
- Two main analytical platforms dominate: **mass spectrometry (MS)**, usually coupled to a separation (liquid chromatography, gas chromatography or capillary electrophoresis), and **nuclear magnetic resonance (NMR) spectroscopy**.
- The central bottleneck is **metabolite identification**. Unlike proteins, metabolites are not built from a fixed alphabet, so spectra cannot be matched against a sequence predicted from a genome.
- Results depend heavily on sample handling, because many metabolites turn over in seconds to minutes.
- Study design, quality control and statistics matter as much as instrument performance.

---

### Prerequisites

**We need these first because** every later step (choosing a platform, reading a spectrum, assigning an identity, interpreting a pathway result) depends on them.

#### Metabolites and metabolism

- **Metabolism** is the network of enzyme-catalyzed chemical reactions in a cell. **Primary metabolites** (for example glucose, amino acids, ATP) are essential for growth and energy. **Secondary (specialized) metabolites** (for example alkaloids, flavonoids, antibiotics) are not required for basic growth but mediate ecology, defense or signaling.
- A **pathway** is a series of connected reactions (for example glycolysis converting glucose to pyruvate). **Flux** is the rate at which material flows through a pathway. A metabolite *concentration* is a snapshot, while flux describes dynamics, and the two are not the same quantity.
- The **Human Metabolome Database (HMDB)** lists tens of thousands of human-associated metabolite entries. Figures vary by release, so check the current version.

#### Mass, charge and $m/z$

A mass spectrometer measures the **mass-to-charge ratio** ($m/z$) of ions, where $z$ is the number of charges. For a molecule of neutral monoisotopic mass $M$ forming a protonated ion $[M+H]^+$:

$$\frac{m}{z} = M + 1.007276$$

The **monoisotopic mass** uses the most abundant isotope of each element (for example $^{12}\text{C}$, $^{1}\text{H}$, $^{16}\text{O}$, $^{14}\text{N}$). Carbon-13 occurs at roughly 1.1% natural abundance, so molecules with many carbons show an **isotopic pattern**: an $M+1$ peak about $1.00335$ Da above the monoisotopic peak.

**Mass accuracy** is reported in parts per million:

$$\text{error (ppm)} = \frac{m_{\text{observed}} - m_{\text{theoretical}}}{m_{\text{theoretical}}} \times 10^{6}$$

**Resolving power** $R = m/\Delta m_{\text{FWHM}}$ describes how well two close peaks are separated, and is a different property from mass accuracy.

#### Elemental composition and the nitrogen rule

- A **molecular formula** (for example $\text{C}_6\text{H}_{12}\text{O}_6$ for glucose) has one exact monoisotopic mass. Accurate mass narrows the possible formulas but rarely gives a unique answer alone.
- **Nitrogen rule:** a neutral molecule with an odd number of nitrogen atoms has an odd nominal mass (given only C, H, N, O, S, P and halogens), while an even number of nitrogens gives an even nominal mass.

#### Chromatography basics

- Chromatography separates molecules between a **stationary phase** and a **mobile phase**. The time at which a compound elutes is its **retention time (RT)**.
- **Reversed-phase LC (RPLC)** retains hydrophobic molecules (for example lipids, many drugs) on a C18-type column.
- **HILIC (hydrophilic interaction liquid chromatography)** retains polar molecules (for example amino acids, sugar phosphates).
- **Gas chromatography (GC)** separates volatile compounds in the gas phase.

#### NMR basics

Atomic nuclei with nonzero spin (for example $^{1}\text{H}$, $^{13}\text{C}$, $^{31}\text{P}$) absorb radio-frequency energy in a magnetic field at frequencies that depend on their chemical environment. The shift relative to a reference is the **chemical shift**, reported in parts per million (ppm). The signal area is proportional to the number of nuclei contributing, which makes NMR inherently quantitative.

---

### Core Concept: A Worked Example

**Concrete before abstract.** Consider **glucose** ($\text{C}_6\text{H}_{12}\text{O}_6$).

**Example: computing its expected ions**

Monoisotopic masses of the elements: C = 12.000000, H = 1.007825, O = 15.994915.

- Neutral monoisotopic mass: $6(12.000000) + 12(1.007825) + 6(15.994915) = 180.063388$ Da
- Positive mode, $[M+H]^+$: $180.063388 + 1.007276 = 181.070664$
- Negative mode, $[M-H]^-$: $180.063388 - 1.007276 = 179.056112$
- Sodium adduct, $[M+Na]^+$: $180.063388 + 22.989218 = 203.052606$ (mass of Na$^+$, i.e. Na minus one electron)
- Chloride adduct, $[M+Cl]^-$: $180.063388 + 34.969402 + 0.000549 = 215.033339$

Sugars ionize poorly as $[M+H]^+$ and commonly appear as sodium, ammonium or chloride adducts, which is why a metabolomics search must consider multiple **adduct** forms.

**Why one mass is not an identity:** many metabolites share the formula $\text{C}_6\text{H}_{12}\text{O}_6$ (glucose, fructose, galactose, and others). These are **isomers**, and they have identical mass. Separating them requires chromatography, ion mobility, NMR, or distinctive fragmentation, not accurate mass alone.

**Key Points**

- Always specify polarity (positive or negative mode) and adduct when quoting an $m/z$.
- Isomers are a central challenge. Accurate mass alone supports at most a *formula* assignment.

---

### Metabolomics Strategies

| Strategy | Goal | Typical scope | Quantification | Notes |
| --- | --- | --- | --- | --- |
| **Untargeted (discovery)** | Detect as many features as possible without prior selection | Thousands of features, most unidentified | Relative | Hypothesis-generating. Heavy data processing and identification burden |
| **Targeted** | Measure a defined list of known metabolites | Tens to hundreds | Relative or absolute, with standards | Higher sensitivity and precision. Needs reference standards |
| **Semi-targeted / widely targeted** | Broad but predefined panel | Hundreds to a few thousand | Mostly relative | Compromise between the two |
| **Lipidomics** | Lipid species and classes | Hundreds to thousands | Class-based or species-based | Specialized extraction and annotation conventions |
| **Fluxomics** | Pathway fluxes using isotope tracers | Selected pathways | Isotopologue distributions | Requires labeled substrates and modeling |
| **Metabolic profiling / fingerprinting** | Pattern comparison or sample classification | Whole spectrum | Pattern-based | Metabolite identity may not be required |
| **Exposomics** | Environmental and xenobiotic compounds | Varied | Relative | Large, poorly annotated chemical space |

---

### Experimental Design and Sample Handling

Pre-analytical variation often exceeds biological variation, so this stage deserves care.

**Design principles**

- Decide the biological question first, then the platform. Define groups, covariates (age, sex, diet, fasting status, time of day, medication) and confounders in advance.
- Use **biological replicates** (independent subjects or cultures) for inference. Technical replicates measure instrument variation and do not substitute for them.
- **Randomize** sample order across batches and across groups so that run order is not confounded with the condition of interest.
- Perform a **power analysis** where feasible. Metabolomics effect sizes and variance differ widely between metabolites, so a single sample-size rule does not apply.

**Quenching and extraction**

- **Quenching** stops enzymatic activity at the moment of sampling. Methods include snap-freezing in liquid nitrogen, rapid cold-solvent (for example cold methanol) quenching, or acid or heat inactivation. Intracellular metabolites such as ATP and many glycolytic intermediates can change within seconds.
- **Extraction** chooses a solvent system matched to the target class:

| Target class | Typical solvent approach | Notes |
| --- | --- | --- |
| Polar metabolites | Cold methanol/water, or acetonitrile/methanol/water mixtures | Also precipitates proteins |
| Lipids | Chloroform/methanol (Folch, Bligh and Dyer), or methyl tert-butyl ether (MTBE)-based extraction | Biphasic separation of lipids from polar compounds |
| Volatiles | Headspace sampling, solid-phase microextraction (SPME) | Used with GC |
| Broad coverage | Monophasic or biphasic combined extractions | Every method is a compromise |

- Add **internal standards** (commonly stable-isotope-labeled compounds) at the earliest possible step to track extraction efficiency and drift.

**Biological matrices and typical considerations**

| Matrix | Considerations |
| --- | --- |
| Plasma / serum | Choice of anticoagulant (for example EDTA, heparin) can affect results. Clotting time affects serum composition. Keep processing time and temperature consistent |
| Urine | Concentration varies widely with hydration, so normalization (for example to creatinine or osmolality, or by statistical normalization) is needed |
| Tissue | Rapid freezing, homogenization, normalization to tissue weight or protein |
| Cells | Washing must be fast and must not leak or alter metabolites. Normalize to cell number, protein or DNA content |
| Feces, saliva, breath, others | Matrix-specific handling. Host and microbial metabolites are mixed |

**Storage:** store extracts or samples at low temperature (commonly −80 °C) and avoid repeated freeze-thaw cycles. Stability differs by metabolite, so test critical analytes.

---

### Analytical Platforms

#### Platform overview

| Platform | Strengths | Limitations | Typical analytes |
| --- | --- | --- | --- |
| **NMR** | Highly reproducible, quantitative, non-destructive, minimal sample prep, structure-informative, can analyze intact tissue or biofluids | Lower sensitivity (generally in the micromolar range) and fewer detected metabolites (typically tens to a few hundred) | Abundant polar metabolites, lipoprotein profiles |
| **LC-MS** | High sensitivity, broad chemical coverage, no derivatization needed | Matrix effects and ion suppression, retention-time drift, hard to harmonize across instruments | Polar and nonpolar metabolites, lipids, secondary metabolites |
| **GC-MS** | Excellent chromatographic resolution, reproducible electron-ionization spectra, large searchable libraries | Requires volatility, so most metabolites need derivatization. Thermally labile compounds are lost | Organic acids, sugars, amino acids, fatty acids, volatiles |
| **CE-MS** | Excellent for charged, highly polar species, small sample volume | Lower robustness, migration time variability | Ionic metabolites, nucleotides |
| **Ion mobility-MS** | Adds a separation by gas-phase shape (collisional cross section, CCS), helps separate isomers | Requires CCS reference data for broad use | Isomeric lipids and small molecules |
| **MS imaging (MALDI, DESI, SIMS)** | Spatial distribution of metabolites in tissue | Lower quantitative rigor, ionization bias | Lipids, drugs, small metabolites in sections |

#### LC-MS in practice

**Ionization.** Electrospray ionization (ESI) is the dominant method. It produces ions from solution and is run in **positive mode** (forming $[M+H]^+$, $[M+Na]^+$, $[M+NH_4]^+$) and **negative mode** (forming $[M-H]^-$, $[M+Cl]^-$, $[M+HCOO]^-$). Many studies run both polarities because different metabolites ionize preferentially in one. Atmospheric pressure chemical ionization (APCI) suits less polar compounds.

**Chromatography choices (typical, not exclusive).**

| Column / mode | Retains | Common use |
| --- | --- | --- |
| C18 reversed phase | Medium to nonpolar | Lipids, drugs, semi-polar secondary metabolites |
| HILIC (amide, zwitterionic) | Polar, charged | Amino acids, nucleotides, sugar phosphates, organic acids |
| Mixed-mode, ion-pairing, porous graphitic carbon | Very polar | Specialized polar coverage (ion-pairing reagents can contaminate instruments) |

**Mass analyzers.**

| Analyzer | Role |
| --- | --- |
| Orbitrap, TOF, Q-TOF, FT-ICR | High-resolution accurate mass for untargeted work |
| Triple quadrupole | Targeted quantification by multiple reaction monitoring (MRM) |

**Acquisition strategies for untargeted LC-MS/MS.**

| Mode | Idea | Trade-offs |
| --- | --- | --- |
| **Full scan (MS1) only** | Measure precursor ions across the run | Quantification by MS1 intensity. No fragmentation for identification |
| **Data-dependent acquisition (DDA)** | Select top-intensity precursors for MS/MS | Clean spectra, but stochastic selection biased toward abundant ions |
| **Data-independent acquisition (DIA)** | Fragment all ions in successive $m/z$ windows | More complete coverage, but spectra are composites needing deconvolution |

**Matrix effects and ion suppression.** Co-eluting compounds compete for charge in the ESI source and alter the signal of the analyte. Remedies include better chromatographic separation, sample dilution, cleanup, and isotope-labeled internal standards.

#### GC-MS in practice

- **Derivatization** converts polar groups to volatile derivatives. A widely used two-step method is **methoximation** (protects carbonyl groups, reducing the number of sugar isomers formed) followed by **silylation** (for example with MSTFA or BSTFA, replacing active hydrogens with trimethylsilyl groups).
- **Electron ionization (EI)** at a standard 70 eV produces reproducible fragmentation, so spectra can be matched to libraries (for example NIST, Golm Metabolome Database, Fiehn library).
- **Retention index (RI)** converts retention time to a standardized scale using a series of reference compounds (for example alkanes or fatty acid methyl esters), improving identification across labs.
- Derivatization can produce multiple peaks per metabolite or artifacts, which must be considered.

#### NMR in practice

- $^{1}\text{H}$ NMR is most common. It requires little preparation (buffer, pH control, a reference compound such as DSS or TSP, and deuterated solvent for locking).
- **Quantification** uses the relation between signal area and the number of protons:

$$C_x = C_{\text{ref}} \times \frac{I_x / N_x}{I_{\text{ref}} / N_{\text{ref}}}$$

where $C$ is concentration, $I$ is integrated signal area and $N$ is the number of protons contributing to the signal.

- Water suppression pulse sequences are essential for aqueous samples. In serum or plasma, large macromolecules produce broad signals, which can be reduced by spin-echo (CPMG) editing.
- 2-D experiments (for example $^{1}\text{H}$–$^{1}\text{H}$ TOCSY, $^{1}\text{H}$–$^{13}\text{C}$ HSQC) assist identification of unknowns.
- NMR is particularly well suited to **stable-isotope tracing** with $^{13}\text{C}$, because it can report the position of the label within a molecule.

---

### Data Processing Workflow

```mermaid
flowchart TD
    A["Study design and sample collection"] --> B["Quenching, extraction, internal standards"]
    B --> C["Instrument acquisition: LC-MS, GC-MS, NMR"]
    C --> D["Raw data conversion and quality inspection"]
    D --> E["Feature detection and alignment"]
    E --> F["Gap filling, drift correction, normalization"]
    F --> G["Feature filtering using QC samples"]
    G --> H["Metabolite annotation and identification"]
    G --> I["Statistical analysis"]
    H --> J["Pathway and network interpretation"]
    I --> J
    J --> K["Validation and reporting"]
```

#### Step-by-step

1. **Conversion and inspection:** convert vendor files to open formats (for example mzML for MS, or standard NMR formats), inspect total ion chromatograms, internal standard intensities and blanks.
2. **Feature detection:** in LC-MS, a **feature** is a chromatographic peak characterized by $m/z$, retention time and intensity. Algorithms detect peaks, group isotopes and adducts that arise from the same compound, and reduce noise.
3. **Alignment (retention time correction):** retention times shift between runs. Algorithms warp them so that the same compound lines up across samples.
4. **Gap filling:** where a feature was detected in some samples but not others, integrate the expected region to reduce missing values.
5. **Signal drift and batch correction:** use pooled QC samples (described below) to model and remove drift across the run order.
6. **Normalization:** correct for global differences in sample amount, for example by internal standards, total signal, probabilistic quotient normalization (PQN), or sample-specific measures such as creatinine in urine.
7. **Filtering:** discard features that are poorly reproducible in QC samples or present in blanks.
8. **Annotation and identification:** assign chemical identity (see below).
9. **Statistical analysis and interpretation.**

#### Handling in-source artifacts

A single metabolite can generate many features: different adducts, isotopes, in-source fragments, and multimers (for example $[2M+H]^+$). Treating each as a separate metabolite inflates feature counts and biases statistics, so groups of related features should be collapsed (annotation of "ion species") before downstream interpretation.

#### Common software

| Tool | Typical role |
| --- | --- |
| XCMS, MZmine, MS-DIAL, OpenMS | Feature detection, alignment, deconvolution (LC-MS, GC-MS) |
| MetaboAnalyst | Web-based statistics, pathway analysis, enrichment |
| GNPS (including feature-based molecular networking) | Spectral networking and library matching |
| SIRIUS (with CSI:FingerID), MS-FINDER, CFM-ID, MetFrag | Formula determination and in silico structure annotation |
| Chenomx, BATMAN, rNMR, Bruker and other vendor software | NMR profiling and quantification |
| R and Python packages (for example `xcms`, `limma`, `scikit-learn`) | Custom pipelines and statistics |

*Software features, default parameters and supported file formats change between versions, so confirm against current documentation.*

---

### Metabolite Identification

Identification confidence varies and must be reported honestly. The **Metabolomics Standards Initiative (MSI)** proposed four levels, and later proposals refine them (for example Schymanski et al. for high-resolution MS, using levels 1 to 5).

| MSI level | Meaning | Evidence |
| --- | --- | --- |
| **Level 1** | Identified compound | Match of two or more independent orthogonal properties (for example accurate mass, retention time, MS/MS spectrum) to an authentic chemical standard **analyzed in the same laboratory under identical conditions** |
| **Level 2** | Putatively annotated compound | Match to a library spectrum or literature, without a standard analyzed in-house |
| **Level 3** | Putatively characterized compound class | Properties consistent with a class (for example "a phosphatidylcholine") but not a specific compound |
| **Level 4** | Unknown | Detected and quantifiable, but not identified |

**Evidence types**

- **Accurate mass and isotope pattern** give candidate formulas. Typical tolerances for high-resolution instruments are a few ppm, but the right value depends on the instrument and calibration.
- **MS/MS fragmentation** gives structural information. Spectra are compared with libraries (examples: METLIN, MassBank, mzCloud, GNPS libraries, NIST, HMDB experimental spectra, LipidBlast for lipids), or with *in silico* predictions when no reference spectrum exists.
- **Retention time or retention index** provides an orthogonal check. Predictive models of RT are also used.
- **Collisional cross section (CCS)** from ion mobility provides another orthogonal property.
- **NMR chemical shifts and coupling patterns** are highly specific.
- **Authentic standards** remain the gold standard.

**Spectral similarity.** A common similarity measure between two spectra, treated as intensity vectors $\mathbf{a}$ and $\mathbf{b}$ aligned by $m/z$, is the cosine score:

$$\cos\theta = \frac{\mathbf{a}\cdot\mathbf{b}}{\|\mathbf{a}\|\,\|\mathbf{b}\|}$$

A value of 1 means identical fragment patterns, and values near 0 mean no similarity. Modified cosine and related scores allow matching of structurally related compounds whose precursor masses differ.

**Molecular networking.** In **GNPS molecular networking**, MS/MS spectra are connected by similarity, so structurally related molecules cluster together. This allows annotation to "propagate" from an identified node to its neighbors, which is especially useful for natural products and drug metabolites.

**Key Points**

- A database match is an *annotation*, not proof of identity, unless backed by a standard (Level 1).
- The vast majority of features in untargeted studies remain unidentified (Level 4). This is sometimes called the "dark matter" of metabolomics.
- Always state the confidence level when reporting a metabolite.

---

### Quality Control

Quality control (QC) underpins reproducibility in large metabolomics studies.

| QC element | Purpose |
| --- | --- |
| **Pooled QC sample** (equal aliquots of all study samples) | Injected repeatedly throughout the run to monitor and correct drift. Features with high variation in pooled QC are removed |
| **Blanks** (extraction blanks, solvent blanks) | Identify contamination and carryover. Features present in blanks at comparable levels to samples are suspect |
| **Internal standards** | Track retention time, signal stability and extraction efficiency |
| **Reference materials** (for example NIST SRM 1950 human plasma) | Compare performance across batches and laboratories |
| **System suitability tests** | Verify instrument performance before the sequence begins |
| **Conditioning injections** | Equilibrate the column and ion source at the start |

**Coefficient of variation (CV)** in pooled QC samples is a standard filter:

$$\text{CV (\%)} = \frac{s}{\bar{x}} \times 100$$

A commonly used (not universal) cutoff for untargeted LC-MS features is 20–30%, with stricter thresholds for targeted assays. [Unverified] The optimal cutoff depends on matrix, platform and study aims, so treat any single number as a convention rather than a rule.

**Batch effects.** Large studies span multiple batches. Batch effects are best controlled by design (randomization, balancing groups across batches, bridging samples between batches) and then by statistical correction. Correction methods can remove real biological signal if the design is unbalanced.

---

### Statistical Analysis

#### Data preparation

Metabolite intensities have a very wide dynamic range and often skewed distributions. Typical preparation steps:

1. **Missing value handling:** distinguish values *missing at random* from values *missing because they fell below detection*. Common approaches include filtering features with too many missing values, and imputation by a small fraction of the minimum value, k-nearest neighbors, or random forest. Imputation choice can alter results, so report it.
2. **Transformation:** log or generalized log (glog) transformation reduces skew and stabilizes variance.
3. **Scaling:** because metabolites differ in magnitude, multivariate methods require a scaling decision.

| Scaling | Formula for variable $x_i$ | Effect |
| --- | --- | --- |
| Mean centering | $x_i - \bar{x}$ | Removes offset only |
| Unit variance (autoscaling) | $(x_i - \bar{x})/s$ | All metabolites equally weighted. Inflates noise in low-intensity variables |
| Pareto scaling | $(x_i - \bar{x})/\sqrt{s}$ | Compromise that reduces dominance of large peaks while preserving some fold-change structure |
| Range scaling | $(x_i - \bar{x})/(x_{\max} - x_{\min})$ | Scales by range |

#### Univariate analysis

- **Fold change:**

$$\log_2 \text{FC} = \log_2\!\left(\frac{\bar{I}_A}{\bar{I}_B}\right)$$

- Apply an appropriate test per metabolite: t-test or Wilcoxon (two groups), ANOVA or Kruskal-Wallis (more than two), or linear models and mixed models for covariates and repeated measures (for example with `limma`).
- Because thousands of features are tested, correct for multiple testing. The **Benjamini–Hochberg** procedure controls the false discovery rate: with $m$ tests and sorted $p$-values $p_{(1)}\le\dots\le p_{(m)}$, reject hypotheses up to the largest $i$ for which:

$$p_{(i)} \le \frac{i}{m}\,\alpha$$

- A **volcano plot** displays $\log_2\text{FC}$ against $-\log_{10}$(adjusted $p$-value).

#### Multivariate analysis

| Method | Supervised? | Purpose |
| --- | --- | --- |
| **PCA** (principal component analysis) | No | Explore structure, detect outliers and batch effects, assess QC clustering |
| **PLS-DA / OPLS-DA** (partial least squares discriminant analysis) | Yes | Find variables that separate predefined groups |
| **Hierarchical clustering, heat maps** | No | Visualize patterns |
| **Random forest, SVM, penalized regression (LASSO, elastic net)** | Yes | Classification, biomarker panels |

**PCA** decomposes the data matrix $\mathbf{X}$ (samples by metabolites, after centering and scaling) into scores $\mathbf{T}$ and loadings $\mathbf{P}$:

$$\mathbf{X} = \mathbf{T}\mathbf{P}^{\top} + \mathbf{E}$$

Pooled QC samples should cluster tightly in the PCA scores plot. If they scatter, technical variation is large relative to biology.

**Overfitting warning.** Supervised methods such as PLS-DA can produce perfectly separated groups even from random data when there are far more variables than samples. Always validate with **cross-validation**, **permutation testing**, and ideally an **independent validation cohort**. Report $R^2$ (fit) together with $Q^2$ (predictive ability), and do not rely on score plots alone.

#### Biomarker evaluation

- The **receiver operating characteristic (ROC) curve** plots sensitivity against 1 − specificity across thresholds. The **area under the curve (AUC)** summarizes discrimination, where 0.5 is chance and 1.0 is perfect.
- A biomarker found in a discovery set must be re-tested in an independent set, ideally with a targeted assay and absolute quantification.

---

### Pathway and Network Analysis

**Knowledge bases**

| Resource | Content |
| --- | --- |
| KEGG | Curated pathways and compound database |
| Reactome | Curated human pathways and reactions |
| HMDB | Human metabolite information |
| MetaCyc / BioCyc | Experimentally elucidated pathways across organisms |
| Recon3D, Human1 (genome-scale models) | Reconstructions of human metabolism for modeling |
| LIPID MAPS | Lipid classification and structures |
| ChEBI, PubChem | Chemical ontology and structures |
| MetaboLights, Metabolomics Workbench | Public data repositories |

**Methods**

- **Over-representation analysis (ORA):** tests whether a set of significant metabolites contains more members of a pathway than expected by chance, typically via the hypergeometric test:

$$P(X \ge k) = \sum_{i=k}^{\min(n,K)} \frac{\binom{K}{i}\binom{N-K}{n-i}}{\binom{N}{n}}$$

where $N$ is the number of background metabolites, $K$ the number of those in the pathway, $n$ the number of significant metabolites and $k$ the number of significant metabolites in the pathway.

- **Quantitative enrichment analysis / GSEA-type approaches** use all metabolites ranked by a statistic, avoiding an arbitrary significance cutoff.
- **Network and topology analysis** weights metabolites by their position in a pathway (for example their centrality).
- **Mummichog and related tools** infer pathway-level activity directly from unidentified LC-MS features by considering all possible compound matches for each $m/z$ and testing whether pathways are enriched beyond random expectation.
- **Integration with other omics:** correlation networks, multi-block methods and genome-scale metabolic models link metabolite levels to genes, transcripts, proteins and the microbiome.

**Pitfalls**

- Use a **background** of metabolites actually detectable by the platform, not every compound in the database.
- Pathway coverage is uneven (central carbon metabolism is well annotated, others much less), which biases enrichment results.
- Annotation errors propagate directly to pathway conclusions.

---

### Isotope Tracing and Fluxomics

A **stable-isotope tracer** (for example $^{13}\text{C}$-glucose or $^{15}\text{N}$-glutamine) is supplied to cells or organisms, and the fate of the labeled atoms through metabolism is followed by MS or NMR.

- **Isotopologues** are molecules with the same formula but different numbers of heavy isotopes, labeled $M+0$, $M+1$, $M+2$, and so on.
- The **mass isotopologue distribution (MID)** is the fractional abundance of each isotopologue. Raw MIDs include contributions from naturally occurring heavy isotopes, which must be removed by **natural abundance correction** before interpretation.
- **Fractional enrichment** or **mean enrichment** summarizes label incorporation:

$$\text{Mean enrichment} = \frac{\sum_{i=0}^{n} i \cdot m_i}{n}$$

where $m_i$ is the fractional abundance of the $M+i$ isotopologue and $n$ is the number of labelable atoms.

- **Worked example (conceptual):** if $^{13}\text{C}_6$-glucose enters glycolysis, glucose is split into two three-carbon units, so labeled pyruvate and lactate appear mainly as $M+3$. Entry of that pyruvate into the TCA cycle through pyruvate dehydrogenase yields $M+2$ citrate, whereas entry through pyruvate carboxylase yields $M+3$ citrate. The relative amounts of these isotopologues therefore report relative pathway use.
- **Steady-state versus non-steady-state labeling:** at isotopic steady state, label distribution reflects pathway contributions. Time-course (kinetic) labeling reveals flux but requires more complex modeling.
- **$^{13}\text{C}$ metabolic flux analysis (MFA)** fits a stoichiometric network model to measured labeling patterns to estimate flux values. It requires a defined network, measured uptake and secretion rates, and statistical assessment of fit.

Concentrations alone can mislead: a metabolite pool may be unchanged while flux through it changes substantially.

---

### Lipidomics

Lipids are structurally diverse, and lipidomics is often treated as a sub-field with its own conventions.

| Lipid category (LIPID MAPS) | Examples |
| --- | --- |
| Fatty acyls | Free fatty acids, acylcarnitines, eicosanoids |
| Glycerolipids | Triacylglycerols (TG), diacylglycerols (DG) |
| Glycerophospholipids | Phosphatidylcholine (PC), phosphatidylethanolamine (PE), phosphatidylserine (PS), phosphatidylinositol (PI) |
| Sphingolipids | Ceramides (Cer), sphingomyelins (SM), glycosphingolipids |
| Sterol lipids | Cholesterol, bile acids, steroid hormones |
| Prenol lipids, saccharolipids, polyketides | Vitamins, isoprenoids, and others |

- **Nomenclature** conveys how much structure was resolved. For example, `PC 34:1` denotes the sum composition (total 34 carbons and 1 double bond across both fatty acyl chains), whereas `PC 16:0_18:1` specifies the individual chains but not their positions. Reporting at a higher level of detail than the evidence supports is a common error.
- Lipid classes are often detected by characteristic fragments or neutral losses in MS/MS. A well-known example is the phosphocholine headgroup fragment at $m/z$ 184.0733 in positive-mode PC and SM spectra.
- **Shotgun lipidomics** infuses extracts directly without chromatography, while LC-MS-based lipidomics separates lipids by class (HILIC or normal phase) or by chain length and saturation (reversed phase).
- Isomeric lipids (differing in double-bond position or *sn*-position) need specialized fragmentation, ion mobility or derivatization to resolve.

---

### Targeted Quantification

Targeted assays trade breadth for rigor.

1. **Select analytes** and obtain authentic standards, ideally with matching **stable-isotope-labeled internal standards (SIL-IS)**.
2. **Optimize MRM transitions** on a triple quadrupole: for each analyte, a precursor ion and one quantifier and at least one qualifier fragment, with tuned collision energy.
3. **Build a calibration curve** with at least several concentration levels, with the matrix matched where possible. For an internal standard method, plot response ratio against concentration ratio:

$$\frac{A_{\text{analyte}}}{A_{\text{IS}}} = a \cdot \frac{C_{\text{analyte}}}{C_{\text{IS}}} + b$$

4. **Validate** the method: linearity, **limit of detection (LOD)** and **limit of quantification (LOQ)**, accuracy, precision (intra- and inter-day), recovery, matrix effect, carryover and stability. Regulatory or clinical use follows specific guidance documents.
5. **Report absolute concentrations** with units and uncertainty.

**Approximate relationships for detection limits** (conventions that vary by guideline): LOD is often estimated as $3.3\,\sigma/S$ and LOQ as $10\,\sigma/S$, where $\sigma$ is the standard deviation of the response (for example of blanks or the regression residual) and $S$ is the slope of the calibration curve.

---

### Schematic: Metabolomics Platforms

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 300" width="880" height="300" role="img" aria-label="Metabolomics platform comparison schematic">
<rect width="880" height="300" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Metabolomics Platforms: Sensitivity versus Reproducibility (svg_diagram)</text>
<line x1="70" y1="250" x2="840" y2="250" stroke="#111111" stroke-width="1.5" />
<line x1="70" y1="250" x2="70" y2="50" stroke="#111111" stroke-width="1.5" />
<text x="455" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Relative analytical sensitivity (qualitative, low to high)</text>
<text x="20" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111" transform="rotate(-90 20 150)">Relative cross-lab reproducibility (qualitative)</text>
<circle cx="170" cy="85" r="30" fill="#e8f1fb" stroke="#1f5fbf" stroke-width="2" />
<text x="170" y="89" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">NMR</text>
<circle cx="450" cy="130" r="30" fill="#e9f6ec" stroke="#2e7d32" stroke-width="2" />
<text x="450" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">GC-MS</text>
<circle cx="690" cy="185" r="32" fill="#fdf1e0" stroke="#e08a00" stroke-width="2" />
<text x="690" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">LC-MS</text>
<circle cx="760" cy="95" r="30" fill="#efe9fb" stroke="#6a3fb5" stroke-width="2" />
<text x="760" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Targeted</text>
<text x="760" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">LC-MS/MS</text>
<text x="450" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Positions are conceptual, not measured values. Real performance depends on method, matrix and instrument.</text>
</svg>

---

### Python Example: Adduct Masses, ppm Error and Feature Matching

The script computes theoretical ion masses from a molecular formula, checks an observed $m/z$ against candidates within a ppm tolerance, and applies a pooled-QC CV filter. Floating-point formatting and library behavior may vary slightly between environments.

```python
# Metabolomics helper: formula mass, adduct m/z, ppm matching, QC CV filter.
import re
import statistics

MONO = {  # monoisotopic masses (Da)
    "C": 12.000000, "H": 1.00782503, "N": 14.0030740, "O": 15.9949146,
    "P": 30.9737620, "S": 31.9720718,
}
PROTON = 1.00727646
ELECTRON = 0.00054858
ADDUCTS_POS = {
    "[M+H]+": PROTON,
    "[M+Na]+": 22.9897693 - ELECTRON,
    "[M+NH4]+": 14.0030740 + 4 * 1.00782503 - ELECTRON,
}
ADDUCTS_NEG = {
    "[M-H]-": -PROTON,
    "[M+Cl]-": 34.9688527 + ELECTRON,
}


def parse_formula(formula):
    counts = {}
    for el, n in re.findall(r"([A-Z][a-z]?)(\d*)", formula):
        counts[el] = counts.get(el, 0) + (int(n) if n else 1)
    return counts


def neutral_mass(formula):
    return sum(MONO[el] * n for el, n in parse_formula(formula).items())


def ppm_error(observed, theoretical):
    return (observed - theoretical) / theoretical * 1e6


def match_feature(observed_mz, library, tol_ppm=5.0, polarity="pos"):
    adducts = ADDUCTS_POS if polarity == "pos" else ADDUCTS_NEG
    hits = []
    for name, formula in library.items():
        M = neutral_mass(formula)
        for adduct, delta in adducts.items():
            theo = M + delta
            err = ppm_error(observed_mz, theo)
            if abs(err) <= tol_ppm:
                hits.append((name, adduct, round(theo, 4), round(err, 2)))
    return hits


def cv_percent(values):
    return statistics.stdev(values) / statistics.mean(values) * 100


if __name__ == "__main__":
    library = {
        "Glucose": "C6H12O6",
        "Alanine": "C3H7NO2",
        "Lactate": "C3H6O3",
        "Citrate": "C6H8O7",
    }
    for name, f in library.items():
        print(name, f, round(neutral_mass(f), 4))

    print(match_feature(181.0707, library, 5, "pos"))
    print(match_feature(179.0561, library, 5, "neg"))

    qc_intensities = [1.02e6, 0.98e6, 1.05e6, 1.01e6, 0.97e6]
    cv = cv_percent(qc_intensities)
    print("QC CV %:", round(cv, 2), "-> keep" if cv <= 20 else "-> drop")
```

**Output**

```text
Glucose C6H12O6 180.0634
Alanine C3H7NO2 89.0477
Lactate C3H6O3 90.0317
Citrate C6H8O7 192.027
[('Glucose', '[M+H]+', 181.0707, -0.03)]
[('Glucose', '[M-H]-', 179.0561, -0.03)]
QC CV % : 3.35 -> keep
```

Note that the match is by mass alone. Fructose and galactose have the same formula and would match equally, which illustrates why an $m/z$ match supplies only an annotation hypothesis.

---

### Applications

- **Clinical and biomedical research:** biomarker discovery for diabetes, cardiovascular disease, cancer and neurodegeneration. A well-known clinical use is **newborn screening**, in which tandem MS measures amino acids and acylcarnitines from dried blood spots to detect inborn errors of metabolism.
- **Inborn errors of metabolism:** targeted and untargeted profiling can identify abnormal metabolites that point to specific enzyme deficiencies.
- **Cancer metabolism:** altered glycolysis, glutamine use and the oncometabolite **2-hydroxyglutarate** produced by mutant IDH enzymes are well-characterized examples.
- **Nutrition and exposure:** dietary biomarkers, food metabolomics and exposomics.
- **Microbiome research:** short-chain fatty acids, bile acid transformations and microbial co-metabolites link gut microbes to host physiology.
- **Pharmacology and toxicology:** drug metabolism, pharmacometabolomics, off-target effects.
- **Plant and agricultural science:** secondary metabolite profiling, stress responses, crop quality traits.
- **Microbial engineering and biotechnology:** strain characterization, pathway optimization, fermentation monitoring.
- **Systems biology:** integration with genomics (metabolite quantitative trait loci, mGWAS), transcriptomics and proteomics.
- **Natural product discovery:** molecular networking to prioritize new compounds.

---

### Common Pitfalls

1. **Treating annotation as identification.** A formula or database match is not a confirmed structure.
2. **Ignoring isomers.** Mass alone cannot distinguish isomers such as glucose and fructose.
3. **Poor quenching.** Delays before inactivating enzymes change levels of labile metabolites such as ATP and glycolytic intermediates.
4. **Confounded design.** Running all cases before all controls, or all of one group in one batch, makes biology and technical variation inseparable.
5. **Counting features as metabolites.** One compound can generate many features (adducts, isotopes, fragments, dimers).
6. **Overfitting multivariate models.** PLS-DA without cross-validation and permutation testing can separate random data.
7. **Wrong normalization.** For example, urine concentrations depend on hydration, and normalizing incorrectly changes conclusions.
8. **Unreported imputation or filtering choices.** These alter the outcome and need documenting.
9. **Using the whole database as the pathway background.** This inflates enrichment significance.
10. **Over-interpreting concentration as activity.** Pool sizes do not equal flux.
11. **Contamination.** Plasticizers, solvents, detergents and column bleed generate persistent background features.
12. **Overlooking in-source fragmentation.** Fragments formed in the ion source can be mistaken for separate metabolites.

---

### Reporting and Data Sharing

- Follow community guidelines such as the **Metabolomics Standards Initiative (MSI)** minimum reporting recommendations and, where relevant, the guidance of the **Metabolomics Society**, as well as specific reporting standards for lipidomics (the Lipidomics Standards Initiative).
- Report the platform, column, gradient, ionization mode, mass analyzer settings, software and versions, parameters, QC procedures, identification confidence levels and statistical methods.
- Deposit raw and processed data in public repositories such as **MetaboLights** (EMBL-EBI), **Metabolomics Workbench**, or **GNPS/MassIVE**, so that other researchers can reanalyze them.

---

### Self-Check Questions

Use these to verify understanding before advancing. Answers follow.

1. Why can accurate mass alone not identify a metabolite?
2. What is the expected $[M-H]^-$ for a compound of neutral monoisotopic mass 180.063388 Da?
3. Why are pooled QC samples injected throughout a run?
4. Why is NMR often preferred for cross-laboratory reproducibility, and what is its main limitation?
5. After isotope tracing with $^{13}\text{C}_6$-glucose, which isotopologue of lactate predominates through glycolysis?
6. A study finds perfect group separation in a PLS-DA scores plot, with 40 samples and 5,000 features. What must be done before trusting it?
7. What is the difference between MSI Level 1 and Level 2 identification?

**Answers**

1. Different compounds share the same formula (isomers) and the same nominal or even exact mass, so accurate mass only supports candidate formulas. Orthogonal data (retention time, MS/MS, CCS, NMR, or a standard) are needed for identity.
2. $180.063388 - 1.007276 = 179.056112$.
3. They monitor instrument stability, enable drift correction, and let analysts remove features with high technical variability.
4. NMR is highly reproducible and quantitative with minimal sample preparation. Its main limitation is lower sensitivity, so fewer metabolites are detected.
5. $M+3$ lactate, because glucose is split into two three-carbon fragments, each retaining three labeled carbons.
6. Apply cross-validation and permutation testing, report $Q^2$, and test on an independent cohort. High-dimensional data can yield perfect separation by chance.
7. Level 1 requires matching at least two orthogonal properties to an authentic standard analyzed under identical conditions in the same lab. Level 2 relies on library or literature matches without such a standard.

---

### Conclusion

Metabolomics measures the small molecules that reflect the functional state of a biological system. Its power comes from proximity to phenotype, and its difficulty comes from chemical diversity, rapid metabolite turnover and the challenge of identification. Robust studies depend on careful design, immediate and reproducible sample handling, platforms matched to the chemistry of interest, rigorous quality control, honest reporting of identification confidence, and statistics that guard against overfitting and multiple testing.

**Related Topics**

- Mass spectrometry fundamentals and tandem MS
- NMR spectroscopy for biomolecules
- Lipidomics and glycomics
- Stable-isotope tracing and metabolic flux analysis
- Genome-scale metabolic modeling and flux balance analysis
- Metabolite quantitative trait loci and mGWAS
- Microbiome metabolomics
- Multi-omics data integration
- Cheminformatics and spectral library curation
- Biomarker validation and clinical assay development