## Linkage Disequilibrium


### Definition and Conceptual Overview

Linkage disequilibrium (LD) is the non-random association of alleles at two or more loci in a population, such that specific allele combinations (haplotypes) occur more or less frequently than would be expected if the loci were segregating independently. Despite its name, LD is a population-genetic phenomenon and is distinct from physical linkage itself; loci can be in LD without being physically linked, and physically linked loci are not necessarily in LD.

**Key Points**

- LD describes a statistical association between alleles across the population, not a relationship observed within a single individual or pedigree
- Linkage (physical proximity on a chromosome) is one major cause of LD, but not the only one
- LD decays over generations due to recombination, with the rate of decay dependent on the recombination fraction between loci
- LD is foundational to genome-wide association studies (GWAS), haplotype mapping, and evolutionary inference

### Mathematical Formalization

Consider two biallelic loci: locus A with alleles $A$ and $a$, and locus B with alleles $B$ and $b$. Let $p_A$, $p_a$, $p_B$, $p_b$ denote individual allele frequencies, and let $p_{AB}$ denote the observed frequency of the $AB$ haplotype.

**Coefficient of Linkage Disequilibrium (D)**

$$D = p_{AB} - p_A p_B$$

If the loci are in linkage equilibrium (no association), $D = 0$, meaning the observed haplotype frequency equals the product of the individual allele frequencies. Non-zero $D$ indicates disequilibrium.

**Example**

Suppose $p_A = 0.6$, $p_B = 0.5$, and the observed frequency of haplotype $AB$ is $p_{AB} = 0.4$.

$$D = 0.4 - (0.6)(0.5) = 0.4 - 0.3 = 0.1$$

Since $D \neq 0$, the alleles $A$ and $B$ are in linkage disequilibrium, co-occurring more frequently than expected by chance.

**Normalized Measures of LD**

Raw $D$ is constrained by allele frequencies and is not directly comparable across locus pairs. Two standardized measures address this:

**D' (D-prime)**

$$D' = \frac{D}{D_{max}}$$

where $D_{max}$ is the theoretical maximum (or minimum) value $D$ could take given the observed allele frequencies:

- If $D > 0$: $D_{max} = \min(p_A p_b,\ p_a p_B)$
- If $D < 0$: $D_{max} = \min(p_A p_B,\ p_a p_b)$

$D'$ ranges from $-1$ to $1$ (often reported as absolute value $0$ to $1$), with $|D'| = 1$ indicating "complete" LD (no evidence of historical recombination between the loci in the sample).

**r² (correlation coefficient)**

$$r^2 = \frac{D^2}{p_A p_a p_B p_b}$$

$r^2$ ranges from 0 to 1 and represents the squared correlation between alleles at the two loci. Unlike $D'$, $r^2$ is directly related to statistical power in association studies, since it reflects how well one marker predicts the genotype at another.

**Key Points**

- $D'$ is highly sensitive to sample size and rare allele frequencies, often inflating to 1 even with modest true association when one allele is rare
- $r^2$ is generally preferred for GWAS tag-SNP selection because it directly relates to the effective sample size needed to detect an association at a linked marker
- [Inference] Because $D'$ and $r^2$ capture different aspects of association (historical recombination signal vs. statistical predictive power), the two measures can disagree substantially for the same locus pair, particularly when allele frequencies are skewed

### Causes of Linkage Disequilibrium

| Cause | Mechanism |
| --- | --- |
| Physical linkage | Close proximity reduces recombination frequency, preserving ancestral haplotype combinations over generations |
| Population admixture | Recent mixing of populations with different allele frequencies creates LD between unlinked loci (admixture LD) |
| Genetic drift | Random sampling in small populations creates chance associations, especially at low-frequency alleles |
| Selection | Selection favoring specific allele combinations (epistatic fitness interactions) maintains non-random associations |
| Population bottleneck/founder effect | A small founding population carries only a subset of ancestral haplotypes, inflating LD genome-wide |
| Mutation | A new mutation is initially in complete LD with all alleles present on the chromosome on which it arose |
| Non-random mating | Assortative mating or inbreeding can generate LD, particularly between loci affecting the traits under selection |

### Decay of Linkage Disequilibrium Over Generations

LD decays each generation due to recombination between the two loci. The relationship is:

$$D_t = D_0 (1 - \theta)^t$$

where $D_0$ is the initial disequilibrium, $\theta$ is the recombination fraction between the loci, and $t$ is the number of generations elapsed.

**Key Points**

- Tightly linked loci ($\theta$ close to 0) retain LD for many generations
- Unlinked loci ($\theta = 0.5$) lose any admixture- or drift-generated LD rapidly, typically within a few generations, though drift can regenerate small amounts of LD stochastically
- This decay relationship underlies the use of LD patterns to estimate the age of a mutation or the number of generations since an admixture event

**LD Decay Illustration (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 300">
<text x="10" y="20" font-size="14" font-weight="bold">LD Decay with Physical Distance (svg_diagram)</text>
<line x1="60" y1="260" x2="580" y2="260" stroke="black" stroke-width="2" />
<line x1="60" y1="260" x2="60" y2="40" stroke="black" stroke-width="2" />
<text x="300" y="285" font-size="12">Physical Distance (kb)</text>
<text x="15" y="150" font-size="12" transform="rotate(-90 15,150)">r²</text>
<path d="M 60 60 Q 150 100 250 170 T 580 250" fill="none" stroke="#d94b4b" stroke-width="3" />

<text x="90" y="55" font-size="11">High LD (r² near 1)</text>

<text x="470" y="245" font-size="11">Low LD (r² near 0)</text>

<line x1="60" y1="260" x2="60" y2="255" stroke="black" />
<text x="55" y="275" font-size="10">0</text>
<line x1="580" y1="260" x2="580" y2="255" stroke="black" />
<text x="565" y="275" font-size="10">500kb</text>
</svg>

### Measuring and Visualizing LD Across Regions

**LD Blocks and Haplotype Structure**

Empirical LD in the human genome (and many other species) is not uniform but organized into discrete **haplotype blocks**: regions of high LD separated by narrow zones of elevated recombination (recombination hotspots). Within a block, only a few common haplotypes account for most chromosomes observed, enabling efficient "haplotype tagging" for genotyping studies.

**LD Heatmaps**

LD across a genomic region is commonly visualized as a triangular heatmap, where each cell represents the pairwise $D'$ or $r^2$ between two SNPs, with color intensity indicating LD strength. This visualization reveals block structure directly, with blocks appearing as solid-colored triangles along the diagonal.

```mermaid
flowchart TD
    subgraph Region["Genomic Region"]
    S1[SNP1] --- S2[SNP2]
    S2 --- S3[SNP3]
    S3 -.recombination hotspot.- S4[SNP4]
    S4 --- S5[SNP5]
    S5 --- S6[SNP6]
    end
    B1[Haplotype Block 1: S1-S2-S3] 
    B2[Haplotype Block 2: S4-S5-S6]
    S3 --> B1
    S6 --> B2
```

### Applications of Linkage Disequilibrium

**Genome-Wide Association Studies (GWAS)**

GWAS exploits LD to detect associations between genotyped tag SNPs and disease-causing or trait-influencing variants that were not directly genotyped, provided the tag SNP is in sufficiently high LD ($r^2$) with the causal variant.

**Fine Mapping**

Once a genomic region is implicated by GWAS, LD patterns are used to narrow down candidate causal variants by examining which SNPs remain associated after conditioning on the lead signal.

**Haplotype Mapping (HapMap Project)**

Large-scale LD characterization across human populations, cataloging common haplotype blocks and tag SNPs to support efficient genotyping array design.

**Estimating Effective Population Size and Demographic History**

Because LD decay rate depends on recombination fraction, generations elapsed, and effective population size ($N_e$), genome-wide LD patterns can be used to infer historical population size changes, bottlenecks, and admixture timing.

**Selection Scans**

Extended haplotype homozygosity (EHH)-based methods detect recent positive selection by identifying unusually long-range LD around a specific allele, indicative of a "selective sweep" that has not yet been broken down by recombination.

[Inference] The statistical power and resolution of LD-based selection scans and fine-mapping methods are influenced by population-specific demographic history (e.g., bottlenecks increase baseline LD, potentially confounding true signals of selection), so findings in one population do not always generalize directly to others without accounting for these differences.

### Linkage Disequilibrium vs. Linkage: Clarifying the Distinction

**Key Points**

- Linkage refers to the physical co-location of loci on the same chromosome, measured via recombination frequency in controlled crosses or pedigrees (genetic map distance, cM)
- Linkage disequilibrium refers to population-level allele association, measured via haplotype frequency deviations from independence
- Two loci can be genetically linked (low recombination fraction) yet show low LD in a population if sufficient time and recombination events have occurred to randomize haplotype combinations
- Conversely, two unlinked loci on different chromosomes can show LD due to admixture, selection, or drift, though this LD decays rapidly across generations

**Conclusion**

Linkage disequilibrium is a central concept bridging molecular genetics and population genetics, providing the statistical foundation for modern association mapping, haplotype-based genotyping strategies, and inference of population demographic history. Its magnitude reflects a dynamic balance between forces that generate non-random allelic association (linkage, drift, admixture, selection) and the recombination-driven decay that erodes it over generations.

**Related Topics**

- Genome-Wide Association Studies (GWAS) Methodology
- HapMap Project and 1000 Genomes Project
- Recombination Hotspots and PRDM9
- Extended Haplotype Homozygosity (EHH) and Selective Sweep Detection
- Effective Population Size Estimation from Genomic Data
- Haplotype Phasing Algorithms