## Interference and Coincidence


### Overview

**Crossover interference** is the phenomenon in which the occurrence of one crossover in a chromosomal region alters the probability of another crossover occurring nearby. In most eukaryotes, a crossover suppresses additional crossovers in adjacent intervals, so double crossovers are observed less often than expected under independence. The **coefficient of coincidence (CoC)** is the quantitative measure of how observed double-crossover frequency compares with the frequency expected if crossovers were independent, and **interference** ($I$) is its complement.

Interference matters for three practical reasons. It shapes the distribution of crossovers along chromosomes and ensures that each chromosome pair usually receives at least one crossover (needed for accurate segregation). It affects the accuracy of genetic map distances, because map functions rest on assumptions about interference. It also provides a window into the molecular mechanisms that designate and space crossovers during meiosis.

**Key Points**

- Independence of crossovers implies that the probability of a double crossover equals the product of the single-interval recombination probabilities.
- Positive interference means fewer double crossovers than expected; negative interference means more.
- $\text{CoC} = \dfrac{\text{observed double crossovers}}{\text{expected double crossovers}}$ and $I = 1 - \text{CoC}$.
- Interference generally decays with distance, so it is strongest for adjacent short intervals and typically vanishes beyond a species-specific distance.
- Interference acts between crossovers of the same pathway (class I, interfering) but not between class I and class II (non-interfering) crossovers.

---

### Conceptual Background

#### Independence as the Null Model

Consider three linked loci in the order A–B–C, with recombination fractions $r_{AB}$ and $r_{BC}$ for the two adjacent intervals. If a crossover in one interval does not influence the other, the two events are independent, and the expected frequency of double crossovers (DCO) is:

$$\text{DCO}_{\text{expected}} = r_{AB} \times r_{BC}$$

This is the null hypothesis against which observed double-crossover frequency is compared.

#### Discovery

Sturtevant (1913) and Muller (1916) noticed that in *Drosophila* three-point crosses, double recombinants were rarer than the product rule predicted. Muller coined the term "interference" and introduced the coefficient of coincidence. Later work established that interference is a nearly universal feature of eukaryotic meiosis, with notable exceptions (e.g., *Schizosaccharomyces pombe* and *Aspergillus nidulans* show little or no interference).

#### Terminology

| Term | Definition |
| --- | --- |
| **Crossover (CO)** | Reciprocal exchange between non-sister chromatids of homologs, resolved from a recombination intermediate |
| **Chiasma** | Cytologically visible manifestation of a crossover, holding homologs together at metaphase I |
| **Double crossover (DCO)** | Two crossovers within the region flanked by the outer markers |
| **Coefficient of coincidence (CoC)** | Ratio of observed to expected DCO frequency |
| **Interference ($I$)** | $1 - \text{CoC}$ |
| **Positive interference** | $\text{CoC} < 1$, so $I > 0$ |
| **Negative interference** | $\text{CoC} > 1$, so $I < 0$ |
| **Complete interference** | $\text{CoC} = 0$, so $I = 1$; no DCO in the region |
| **Obligate crossover** | At least one crossover per homolog pair (per bivalent) |

---

### Quantifying Interference

#### Coefficient of Coincidence

For adjacent intervals 1 and 2 with recombination fractions $r_1$ and $r_2$ (each measured for the whole interval, including any double crossovers that span both):

$$\text{CoC} = \frac{f_{\text{DCO,obs}}}{r_1 \, r_2}$$

where $f_{\text{DCO,obs}}$ is the observed frequency of double-crossover progeny in a three-point testcross.

#### Interference

$$I = 1 - \text{CoC}$$

#### Interpretation

| CoC | $I$ | Interpretation |
| --- | --- | --- |
| 1 | 0 | No interference; crossovers independent |
| 0 < CoC < 1 | 0 < $I$ < 1 | Positive interference |
| 0 | 1 | Complete interference |
| > 1 | < 0 | Negative interference |

#### Distance Dependence

CoC is not a constant for a chromosome. Measured over adjacent intervals, it typically rises from near zero at very short distances toward 1 as the distance between the intervals increases. Plotting CoC against inter-interval distance gives a **coincidence curve**, which reveals the range over which interference acts. In *Drosophila*, interference can extend across roughly 10–20 cM in many regions, whereas in humans and mice, interference spans longer physical and genetic distances [values vary with chromosome region, sex, and dataset].

Formally, if $C(d)$ denotes coincidence as a function of the map distance $d$ between two small intervals, then:

$$C(d) \to 0 \text{ as } d \to 0, \qquad C(d) \to 1 \text{ as } d \to \infty$$

**Key Points**

- A single CoC value describing an entire three-point interval hides the distance dependence; short intervals typically show stronger interference than long ones.
- Estimates of CoC from small samples are noisy, because the expected number of DCOs is often only a handful of individuals.

---

### Worked Example

**Setup.** A three-point testcross in *Drosophila* with genes ordered $v$–$cv$–$ct$ (vermilion, crossveinless, cut). Suppose 1000 progeny are scored, and the following recombination totals are obtained after determining gene order from the rarest (DCO) class:

| Class | Count |
| --- | --- |
| Parentals | 760 |
| Single CO in region $v$–$cv$ | 96 |
| Single CO in region $cv$–$ct$ | 128 |
| Double CO | 16 |

**Step 1: Recombination fractions.** Each interval's recombinant fraction includes the double crossovers, because a DCO is recombinant in both intervals.

$$r_{v\text{–}cv} = \frac{96 + 16}{1000} = 0.112 \quad (11.2\text{ cM})$$



$$r_{cv\text{–}ct} = \frac{128 + 16}{1000} = 0.144 \quad (14.4\text{ cM})$$

**Step 2: Expected double crossovers under independence.**

$$\text{DCO}_{\text{exp}} = 0.112 \times 0.144 \times 1000 = 16.13$$

**Step 3: Coefficient of coincidence.**

$$\text{CoC} = \frac{16}{16.13} \approx 0.99$$

**Step 4: Interference.**

$$I = 1 - 0.99 = 0.01$$

**Output**

| Quantity | Value |
| --- | --- |
| $r_{v\text{–}cv}$ | 0.112 |
| $r_{cv\text{–}ct}$ | 0.144 |
| Expected DCO | ≈ 16.1 |
| Observed DCO | 16 |
| CoC | ≈ 0.99 |
| $I$ | ≈ 0.01 |

Here the data are consistent with essentially no interference across this interval pair. Because these counts are illustrative, the example demonstrates the calculation and not a measured *Drosophila* value.

**Second example (strong positive interference).** Suppose adjacent intervals have $r_1 = 0.10$ and $r_2 = 0.10$ in 2000 progeny, with only 4 observed DCO.

$$\text{DCO}_{\text{exp}} = 0.10 \times 0.10 \times 2000 = 20$$



$$\text{CoC} = \frac{4}{20} = 0.20, \qquad I = 0.80$$

Roughly 80% of the expected double crossovers are absent, indicating strong positive interference.

---

### Statistical Considerations

#### Sampling Variance

The observed number of double crossovers, $N_{\text{DCO}}$, is approximately Poisson-distributed under a fixed sample size when double crossovers are rare. An approximate standard error on CoC is:

$$\text{SE}(\text{CoC}) \approx \frac{\sqrt{N_{\text{DCO,obs}}}}{N_{\text{DCO,exp}}}$$

Thus with $N_{\text{DCO,exp}} = 20$ and $N_{\text{DCO,obs}} = 4$, $\text{SE} \approx 2/20 = 0.10$, so $\text{CoC} = 0.20 \pm 0.10$. This is a rough approximation that ignores uncertainty in $r_1$ and $r_2$ themselves.

#### Testing for Interference

A goodness-of-fit test compares observed to expected DCO counts:

$$\chi^2 = \frac{(N_{\text{obs}} - N_{\text{exp}})^2}{N_{\text{exp}}}$$

with 1 degree of freedom [an approximation when expected counts are small; exact binomial or Poisson tests are preferable when $N_{\text{exp}} < 5$]. Applied to the second example:

$$\chi^2 = \frac{(4 - 20)^2}{20} = 12.8, \quad p \approx 0.0003$$

The null hypothesis of independence is rejected.

#### Sample-Size Requirements

Detecting interference needs enough progeny that the expected number of DCOs is meaningful. As a rule of thumb, expected DCO counts of at least 10–20 are needed to distinguish $I = 0$ from $I = 0.5$ with reasonable power [this is a heuristic, not a formal power calculation].

---

### Mechanisms and Molecular Basis

#### Meiotic Recombination Initiation

Meiotic recombination begins with programmed **double-strand breaks (DSBs)** generated by Spo11 (and partner proteins). DSBs greatly outnumber crossovers: in mouse and human, roughly 200–400 DSBs per meiosis yield only about 20–30 crossovers, and in budding yeast about 140–170 DSBs yield roughly 90 crossovers [approximate values that vary by study and strain]. Most DSBs are repaired as **non-crossovers** (NCOs) or by sister-chromatid repair.

#### Crossover Designation

Interference operates on the decision of which recombination intermediates mature into crossovers, not on DSB formation itself. Intermediates are **designated** as crossover sites early, and designated sites suppress designation of nearby sites, producing the spacing between crossovers.

#### Two Crossover Pathways

| Feature | Class I (ZMM pathway) | Class II |
| --- | --- | --- |
| Interference | Yes | No |
| Key proteins (yeast) | Zip1–4, Msh4–Msh5, Mer3, Spo16, Mlh1–Mlh3 | Mus81–Mms4, Yen1, Slx1–Slx4 |
| Key proteins (mammals) | MSH4–MSH5, HEI10, RNF212, MLH1–MLH3 | MUS81–EME1, SLX4 |
| Fraction of COs | ~85–90% (mouse, human); ~70–85% (yeast); ~85% (Arabidopsis) | Remainder |
| Contribution | Obligate crossover, even spacing | Extra crossovers, random spacing |

Because class II crossovers are placed independently, their presence dilutes measured interference. Species with substantial class II fractions show weaker apparent interference. *S. pombe* has essentially no class I pathway and shows no measurable interference, consistent with this model. Note that the exact class-I/class-II proportions differ between sources and organisms.

#### Models of Interference

Several models have been proposed. None is universally accepted, and they may not be mutually exclusive.

**1. Counting (or "n-th crossover") model.** Crossovers are placed by a process that counts $n$ non-crossover events between successive crossovers. This yields a gamma-like distribution of inter-crossover distances. It is the basis of the gamma model of statistical analysis (see below).

**2. Mechanical stress (beam-film) model.** Crossover designation relieves mechanical stress accumulated along the chromosome axis. A designated crossover releases stress locally, and the relief propagates along the axis, inhibiting nearby designation. Mathematically, stress relief spreads a certain distance from each crossover. This model has been developed extensively for plants and *C. elegans*, and describes how crossover-promoting factors (such as HEI10 in *Arabidopsis*) may accumulate.

**3. Coarsening (diffusion-and-aggregation) model.** Crossover-promoting proteins (e.g., HEI10) diffuse along the synaptonemal complex and coalesce into larger foci at a few sites, depleting neighboring foci. This produces regularly spaced crossovers via a coarsening process. Experimental and modeling work in *Arabidopsis* and other systems supports a version of this model.

**4. Polymerization models.** A crossover-inhibiting or crossover-promoting signal spreads along the chromosome axis or synaptonemal complex from designated sites.

**5. Synaptonemal complex-based propagation.** The synaptonemal complex (SC) may act as a conduit or medium for the interference signal, since interference requires a full SC in several organisms and is reduced when SC formation is compromised [an inference from mutant phenotypes and supported by some but not all data].

#### Supporting Observations

- **Cytological evidence:** In many species, chiasmata and MLH1 foci (marking class I crossover sites) are evenly spaced along bivalents, more so than a random placement would produce.
- **Mutant phenotypes:** Mutations in ZMM genes (e.g., *zip1*, *msh4*, *msh5*, *mer3*) reduce crossover number and interference in yeast.
- **Crossover homeostasis:** When DSB numbers are experimentally reduced, crossover numbers remain relatively constant, implying regulation at the designation stage and prioritization of interfering crossovers.
- **Obligate crossover:** Each chromosome pair receives at least one crossover in most species, even small ones, consistent with an interference-linked assurance mechanism.

#### Negative Interference

Negative interference (CoC > 1) is observed over very short distances in some systems, notably:

- Phage T4 and lambda
- *Aspergillus* and other fungi
- Fine-structure mapping in *Drosophila* (e.g., within the *rosy* locus)
- Intragenic recombination in yeast

It is commonly explained by **gene conversion**, where a single recombination event produces a short tract of non-reciprocal transfer that can look like two closely spaced exchanges at flanking markers, inflating the apparent double-recombinant frequency. Negative interference is largely a small-scale artifact of how conversion tracts and crossover resolution interact, and is not evidence of crossover promotion at the chromosome scale.

---

### Mapping Functions and Interference

A **mapping function** relates observed recombination fraction $r$ to map distance $d$ by assuming a specific form of interference. Several functions arise from specific CoC models.

#### Haldane

Assumes no interference (CoC = 1 at all distances):

$$r = \tfrac{1}{2}\left(1 - e^{-2d}\right), \qquad d = -\tfrac{1}{2}\ln(1-2r)$$

Corresponds to a Poisson process of crossovers. Under Haldane's function, the coefficient of coincidence is $C(d) = 1$.

#### Kosambi

Assumes interference that depends on the recombination fraction:

$$r = \tfrac{1}{2}\tanh(2d), \qquad d = \tfrac{1}{4}\ln\!\left(\frac{1+2r}{1-2r}\right)$$

Kosambi's function was derived by assuming that coincidence is proportional to the recombination fraction itself:

$$C = 2r_{AB}$$

in the appropriate adjacent-interval formulation (i.e., the more the interval expanded, the weaker the interference), so coincidence rises linearly with the recombination fraction of the interval and interference weakens as distance grows.

#### Morgan

$$r = d$$

corresponds to complete interference within the regime of validity (no possibility of a double crossover in the region), appropriate only for very short intervals.

#### Carter–Falconer

Uses a coincidence of the form $C = 8r^{3}$ (approximately) for adjacent intervals, corresponding to strong interference at short distances that decays more rapidly than in Kosambi's function. It was developed for mammalian mapping, particularly in early human and mouse genetic maps.

#### Sturt

Introduces a fixed maximum range of interference $L$ (in Morgans) beyond which crossovers are independent. Within $L$, a crossover completely blocks another; beyond $L$, no interference.

#### Comparison Table

| Function | Coincidence assumption | Behavior at large $d$ |
| --- | --- | --- |
| Haldane | $C = 1$ | $r \to 0.5$ exponentially |
| Kosambi | $C = 2r$ | $r \to 0.5$, slower than Haldane's $d$ growth |
| Carter–Falconer | $C \approx 8r^3$ | Strong interference over longer distances |
| Morgan | $C = 0$ | $r = d$ (no plateau; unrealistic beyond short distances) |
| Sturt | $C = 0$ within $L$, $C = 1$ beyond | Piecewise |

These forms determine how recombination fractions convert to distances, and so alter the total map length inferred from the same data. Consult the original derivations or current methodological references for exact forms, as parameterizations differ among texts.

---

### The Gamma (Counting) Model

The most widely used statistical description of interference in modern analyses is the **gamma model** (McPeek and Speed, 1995). It treats the distance between successive crossovers (measured in Morgans, on the four-strand bundle or chiasma scale) as gamma-distributed.

#### Model

Let $\nu$ be the **interference (shape) parameter**. The distance $x$ between successive chiasmata on the bivalent is gamma-distributed with shape $\nu$ and rate $2\nu$ (in Morgans), so that the mean inter-chiasma distance is $1/2$ M (that is, 50 cM per chiasma on average, corresponding to 1 crossover per 50 cM of chiasma map, or 0.5 recombinant per crossover).

$$f(x) = \frac{(2\nu)^\nu}{\Gamma(\nu)} x^{\nu-1} e^{-2\nu x}$$

- $\nu = 1$: exponential distribution, no interference (Haldane).
- $\nu > 1$: positive interference, with larger $\nu$ implying stronger and more regular spacing.
- $\nu < 1$: negative interference (clustering).

#### Interpretation

Estimates of $\nu$ vary by organism: values near 1 for organisms with weak interference, values on the order of several to 10 or more for organisms with strong interference [ranges depend on study, sex, and the fraction of crossovers from the non-interfering pathway].

#### Gamma-Sprinkling Extension

The **gamma-sprinkling model** mixes two independent processes: a gamma process (parameter $\nu$) representing class I crossovers and a non-interfering Poisson process representing class II crossovers, with mixing proportion $p$ for the non-interfering fraction. This mirrors the two-pathway biology.

$$\text{Total crossover process} = (1-p)\ \text{Gamma}(\nu) + p\ \text{Poisson}$$

Fitting $\nu$ and $p$ provides quantitative estimates of interference strength and the proportion of crossovers in the non-interfering pathway.

#### Fitting Approaches

- **Maximum likelihood** using multilocus genotype data (in software such as *xoi* for R, based on Broman and Weber, 2000).
- **Tetrad data or single-gamete data** with dense markers, which provide much stronger information than three-point crosses.
- **Cytological data** from MLH1 or other crossover-marker foci counts and positions along bivalents.

---

### Coincidence and Interference in Practice

#### Three-Point Testcross Workflow

1. Cross a triple heterozygote to a triple recessive homozygote.
2. Classify progeny into eight genotypic classes.
3. Identify parental classes (most frequent) and double-crossover classes (least frequent).
4. Determine gene order from the double-crossover classes: the gene whose alleles are swapped relative to the parental configuration is the middle gene.
5. Compute recombination fractions for each interval, including DCO progeny in both.
6. Compute expected DCO frequency $= r_1 \times r_2$.
7. Compute CoC and $I$.

#### Multi-Point and Whole-Genome Analysis

With dense markers and sequencing data:

- **Crossover positions** are identified as switch points between parental haplotypes in each meiosis.
- **Inter-crossover distances** across large numbers of meioses provide a nonparametric view of interference.
- Distance between adjacent crossovers in the same meiosis is compared with that expected under a Poisson process. A deficit of short inter-crossover distances indicates positive interference.
- **Coincidence curves** are constructed from many marker-interval pairs, then binned by distance.

Broad conclusions from such datasets: interference is generally strong in humans, mice, *Arabidopsis*, and *Drosophila* (autosomes), extends over tens of cM, and is typically stronger in the shorter chromosomes relative to their length [statements summarize published patterns; magnitudes vary].

#### Sex Differences and Chromosome Features

- Interference strength can differ between the sexes (for example, in humans and mice, as a function of SC length differences).
- Centromeres exert a strong local effect: crossovers near the centromere are suppressed, and interference is often measured to act across the centromere with a distinct pattern.
- Interference acts within a chromosome pair (**intrachromosomal**) but not between different chromosomes (**interchromosomal interference is generally absent**, with weak exceptions reported in some species).

---

### Interference and Genetic Mapping Accuracy

#### Effect on Map Length

Applying a mapping function that assumes the wrong degree of interference biases distance estimates:

- Using Haldane's function on data with positive interference **overestimates** distances for larger intervals (it assumes more double crossovers than actually occur, thus inflating the correction).
- Using Kosambi's function on data with no interference **underestimates** distances at large intervals.

#### Practical Recommendations

- For maps built from many closely spaced markers, the difference between mapping functions is small, because adjacent intervals are short and $d \approx r$ regardless of the function.
- For low-density maps with intervals larger than about 20 cM, the choice matters more.
- Modern multipoint methods based on hidden Markov models can incorporate interference explicitly (e.g., via the gamma model), but many implementations assume no interference (Haldane-like Markov chain) for tractability.

#### Genotyping Error

Genotyping errors create false double crossovers and thus **falsely negative interference** or apparent CoC > 1 over short distances. Evidence of negative interference in dense-marker data should be checked against genotyping error rates before biological interpretation.

---

### Interference in Different Organisms

| Organism | Interference | Notes |
| --- | --- | --- |
| *Drosophila melanogaster* (females) | Strong positive | Classic system; male *Drosophila* lack meiotic recombination |
| *Saccharomyces cerevisiae* | Positive, moderate to strong | Substantial class II fraction; ZMM mutants lose interference |
| *Schizosaccharomyces pombe* | Essentially none | No class I pathway; no SC |
| *Neurospora crassa* | Positive | Studied through tetrad analysis |
| *Aspergillus nidulans* | Little or none | Independent crossovers |
| *Caenorhabditis elegans* | Very strong | Typically one crossover per chromosome pair (about complete interference) |
| *Arabidopsis thaliana* | Strong positive | ~1–3 COs per chromosome; class I and class II pathways |
| Maize and other plants | Positive | Varies by chromosome region |
| Mouse | Positive | Roughly one to two chiasmata per autosome bivalent |
| Human | Positive | Sex differences in interference strength; long-range effects |

Consult current primary literature for quantitative parameter estimates, as reported values depend on the model and dataset.

---

### Visualization

```mermaid
flowchart TD
    A[Programmed DSBs formed by Spo11] --> B[Strand invasion and recombination intermediates]
    B --> C{Crossover designation}
    C -->|Class I ZMM pathway| D[Designated CO site]
    C -->|Not designated| E[Non-crossover or sister repair]
    D --> F[Interference signal spreads along chromosome axis]
    F --> G[Neighboring intermediates suppressed]
    G --> H[Widely spaced class I crossovers]
    B --> I[Class II pathway: Mus81 or Yen1 resolution]
    I --> J[Randomly placed crossovers, no interference]
    H --> K[Total crossover distribution]
    J --> K
    K --> L[Observed CoC and interference in genetic crosses]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Coincidence Curve (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Coincidence vs. Distance (svg_diagram)</text>
<line x1="80" y1="250" x2="660" y2="250" stroke="#333" stroke-width="2" />
<line x1="80" y1="250" x2="80" y2="50" stroke="#333" stroke-width="2" />
<line x1="80" y1="70" x2="660" y2="70" stroke="#999" stroke-width="1" stroke-dasharray="5,4" />
<text x="70" y="74" text-anchor="end" font-size="12">1.0</text>
<text x="70" y="254" text-anchor="end" font-size="12">0</text>
<text x="70" y="160" text-anchor="end" font-size="12">0.5</text>
<path d="M 80 250 C 160 235, 220 170, 300 120 S 480 80, 650 72" fill="none" stroke="#1f77b4" stroke-width="3" />
<text x="640" y="60" text-anchor="end" font-size="12" fill="#666">No interference (CoC = 1)</text>
<text x="360" y="285" text-anchor="middle" font-size="13">Distance between the two intervals (cM)</text>
<text x="30" y="150" text-anchor="middle" font-size="13" transform="rotate(-90 30 150)">Coefficient of coincidence</text>
<text x="140" y="215" font-size="12" fill="#1f77b4">Strong interference</text>
<text x="140" y="230" font-size="12" fill="#1f77b4">(CoC near 0)</text>
<text x="480" y="115" font-size="12" fill="#1f77b4">Interference decays</text>
<text x="480" y="130" font-size="12" fill="#1f77b4">with distance</text>
</svg>

---

### Common Pitfalls

1. **Treating a single CoC as a chromosome-wide constant.** CoC depends on interval size and position.
2. **Using too few progeny.** Small expected DCO numbers produce unreliable CoC.
3. **Computing recombination fractions without including DCO progeny** in each interval, which underestimates $r$ and distorts the expected DCO frequency.
4. **Confusing interference with coincidence** (they sum to 1).
5. **Attributing apparent negative interference to biology** without excluding genotyping error and gene conversion.
6. **Ignoring the two-pathway structure.** A mixture of interfering and non-interfering crossovers makes interference appear weaker than it is within the class I pathway alone.
7. **Applying a mapping function inconsistently** (for example, mixing Haldane- and Kosambi-based distances across studies).
8. **Assuming interference acts between chromosomes.** It is an intrachromosomal phenomenon.

---

### Conclusion

Interference and coincidence describe the non-independence of crossovers along a chromosome. The coefficient of coincidence compares observed double crossovers with the expectation under independence, and interference is its complement; positive interference is the norm in most eukaryotes and reflects a molecular process that spaces class I crossovers through spreading inhibitory signals along the chromosome axis or synaptonemal complex. Interference shapes map-function assumptions, the reliability of genetic distances, and the placement of the obligate crossover required for accurate chromosome segregation. Modern analysis uses the gamma and gamma-sprinkling models, dense-marker crossover data, and cytological markers to quantify interference strength and the contribution of the non-interfering pathway.

**Related Topics**

- Three-point testcross and gene-order determination
- Mapping functions (Haldane, Kosambi, Carter–Falconer) and their derivations
- Class I (ZMM) and class II crossover pathways
- Synaptonemal complex structure and crossover assurance
- Crossover homeostasis and obligate crossover
- Gene conversion and negative interference
- Gamma and gamma-sprinkling statistical models of crossover placement
- Cytological crossover markers (MLH1 foci, chiasmata)
- Sex differences and heterochiasmy in recombination
- Recombination hotspots and PRDM9