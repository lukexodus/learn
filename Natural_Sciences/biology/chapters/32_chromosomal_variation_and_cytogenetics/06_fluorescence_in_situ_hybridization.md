## Fluorescence in Situ Hybridization

### Overview

Fluorescence In Situ Hybridization (FISH) is a cytogenetic technique that uses fluorescently labeled DNA or RNA probes to detect and localize specific nucleic acid sequences directly within intact cells, chromosomes, or tissue sections. By exploiting the principle of complementary base-pairing (hybridization), FISH allows visualization of specific genomic loci, entire chromosomes, or gene expression patterns with much higher resolution and target-specificity than conventional karyotype banding.

### Key Points

- FISH relies on **denaturation and re-annealing** of complementary single-stranded nucleic acids between a labeled probe and target DNA/RNA sequence.
- Probes are directly or indirectly labeled with **fluorophores**, allowing visualization via fluorescence microscopy.
- Can be performed on **metaphase chromosome spreads** (for chromosome-level analysis) or **interphase nuclei** (for rapid analysis without requiring cell culture to metaphase).
- Detects abnormalities below the resolution of standard karyotyping (~5-10 Mb), including microdeletions, microduplications, and cryptic translocations.
- Widely used in prenatal diagnosis, cancer diagnostics/prognostics, and research applications (gene mapping, chromosome painting).

### Underlying Principle: Nucleic Acid Hybridization

FISH exploits the specificity of Watson-Crick base pairing: a single-stranded, fluorescently labeled probe will hybridize (anneal) specifically to its complementary target sequence within denatured genomic DNA, provided sufficient sequence homology exists.

$$\text{Probe}(5'\text{-labeled-}3') + \text{Target DNA}(\text{denatured, complementary}) \xrightarrow{\text{anneal}} \text{Stable duplex (detectable via fluorescence)}$$

### General Workflow

```mermaid
flowchart TD
    A["Prepare Sample<br/>(metaphase spread or interphase nuclei/tissue section)"] --> B["Fix Sample to Slide"]
    B --> C["Denature Target DNA<br/>(heat/formamide - separates double helix)"]
    C --> D["Denature Fluorescently Labeled Probe"]
    D --> E["Apply Probe & Hybridize<br/>(incubate, allow annealing to complementary target)"]
    E --> F["Wash Away Unbound/Non-specifically Bound Probe"]
    F --> G["Counterstain Nuclei<br/>(e.g., DAPI)"]
    G --> H["Visualize via Fluorescence Microscopy"]
    H --> I["Image Analysis & Interpretation"]
```

### Probe Labeling Strategies

**Direct Labeling**

Fluorophore molecules are chemically incorporated directly into probe nucleotides (e.g., via nick translation or PCR incorporating fluorophore-conjugated nucleotides). Signal is visualized immediately without additional detection steps.

**Indirect Labeling**

Probes incorporate a hapten (e.g., biotin or digoxigenin) rather than a fluorophore directly; after hybridization, a fluorophore-conjugated detection molecule (e.g., fluorophore-conjugated avidin/streptavidin for biotin, or fluorophore-conjugated antibody for digoxigenin) is applied, binding the hapten and enabling signal amplification.

### Types of FISH Probes

| Probe Type | Description | Application |
| --- | --- | --- |
| **Locus-specific probes** | Target a specific, defined genomic region (typically kb-scale) | Detecting microdeletions, microduplications, gene amplification, specific translocation breakpoints |
| **Centromeric/alpha-satellite probes** | Target repetitive centromeric sequences specific to a given chromosome | Rapid enumeration of chromosome copy number (e.g., rapid aneuploidy screening) |
| **Whole chromosome paint probes** | Pool of probes covering the entire length of a specific chromosome | "Chromosome painting" — visualizing an entire chromosome in a distinct color; identifying complex/cryptic translocations |
| **Telomeric probes** | Target subtelomeric regions | Detecting cryptic subtelomeric rearrangements |

### Common FISH Applications and Variants

**Interphase FISH**

Performed directly on non-dividing (interphase) nuclei, bypassing the need for cell culture to metaphase. Enables rapid turnaround (e.g., same-day results), commonly used for rapid prenatal aneuploidy screening (e.g., chromosomes 13, 18, 21, X, Y) and certain cancer diagnostics.

**Metaphase FISH**

Applied to metaphase chromosome spreads (as in standard karyotyping), allowing precise localization of a signal to a specific chromosomal band and detection of structural rearrangements in the context of full chromosome morphology.

**Chromosome Painting (Whole-Chromosome FISH)**

Uses probe pools covering an entire chromosome, each chromosome labeled with a distinct color, enabling visual identification of translocated material between chromosomes even when banding patterns are ambiguous.

**Spectral Karyotyping (SKY) / Multiplex FISH (M-FISH)**

Extension of chromosome painting using combinatorial labeling (each of the 24 human chromosome types [22 autosomes + X + Y] labeled with a unique combination of fluorophores), enabling simultaneous visualization of all chromosomes in different pseudocolors on a single spread — particularly useful for identifying complex or multiple rearrangements not otherwise resolvable.

### Diagram: Interphase FISH for Aneuploidy Screening (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 260">
<text x="300" y="20" text-anchor="middle" font-size="15" font-weight="bold">Interphase FISH: Trisomy Detection (svg_diagram)</text>

<text x="150" y="50" font-size="13" text-anchor="middle" font-weight="bold">Normal Nucleus</text>

<circle cx="150" cy="120" r="70" fill="`#1a1a2e`" stroke="#444" />

<circle cx="130" cy="100" r="8" fill="`#22cc66`" />

<circle cx="170" cy="140" r="8" fill="`#22cc66`" />

<text x="150" y="210" font-size="11" text-anchor="middle">2 signals = 2 copies (normal)</text>

<text x="450" y="50" font-size="13" text-anchor="middle" font-weight="bold">Trisomy Nucleus</text>

<circle cx="450" cy="120" r="70" fill="`#1a1a2e`" stroke="#444" />

<circle cx="420" cy="95" r="8" fill="`#cc3355`" />

<circle cx="465" cy="140" r="8" fill="`#cc3355`" />

<circle cx="480" cy="100" r="8" fill="`#cc3355`" />

<text x="450" y="210" font-size="11" text-anchor="middle">3 signals = 3 copies (trisomy)</text>

</svg>

### Clinical Applications

**Prenatal Diagnosis**

Rapid interphase FISH on amniocytes or chorionic villi for common aneuploidies (chromosomes 13, 18, 21, X, Y) provides preliminary results faster than full karyotype culture, though typically confirmed by standard karyotyping or chromosomal microarray.

**Cancer Diagnostics and Prognostics**

FISH is widely used to detect clinically significant, recurrent chromosomal abnormalities in malignancies:

| Application | Example |
| --- | --- |
| Gene amplification detection | *HER2/ERBB2* amplification in breast cancer (guides trastuzumab/anti-HER2 therapy eligibility) |
| Fusion gene/translocation detection | *BCR-ABL1* fusion (t(9;22)) in chronic myeloid leukemia; break-apart probes for *MYC*, *BCL2*, *BCL6* rearrangements in lymphomas |
| Deletion detection | Del(17p)/*TP53* deletion in chronic lymphocytic leukemia (prognostic marker) |

**Break-Apart Probe Strategy**

For detecting gene rearrangements without knowing the specific translocation partner, differently colored probes are designed to flank either side of a known breakpoint-prone gene. In a normal cell, the two colors overlap (fused signal); if a translocation splits the gene, the two probe signals separate ("break apart"), indicating a rearrangement.

**Microdeletion Syndrome Confirmation**

Locus-specific FISH probes confirm suspected microdeletion syndromes identified clinically or by karyotype anomaly, such as 22q11.2 deletion (DiGeorge syndrome) or 7q11.23 deletion (Williams syndrome).

### Research Applications

- **Gene mapping:** Physically localizing a cloned gene or genomic clone to a specific chromosomal band.
- **Comparative genomic studies:** Chromosome painting across species to study chromosomal evolution and rearrangement history.
- **RNA FISH:** Variant technique detecting and localizing specific RNA transcripts within cells, used to study gene expression patterns and subcellular RNA localization.

### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Can be performed on interphase cells (no culturing required) | Requires prior knowledge of the specific region/abnormality suspected (targeted, not genome-wide) |
| Higher resolution than standard karyotype banding | Limited number of probes/colors can be assessed simultaneously in a single hybridization |
| Rapid turnaround (especially interphase FISH) | Cannot detect balanced rearrangements without appropriate break-apart or dual-fusion probe design |
| Applicable to a wide range of sample/tissue types | Labor-intensive scoring (manual microscopy counting), though increasingly supported by automated imaging |

### Comparison with Other Cytogenetic Methods

| Method | Genome-wide? | Resolution | Requires Prior Target Knowledge? |
| --- | --- | --- | --- |
| Karyotype/G-banding | Yes | ~5-10 Mb | No |
| FISH | No (targeted) | kb-scale (locus-specific probes) | Yes |
| Chromosomal microarray (CMA) | Yes | kb-scale | No |
| Whole-genome sequencing | Yes | Base-pair | No |

### Conclusion

Fluorescence In Situ Hybridization bridges the gap between whole-chromosome karyotyping and molecular sequencing methods, offering targeted, high-resolution detection of specific genomic sequences directly within cellular or chromosomal contexts. Its versatility across interphase and metaphase applications, combined with its central diagnostic role in prenatal testing and cancer cytogenetics, has made it an enduring and clinically indispensable complement to both traditional karyotyping and genome-wide molecular techniques.

**Related Topics**

- Karyotypes and Chromosome Banding
- Chromosomal Microarray Analysis
- Spectral Karyotyping and Multiplex FISH
- Deletions, Duplications, and Translocations
- Cancer Cytogenetics (Philadelphia Chromosome, HER2 Amplification)
- Prenatal Genetic Screening and Diagnosis