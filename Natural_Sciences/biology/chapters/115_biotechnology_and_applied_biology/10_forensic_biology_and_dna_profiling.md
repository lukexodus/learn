## Forensic Biology and DNA Profiling


### Overview

Forensic biology applies biological science to legal investigations, most centrally through DNA profiling — the analysis of polymorphic (variable) regions of the human genome to establish identity, biological relationships, or the source of biological evidence. DNA profiling does not sequence the entire genome; it targets a small set of highly variable loci sufficient to statistically distinguish individuals.

### Biological Basis of DNA Profiling

**Key Points**

- Profiling exploits non-coding, highly polymorphic regions of the genome rather than coding genes, minimizing privacy-sensitive phenotypic information while maximizing discriminatory power
- The primary target is the short tandem repeat (STR): a locus where a short DNA motif (typically 2–7 base pairs) is repeated a variable number of times between individuals
- Each person inherits one STR allele (repeat count) from each parent at a given locus, producing a genotype at that locus that can be homozygous or heterozygous
- Because STR repeat number is highly variable across the population and multiple independent loci are analyzed together, the combined probability of two unrelated individuals sharing an identical profile across all loci is extremely small

**Example**

At the locus D3S1358, one individual might have alleles "15, 17" (15 repeats on one chromosome, 17 on the other), while another unrelated individual might have "14, 16." Analyzing 13–20+ such loci simultaneously makes coincidental matches statistically improbable.

### STR Profiling Workflow

```mermaid
flowchart TD
    A[Evidence collection: blood, saliva, hair, semen, skin cells] --> B[DNA extraction and purification]
    B --> C[Quantification of DNA yield]
    C --> D[PCR amplification of STR loci with fluorescent primers]
    D --> E[Capillary electrophoresis separation by fragment size]
    E --> F[Fluorescence detection and electropherogram generation]
    F --> G[Allele calling and genotype determination]
    G --> H[Comparison against reference sample or database]
```

#### DNA Extraction

Common extraction methods include organic (phenol-chloroform) extraction, silica-based column extraction, and Chelex resin extraction (which chelates inhibitory metal ions and is commonly used for rapid, low-cost processing of simple stains). Differential extraction is used specifically for sexual assault evidence, exploiting the resistance of sperm cell membranes to standard lysis conditions to separate sperm-derived DNA from epithelial-cell DNA in a mixed stain.

#### PCR Amplification

Multiplex PCR simultaneously amplifies multiple STR loci in a single reaction using primers labeled with different fluorescent dyes, allowing loci of overlapping fragment size to be distinguished by color channel during detection. Standard forensic STR kits amplify a core set of loci (e.g., the CODIS 20 core loci used in the United States) plus a sex-typing marker.

- The amelogenin marker is commonly co-amplified to determine sex, exploiting a size difference between the X and Y chromosome copies of the amelogenin gene [Inference: rare deletions on the Y chromosome amelogenin locus can cause discordant results, which is why supplementary Y-specific markers are sometimes used in practice]

#### Capillary Electrophoresis and Allele Calling

Amplified fragments are separated by size via capillary electrophoresis, where an electric field drives negatively charged DNA fragments through a polymer matrix, with smaller fragments migrating faster. A laser excites the fluorescent tags as fragments pass a detection window, producing an electropherogram — a plot of fluorescence intensity (peak height) against fragment size (in base pairs), from which allele calls are made at each locus.

### Electropherogram Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 260">
<text x="260" y="22" font-size="15" text-anchor="middle" font-weight="bold">STR Electropherogram Peaks (svg_diagram)</text>
<line x1="50" y1="220" x2="480" y2="220" stroke="black" stroke-width="2" />
<line x1="50" y1="220" x2="50" y2="40" stroke="black" stroke-width="2" />
<text x="265" y="245" font-size="12" text-anchor="middle">Fragment Size (bp)</text>
<text x="20" y="130" font-size="12" text-anchor="middle" transform="rotate(-90,20,130)">Fluorescence (RFU)</text>
<path d="M 130 220 L 130 100 L 140 220" stroke="#2b6cb0" stroke-width="2" fill="none" />
<text x="120" y="95" font-size="11">14</text>
<path d="M 190 220 L 190 60 L 200 220" stroke="#2b6cb0" stroke-width="2" fill="none" />
<text x="180" y="55" font-size="11">17</text>
<path d="M 330 220 L 330 130 L 340 220" stroke="#c0392b" stroke-width="2" fill="none" />
<text x="320" y="125" font-size="11">9</text>
<path d="M 380 220 L 380 90 L 390 220" stroke="#c0392b" stroke-width="2" fill="none" />
<text x="370" y="85" font-size="11">12</text>
<text x="130" y="235" font-size="10" text-anchor="middle">Locus A</text>
<text x="355" y="235" font-size="10" text-anchor="middle">Locus B</text>
</svg>

### Statistical Interpretation

**Key Points**

- The random match probability (RMP) estimates the likelihood that a randomly selected unrelated individual would share the observed profile by chance, calculated from population allele frequency databases
- For a single locus, genotype frequency is estimated using the Hardy-Weinberg principle: for a heterozygous genotype with alleles of frequency $p$ and $q$, the expected genotype frequency is $2pq$; for homozygous genotypes, it is $p^2$
- Combined RMP across independent loci is the product of individual locus probabilities (assuming linkage equilibrium between loci):

$$RMP_{combined} = \prod_{i=1}^{n} P_i$$

- Population substructure and relatedness can violate independence assumptions, so forensic statistical calculations often apply correction factors (e.g., the $\theta$ correction) to account for subpopulation allele frequency variation [Inference: specific correction methodologies and accepted values vary by jurisdiction and accredited laboratory protocol]
- For mixed-source samples (DNA from multiple contributors), probabilistic genotyping software models the likelihood of different contributor combinations, particularly important for low-template or degraded samples

### Mixture Interpretation Challenges

**Key Points**

- Mixed DNA samples (common in forensic casework, e.g., from multiple contact sources) show additional allele peaks per locus beyond the two expected from a single contributor
- Stochastic effects in low-quantity DNA samples can cause allele drop-out (failure to detect a true allele) or drop-in (a spurious peak unrelated to true contributors), complicating interpretation
- Peak height ratios and stutter artifacts (minor peaks one repeat unit smaller than a true allele, arising from polymerase slippage during PCR) must be distinguished from true minor contributor alleles
- Probabilistic genotyping systems use computational models (e.g., continuous or semi-continuous models) to calculate likelihood ratios comparing prosecution and defense hypotheses given the mixture data

### CODIS and DNA Databases

CODIS (Combined DNA Index System) is the FBI-administered DNA database infrastructure in the United States, organized hierarchically into local (LDIS), state (SDIS), and national (NDIS) tiers, enabling profile searching across jurisdictions.

- Profiles stored in CODIS-type databases typically consist only of STR allele calls at the core loci, not full genomic sequence, limiting the biological/phenotypic information retained
- A database "hit" identifies a candidate match requiring confirmatory laboratory retesting before being used as investigative or evidentiary information
- Familial searching extends database queries to identify partial matches suggestive of close biological relatives of an unknown contributor, raising distinct legal and ethical considerations regarding relatives who are not themselves in the database [Unverified: familial search policies differ significantly by jurisdiction and are subject to ongoing legal debate]

### Mitochondrial DNA and Y-Chromosome Analysis

**Key Points**

- Mitochondrial DNA (mtDNA) analysis is used when nuclear DNA is degraded or absent (e.g., older skeletal remains, hair shafts without follicles), since mtDNA exists in high copy number per cell and is maternally inherited
- mtDNA profiling has lower discriminatory power than autosomal STR profiling because all maternally related individuals share an identical mtDNA sequence (barring mutation), making it useful for exclusion and maternal lineage tracing rather than individual identification
- Y-STR analysis targets the non-recombining region of the Y chromosome, useful in sexual assault cases with minimal male DNA in a female-dominant mixture, and for paternal lineage studies; like mtDNA, Y-STR profiles are shared among all paternally related males

### Emerging Techniques

**Key Points**

- Next-generation sequencing (NGS) enables simultaneous analysis of STRs alongside single nucleotide polymorphisms (SNPs), offering higher resolution for degraded samples, mixture deconvolution, and expanded phenotypic/ancestry inference compared to capillary electrophoresis
- Rapid DNA analysis systems automate extraction through profile generation in a compact instrument, reducing processing time from hours to under two hours in some systems, intended for booking-station or field deployment [Unverified: throughput and accuracy specifications are platform-specific and should be verified against current manufacturer validation data]
- Forensic genetic genealogy combines SNP-based profiling with public genealogy databases to identify unknown individuals via distant relatives, a technique that has raised substantial privacy and consent debate distinct from traditional STR-based CODIS matching

### Chain of Custody and Evidence Integrity

**Key Points**

- Chain of custody documentation tracks every individual who collects, transfers, analyzes, or stores evidence, establishing an unbroken record required for evidentiary admissibility
- Contamination control (use of personal protective equipment, dedicated clean laboratory spaces, negative controls in PCR runs) is essential given the extreme sensitivity of PCR-based amplification, which can detect and amplify trace or contaminating DNA
- Laboratory accreditation standards (e.g., ISO/IEC 17025) and validated protocols govern forensic DNA laboratory operations to ensure reproducibility and legal defensibility of results

### Limitations and Considerations

**Key Points**

- Degraded, low-quantity ("touch DNA"), or mixed samples introduce interpretive uncertainty that requires careful statistical treatment rather than simple binary match/exclusion conclusions
- DNA evidence establishes the presence of biological material at a scene or on an item, not necessarily the timing or circumstances of deposit, a distinction critical to legal interpretation of results
- Laboratory error, sample switching, or contamination remain possible sources of erroneous results despite quality control measures, underscoring the importance of procedural safeguards over reliance on DNA evidence alone [Inference: error rates are laboratory- and protocol-dependent and are typically documented through proficiency testing programs]

### Related Topics

- Polymerase chain reaction (PCR) principles and optimization
- Population genetics and Hardy-Weinberg equilibrium
- Next-generation sequencing technologies
- Bioinformatics for variant calling and genomic analysis
- Chain of custody and forensic laboratory quality assurance
- Ethical and legal issues in genetic privacy and familial searching