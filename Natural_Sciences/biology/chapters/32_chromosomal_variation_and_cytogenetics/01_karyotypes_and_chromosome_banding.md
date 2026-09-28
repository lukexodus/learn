## Karyotypes and Chromosome Banding

### Overview

A karyotype is the complete set of chromosomes of an individual or species, arranged and photographed (or digitally imaged) in a standardized format by size, centromere position, and banding pattern. Chromosome banding refers to differential staining techniques that produce a reproducible pattern of light and dark bands along each chromosome, enabling unambiguous identification of individual chromosomes and detection of structural abnormalities.

### Key Points

- A **karyogram** is the visual, ordered display of a karyotype (chromosomes arranged in homologous pairs, typically ordered by descending size).
- Standard human karyotype: **46 chromosomes** (22 autosomal pairs + 1 pair of sex chromosomes: XX or XY).
- Chromosome banding techniques allow identification of each chromosome individually and detection of deletions, duplications, translocations, and inversions.
- The most common banding method is **G-banding (Giemsa banding)**.
- Karyotype nomenclature follows the **International System for Human Cytogenomic Nomenclature (ISCN)**. [Unverified — exact current edition/version details not confirmed]

### Preparing a Karyotype

```mermaid
flowchart TD
    A["Collect Sample<br/>(blood lymphocytes, amniocytes, bone marrow)"] --> B["Culture Cells<br/>(stimulate division, e.g., PHA for lymphocytes)"]
    B --> C["Arrest Cells in Metaphase<br/>(colchicine/colcemid treatment)"]
    C --> D["Hypotonic Treatment<br/>(swell cells, spread chromosomes)"]
    D --> E["Fix and Spread on Slide"]
    E --> F["Stain<br/>(G-banding, Giemsa)"]
    F --> G["Microscopy & Imaging"]
    G --> H["Digitally Arrange into Karyogram<br/>(pair, order by size/banding)"]
    H --> I["Cytogenetic Analysis & Reporting"]
```

**Why Metaphase?**

Chromosomes are only visible as discrete, condensed structures during mitotic metaphase (or comparable stages), when DNA is maximally compacted. Interphase chromatin is too decondensed and diffuse for individual chromosome visualization.

### Chromosome Banding Techniques

| Technique | Stain/Method | Banding Pattern Produced |
| --- | --- | --- |
| **G-banding** | Giemsa stain after trypsin digestion | Alternating dark (AT-rich, gene-poor) and light (GC-rich, gene-rich) bands; most widely used routine method |
| **Q-banding** | Quinacrine fluorescent stain | Similar pattern to G-banding, visualized under UV fluorescence |
| **R-banding** | Reverse banding (heat treatment before Giemsa) | Reverse pattern relative to G-banding (dark/light reversed); useful for terminal regions |
| **C-banding** | Stains constitutive heterochromatin | Highlights centromeric and other heterochromatic regions |
| **NOR-staining** | Silver staining (Ag-NOR) | Stains nucleolar organizer regions (rRNA gene clusters) |
| **High-resolution banding** | Synchronized cultures arrested in prophase/prometaphase | Greater band number/detail than standard metaphase banding |

**G-banding Mechanism**

G-banding involves mild trypsin digestion of chromosomal proteins followed by Giemsa staining. Dark G-bands correspond to regions of condensed chromatin that are relatively **AT-rich, gene-poor, and late-replicating**; light G-bands (R-bands under reverse staining) correspond to **GC-rich, gene-dense, early-replicating** euchromatin. [Inference — the AT/GC and gene density correlations are well-established general trends, though not absolute at every band]

### Karyotype Nomenclature (ISCN)

Chromosomal regions are described using a standardized notation:

$$\text{Chromosome}\ p/q \ \text{arm} - \text{region} - \text{band}$$

- **p arm**: short arm (from French *petit*).
- **q arm**: long arm.
- Regions and bands are numbered sequentially outward from the centromere (e.g., **7q22** = chromosome 7, long arm, region 2, band 2).

**Example karyotype notations:**

| Notation | Meaning |
| --- | --- |
| 46,XX | Normal female karyotype |
| 46,XY | Normal male karyotype |
| 47,XX,+21 | Female with trisomy 21 (Down syndrome) |
| 45,X | Female with monosomy X (Turner syndrome) |
| 46,XY,del(5p) | Male with a deletion on the short arm of chromosome 5 (cri-du-chat syndrome) |
| 46,XX,t(9;22)(q34;q11) | Female with a reciprocal translocation between chromosomes 9 and 22 (Philadelphia chromosome, associated with CML) |

### Chromosome Morphology and Classification

Chromosomes are classified by **centromere position**, which determines the relative lengths of the p and q arms:

| Type | Centromere Position | Arm Ratio |
| --- | --- | --- |
| Metacentric | Central | p ≈ q |
| Submetacentric | Off-center | p noticeably shorter than q |
| Acrocentric | Near one end | p arm very short (often contains satellite/NOR) |
| Telocentric | At the very end | No visible p arm [Unverified — not typically found in normal human chromosomes] |

Human acrocentric chromosomes (13, 14, 15, 21, 22) carry **satellite regions** on their short arms containing nucleolar organizer regions (rRNA gene clusters).

### Karyogram Layout (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="20" text-anchor="middle" font-size="15" font-weight="bold">Idealized Karyogram Layout (svg_diagram)</text>

<g transform="translate(60,40)">
<rect x="0" y="0" width="18" height="35" rx="8" fill="#888" />
<rect x="0" y="35" width="18" height="45" rx="8" fill="#ccc" />
<text x="9" y="95" font-size="11" text-anchor="middle">Chr 1</text>
<text x="9" y="108" font-size="9" text-anchor="middle" fill="#555">Metacentric</text>
</g>

<g transform="translate(160,40)">
<rect x="0" y="0" width="18" height="20" rx="8" fill="#888" />
<rect x="0" y="20" width="18" height="60" rx="8" fill="#ccc" />
<text x="9" y="95" font-size="11" text-anchor="middle">Chr 4</text>
<text x="9" y="108" font-size="9" text-anchor="middle" fill="#555">Submetacentric</text>
</g>

<g transform="translate(260,40)">
<circle cx="9" cy="5" r="4" fill="#666" />
<rect x="0" y="10" width="18" height="8" rx="4" fill="#888" />
<rect x="0" y="18" width="18" height="55" rx="8" fill="#ccc" />
<text x="9" y="95" font-size="11" text-anchor="middle">Chr 14</text>
<text x="9" y="108" font-size="9" text-anchor="middle" fill="#555">Acrocentric + satellite</text>
</g>

<g transform="translate(400,30)">
<rect x="0" y="0" width="24" height="10" fill="#eee" stroke="#333" />
<rect x="0" y="10" width="24" height="8" fill="#333" />
<rect x="0" y="18" width="24" height="12" fill="#eee" stroke="#333" />
<text x="35" y="10" font-size="10">p22 (light band)</text>
<text x="35" y="18" font-size="10">p21 (dark band)</text>
<line x1="12" y1="30" x2="12" y2="40" stroke="black" />
<circle cx="12" cy="45" r="5" fill="none" stroke="black" />
<text x="35" y="48" font-size="10">Centromere</text>
<rect x="0" y="55" width="24" height="14" fill="#eee" stroke="#333" />
<rect x="0" y="69" width="24" height="9" fill="#333" />
<text x="35" y="65" font-size="10">q21 (light band)</text>
<text x="35" y="76" font-size="10">q22 (dark band)</text>
</g>
</svg>

### Detectable Abnormalities

**Numerical Abnormalities (Aneuploidy)**

Karyotyping directly reveals gain or loss of whole chromosomes:

- **Trisomy 21** (Down syndrome): 47,XX/XY,+21
- **Trisomy 18** (Edwards syndrome): 47,XX/XY,+18
- **Trisomy 13** (Patau syndrome): 47,XX/XY,+13
- **Turner syndrome**: 45,X
- **Klinefelter syndrome**: 47,XXY

**Structural Abnormalities**

Visible with banding at sufficient resolution (typically detects rearrangements > 5-10 Mb; smaller changes require higher-resolution techniques):

| Abnormality | Description |
| --- | --- |
| Deletion (del) | Loss of a chromosomal segment |
| Duplication (dup) | Extra copy of a chromosomal segment |
| Translocation (t) | Segment transferred between non-homologous chromosomes (reciprocal or Robertsonian) |
| Inversion (inv) | Segment reversed in orientation within the same chromosome |
| Ring chromosome (r) | Chromosome forms a circular structure, typically with loss of terminal segments |
| Isochromosome (i) | Chromosome with mirror-image arms (loss of one arm, duplication of the other) |

### Complementary/Higher-Resolution Techniques

Standard banding has resolution limits (~5-10 Mb); smaller abnormalities require:

- **FISH (Fluorescence In Situ Hybridization):** Fluorescent probes bind specific sequences, detecting microdeletions/duplications and confirming translocations below standard karyotype resolution.
- **Chromosomal microarray (CMA)/array CGH:** Detects copy number variants genome-wide at much higher resolution than banding.
- **Spectral karyotyping (SKY)/multiplex FISH (M-FISH):** Applies differently colored fluorescent probes to each chromosome pair, useful for identifying complex or cryptic translocations.

### Clinical and Research Applications

- **Prenatal diagnosis:** Karyotyping of amniocytes (amniocentesis) or chorionic villi (CVS) to detect fetal chromosomal abnormalities.
- **Cancer cytogenetics:** Acquired chromosomal abnormalities (e.g., the Philadelphia chromosome in chronic myeloid leukemia) serve as diagnostic and prognostic markers.
- **Infertility/recurrent miscarriage evaluation:** Detecting balanced translocations or other structural variants in parents.
- **Species/evolutionary studies:** Comparative karyotyping to study chromosomal evolution and speciation.

### Conclusion

Karyotyping and chromosome banding remain foundational cytogenetic techniques, providing a whole-genome visual overview of chromosome number and gross structure. While largely complemented by higher-resolution molecular methods (FISH, microarray, sequencing) for detecting smaller-scale variants, karyotyping remains the standard first-line method for detecting aneuploidy and large structural rearrangements, and its standardized nomenclature underlies communication of cytogenetic findings across clinical and research settings.

**Related Topics**

- Aneuploidy and Non-Disjunction
- Structural Chromosomal Rearrangements (Translocations, Inversions)
- Fluorescence In Situ Hybridization (FISH)
- Chromosomal Microarray Analysis
- Prenatal Genetic Screening and Diagnosis
- Philadelphia Chromosome and Cancer Cytogenetics