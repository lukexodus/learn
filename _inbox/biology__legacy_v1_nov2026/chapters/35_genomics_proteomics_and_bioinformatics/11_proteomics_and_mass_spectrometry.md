## Proteomics and Mass Spectrometry


### Overview

**Proteomics** is the large-scale study of proteins in a biological system: which proteins are present, how much of each, which chemical modifications they carry, where they sit in the cell, what they bind, and how they change over time or under perturbation. The word *proteome* (the complete set of proteins expressed by a cell, tissue or organism at a given time) is commonly credited to Marc Wilkins in the mid-1990s.

**Mass spectrometry (MS)** is an analytical technique that converts molecules into gas-phase ions and measures their mass-to-charge ratio ($m/z$). It is the dominant platform for proteomics because it identifies and quantifies thousands of proteins per experiment without needing an antibody for each target.

**Key Points**

- The genome is nearly static, while the proteome is dynamic. Splicing, proteolytic processing and post-translational modifications (PTMs) mean one gene can yield many distinct protein forms (*proteoforms*).
- MS does not "read" proteins directly. It measures the masses of ions, and software infers sequences by matching measured masses and fragment patterns against predicted ones.
- Most large-scale proteomics is **bottom-up**: digest proteins into peptides, separate them by liquid chromatography (LC), ionize and fragment them, then infer proteins from the peptides.
- Identification (what is there?) and quantification (how much?) are separate analytical problems with separate error-control methods.
- Statistical control of false discoveries, especially the target-decoy approach, is central to credible results.

---

### Prerequisites

Each concept below is needed before the instrument and data-analysis material makes sense. **We need these first because** every later calculation (peptide masses, fragment ions, mass errors) is built from them.

#### Proteins, peptides and residues

- A protein is a linear polymer of amino acids joined by peptide bonds. Each bond forms by releasing one water molecule ($\text{H}_2\text{O}$, 18.010565 Da monoisotopic).
- Once an amino acid is incorporated into a chain, the unit is called a **residue** (amino acid minus $\text{H}_2\text{O}$).
- A peptide has an **N-terminus** (free amino group) and a **C-terminus** (free carboxyl group). Sequences are written N to C.
- The neutral mass of a peptide is the sum of its residue masses plus one water:

$$M = \sum_i m_{\text{residue},i} + m_{\text{H}_2\text{O}}$$

- **PTMs** are covalent modifications after translation (phosphorylation, acetylation, glycosylation, ubiquitination). Each adds a characteristic mass shift.

#### Mass, charge and $m/z$

- The **dalton (Da)** is the unit of atomic mass, about $1/12$ the mass of a $^{12}\text{C}$ atom. The **thomson (Th)** is the unit of $m/z$, but most papers just write "$m/z$".
- A mass spectrometer cannot measure mass directly. It measures $m/z$, where $z$ is the number of charges on the ion. For protonated ions:

$$\frac{m}{z} = \frac{M + z \times 1.007276}{z}$$

where 1.007276 Da is the proton mass.

- **Isotopes**: carbon exists as $^{12}\text{C}$ (about 98.9%) and $^{13}\text{C}$ (about 1.1%). A peptide with many carbons therefore appears as a cluster of peaks (an *isotopic envelope*) spaced about $1.00335/z$ apart. The spacing reveals the charge state $z$.
- **Monoisotopic mass** uses only the most abundant isotope of each element (the lightest peak of the envelope for small peptides). **Average mass** weights all isotopes and is used for large proteins where the monoisotopic peak is vanishingly small.

#### Mass accuracy and resolution

$$\text{error (ppm)} = \frac{m_{\text{observed}} - m_{\text{theoretical}}}{m_{\text{theoretical}}} \times 10^{6}$$



$$R = \frac{m}{\Delta m_{\text{FWHM}}}$$

$R$ is **resolving power**, where $\Delta m_{\text{FWHM}}$ is the peak width at half maximum height. For example, $R = 60{,}000$ at $m/z$ 500 gives $\Delta m \approx 0.0083$ Th.

**Mass accuracy** (closeness to the true value) and **resolving power** (ability to separate close peaks) are different properties.

#### Chromatography

In reversed-phase LC, peptides stick to a hydrophobic stationary phase (typically C18) and elute as the organic solvent fraction increases. Each peptide has a characteristic **retention time (RT)**. LC reduces how many peptides enter the mass spectrometer at once, which limits competition for charge (*ion suppression*).

#### Monoisotopic residue masses

| Residue | 1-letter | Mass (Da) | Residue | 1-letter | Mass (Da) |
| --- | --- | --- | --- | --- | --- |
| Glycine | G | 57.02146 | Asparagine | N | 114.04293 |
| Alanine | A | 71.03711 | Aspartate | D | 115.02694 |
| Serine | S | 87.03203 | Glutamine | Q | 128.05858 |
| Proline | P | 97.05276 | Lysine | K | 128.09496 |
| Valine | V | 99.06841 | Glutamate | E | 129.04259 |
| Threonine | T | 101.04768 | Methionine | M | 131.04049 |
| Cysteine | C | 103.00919 | Histidine | H | 137.05891 |
| Leucine | L | 113.08406 | Phenylalanine | F | 147.06841 |
| Isoleucine | I | 113.08406 | Arginine | R | 156.10111 |
|  |  |  | Tyrosine | Y | 163.06333 |
|  |  |  | Tryptophan | W | 186.07931 |

Leucine and isoleucine are **isobaric** (identical mass), so MS cannot distinguish them by mass alone. Glutamine (128.05858) and lysine (128.09496) differ by only 0.036 Da, resolvable only with high mass accuracy.

---

### The Core Idea: Weighing Peptides

**Concrete before abstract.** Consider the hypothetical tryptic peptide `PEPTIDEK`.

**Example: computing its mass**

| Residue | P | E | P | T | I | D | E | K |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Mass | 97.05276 | 129.04259 | 97.05276 | 101.04768 | 113.08406 | 115.02694 | 129.04259 | 128.09496 |

- Sum of residues: 909.44434 Da
- Add water: $909.44434 + 18.010565 = 927.45491$ Da (neutral monoisotopic mass)
- Singly protonated, $[M+H]^+$: $927.45491 + 1.007276 = 928.46218$
- Doubly protonated, $[M+2H]^{2+}$: $(927.45491 + 2 \times 1.007276)/2 = 464.7347$

In an electrospray experiment, tryptic peptides usually appear as $2+$ or $3+$ ions, so the instrument records a peak near $m/z$ 464.7347. Its isotope peaks are spaced by about $1.00335/2 = 0.5017$, so the next peak sits near 465.2364. That spacing tells software the ion is doubly charged.

**Why mass alone is not enough:** many different sequences share the same mass (any reordering of the same residues, `PEPTIDEK` versus `EPPTIDEK`, is identical). So MS uses two stages:

1. **MS1 (survey scan):** measure the $m/z$ of intact peptide ions (*precursor ions*).
2. **MS2 / MS/MS (tandem MS):** isolate one precursor, break it into fragments, and measure the fragment $m/z$ values. The fragment pattern encodes the sequence.

**Why bottom-up (peptides) rather than whole proteins:** peptides separate well on reversed-phase LC, ionize efficiently and fragment predictably. Intact proteins are heterogeneous, can be insoluble, and are hard to fragment across the full sequence. The price is *protein inference*: reassembling proteins from peptides, which can be ambiguous.

---

### Proteomics Strategies

| Strategy | Analyte | Strength | Limitation |
| --- | --- | --- | --- |
| **Bottom-up (shotgun)** | Peptides from enzymatic digestion | High throughput, deep coverage, mature software | Protein inference ambiguity, loss of proteoform context |
| **Middle-down** | Large peptides (about 3–15 kDa), from limited proteolysis | Retains combinations of nearby PTMs (for example histone tails) | Specialized, lower throughput |
| **Top-down** | Intact proteins | Direct proteoform characterization | Size limits for routine work, lower sensitivity, complex data |
| **Targeted** | Predefined peptides or proteins | High sensitivity, precision, reproducibility | Only measures what you choose in advance |
| **Native MS** | Intact non-covalent complexes | Stoichiometry and assembly | Requires non-denaturing, MS-compatible buffers |

*Discovery* experiments ask "what is there?", while *targeted* experiments ask "how much of these specific proteins?". The two are often chained: discover candidates, then verify them by targeted assay.

---

### Sample Preparation

Sample preparation is often the largest source of variability in proteomics. Typical steps (specific concentrations, times and temperatures are protocol-dependent):

1. **Lysis and extraction:** disrupt cells or tissue (detergents such as SDS, chaotropes such as urea, mechanical or sonication methods). Inhibit proteases and, for PTM work, phosphatases and deacetylases.
2. **Cleanup and buffer exchange:** detergents and salts suppress ionization. Common approaches are protein precipitation, filter-aided digestion (FASP), suspension trapping (S-Trap) and SP3 (paramagnetic bead cleanup).
3. **Reduction:** break disulfide bonds using dithiothreitol (DTT) or tris(2-carboxyethyl)phosphine (TCEP).
4. **Alkylation:** cap free cysteines (commonly with iodoacetamide, giving carbamidomethylcysteine, $+57.02146$ Da) so disulfides cannot re-form.
5. **Digestion:** most often with **trypsin**, usually overnight near 37 °C at an enzyme-to-protein ratio on the order of 1:20 to 1:100 by mass.
6. **Acidification and desalting:** C18 solid-phase extraction or StageTips.
7. **Optional fractionation or enrichment:** high-pH reversed-phase fractionation, strong cation exchange (SCX), or PTM enrichment, to reduce complexity or capture low-stoichiometry modifications.

#### Proteases

| Enzyme | Cleavage specificity | Notes |
| --- | --- | --- |
| Trypsin | C-terminal to K or R, generally not before P | Gold standard. Peptides carry a basic C-terminal residue, favoring positive-ion charging and y-ion series |
| Lys-C | C-terminal to K | Often combined with trypsin to reduce missed cleavages |
| Arg-C | C-terminal to R | Fewer, longer peptides |
| Glu-C | C-terminal to E (and sometimes D) | Complementary coverage |
| Asp-N | N-terminal to D (sometimes E) | Complementary coverage |
| Chymotrypsin | C-terminal to F, Y, W (and L, M to a lesser degree) | Useful for hydrophobic and transmembrane regions |
| Pepsin | Broad, acidic pH | Used in HDX-MS because it works at low pH |

A **missed cleavage** is a K or R site that was not cut. Search settings usually allow up to about two.

#### Workflow diagram

```mermaid
flowchart TD
    A["Biological sample: cells, tissue, biofluid"] --> B["Lysis and protein extraction"]
    B --> C["Reduction and alkylation"]
    C --> D["Proteolytic digestion, e.g. trypsin"]
    D --> E["Desalting and optional fractionation or PTM enrichment"]
    E --> F["Nano-LC separation"]
    F --> G["Electrospray ionization"]
    G --> H["MS1 survey scan"]
    H --> I{"Acquisition mode"}
    I -->|DDA| J["Select top precursors for MS2"]
    I -->|DIA| K["Fragment all ions in sequential m/z windows"]
    I -->|Targeted| L["Monitor predefined transitions or fragments"]
    J --> M["Database search and FDR control"]
    K --> N["Library-based or library-free deconvolution"]
    L --> O["Peak integration with isotope standards"]
    M --> P["Protein inference and quantification"]
    N --> P
    O --> P
    P --> Q["Statistics, annotation, interpretation"]
```

**Key Points**

- Contaminants (keratins from skin and dust, trypsin autolysis peptides, polymers such as polyethylene glycol) are routine and should be monitored and filtered.
- Sample handling must be standardized across a cohort. Batch differences in preparation can look like biology.

---

### Liquid Chromatography

- **Format:** nano-flow reversed-phase LC (columns around 75 µm inner diameter, flow rates of a few hundred nL/min) with a water/acetonitrile gradient and formic acid (about 0.1%) as the ion-pairing modifier. Trifluoroacetic acid improves peak shape but suppresses ionization, so it is usually avoided in the analytical run.
- **Gradient length:** from several minutes (high-throughput, shallower coverage) to several hours (deep coverage). Peak widths are typically seconds to tens of seconds.
- **Multidimensional separation:** orthogonal fractionation before the final LC-MS run (for example high-pH then low-pH reversed-phase) increases depth at the cost of time.
- **Retention time prediction and alignment:** indexed retention time (iRT) standards, or deep-learning RT predictors, allow RT to serve as an extra filter for peptide identification.
- **Sampling requirement:** for quantification from chromatographic peaks, instruments generally need enough scans across each peak (a common guideline is on the order of 8–10 data points).

---

### Ionization

To enter a mass spectrometer, peptides must become gas-phase ions without being destroyed. Two "soft" ionization techniques made this possible for biomolecules (John Fenn and Koichi Tanaka shared part of the 2002 Nobel Prize in Chemistry for these developments).

| Feature | Electrospray ionization (ESI) | MALDI |
| --- | --- | --- |
| Sample state | Liquid | Solid, co-crystallized with matrix |
| Ions formed | Multiply charged ($[M+nH]^{n+}$) | Mostly singly charged ($[M+H]^+$) |
| LC coupling | Direct, online | Typically offline (spotting) |
| Typical analyzer pairing | Orbitrap, Q-TOF, ion trap | TOF, TOF/TOF |
| Typical use | LC-MS/MS shotgun proteomics, top-down, native MS | Peptide mass fingerprinting, imaging MS, microbial identification |

In ESI, a high voltage disperses the LC eluent into charged droplets that shrink and release analyte ions. Nano-ESI (low flow) improves ionization efficiency and sensitivity.

#### Worked example: charge state from adjacent peaks

Large molecules produce a **charge envelope**: a series of peaks that differ by one charge. If $p_1$ and $p_2$ are adjacent peaks with $p_1 < p_2$ (so $p_1$ carries one more charge), the charge of the higher-$m/z$ peak is:

$$z = \frac{p_1 - 1.00728}{p_2 - p_1}$$

and the neutral mass is $M = z\,(p_2 - 1.00728)$.

**Example:** A hypothetical protein gives adjacent peaks at $m/z$ 1542.053 and 1696.157.

- $z = (1542.053 - 1.00728)/(1696.157 - 1542.053) = 1541.046/154.104 \approx 10$
- $M = 10 \times (1696.157 - 1.00728) \approx 16951.5$ Da

Software performs this *deconvolution* on intact-protein spectra.

---

### Mass Analyzers and the Instrument

#### Schematic

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 230" width="860" height="230" role="img" aria-label="LC-MS/MS instrument schematic">
<rect width="860" height="230" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">LC-MS/MS Instrument Schematic (svg_diagram)</text>
<rect x="20" y="60" width="120" height="80" rx="8" fill="#e8f1fb" stroke="#444444" />
<text x="80" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">LC column</text>
<text x="80" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">separates peptides</text>
<rect x="158" y="60" width="120" height="80" rx="8" fill="#fdf1e0" stroke="#444444" />
<text x="218" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">ESI source</text>
<text x="218" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">forms gas-phase ions</text>
<rect x="296" y="60" width="120" height="80" rx="8" fill="#e9f6ec" stroke="#444444" />
<text x="356" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Quadrupole</text>
<text x="356" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">isolates precursor</text>
<rect x="434" y="60" width="120" height="80" rx="8" fill="#fbe9e9" stroke="#444444" />
<text x="494" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Collision cell</text>
<text x="494" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">fragments (HCD/CID)</text>
<rect x="572" y="60" width="120" height="80" rx="8" fill="#efe9fb" stroke="#444444" />
<text x="632" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Analyzer</text>
<text x="632" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Orbitrap or TOF</text>
<rect x="710" y="60" width="130" height="80" rx="8" fill="#eeeeee" stroke="#444444" />
<text x="775" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Data system</text>
<text x="775" y="113" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">spectra and search</text>
<line x1="140" y1="100" x2="156" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="278" y1="100" x2="294" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="416" y1="100" x2="432" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="554" y1="100" x2="570" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="692" y1="100" x2="708" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="430" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MS1 scan: intact precursor ions pass through (no isolation or fragmentation) and are measured in the analyzer.</text>
<text x="430" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MS2 scan: quadrupole isolates one precursor window, collision cell fragments it, analyzer measures the fragments.</text>
</svg>

#### Mass analyzers

| Analyzer | Principle | Typical resolving power | Typical mass accuracy | Main roles |
| --- | --- | --- | --- | --- |
| Quadrupole | Oscillating RF/DC fields transmit a chosen $m/z$ range | About unit resolution | Not used for accurate mass | Precursor isolation, SRM/MRM filtering (triple quadrupole) |
| Linear ion trap | Ions trapped by RF fields, ejected by $m/z$ | About unit resolution | Low | Fast, sensitive MS$^n$ |
| Time-of-flight (TOF) | Flight time over a fixed path after acceleration | Tens of thousands, higher in some designs | Low ppm | Q-TOF, MALDI-TOF, ion-mobility-TOF hybrids |
| Orbitrap | Ions orbit a central electrode, image current is Fourier-transformed | Tens of thousands to several hundred thousand | About 1–3 ppm with calibration | Most high-resolution bottom-up and top-down proteomics |
| FT-ICR | Ion cyclotron motion in a strong magnetic field | Can exceed one million | Sub-ppm to low ppm | Top-down, very complex mixtures |

*Values are typical ranges. Actual performance varies with instrument model, scan settings, $m/z$ and software version.*

**Governing relationships**

- **TOF:** ions accelerated through potential $U$ acquire the same kinetic energy, so lighter ions reach the detector first:

$$t = L\sqrt{\frac{m}{2zeU}} \quad\Longrightarrow\quad \frac{m}{z} = \frac{2eU}{L^{2}}\,t^{2}$$

where $L$ is flight length and $e$ is the elementary charge.

- **Orbitrap:** ions oscillate along the central axis with angular frequency inversely related to the square root of $m/z$:

$$\omega = \sqrt{\frac{k}{m/z}}$$

where $k$ is a constant set by the field geometry. Fourier transform of the detected signal converts frequency into $m/z$. Resolving power in Orbitrap instruments is usually quoted at a reference $m/z$ and falls roughly as $1/\sqrt{m/z}$.

#### Hybrid instruments and ion mobility

- **Quadrupole-Orbitrap** and **quadrupole-TOF** hybrids combine precursor selection with accurate-mass detection.
- **Tribrid** designs add an ion trap for flexible fragmentation and MS$^n$ strategies.
- The Orbitrap Astral instrument (introduced 2023) pairs a quadrupole and an Orbitrap with a separate high-speed analyzer (the Astral analyzer) to increase scan speed and sensitivity.
- **Ion mobility spectrometry** separates ions by shape and charge (collisional cross section, CCS) in the gas phase. Implementations include trapped ion mobility (TIMS), high-field asymmetric waveform ion mobility (FAIMS), traveling-wave and drift-tube devices. TIMS-based instruments use *parallel accumulation-serial fragmentation* (PASEF) to improve sensitivity and speed.

---

### Tandem MS and Fragmentation

#### Peptide backbone fragmentation

Fragmentation breaks the peptide backbone at predictable bonds. Each cleavage site yields complementary pairs: an N-terminal fragment (*a*, *b*, *c*) and a C-terminal fragment (*x*, *y*, *z*). The subscript gives the number of residues contained.

- **b ions** (N-terminal, from amide bond cleavage): $m/z = \sum \text{residues}_{1..i} + 1.007276$ (for charge 1+)
- **y ions** (C-terminal): $m/z = \sum \text{residues}_{n-i+1..n} + 18.010565 + 1.007276$ (for charge 1+)
- Complementary pair check: $b_i + y_{n-i} = M + 2\times1.007276$ for 1+ ions (the precursor $[M+2H]^{2+}$ total).

**Example: fragments of `PEPTIDEK` (1+ ions)**

| Ion | $m/z$ | Ion | $m/z$ |
| --- | --- | --- | --- |
| b1 | 98.0600 | y1 | 147.1128 |
| b2 | 195.1128 | y2 | 262.1397 |
| b3 | 324.1554 | y3 | 375.2238 |
| b4 | 453.1980 | y4 | 476.2715 |
| b5 | 554.2457 | y5 | 605.3141 |
| b6 | 667.3297 | y6 | 702.3668 |
| b7 | 782.3567 | y7 | 831.4094 |

Check: $b_1 + y_7 = 98.0600 + 831.4094 = 929.4694 = 927.4549 + 2(1.007276)$. ✓

**Reading a sequence ladder:** the difference between consecutive same-type ions equals a residue mass. For example, $y_3 - y_2 = 375.2238 - 262.1397 = 113.0841$, which identifies Leu/Ile; $y_5 - y_4 = 129.0426$ identifies Glu.

#### Schematic spectrum

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 290" width="820" height="290" role="img" aria-label="Schematic MS/MS spectrum of PEPTIDEK">
<rect width="820" height="290" fill="#ffffff" />
<text x="410" y="20" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Schematic MS/MS Spectrum of PEPTIDEK (svg_diagram)</text>
<line x1="60" y1="230" x2="780" y2="230" stroke="#111111" stroke-width="1.5" />
<line x1="60" y1="230" x2="60" y2="30" stroke="#111111" stroke-width="1.5" />
<line x1="60" y1="230" x2="60" y2="236" stroke="#111111" />
<line x1="235" y1="230" x2="235" y2="236" stroke="#111111" />
<line x1="410" y1="230" x2="410" y2="236" stroke="#111111" />
<line x1="585" y1="230" x2="585" y2="236" stroke="#111111" />
<line x1="760" y1="230" x2="760" y2="236" stroke="#111111" />
<text x="60" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">100</text>
<text x="235" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">300</text>
<text x="410" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">500</text>
<text x="585" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">700</text>
<text x="760" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">900</text>
<text x="420" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">m/z</text>
<text x="16" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111" transform="rotate(-90 16 130)">Relative intensity (illustrative)</text>
<rect x="80" y="34" width="10" height="10" fill="#1f5fbf" />
<text x="96" y="43" font-family="Arial, sans-serif" font-size="11" fill="#111111">b ions</text>
<rect x="80" y="50" width="10" height="10" fill="#c0392b" />
<text x="96" y="59" font-family="Arial, sans-serif" font-size="11" fill="#111111">y ions</text>
<line x1="101" y1="230" x2="101" y2="150" stroke="#c0392b" stroke-width="2.5" />
<text x="101" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">y1</text>
<line x1="143" y1="230" x2="143" y2="175" stroke="#1f5fbf" stroke-width="2.5" />
<text x="143" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f5fbf">b2</text>
<line x1="202" y1="230" x2="202" y2="110" stroke="#c0392b" stroke-width="2.5" />
<text x="202" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">y2</text>
<line x1="256" y1="230" x2="256" y2="140" stroke="#1f5fbf" stroke-width="2.5" />
<text x="256" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f5fbf">b3</text>
<line x1="301" y1="230" x2="301" y2="80" stroke="#c0392b" stroke-width="2.5" />
<text x="301" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">y3</text>
<line x1="369" y1="230" x2="369" y2="130" stroke="#1f5fbf" stroke-width="2.5" />
<text x="369" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f5fbf">b4</text>
<line x1="389" y1="230" x2="389" y2="60" stroke="#c0392b" stroke-width="2.5" />
<text x="389" y="55" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">y4</text>
<line x1="458" y1="230" x2="458" y2="150" stroke="#1f5fbf" stroke-width="2.5" />
<text x="458" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f5fbf">b5</text>
<line x1="502" y1="230" x2="502" y2="90" stroke="#c0392b" stroke-width="2.5" />
<text x="502" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">y5</text>
<line x1="556" y1="230" x2="556" y2="120" stroke="#1f5fbf" stroke-width="2.5" />
<text x="556" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f5fbf">b6</text>
<line x1="587" y1="230" x2="587" y2="70" stroke="#c0392b" stroke-width="2.5" />
<text x="587" y="65" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">y6</text>
<line x1="700" y1="230" x2="700" y2="45" stroke="#c0392b" stroke-width="2.5" />
<text x="700" y="40" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">y7</text>
</svg>

*Peak positions are calculated from the fragment table above. Intensities are illustrative, not real data.*

#### Fragmentation methods

| Method | Mechanism | Main ion types | Typical use |
| --- | --- | --- | --- |
| **CID** (resonance-excitation collision-induced dissociation) | Slow collisional heating in an ion trap | b, y; neutral losses (H₂O, NH₃, phosphoric acid) | Routine ID; ion traps have a low-mass cutoff |
| **HCD** (higher-energy collisional dissociation) | Beam-type collisions in a dedicated cell | b, y, immonium ions, isobaric tag reporter ions | Standard on Orbitrap platforms; no low-mass cutoff, so TMT reporters are visible |
| **ETD / ECD** (electron transfer / capture dissociation) | Electron-driven radical chemistry | c, z• | Labile PTMs preserved; best for higher charge states and top-down |
| **EThcD** | ETD with supplemental HCD | b, y, c, z | Glycopeptides, phosphosite localization |
| **UVPD** (ultraviolet photodissociation) | Photon absorption | a, b, c, x, y, z | Top-down, specialized studies |

**Useful fragmentation behaviors**

- **Mobile proton model:** peptide fragmentation depends on where the ionizing protons sit. Peptides with enough mobile protons fragment readily along the backbone. Arginine, which strongly sequesters a proton, makes some peptides fragment less informatively.
- **Proline effect:** cleavage N-terminal to proline is enhanced, producing strong y-ions there.
- **Neutral loss:** phosphopeptides in CID often lose phosphoric acid (97.9769 Da), producing a dominant neutral-loss peak that can hide sequence-informative fragments. This is one reason ETD and HCD are used for phosphosite mapping.
- **Glycopeptide oxonium ions:** HexNAc (204.0867) and HexHexNAc (366.1395) are diagnostic HCD fragments that flag glycopeptide spectra.
- **Isobaric tag reporters:** TMT-type reagents release low-mass reporter ions in MS2/MS3 (described in the quantification section).

---

### Acquisition Modes

| Mode | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **DDA** (data-dependent acquisition) | MS1 scan, then MS2 on the top-$N$ most intense precursors (or on a cycle-time budget) | Simple spectra, mature search tools | Stochastic sampling; bias to abundant ions; missing values across runs |
| **DIA** (data-independent acquisition, for example SWATH-MS) | Cycle through $m/z$ windows, fragmenting everything in each window | Reproducible, few missing values, quantitative | Chimeric spectra require library-based or library-free deconvolution |
| **SRM/MRM** | Triple quadrupole monitors predefined precursor→fragment *transitions* | Excellent sensitivity, precision, dynamic range | Low multiplexing; assay development per target |
| **PRM** (parallel reaction monitoring) | Quadrupole selects precursor, high-resolution analyzer records all fragments | Specific, flexible, no transition pre-selection | Throughput limited by scheduling |

**DDA parameters:** *dynamic exclusion* (temporarily ignores a precursor after sampling, commonly tens of seconds), isolation window width, collision energy, automatic gain control (AGC) target and maximum injection time (trade sensitivity against scan speed).

**DIA parameters:** window width and number (narrower windows give less interference but longer cycle time), cycle time versus peak width.

---

### Data Analysis

#### Workflow

1. **Conversion and preprocessing:** vendor raw files (for example `.raw`, `.d`, `.wiff`) converted to open formats (`mzML`, `mzXML`) if needed; centroiding, feature detection, retention time alignment.
2. **Identification:** match spectra to peptide sequences.
3. **Error control:** estimate and limit the false discovery rate (FDR).
4. **Protein inference:** assemble peptide evidence into protein groups.
5. **Quantification:** estimate abundances.
6. **Statistics and interpretation.**

#### Database search (DDA)

1. Start with a protein sequence database (for example a UniProt reference proteome FASTA file, plus common contaminants).
2. Digest it *in silico* using the protease rules, with allowed missed cleavages.
3. Add **fixed** modifications (for example carbamidomethyl-C) and **variable** modifications (for example Met oxidation, protein N-terminal acetylation, phosphorylation if enriched).
4. For each experimental MS2 spectrum, compare against theoretical spectra for candidate peptides whose mass falls within the **precursor tolerance** (for example 10–20 ppm on high-resolution instruments).
5. Score matches (examples: XCorr, hyperscore, E-value) using a **fragment tolerance** appropriate to the analyzer (tight, such as 0.02 Da, for high-resolution fragments; wider, about 0.5 Da, for ion-trap fragments).
6. Report the best **peptide-spectrum match (PSM)** per spectrum.

#### False discovery rate with target-decoy search

Most scoring schemes produce a best match even for spectra that have no correct answer in the database. To measure how often that happens, search against a concatenated database of real (*target*) sequences and a *decoy* database of sequences that cannot occur in the sample (usually reversed or shuffled). Decoy hits estimate the number of false target hits at any score threshold:

$$\text{FDR} \approx \frac{N_{\text{decoy}}}{N_{\text{target}}}$$

**Worked example:** above a chosen score cutoff there are 10,000 target PSMs and 100 decoy PSMs.

$$\text{FDR} \approx \frac{100}{10{,}000} = 1\%$$

A **q-value** is the minimum FDR at which a given PSM would be accepted. Post-processing tools (for example Percolator) use machine learning to rescore PSMs and improve discrimination at a fixed FDR. FDR is usually controlled at the PSM, peptide and protein levels (commonly 1%); protein-level control matters because errors accumulate when many PSMs are rolled up into proteins.

#### Protein inference

- A peptide can map to several proteins (shared sequences, isoforms, paralogs). Reporting proteins therefore means forming **protein groups** of indistinguishable or subsumable proteins, often by **parsimony** (smallest set of proteins that explains all peptides).
- **Razor peptides** are shared peptides assigned to the protein group with the most other evidence.
- **Unique peptides** map to one protein group and carry the most reliable evidence.
- Single-peptide identifications ("one-hit wonders") are less reliable and are often filtered or flagged.

#### Beyond standard database search

| Approach | Idea | Use case |
| --- | --- | --- |
| **Spectral library search** | Match against previously observed experimental spectra | Fast, sensitive for repeated analyses; foundational to DIA |
| **Predicted spectral libraries** | Deep-learning models (for example Prosit, MS2PIP, AlphaPeptDeep, DeepLC for RT) predict fragment intensities and RT from sequence | Library-free DIA; broader than experimental libraries |
| **Open / mass-tolerant search** | Allow wide precursor mass windows to find unexpected modifications | PTM discovery, artifact detection |
| **De novo sequencing** | Derive sequence from the spectrum without a database (for example PEAKS, Novor, deep-learning tools such as Casanovo) | Unknown organisms, antibodies, immunopeptides |
| **Proteogenomics** | Search customized databases built from RNA-seq or genomic variants | Variant peptides, novel ORFs |
| **Immunopeptidomics** | No enzyme specificity; HLA-bound peptides, typically 8–11 residues | Antigen discovery |

#### Common software

| Tool | Notes |
| --- | --- |
| MaxQuant (Andromeda) | DDA search with LFQ, SILAC, TMT support |
| Proteome Discoverer | Commercial, modular; Sequest HT, Mascot, Percolator integration |
| FragPipe (MSFragger, IonQuant, Philosopher) | Fast, supports open search and DIA workflows |
| DIA-NN, Spectronaut | DIA analysis, library-based and library-free |
| Skyline | Targeted and DIA quantification, method design |
| Mascot, Comet, X!Tandem | Established search engines |
| Perseus, MSstats, limma | Downstream statistics and visualization |
| OpenMS | Open-source workflow framework |

*Software defaults, supported features and recommended parameters change between versions, so confirm against current documentation.*

---

### Quantitative Proteomics

**Relative quantification** compares the same protein across conditions. **Absolute quantification** estimates amount (moles, copies per cell, concentration). Because peptide signal depends on ionization efficiency as well as abundance, raw intensity alone cannot compare *different* peptides.

#### Methods

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| **Label-free (LFQ)** | Compare precursor (MS1) intensities across runs, or spectral counts | Any sample type, unlimited sample number | Run-to-run variability, missing values; needs tight QC |
| **SILAC** (stable isotope labeling by amino acids in cell culture) | Cells grown in heavy or light Lys/Arg; mixed early, so processing error is shared | High precision, early mixing | Only for metabolically labelable systems; limited plexing |
| **Isobaric tags (TMT, iTRAQ)** | Chemically label peptides with tags of identical total mass; reporter ions released in MS/MS differ per sample | Multiplexing (about 10–18 samples per run for TMT-type reagents), few missing values within a plex | Ratio compression from co-isolation interference; cost; batch design |
| **Dimethyl labeling** | Chemical labeling of amines by reductive dimethylation | Inexpensive, up to a few plex | Low plex |
| **DIA quantification** | Fragment-ion chromatograms in MS2 | Good reproducibility and completeness across large cohorts | Requires libraries or prediction; complex data |
| **Targeted with heavy standards (AQUA, QconCAT, SIS peptides)** | Spiked-in isotope-labeled peptide acts as internal standard | Absolute quantification, high precision | Per-target cost and development |

**SILAC mass shifts (monoisotopic):**

| Label | Shift (Da) |
| --- | --- |
| $^{13}\text{C}_6$-Lys | +6.02013 |
| $^{13}\text{C}_6{}^{15}\text{N}_2$-Lys | +8.01420 |
| $^{13}\text{C}_6$-Arg | +6.02013 |
| $^{13}\text{C}_6{}^{15}\text{N}_4$-Arg | +10.00827 |

Because trypsin cleaves after Lys/Arg, nearly every tryptic peptide carries exactly one labeled residue, so the heavy-light mass difference is predictable. Cells need several doublings in labeled medium for complete incorporation, and arginine-to-proline conversion is a known artifact to monitor.

**Isobaric tag detail:** TMT-type reagents have an amine-reactive group, a mass balancer, and a reporter group. In HCD fragmentation the reporter ions appear in the low-mass region (for example $m/z$ ≈ 126–135 for 10/11-plex reagents). Because co-eluting contaminating peptides are co-isolated and co-fragmented, reporter ratios are compressed toward 1:1 (**ratio compression**). Mitigations include narrow isolation windows, extra fractionation, synchronous precursor selection MS3 (SPS-MS3), ion mobility (for example FAIMS), and real-time search methods.

**Absolute abundance estimates from label-free data:**

$$\text{iBAQ} = \frac{\sum \text{peptide intensities of a protein}}{\text{number of theoretically observable peptides}}$$

The Top3 approach instead uses the mean intensity of the three most intense peptides per protein. Both give rough, approximate within-sample abundance rankings rather than precise absolute amounts.

#### Choosing a quantification strategy

```mermaid
flowchart TD
    S["Quantification goal"] --> T{"Targets known in advance?"}
    T -->|Yes| U["Targeted: SRM/MRM or PRM with isotope-labeled standards"]
    T -->|No| V{"Can samples be metabolically labeled?"}
    V -->|Yes, cell culture| W["SILAC"]
    V -->|No| X{"How many samples?"}
    X -->|Up to about 10-18 per batch| Y["TMT or iTRAQ multiplexing"]
    X -->|Large cohorts| Z["Label-free DDA or DIA"]
```

---

### Statistical Analysis of Proteomics Data

A typical pipeline for a differential-abundance experiment:

1. **Filter** contaminants, reverse (decoy) hits and low-confidence proteins.
2. **Log-transform** intensities (log$_2$) to stabilize variance.
3. **Normalize** (for example median centering, quantile or variance-stabilizing normalization) to correct loading differences. Correct for batch effects with a balanced experimental design and, if needed, model-based adjustment.
4. **Handle missing values:** distinguish *missing at random* from *missing not at random* (low-abundance proteins fall below detection in one group). Imputation choices can bias results and should be reported.
5. **Test** group differences with moderated statistics (for example limma) or mixed models (for example MSstats), as appropriate to the design.
6. **Correct for multiple testing**, usually with the Benjamini–Hochberg procedure. With $m$ tests and sorted $p$-values $p_{(1)} \le \dots \le p_{(m)}$, reject hypotheses up to the largest $i$ satisfying:

$$p_{(i)} \le \frac{i}{m}\,\alpha$$

7. **Report effect size and significance** together (for example a volcano plot of $\log_2 \text{FC}$ versus $-\log_{10}$ adjusted $p$), where:

$$\log_2 \text{FC} = \log_2\!\left(\frac{I_A}{I_B}\right)$$

8. **Interpret biologically:** Gene Ontology, KEGG and Reactome enrichment, protein-interaction network analysis (for example STRING), kinase-substrate enrichment for phosphoproteomics. Use an appropriate background (proteins actually detected), not the whole genome.

---

### PTM Proteomics

PTM peptides are usually low in stoichiometry (only a small fraction of a protein copy is modified), so **enrichment** before MS is typical.

| PTM | Mass shift (monoisotopic, Da) | Residues | Enrichment approach |
| --- | --- | --- | --- |
| Phosphorylation | +79.96633 | S, T, Y | IMAC (Fe³⁺/Ti⁴⁺), TiO₂/ZrO₂, anti-phosphotyrosine antibodies |
| Acetylation | +42.01057 | K, protein N-terminus | Anti-acetyl-lysine antibodies |
| Trimethylation | +42.04695 | K | Antibodies, specialized chromatography |
| Methylation (mono) | +14.01565 | K, R | Antibodies, specialized chromatography |
| Ubiquitination (GG remnant after trypsin) | +114.04293 | K | Anti-K-ε-GG antibodies |
| Oxidation | +15.99491 | M (also W, C) | Usually a sample-handling artifact if not studied deliberately |
| Deamidation | +0.98402 | N, Q | Also an artifact of sample handling |
| Glycosylation | Variable composition | N, S, T | Lectin, hydrophilic interaction (HILIC), chemical capture |

Pitfalls specific to PTMs:

- **Near-isobaric modifications:** acetylation (+42.01057) and trimethylation (+42.04695) differ by only 0.0364 Da, and phosphorylation (+79.96633) and sulfation (+79.95682) by 0.0095 Da. These need high mass accuracy and careful interpretation, often with diagnostic fragments.
- **Site localization:** when several sites are possible on one peptide, localization scores (for example Ascore, ptmRS, PTMProphet, or search-engine localization probabilities) express confidence in which residue is modified. A peptide identification does not by itself prove the site.
- **Stoichiometry:** a change in a modified peptide may reflect a change in protein abundance, so PTM data are commonly normalized against total protein levels measured in parallel.
- **Phosphorylation distribution:** serine is the most commonly phosphorylated residue, then threonine, with tyrosine a small minority in most datasets.

---

### Interaction, Structural and Functional Proteomics

| Technique | What it measures | Notes |
| --- | --- | --- |
| **Affinity purification-MS (AP-MS)** | Binding partners of a bait protein | Control experiments and scoring (for example SAINT) and contaminant repositories distinguish true interactors from background |
| **Proximity labeling (BioID/TurboID, APEX2)** | Proteins near a bait in living cells | Engineered biotin ligase or peroxidase biotinylates neighbors; streptavidin capture then MS |
| **Cross-linking MS (XL-MS)** | Residue pairs within a short distance | Cross-linkers such as DSS/BS3 (lysine-lysine) or MS-cleavable DSSO; provide distance restraints for structural modeling |
| **Hydrogen-deuterium exchange MS (HDX-MS)** | Solvent accessibility and dynamics | Backbone amide hydrogens exchange with deuterium; reaction quenched at low pH and temperature, then pepsin digest, then LC-MS; deuterium uptake maps flexible versus protected regions, binding interfaces and epitopes |
| **Native MS** | Intact complex mass, stoichiometry, ligand binding | Non-denaturing volatile buffers (for example ammonium acetate); gentle desolvation |
| **Thermal proteome profiling (TPP/CETSA-MS)** | Protein thermal stability shifts | Ligand binding often shifts a protein's melting temperature; used for drug target and off-target discovery |
| **Limited proteolysis MS (LiP-MS)** | Conformational changes | Protease susceptibility changes with structure |
| **Spatial / organelle proteomics** (for example LOPIT, density-gradient profiling) | Subcellular localization | Fractionation plus quantitative MS and classification |
| **Turnover proteomics** | Protein synthesis and degradation rates | Pulsed SILAC or deuterium oxide labeling followed by time-course MS |
| **N-terminomics** | Protein N-termini, proteolytic processing | Enrichment of N-terminal peptides (for example TAILS) |

**Cross-link distance guideline:** for common lysine-targeting cross-linkers such as DSS/BS3, identified pairs usually fall within about 30 Å (Cα–Cα), though the exact threshold depends on the reagent and protein flexibility.

---

### Top-Down Proteomics and Native MS

- **Proteoform** is a specific molecular form of a protein, defined by its exact sequence variant and the full combination of PTMs. Bottom-up methods often lose which modifications co-occur on the same molecule, while top-down methods preserve it.
- Intact proteins are ionized by ESI (typically denatured, high charge states), measured at high resolution (Orbitrap, FT-ICR), and fragmented by ETD/ECD/UVPD or HCD. Data are deconvolved to neutral masses, and fragment ions are matched to candidate proteoforms.
- Routine top-down analysis works best for smaller proteins, with larger proteins progressively harder. Performance depends on instrument and sample.
- **Biopharmaceutical use:** intact mass and subunit analysis of monoclonal antibodies, peptide mapping for sequence confirmation, glycoform profiling, and detection of oxidation or deamidation.
- **Native MS** retains non-covalent assemblies, so measured mass reveals subunit stoichiometry and bound ligands.

---

### Imaging and Rapid Identification with MALDI

- **MALDI imaging mass spectrometry:** a laser rasters across a tissue section coated with matrix, and a mass spectrum is recorded at each pixel, producing ion-intensity maps of proteins, peptides, lipids or drugs.
- **MALDI-TOF microbial identification:** whole-cell protein profiles (dominated by abundant ribosomal proteins in a low-mass range, roughly a few to about 20 kDa) are compared against reference spectra to identify bacteria and fungi in clinical laboratories within minutes.
- **Peptide mass fingerprinting (PMF):** historically, a protein excised from a 2-D gel was digested, the peptide masses measured by MALDI-TOF, and the set of masses matched to a database. PMF is largely supplanted by LC-MS/MS but remains a useful conceptual precursor.

---

### Emerging Directions

- **Single-cell proteomics:** very small sample amounts require miniaturized sample prep (nanoliter workflows), sensitive acquisition, and careful controls; multiplexed approaches may use a "carrier" channel, which can distort quantification if misused.
- **Faster, more sensitive instruments and ion mobility:** newer analyzers and mobility-enhanced acquisition increase proteome coverage per unit time.
- **Spatial proteomics:** workflows that combine imaging or laser microdissection of selected cell regions with ultra-sensitive MS (for example Deep Visual Proteomics-type concepts).
- **Machine learning:** prediction of RT, fragment intensities and CCS; rescoring; de novo sequencing; and DIA deconvolution.
- **Large-scale plasma and cohort proteomics:** increasingly feasible with short-gradient DIA, and benchmarked against affinity-based platforms.
- **Single-molecule protein sequencing:** nanopore- and fluorosequencing-style approaches are under development as MS alternatives or complements.
- [Speculation] Continued increases in speed and sensitivity may make comprehensive proteome profiling a routine companion to genomic assays in some research and clinical settings, but the pace and extent of adoption remain uncertain.

---

### Alternatives and Complementary Technologies

| Technology | Principle | Compared with MS |
| --- | --- | --- |
| Western blot / ELISA | Antibody detection of individual proteins | Sensitive and simple for known targets, but depends on antibody quality and offers low multiplexing |
| Antibody and bead arrays | Many antibodies on a solid support | Higher multiplexing than ELISA, but limited to arrayed targets |
| Aptamer-based assays (for example SomaScan) | Modified DNA aptamers bind proteins | Very high multiplexing, but binding specificity differs from peptide-level MS identification |
| Proximity extension assays (for example Olink) | Paired antibodies with DNA readout | High sensitivity in low-volume biofluids, but limited to the panel |
| Two-dimensional gel electrophoresis (2-DE) | Separation by isoelectric point then mass | Visualizes intact proteoforms, but limited dynamic range and throughput |
| Edman degradation | Sequential N-terminal chemical sequencing | Direct N-terminal sequence, but low throughput and no mixtures |

Affinity methods and MS answer overlapping but not identical questions, and cross-platform agreement varies by protein.

---

### Quality Control, Reproducibility and Data Sharing

- **Instrument QC:** regular injections of a standard digest (for example a commercial cell-lysate digest) to track retention time, peptide and protein counts, mass error and signal intensity. Blanks between samples check carryover.
- **Retention time and intensity standards:** iRT peptides, spiked-in protein mixes.
- **Experimental design:** randomize or block samples across run order, include pooled QC samples throughout a batch, and use biological replicates (technical replicates do not substitute).
- **Reporting standards:** Minimum information guidelines (MIAPE) and community recommendations describe what to report.
- **Open formats:** `mzML` (spectra), `mzIdentML` and `mzTab` (identifications and quantification).
- **Public repositories:** the ProteomeXchange consortium (including PRIDE, MassIVE, jPOST, iProX) archives raw data and search results so others can reanalyze them.

---

### Common Pitfalls

1. **Mixing up identification confidence and quantification quality.** A confident ID does not guarantee reliable quantification.
2. **Wrong FDR level.** Controlling FDR at the PSM level but reporting proteins inflates false protein identifications.
3. **Ignoring missing values.** Imputation can create apparent differences.
4. **Treating absence as evidence of absence.** Not detecting a protein reflects sensitivity and sampling, not necessarily biology.
5. **Batch effects confounded with biology.** Always balance conditions across batches and run order.
6. **Over-interpreting PTM site assignments** without localization probabilities.
7. **Ratio compression in isobaric labeling** leading to underestimated fold changes.
8. **Contaminants and carryover** misread as biological signal.
9. **Database choice.** An incomplete or overly large database changes both sensitivity and FDR behavior.
10. **Isobaric and isomeric ambiguity** (Leu/Ile, near-isobaric PTMs) not acknowledged.

---

### Applications

- **Biomarker discovery and verification:** a common pipeline moves from untargeted *discovery* in a few samples, to targeted *verification* of candidates in more samples (SRM/PRM with isotope-labeled standards), to clinical *validation* in large cohorts.
- **Signaling and disease biology:** phosphoproteomics to map kinase networks, ubiquitinomics for degradation pathways.
- **Drug discovery:** target engagement (TPP), off-target profiling, mechanism of action.
- **Cancer proteogenomics:** integrating genomics, transcriptomics and proteomics to understand tumor biology.
- **Microbiology:** MALDI-TOF identification, metaproteomics of microbial communities.
- **Biopharma:** characterization of therapeutic proteins and process impurities.
- **Paleoproteomics and forensics:** peptide sequences from ancient tissue (for example tooth enamel) and degraded samples.

---

### Python Example: Peptide Masses and Fragment Ions

The script below reproduces the hand calculations in this reference using monoisotopic masses. Library and numerical behavior may vary slightly by Python version and floating-point formatting.

```python
# Pure-Python peptide mass, m/z, fragment ion and in-silico digestion calculator.

AA = {
    "G": 57.02146, "A": 71.03711, "S": 87.03203, "P": 97.05276,
    "V": 99.06841, "T": 101.04768, "C": 103.00919, "L": 113.08406,
    "I": 113.08406, "N": 114.04293, "D": 115.02694, "Q": 128.05858,
    "K": 128.09496, "E": 129.04259, "M": 131.04049, "H": 137.05891,
    "F": 147.06841, "R": 156.10111, "Y": 163.06333, "W": 186.07931,
}
H2O = 18.010565
PROTON = 1.007276


def residue_masses(seq, fixed=None, var=None):
    """Residue masses with fixed mods (by residue letter) and variable mods (by 0-based position)."""
    fixed = fixed or {}   # e.g. {"C": 57.02146} for carbamidomethyl
    var = var or {}       # e.g. {3: 79.96633} for phospho on position 3
    return [AA[a] + fixed.get(a, 0.0) + var.get(i, 0.0) for i, a in enumerate(seq)]


def neutral_mass(seq, fixed=None, var=None):
    return sum(residue_masses(seq, fixed, var)) + H2O


def mz(mass, z):
    return (mass + z * PROTON) / z


def fragments(seq, fixed=None, var=None):
    """Singly charged b and y ions."""
    res = residue_masses(seq, fixed, var)
    b = [(f"b{i}", sum(res[:i]) + PROTON) for i in range(1, len(seq))]
    y = [(f"y{i}", sum(res[-i:]) + H2O + PROTON) for i in range(1, len(seq))]
    return b, y


def ppm_error(observed, theoretical):
    return (observed - theoretical) / theoretical * 1e6


def tryptic_digest(protein, missed=0, min_len=6, max_len=40):
    """Cleave after K/R unless followed by P (simplified trypsin rule)."""
    sites = [0] + [i + 1 for i, a in enumerate(protein[:-1])
                   if a in "KR" and protein[i + 1] != "P"] + [len(protein)]
    peptides = []
    for i in range(len(sites) - 1):
        for j in range(i + 1, min(i + 2 + missed, len(sites))):
            pep = protein[sites[i]:sites[j]]
            if min_len <= len(pep) <= max_len:
                peptides.append(pep)
    return peptides


if __name__ == "__main__":
    seq = "PEPTIDEK"
    M = neutral_mass(seq)
    print("Neutral mass:", round(M, 4))
    print("[M+2H]2+ m/z:", round(mz(M, 2), 4))

    Mp = neutral_mass(seq, var={3: 79.96633})   # phospho-Thr at position 3
    print("Phospho neutral mass:", round(Mp, 4))
    print("Phospho [M+2H]2+ m/z:", round(mz(Mp, 2), 4))

    print("ppm error:", round(ppm_error(464.7360, mz(M, 2)), 1))

    b, y = fragments(seq)
    for name, val in b + y:
        print(f"{name}\t{val:.4f}")

    print(tryptic_digest("AGKLLEPRSTVNDKPMKQWRHHILK", min_len=3))
```

**Output**

```text
Neutral mass: 927.4549
[M+2H]2+ m/z: 464.7347
Phospho neutral mass: 1007.4212
Phospho [M+2H]2+ m/z: 504.7179
ppm error: 2.8
b1	98.0600
b2	195.1128
b3	324.1554
b4	453.1980
b5	554.2457
b6	667.3297
b7	782.3567
y1	147.1128
y2	262.1397
y3	375.2238
y4	476.2715
y5	605.3141
y6	702.3668
y7	831.4094
['AGK', 'LLEPR', 'STVNDKPMK', 'QWR', 'HHILK']
```

The digest shows the trypsin exception: the K in `...NDK|PMK` is not cleaved because it is followed by proline, so `STVNDKPMK` stays intact.

---

### Self-Check Questions

Use these to verify understanding before advancing. Answers follow the questions.

1. Why can MS1 alone usually not identify a peptide sequence?
2. What is the $m/z$ of the $3+$ ion of `PEPTIDEK` (neutral mass 927.45491 Da)?
3. An ion is observed at $m/z$ 464.7360 but the theoretical value is 464.7347. What is the error in ppm?
4. After filtering, a search returns 20,000 target PSMs and 300 decoy PSMs. What is the approximate FDR?
5. Why are cysteines reduced and alkylated before digestion?
6. What causes ratio compression in TMT experiments, and name one way to reduce it?
7. You want to measure 10 candidate protein biomarkers in 500 patient plasma samples. Which acquisition strategy is most appropriate, and why?

**Answers**

1. Many different sequences (for example reorderings of the same residues) share the same mass, so a precursor mass cannot distinguish them. MS2 fragment patterns encode the sequence.
2. $(927.45491 + 3 \times 1.007276)/3 = 930.47673/3 \approx 310.1589$.
3. $(464.7360 - 464.7347)/464.7347 \times 10^6 \approx 2.8$ ppm.
4. $300/20{,}000 = 1.5\%$.
5. Reduction breaks disulfide bonds so proteins unfold and digest efficiently. Alkylation caps the free thiols (carbamidomethyl, +57.02146 Da) so disulfides cannot re-form and the modification is predictable.
6. Co-isolated, co-fragmented contaminating peptides contribute reporter ions of their own, pulling ratios toward 1:1. Mitigations include narrow isolation windows, SPS-MS3, extra fractionation or ion mobility (FAIMS).
7. Targeted acquisition (SRM/MRM or PRM) with isotope-labeled standard peptides. It gives high sensitivity, precision and reproducibility for known targets across many samples.

---

### Conclusion

Mass spectrometry-based proteomics turns biological questions about protein identity, abundance, modification and interaction into measurements of $m/z$. Reliable results depend on the whole chain: careful sample preparation, appropriate chromatography and acquisition mode, correct error control (target-decoy FDR), a quantification method matched to the question, and statistics that respect the design. Matching the strategy (bottom-up, top-down, targeted, native, structural) to the biological question is as important as instrument capability.

**Related Topics**

- Protein sequence databases and annotation (UniProt, Ensembl, neXtProt)
- Phosphoproteomics and kinase-substrate analysis
- Glycoproteomics and glycan analysis
- Proteogenomics and multi-omics integration
- Metabolomics and lipidomics MS workflows
- Single-cell proteomics methods
- Structural proteomics (cross-linking MS, HDX-MS, native MS)
- Protein-protein interaction networks and enrichment analysis
- Biomarker development and clinical assay validation
- Affinity-based proteomics platforms
- Machine learning in spectrum and retention-time prediction