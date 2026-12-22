## Forensic DNA Analysis


### Overview and Scientific Basis

Forensic DNA analysis applies molecular genetics and statistics to biological evidence for human identification. Its main uses are linking a suspect, victim, or unknown person to a crime scene, identifying human remains, resolving kinship (paternity, immigration, mass-disaster identification), and generating investigative leads through databases or genealogy.

The method works because human genomes are about 99.9% identical between individuals, but a small set of highly polymorphic loci differ substantially. Examining many independent loci at once makes a multi-locus genotype extremely rare in any population. Three principles underpin the discipline:

- **Individuality:** Except for monozygotic twins (who are nearly identical at the sequence level), each person carries a distinct combination of alleles across independent loci.
- **Stability:** A person's nuclear DNA genotype is the same in every nucleated somatic cell (blood, saliva, skin, hair root, semen) and does not change over a lifetime.
- **Heritability:** Alleles are inherited in Mendelian fashion (autosomal loci) or as non-recombining blocks (Y chromosome, mitochondrial DNA). This enables kinship and lineage inference.

**Key Points**

- Modern casework relies on **short tandem repeat (STR)** typing: PCR amplification of repeat loci followed by capillary electrophoresis.
- Evidence strength is expressed statistically, as a random match probability (RMP) or, increasingly, a **likelihood ratio (LR)**.
- Interpretation of mixtures, degraded DNA, and low-template DNA is the main scientific challenge and is now commonly handled by probabilistic genotyping software.
- Thresholds, parameters, and statistical practices vary by laboratory, amplification kit, instrument, software version, and jurisdiction. Each laboratory's validated standard operating procedures (SOPs) govern.

### Historical Development

| Year | Milestone |
| --- | --- |
| 1980 | Wyman and White describe the first highly polymorphic human DNA marker (an RFLP). |
| 1984–1985 | Alec Jeffreys discovers hypervariable minisatellites and publishes the "DNA fingerprint" concept. |
| 1986–1987 | First forensic use in the Enderby (UK) murders, which exonerated an innocent suspect and identified the perpetrator. |
| 1987 | First US criminal conviction based on DNA typing. |
| Late 1980s | PCR is adopted for forensics, enabling analysis of far smaller samples. |
| 1990s | STR multiplexes and fluorescent capillary electrophoresis replace RFLP; national databases are established (UK NDNAD in 1995, US CODIS/NDIS in 1998). |
| 2000s | Mini-STRs, Y-STR kits, and expanded STR loci improve performance on degraded samples. |
| 2017 | CODIS core loci expand from 13 to 20 in the US. |
| 2010s | Probabilistic genotyping (STRmix, TrueAllele, EuroForMix), Rapid DNA instruments, and massively parallel sequencing (MPS) enter practice. |
| 2018 onward | Forensic investigative genetic genealogy (FIGG) gains prominence, notably in the Golden State Killer case. |

### Genetic Markers Used in Forensic Work

| Marker type | Inheritance | Typical use | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| **Autosomal STRs** | Biparental, Mendelian | Routine identification, databases, kinship | High discrimination, standardized kits | Larger amplicons fail on degraded DNA |
| **Y-STRs** | Paternal, non-recombining haplotype | Male DNA in male/female mixtures, patrilineal kinship | Selective for male DNA | Lineage marker, so not individualizing; relatives share haplotypes |
| **X-STRs** | X-linked | Complex kinship (e.g., half-sisters, deficiency cases) | Useful where autosomal STRs are uninformative | Less commonly used |
| **Mitochondrial DNA (mtDNA)** | Maternal, haploid, high copy number | Shaft hair, old bone, teeth, highly degraded remains | Works when nuclear DNA is absent | Lower discrimination; maternal relatives share a sequence |
| **SNPs** | Biparental | Degraded DNA (short amplicons), ancestry, phenotype, genealogy | Very short targets, low mutation rate | Each SNP is less informative; many are needed |
| **Insertion/deletion (indel) markers** | Biparental | Degraded DNA, ancestry | Short amplicons, CE-compatible | Lower per-marker power |
| **Minisatellites/VNTRs (RFLP)** | Biparental | Historical casework | High per-locus variability | Large DNA quantities needed; now obsolete in casework |

### Anatomy of an STR Locus

A **short tandem repeat (STR)** is a genomic region where a short motif (usually 2–6 bp; tetranucleotide repeats are most common in forensics) is repeated head-to-tail. Alleles differ in the number of repeat units, so they differ in amplicon length.

- **Allele designation:** The allele name is the number of complete repeats (e.g., allele 15 = 15 copies). Incomplete repeats are written after a decimal point, so allele 9.3 at the TH01 locus contains 9 full repeats plus a 3-bp partial repeat. Naming follows International Society for Forensic Genetics (ISFG) recommendations.
- **Flanking regions:** Primers anneal to unique sequences flanking the repeat. Primer-binding-site mutations can cause **allele drop-out** (null alleles).
- **Mutation rate:** STR mutation rates are on the order of $10^{-3}$ per locus per generation, varying by locus, allele size, and parental sex. Most mutations change the repeat number by one unit. This matters in kinship analysis.
- **Amelogenin:** This sex-determination marker (a gene on X and Y with a length difference between homologs) is included in most multiplexes. It is not counted as an identification locus.

**CODIS core loci (20, effective 2017):** CSF1PO, FGA, TH01, TPOX, VWA, D3S1358, D5S818, D7S820, D8S1179, D13S317, D16S539, D18S51, D21S11, D1S1656, D2S441, D2S1338, D10S1248, D12S391, D19S433, D22S1045.

**European Standard Set (ESS, 12 loci):** FGA, TH01, VWA, D3S1358, D8S1179, D18S51, D21S11, D1S1656, D2S441, D10S1248, D12S391, D22S1045.

Commercial multiplexes (e.g., GlobalFiler, PowerPlex Fusion 6C, Identifiler Plus, PowerPlex ESI/ESX) amplify these loci together with additional markers in a single reaction using multi-dye fluorescent detection. Specific loci and dye layouts vary by kit.

### The Analytical Workflow

```mermaid
flowchart TD
    A["Crime scene recovery and chain of custody"] --> B["Presumptive and confirmatory screening"]
    B --> C["DNA extraction"]
    C --> D["Quantification by qPCR"]
    D --> E["Multiplex STR amplification by PCR"]
    E --> F["Capillary electrophoresis"]
    F --> G["Genotyping and technical review"]
    G --> H{"Single source or mixture?"}
    H -->|"Single source"| I["Profile comparison and random match probability"]
    H -->|"Mixture"| J["Probabilistic genotyping and likelihood ratio"]
    I --> K["Database search in CODIS or NDNAD"]
    J --> K
    K --> L["Administrative review, report, and testimony"]
```

#### Evidence Collection and Biological Fluid Identification

- **Collection:** Evidence is collected with contamination controls (gloves, masks, single-use tools), dried if wet, packaged in breathable paper containers (not plastic, which promotes microbial growth and DNA degradation), and tracked under documented **chain of custody**.
- **Visualization:** An alternate light source (ALS) helps locate semen, saliva, and other stains.
- **Presumptive tests:** Examples are the Kastle-Meyer (phenolphthalein) or luminol tests for blood, acid phosphatase for semen, and alpha-amylase assays for saliva. Presumptive tests are not fully specific and can consume sample.
- **Confirmatory tests:** Examples are immunochromatographic detection of human hemoglobin, prostate-specific antigen (PSA/p30) for semen, and microscopic identification of spermatozoa.
- **Touch DNA:** DNA deposited through skin contact (often a few cells' worth) is analyzed without a visible stain, which raises transfer and low-template concerns.

#### DNA Extraction

Extraction releases DNA from cells and removes PCR inhibitors.

- **Chelex-100:** Chelating resin boiling method. It is quick and cheap but yields single-stranded DNA that is not stable for long-term storage.
- **Organic (phenol–chloroform):** Produces high-quality DNA but is labor-intensive and uses hazardous reagents.
- **Silica-based and magnetic bead methods:** Used in most modern laboratories and amenable to automation.
- **Differential extraction:** Used in sexual assault samples. Epithelial cells are lysed first with proteinase K and the supernatant removed. Sperm cells, resistant to this step, are then lysed with proteinase K plus a reducing agent (dithiothreitol, DTT). This physically separates the female (non-sperm) and male (sperm) fractions.
- **Degraded or skeletal samples:** Bone and teeth require decalcification and demineralization with EDTA, often with cryogenic grinding.

#### DNA Quantification

Real-time quantitative PCR (qPCR) measures the amount of human (and often male) DNA, using targets such as multi-copy or single-copy autosomal regions. A diploid human cell contains about 6.6 pg of DNA, so 1 ng is roughly 150 diploid genome copies.

- **Degradation index:** The ratio of a short autosomal target to a long autosomal target indicates how degraded the DNA is.
- **Internal PCR control (IPC):** Flags the presence of PCR inhibitors (such as hematin, humic acid, or indigo dye).
- **Male target:** Helps decide between autosomal and Y-STR typing in mixtures with excess female DNA.
- **Optimal input:** Many kits perform best with roughly 0.5–1.0 ng of template. Samples well below roughly 100–200 pg are considered low-template.

#### Amplification (PCR)

Multiplex PCR uses fluorescently labeled primers for many loci in one tube. Standard cycling includes an initial denaturation, then about 28–30 cycles of denaturation, annealing, and extension (conditions are kit-specific), followed by a final extension that promotes complete non-template adenylation (+A).

- **Reaction components:** DNA polymerase (usually a hot-start enzyme), dNTPs, buffer with Mg$^{2+}$, primers, and template.
- **Controls:** Each batch includes a positive control (known DNA), a negative/reagent blank (no template), and an amplification negative control to detect contamination.
- **Increased cycle numbers** (e.g., 34 cycles) can raise sensitivity for low-template DNA but also amplify stochastic effects and contamination. Use is controlled by validation and laboratory policy.
- **Mini-STR kits** move primers closer to the repeat to produce shorter amplicons, improving recovery from degraded DNA.

#### Separation and Detection

Capillary electrophoresis (CE) separates fluorescent PCR products by size through a polymer-filled capillary. Products are electrokinetically injected, pass a laser detection window, and the emitted fluorescence is split by dye color.

- **Size standard:** An internal lane standard (ILS, labeled with a distinct dye) is run in every injection to calibrate fragment size.
- **Allelic ladder:** A mixture of common alleles at each locus, used to convert sizes to allele designations.
- **Output:** An **electropherogram** (EPG) showing peaks in relative fluorescence units (RFU), where each peak is a detected allele.

### Reading an Electropherogram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-labelledby="epg-title">
<title id="epg-title">(svg_diagram) Electropherogram of a Heterozygous STR Locus</title>
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">(svg_diagram) Electropherogram of a Heterozygous STR Locus (illustrative values)</text>
<line x1="60" y1="250" x2="640" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="40" x2="60" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="245" x2="640" y2="245" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<line x1="60" y1="230" x2="640" y2="230" stroke="#c0392b" stroke-width="1" stroke-dasharray="5,4" />
<text x="648" y="234" font-size="12" fill="#c0392b">ST (stochastic)</text>
<text x="648" y="250" font-size="12" fill="currentColor">AT (analytical)</text>
<path d="M226,250 C234,250 234,100 240,100 C246,100 246,250 254,250 Z" fill="#2e86c1" fill-opacity="0.75" stroke="#1b4f72" />
<path d="M306,250 C314,250 314,120 320,120 C326,120 326,250 334,250 Z" fill="#2e86c1" fill-opacity="0.75" stroke="#1b4f72" />
<path d="M186,250 C194,250 194,235 200,235 C206,235 206,250 214,250 Z" fill="#e67e22" fill-opacity="0.8" stroke="#a04000" />
<path d="M266,250 C274,250 274,237 280,237 C286,237 286,250 294,250 Z" fill="#e67e22" fill-opacity="0.8" stroke="#a04000" />
<text x="240" y="92" text-anchor="middle" font-size="12" fill="currentColor">Allele 15</text>
<text x="320" y="112" text-anchor="middle" font-size="12" fill="currentColor">Allele 17</text>
<text x="196" y="222" text-anchor="middle" font-size="11" fill="currentColor">stutter</text>
<text x="280" y="224" text-anchor="middle" font-size="11" fill="currentColor">stutter</text>
<line x1="200" y1="250" x2="200" y2="256" stroke="currentColor" />
<line x1="240" y1="250" x2="240" y2="256" stroke="currentColor" />
<line x1="280" y1="250" x2="280" y2="256" stroke="currentColor" />
<line x1="320" y1="250" x2="320" y2="256" stroke="currentColor" />
<line x1="360" y1="250" x2="360" y2="256" stroke="currentColor" />
<text x="200" y="272" text-anchor="middle" font-size="12" fill="currentColor">14</text>
<text x="240" y="272" text-anchor="middle" font-size="12" fill="currentColor">15</text>
<text x="280" y="272" text-anchor="middle" font-size="12" fill="currentColor">16</text>
<text x="320" y="272" text-anchor="middle" font-size="12" fill="currentColor">17</text>
<text x="360" y="272" text-anchor="middle" font-size="12" fill="currentColor">18</text>
<text x="350" y="298" text-anchor="middle" font-size="12" fill="currentColor">Allele (repeat number); fragment size increases left to right</text>
<text x="22" y="150" font-size="12" fill="currentColor" transform="rotate(-90 22 150)" text-anchor="middle">Signal (RFU)</text>
<text x="420" y="130" font-size="12" fill="currentColor">Blue peaks: true alleles (heterozygote, 15,17)</text>
<text x="420" y="150" font-size="12" fill="currentColor">Orange peaks: back-stutter (n-1 repeat), well below ST</text>
</svg>

**Common EPG features and artifacts**

| Feature | Description | Handling |
| --- | --- | --- |
| **Stutter (n−1)** | Small peak one repeat shorter than the parent allele, caused by polymerase slippage during PCR. Typically a few percent to roughly 15% of parent height, depending on locus. | Locus-specific stutter filters established by validation; stutter can mask minor-contributor alleles in mixtures. |
| **Forward stutter (n+1)** | Smaller peak one repeat longer than the parent. | Typically a few percent or less. |
| **Heterozygote imbalance** | The two alleles of a heterozygote differ in height. A peak height ratio (PHR) above a lab-defined threshold (commonly around 60%) is typical of balanced single-source heterozygotes. | Imbalance increases at low template and in mixtures. |
| **Allele drop-out** | A true allele falls below the analytical threshold or fails to amplify. | Considered in low-template interpretation and probabilistic models. |
| **Allele drop-in** | A sporadic extraneous allele, usually from trace contamination. | Modeled with a drop-in rate. |
| **Pull-up (bleed-through)** | A peak in one dye channel caused by spectral overlap from a very high peak in another channel. | Identified by alignment across channels. |
| **Spike** | A sharp, narrow peak in multiple channels, often due to electrical or particulate artifacts. | Identified by shape and by absence on re-injection. |
| **Dye blob** | Broad artifact from unincorporated dye. | Recognized by shape and position. |
| **Incomplete adenylation (−A)** | Some products lack the non-template A, producing a peak one base shorter. | Mitigated by longer final extension. |
| **Microvariant** | An allele with a partial repeat (e.g., 9.3). | Called against the allelic ladder. |
| **Off-ladder allele** | A peak outside ladder-defined allele bins. | Reviewed and confirmed by re-amplification or sequencing. |
| **Tri-allelic pattern** | Three alleles at one locus due to duplication or chromosomal abnormality. | Confirmed by re-testing; distinguished from mixtures. |

### Profile Interpretation

#### Thresholds

- **Analytical threshold (AT):** The minimum RFU at which a peak is distinguishable from baseline noise and treated as a real signal. It is validated per instrument and kit.
- **Stochastic threshold (ST):** The RFU level above which a single peak at a locus is considered unlikely to hide a sister allele that dropped out. Peaks below ST at a seemingly homozygous locus may represent drop-out.
- **Interpretation thresholds** may be implemented differently in continuous probabilistic systems, which often use peak heights directly rather than binary thresholds.

#### Single-Source Profiles

A single-source profile shows one or two alleles per locus, with balanced heterozygote peaks and stutter below threshold. The reference and evidence profiles are compared locus by locus, giving an inclusion, exclusion, or inconclusive conclusion. Matches are assessed statistically (see below).

#### Mixtures

A mixture contains DNA from two or more contributors (for example, a victim and an assailant). Indicators include more than two alleles at several loci, severely imbalanced heterozygote peaks, and peak heights inconsistent with stutter.

- **Minimum contributor number:** The **maximum allele count** rule gives a lower bound. If $A_{max}$ is the largest number of distinct alleles at any one locus, then the minimum number of contributors is

$$N_{min} = \left\lceil \frac{A_{max}}{2} \right\rceil$$

- **Mixture proportion** is estimated from relative peak heights. A clear major/minor ratio (e.g., 10:1) may allow deconvolution of the major contributor's profile.
- **Complexity increases** with more contributors, low template, degradation, relatedness among contributors, and allele sharing. Mixtures with many contributors or very low-level minor components may be deemed uninterpretable.
- **Y-STRs, differential extraction, or male-specific quantification** can simplify male–female mixtures.

#### Low-Template and Degraded DNA

- Stochastic effects (drop-out, drop-in, imbalance, elevated stutter) dominate when template falls below roughly 100–200 pg.
- Degradation yields a "ski-slope" EPG in which peak heights fall as amplicon size increases, producing drop-out at larger loci.
- Mitigations include mini-STRs, MPS, mtDNA analysis, replicate amplifications, and probabilistic genotyping.

### Statistical Evaluation

#### Population Genetic Assumptions

Calculations commonly assume Hardy–Weinberg equilibrium (HWE) within a population, so that genotype frequencies follow $p^2$ (homozygote) and $2pq$ (heterozygote). They also assume linkage equilibrium between loci (loci are independent, which justifies multiplying across loci via the **product rule**). Allele frequencies are taken from validated population databases for relevant groups.

#### Random Match Probability (RMP)

The RMP is the probability that a randomly selected unrelated person from a population would have the observed genotype. Without correction for population structure:

$$RMP = \prod_{l=1}^{L} P_l$$

where $P_l$ is the genotype frequency at locus $l$ (equal to $p_i^2$ for a homozygote, or $2p_ip_j$ for a heterozygote).

**Sub-population correction (θ, or $F_{ST}$)** accounts for shared ancestry within sub-populations. The widely used NRC II (Balding–Nichols-type) formulas are:

Homozygote $A_iA_i$:

$$P_{ii} = \frac{\left[2\theta + (1-\theta)p_i\right]\left[3\theta + (1-\theta)p_i\right]}{(1+\theta)(1+2\theta)}$$

Heterozygote $A_iA_j$:

$$P_{ij} = \frac{2\left[\theta + (1-\theta)p_i\right]\left[\theta + (1-\theta)p_j\right]}{(1+\theta)(1+2\theta)}$$

Typical θ values in casework are small (around 0.01 to 0.03), and the choice is jurisdiction- and population-dependent.

#### Likelihood Ratio (LR)

The LR is the preferred framework for evaluating forensic evidence. It compares the probability of the evidence $E$ under two competing propositions, a prosecution proposition $H_p$ and a defense proposition $H_d$:

$$LR = \frac{P(E \mid H_p)}{P(E \mid H_d)}$$

For a simple single-source case where the suspect matches the evidence profile, $P(E \mid H_p) = 1$ and $P(E \mid H_d)$ is the genotype frequency, so $LR = 1/RMP$.

**Probabilistic genotyping (PG):** Continuous PG systems extend the LR by summing over all possible contributor genotype combinations $S_j$ weighted by how well they explain the observed data $O$ (peak heights, stutter, drop-out, degradation):

$$LR = \frac{\sum_j P(O \mid S_j)\, P(S_j \mid H_p)}{\sum_j P(O \mid S_j)\, P(S_j \mid H_d)}$$

Examples include STRmix (Bayesian, MCMC-based), TrueAllele, and EuroForMix (maximum-likelihood, open source). Software, models, and validated ranges (e.g., the number of contributors supported) differ and should be established by internal validation.

#### Combined Probability of Inclusion (CPI)

For mixtures, a binary approach asks what proportion of the population would be included as a possible contributor. At each locus, the probability of inclusion is $PI_l = \left(\sum p_i\right)^2$, summing the frequencies of all alleles observed at that locus. Then:

$$CPI = \prod_{l} PI_l$$

CPI does not use peak height or the suspect's profile, and it is generally considered less informative than LR methods. It may be inappropriate when drop-out is possible.

#### Hierarchy of Propositions

Propositions can be framed at different levels:

- **Source level:** "The DNA came from the suspect" versus "from an unknown unrelated person."
- **Sub-source and activity level:** Addresses how the DNA got there (direct contact versus secondary transfer), requiring information on transfer, persistence, and background DNA. Activity-level evaluation is an active area of research and practice.
- **Offense level:** The ultimate legal question, which is a matter for the court, not the scientist.

#### Verbal Equivalents of LR

Some organizations (such as ENFSI-style scales) map LR magnitude to verbal terms. As an illustration, values around 1 give no support either way, tens give weak to moderate support, hundreds give moderately strong support, thousands give strong support, and values above ten thousand give very strong or extremely strong support. Exact wording and cutoffs vary by organization.

#### The Prosecutor's Fallacy

A frequent error is to treat the RMP as the probability that the suspect is innocent. A statement such as "the chance this DNA came from someone else is 1 in a million" conflates $P(E \mid H)$ with $P(H \mid E)$. The posterior probability of a proposition depends on prior odds, which are not the scientist's domain:

$$\underbrace{\frac{P(H_p \mid E)}{P(H_d \mid E)}}_{\text{posterior odds}} = LR \times \underbrace{\frac{P(H_p)}{P(H_d)}}_{\text{prior odds}}$$

### Kinship and Identification

#### Paternity Testing

The **paternity index (PI)** at each locus is the LR comparing the hypothesis that the alleged father is the biological father against the hypothesis that a random unrelated man is:

$$PI = \frac{X}{Y}$$

where $X$ is the probability that the alleged father transmits the obligate paternal allele, and $Y$ is the frequency of that allele in the population. If the alleged father is a heterozygote carrying the obligate allele, $X = 0.5$. If he is a homozygote for that allele, $X = 1$.

The **combined paternity index (CPI)** is the product of locus-specific PIs. With a prior probability $\pi$ (commonly 0.5 in many reports), the **probability of paternity** is

$$W = \frac{CPI \cdot \pi}{CPI \cdot \pi + (1-\pi)}$$

For $\pi = 0.5$ this simplifies to $W = \frac{CPI}{CPI + 1}$. Mutation must be considered when a single-locus inconsistency appears; mutation-adjusted PI values are computed with locus-specific rates.

#### Disaster Victim Identification and Missing Persons

Post-mortem samples (bone, teeth, tissue) are compared with ante-mortem references (personal items) or reference relatives. Kinship LRs across many relatives, combined with mtDNA, Y-STR, or SNP data, are used for identification. Large-scale programs such as those following mass-casualty events rely on specialized software for pedigree-based likelihood computation.

#### Familial Searching

A database search that finds no exact match may be extended to identify partial matches indicative of close relatives of the source. Familial searching is used by some jurisdictions and prohibited or restricted by others.

### Lineage Markers

#### Y-STR Typing

Y-chromosomal STRs (e.g., commercial kits with around 23–27 loci) are inherited as a haplotype with essentially no recombination across the male-specific region. The evidential weight is usually assessed by the counting method against a database such as the Y-chromosome Haplotype Reference Database (YHRD), often with a confidence limit on the haplotype frequency. Because paternal relatives share haplotypes, Y-STRs exclude but do not individualize.

#### Mitochondrial DNA

mtDNA (about 16,569 bp) is present in hundreds to thousands of copies per cell. It is maternally inherited, non-recombining, and compared to the revised Cambridge Reference Sequence (rCRS). Forensic mtDNA analysis focuses on the control region, particularly hypervariable regions HVR1 (approximately positions 16024–16365) and HVR2 (approximately 73–340), with some labs sequencing the whole mitogenome.

- **Heteroplasmy:** Presence of more than one mtDNA variant in one individual. This includes point heteroplasmy and length heteroplasmy (e.g., in poly-C tracts), and complicates interpretation.
- **Reporting:** Evidence is typically described as "cannot be excluded as the source" with an estimate of how often the sequence appears in databases (e.g., EMPOP), and a maternal lineage cannot be distinguished from other maternal relatives.

```mermaid
flowchart TD
    A["Evidence sample"] --> B{"Nuclear DNA sufficient and intact?"}
    B -->|"Yes"| C["Autosomal STR typing"]
    B -->|"No"| D{"Shaft hair, old bone, or highly degraded?"}
    D -->|"Yes"| E["mtDNA sequencing or SNP and MPS panels"]
    D -->|"No"| F["Mini-STR or low-template protocol"]
    C --> G{"Male DNA masked by excess female DNA?"}
    G -->|"Yes"| H["Y-STR typing"]
    G -->|"No"| I["Proceed with interpretation"]
    C --> J{"No database hit and no suspect?"}
    J -->|"Yes"| K["Consider SNP-based investigative genetic genealogy"]
    J -->|"No"| I
```

### Advanced and Emerging Technologies

#### Massively Parallel Sequencing (MPS)

MPS (also called next-generation sequencing) reads the actual nucleotide sequence of STRs and SNPs, rather than only length.

- **Isoalleles:** Different sequences with the same length can be told apart, increasing discrimination and aiding mixture deconvolution.
- **Higher multiplexing:** Panels can combine autosomal STRs, Y-STRs, X-STRs, identity SNPs, ancestry SNPs, and phenotype SNPs in one workflow. Commercial examples include ForenSeq and Precision ID panels.
- **Challenges:** Cost, throughput, bioinformatics, nomenclature standardization, and database compatibility (existing databases are length-based).

#### Rapid DNA

Fully automated instruments perform extraction through STR profiling in under two hours, mainly for reference samples (buccal swabs) at booking stations or field identification. Use for crime scene samples and database upload is restricted and depends on jurisdiction and approval.

#### Forensic Investigative Genetic Genealogy (FIGG)

When a crime scene profile has no database match, a dense SNP profile (hundreds of thousands of markers) is generated and uploaded to genealogy databases where users have opted in to law-enforcement matching. Shared DNA segments, measured in centimorgans (cM), identify distant relatives. Genealogists then build family trees to narrow candidates, and a confirmatory STR comparison is performed on a reference sample from the candidate.

- **Policies:** Database terms of service, consent models, and legal frameworks differ by company and jurisdiction and have changed over time.
- **Quality control:** Genealogical inference is not itself evidence of guilt and requires confirmatory STR testing.

#### DNA Phenotyping and Ancestry Inference

SNP-based tools predict externally visible characteristics (such as eye, hair, and skin pigmentation, e.g., HIrisPlex-S) and biogeographic ancestry. Predictions are probabilistic, limited by training populations, and provide investigative leads only, not identification.

#### Epigenetic Age and Tissue Estimation

DNA methylation markers can estimate approximate age of the donor or body-fluid/tissue type. Research is advancing, but accuracy ranges, validation status, and admissibility vary, and many applications are not yet routine casework [Inference].

### Databases and Legal Framework

- **CODIS (US):** A three-tier hierarchy of local (LDIS), state (SDIS), and national (NDIS) indices. It contains offender, arrestee (where permitted), forensic unknown, missing-person, and relative-of-missing-person indexes.
- **UK National DNA Database (NDNAD)** and other national databases have differing inclusion rules, retention periods, and oversight.
- **Cold hits:** A match between an unknown forensic profile and a database entry (offender-to-forensic or forensic-to-forensic) is an investigative lead that requires confirmation with a fresh reference sample.
- **Legal issues:** Admissibility standards differ (Daubert in many US federal and state courts, Frye in others). The US Supreme Court in *Maryland v. King* (2013) upheld arrestee DNA collection under certain circumstances. Retention, expungement, and familial searching rules vary widely.
- **Post-conviction use:** DNA testing has led to numerous exonerations, prompting statutes granting access to testing in many jurisdictions.
- **Guidelines:** Scientific working groups (SWGDAM in the US, ENFSI and ISFG in Europe) publish validation and interpretation guidelines.

### Quality Assurance and Contamination Control

- **Accreditation:** Laboratories typically operate under ISO/IEC 17025 and, in the US, comply with FBI Quality Assurance Standards (QAS) for DNA testing.
- **Validation:** Developmental and internal validation studies assess sensitivity, reproducibility, precision, stutter, mixtures, inhibitors, concordance, and contamination.
- **Physical controls:** Separation of pre- and post-PCR areas, one-way workflow, dedicated equipment, UV irradiation, bleach decontamination, and protective clothing.
- **Elimination databases:** Staff and visitor profiles are kept to detect laboratory-origin contamination.
- **Proficiency testing:** Analysts undergo regular external proficiency tests.
- **Technical and administrative review:** Independent review of data and reports before release.
- **Documentation:** Case notes, chain of custody, and audit trails support reproducibility and transparency.

### Worked Example: RMP and LR Calculation

**Example**

A single-source evidence profile matches a suspect at three illustrative loci (real casework uses 20 or more). Allele frequencies are hypothetical:

| Locus | Genotype | Allele frequencies |
| --- | --- | --- |
| Locus 1 | 15, 17 (heterozygote) | $p_{15} = 0.12$, $p_{17} = 0.20$ |
| Locus 2 | 9, 9 (homozygote) | $p_{9} = 0.30$ |
| Locus 3 | 12, 14 (heterozygote) | $p_{12} = 0.25$, $p_{14} = 0.05$ |

With $\theta = 0$:

- Locus 1: $2 \times 0.12 \times 0.20 = 0.048$
- Locus 2: $0.30^2 = 0.09$
- Locus 3: $2 \times 0.25 \times 0.05 = 0.025$

$$RMP = 0.048 \times 0.09 \times 0.025 = 1.08 \times 10^{-4}, \qquad LR = \frac{1}{RMP} \approx 9{,}259$$

The following Python script reproduces this calculation, applies the θ correction, and also computes a mixture CPI and a paternity index.

```python
from math import prod


def genotype_freq(p_i, p_j=None, theta=0.0):
    """Genotype frequency with NRC II (Balding-Nichols style) theta correction.
    p_j=None means homozygote A_i A_i; otherwise heterozygote A_i A_j."""
    denom = (1 + theta) * (1 + 2 * theta)
    if p_j is None:  # homozygote
        num = (2 * theta + (1 - theta) * p_i) * (3 * theta + (1 - theta) * p_i)
    else:            # heterozygote
        num = 2 * (theta + (1 - theta) * p_i) * (theta + (1 - theta) * p_j)
    return num / denom


def profile_rmp(loci, theta=0.0):
    """loci: list of (p_i, p_j or None). Returns RMP via the product rule."""
    return prod(genotype_freq(pi, pj, theta) for pi, pj in loci)


def combined_probability_of_inclusion(locus_allele_freqs):
    """locus_allele_freqs: list of lists of frequencies of alleles observed per locus."""
    return prod(sum(freqs) ** 2 for freqs in locus_allele_freqs)


def paternity_index(af_is_homozygous_for_obligate, p_obligate):
    """Single-locus PI. X = 1 if alleged father homozygous for the obligate
    paternal allele, else 0.5 (heterozygote). Y = population allele frequency."""
    x = 1.0 if af_is_homozygous_for_obligate else 0.5
    return x / p_obligate


loci = [(0.12, 0.20), (0.30, None), (0.25, 0.05)]

for theta in (0.0, 0.01):
    rmp = profile_rmp(loci, theta)
    print(f"theta={theta:<5} RMP={rmp:.3e}  LR=1/RMP={1 / rmp:,.0f}")

# Mixture CPI: one locus with alleles 12,13,14,15 observed
print("Locus PI:", combined_probability_of_inclusion([[0.10, 0.20, 0.25, 0.15]]))

# Paternity: obligate allele 17 (freq 0.20), alleged father heterozygous 17,18
print("PI:", paternity_index(False, 0.20))
```

**Output**

```text
theta=0.0   RMP=1.080e-04  LR=1/RMP=9,259
theta=0.01  RMP=1.557e-04  LR=1/RMP=6,424
Locus PI: 0.48999999999999994
PI: 2.5
```

Values are rounded, and the exact formatting of floating-point output may vary by Python version. The θ correction makes the genotype more common (RMP rises, LR falls), which is the conservative direction. The mixture locus with alleles frequencies summing to 0.70 yields a locus probability of inclusion of $0.70^2 = 0.49$.

### Limitations, Pitfalls, and Common Errors

- **Overstating a match:** Reporting "unique" or "100% certain" identity goes beyond what the statistics support. Even very small RMPs apply to a defined population assumption, and relatives or sub-populations may be more probable matches.
- **Ignoring relatedness:** Close relatives share more alleles, and an unrelated-person assumption may not hold. Brothers, for instance, have a much higher chance of matching.
- **Transfer and persistence:** DNA presence does not indicate how, when, or why it was deposited. Secondary and tertiary transfer have been demonstrated in experimental studies.
- **Contamination:** Laboratory, collection-stage, or scene contamination can produce misleading results, and drop-in must be assessed.
- **Mixture complexity:** Interpretation for three or more contributors, or for low-level minor contributors, has more uncertainty and varies with the software and validated settings.
- **Cognitive bias:** Context information (e.g., knowing a suspect's profile before interpreting an ambiguous mixture) can influence interpretation. Sequential unmasking and blind verification are common mitigations.
- **Database composition:** Over-representation of certain communities in offender databases raises fairness concerns, and reference allele-frequency databases may not cover all populations well.
- **Technology limits:** Kits and software are validated for defined input ranges. Extrapolating beyond those ranges is not supported.

### Ethical, Legal, and Social Considerations

- **Privacy:** Genetic data can reveal sensitive information about the individual and their relatives. Core STR loci are chosen to be non-coding and low in medical information, whereas dense SNP data used in genealogy carries far greater information content.
- **Consent and governance:** Policies on DNA collection from arrestees, volunteers (dragnet or mass screening), and genealogy database participants differ and are evolving.
- **Familial implications:** Genealogy-based and familial searches implicate relatives who never consented to testing.
- **Retention and expungement:** Rules on how long profiles and samples are kept vary by jurisdiction.
- **Equity:** Unequal policing and collection practices can skew database demographics.
- **Transparency:** Defense access to software, validation data, and raw data is a recurring legal and scientific discussion.

**Key Points**

- STR profiling via multiplex PCR and capillary electrophoresis is the standard method, with the CODIS 20-locus core set and the European Standard Set as common reference panels.
- Quantification, controls, and thresholds (analytical and stochastic) govern what can reliably be interpreted.
- Evidence weight should be reported as an RMP or, preferably, an LR within a clearly defined proposition framework, avoiding the prosecutor's fallacy.
- Mixtures, low-template DNA, and degradation require specialized strategies, including probabilistic genotyping, Y-STR, mtDNA, mini-STR, and MPS methods.
- Rigorous quality assurance, contamination control, and awareness of transfer and bias are essential to reliable forensic conclusions.

**Conclusion**

Forensic DNA analysis integrates molecular biology, population genetics, statistics, and law. Its reliability stems from well-validated laboratory procedures and from carefully framed statistical interpretation. Ongoing advances in sequencing, probabilistic modeling, and genealogy-based investigation continue to expand its reach, along with the importance of transparent validation, ethical governance, and a precise understanding of what DNA evidence can and cannot show.

**Related Topics**

- Short tandem repeat biology, mutation mechanisms, and population genetics of STR loci
- Hardy–Weinberg equilibrium, linkage disequilibrium, and population structure ($F_{ST}$)
- Bayesian inference and the likelihood ratio framework in forensic science
- Probabilistic genotyping algorithms (MCMC, maximum likelihood) and validation
- Mitochondrial genome genetics, heteroplasmy, and haplogroup phylogeny
- Y-chromosome genetics and patrilineal population history
- Massively parallel sequencing workflows and bioinformatics for forensic panels
- Forensic investigative genetic genealogy, identity-by-descent, and centimorgan-based relationship inference
- DNA phenotyping, biogeographic ancestry inference, and epigenetic age estimation
- Ancient DNA and degraded DNA methods
- Disaster victim identification and missing persons programs
- Forensic genetics ethics, privacy law, and database governance
- Touch DNA, transfer and persistence studies, and activity-level evaluation
- Cognitive bias and quality management in forensic laboratories