## Human Linkage Analysis

### Overview

Human linkage analysis is a family-based statistical method used to map genes underlying inherited traits or diseases by tracking the co-inheritance of genetic markers with a phenotype across pedigrees. Because controlled experimental crosses are not possible in humans, linkage analysis instead relies on naturally occurring families (pedigrees) with multiple affected and unaffected members, using observed recombination events between markers and the disease locus to estimate genetic distance.

### Key Points

- Linkage analysis tests whether a genetic marker and a trait/disease locus are inherited together more often than expected by chance, indicating physical proximity on a chromosome.
- The core statistical output is the **LOD (logarithm of odds) score**, which quantifies the strength of evidence for linkage at a given recombination fraction.
- Particularly powerful for **Mendelian (monogenic) disorders** with clear inheritance patterns (autosomal dominant, autosomal recessive, X-linked).
- Less powerful for **complex/polygenic traits**, where genome-wide association studies (GWAS) are generally preferred.
- Requires multi-generational pedigrees with genotyped and phenotyped individuals.

### Theoretical Basis: Recombination Fraction

The **recombination fraction (θ)** between a marker and a disease locus reflects their physical distance:

- $\theta = 0$: complete linkage (loci always co-inherited; likely very close together or identical).
- $\theta = 0.5$: no linkage (independent assortment; loci are unlinked or very far apart on the same chromosome).
- $0 < \theta < 0.5$: partial linkage, with $\theta$ approximating map distance in Morgans (1 Morgan = 100 cM, though the marker-distance relationship becomes non-linear at greater distances due to multiple crossovers).

### The LOD Score Method

Developed by Newton Morton in 1955, the LOD score method is the standard statistical framework for human linkage analysis.

$$Z(\theta) = \log_{10} \left( \frac{L(\theta)}{L(\theta = 0.5)} \right)$$

where $L(\theta)$ is the likelihood of the observed pedigree data (recombinant vs. non-recombinant offspring) given a specific recombination fraction $\theta$, and $L(\theta = 0.5)$ is the likelihood under the null hypothesis of no linkage.

**Interpretation Thresholds**

| LOD Score | Interpretation |
| --- | --- |
| $Z \geq 3.0$ | Significant evidence for linkage (odds of 1000:1 in favor) |
| $Z \leq -2.0$ | Significant evidence against linkage (linkage excluded) |
| $-2.0 < Z < 3.0$ | Inconclusive; more data needed |

The $Z \geq 3$ threshold, though a comparatively modest p-value in general statistics, is justified in human genetics by the **low prior probability** that any two randomly chosen loci are linked, given the number of chromosomes and the low base rate of true linkage among tested marker-disease pairs.

**LOD Scores Across Multiple Families**

Because a single pedigree often has limited informative meioses, LOD scores are typically calculated at a range of θ values and **summed across multiple independent families**, since logarithms of independent likelihoods are additive:

$$Z_{\text{total}}(\theta) = \sum_{i=1}^{n} Z_i(\theta)$$

The maximum likelihood estimate of θ is the value that maximizes $Z_{\text{total}}(\theta)$.

### Workflow

```mermaid
flowchart TD
    A["Ascertain Pedigrees<br/>(families segregating the trait)"] --> B["Clinical Phenotyping<br/>(classify affected/unaffected)"]
    A --> C["Genotype Polymorphic Markers<br/>(microsatellites, SNPs) across family"]
    B --> D["Specify Genetic Model<br/>(mode of inheritance, penetrance, allele freq)"]
    C --> D
    D --> E["Calculate LOD Scores<br/>across range of theta values, per marker"]
    E --> F["Identify Marker(s) with Z >= 3"]
    F --> G["Estimate Genetic Interval<br/>via flanking marker LOD peaks"]
    G --> H["Positional Cloning /<br/>Candidate Gene Sequencing"]
```

### Step 1: Pedigree Ascertainment and Genetic Model Specification

Before analysis, an explicit genetic model must be defined, including:

- **Mode of inheritance:** autosomal dominant, autosomal recessive, or X-linked.
- **Disease allele frequency** in the population.
- **Penetrance:** the probability that a given genotype produces the phenotype (may be incomplete, i.e., <100%).
- **Phenocopy rate:** the rate at which the phenotype arises in individuals lacking the risk genotype (from environmental or other genetic causes).

**Two-point vs. Multipoint Analysis**

- **Two-point linkage analysis** tests linkage between the disease locus and a single marker at a time.
- **Multipoint linkage analysis** simultaneously uses information from multiple ordered markers, increasing statistical power and providing a more precise map position (analogous conceptually to three-point vs. two-point testcrosses).

### Parametric vs. Non-Parametric Linkage Analysis

| Type | Description | Best Suited For |
| --- | --- | --- |
| **Parametric (model-based) linkage** | Requires specifying the exact mode of inheritance, penetrance, and allele frequency in advance | Mendelian disorders with known/clear inheritance pattern |
| **Non-parametric linkage (NPL)** | Does not require specifying an inheritance model; tests for excess allele sharing among affected relatives (e.g., **affected sib-pair analysis**, identity-by-descent methods) | Complex traits with unclear or non-Mendelian inheritance |

**Affected Sib-Pair (ASP) Method**

A common non-parametric approach: examines whether affected siblings share marker alleles **identical by descent (IBD)** more often than the Mendelian expectation (25% share 0 alleles IBD, 50% share 1, 25% share 2, under no linkage). Excess sharing near a locus suggests linkage to a disease susceptibility gene.

### Visualization: Pedigree with Linked Marker

A pedigree showing co-segregation of a disease allele (filled symbols = affected) with a marker allele **(svg_diagram)**:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320">
<text x="300" y="20" text-anchor="middle" font-size="15" font-weight="bold">Pedigree: Marker-Disease Co-segregation (svg_diagram)</text>

<rect x="150" y="50" width="30" height="30" fill="black" />
<circle cx="280" cy="65" r="15" fill="white" stroke="black" stroke-width="2" />
<line x1="180" y1="65" x2="265" y2="65" stroke="black" stroke-width="1.5" />
<text x="120" y="70" font-size="11">I</text>
<text x="150" y="40" font-size="10" text-anchor="middle">A1/A2</text>
<text x="280" y="40" font-size="10" text-anchor="middle">A3/A4</text>
<line x1="220" y1="65" x2="220" y2="110" stroke="black" stroke-width="1.5" />
<line x1="140" y1="110" x2="300" y2="110" stroke="black" stroke-width="1.5" />

<rect x="100" y="110" width="30" height="30" fill="black" />
<circle cx="200" cy="125" r="15" fill="white" stroke="black" stroke-width="2" />
<rect x="270" y="110" width="30" height="30" fill="white" stroke="black" stroke-width="2" />
<text x="70" y="130" font-size="11">II</text>
<text x="115" y="100" font-size="10" text-anchor="middle">A1/A3</text>
<text x="285" y="100" font-size="10" text-anchor="middle">A2/A4</text>
<line x1="115" y1="140" x2="115" y2="180" stroke="black" stroke-width="1.5" />
<line x1="60" y1="180" x2="170" y2="180" stroke="black" stroke-width="1.5" />

<rect x="45" y="180" width="30" height="30" fill="black" />
<circle cx="120" cy="195" r="15" fill="white" stroke="black" stroke-width="2" />
<rect x="155" y="180" width="30" height="30" fill="black" />
<text x="15" y="200" font-size="11">III</text>
<text x="60" y="230" font-size="10" text-anchor="middle">A1/A3</text>
<text x="120" y="230" font-size="10" text-anchor="middle">A2/A3</text>
<text x="170" y="230" font-size="10" text-anchor="middle">A1/A3</text>

<text x="300" y="270" font-size="11" fill="#555">Filled = affected; Allele A1 (or A3) co-segregates with disease</text>

<text x="300" y="290" font-size="11" fill="#555">across generations → evidence for linkage</text>

</svg>

### Example Calculation

Consider testing linkage between a disease locus and marker *D5S123* in an autosomal dominant pedigree with 20 informative meioses, of which 2 show recombination (θ estimate = 2/20 = 0.10).

$$Z(0.10) = \log_{10}\left(\frac{(0.10)^2 (0.90)^{18}}{(0.5)^{20}}\right) \approx 3.3$$

A LOD score of 3.3 at θ = 0.10 exceeds the significance threshold, providing significant evidence that the disease locus lies approximately 10 cM from marker *D5S123*.

### Applications and Historical Significance

- **Huntington's disease:** One of the first successful applications of RFLP-based linkage mapping (1983), localizing the gene to chromosome 4 years before the causal gene itself was cloned in 1993.
- **Cystic fibrosis:** Linkage analysis narrowed the *CFTR* gene to chromosome 7 prior to its identification.
- **BRCA1/BRCA2:** Linkage studies in high-risk breast cancer families identified chromosomal regions later shown to harbor these genes.
- Historically foundational to **positional cloning**, the strategy of using a gene's chromosomal location (rather than known function) as the starting point for its identification.

### Limitations

- Requires **large, multi-generational, well-phenotyped pedigrees**, which can be difficult to ascertain for rare diseases or those with reduced fertility/late onset.
- Statistical power is limited for **complex traits** influenced by many genes of small effect, incomplete penetrance, phenocopies, or genetic heterogeneity (different genes causing the same phenotype in different families).
- Mapping resolution is typically coarse (often several cM, corresponding to megabases of DNA and potentially hundreds of genes), necessitating downstream fine-mapping or positional cloning.
- Largely superseded by GWAS and next-generation sequencing approaches for complex trait dissection, though it remains valuable for rare, highly penetrant monogenic conditions. [Inference — relative usage has shifted with sequencing costs, though exact current prevalence figures were not verified]

### Conclusion

Human linkage analysis provided the foundational statistical toolkit for mapping disease genes in the era before genome-wide sequencing, using LOD scores calculated from pedigree recombination data to localize Mendelian disease loci to specific chromosomal regions. While its resolution and power for complex traits are limited compared to modern association-based approaches, it remains a critical, complementary method for dissecting rare monogenic disorders within families.

**Related Topics**

- LOD Score Calculation and Multipoint Analysis
- Positional Cloning Strategy
- Non-Parametric Linkage and Affected Sib-Pair Analysis
- Genome-Wide Association Studies (GWAS)
- Genetic Heterogeneity and Phenocopy
- Identity by Descent (IBD) and Identity by State (IBS)