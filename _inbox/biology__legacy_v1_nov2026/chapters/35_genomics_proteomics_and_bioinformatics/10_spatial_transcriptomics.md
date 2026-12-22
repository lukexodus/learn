## Spatial Transcriptomics


### Overview

**Spatial transcriptomics (ST)** is the family of technologies that measure gene expression while preserving where in a tissue each measurement was made. Conventional bulk RNA-seq and single-cell RNA-seq require homogenizing or dissociating tissue, which destroys the spatial arrangement of cells. Spatial methods keep the coordinates, so expression can be linked to tissue architecture, cell neighborhoods, gradients, and microenvironments.

The central output of any spatial experiment is a table of molecules or counts with positions:

- **Capture-based methods** produce a matrix of spots (or bins) by genes, plus the $(x,y)$ coordinates of each spot and usually a matched histology image.
- **Imaging-based methods** produce a list of individual transcript positions with gene identities, which segmentation then aggregates into a cell-by-gene matrix with cell coordinates and boundaries.

**Key Points**

- Spatial platforms trade off **spatial resolution**, **gene coverage**, **sensitivity**, **tissue area**, **sample compatibility** (fresh-frozen versus FFPE), and **cost**. No platform leads on all of these simultaneously.
- Two broad strategies dominate: **sequencing-based capture** (barcoded positions, whole-transcriptome, spot or bin resolution) and **imaging-based in situ** methods (single-molecule or subcellular resolution, targeted or very large gene panels).
- Spatial data add a dependence structure. Neighboring locations are correlated (spatial autocorrelation), so spots or cells are not independent replicates.
- Core analyses include segmentation, quality control, normalization, spatial domain detection, spatially variable gene detection, deconvolution of multi-cell spots, neighborhood and cell–cell communication analysis, and multi-sample alignment.
- Biological replication happens at the level of tissue samples or donors. Results are hypotheses that need orthogonal validation (for example, RNAscope, immunostaining, or perturbation).

### Why Spatial Context Matters

| Question | Why dissociated or bulk data fall short | Spatial approach |
| --- | --- | --- |
| Which cell types sit next to each other? | Dissociation removes neighbor relationships | Neighborhood enrichment, niche analysis |
| How does expression change along a gradient (for example, morphogen, hypoxia, zonation)? | Gradients are averaged or lost | Spatially variable genes, continuous spatial models |
| How are tissue layers or compartments organized? | Layers are blended | Spatial domain detection (cortical layers, tumor core versus invasive front) |
| Which ligand–receptor interactions are plausible? | Co-expression ignores physical distance | Distance-aware communication inference |
| How do immune cells infiltrate a tumor? | Infiltration patterns are lost | Spatial mapping of immune and tumor cells |
| Where are rare cell states located? | Location of rare cells is unknown | Cell-type mapping and imputation |
| Which transcripts are localized within a cell? | Subcellular position is lost | Subcellular imaging-based or nanoscale capture methods |

### Technology Landscape

#### Taxonomy

```mermaid
flowchart TD
    A["Spatial transcriptomics technologies"] --> B["Sequencing-based capture"]
    A --> C["Imaging-based in situ"]
    A --> D["Region selection and microdissection"]
    A --> E["Other spatial tagging strategies"]
    B --> B1["Arrayed barcoded spots: ST, Visium, Visium HD"]
    B --> B2["Barcoded beads: Slide-seq, Slide-seqV2, HDST"]
    B --> B3["Patterned nanoball or flow-cell arrays: Stereo-seq, Seq-Scope"]
    B --> B4["Microfluidic barcoding: DBiT-seq"]
    C --> C1["In situ hybridization: smFISH, MERFISH, seqFISH, seqFISH+"]
    C --> C2["In situ sequencing and padlock probes: ISS, HybISS, STARmap, Xenium"]
    C --> C3["Commercial high-plex platforms: MERSCOPE, CosMx SMI, Xenium"]
    D --> D1["Laser capture microdissection plus RNA-seq"]
    D --> D2["Digital spatial profiling: GeoMx DSP"]
    D --> D3["Tomo-seq and cryosectioning"]
    E --> E1["Photo-isolation and light-directed barcoding: ZipSeq, Light-seq"]
    E --> E2["Spatially barcoded nuclei: Slide-tags"]
```

#### Sequencing-Based Capture

A tissue section is placed on a surface patterned with oligonucleotides. Each position carries a **spatial barcode** that encodes its location, a **UMI**, and a poly(dT) (or probe-capture) sequence. The tissue is permeabilized, RNA diffuses to the surface and hybridizes to the capture oligonucleotides, and reverse transcription writes the spatial barcode into the cDNA. The pooled cDNA is sequenced, and each read is assigned back to its position by looking up its spatial barcode.

| Platform | Capture unit | Approximate spatial scale | Chemistry | Notes |
| --- | --- | --- | --- | --- |
| Spatial Transcriptomics (ST), original | Printed array spots | About 100 µm | Poly(dT) capture | Founding method, now largely replaced |
| 10x Visium | Spots on a slide | 55 µm spot diameter, 100 µm center-to-center, about 5,000 spots | Poly(dT) (fresh-frozen) or probe-based (FFPE, CytAssist) | Multicellular spots, widely used |
| 10x Visium HD | Continuous grid of square features | 2 µm features, commonly analyzed as 8 µm or 16 µm bins | Probe-based, whole-transcriptome probe sets | Near-cellular resolution, no gaps between spots |
| Slide-seq / Slide-seqV2 | Barcoded beads on a puck | About 10 µm beads | Poly(dT), bead positions decoded by sequencing | Near-cellular, fresh-frozen |
| HDST | Beads in microwells | About 2 µm | Poly(dT) | High resolution, lower capture per feature |
| Stereo-seq | DNA nanoball (DNB) patterned chip | Subcellular (roughly 0.5 µm features with center-to-center spacing near 0.5–0.7 µm) | Poly(dT) | Large fields of view (centimeter scale) |
| Seq-Scope | Illumina flow-cell clusters used as capture surface | Submicron | Poly(dT) | Repurposes sequencer flow cells |
| DBiT-seq | Microfluidic channels deliver orthogonal barcodes | 10–50 µm channel pitch | Poly(dT), also protein and chromatin variants | Flexible multi-omics |
| Slide-tags | Spatial barcodes tag nuclei, then single-nucleus sequencing | Nucleus level | Followed by snRNA-seq or other assays | Combines single-nucleus depth with location |

Platform specifications change with new versions, so treat the figures above as approximate and consult vendor or publication documentation for the version in use.

#### Imaging-Based in Situ Methods

Imaging methods detect RNA molecules directly in fixed tissue using fluorescent probes. Each gene is assigned a barcode that is read out across multiple hybridization and imaging rounds.

| Method | Principle | Notes |
| --- | --- | --- |
| smFISH | One gene per experiment, many labeled oligonucleotide probes tile an mRNA | Gold standard for validation, low plex |
| MERFISH | Error-robust binary barcodes read out by sequential hybridization of readout probes | Hundreds to thousands of genes, supports error detection and correction |
| seqFISH / seqFISH+ | Barcodes built from sequences of colors across rounds, pseudocolors expand the palette | Very high plex (thousands of genes) in cultured cells and tissue |
| osmFISH | Cyclic smFISH on a modest number of genes | Quantitative, low plex |
| ISS / HybISS | Padlock probes, rolling-circle amplification (RCA), and sequencing-by-ligation or hybridization readout | Robust signal, targeted panels |
| STARmap | Padlock-like probes, RCA, hydrogel embedding, sequencing-by-ligation | Suited to thick tissue and 3D volumes |
| Xenium (10x) | Padlock probes, RCA, cyclic fluorescent readout | Panel sizes from a few hundred to several thousand genes depending on version |
| MERSCOPE (Vizgen) | MERFISH chemistry | Panels of hundreds to about a thousand genes |
| CosMx SMI (NanoString/Bruker) | Cyclic in situ hybridization with positional barcodes | Panels have expanded from about 1,000 genes toward whole-transcriptome and include protein readouts in some configurations |

Panel sizes and chemistry versions evolve quickly, so check the current vendor documentation.

#### Region-Selection Methods

| Method | How it works | Typical use |
| --- | --- | --- |
| Laser capture microdissection (LCM) | A laser excises selected cells or regions, followed by low-input RNA-seq | Targeted regions with precise histology |
| GeoMx Digital Spatial Profiler | UV-cleavable oligonucleotide tags attached to probes are released from user-selected regions of interest (ROIs) or segmented areas, then counted by sequencing or hybridization-based counting | Pathologist-guided ROIs, tumor versus stroma comparisons, FFPE |
| Tomo-seq | Serial cryosections from a tissue are individually sequenced | Genome-wide profiles along one axis |
| Light-directed tagging (ZipSeq, Light-seq, photo-isolation) | Light activates barcodes or labels cells in chosen regions | Region-specific profiling in living or fixed samples |

#### Comparison Across Strategies

| Property | Sequencing-based capture | Imaging-based in situ |
| --- | --- | --- |
| Gene coverage | Whole transcriptome (poly(dT) or probe sets) | Targeted panels (hundreds to thousands), with very high plex in research methods |
| Spatial resolution | Spot (tens of µm) to subcellular (Stereo-seq, Seq-Scope) | Single molecule, subcellular |
| Per-gene sensitivity | Generally lower and variable, depends on capture efficiency | Often high for targeted genes, depends on probe design and chemistry |
| Tissue area | Larger fields available | Often limited by imaging time, cost, and instrument field of view |
| Unbiased discovery | Yes (whole transcriptome) | Limited to panel genes |
| Throughput and cost per area | Typically lower imaging burden, sequencing cost scales with depth | Instrument and consumable costs scale with panel size and area |
| Computational burden | Alignment, deconvolution | Image processing, decoding, segmentation |
| FFPE support | Probe-based versions support FFPE | Several platforms support FFPE, performance depends on RNA quality |

Systematic cross-platform benchmarks exist, and relative performance depends on the tissue, RNA quality, panel, and analysis choices. No ranking holds across all contexts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="Arial, Helvetica, sans-serif">
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Two Spatial Transcriptomics Strategies (svg_diagram)</text>
<rect x="20" y="44" width="350" height="320" rx="8" fill="#f7fbff" stroke="#9db9d6" />
<text x="195" y="68" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Sequencing-based capture</text>
<text x="195" y="88" text-anchor="middle" font-size="12" fill="#555555">Tissue section (cells and mRNA)</text>
<rect x="50" y="95" width="290" height="70" rx="6" fill="#fde2e2" stroke="#c98a8a" />
<circle cx="85" cy="130" r="14" fill="#f4b6b6" stroke="#c98a8a" />
<circle cx="145" cy="135" r="14" fill="#f4b6b6" stroke="#c98a8a" />
<circle cx="205" cy="128" r="14" fill="#f4b6b6" stroke="#c98a8a" />
<circle cx="265" cy="134" r="14" fill="#f4b6b6" stroke="#c98a8a" />
<circle cx="325" cy="130" r="12" fill="#f4b6b6" stroke="#c98a8a" />
<line x1="85" y1="168" x2="85" y2="208" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="145" y1="168" x2="145" y2="208" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="205" y1="168" x2="205" y2="208" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="265" y1="168" x2="265" y2="208" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="325" y1="168" x2="325" y2="208" stroke="#555555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="50" y="225" width="290" height="14" fill="#cccccc" stroke="#999999" />
<circle cx="85" cy="225" r="13" fill="#6fa8dc" stroke="#3d6e9e" />
<circle cx="145" cy="225" r="13" fill="#93c47d" stroke="#5a8a47" />
<circle cx="205" cy="225" r="13" fill="#f6b26b" stroke="#b97a2e" />
<circle cx="265" cy="225" r="13" fill="#8e7cc3" stroke="#5a4a8f" />
<circle cx="325" cy="225" r="13" fill="#e06666" stroke="#a03a3a" />
<text x="195" y="264" text-anchor="middle" font-size="12" fill="#111111">Each spot: unique spatial barcode, UMI, poly(dT) capture</text>
<text x="195" y="284" text-anchor="middle" font-size="12" fill="#111111">Permeabilize, capture mRNA, reverse transcribe</text>
<text x="195" y="304" text-anchor="middle" font-size="12" fill="#111111">Read = spatial barcode + UMI + cDNA</text>
<text x="195" y="324" text-anchor="middle" font-size="12" fill="#111111">Barcode lookup restores (x, y) position</text>
<text x="195" y="346" text-anchor="middle" font-size="12" fill="#555555">Unit of measurement: spot or bin (one to many cells)</text>
<rect x="390" y="44" width="350" height="320" rx="8" fill="#fffaf0" stroke="#d6b98a" />
<text x="565" y="68" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Imaging-based in situ</text>
<text x="565" y="88" text-anchor="middle" font-size="12" fill="#555555">Cells with individual mRNA molecules</text>
<circle cx="450" cy="135" r="34" fill="#e8f1fb" stroke="#7a9cc6" />
<circle cx="550" cy="155" r="30" fill="#e8f1fb" stroke="#7a9cc6" />
<circle cx="650" cy="125" r="32" fill="#e8f1fb" stroke="#7a9cc6" />
<circle cx="450" cy="135" r="12" fill="#9fb8d8" />
<circle cx="550" cy="155" r="11" fill="#9fb8d8" />
<circle cx="650" cy="125" r="12" fill="#9fb8d8" />
<circle cx="433" cy="118" r="3" fill="#e06666" />
<circle cx="465" cy="150" r="3" fill="#6aa84f" />
<circle cx="440" cy="152" r="3" fill="#f6b26b" />
<circle cx="538" cy="140" r="3" fill="#e06666" />
<circle cx="565" cy="170" r="3" fill="#3d85c6" />
<circle cx="530" cy="168" r="3" fill="#6aa84f" />
<circle cx="638" cy="108" r="3" fill="#6aa84f" />
<circle cx="665" cy="138" r="3" fill="#f6b26b" />
<circle cx="670" cy="112" r="3" fill="#3d85c6" />
<text x="565" y="212" text-anchor="middle" font-size="12" fill="#555555">Barcode bits across imaging rounds</text>
<text x="512" y="232" text-anchor="middle" font-size="12" fill="#111111">R1</text>
<text x="552" y="232" text-anchor="middle" font-size="12" fill="#111111">R2</text>
<text x="592" y="232" text-anchor="middle" font-size="12" fill="#111111">R3</text>
<text x="632" y="232" text-anchor="middle" font-size="12" fill="#111111">R4</text>
<text x="410" y="261" font-size="12" fill="#111111">Gene A</text>
<rect x="500" y="244" width="24" height="24" fill="#e06666" stroke="#555555" />
<rect x="540" y="244" width="24" height="24" fill="#e06666" stroke="#555555" />
<rect x="580" y="244" width="24" height="24" fill="#ffffff" stroke="#555555" />
<rect x="620" y="244" width="24" height="24" fill="#ffffff" stroke="#555555" />
<text x="410" y="291" font-size="12" fill="#111111">Gene B</text>
<rect x="500" y="274" width="24" height="24" fill="#e06666" stroke="#555555" />
<rect x="540" y="274" width="24" height="24" fill="#ffffff" stroke="#555555" />
<rect x="580" y="274" width="24" height="24" fill="#e06666" stroke="#555555" />
<rect x="620" y="274" width="24" height="24" fill="#ffffff" stroke="#555555" />
<text x="565" y="324" text-anchor="middle" font-size="12" fill="#111111">Hybridize, image, strip, repeat; bit pattern gives gene identity</text>
<text x="565" y="346" text-anchor="middle" font-size="12" fill="#555555">Output: (x, y) per molecule; segmentation assigns molecules to cells</text>
</svg>

### Sequencing-Based Capture in Detail

#### Sample Preparation and Experimental Steps

1. **Tissue preservation.** Fresh-frozen tissue is embedded in an optimal cutting temperature (OCT) compound or similar medium and cryosectioned (commonly around 10 µm). FFPE tissue is sectioned (commonly around 5 µm) and requires deparaffinization and decrosslinking. FFPE workflows use probe hybridization because RNA is fragmented, and probe-based approaches can use degraded RNA.
2. **RNA quality assessment.** Fresh-frozen protocols commonly recommend a minimum RNA integrity number (RIN) of roughly 7. FFPE protocols use DV200 (fraction of fragments above 200 nucleotides) with a vendor-recommended minimum. Specific thresholds depend on the protocol version.
3. **Histology.** Sections are stained (typically hematoxylin and eosin, H&E) or immunofluorescence-labeled and imaged. The image is registered to the capture area using fiducial frames.
4. **Permeabilization.** Time and enzyme conditions are tissue-specific. Under-permeabilization reduces capture, while over-permeabilization increases **lateral diffusion** of RNA, which blurs the spatial signal. Tissue optimization experiments (a time series of permeabilization on test sections) are standard practice.
5. **Capture, reverse transcription, library preparation, and sequencing.** The spatial barcode and UMI are read together with the cDNA.

#### Spot Geometry and Sampling

For a Visium-style hexagonal array with a 100 µm pitch and 55 µm spot diameter, the fraction of tissue area directly sampled by spots is the ratio of spot area to the area of the hexagonal unit cell:

$$f=\frac{\pi (d/2)^2}{\frac{\sqrt{3}}{2}p^{2}}$$

Here $d$ is spot diameter and $p$ is center-to-center pitch.

The **Nyquist–Shannon sampling criterion** says that a periodic structure of characteristic length $\xi$ can only be resolved if the sampling interval satisfies:

$$\Delta\le\frac{\xi}{2}$$

With a 100 µm pitch, only features with periodicity of roughly 200 µm or larger are reliably resolved, which is why cellular-scale patterns require finer platforms.

**Example**

The following calculates the sampled area fraction and the expected cell number per spot. The cell density is illustrative, because real tissues vary widely and cell number per spot also depends on section thickness and cell size.

```python
import math

d, pitch = 55.0, 100.0                       # micrometers
spot_area = math.pi * (d / 2) ** 2           # um^2
unit_cell_area = (math.sqrt(3) / 2) * pitch ** 2
print("sampled fraction:", round(spot_area / unit_cell_area, 3))

# Illustrative density: 200,000 cells per mm^3, 10 um thick section
cells_per_mm2 = 200_000 * 0.010              # 2,000 cells per mm^2
spot_area_mm2 = spot_area / 1e6
print("cells per spot:", round(cells_per_mm2 * spot_area_mm2, 2))
```

**Output**

```text
sampled fraction: 0.274
cells per spot: 4.75
```

About 27% of the area is directly under spots, and each spot averages several cells in this scenario. Spot expression is therefore a mixture of multiple cell types.

#### Spot Mixing Model

The count of gene $g$ in spot $s$ is the sum over cells within the spot, plus diffusion and technical noise:

$$y_{sg}=\sum_{c\in s}x_{cg}+\varepsilon_{sg}$$

A common deconvolution approximation expresses the expected spot profile as a weighted combination of cell-type signatures:

$$E[y_{sg}]=\ell_s\sum_{k=1}^{K}\pi_{sk}\,\theta_{kg},\qquad \sum_k\pi_{sk}=1,\ \pi_{sk}\ge 0$$

Here $\ell_s$ is a spot-level scaling factor (capture and depth), $\pi_{sk}$ is the proportion of cell type $k$ in spot $s$, and $\theta_{kg}$ is the mean expression of gene $g$ in cell type $k$, estimated from a single-cell reference.

#### Space Ranger Processing

Command-line options vary across Space Ranger versions and between Visium formats. Consult the documentation for the installed version.

```bash
# Fresh-frozen Visium with a brightfield image (flag names may vary by version)
spaceranger count --id=sample1 \
    --transcriptome=refdata-gex-GRCh38-2020-A \
    --fastqs=fastqs/ --sample=S1 \
    --image=he_image.tif \
    --slide=V19L01-041 --area=A1

# FFPE or CytAssist workflows additionally require a probe set
spaceranger count --id=sample2 \
    --transcriptome=refdata-gex-GRCh38-2020-A \
    --probe-set=Visium_Human_Transcriptome_Probe_Set.csv \
    --fastqs=fastqs/ --sample=S2 \
    --cytaimage=cyta_image.tif --image=he_image.tif \
    --slide=V42D-001 --area=A1
```

Outputs include a filtered feature-barcode matrix (HDF5 or MTX), a `spatial/` directory with tissue position tables, scale factors, and low- and high-resolution images, plus a web summary with QC metrics.

### Imaging-Based Methods in Detail

#### Principle: Combinatorial Barcoding and Cyclic Readout

Direct imaging of thousands of genes simultaneously is not possible with a small number of fluorophores, so each gene gets a **barcode** read across $R$ rounds. With $F$ distinguishable colors per round, there are at most $F^{R}$ distinct color sequences:

$$N_{\text{codes}}=F^{R}$$

Using all possible codes leaves no room for error detection. Real designs reserve part of the code space for error correction, and the usable number of genes is lower than $F^{R}$.

**MERFISH** assigns each gene a binary barcode of $B$ bits, where each bit corresponds to one readout hybridization and a "1" means a fluorescent signal in that round. Barcodes are chosen so that every pair differs in many bit positions (large **Hamming distance**). A common design uses a Hamming distance of 4 with a fixed number of "1" bits (constant weight) per barcode. For constant-weight codes of weight $w$, the Hamming distance between two codewords is:

$$d_H=2\bigl(w-|A\cap B|\bigr)$$

Here $|A\cap B|$ is the number of "1" positions shared by the two codewords. With $w=4$ and $d_H\ge4$, any two codewords share at most two "1" bits. A code with minimum distance $d_{\min}$ can detect up to $d_{\min}-1$ bit errors and correct up to:

$$t=\left\lfloor\frac{d_{\min}-1}{2}\right\rfloor$$

errors. With $d_{\min}=4$, one bit error can be corrected and up to three detected. A commonly cited MERFISH design with 16 bits, weight 4, and Hamming distance 4 supports 140 codewords. Because molecules with ambiguous or non-matching barcodes are discarded, error-robust barcoding also provides an estimate of the false-positive rate (via unused or "blank" barcodes).

**Example**

A toy error-correcting decoder with four genes, 8-bit constant-weight codes, and a pairwise Hamming distance of 4. A single missed bit in gene A's signal is still decoded as gene A.

```python
codebook = {
    "geneA": "11110000",
    "geneB": "11001100",
    "geneC": "10101010",
    "geneD": "10010110",
}

def hamming(a, b):
    return sum(x != y for x, y in zip(a, b))

observed = "11100000"          # gene A with the fourth bit missed
ranked = sorted((hamming(observed, code), gene) for gene, code in codebook.items())
print(ranked)
print("assigned:", ranked[0][1] if ranked[0][0] < ranked[1][0] else "ambiguous")
```

**Output**

```text
[(1, 'geneA'), (3, 'geneB'), (3, 'geneC'), (5, 'geneD')]
assigned: geneA
```

The correct codeword is uniquely closest (distance 1 versus at least 3 for the others), so the decoder recovers gene A. With two simultaneous bit errors, the distances can tie, and the molecule would be rejected as ambiguous.

#### Optical Limits and Crowding

The diffraction limit sets the smallest resolvable distance:

$$d=\frac{\lambda}{2\,\mathrm{NA}}$$

For emission near 580 nm and an objective with numerical aperture 1.4, $d\approx207$ nm. If two mRNA molecules sit closer than this, they merge into one spot and their barcodes overlap, producing decoding errors. This **optical crowding** limits how many bright signals can be imaged per round. Mitigation strategies include:

- Using fewer simultaneous "on" bits per round or smaller panels for abundant genes.
- Super-resolution or pseudocolor schemes (seqFISH+ distributes thousands of genes across many pseudocolor rounds so that roughly a few hundred genes appear per channel per round).
- **Expansion microscopy**, which physically enlarges the sample in a hydrogel to separate molecules.
- Sequential imaging of abundant genes separately from the multiplexed run.

#### Imaging Workflow

1. **Sample preparation.** Fixation (for example, paraformaldehyde), permeabilization, and sometimes clearing (removing lipids and proteins that scatter light) or embedding in a polyacrylamide gel to anchor RNA.
2. **Probe hybridization.** Encoding probes bind the RNA targets. In padlock workflows (ISS, Xenium), probes circularize on the target and are amplified by rolling-circle amplification into a bright DNA nanoball, which gives strong signal even in autofluorescent tissue.
3. **Cyclic readout.** Fluorescent readout probes are hybridized, imaged, and removed in rounds. Fiducial beads or cellular landmarks are used for image registration across rounds.
4. **Image processing.** Registration, background subtraction, deconvolution, spot detection, and decoding by comparing observed bit patterns with the codebook.
5. **Cell segmentation and assignment.** Molecules are assigned to cells (see below).

#### Decoding Quality and Estimated False Discovery

Imaging panels include **negative controls** (probes or codewords with no target in the tissue) that estimate the false-positive rate. If target features have mean count $\bar{n}_{\text{target}}$ and negative-control features have mean count $\bar{n}_{\text{neg}}$ per feature, the estimated fraction of target calls that are false is:

$$\widehat{\text{FDR}}\approx\frac{\bar{n}_{\text{neg}}}{\bar{n}_{\text{target}}}$$

This estimate assumes target and control features have similar false-call propensities, which is an approximation.

Platforms also assign per-transcript quality scores (Xenium uses a Phred-like Q-score, and a threshold near 20 is commonly applied to retain high-confidence transcripts, though settings vary by version).

**Example**

```python
n_target_features = 1000
n_negative_features = 100
total_target_counts = 5_000_000
total_negative_counts = 2_000

mean_target = total_target_counts / n_target_features    # 5000
mean_negative = total_negative_counts / n_negative_features  # 20
print("estimated false fraction:", mean_negative / mean_target)
```

**Output**

```text
estimated false fraction: 0.004
```

About 0.4% of target calls are expected to be false in this example.

### Experimental Design

- **Biological replication.** Spatial datasets often contain thousands of spots or hundreds of thousands of cells from one section, but the biological replicate is the animal, donor, or independent tissue block. Treat spots or cells within a section as correlated observations.
- **Slide and batch layout.** Visium slides hold multiple capture areas, and imaging runs process multiple sections. Distribute conditions across slides and runs. A design where all controls are on one slide and all treated samples on another confounds condition with batch.
- **Section orientation and region.** For tissues with strong anatomical axes (brain, intestine, embryo), standardize cutting plane and region so that sections are comparable.
- **Serial sections.** Consecutive sections support 3D reconstruction and allow different assays (spatial, H&E, protein staining, single-nucleus) to be aligned on adjacent slices.
- **Panel design (imaging).** Include marker genes for expected cell types, genes of biological interest, and a balance of highly and lowly expressed genes. Highly expressed genes cause optical crowding and may need separate treatment. Custom add-on probes may be available.
- **Matched single-cell reference.** For deconvolution and annotation, a single-cell or single-nucleus reference from the same tissue and species improves results. Nuclei-based and whole-cell references differ in composition and in intronic content.
- **Positive and negative controls.** Use tissue with known spatial patterns (for example, mouse brain sections) as a technical control, and include negative-control probes or reagents.
- **Image-based quality markers.** Record tissue thickness, section folds, tears, and bubbles, because these produce local artifacts.

### Computational Analysis Workflow

```mermaid
flowchart TD
    A["Tissue section on slide or imaging chip"] --> B{"Platform class"}
    B -->|Sequencing-based| C["Alignment and counting: Space Ranger, STARsolo"]
    B -->|Imaging-based| D["Image processing: registration, spot detection, decoding"]
    C --> E["Spot or bin by gene matrix, coordinates, histology image"]
    D --> F["Molecule table with gene identity and x, y, z"]
    F --> G["Cell segmentation: nuclei plus expansion, membrane, or transcript-based"]
    G --> H["Cell by gene matrix with cell boundaries and coordinates"]
    E --> I["Quality control and filtering"]
    H --> I
    I --> J["Normalization and feature selection"]
    J --> K["Dimensionality reduction and spatially aware clustering"]
    K --> L["Spatial domains and annotation"]
    L --> M["Spatially variable genes and spatial statistics"]
    L --> N["Deconvolution or label transfer from scRNA-seq reference"]
    N --> O["Neighborhood, niche, and cell-cell communication analysis"]
    M --> P["Multi-sample alignment, integration, and 3D reconstruction"]
    O --> P
    P --> Q["Orthogonal validation: RNAscope, IF, perturbation"]
```

### Cell Segmentation and Transcript Assignment

For imaging-based data and high-resolution capture data, cells must be defined from images and transcript positions.

| Approach | Description | Examples |
| --- | --- | --- |
| Nuclear segmentation plus expansion | Segment nuclei from DAPI, then expand outward by a fixed distance or until neighboring regions meet | Default in several vendor pipelines, simple but ignores true cell shape |
| Membrane or cytoplasm-stain segmentation | Use membrane or cell-body stain channels | Vendor multimodal staining workflows, Cellpose, Mesmer |
| Deep-learning generalist segmenters | Pretrained neural networks segment cells from fluorescence or H&E | Cellpose, StarDist, Mesmer |
| Transcript-based segmentation | Use molecular positions and gene identities to model cell boundaries, optionally with a nuclear prior | Baysor, Proseg, BIDCell, Segger |
| Bin-to-cell conversion (Visium HD) | Combine 2 µm bins with H&E-derived nuclear masks to assign bins to cells | bin2cell and related approaches |

Segmentation errors propagate into every downstream analysis. Typical failure modes are:

- **Transcript spillover.** Molecules from a neighbor are assigned to the wrong cell, creating false co-expression (for example, an epithelial gene appearing in neighboring immune cells).
- **Over- and under-segmentation.** Cells split or merged, giving wrong cell counts and sizes.
- **Out-of-plane signal.** In a thick section, cells above and below the focal plane overlap in 2D projections.

Mitigations include visual inspection of segmentation overlays, comparing methods, computational correction of contamination (for example, ResolVI and related contamination-aware models), filtering of implausible marker co-expression, and using tissue-specific segmentation parameters. Whether one segmentation method is best across tissues is not established, and performance depends on the tissue and imaging quality [Inference].

### Quality Control

| Metric | Applies to | What it indicates |
| --- | --- | --- |
| Total counts and detected genes per spot or cell | Both | Low values: poor capture, empty or damaged region. Very high values: multiple cells or segmentation merges |
| Fraction of mitochondrial counts | Capture-based, whole-transcriptome | High values suggest stressed or damaged cells, with tissue-dependent baselines |
| Tissue detection and in-tissue spots | Capture-based | Spots outside tissue or in folds and bubbles should be excluded |
| Spatial distribution of total counts | Both | Smooth gradients, edge effects, or stripes indicate technical artifacts (permeabilization, flow, bubbles) |
| Negative-control probe counts and transcript Q-score | Imaging-based | Estimates the false-positive rate |
| Decoding efficiency and fraction of unassigned transcripts | Imaging-based | Quality of image registration and decoding |
| Cell area and transcripts per cell distributions | Imaging-based | Segmentation quality and detection depth |
| Section integrity | Both | Tears, folds, and out-of-focus regions |
| Replicate concordance | Both | Pseudobulk correlation between adjacent sections or replicates |

Use data-adaptive thresholds (for example, median absolute deviation) per sample, and always plot QC metrics on the tissue, because spatially structured low counts often reflect real tissue features (for example, a region of low cellularity or fibrous tissue) and should not be removed automatically.

### Normalization and Feature Selection

Standard single-cell normalization divides each spot or cell by its total counts. This assumption is problematic in spatial data because the total count of a spot often reflects tissue properties, such as local cell density, cell size, and RNA content, and not only technical depth. Normalizing it away can remove true biological structure. A commonly used baseline is:

$$\tilde{x}_{sg}=\ln\!\left(1+\frac{x_{sg}}{n_s}\cdot c\right)$$

Here $n_s$ is the total count of spot or cell $s$ and $c$ is a scale factor, with options below.

| Method | Idea | Caveat |
| --- | --- | --- |
| Library-size normalization with log transform | Simple baseline | Can erase density-driven biology and distort low counts |
| SCTransform and Pearson residuals | Regularized negative binomial regression on depth | Residuals depend on the model, check that the depth covariate is not capturing biology |
| scran pooling-based size factors | Deconvolution of pooled size factors | Assumes most genes are not differentially expressed |
| Latent-variable models (for example, scVI-family, STAGATE, GraphST embeddings) | Learn a representation on raw counts | Model-dependent and requires training |
| No depth normalization for targeted panels | Counts reflect probe-based detection | Needs checks on whether cell size drives counts |

Feature selection often uses highly variable genes, but **spatially variable genes** (below) can serve as an alternative feature set for spatial domain detection. For small imaging panels (hundreds of genes) all genes are typically kept.

### Spatial Domains and Clustering

Standard graph-based clustering of expression ignores spatial information. **Spatially aware** methods incorporate neighbor information so that adjacent spots are encouraged to belong to the same domain.

| Method | Approach |
| --- | --- |
| BayesSpace | Bayesian model with a Potts prior encouraging neighbor label agreement, can enhance resolution for hexagonal arrays |
| SpaGCN | Graph convolutional network integrating expression, spatial position, and histology |
| STAGATE | Graph attention autoencoder over a spatial neighbor graph |
| GraphST | Graph self-supervised contrastive learning, supports integration and deconvolution |
| BANKSY | Augments each cell's expression with neighbor mean and gradient features, then clusters |
| SpatialPCA | Spatially aware dimension reduction |
| SEDR | Autoencoder with graph neural network embedding |
| Giotto HMRF | Hidden Markov random field |
| CellCharter, NicheCompass, MENDER | Neighborhood-composition-based niche detection |

The Potts prior used by several Bayesian methods is:

$$P(\mathbf{z})\propto\exp\!\left(\frac{\gamma}{|\mathcal{N}|}\sum_{i\sim j}\mathbb{1}[z_i=z_j]\right)$$

Here $z_i$ is the domain label of spot $i$, $i\sim j$ denotes neighboring spots, and $\gamma$ controls smoothing strength. Higher $\gamma$ yields spatially smoother domains but can blur thin or small structures.

Domain labels are evaluated against known anatomy (for example, the Allen Brain atlas), manual pathologist annotation, or metrics such as adjusted Rand index (ARI) and normalized mutual information (NMI) when ground truth exists. The number of domains is a free parameter in many methods, so stability analysis and biological interpretation matter.

### Spatially Variable Genes and Spatial Statistics

A **spatially variable gene (SVG)** has expression that depends on location more than expected under random spatial arrangement of the same values.

#### Moran's I

**Moran's I** measures global spatial autocorrelation for gene expression $x$ across $N$ locations with spatial weights $w_{ij}$:

$$I=\frac{N}{W}\cdot\frac{\sum_{i}\sum_{j}w_{ij}(x_i-\bar{x})(x_j-\bar{x})}{\sum_{i}(x_i-\bar{x})^{2}},\qquad W=\sum_{i}\sum_{j}w_{ij}$$

Under no spatial autocorrelation, $E[I]=-1/(N-1)$. Values near $+1$ indicate similar neighbors (clustering), and values near $-1$ indicate dissimilarity (checkerboard). **Geary's C** is a complementary statistic that is more sensitive to local differences:

$$C=\frac{(N-1)\sum_{i}\sum_{j}w_{ij}(x_i-x_j)^{2}}{2W\sum_{i}(x_i-\bar{x})^{2}}$$

**Example**

A one-dimensional chain of five locations where expression is low in the first two and high in the last three:

```python
import numpy as np

x = np.array([1, 1, 5, 5, 5], dtype=float)
N = len(x)
W = np.zeros((N, N))
for i in range(N - 1):
    W[i, i + 1] = W[i + 1, i] = 1.0      # adjacent positions are neighbors

z = x - x.mean()
I = (N / W.sum()) * (z @ W @ z) / (z @ z)
print(round(I, 4), round(-1 / (N - 1), 4))
```

**Output**

```text
0.4583 0.25
```

The printed expected value shows as `-0.25` in full precision. The observed $I=0.4583$ is well above the expected $-0.25$, indicating positive spatial autocorrelation, which matches the contiguous low and high blocks. In real data, significance is assessed by permutation or an analytical approximation, and many genes are tested, so false discovery rate control is applied.

#### Gaussian-Process Models

SpatialDE models each gene as a Gaussian process with a spatial covariance:

$$\mathbf{y}_g\sim\mathcal{N}\!\left(\boldsymbol{\mu},\ \sigma_s^{2}K_{\ell}+\sigma_n^{2}I\right),\qquad (K_\ell)_{ij}=\exp\!\left(-\frac{\lVert\mathbf{s}_i-\mathbf{s}_j\rVert^{2}}{2\ell^{2}}\right)$$

Here $\ell$ is the length scale, $\sigma_s^2$ is the spatial variance, and $\sigma_n^2$ is the noise variance. The **fraction of spatial variance** is:

$$\text{FSV}=\frac{\sigma_s^{2}}{\sigma_s^{2}+\sigma_n^{2}}$$

| Tool | Approach |
| --- | --- |
| SpatialDE | Gaussian process with a squared-exponential kernel |
| SPARK / SPARK-X | Generalized linear spatial models, SPARK-X scales to large data with covariance tests |
| nnSVG | Nearest-neighbor Gaussian processes, scalable |
| Moran's I, Geary's C (Squidpy, Seurat, Voyager) | Simple autocorrelation, fast |
| Hotspot, trendsceek, SOMDE, SpaGFT | Other approaches |

An SVG indicates spatial structure but not necessarily a distinct biological process. Genes with simple tissue-density or cell-type-composition dependence can score as spatially variable. Conditioning on domain or cell type separates gradients within a cell type from composition effects.

### Deconvolution and Reference Mapping

For multi-cell spots, deconvolution estimates cell-type proportions per spot using a reference single-cell dataset.

| Tool | Approach |
| --- | --- |
| RCTD | Poisson-lognormal model, supports doublet and full modes, platform-effect adjustment |
| cell2location | Hierarchical Bayesian model, estimates absolute abundance with reference signatures from negative binomial regression |
| SPOTlight | Non-negative matrix factorization with seeded topics |
| Stereoscope | Negative binomial model, probabilistic |
| DestVI | Variational model that also captures continuous within-cell-type states |
| CARD | Spatially informed, non-negative matrix factorization with spatial correlation |
| Tangram | Maps single cells onto spatial positions by optimizing agreement of gene expression, also imputes unmeasured genes |
| STdeconvolve | Reference-free, topic modeling |

**Example**

A noise-free toy deconvolution with three cell types and five marker or shared genes using non-negative least squares. In real data, the model must handle noise, differing depths, and platform effects.

```python
import numpy as np
from scipy.optimize import nnls

# Signature matrix: rows = genes, columns = cell types A, B, C
S = np.array([
    [10, 0, 0],   # gene 1: marker of A
    [0, 8, 0],    # gene 2: marker of B
    [0, 0, 6],    # gene 3: marker of C
    [5, 5, 0],    # gene 4: shared by A and B
    [2, 2, 2],    # gene 5: ubiquitous
], dtype=float)

true_props = np.array([0.5, 0.3, 0.2])
spot = S @ true_props                    # expected spot expression

coef, residual = nnls(S, spot)
print(np.round(coef / coef.sum(), 3))
```

**Output**

```text
[0.5 0.3 0.2]
```

Because the toy data contain no noise and the signature matrix has full column rank, the proportions are recovered exactly. Real signatures are collinear and noisy, which is why probabilistic models and careful reference selection are important.

Practical considerations include the quality and annotation resolution of the reference, mismatch between nuclei-based and whole-cell references, rare cell types being under-detected, and the effect of platform-specific capture biases. Validation uses marker-gene maps, orthogonal staining, or simulated spots built from single-cell data.

### Cell–Cell Communication and Niche Analysis

#### Neighborhood Enrichment

For cell types $a$ and $b$, count how often cells of type $a$ are neighbors of type $b$ within a neighborhood graph. Compare to a null distribution obtained by permuting cell-type labels over locations:

$$z_{ab}=\frac{O_{ab}-\mu_{ab}^{\text{perm}}}{\sigma_{ab}^{\text{perm}}}$$

Here $O_{ab}$ is the observed neighbor count, and $\mu^{\text{perm}}_{ab}$ and $\sigma^{\text{perm}}_{ab}$ are the mean and standard deviation under permutation. Positive $z$ indicates co-localization, and negative $z$ indicates avoidance. This test depends strongly on how the neighborhood graph is defined (k nearest neighbors versus fixed radius) and on global cell-type abundance.

#### Co-occurrence and Point-Pattern Statistics

Co-occurrence scores evaluate the probability of finding cell type $b$ at distance $r$ from type $a$ relative to its baseline abundance. Ripley's functions test clustering or dispersion of one cell type over a range of radii. Tools include Squidpy, spatstat (R), and Giotto.

#### Ligand–Receptor Analysis with Distance

A basic spatial ligand–receptor score for sender $i$ expressing ligand $L$ and receiver $j$ expressing receptor $R$ is:

$$S_{ij}^{LR}=w(d_{ij})\,x_{iL}\,x_{jR}$$

Here $w(d_{ij})$ decays with distance, so that only nearby cells contribute. More advanced methods incorporate competition between ligands for receptors and signal diffusion (COMMOT uses collective optimal transport with a distance constraint). Other tools include CellChat v2 (spatial mode), stLearn, NICHES, SpaOTsc, Squidpy ligand–receptor analysis, CellPhoneDB, and NicheNet-based extensions.

Co-expression of a ligand and receptor on neighboring cells is suggestive of signaling but does not demonstrate it, because protein levels, post-translational processing, extracellular matrix, and diffusion all intervene [Inference].

#### Niches

A **niche** is a recurring local microenvironment defined by cell-type composition and expression. Niche methods compute each cell's neighborhood composition vector (the fraction of each cell type within a radius), then cluster these vectors across the tissue. Differences between conditions can then be expressed as changes in niche abundance or niche-specific expression.

### Multi-Sample Analysis

| Task | Methods |
| --- | --- |
| Aligning serial sections (2D registration) | PASTE and PASTE2 (optimal transport), STalign, SLAT, Moscot |
| 3D reconstruction | PASTE-based stacking, STitch3D, STAligner |
| Integration across batches | Harmony, GraphST, STAligner, SpaMosaic, scVI-family models |
| Reference mapping | Seurat label transfer, Tangram, scArches-based approaches |
| Histology-guided enhancement | BayesSpace enhanced resolution, XFuse, iStar, TESLA predict expression at finer resolution from H&E |

Integration across samples must preserve true spatial differences (for example, a tumor region that exists in one sample but not another) and not only remove batch effects. When condition is perfectly confounded with batch, no method can separate them.

### Differential Expression and Statistical Inference

Treating every spot or cell as an independent observation inflates false positives because:

- Cells from one section share the same tissue, donor, and processing.
- Neighboring locations are spatially correlated, so the effective sample size is smaller than the number of spots.
- Spots mix cell types, so composition differences look like expression differences.

Recommended strategies include:

- **Pseudobulk by region and sample.** Sum counts across spots or cells of a given region or cell type within each biological sample, then apply DESeq2, edgeR, or limma-voom with donors or samples as replicates.
- **Mixed models.** Include sample-level random effects (for example, with glmmTMB or dream) and spatial covariates.
- **Cell-type-aware spatial DE.** C-SIDE (within the RCTD framework) and niche-DE test expression differences within a cell type as a function of position or neighbors.
- **Spatial regression and smooth functions.** Generalized additive models with spatial smooths, or spatial GLMMs.
- **Multiple testing.** Control the false discovery rate across genes, regions, and contrasts.

Clusters or domains defined from the expression data and then tested for differential expression on the same data produce inflated p-values ("double dipping"), so p-values from such tests are descriptive for marker ranking only.

### Worked Examples

#### Scanpy and Squidpy for Visium Data

Function names and defaults vary across package versions, and some functions need optional dependencies (for example, Leiden clustering needs `igraph` or `leidenalg`).

```python
import numpy as np
import scanpy as sc
import squidpy as sq

adata = sc.read_visium("spaceranger_out/")       # expects a 'spatial' directory
adata.var_names_make_unique()

# QC
adata.var["mt"] = adata.var_names.str.startswith("MT-")   # "mt-" for mouse
sc.pp.calculate_qc_metrics(adata, qc_vars=["mt"], inplace=True)
sc.pp.filter_genes(adata, min_cells=10)
adata = adata[adata.obs["total_counts"] > 500].copy()     # threshold is dataset dependent

# Preserve counts, normalize, select features
adata.layers["counts"] = adata.X.copy()
sc.pp.normalize_total(adata, target_sum=1e4)
sc.pp.log1p(adata)
sc.pp.highly_variable_genes(adata, n_top_genes=2000)

# Embedding and clustering
sc.pp.pca(adata, n_comps=30)
sc.pp.neighbors(adata)
sc.tl.leiden(adata, resolution=0.6, flavor="igraph",
             n_iterations=2, directed=False)
sc.pl.spatial(adata, color=["leiden", "total_counts"])

# Spatial graph and statistics
sq.gr.spatial_neighbors(adata, coord_type="grid", n_neighs=6)   # hexagonal Visium layout
genes = adata.var_names[adata.var["highly_variable"]][:500]
sq.gr.spatial_autocorr(adata, mode="moran", genes=genes, n_perms=100, n_jobs=1)
print(adata.uns["moranI"].head())

sq.gr.nhood_enrichment(adata, cluster_key="leiden")
sq.pl.nhood_enrichment(adata, cluster_key="leiden")
```

The `adata.obsm["spatial"]` array holds the spot coordinates, and `adata.uns["spatial"]` stores the images and scale factors.

#### Seurat for Spatial Data

```r
library(Seurat)

obj <- Load10X_Spatial("spaceranger_out/outs/")
obj <- SCTransform(obj, assay = "Spatial", verbose = FALSE)
obj <- RunPCA(obj)
obj <- FindNeighbors(obj, dims = 1:30)
obj <- FindClusters(obj, resolution = 0.6)
obj <- RunUMAP(obj, dims = 1:30)

SpatialDimPlot(obj, label = TRUE)
SpatialFeaturePlot(obj, features = c("GENE1", "GENE2"))

# Spatially variable features by Moran's I
obj <- FindSpatiallyVariableFeatures(obj, assay = "SCT",
                                     selection.method = "moransi",
                                     features = VariableFeatures(obj))
head(SpatiallyVariableFeatures(obj, selection.method = "moransi"))
```

Seurat's handling of Visium HD, Xenium, CosMx, and MERSCOPE objects differs by version, so consult the current documentation.

#### Imaging-Based Data with SpatialData

```python
import spatialdata as sd
from spatialdata_io import xenium
import scanpy as sc

sdata = xenium("xenium_output/")          # reads transcripts, cells, images, boundaries
sdata.write("xenium.zarr")                # scalable on-disk Zarr representation

adata = sdata.tables["table"]             # cell-by-gene AnnData; key may differ by version
sc.pp.calculate_qc_metrics(adata, percent_top=None, inplace=True)
adata = adata[adata.obs["total_counts"] >= 20].copy()   # panel- and tissue-dependent
sc.pp.normalize_total(adata)
sc.pp.log1p(adata)
sc.pp.pca(adata)
sc.pp.neighbors(adata)
sc.tl.leiden(adata, flavor="igraph", n_iterations=2, directed=False)
```

Interface details of `spatialdata` and its I/O packages evolve quickly, so verify function names for the installed version.

### Data Structures, Formats, and Software

| Item | Description |
| --- | --- |
| AnnData with `obsm["spatial"]` | Standard Python representation: matrix `X`, cell or spot metadata `obs`, coordinates in `obsm["spatial"]`, images in `uns["spatial"]` |
| SpatialData (scverse) | Container for images, labels (segmentation masks), points (transcripts), shapes, and tables, backed by Zarr |
| SpatialExperiment and SpatialFeatureExperiment (R) | Bioconductor classes, with the Voyager package for spatial statistics |
| Seurat spatial objects | Seurat v5 supports Visium, Visium HD, Xenium, CosMx, and MERSCOPE |
| OME-TIFF and OME-Zarr | Image formats with metadata, used for large microscopy images |
| Space Ranger output | `filtered_feature_bc_matrix.h5`, `spatial/tissue_positions.csv`, `scalefactors_json.json`, tissue images |
| Xenium output | Transcript table (Parquet or CSV), cell-feature matrix, cell and nucleus boundaries, morphology images |
| MERSCOPE output | `detected_transcripts.csv`, `cell_by_gene.csv`, `cell_metadata.csv`, mosaic images |
| CosMx output | Flat files with cell metadata, expression, transcript coordinates, and images |

| Software | Focus |
| --- | --- |
| Squidpy | Spatial graph analysis, neighborhood statistics, image features (scverse) |
| scanpy and scverse tools | Preprocessing and general analysis |
| Giotto | Spatial analysis suite in R, with Python interface |
| Seurat | Spatial clustering, integration, label transfer |
| stLearn | Histology-aware analysis and communication |
| cell2location, scvi-tools | Probabilistic deconvolution and models |
| Napari, Xenium Explorer, Vitessce, TissUUmaps | Interactive visualization of images and molecules |

Imaging datasets can reach millions of cells and billions of transcripts, so memory-efficient formats (Zarr, Parquet), chunked processing, and GPU-accelerated tools are common.

### Spatial Multi-Omics and Related Modalities

| Modality | Approach |
| --- | --- |
| Spatial chromatin accessibility | Spatial-ATAC-seq, DBiT-seq variants, Tn5 tagmentation in situ |
| Spatial histone modification profiling | Spatial CUT&Tag |
| Spatial RNA plus protein | Visium with antibody panels, DBiT-seq, SPOTS, Stereo-CITE, CosMx and Xenium with protein add-ons |
| Spatial proteomics | CODEX/PhenoCycler, imaging mass cytometry (IMC), MIBI, multiplexed immunofluorescence (not sequencing-based but complementary) |
| Spatial metabolomics | MALDI mass spectrometry imaging |
| Spatial long-read transcriptomics | Long-read sequencing of spatially barcoded cDNA for isoforms |
| Single-nucleus plus position | Slide-tags |
| Spatial perturbation screens | In vivo CRISPR perturbation with imaging or spatial readout (for example, Perturb-map, Perturb-FISH) |
| Expansion-based in situ sequencing | ExSeq, expansion plus FISH |

Joint profiling of the same section or adjacent sections allows linking regulatory state, RNA, and protein, but alignment across sections and differing resolutions are active technical challenges.

### Applications

| Field | Representative uses |
| --- | --- |
| Neuroscience | Cortical layers, cell-type atlases of brain regions (large MERFISH atlases of mouse brain), disease-associated glial states around plaques |
| Oncology | Tumor architecture, invasive fronts, immune infiltration, tertiary lymphoid structures, clonal regions with copy-number inference, resistance niches |
| Immunology | Lymphoid organ zonation, germinal centers, infection microenvironments |
| Developmental biology | Embryonic patterning, organogenesis, regeneration (embryo-scale Stereo-seq atlases, axolotl regeneration) |
| Pathology and clinical research | FFPE archives, biomarker discovery, histology-linked molecular phenotypes |
| Infectious disease | Host response around pathogen foci, dual host–pathogen profiling |
| Cardiovascular, kidney, liver, gut | Zonation and microenvironment atlases |
| Plant biology | Cell-type-resolved maps in plant tissues, with methods adapted for cell walls |
| Atlas consortia | Human Cell Atlas, HuBMAP, and brain-mapping consortia integrate spatial and dissociated data |

### Emerging Directions

- **Higher resolution and larger fields.** Visium HD, Stereo-seq, and Seq-Scope approach subcellular capture, and imaging platforms increase panel size toward whole transcriptome.
- **3D and thick tissue.** Serial section reconstruction, light-sheet and STARmap-based volumetric methods.
- **Foundation models for spatial data.** Pretrained transformers on spatial and single-cell data aim to learn niche-aware embeddings. Reported benchmarks show mixed gains over simpler baselines, and results depend on the task and evaluation [Inference].
- **Histology-to-expression prediction.** Deep learning models predict spatial expression from H&E images. Accuracy varies by gene and tissue, and predictions are best treated as supporting evidence.
- **Spatial multi-omics and perturbation.** Combining spatial context with epigenome, protein, and genetic perturbation.
- **Standardization.** Community efforts on metadata, benchmarking, and data formats (SpatialData, OME-NGFF).

### Common Pitfalls

1. **Treating spots or cells as independent replicates.** Spatial autocorrelation and shared sample origin inflate significance. Use sample-level inference.
2. **Interpreting spot expression as single-cell expression.** Spots mix cells, so cell-type composition can mimic expression changes.
3. **Library-size normalization that removes biology.** Total counts can reflect cell density.
4. **Segmentation errors.** Spillover creates false co-expression. Inspect overlays and use contamination-aware methods.
5. **Ignoring lateral diffusion.** Over-permeabilization blurs signal, and diffusion near tissue edges causes counts outside the tissue.
6. **Confounding batch and condition.** Slides and imaging runs carry technical effects, so balance conditions across them.
7. **Panel bias in imaging data.** Targeted panels are designed around known markers, which limits discovery and biases clustering toward the chosen genes.
8. **Over-interpreting spatial clusters.** The number of domains is a parameter, and domain boundaries from smoothing methods may reflect the prior more than tissue structure.
9. **Using neighborhood statistics without checking graph definition.** Results change with $k$, radius, and tissue density.
10. **Treating ligand–receptor co-localization as proof of signaling.**
11. **Mismatched references in deconvolution.** Wrong species, tissue, disease state, or nuclei-versus-cell mismatch produces confident but incorrect proportions.
12. **Tissue artifacts.** Folds, tears, bubbles, and thickness variations create spatial patterns unrelated to biology.
13. **Platform comparison pitfalls.** Differences in gene panels, detection efficiency, and resolution make cross-platform comparisons non-trivial, so benchmark on matched samples where possible.
14. **Ignoring coordinate systems and scale factors.** Pixel, micrometer, and array coordinates differ between platforms, and mixing them breaks distance-based analyses.
15. **Reporting only visual impressions.** Spatial plots are persuasive but subjective, so support claims with statistics and orthogonal validation.

### Best Practices

- Choose the platform from the question: whole-transcriptome discovery with multicellular spots (Visium), near-cellular whole-transcriptome (Visium HD, Stereo-seq, Slide-seq), subcellular targeted detection (MERFISH, Xenium, CosMx), or region-focused profiling (GeoMx).
- Design for biological replicates, balance conditions across slides and runs, and use serial sections for validation and multi-assay integration.
- Assess RNA quality, optimize permeabilization (capture-based), and design panels around cell types and biology of interest (imaging-based).
- Retain raw counts, transcript tables, images, and segmentation masks, and record coordinate systems and scale factors.
- Inspect QC on the tissue and use data-adaptive thresholds.
- Validate segmentation visually, and consider more than one segmentation approach for key conclusions.
- Prefer spatially aware methods for domain detection, but check domains against histology and known anatomy.
- Use pseudobulk or mixed-model inference with biological samples as the replication unit.
- Validate key spatial findings with orthogonal assays such as RNAscope, immunofluorescence, or perturbation.
- Use versioned, containerized workflows (Nextflow, Snakemake) and open formats (SpatialData, AnnData, OME-Zarr), and deposit raw and processed data with full metadata.

**Key Points**

- Spatial transcriptomics links gene expression to tissue coordinates through sequencing-based barcoded capture, imaging-based in situ detection, or region-selection approaches.
- Capture-based methods cover the whole transcriptome at spot-to-subcellular scale, while imaging methods detect individual molecules in targeted panels (and very large panels in research settings).
- Spot-based data are mixtures of cells and need deconvolution. Imaging data need accurate segmentation, and decoding quality is estimated with error-robust barcodes and negative controls.
- Spatial autocorrelation means that analyses must account for dependence. Moran's I, Gaussian-process models, and neighborhood statistics describe spatial structure, while sample-level pseudobulk or mixed models support valid comparisons between conditions.
- Normalization, segmentation, reference choice, and batch design strongly affect conclusions, and spatial maps, domains, and communication results are hypotheses requiring orthogonal validation.

**Related Topics**

- Single-cell RNA sequencing and cell type annotation
- Bulk RNA-seq and differential expression
- Multiplexed imaging and spatial proteomics (CODEX, IMC, MIBI)
- In situ hybridization and fluorescence microscopy (smFISH, RNAscope)
- Cell segmentation with deep learning (Cellpose, StarDist, Mesmer)
- Optimal transport and image registration for section alignment
- Graph neural networks and spatial embedding methods
- Gaussian processes and spatial statistics (Moran's I, Ripley's K, kriging)
- Cell–cell communication inference and ligand–receptor databases
- Tumor microenvironment and digital pathology
- Single-cell ATAC-seq and spatial epigenomics
- Developmental atlases and the Human Cell Atlas
- Expansion microscopy and super-resolution imaging
- Foundation models for single-cell and spatial omics
- Reproducible workflows and FAIR data standards (SpatialData, OME-NGFF)