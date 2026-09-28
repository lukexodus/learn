## Copy Number Variation

### Overview

Copy Number Variation (CNV) refers to structural genomic variants in which segments of DNA — ranging from roughly 1 kilobase to several megabases in size — are present in a variable number of copies compared to a reference genome, due to deletion or duplication. CNVs represent a major source of genetic variation among individuals, contributing more base pairs of variation between any two human genomes than single nucleotide polymorphisms (SNPs), and span a spectrum from benign, common polymorphisms to rare, highly penetrant pathogenic variants.

### Key Points

- A CNV is defined as a DNA segment ≥ ~1 kb in size that shows copy-number difference (deletion or duplication) relative to a reference genome. [Unverified — exact size threshold conventions vary slightly across studies/databases]
- CNVs can be **inherited** (present in a parent) or **de novo** (newly arising in an individual, absent in both parents).
- Most CNVs are **benign copy-number polymorphisms**, common in the general population; a smaller subset are **pathogenic**, causing or contributing to disease.
- Primary detection methods: **chromosomal microarray (array CGH/SNP array)** and **next-generation sequencing (read-depth analysis)**.
- Distinguished from smaller-scale variation (SNPs, small insertions/deletions/indels) by size, and from large-scale aneuploidy/polyploidy by affecting only a segment rather than a whole chromosome or genome.

### Mechanisms of CNV Formation

**Non-Allelic Homologous Recombination (NAHR)**

Misalignment and recombination between similar but non-allelic repeated sequences (segmental duplications/low-copy repeats) flanking a genomic region — the dominant mechanism for recurrent CNVs at defined genomic "hotspots."

**Non-Homologous End Joining (NHEJ) / Microhomology-Mediated End Joining (MMEJ)**

DNA double-strand break repair pathways that can rejoin broken ends without requiring extensive homology, sometimes with loss (deletion) or capture (duplication/insertion) of sequence at the junction — typically producing non-recurrent CNVs with variable breakpoints.

**Replication-Based Mechanisms**

Fork Stalling and Template Switching (FoSTeS) and Microhomology-Mediated Break-Induced Replication (MMBIR): during DNA replication, a stalled replication fork can switch templates to a nearby, microhomologous sequence, producing complex, sometimes non-recurrent duplications/deletions, occasionally with more complex rearrangement architecture. [Unverified — mechanistic details are an active area of molecular research]

**Retrotransposition**

Mobile genetic elements (e.g., LINE-1 elements) can mediate insertion-associated copy number changes as a byproduct of their transposition mechanism.

```mermaid
flowchart TD
    A["CNV Formation Mechanisms"] --> B["NAHR<br/>(recombination between segmental duplications)"]
    A --> C["NHEJ/MMEJ<br/>(error-prone double-strand break repair)"]
    A --> D["Replication-based<br/>(FoSTeS/MMBIR - template switching)"]
    A --> E["Retrotransposition<br/>(mobile element activity)"]
    B --> F["Recurrent CNVs<br/>(defined breakpoints, genomic hotspots)"]
    C --> G["Non-recurrent CNVs<br/>(variable breakpoints)"]
    D --> G
    E --> G
```

### Detection Methods

| Method | Principle | Resolution |
| --- | --- | --- |
| **Array Comparative Genomic Hybridization (array CGH)** | Competitive hybridization of test vs. reference DNA to genomic probes; signal ratio reflects relative copy number | kb-scale, genome-wide |
| **SNP microarray** | Measures signal intensity at known SNP positions; can detect CNVs and also loss of heterozygosity | kb-scale, genome-wide |
| **Whole-genome/exome sequencing (read-depth analysis)** | Sequencing read coverage over a region is proportional to copy number; abnormal coverage indicates CNV | Base-pair to kb-scale |
| **FISH** | Targeted probe hybridization to specific suspected region | Locus-specific confirmation |
| **Quantitative PCR / MLPA** | Amplification-based relative quantification of specific target sequences | Locus-specific, high sensitivity |

**Array CGH Principle**

Test (patient) and reference genomic DNA are labeled with different fluorophores (e.g., red and green) and co-hybridized to a microarray of genomic probes. The ratio of fluorescence intensity at each probe reflects relative copy number: excess test signal indicates a duplication in the patient, excess reference signal indicates a deletion.

$$\log_2 \left( \frac{\text{Test signal}}{\text{Reference signal}} \right) \approx 0 \ (\text{normal}), \ > 0 \ (\text{gain}), \ < 0 \ (\text{loss})$$

### Visualization: Array CGH / Read-Depth Profile (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="20" text-anchor="middle" font-size="15" font-weight="bold">CNV Detection: Log2 Ratio Profile (svg_diagram)</text>
<line x1="60" y1="140" x2="660" y2="140" stroke="black" stroke-width="1" />
<text x="20" y="145" font-size="11">0</text>
<line x1="60" y1="40" x2="660" y2="40" stroke="#ccc" stroke-dasharray="3,3" />
<text x="20" y="45" font-size="10" fill="#888">+1</text>
<line x1="60" y1="240" x2="660" y2="240" stroke="#ccc" stroke-dasharray="3,3" />
<text x="20" y="245" font-size="10" fill="#888">-1</text>

<path d="M60,140 L200,140 L200,80 L320,80 L320,140 L400,140 L400,200 L480,200 L480,140 L660,140" fill="none" stroke="`#2266cc`" stroke-width="2" />

<text x="260" y="70" font-size="11" fill="`#228833`" text-anchor="middle">Duplication (log2 ~ +0.5-1)</text>

<text x="440" y="215" font-size="11" fill="`#cc3333`" text-anchor="middle">Deletion (log2 ~ -0.5 to -1)</text>

<text x="360" y="255" font-size="12" text-anchor="middle">Genomic Position</text>

</svg>

### Benign vs. Pathogenic CNVs

**Interpretive Factors**

| Factor | Favors Benign | Favors Pathogenic |
| --- | --- | --- |
| Frequency in population databases (e.g., DGV, gnomAD) | Common (present in many unaffected individuals) | Rare/absent in controls |
| Inheritance | Inherited from an unaffected parent | De novo (absent in both parents) |
| Gene content | Contains no known dosage-sensitive genes | Overlaps known dosage-sensitive/disease genes |
| Size | Often smaller | Often larger, though size alone is not determinative |
| Overlap with known syndromic regions | No overlap | Overlaps a known microdeletion/duplication syndrome region |

**Classification Categories (per clinical laboratory standards)**

CNVs identified in clinical testing are typically classified along a spectrum: **benign**, **likely benign**, **variant of uncertain significance (VUS)**, **likely pathogenic**, and **pathogenic** — analogous to sequence variant classification frameworks. [Unverified — specific classification criteria and terminology follow published guidelines (e.g., ACMG/ClinGen) that are periodically updated]

### Clinically Significant CNV Syndromes

| Syndrome | Genomic Region | Type |
| --- | --- | --- |
| DiGeorge/velocardiofacial syndrome | 22q11.2 | Microdeletion |
| Williams syndrome | 7q11.23 | Microdeletion |
| Smith-Magenis syndrome | 17p11.2 | Microdeletion |
| Potocki-Lupski syndrome | 17p11.2 | Microduplication (reciprocal to Smith-Magenis) |
| Charcot-Marie-Tooth type 1A | 17p12 (*PMP22*) | Microduplication |
| Prader-Willi/Angelman syndromes | 15q11-q13 | Microdeletion (parent-of-origin dependent phenotype) |

### CNVs in Complex Disease and Neurodevelopmental Disorders

Rare CNVs, particularly de novo variants, are recognized as significant contributors to neurodevelopmental conditions such as autism spectrum disorder, intellectual disability, and schizophrenia. Chromosomal microarray is recommended as a first-tier clinical test in the diagnostic evaluation of unexplained developmental delay/intellectual disability and autism spectrum disorder in many clinical guidelines. [Unverified — specific guideline recommendations and their current status should be confirmed against up-to-date clinical genetics resources]

### CNVs in Cancer

Somatic CNVs (acquired within tumor cells rather than inherited) are a hallmark of cancer genomes:

- **Oncogene amplification:** Increased copy number of genes like *MYC*, *ERBB2/HER2*, or *EGFR* can drive tumor growth and is used as both a diagnostic marker and, in some cases, a predictive biomarker for targeted therapy.
- **Tumor suppressor deletion:** Loss of genes such as *TP53* or *PTEN* through somatic deletion contributes to loss of growth regulation.

### CNV Databases and Population Reference Resources

Large reference databases catalog CNV frequency and gene-dosage sensitivity across populations, supporting interpretation of newly identified variants by comparison against known benign or pathogenic entries (e.g., the Database of Genomic Variants, ClinGen dosage sensitivity curations, and large population cohorts such as gnomAD). [Unverified — specific database names, scope, and current status are subject to change and should be verified against current resources]

### Conclusion

Copy Number Variation constitutes a major and structurally distinct category of genomic variation, spanning common, benign polymorphisms to rare, highly penetrant pathogenic variants implicated in developmental disorders and cancer. Detected primarily through microarray and sequencing-based methods, proper clinical interpretation of a CNV requires integrating its size, gene content, inheritance pattern, and population frequency to distinguish incidental variation from clinically significant genomic disease.

**Related Topics**

- Deletions and Duplications
- Chromosomal Microarray Analysis (Array CGH, SNP Arrays)
- Non-Allelic Homologous Recombination and Genomic Disorders
- Neurodevelopmental Disorders and De Novo CNVs
- Cancer Genomics and Oncogene Amplification
- Variant Classification Frameworks (ACMG/ClinGen Guidelines)