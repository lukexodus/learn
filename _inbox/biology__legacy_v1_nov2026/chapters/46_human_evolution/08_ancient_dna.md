## Ancient DNA


Ancient DNA (aDNA) is DNA recovered from the remains of organisms that died long ago, usually as short, chemically damaged molecules present in tiny amounts. Sources include bones, teeth, hair, dental calculus, coprolites (fossil feces), preserved tissues, and sediments. The field began in the 1980s. Since the introduction of high-throughput sequencing in the mid-2000s, it has produced genomes from extinct hominins such as Neanderthals (an extinct sister lineage of modern humans) and Denisovans (a second extinct sister lineage known first from DNA). It has also produced genome-scale time series from thousands of prehistoric humans, plus genomes of animals, plants, and pathogens. Ancient DNA lets researchers observe past genetic variation directly rather than infer it from living populations, so it has become a central tool for human evolution, population history, and the study of natural selection.

**Key Points**

- DNA starts degrading at death. Fragments are typically short (often 40–70 base pairs), chemically damaged, and mixed with large amounts of DNA from microbes and from modern handlers.
- Damage is useful as well as problematic: terminal cytosine-to-thymine (C→T) substitutions are a signature used to authenticate ancient molecules and to separate them from modern contamination.
- Preservation depends on thermal history, not just age. Cold, dry, stable settings preserve DNA far longer than warm, humid ones, which is why many African and tropical regions have comparatively few ancient genomes.
- Specialized laboratory methods (clean rooms, silica-based extraction that retains very short fragments, single-stranded libraries, hybridization capture) and specialized computational methods (damage-aware mapping, contamination estimation, pseudo-haploid genotyping, f-statistics) are standard.
- The oldest recovered hominin nuclear DNA is from ~430 thousand years ago (ka); the oldest genome-scale animal DNA is over 1 million years old, and environmental DNA from sediments extends to roughly 2 million years.
- Results depend on assumptions (mutation rate, reference genome, dating), and authenticity must be demonstrated for every sample, so interpretations are revised as methods improve.

---

### Terminology and Definitions

| Term | Meaning |
| --- | --- |
| Endogenous DNA | DNA that originated from the sampled organism itself |
| Exogenous DNA | DNA from other sources, including soil microbes, fungi, and modern human contamination |
| Contamination | Introduction of modern DNA (from handling, reagents, or the burial and museum environment) into an ancient sample |
| Deamination | Chemical conversion of cytosine to uracil, which sequencing reads as thymine |
| Diagenesis | The physical and chemical changes a specimen undergoes after burial |
| Thermal age | The age a sample would have if kept at a constant reference temperature, used to compare preservation across different thermal histories |
| Library (sequencing library) | DNA fragments with adapters attached so they can be amplified and read on a sequencer |
| Indexing | Adding sample-specific barcode sequences so many libraries can be pooled and later separated |
| Shotgun sequencing | Sequencing all DNA in a library without targeting specific regions |
| Hybridization capture | Enrichment of target sequences using complementary bait molecules that bind and pull down matching fragments |
| SNP panel (e.g., "1240k") | A fixed set of informative single-nucleotide polymorphisms (positions where people differ), targeted by capture; the 1240k panel covers roughly 1.2 million sites |
| UDG | Uracil-DNA glycosylase, an enzyme that removes uracils and reduces damage-induced errors |
| Coverage | The average number of times each genomic position is sequenced |
| Pseudo-haploid genotype | A genotype made by sampling one read at random at each site in low-coverage data, treating the individual as if it carried a single allele |
| Genotype likelihood | The probability of the observed reads under each possible genotype, used to carry uncertainty into analyses instead of making hard calls |
| Reference bias | A tendency for reads carrying the reference allele to map more successfully than reads carrying other alleles, skewing results toward the reference |
| Haplogroup | A group of related mitochondrial or Y-chromosome haplotypes sharing a common ancestor |
| sedaDNA | Sedimentary ancient DNA: DNA extracted from sediments rather than from individual remains |
| Petrous bone | Dense portion of the temporal bone (part of the skull around the inner ear) that often preserves unusually high amounts of endogenous DNA |
| AADR | The Allen Ancient DNA Resource, a curated public compilation of genome-wide data from thousands of ancient individuals |

---

### Historical Milestones

| Year | Event | Significance |
| --- | --- | --- |
| 1984 | DNA sequences recovered from a museum skin of the extinct quagga (a zebra relative) | First DNA from an extinct species |
| 1985–1990s | Polymerase chain reaction (PCR) adopted for degraded samples | Made small amounts of DNA analyzable, and also made contamination a major hazard |
| 1990s | Claims of DNA from dinosaurs and amber-preserved insects | Not reproduced and widely attributed to contamination; they led to stricter authentication standards |
| 1997 | Neanderthal mitochondrial DNA fragment sequenced | First DNA from an extinct hominin |
| 2006 | High-throughput sequencing applied to Neanderthal DNA (two independent studies) | Opened the way to genome-scale work |
| 2010 | Draft Neanderthal genome; Denisovan mitochondrial and nuclear DNA from a finger bone | Showed that non-African people carry Neanderthal ancestry and revealed an unknown hominin group |
| 2012 | High-coverage Denisovan genome from a single-stranded library; DNA decay kinetics published | Showed that library methods can rescue very short, damaged molecules; quantified fragment half-lives |
| 2013 | Genome of a Middle Pleistocene horse (~560–780 ka) from Yukon permafrost | Extended genome recovery to the Middle Pleistocene |
| 2014 | Genome of Ust'-Ishim (a ~45 ka modern human from Siberia); high-coverage Altai Neanderthal genome | Provided a time-calibrated early modern human genome and a high-quality archaic reference |
| 2015 | Petrous bone shown to preserve DNA well; 1240k capture introduced | Made large-scale sampling of prehistoric humans practical |
| 2016 | Nuclear DNA from Sima de los Huesos hominins (~430 ka) | Oldest hominin nuclear DNA to date; placed them on the Neanderthal lineage |
| 2017 | DNA from cave sediments identifies hominins without skeletal remains | Established sedaDNA for archaic humans |
| 2018 | Denisova 11, a first-generation Neanderthal–Denisovan hybrid | Direct evidence of interbreeding between archaic groups |
| 2021 | Mammoth genomes over 1 million years old | Extended genome recovery past the 1 million year mark |
| 2022 | Environmental DNA of about 2 million years from northern Greenland; Nobel Prize in Physiology or Medicine awarded to Svante Pääbo | Pushed the sedaDNA frontier; recognized paleogenomics |
| 2024 | Analysis of ~45 ka genomes from Ranis (Germany) and Zlatý kůň (Czechia) | Refined timing of Neanderthal gene flow into modern humans |
| 2025 | Genome-wide data reported from an ancient Egyptian individual | Showed that recovery from hot climates is possible, though still rare |

---

### Age Record of Recovered DNA

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" aria-label="Approximate age record of recovered ancient DNA">
<title>Ancient DNA Age Record (svg_diagram)</title>
<rect width="800" height="400" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Ancient DNA Age Record (svg_diagram)</text>
<g stroke="#e0e0e0" stroke-width="1">
<line x1="100" y1="44" x2="100" y2="300" />
<line x1="237" y1="44" x2="237" y2="300" />
<line x1="373" y1="44" x2="373" y2="300" />
<line x1="510" y1="44" x2="510" y2="300" />
<line x1="646" y1="44" x2="646" y2="300" />
</g>
<line x1="100" y1="300" x2="700" y2="300" stroke="#444444" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="100" y="318">0</text>
<text x="237" y="318">0.5</text>
<text x="373" y="318">1.0</text>
<text x="510" y="318">1.5</text>
<text x="646" y="318">2.0</text>
<text x="400" y="342">Millions of years ago (Ma)</text>
</g>
<circle cx="112" cy="71" r="7" fill="#2e86c1" />
<circle cx="217" cy="111" r="7" fill="#8e44ad" />
<rect x="253" y="140" width="60" height="22" fill="#d35400" />
<rect x="337" y="180" width="213" height="22" fill="#28b463" />
<circle cx="646" cy="231" r="7" fill="#16a085" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="128" y="75">Ust'-Ishim modern human genome (~45 ka)</text>
<text x="233" y="115">Sima de los Huesos hominin nuclear DNA (~430 ka)</text>
<text x="325" y="155">Thorp horse genome (~560-780 ka)</text>
<text x="560" y="195">Mammoth genomes (~0.87-1.65 Ma)</text>
</g>
<text x="628" y="235" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Greenland sediment DNA (~2 Ma)</text>
<text x="60" y="372" font-family="Arial, sans-serif" font-size="11" fill="#444444">Linear scale. Ages are approximate and are revised as new samples and dating results appear.</text>
</svg>

---

### Sources and Preservation

| Source | What it offers | Notes |
| --- | --- | --- |
| Petrous bone | Often the highest endogenous DNA content among skeletal elements; in some comparisons several-fold to over 100-fold more than other bones | Sampling requires drilling into a valuable skull region |
| Tooth roots (cementum) and dentine | Good DNA yield and protection by enamel | Teeth are also used for proteins and isotopes |
| Other bones | Widely available | Variable preservation |
| Hair, mummified tissue, museum skins | Direct material from historical and recent samples | Treatments (e.g., preservatives) can affect DNA |
| Dental calculus | Host DNA, oral microbiome, and dietary remnants | Strong contamination risk from surfaces |
| Coprolites | Gut microbes, parasites, diet | Taxonomic assignment requires careful authentication |
| Sediments (sedaDNA) | DNA of animals, plants, and hominins from cave and lake deposits | Cannot be tied to a single skeleton; molecules may move vertically through layers |
| Permafrost and ice | Very long-term preservation | Limited geographic range |

**Factors controlling survival**

- **Temperature:** The dominant factor. Chemical reaction rates follow the Arrhenius relationship, where $k$ is the rate constant, $A$ a pre-exponential factor, $E_a$ the activation energy, $R$ the gas constant, and $T$ the absolute temperature:

$$k = A\,e^{-E_a/(RT)}$$

- **Moisture and pH:** Water drives hydrolysis, so dry or buried-in-alkaline-conditions environments often preserve better, although effects vary by site [Inference].
- **Burial and microbial activity:** Microbial nucleases and soil chemistry can remove endogenous DNA.
- **Thermal age:** Because time and temperature both matter, a 10,000-year-old sample from a warm region can preserve worse than a 50,000-year-old sample from permafrost.
- **Hydroxyapatite binding:** DNA adsorbed to bone mineral is partly protected, which helps explain why dense bone and tooth tissues perform well.

---

### Molecular Damage and Its Consequences

| Damage type | Chemistry | Consequence for sequencing |
| --- | --- | --- |
| Hydrolytic depurination | Loss of a purine base (A or G) leaves an abasic site and leads to strand breaks | Short fragments; excess of purines at positions adjacent to breaks |
| Cytosine deamination | C → uracil (U); polymerases read U as T | C→T at 5′ ends and G→A at 3′ ends in double-stranded libraries |
| 5-methylcytosine deamination | 5-methyl-C → T directly | C→T that persists after UDG treatment; also usable for methylation reconstruction |
| Oxidative damage | Modified bases (e.g., 8-oxo-guanine, hydantoins) | Polymerase blocking and some G→T errors |
| Cross-linking | DNA–DNA or DNA–protein links | Reduced extraction and amplification efficiency |
| Nuclease and microbial degradation | Enzymatic digestion | Loss of endogenous DNA and increase in exogenous DNA |

**Damage patterns**

- In double-stranded libraries, terminal C→T on the 5′ end and G→A on the 3′ end are typical, because single-stranded overhangs at fragment ends are where deamination is concentrated.
- In single-stranded libraries, C→T substitutions appear at both ends.
- In non-UDG-treated libraries from old samples, the C→T rate at the first position often reaches tens of percent. A terminal rate above roughly 10% is commonly treated as supportive evidence of antiquity, although conventions differ between laboratories and the pattern depends on preservation and library type [Inference].
- Samples treated with UDG show reduced damage in the interior of reads. "Partial UDG" treatment leaves damage at the terminal bases so that authenticity can still be checked.

#### Fragment Length Kinetics

Suppose each of the $L-1$ phosphodiester bonds in a fragment of length $L$ breaks independently at a rate $k$ per bond per year. The probability that the fragment is intact after time $t$ is:

$$P(t) = e^{-k(L-1)t}$$

The half-life of a fragment of length $L$ is therefore:

$$t_{1/2}(L) = \frac{\ln 2}{k\,(L-1)}$$

In a study of moa bones from New Zealand, the half-life of a 242 bp mitochondrial fragment was estimated at about 521 years at 13.1 °C. The study also extrapolated that all bonds would be broken after roughly 6.8 million years at −5 °C [Inference: extrapolation from a single dataset; actual survival depends on local conditions].

**Example**

```python
import math

half_life_242 = 521.0             # years, 242 bp fragment at 13.1 degrees C (one published dataset)
k = math.log(2) / (half_life_242 * (242 - 1))   # per-bond breakage rate per year

for length in (242, 100, 50, 30):
    t_half = math.log(2) / (k * (length - 1))
    print(f"{length:>4} bp: {t_half:,.0f} years")
```

**Output**

```text
 242 bp: 521 years
 100 bp: 1,268 years
  50 bp: 2,562 years
  30 bp: 4,330 years
```

The rate constant applies to one dataset at one temperature. Rates in other environments can differ by orders of magnitude. The calculation shows why shorter fragments are the ones that survive and why laboratory methods must retain fragments down to about 30 bp.

---

### Laboratory Workflow

```mermaid
flowchart TD
    A["Sample selection<br/>(bone, tooth, sediment, calculus)"]
    B["Clean-room sampling<br/>(surface decontamination, drilling)"]
    C["DNA extraction<br/>(silica-based, short-fragment retention)"]
    D["Library preparation<br/>(double- or single-stranded; UDG optional; indexing)"]
    E["Screening<br/>(shallow shotgun or mtDNA capture)"]
    F{"Endogenous content<br/>and damage acceptable?"}
    G["Enrichment<br/>(SNP panel, mtDNA, Y chromosome)"]
    H["Deep shotgun sequencing"]
    I["Read processing and mapping"]
    J["Authentication<br/>(damage, length, contamination)"]
    K["Genotype calling<br/>(diploid, pseudo-haploid, imputed)"]
    L["Population genetic and phylogenetic analysis"]
    M["Stop or resample"]
    A --> B --> C --> D --> E --> F
    F -->|"low endogenous, low cost needed"| G
    F -->|"high endogenous"| H
    F -->|"no"| M
    G --> I
    H --> I
    I --> J --> K --> L
```

#### Clean-Room Practice

- Work is done in dedicated facilities physically separate from modern DNA laboratories, with positive air pressure, filtered air, UV irradiation of surfaces, and full-body protective clothing.
- Specimens are often surface-decontaminated (for example, with bleach or by removing the outer bone layer) before drilling or cutting.
- Extraction blanks and library blanks (reactions with no sample) are processed alongside every batch to detect reagent contamination.
- Researchers who handled a specimen (excavators, curators, laboratory staff) may be genotyped so their DNA can be identified in the data [Inference: practice varies].

#### Extraction

- Silica-based methods bind DNA in the presence of high-volume binding buffer. This design retains short fragments (below ~50 bp) that standard commercial kits discard.
- A predigestion step is sometimes added to remove surface contaminants and enrich for tightly bound endogenous DNA [Inference: benefit depends on sample].

#### Library Preparation

| Feature | Double-stranded library | Single-stranded library |
| --- | --- | --- |
| Principle | Blunt-end repair, adapter ligation, amplification | Denatured strands are ligated and copied individually |
| Recovery of very short or damaged molecules | Lower | Higher |
| Damage pattern | C→T at 5′ and G→A at 3′ | C→T at both ends |
| Typical use | Routine screening and well-preserved samples | Very old or poorly preserved samples; hominin genomes |
| Cost and effort | Lower | Higher |

**Other library options**

- **UDG and endonuclease treatment:** Removes uracils and nicks the DNA at the site, producing near-error-free interior reads but shortening fragments slightly. "Partial UDG" preserves terminal damage as an authenticity signal.
- **Indexing and pooling:** Dual indexes reduce misassignment of reads between samples.
- **Amplification:** Cycle number is kept as low as practical to limit duplicates.

#### Enrichment and Sequencing Strategies

| Approach | Target | Strengths | Limits |
| --- | --- | --- | --- |
| Shotgun sequencing | All DNA | Unbiased; shows contamination and non-target DNA | Expensive if endogenous content is low |
| mtDNA capture | Mitochondrial genome | Works at very low endogenous content; many copies per cell | Maternal lineage only |
| SNP capture (~1.2 million sites) | Informative variants | Cost-effective genotypes at low coverage; widely used for population analyses | Ascertainment bias; few novel variants |
| Y-chromosome capture | Y-linked variants | Paternal lineage analysis | Male individuals only |
| Sediment mtDNA capture | Mammalian and hominin mitochondrial DNA | Detects groups without skeletal remains | Hard to link to specific artifacts |

---

### Authentication and Contamination Control

**Classical criteria:** Early authenticity guidelines recommended physically isolated work areas, negative controls, appropriate molecular behavior (short fragments, damage), reproducibility, independent replication in a second laboratory, and consistency with the specimen's age and preservation. Modern practice relies on quantitative signals that can be checked from sequence data alone.

| Signal | What it tests | Typical interpretation |
| --- | --- | --- |
| Terminal C→T / G→A damage | Molecules are old | High damage supports authenticity; absent in UDG-treated data by design |
| Fragment length distribution | Molecules are degraded | Short (e.g., modal length 40–70 bp) supports authenticity |
| mtDNA contamination estimate | Fraction of mitochondrial reads from modern sources | Commonly accepted if low (often under a few percent; thresholds vary) |
| X-chromosome heterozygosity in males | Nuclear contamination | Males have one X, so excess heterozygous sites on the X indicate contamination |
| Damage-restricted analysis | Whether results hold using only damaged reads | Consistent results support authentic ancient ancestry |
| Negative controls | Reagent contamination | Controls should have very few reads |
| Replicates across libraries | Reproducibility | Libraries from the same individual should agree |

**Mitochondrial contamination estimate**

If an individual's endogenous mitochondrial sequence differs from a panel of possible contaminants at diagnostic positions, the contamination fraction can be estimated from the reads that match the contaminant:

$$\hat{c} = \frac{n_{\text{contaminant}}}{n_{\text{endogenous}} + n_{\text{contaminant}}}$$

**Example**

```python
import math

endogenous = 4800
contaminant = 200
n = endogenous + contaminant

p = contaminant / n
se = math.sqrt(p * (1 - p) / n)
lo, hi = p - 1.96 * se, p + 1.96 * se

print(f"Contamination = {p:.2%} (95% CI {lo:.2%} to {hi:.2%})")
```

**Output**

```text
Contamination = 4.00% (95% CI 3.46% to 4.54%)
```

The counts are illustrative. Published tools use likelihood-based models that account for sequencing error and damage, so the simple binomial approximation here is a teaching device.

**Coverage and cost planning**

Mean coverage depends on the number of mapped reads $N$, mean read length $L$, and genome length $G$:

$$C = \frac{N L}{G}$$

If reads are placed independently and at random, the fraction of the genome covered at least once is approximately:

$$f = 1 - e^{-C}$$

If a fraction $e$ of sequenced reads is endogenous, the number of raw reads needed to reach coverage $C$ is:

$$N_{\text{raw}} = \frac{C\,G}{L\,e}$$

**Example**

```python
import math

G = 3.1e9            # human genome length (bp)
L = 55               # mean mapped read length (bp)
N = 1_000_000        # mapped reads

C = N * L / G
frac = 1 - math.exp(-C)
print(f"Coverage from {N:,} mapped reads: {C:.4f}x")
print(f"Fraction of genome covered at least once: {frac:.2%}")

for e in (0.02, 0.50):
    raw = 1.0 * G / (L * e)
    print(f"Raw reads needed for 1x at {e:.1%} endogenous: {raw:,.0f}")
```

**Output**

```text
Coverage from 1,000,000 mapped reads: 0.0177x
Fraction of genome covered at least once: 1.76%
Raw reads needed for 1x at 2.0% endogenous: 2,818,181,818
Raw reads needed for 1x at 50.0% endogenous: 112,727,273
```

Real coverage is uneven (it varies with GC content and mappability), so the Poisson formula is an approximation. The comparison shows why endogenous content drives cost and why screening and capture are used.

---

### Bioinformatics Pipeline

| Stage | Purpose | Commonly used tools (examples) |
| --- | --- | --- |
| Demultiplexing and adapter trimming | Remove adapters; merge overlapping paired reads into single full-length fragments | AdapterRemoval, leeHom |
| Mapping | Align reads to a reference genome with settings tolerant of short length and damage | BWA (aln algorithm), Bowtie2 |
| Filtering | Remove unmapped, low-quality, and too-short reads; remove duplicates | samtools, bam-rmdup, Picard |
| Damage assessment | Profile substitution patterns and fragment lengths | mapDamage, PMDtools |
| Contamination estimation | mtDNA and X-chromosome based estimates | contamMix, schmutzi, ANGSD |
| Genotyping | Diploid calls at high coverage; pseudo-haploid at low coverage; genotype likelihoods | GATK, bcftools, pileupCaller, ANGSD |
| Imputation | Fill in missing genotypes using a reference panel | GLIMPSE |
| Uniparental assignment | Assign mitochondrial and Y haplogroups | HaploGrep, yHaplo |
| Relatedness and kinship | Detect close relatives and inbreeding | READ, KIN, lcMLkin, hapROH |
| Population genetics | PCA, f-statistics, admixture modeling, IBD | smartpca, ADMIXTOOLS, ADMIXTURE, ancIBD |
| Metagenomic profiling | Identify microbial and pathogen DNA | HOPS, MALT, Kraken-based tools |

**Illustrative command sequence** (options vary by software version; consult current documentation)

```bash
# 1. Trim adapters and merge overlapping read pairs
AdapterRemoval --file1 R1.fastq.gz --file2 R2.fastq.gz --collapse --minlength 30 --basename sample

# 2. Map collapsed reads with parameters tolerant of damage and short length
bwa aln -t 8 -l 16500 -n 0.01 -o 2 reference.fa sample.collapsed.gz > sample.sai
bwa samse reference.fa sample.sai sample.collapsed.gz | samtools view -b -q 25 -F 4 - > sample.bam

# 3. Sort and index (duplicate removal by start/end position follows)
samtools sort -o sample.sorted.bam sample.bam
samtools index sample.sorted.bam

# 4. Profile damage
mapDamage -i sample.sorted.bam -r reference.fa

# 5. Pseudo-haploid calls at SNP panel positions
samtools mpileup -R -B -q 30 -Q 30 -l panel.bed -f reference.fa sample.sorted.bam \
| pileupCaller --randomHaploid --sampleNames sample -f panel.snp -e out
```

**Special considerations in analysis**

- **Transversions-only analysis:** In non-UDG data, C→T and G→A changes (transitions) are inflated by damage. Restricting to transversions removes this artifact at the cost of fewer informative sites.
- **Reference bias:** Short, mismatched reads map less successfully, shifting results toward the reference allele. Mitigation includes permissive mapping settings, alternate-allele-aware references, and explicit bias tests [Inference: effectiveness varies by dataset].
- **Low coverage:** At about 0.1× or below, diploid calls are unreliable. Pseudo-haploid calls or genotype likelihoods are used, and statistics are computed with methods designed for such data.
- **Batch and capture effects:** Samples processed by different protocols can differ systematically, so analyses should include balanced controls.

---

### Population Genetic Analysis of Ancient Genomes

**Principal component analysis (PCA) with projection:** Ancient samples with high missingness are often projected onto axes computed from present-day populations so that missing data do not distort the axes. Projected positions of low-coverage individuals shrink toward the origin, so interpretation must allow for that.

**f-statistics:** These summarize allele-frequency correlations among populations and test relationships and mixture. For populations A, B, C, and D with allele frequencies $a$, $b$, $c$, and $d$ at each SNP:

$$f_4(A,B;C,D) = E\big[(a-b)(c-d)\big]$$

Under a tree in which (A,B) and (C,D) form separate clades, $f_4 = 0$. A significant nonzero value indicates gene flow or an alternative topology.

$$f_3(C;A,B) = E\big[(c-a)(c-b)\big]$$

A significantly negative $f_3$ is evidence that C is admixed between populations related to A and B. Applications use unbiased estimators with corrections for sample size and use block jackknife resampling for standard errors.

**Example**

```python
A = [0.1, 0.5, 0.9, 0.3, 0.7]
B = [0.2, 0.4, 0.8, 0.5, 0.6]
C = [0.3, 0.6, 0.7, 0.2, 0.9]
D = [0.2, 0.5, 0.6, 0.4, 0.8]

def mean(x):
    return sum(x) / len(x)

f4 = mean([(a - b) * (c - d) for a, b, c, d in zip(A, B, C, D)])
f3 = mean([(c - a) * (c - b) for a, b, c in zip(A, B, C)])

print(f"f4(A,B;C,D) = {f4:.4f}")
print(f"f3(C;A,B)   = {f3:.4f}")
```

**Output**

```text
f4(A,B;C,D) = 0.0120
f3(C;A,B)   = 0.0300
```

These toy frequencies at five SNPs only illustrate the arithmetic. Real analyses use hundreds of thousands of SNPs, finite-sample corrections, and jackknife standard errors. The positive $f_3$ here gives no evidence of admixture in C.

**Model-based methods**

- **qpAdm:** Tests whether a target population can be modeled as a mixture of a specified set of source populations relative to a set of outgroups, and estimates mixture proportions.
- **qpGraph:** Fits admixture graphs to f-statistics.
- **Clustering (ADMIXTURE, supervised variants):** Estimate ancestry components for each individual.
- **Haplotype-based methods:** Use phased or imputed data to detect shared segments (identity by descent) and to infer fine-scale ancestry.

**Relatedness and social structure**

- Pairwise genetic relatedness identifies parents, siblings, and more distant kin among individuals buried together.
- Runs of homozygosity (long stretches where both chromosomal copies are identical) indicate parental relatedness and small effective population size.

---

### Dating Samples and Calibrating Genetic Clocks

#### Radiocarbon Dating

For samples younger than roughly 50 ka, collagen or other organic fractions are dated by the decay of carbon-14. With $F$ the fraction of modern carbon-14 remaining, the conventional (uncalibrated) age is:

$$t = -8033 \ln F$$

where 8033 years is the Libby mean life used by convention. Conventional ages are then converted to calendar years using a calibration curve, because atmospheric carbon-14 has varied over time.

#### Genetic Dating

| Method | Principle | Use |
| --- | --- | --- |
| Tip calibration | Ancient genomes have fewer lineage-specific mutations than their modern relatives because of the time elapsed since death | Calibrates the mutation rate per year |
| Admixture dating from LD decay | Admixed segments are broken up by recombination; the decay of ancestry covariance with genetic distance gives time since mixing | Dates admixture pulses |
| Segment-length methods | Introgressed tract lengths shrink over time | Dates archaic introgression |

**Tip calibration.** If an ancient genome of age $t$ years is missing $\Delta$ mutations that accumulated on the lineage leading to present-day individuals, over $L$ callable sites, the per-site, per-year mutation rate is:

$$\mu = \frac{\Delta}{L\,t}$$

**Admixture dating.** After a single pulse of admixture $\lambda$ generations ago, ancestry covariance decays with genetic distance $d$ (in Morgans) as:

$$A(d) = A_0\,e^{-\lambda d}$$

and the fitted $\lambda$ estimates the time since admixture in generations. Multiplying by generation time gives years (for example, $\lambda = 150$ and 29 years per generation give about 4,350 years).

**Example**

```python
import math

# Radiocarbon: conventional age from fraction of modern 14C
F = 0.05
t14c = -8033 * math.log(F)
print(f"Radiocarbon age: {t14c:,.0f} BP (uncalibrated)")

# Tip calibration (illustrative numbers)
missing_mutations = 40_000
callable_sites = 2.0e9
age_years = 45_000
mu = missing_mutations / (callable_sites * age_years)
print(f"Mutation rate: {mu:.2e} per site per year")
print(f"Per generation (29 y): {mu * 29:.2e}")
```

**Output**

```text
Radiocarbon age: 24,065 BP (uncalibrated)
Mutation rate: 4.44e-10 per site per year
Per generation (29 y): 1.29e-08
```

Inputs are illustrative. Ancient-genome calibration in published work gave rates on the order of $0.4$–$0.5\times10^{-9}$ per site per year for the human lineage, which is lower than rates inferred from some phylogenetic comparisons; the difference affects every divergence date derived from genetic data [Inference: values vary by method and study].

---

### Applications in Human Evolution

| Question | What ancient DNA showed | Example evidence |
| --- | --- | --- |
| Relationships of archaic hominins | Neanderthals and Denisovans are sister groups, with modern humans as a more distant lineage | Draft and high-coverage archaic genomes; Sima de los Huesos nuclear DNA |
| Gene flow between lineages | Modern humans carry roughly 1–2% Neanderthal ancestry (outside Africa) and varying Denisovan ancestry; archaic groups also mixed with each other | Genome comparisons; the Denisova 11 hybrid |
| Timing of admixture | A prolonged period of Neanderthal gene flow into modern humans centered around 47 ka | Genomes of early modern humans from Eurasia (e.g., Ust'-Ishim, Ranis, Zlatý kůň) |
| Presence of archaic groups without skeletons | Neanderthal and Denisovan mtDNA found in cave sediments | Sediment DNA from several cave sites |
| Early modern human diversity | Several early Eurasian lineages left few or no descendants today | Genomes from ~45–35 ka Europeans and Asians |
| Population turnover | Large-scale replacement or mixing during the Neolithic and Bronze Age in Europe; Steppe-related ancestry spread in western Eurasia | Time-series data from thousands of individuals |
| Peopling of the Americas | Ancestral Native American lineages split from East Asians and mixed with ancient North Eurasians | Genomes from Siberia, Beringia, and the Americas |
| Population history in Africa | Deep divergences among African groups; early gene flow patterns | Ancient African genomes (e.g., from southern and western Africa); sparse for the oldest periods |
| Natural selection through time | Adaptive alleles can be tracked as they rose in frequency (e.g., variants influencing lactose digestion and pigmentation) | Time series of allele frequencies; timing estimates differ among studies [Inference] |
| Disease history | Pathogen genomes show the long-term presence of plague, tuberculosis, hepatitis B, and others | Pathogen DNA from teeth and skeletal remains |

**Notes on interpretation**

- Ancient genomes sample individuals, not whole populations. Sample size, geographic coverage, and preservation bias influence conclusions.
- Genetic ancestry is not the same as cultural identity, language, or ethnic self-definition.
- Warm-climate preservation is poor, so Africa, Southeast Asia, and parts of South Asia are underrepresented for deep time. This biases our view of human evolution and is an active area of method development [Inference].

---

### Beyond Nuclear Genomes

#### Mitochondrial and Y-Chromosome DNA

- Mitochondrial DNA is present in hundreds to thousands of copies per cell, so it survives where nuclear DNA does not. It is inherited maternally without recombination.
- It traces a single lineage and can disagree with the nuclear genome. For example, Sima de los Huesos hominins carry Neanderthal-like nuclear DNA but mitochondrial DNA more similar to that of Denisovans. This type of mismatch shows why a single locus cannot represent population history.
- The Y chromosome is inherited paternally and can be targeted by capture.

#### Sedimentary and Environmental DNA

- DNA from sediment can reveal the presence of hominins, animals, and plants, often with damage patterns used to confirm antiquity.
- Challenges include DNA movement between layers, mixing by burrowing, and difficulty in assigning short fragments to taxa.

#### Ancient Pathogens and Microbiomes

- Dental calculus, teeth, and coprolites preserve microbial and viral DNA. Taxonomic assignment of short fragments needs authentication (damage in assigned reads, even coverage across the reference) to rule out modern environmental microbes.

#### Epigenetic Information

- Deamination of methylated cytosines produces thymines directly, whereas unmethylated cytosines produce uracils that UDG can remove. This allows partial reconstruction of methylation maps and has been used to compare gene regulation in archaic and modern humans [Inference: predictions of anatomy from methylation are statistical and should be treated cautiously].

#### Complementary Proteins

- Ancient proteins (for example, enamel proteins) can survive longer than DNA in some environments. They provide lineage identification but fewer informative sites. Protein data from specimens about 1.7–2 million years old have been reported for some mammals and hominoids, extending molecular evidence beyond the reach of DNA.

---

### Ethics, Consent, and Community Engagement

- Sampling is destructive, so decisions weigh scientific value against the loss of irreplaceable material.
- Human remains are linked to living descendant communities. Current guidelines emphasize consultation with local and Indigenous communities, transparency about aims and data use, careful interpretation of ancestry results, and sharing benefits.
- Legal frameworks, such as repatriation laws in some countries, can apply. Genomic results have informed repatriation decisions in some cases.
- Data sharing is expected in public repositories, but sensitive information (for example, locations or details that could harm communities) may require controlled access.
- Researchers are encouraged to avoid language that suggests simple biological definitions of identity and to describe uncertainty clearly.

---

### Limitations and Common Pitfalls

| Pitfall | Why it matters | Mitigation |
| --- | --- | --- |
| Modern contamination | Can produce false ancestry signals | Damage analysis, contamination estimates, clean-room practice, controls |
| Damage-induced errors | Look like real variants | UDG treatment, transversions-only analysis, damage-aware callers |
| Reference bias | Pulls ancient genomes toward the reference | Permissive mapping, alternate references, explicit bias tests |
| Low coverage | Poorly resolved genotypes and heterozygosity | Genotype likelihoods, imputation with validation, caution in rare-variant analyses |
| Ascertainment bias in SNP panels | Panels chosen from present-day populations can distort statistics | Use panels and statistics designed for this, and test with whole-genome data when available |
| Uneven sampling | Time and space gaps can mislead | Treat results as samples, and report uncertainty |
| Dating errors | Misdated samples distort timelines | Direct dating (e.g., radiocarbon), calibration, and stratigraphic checks |
| Overinterpretation of single individuals | An individual may not represent the population | Sample multiple individuals when possible |

---

### Applied Example: Evaluating a Bronze Age Burial Sample

**Scenario:** A petrous bone from a ~4,000-year-old burial in temperate Europe is screened to decide whether to invest in a full analysis.

| Step | Observation | Interpretation |
| --- | --- | --- |
| 1. Screening shotgun data | 3% of reads map to the human reference | Usable endogenous content; a SNP-capture approach is cost-effective |
| 2. Fragment length | Mode ~55 bp | Consistent with degraded, ancient molecules |
| 3. Damage (non-UDG library) | Terminal C→T of ~18%, declining along reads | Supports authenticity |
| 4. Mitochondrial contamination | ~2% (95% interval roughly 1–3%) | Acceptable under common criteria; thresholds vary |
| 5. Sex determination | Ratio of X to autosomal reads indicates male | Allows X-chromosome contamination check |
| 6. X-chromosome contamination (males) | Low heterozygosity at X-linked sites | Consistent with low nuclear contamination |
| 7. SNP capture and sequencing | ~500,000 of the targeted SNPs covered at least once | Sufficient for PCA and f-statistics |
| 8. Genotype calling | Pseudo-haploid, with transversions-only analysis for sensitivity | Limits damage artifacts |
| 9. Analysis | PCA projection and qpAdm placement among reference populations | Individual models as a mixture of Neolithic farmer-related and Steppe-related ancestry, with a standard error |
| 10. Dating | Direct radiocarbon date calibrated against a standard curve | Confirms the archaeological context |

**Conclusion of the analysis:** The sample passes damage, length, and contamination checks and yields interpretable population-level information. The ancestry proportions reflect one individual and depend on the chosen reference populations and outgroups, so claims about the broader community should be limited unless more individuals from the site are analyzed.

---

### Common Misconceptions

- **"Fossils always contain DNA."** Many fossils are mineralized and contain none. DNA is recovered mainly from specimens preserved under favorable conditions and is not expected in material that is tens of millions of years old.
- **"Dinosaur DNA can be recovered."** Chemical kinetics make survival over tens of millions of years implausible, and claims for such DNA have not been reproduced.
- **"Ancient DNA is just normal DNA from old bones."** It is short, damaged, scarce, and mixed with contaminants, which require specialized laboratory and analytical methods.
- **"Damage means a sample is contaminated."** Damage is a hallmark of authentic ancient molecules. A lack of damage may reflect UDG treatment or a modern source and needs to be interpreted with other evidence.
- **"A mitochondrial genome tells the whole story."** It records only the maternal line and can disagree with nuclear data.
- **"Ancient genomes show who a person was culturally."** Genetic ancestry does not determine language, identity, or beliefs.
- **"More reads always mean better data."** Reads from contaminants or non-target organisms add cost without improving results.
- **"Ancient DNA resolves every question about human origins."** It is limited by preservation, sampling, and model assumptions, and it complements fossils, archaeology, and living-population genetics.

---

**Conclusion**

Ancient DNA turns the genetic variation of past populations into direct data. Progress has depended on three things: understanding how DNA degrades, laboratory methods that recover short and damaged molecules, and computational methods that can tell authentic ancient signals from contamination and artifacts. These tools have given us archaic hominin genomes, evidence of repeated interbreeding, high-resolution histories of human migration and mixture, time series for natural selection, and a picture of past pathogens and environments. Interpretations depend on sampling, dating, contamination control, and modeling assumptions, and ethical engagement with descendant communities is now regarded as part of good practice. As preservation limits are pushed back and as underrepresented regions are sampled, ancient DNA will keep revising the picture of human evolution.

**Related Topics**

- Neanderthals and Denisovans
- Origin of *Homo sapiens*
- Archaic Introgression and Adaptive Alleles
- Population Genetics: f-statistics, qpAdm, and Admixture Modeling
- Paleoproteomics in Human Evolution
- Sedimentary Ancient DNA and Environmental Reconstruction
- Ancient Pathogen Genomics
- Radiocarbon and Other Dating Methods
- Mutation Rates and Molecular Clocks in Human Evolution
- Ethics of Research on Human Remains