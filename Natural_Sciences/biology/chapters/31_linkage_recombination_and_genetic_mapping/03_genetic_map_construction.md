## Genetic Map Construction


### Overview

A **genetic map** (linkage map) is a linear ordering of genetic markers along a chromosome, with distances expressed in units of recombination frequency rather than physical base pairs. Genetic map construction is the process of using recombination data from crosses or pedigrees to (1) assign markers to **linkage groups**, (2) determine the **order** of markers within each group, and (3) estimate the **distances** between adjacent markers.

Genetic maps underpin quantitative trait locus (QTL) mapping, positional cloning, marker-assisted selection, genome assembly scaffolding, and the study of recombination landscapes.

**Key Points**

- Genetic distance measures how often recombination separates two loci, not how far apart they are physically.
- Distances are additive only after conversion through a **mapping function**, because raw recombination frequency saturates at 0.5.
- Map construction combines three tasks: grouping, ordering, and distance estimation.
- Recombination rate varies along chromosomes, between sexes, and between individuals, so genetic and physical maps are not linearly related.

---

### Theoretical Foundations

#### Linkage and Recombination

Two loci on the same chromosome are **linked** when they tend to be inherited together. During meiosis, crossing over between homologous chromatids produces **recombinant** gametes. Loci far apart (or on different chromosomes) assort independently and yield recombinant gametes at a frequency of 50%.

The **recombination fraction** $r$ (also written $\theta$) is:

$$r = \frac{\text{number of recombinant gametes}}{\text{total number of gametes}}$$

The observable range is $0 \le r \le 0.5$. When $r < 0.5$, the loci are linked; when $r = 0.5$, they are unlinked (or so far apart that at least one crossover almost always occurs between them).

#### The Centimorgan

One **map unit** or **centimorgan (cM)** is the distance between two loci such that an average of 0.01 crossovers occurs between them per meiosis (1 crossover per 100 meioses on average). For short intervals, $1\% \text{ recombination} \approx 1\text{ cM}$.

Note that cM measures the expected number of crossovers, whereas $r$ measures the proportion of gametes that are recombinant. These differ because multiple crossovers between two loci may cancel out (an even number of crossovers produces a non-recombinant configuration).

#### Why Raw Recombination Fractions Are Not Additive

Consider three loci A, B, C in order. Distances are additive only if $r_{AC} = r_{AB} + r_{BC}$. In practice $r_{AC} < r_{AB} + r_{BC}$ because of **double crossovers** between A and C, which restore the parental combination of alleles at A and C while the middle locus B is exchanged. This underestimation grows with distance, so a mapping function is required.

---

### Mapping Functions

A **mapping function** converts recombination fraction $r$ into map distance $d$ (in Morgans, where 1 M = 100 cM), accounting for multiple crossovers and interference.

#### Haldane Mapping Function

Assumes crossovers occur randomly and independently (**no interference**), following a Poisson process.

$$d = -\frac{1}{2}\ln(1 - 2r)$$



$$r = \frac{1}{2}\left(1 - e^{-2d}\right)$$

#### Kosambi Mapping Function

Assumes **positive interference**: a crossover in one region reduces the probability of another nearby. This is more realistic for many organisms.

$$d = \frac{1}{4}\ln\left(\frac{1 + 2r}{1 - 2r}\right)$$



$$r = \frac{1}{2}\tanh(2d)$$

#### Other Mapping Functions

- **Morgan**: $d = r$ (complete interference; valid only over very short distances).
- **Carter–Falconer**: Intermediate interference, often used for mammalian data.
- **Rao**: A generalized family incorporating a parameter for interference strength.

#### Comparison

| Property | Haldane | Kosambi |
| --- | --- | --- |
| Interference | None | Positive (moderate) |
| Behavior at small $r$ | $d \approx r$ | $d \approx r$ |
| Distance for a given large $r$ | Larger | Smaller |
| Typical use | Inbred line crosses, high-density maps | Crop and livestock maps |

**Example**

Given an observed $r = 0.20$:

$$d_{\text{Haldane}} = -\frac{1}{2}\ln(1 - 0.40) = -\frac{1}{2}\ln(0.60) \approx 0.2554 \text{ M} = 25.5 \text{ cM}$$



$$d_{\text{Kosambi}} = \frac{1}{4}\ln\left(\frac{1.40}{0.60}\right) = \frac{1}{4}\ln(2.333) \approx 0.2118 \text{ M} = 21.2 \text{ cM}$$

Both exceed the naive 20 cM, and Kosambi yields the smaller corrected value.

#### Interference and Coefficient of Coincidence

Let $r_{AB}$ and $r_{BC}$ be recombination fractions for adjacent intervals. The **coefficient of coincidence** (CoC) is:

$$\text{CoC} = \frac{\text{observed double recombinants}}{\text{expected double recombinants}} = \frac{\text{observed DCO frequency}}{r_{AB} \cdot r_{BC}}$$

**Interference** is:

$$I = 1 - \text{CoC}$$

- $I = 0$: no interference (Haldane assumption)
- $0 < I < 1$: positive interference
- $I = 1$: complete interference
- $I < 0$: negative interference (rare; reported in some fungi and phage)

---

### Experimental Populations for Mapping

The choice of mapping population strongly affects information content, resolution, and analysis method.

#### Experimental Crosses

| Population | Construction | Genotype Classes | Notes |
| --- | --- | --- | --- |
| **F2** | Self or intercross F1 of two inbred parents | Up to 3 per locus (AA, Aa, aa) | Efficient for dominance and additive effects; not permanent |
| **Backcross (BC1)** | F1 × one parent | 2 per locus | Simple analysis; one meiosis informative |
| **Recombinant Inbred Lines (RILs)** | Repeated selfing or sib-mating from F2 for many generations | Fixed homozygous lines | Permanent resource; effectively accumulates more recombination events per line |
| **Doubled Haploids (DH)** | Chromosome doubling of haploid gametes | Fixed homozygous lines | Rapid fixation; reveals single-meiosis recombination |
| **Near-Isogenic Lines (NILs)** | Repeated backcrossing with marker selection | Differ at a small region | Used for fine mapping, not whole-genome map building |
| **Testcross** | F1 × recessive homozygote | Direct gamete readout | Ideal for classical mapping |
| **Multiparent populations (MAGIC, NAM, Collaborative Cross)** | Intercrossing multiple founders | Multiple founder haplotypes | Higher resolution, more complex modeling |

#### Pedigree-Based Mapping

In humans and outbred species, controlled crosses are impossible. Mapping relies on **multi-generation pedigrees**, notably the CEPH (Centre d'Étude du Polymorphisme Humain) reference families. Analysis must infer **phase** (which alleles lie on the same parental haplotype), and informativeness depends on heterozygosity.

#### Pseudo-Testcross Strategy

For highly heterozygous outbreeding species (e.g., many trees), a cross between two heterozygous parents is analyzed as two separate testcrosses. Markers heterozygous in one parent and homozygous in the other segregate 1:1 and are used to build a **parent-specific map**. Markers heterozygous in both parents (segregating 1:2:1 or 3:1) serve as **bridges** to align the parental maps.

---

### Marker Systems

Genetic maps require polymorphic, heritable markers.

- **Morphological and biochemical markers** (historical): visible traits, allozymes. Few, often dominant/recessive, limited coverage.
- **RFLP** (Restriction Fragment Length Polymorphism): co-dominant, low throughput.
- **AFLP, RAPD**: dominant, multi-locus fingerprinting; historically popular.
- **SSR / microsatellites**: co-dominant, multi-allelic, highly informative per locus.
- **SNPs** (Single Nucleotide Polymorphisms): abundant, typically biallelic, assayed with arrays or sequencing.
- **Genotyping-by-sequencing (GBS), RAD-seq, whole-genome resequencing**: yield thousands to millions of SNPs, often with missing data requiring imputation.
- **Indels, CNVs, structural variants**: increasingly incorporated.

**Marker properties that matter for mapping**

- **Co-dominance** distinguishes heterozygotes from homozygotes and increases information in F2 populations.
- **Polymorphism Information Content (PIC)** quantifies informativeness:

$$\text{PIC} = 1 - \sum_{i=1}^{n} p_i^2 - \sum_{i=1}^{n-1}\sum_{j=i+1}^{n} 2p_i^2 p_j^2$$

where $p_i$ is the frequency of allele $i$.

- **Missing data rate**, **genotyping error rate**, and **segregation distortion** all affect map quality.

---

### Two-Point Analysis: Estimating Recombination Between Marker Pairs

#### Recombination Fraction Estimation

For a backcross or testcross with $n$ informative meioses and $k$ recombinants, the maximum likelihood estimate (MLE) is:

$$\hat{r} = \frac{k}{n}$$

with variance:

$$\text{Var}(\hat{r}) = \frac{r(1-r)}{n}$$

For F2 populations with two co-dominant markers in coupling phase, the MLE has no closed form and is obtained through the EM algorithm or numerical optimization, because double heterozygotes are ambiguous regarding phase of the underlying gametes.

#### LOD Score

The **logarithm of the odds (LOD) score** compares the likelihood of the data under linkage at recombination fraction $r$ against no linkage ($r = 0.5$):

$$\text{LOD}(r) = \log_{10}\left(\frac{L(r)}{L(0.5)}\right)$$

For a backcross with $k$ recombinants out of $n$:

$$\text{LOD}(r) = \log_{10}\left(\frac{r^{k}(1-r)^{n-k}}{0.5^{n}}\right)$$

Evaluated at $\hat{r}$, this gives the maximum LOD for that marker pair.

**Interpretation**

- A LOD $\ge 3$ (odds of 1000:1 favoring linkage) is the classical threshold for declaring linkage in human pedigree analysis. This threshold corresponds to an approximate 5% false-positive rate after accounting for prior probability that two random loci are linked (approximately 1/50) [this is a widely cited convention rather than a universal rule].
- In experimental crosses with many markers, thresholds are often raised (LOD 4–10) to control for multiple testing across many pairwise tests.
- LOD $\le -2$ is conventionally used to **exclude** linkage.

**Example**

In a backcross, 200 progeny are scored for two markers; 30 are recombinant.

$$\hat{r} = \frac{30}{200} = 0.15$$



$$\text{LOD} = \log_{10}\left(\frac{0.15^{30}\cdot 0.85^{170}}{0.5^{200}}\right)$$

Computing in log form:

$$30\log_{10}(0.15) = 30(-0.8239) = -24.72$$



$$170\log_{10}(0.85) = 170(-0.0706) = -12.00$$



$$200\log_{10}(0.5) = 200(-0.3010) = -60.21$$



$$\text{LOD} = -24.72 - 12.00 + 60.21 \approx 23.5$$

This is very strong evidence of linkage.

**Output**

| Quantity | Value |
| --- | --- |
| $\hat{r}$ | 0.15 |
| Haldane $d$ | $-\tfrac{1}{2}\ln(0.70) \approx 0.178$ M = 17.8 cM |
| LOD | ≈ 23.5 |

---

### Step 1: Grouping Markers into Linkage Groups

Markers are clustered so that markers within a group are tightly linked and markers between groups are not.

#### Procedure

1. Compute pairwise $\hat{r}$ and LOD for all marker pairs.
2. Choose thresholds: a **minimum LOD** (e.g., 3–6) and a **maximum recombination fraction** (e.g., 0.35–0.40).
3. Link markers whose pair passes both thresholds.
4. Use single-linkage or graph-connected-component clustering: a marker joins a group if it is linked to any member.
5. Assess grouping stability by varying the LOD threshold; groups should split predictably as stringency rises.
6. Compare the number of groups with the known **haploid chromosome number** ($n$). Ideal outcome: one group per chromosome. Excess groups indicate insufficient marker density or stringent thresholds; fewer groups indicate false linkages.

#### Practical Considerations

- **Segregation distortion** can create spurious linkage or hide real linkage, so distorted markers are often flagged and tested with and without inclusion.
- **Genotyping errors** inflate apparent recombination and can merge or split groups incorrectly.
- **Repulsion vs. coupling phase**: in outcrossers, both phases must be evaluated when testing pairs.

---

### Step 2: Ordering Markers Within Linkage Groups

Given $m$ markers in a group, there are $m!/2$ distinct orders (order and its reverse are equivalent). Exhaustive enumeration is infeasible beyond roughly 8–10 markers, so heuristic and probabilistic algorithms are used.

#### Approaches

**Exhaustive search with likelihood evaluation.** Feasible for small groups; used for local refinement (sliding window "ripple").

**Seriation and sum-of-adjacent-recombination-fractions (SARF).** Minimizes:

$$\text{SARF} = \sum_{i=1}^{m-1} \hat{r}_{i,i+1}$$

The best order is the one with the minimum total adjacent recombination; this is equivalent to a **traveling salesman problem (TSP)** over the pairwise recombination matrix.

**Sum of adjacent LOD scores (SALOD).** Maximize $\sum \text{LOD}_{i,i+1}$.

**Maximum multilocus likelihood.** Evaluate the full likelihood of the multipoint data for each candidate order (computed with a hidden Markov model), and select the order with the highest likelihood.

**Seriation heuristics (e.g., RECORD).** Greedy insertion followed by iterative improvement.

**Simulated annealing, genetic algorithms, and TSP solvers (e.g., Concorde, LKH).** Used in JoinMap (regression mapping and MCMC), MSTmap, MapDisto, and ASMap.

**Minimum spanning tree (MST) methods.** MSTmap builds a spanning tree over the marker graph, then extracts a path (the longest path or a linear ordering), which scales to large marker sets.

**Bayesian / MCMC ordering.** Sample orders proportional to their posterior probability, permitting quantification of ordering uncertainty (used in some modern software).

#### Ripple and Local Refinement

After an initial order is found, the **ripple** procedure permutes small windows of adjacent markers (e.g., window of 3–5) and re-evaluates the likelihood or SARF. Order changes accepted when the criterion improves. Repeat until stable.

#### Assessing Order Confidence

- **Likelihood ratio of alternatives**: For two candidate orders, compute $\Delta\text{LOD} = \text{LOD}_{\text{best}} - \text{LOD}_{\text{alt}}$. A difference of $\ge 2$–3 is often taken as support for the best order.
- **Bootstrap resampling** of individuals to check order stability.
- **Framework maps**: a subset of markers whose order is well supported (e.g., LOD $\ge 3$ against all local alternatives) forms the **framework**; the remaining **accessory markers** are placed at their most probable interval without asserting a unique order.

**Key Points**

- Ordering is computationally the hardest step (NP-hard in the general TSP formulation).
- Closely spaced markers with few recombinants between them cannot be resolved; they are reported as a **bin** or **co-segregating cluster** (distance 0 cM).
- Genotyping errors are especially harmful to ordering because a single erroneous genotype creates apparent double crossovers, which inflate map length.

---

### Step 3: Estimating Map Distances

Once order is fixed, adjacent distances are estimated using multipoint methods.

#### Multipoint Likelihood via Hidden Markov Model

The true (unobserved) genotype at each marker is treated as a **hidden state**; observed marker calls are **emissions**. Transition probabilities between adjacent markers are determined by the recombination fraction $r_{i,i+1}$ (through the assumed mapping function). The likelihood is computed with the **forward algorithm**, and parameters are estimated with:

- **Expectation–Maximization (EM)** algorithm, alternating between computing expected recombination counts (E-step) and updating $r$ values (M-step).
- Direct numerical optimization of the log-likelihood.

The genotype error rate $\epsilon$ can be included in the emission model:

$$P(\text{observed} = g' \mid \text{true} = g) = \begin{cases} 1 - \epsilon & g' = g \\ \epsilon/(k-1) & g' \ne g \end{cases}$$

for $k$ genotype classes.

#### Regression Mapping

An alternative to full maximum likelihood is **weighted least-squares regression** of pairwise recombination fractions onto additive interval distances (implemented in JoinMap). This is computationally faster but statistically less efficient than ML, particularly with missing data.

#### Interval Distances and Total Map Length

Total map length of a linkage group is:

$$L = \sum_{i=1}^{m-1} d_{i,i+1}$$

Genome length is the sum across linkage groups (sometimes with adjustment for chromosome ends, as terminal regions beyond the outermost markers are unobserved).

**Estimating genome length and coverage.** A common estimator of genome length $G_e$ from a map with $m$ markers on linkage groups of total observed length $L_o$ and $k$ linkage groups is:

$$G_e = L_o + \frac{2 k L_o}{m}$$

(a simple correction assuming markers are randomly distributed; other estimators exist, e.g., Hulbert et al., Chakravarti et al.). Coverage can be estimated as $L_o / G_e$.

---

### Multipoint Analysis and Genotype Error Handling

#### Effects of Genotyping Error

A single erroneous genotype between two correctly typed neighbors makes the neighbors appear to have two extra crossovers. With densities of thousands of markers, even a 0.5–1% error rate can inflate map length by many-fold. Handling strategies:

1. **Filter** markers with excessive missing data or extreme segregation distortion.
2. **Detect improbable double crossovers**, i.e., singleton genotype deviations flanked on both sides by the other allele in a short interval.
3. **Model error explicitly** in the HMM emission model (as above).
4. **Correct or set to missing** flagged genotypes and re-estimate the map.
5. Use **bin mapping** to collapse markers with identical or near-identical segregation patterns into a single unit, reducing computation and noise.

#### Imputation

For sequencing-based markers with missing calls, imputation uses neighboring markers (e.g., sliding-window majority calls, HMM-based imputation) before map construction. Imputation using the same population's data is only valid after an initial framework map defines local marker order.

---

### Maps from Sequencing-Based Genotypes

High-throughput data change the practical workflow:

1. **Variant calling** produces SNP genotypes across the population.
2. **Filtering** on depth, quality, missing rate, minor allele frequency, and parental consistency.
3. **Parental genotype conversion** to segregation types (e.g., `lmxll`, `nnxnp`, `hkxhk` in JoinMap notation for outcrossers; A/B coding for inbred-derived populations).
4. **Binning** markers by identical (or near-identical) segregation patterns, yielding tens of thousands of markers reduced to a few thousand bins.
5. **Grouping** and **ordering** of bin representatives.
6. **Refinement**, error correction, and re-placement of bin members.
7. **Anchoring** to a reference genome (if available) or using the map to scaffold a draft assembly.

---

### Comparing Genetic and Physical Maps

#### Genetic-to-Physical Ratio

The average recombination rate for a genome is:

$$\rho = \frac{\text{genetic length (cM)}}{\text{physical length (Mb)}}$$

Typical ranges illustrate how widely this varies across species (values are approximate and depend on the specific map and sex):

| Organism | Approximate Rate (cM/Mb) |
| --- | --- |
| *Homo sapiens* | ~1 (sex-averaged genome-wide average) |
| *Mus musculus* | ~0.5 |
| *Saccharomyces cerevisiae* | ~300–400 |
| *Arabidopsis thaliana* | ~4–5 |
| *Drosophila melanogaster* | ~2 (males show no meiotic recombination) |

#### Heterogeneity of Recombination

- **Hotspots**: short regions (1–2 kb) with elevated crossover frequency, in mammals often determined by PRDM9 binding.
- **Coldspots**: pericentromeric and heterochromatic regions with suppressed recombination, causing tight clustering of markers in genetic maps despite large physical distance.
- **Sex-specific maps**: females often have longer maps than males in humans (~1.6-fold), whereas the heterogametic sex in some species (*Drosophila* males, *Bombyx* females) lacks recombination entirely (achiasmate meiosis).
- **Chromosome-scale patterns**: recombination is typically elevated toward chromosome ends (telomeric enrichment) in many mammals and plants.

Consequently, the mapping between genetic and physical positions is monotonic but nonlinear; it is often described by a **Marey map** (physical position vs. genetic position), whose slope reflects local recombination rate.

---

### Software for Genetic Map Construction

| Tool | Strengths | Typical Use |
| --- | --- | --- |
| **JoinMap** | Regression and ML mapping, outcrosser population types (CP), GUI | Plant/animal breeding maps |
| **MapMaker/EXP** | Classical ML multipoint mapping for F2 and backcross | Historical standard |
| **R/qtl, R/qtl2** | Comprehensive R package for F2, BC, RIL, MAGIC, DO; error detection | Experimental crosses |
| **OneMap** | Outcrossing species, R package | Non-inbred populations |
| **Lep-MAP3** | Large-scale, pedigree-aware, handles low-coverage sequencing data | Wild/outbred pedigrees |
| **MSTmap** | Fast MST-based ordering, scales to many markers | High-density maps |
| **ASMap** | R package built on MSTmap for R/qtl | Combined workflow |
| **MapDisto** | Excel-based GUI | Smaller projects |
| **CRI-MAP / LINKAGE / MERLIN** | Human pedigree analysis | Human genetics |
| **TASSEL, GAPIT** | Association and mapping in plants | Related workflows |
| **Genetic map + assembly integration tools (e.g., ALLMAPS, Chromonomer)** | Scaffold anchoring using one or more genetic maps | Genome assembly |

Behavior and defaults differ between versions of these tools and should be checked in the current documentation.

---

### Worked Example: Three-Point Testcross

**Setup.** Drosophila-like testcross: $a^+ b^+ c^+ / a\,b\,c \times a\,b\,c / a\,b\,c$. Progeny counts (1000 total):

| Phenotype | Genotype class | Count |
| --- | --- | --- |
| $a^+ b^+ c^+$ | Parental | 380 |
| $a\,b\,c$ | Parental | 370 |
| $a^+ b\,c$ | Single CO (between a and b) | 40 |
| $a\,b^+ c^+$ | Single CO (between a and b) | 50 |
| $a^+ b^+ c$ | Single CO (between b and c) | 65 |
| $a\,b\,c^+$ | Single CO (between b and c) | 75 |
| $a^+ b\,c^+$ | Double CO | 10 |
| $a\,b^+ c$ | Double CO | 10 |

**Step 1: Determine gene order.** The double crossover classes are the rarest. Compare to parental: the double crossover $a^+ b\,c^+$ differs from parental $a^+ b^+ c^+$ only at $b$, so **b** is the middle gene (order **a–b–c**).

**Step 2: Compute recombination frequencies.**

Interval a–b: includes single COs between a and b plus double COs.

$$r_{ab} = \frac{40 + 50 + 10 + 10}{1000} = \frac{110}{1000} = 0.11 = 11\text{ cM}$$

Interval b–c:

$$r_{bc} = \frac{65 + 75 + 10 + 10}{1000} = \frac{160}{1000} = 0.16 = 16\text{ cM}$$

**Step 3: Interference.**

Expected DCO = $0.11 \times 0.16 \times 1000 = 17.6$; observed DCO = $20$.

$$\text{CoC} = \frac{20}{17.6} \approx 1.14, \quad I = 1 - 1.14 = -0.14$$

Here interference is slightly negative, which for a dataset of this size may not differ significantly from zero [Inference: sampling variation likely accounts for the deviation, since expected and observed counts are close].

**Step 4: Total distance.**

$$d_{ac} = 11 + 16 = 27\text{ cM}$$

whereas the direct recombination fraction between a and c, counting only classes where $a$ and $c$ are recombined relative to each other (single COs in both intervals, excluding double COs), gives:

$$r_{ac} = \frac{40 + 50 + 65 + 75}{1000} = 0.23$$

The additive distance (27 cM) exceeds the observed $r_{ac}$ (23%) because double crossovers are not detected when only markers a and c are scored, illustrating why a middle marker improves distance accuracy.

**Output**

| Interval | Distance (cM) |
| --- | --- |
| a–b | 11 |
| b–c | 16 |
| a–c (additive) | 27 |
| CoC | ≈ 1.14 |
| $I$ | ≈ −0.14 |

---

### Worked Example: Two-Point to Multipoint Workflow with R/qtl

The following illustrates a standard workflow for building a map from an F2 cross. Function names correspond to the R/qtl package; argument defaults and behavior may vary by version.

```r
library(qtl)

# 1. Read data
cross <- read.cross("csv", ".", "f2_genotypes.csv",
                    genotypes = c("AA", "AB", "BB"),
                    alleles = c("A", "B"))

# 2. Quality control: missing data and segregation distortion
summary(cross)
plotMissing(cross)
gt <- geno.table(cross)
gt[gt$P.value < 0.001 / totmar(cross), ]   # heavily distorted markers

# 3. Drop poor markers and individuals
cross <- drop.markers(cross, rownames(gt[gt$missing > 20, ]))

# 4. Identify duplicate individuals (sample mix-ups)
cg <- comparegeno(cross)
which(cg > 0.9 * nmar(cross), arr.ind = TRUE)

# 5. Formulate linkage groups (grouping step)
cross <- formLinkageGroups(cross, max.rf = 0.35, min.lod = 6, reorgMarkers = TRUE)

# 6. Order markers within each linkage group
for (chr in chrnames(cross)) {
  cross <- orderMarkers(cross, chr = chr, window = 7,
                        use.ripple = TRUE, error.prob = 0.01,
                        map.function = "kosambi")
}

# 7. Estimate map with genotyping error model
cross <- est.map(cross, error.prob = 0.01, map.function = "kosambi")

# 8. Diagnostics
plotRF(cross)                              # heatmap of rf/LOD
plotMap(cross)                             # map plot
countXO(cross)                             # crossovers per individual
cross <- calc.errorlod(cross, error.prob = 0.01)
top.errorlod(cross, cutoff = 4)            # suspect genotypes
```

**Interpretation of diagnostics**

- The **rf/LOD heatmap** should show strong linkage (red) near the diagonal and weakening with distance; off-diagonal hotspots indicate misplaced markers.
- **Crossover counts** per individual that are far above the population mean indicate poor-quality samples or genotyping errors.
- **Error LOD scores** above a cutoff (commonly 4) flag genotypes that are unlikely given flanking markers.

---

### Workflow Diagram

```mermaid
flowchart TD
    A[Choose mapping population and marker system] --> B[Genotype population]
    B --> C[Quality control: missing data, distortion, duplicates]
    C --> D[Pairwise recombination fractions and LOD scores]
    D --> E[Group markers into linkage groups]
    E --> F[Order markers within each group]
    F --> G[Estimate distances with mapping function]
    G --> H[Detect and correct genotyping errors]
    H --> I{Map quality acceptable?}
    I -- No --> F
    I -- Yes --> J[Final genetic map]
    J --> K[Downstream uses: QTL mapping, assembly scaffolding, MAS]
```

---

### Diagram: Marker Ordering Concept

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" font-family="Arial, Helvetica, sans-serif">
<title>Linkage Group Ordering (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Genetic Map Along a Linkage Group (svg_diagram)</text>
<line x1="60" y1="110" x2="640" y2="110" stroke="#333" stroke-width="4" />
<line x1="60" y1="100" x2="60" y2="120" stroke="#333" stroke-width="2" />
<line x1="180" y1="100" x2="180" y2="120" stroke="#333" stroke-width="2" />
<line x1="260" y1="100" x2="260" y2="120" stroke="#333" stroke-width="2" />
<line x1="430" y1="100" x2="430" y2="120" stroke="#333" stroke-width="2" />
<line x1="640" y1="100" x2="640" y2="120" stroke="#333" stroke-width="2" />
<text x="60" y="90" text-anchor="middle" font-size="13">M1</text>
<text x="180" y="90" text-anchor="middle" font-size="13">M2</text>
<text x="260" y="90" text-anchor="middle" font-size="13">M3</text>
<text x="430" y="90" text-anchor="middle" font-size="13">M4</text>
<text x="640" y="90" text-anchor="middle" font-size="13">M5</text>
<text x="120" y="145" text-anchor="middle" font-size="12">12 cM</text>
<text x="220" y="145" text-anchor="middle" font-size="12">8 cM</text>
<text x="345" y="145" text-anchor="middle" font-size="12">17 cM</text>
<text x="535" y="145" text-anchor="middle" font-size="12">21 cM</text>
<line x1="60" y1="165" x2="640" y2="165" stroke="#999" stroke-width="1" stroke-dasharray="4,3" />
<text x="350" y="185" text-anchor="middle" font-size="12">Total length = 12 + 8 + 17 + 21 = 58 cM</text>
<text x="350" y="220" text-anchor="middle" font-size="12" fill="#555">Distances are additive map units after applying a mapping function.</text>
<text x="350" y="240" text-anchor="middle" font-size="12" fill="#555">Smaller intervals correspond to fewer observed recombinants.</text>
</svg>

---

### Quality Assessment and Validation

**Map-level metrics**

- **Total length and length per linkage group**: unexpectedly long maps suggest genotyping errors.
- **Number of linkage groups vs. haploid chromosome number**.
- **Marker density and maximum gap size**: gaps larger than about 10–20 cM leave regions unmapped.
- **Proportion of markers with segregation distortion**.
- **Colinearity** with a reference genome assembly or with maps from other populations or related species. Inversions and translocations between parents appear as discrepancies or suppressed recombination.

**Validation approaches**

- Build maps independently from **subsets of individuals** and compare marker order and distances.
- **Integrate multiple maps** into a **consensus map** (e.g., with MergeMap or LPmerge) by combining marker orders across populations while resolving conflicts.
- Compare with **physical positions** by aligning marker sequences to the assembly and plotting Marey maps; non-monotonic segments identify ordering errors or assembly misjoins.

---

### Common Pitfalls

1. **Ignoring genotyping error**, leading to inflated map lengths.
2. **Selecting an inappropriate mapping function** for the organism or density (Haldane vs. Kosambi differences matter at larger intervals).
3. **Using too low a LOD threshold**, producing false linkages that merge chromosomes.
4. **Forcing a unique order** among markers with no informative recombinants (bins should stay bins).
5. **Comparing maps with different populations and sexes** without acknowledging sex-specific and population-specific recombination rates.
6. **Treating cM as a physical unit**, when recombination varies across the genome.
7. **Undetected chromosomal rearrangements** between parents, which suppress recombination or create pseudo-linkage.
8. **Small population size**: with $n$ informative meioses the resolution is roughly $1/n$ Morgan, so 200 progeny cannot resolve markers less than about 0.5 cM apart.

---

### Applications

- **QTL mapping and association studies**: map positions define the coordinate system for detecting genotype–phenotype associations.
- **Positional cloning**: narrowing a candidate interval for a trait gene.
- **Marker-assisted selection and breeding**: selecting linked markers flanking a target locus.
- **Genome assembly scaffolding and validation**: ordering and orienting contigs on chromosomes.
- **Comparative genomics**: identifying synteny blocks and rearrangements between species.
- **Recombination biology**: measuring sex differences, hotspot positions, and crossover interference.
- **Population genetics**: recombination maps are inputs for linkage disequilibrium decay, selection scans, and phasing/imputation.

---

### Conclusion

Genetic map construction converts observed recombination among genetic markers into a linear framework of linkage groups, marker orders, and additive distances. The process rests on the statistical machinery of recombination fraction estimation, LOD scores, mapping functions that correct for multiple crossovers, and multipoint likelihood models that jointly estimate order and distance while accommodating genotyping error. The quality of the resulting map depends on population type and size, marker informativeness, genotyping accuracy, and appropriate handling of biological complexities such as interference, sex-specific recombination, and structural variation. Modern sequencing-based genotyping has shifted the bottleneck from marker scarcity to error control, computational scalability, and integration with physical assemblies.

**Related Topics**

- Three-point testcross analysis and interference
- LOD score statistics and significance thresholds
- Recombination hotspots, PRDM9, and crossover interference mechanisms
- Physical mapping and genome assembly integration
- QTL mapping and interval mapping
- Linkage disequilibrium mapping and genome-wide association studies (GWAS)
- Marey maps and recombination landscape modeling
- Consensus and integrated map construction
- Multiparent advanced generation intercross (MAGIC) and nested association mapping (NAM)
- Comparative genetic maps and synteny analysis