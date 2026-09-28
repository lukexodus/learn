## Aneuploidy

### Overview

Aneuploidy is a numerical chromosomal abnormality in which an organism has one or more chromosomes added to or missing from its normal diploid chromosome complement, resulting in a chromosome number that is not an exact multiple of the haploid set. It is distinguished from **euploidy** (having a chromosome number that is an exact multiple of the haploid set, e.g., diploid, triploid, tetraploid) and represents one of the most common and clinically significant forms of chromosomal variation in humans.

### Key Points

- Aneuploidy most commonly arises from **non-disjunction**, the failure of chromosomes to separate properly during meiosis or mitosis.
- **Trisomy** (2n+1) refers to an extra copy of a single chromosome; **monosomy** (2n-1) refers to the loss of one copy.
- The vast majority of human aneuploidies are **lethal** during embryonic/fetal development; only a small subset are compatible with live birth.
- Risk of aneuploidy (particularly maternal meiotic non-disjunction) **increases significantly with maternal age**.
- Detected via karyotyping, FISH, chromosomal microarray, non-invasive prenatal testing (NIPT), or preimplantation genetic testing (PGT).

### Terminology

| Term | Chromosome Number | Description |
| --- | --- | --- |
| Euploid | Exact multiple of n | Normal diploid (2n), or polyploid (3n, 4n, etc.) |
| Aneuploid | Not an exact multiple of n | Abnormal number of one or more individual chromosomes |
| Trisomy | 2n+1 | Three copies of one chromosome |
| Monosomy | 2n-1 | One copy of one chromosome (the other is absent) |
| Nullisomy | 2n-2 | Both homologs of a chromosome pair absent (typically lethal) |
| Tetrasomy | 2n+2 | Four copies of one chromosome |
| Mosaicism | Variable | Two or more cell lines with different chromosome numbers within the same individual |

### Mechanism: Non-Disjunction

Non-disjunction is the failure of homologous chromosomes (meiosis I) or sister chromatids (meiosis II or mitosis) to separate properly during anaphase, resulting in both chromosomes/chromatids migrating to the same pole.

```mermaid
flowchart TD
    A["Normal Diploid Cell"] --> B{"Non-Disjunction Timing"}
    B -->|Meiosis I| C["Homologs fail to separate<br/>Both go to same pole"]
    B -->|Meiosis II| D["Sister chromatids fail to separate<br/>Both go to same pole"]
    B -->|Mitosis - post-fertilization| E["Somatic non-disjunction<br/>Produces mosaicism"]
    C --> F["Gametes: n+1 and n-1<br/>(all abnormal)"]
    D --> G["Gametes: n+1, n-1, n, n<br/>(half abnormal)"]
    E --> H["Individual has mixed<br/>normal/aneuploid cell lines"]
    F --> I["Fertilization → Trisomy or Monosomy zygote"]
    G --> I
```

**Meiosis I vs. Meiosis II Non-Disjunction**

- **Meiosis I non-disjunction:** Homologous chromosomes fail to separate; all four resulting gametes are abnormal (two n+1, two n-1).
- **Meiosis II non-disjunction:** Sister chromatids fail to separate; only two of the four resulting gametes are abnormal (one n+1, one n-1), while the other two are normal.

### Visualization: Non-Disjunction at Meiosis I (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="20" text-anchor="middle" font-size="15" font-weight="bold">Non-Disjunction at Meiosis I (svg_diagram)</text>

<text x="150" y="50" font-size="12" font-weight="bold" text-anchor="middle">Normal Segregation</text>

<circle cx="100" cy="90" r="8" fill="`#3366aa`" /><circle cx="120" cy="90" r="8" fill="`#3366aa`" />

<circle cx="180" cy="90" r="8" fill="`#cc8833`" /><circle cx="200" cy="90" r="8" fill="`#cc8833`" />

<line x1="150" y1="110" x2="150" y2="140" stroke="black" />

<text x="80" y="170" font-size="11">Gamete: 1 blue</text>

<text x="200" y="170" font-size="11">Gamete: 1 orange</text>

<circle cx="90" cy="185" r="7" fill="`#3366aa`" />

<circle cx="220" cy="185" r="7" fill="`#cc8833`" />

<text x="520" y="50" font-size="12" font-weight="bold" text-anchor="middle">Non-Disjunction (MI)</text>

<circle cx="470" cy="90" r="8" fill="`#3366aa`" /><circle cx="490" cy="90" r="8" fill="`#3366aa`" />

<circle cx="510" cy="90" r="8" fill="`#cc8833`" /><circle cx="530" cy="90" r="8" fill="`#cc8833`" />

<text x="480" y="130" font-size="10" fill="#555">Homologs fail to separate</text>

<text x="440" y="170" font-size="11">Gamete: n+1</text>

<text x="560" y="170" font-size="11">Gamete: n-1</text>

<circle cx="440" cy="190" r="7" fill="`#3366aa`" /><circle cx="460" cy="190" r="7" fill="`#3366aa`" /><circle cx="480" cy="190" r="7" fill="`#cc8833`" /><circle cx="500" cy="190" r="7" fill="`#cc8833`" />

<text x="600" y="192" font-size="11" fill="#555">(no chromosomes)</text>

</svg>

### Viable Human Aneuploidies

Most human aneuploidies are incompatible with survival to term; those compatible with live birth are generally limited to chromosomes with relatively low gene density or to sex chromosomes (which have dosage compensation mechanisms).

**Autosomal Trisomies**

| Condition | Karyotype | Key Features |
| --- | --- | --- |
| Down syndrome | 47,XX/XY,+21 | Intellectual disability, characteristic facial features, congenital heart defects; most common viable autosomal trisomy |
| Edwards syndrome | 47,XX/XY,+18 | Severe intellectual disability, organ malformations; low survival past infancy |
| Patau syndrome | 47,XX/XY,+13 | Severe developmental abnormalities; low survival past infancy |

**Sex Chromosome Aneuploidies**

| Condition | Karyotype | Key Features |
| --- | --- | --- |
| Turner syndrome | 45,X | Short stature, ovarian dysgenesis/infertility, webbed neck; the only viable human monosomy |
| Klinefelter syndrome | 47,XXY | Tall stature, reduced fertility, gynecomastia in some cases |
| Triple X syndrome | 47,XXX | Often mild or no distinctive phenotype; may have subtle learning differences |
| Jacobs syndrome (XYY) | 47,XYY | Often mild or no distinctive phenotype |

**Why Sex Chromosome Aneuploidies Are Better Tolerated**

Extra or missing X chromosomes are relatively well-tolerated due to **X-inactivation** (dosage compensation), which silences all but one X chromosome per cell regardless of total X count. The Y chromosome carries relatively few genes, so its gain/loss (within limits) has milder phenotypic consequences than comparable autosomal imbalances. [Inference — general principle well-supported, though specific severity gradients across conditions involve additional factors]

### Why Most Autosomal Aneuploidies Are Lethal

Autosomes lack a dosage-compensation mechanism analogous to X-inactivation. An extra or missing copy of an entire autosome disrupts the stoichiometric balance of thousands of genes simultaneously, particularly affecting genes encoding subunits of multi-protein complexes and genes with dosage-sensitive regulatory roles — producing a cumulative disruption typically incompatible with normal development. Chromosomes 13, 18, and 21 (viable trisomies) are among the smallest, least gene-dense human autosomes. [Inference — the correlation between chromosome/gene density and trisomy viability is a well-recognized pattern in human cytogenetics]

### Maternal Age Effect

The incidence of trisomy (particularly involving chromosome 21) rises sharply with increasing maternal age.

$$\text{Risk of Down syndrome (approximate)}: \quad
\begin{cases}
\text{age 25} & \approx 1/1250 \\
\text{age 35} & \approx 1/350 \\
\text{age 40} & \approx 1/100 \\
\text{age 45} & \approx 1/30
\end{cases}$$

[Unverified — specific risk figures vary somewhat by source/study and should be confirmed against current clinical references]

**Proposed Mechanism**

Human oocytes are arrested in meiotic prophase I from before birth until ovulation, sometimes for several decades. This prolonged arrest is hypothesized to increase susceptibility to degradation of meiotic cohesin proteins holding homologous chromosomes/sister chromatids together, increasing the likelihood of premature separation and non-disjunction with advancing maternal age. [Inference — this is a leading proposed mechanism in the reproductive biology literature, though the topic remains an area of ongoing research]

### Detection Methods

| Method | Timing | Invasiveness |
| --- | --- | --- |
| Non-invasive prenatal testing (NIPT) | Prenatal (maternal blood, cell-free fetal DNA) | Non-invasive; screening only |
| Amniocentesis | Prenatal (~15-20 weeks) | Invasive; diagnostic |
| Chorionic villus sampling (CVS) | Prenatal (~10-13 weeks) | Invasive; diagnostic |
| Preimplantation genetic testing (PGT-A) | Pre-implantation (IVF embryos) | Invasive (embryo biopsy); diagnostic |
| Postnatal karyotype/FISH | After birth | Blood draw |

### Aneuploidy in Cancer

Beyond constitutional (inherited/germline) aneuploidy, **somatic aneuploidy** is a near-universal feature of solid tumors, arising from **chromosomal instability (CIN)** — ongoing errors in mitotic chromosome segregation within cancer cells. This contributes to tumor heterogeneity and is an active area of cancer genomics research. [Inference — CIN as a hallmark of many cancers is well-established, though its precise causal role versus consequence in tumorigenesis remains actively debated]

### Conclusion

Aneuploidy — the gain or loss of individual chromosomes, most commonly through meiotic non-disjunction — represents one of the most significant categories of chromosomal abnormality in human reproduction and disease. While the majority of aneuploidies are incompatible with survival to term due to the cumulative dosage imbalance across many genes, a limited subset involving small autosomes or sex chromosomes (which benefit from dosage compensation) are compatible with live birth, and the risk of maternal meiotic non-disjunction rises significantly with advancing maternal age.

**Related Topics**

- Meiotic Non-Disjunction Mechanisms
- X-Inactivation and Dosage Compensation
- Down Syndrome and Trisomy 21
- Prenatal Screening and Diagnostic Testing (NIPT, CVS, Amniocentesis)
- Mosaicism and Post-Zygotic Chromosomal Errors
- Chromosomal Instability in Cancer