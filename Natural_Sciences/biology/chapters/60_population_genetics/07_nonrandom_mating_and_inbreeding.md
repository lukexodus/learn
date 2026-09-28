## Nonrandom Mating and Inbreeding


### Overview

The Hardy-Weinberg principle assumes **random mating (panmixia)**: the probability that two individuals mate is independent of their genotype at the locus of interest and independent of their relatedness. Real populations frequently violate this assumption. **Nonrandom mating** is any pattern in which mating pairs are formed with a probability that depends on genotype, phenotype, or genealogical relationship.

A defining feature of nonrandom mating is that it **changes genotype frequencies but, by itself, does not change allele frequencies**. Mating rearranges alleles into genotypes without creating, destroying, or differentially transmitting them, so $p$ and $q$ stay constant while the proportions of homozygotes and heterozygotes shift. This distinguishes nonrandom mating from mutation, selection, drift, and gene flow, which alter allele frequencies directly. (Nonrandom mating can indirectly alter allele frequencies when combined with selection, for example when inbreeding exposes recessive alleles to selection.)

Three major categories exist:

| Category | Basis of mate choice | Genome-wide effect | Locus-specific effect |
| --- | --- | --- | --- |
| **Inbreeding** | Mating among relatives (genealogical similarity) | Affects all loci alike | Increases homozygosity at all loci |
| **Positive assortative mating** | Mating between similar phenotypes | Limited to loci influencing the trait (and correlated loci) | Increases homozygosity at those loci |
| **Negative (disassortative) mating** | Mating between dissimilar phenotypes | Limited to loci influencing the trait | Increases heterozygosity at those loci |

**Key Points**

- Nonrandom mating alters **genotype frequencies** without altering **allele frequencies** (in the absence of other forces).
- **Inbreeding** raises homozygosity at **all loci** proportionally to the inbreeding coefficient $F$, whereas **assortative mating** raises homozygosity only at loci related to the trait used in mate choice.
- The inbreeding coefficient $F$ is the probability that the two alleles at a locus in an individual are **identical by descent (IBD)**.
- Increased homozygosity exposes recessive deleterious alleles, causing **inbreeding depression**, and can also expose them to purging by selection.
- Inbreeding and small population size are linked: in a finite population, inbreeding accumulates through drift even under random mating.
- Many organisms have evolved mechanisms (dispersal, self-incompatibility, kin recognition) to avoid inbreeding, while others (self-fertilizing plants, some invertebrates) tolerate or exploit it.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Random mating (panmixia)** | Mating in which pairing probability is independent of genotype and relatedness |
| **Nonrandom mating** | Mating in which pairing probability depends on genotype, phenotype, or relatedness |
| **Inbreeding** | Mating between individuals more closely related than average pairs in the population |
| **Outbreeding** | Mating between individuals less closely related than average |
| **Assortative mating** | Nonrandom mating based on phenotypic similarity (positive) or dissimilarity (negative) |
| **Identity by descent (IBD)** | Two alleles are IBD if they are copies of a single ancestral allele |
| **Identity by state (IBS)** | Two alleles are identical in sequence, whether or not from a common ancestor |
| **Inbreeding coefficient ($F$)** | Probability that two alleles at a locus in an individual are IBD |
| **Coefficient of coancestry / kinship ($\theta$ or $f_{xy}$)** | Probability that an allele drawn from individual $x$ and one drawn from $y$ are IBD; equals the inbreeding coefficient of their offspring |
| **Coefficient of relationship ($r$)** | Proportion of alleles shared IBD between two individuals (twice the kinship coefficient in the absence of inbreeding) |
| **Self-fertilization (selfing)** | Union of gametes from the same individual, the most extreme form of inbreeding |
| **Inbreeding depression** | Reduction in fitness or trait value in inbred offspring relative to outbred offspring |
| **Heterosis (hybrid vigor)** | Superior performance of outbred hybrids relative to inbred parents |
| **Purging** | Reduction in deleterious recessive allele frequency due to selection acting on homozygotes exposed by inbreeding |
| **Autozygosity** | Homozygosity due to IBD alleles |
| **Runs of homozygosity (ROH)** | Long contiguous stretches of homozygous genotypes indicating IBD segments |
| **Wahlund effect** | Apparent heterozygote deficit from pooling subpopulations with different allele frequencies |
| **Panmictic index** | $1 - F$; the proportion of heterozygosity retained relative to random mating |

### Mathematical Framework

#### Genotype Frequencies Under Inbreeding

Let an autosomal biallelic locus have allele frequencies $p$ and $q = 1 - p$, and let $F$ be the inbreeding coefficient of the population (average probability of IBD within individuals). Wright's generalization of Hardy-Weinberg gives:

$$f_{AA} = p^2 + F\,pq, \qquad f_{Aa} = 2pq\,(1 - F), \qquad f_{aa} = q^2 + F\,pq$$

Derivation: with probability $F$, the two alleles in an individual are IBD, so the genotype is $AA$ with probability $p$ and $aa$ with probability $q$ (never heterozygous). With probability $1 - F$, the alleles are independent and the genotype follows Hardy-Weinberg. Therefore:

$$f_{AA} = F\,p + (1 - F)\,p^2 = p^2 + F\,p(1-p) = p^2 + Fpq$$

Observations:

- **Allele frequencies do not change:** $f_{AA} + \tfrac{1}{2}f_{Aa} = p^2 + Fpq + pq(1-F) = p^2 + pq = p$.
- **Heterozygosity is reduced** by the factor $(1 - F)$ relative to Hardy-Weinberg expectation.
- **At $F = 1$:** $f_{Aa} = 0$, and the population consists only of homozygotes ($p$ of $AA$ and $q$ of $aa$).

**Example**

A locus has $p = 0.6$, $q = 0.4$. Compare genotype frequencies at $F = 0$, $F = 0.25$, and $F = 0.5$.

| $F$ | $f_{AA}$ | $f_{Aa}$ | $f_{aa}$ |
| --- | --- | --- | --- |
| 0 | 0.360 | 0.480 | 0.160 |
| 0.25 | $0.36 + 0.25(0.24) = 0.420$ | $0.48 \times 0.75 = 0.360$ | $0.16 + 0.06 = 0.220$ |
| 0.5 | $0.36 + 0.12 = 0.480$ | $0.48 \times 0.5 = 0.240$ | $0.16 + 0.12 = 0.280$ |

**Output**

As $F$ increases, heterozygotes decline and both homozygotes increase in proportion, while the allele frequency remains 0.6 in every case (for example, at $F = 0.5$: $0.48 + 0.12 = 0.60$).

```python
def genotype_freqs_inbreeding(p, F):
    q = 1 - p
    return p**2 + F * p * q, 2 * p * q * (1 - F), q**2 + F * p * q

for F in (0.0, 0.25, 0.5, 1.0):
    aa, ab, bb = genotype_freqs_inbreeding(0.6, F)
    print(f"F={F:.2f}: AA={aa:.3f}, Aa={ab:.3f}, aa={bb:.3f}, sum={aa+ab+bb:.3f}, p={aa + ab/2:.3f}")
```

#### Estimating $F$ From Heterozygosity

Given observed heterozygosity $H_o$ and expected heterozygosity under random mating $H_e = 2pq$:

$$\hat{F} = 1 - \frac{H_o}{H_e}$$

This is the **fixation index** $F_{IS}$ (individual relative to subpopulation). Positive values indicate a heterozygote deficit (inbreeding, assortative mating, or the Wahlund effect), and negative values indicate a heterozygote excess.

**Example**

A locus has $p = 0.5$ (so $H_e = 0.5$) and $H_o = 0.35$.

$$\hat{F} = 1 - \frac{0.35}{0.50} = 0.30$$

#### Approach to Equilibrium Under Regular Systems of Mating

**Selfing.** With complete self-fertilization, heterozygosity is halved each generation:

$$H_t = \tfrac{1}{2}H_{t-1} \quad\Rightarrow\quad H_t = H_0\,(1/2)^t$$

The inbreeding coefficient follows:

$$F_t = \frac{1}{2}\,(1 + F_{t-1})$$

which approaches 1 rapidly: $F_1 = 0.5$, $F_2 = 0.75$, $F_3 = 0.875$, $F_4 = 0.9375$.

**Partial selfing.** If a proportion $s$ of matings are self-fertilizations and $(1-s)$ are random outcrossing, the equilibrium inbreeding coefficient is:

$$F_{eq} = \frac{s}{2 - s}$$

**Example**

A plant species with $s = 0.8$ has $F_{eq} = \dfrac{0.8}{1.2} = 0.667$. A species with $s = 0.2$ has $F_{eq} = 0.2/1.8 = 0.111$.

**Regular systems of inbreeding.** Approximate rates of approach to homozygosity per generation differ by system:

| Mating system | $F$ after generations 1, 2, 3, 4 | Asymptotic rate of loss of heterozygosity |
| --- | --- | --- |
| Selfing | 0.500, 0.750, 0.875, 0.938 | 0.5 |
| Full-sib mating | 0.250, 0.375, 0.500, 0.594 | Approximately 0.191 (root of $x^2 = \frac{1}{4}x + \frac{1}{4}$, giving $\lambda \approx 0.809$; heterozygosity retained factor) |
| Half-sib mating | 0.125, 0.219, 0.305, 0.381 | About 0.1 per generation, slower |
| First-cousin mating (continued) | Lower still | Slower approach |

For continued full-sib mating, heterozygosity is retained at a per-generation factor of about 0.809, so it declines by about 19.1% per generation asymptotically. [Inference] The exact transient values depend on the starting pedigree, and the asymptotic rate is what is quoted in standard genetics texts.

```python
def selfing_F(generations):
    F = 0.0
    out = [F]
    for _ in range(generations):
        F = 0.5 * (1 + F)
        out.append(F)
    return out

def full_sib_F(generations):
    # Recurrence: F_t = 0.25 * (1 + 2*F_{t-1} + F_{t-2})
    F = [0.0, 0.0]
    for _ in range(generations):
        F.append(0.25 * (1 + 2 * F[-1] + F[-2]))
    return F[1:]

print("Selfing:", [round(x, 3) for x in selfing_F(5)])
print("Full-sib:", [round(x, 3) for x in full_sib_F(5)])
```

#### Calculating $F$ From a Pedigree (Path Method)

The inbreeding coefficient of an individual $X$ whose parents share common ancestors is computed by summing over all paths connecting the parents through each common ancestor:

$$F_X = \sum_{i} \left(\tfrac{1}{2}\right)^{n_i + 1}\,(1 + F_{A_i})$$

where $n_i$ is the number of individuals in the path (parents of $X$ and all intervening individuals up to and including the common ancestor), and $F_{A_i}$ is the inbreeding coefficient of the common ancestor $A_i$. Equivalent statements use the number of segregation steps.

**Kinship-based formulation.** The inbreeding coefficient of an individual equals the kinship coefficient of its parents:

$$F_X = f_{\text{sire, dam}}$$

**Standard examples (non-inbred common ancestors):**

| Relationship of parents | $F$ of offspring | Coefficient of relationship $r$ of the parents |
| --- | --- | --- |
| Parent and offspring | 1/4 | 1/2 |
| Full siblings | 1/4 | 1/2 |
| Half-siblings | 1/8 | 1/4 |
| Uncle and niece (or aunt and nephew) | 1/8 | 1/4 |
| First cousins | 1/16 | 1/8 |
| Second cousins | 1/64 | 1/32 |
| Double first cousins | 1/8 | 1/4 |

**Example: Path method for first cousins**

Parents $P_1$ and $P_2$ are first cousins sharing grandparents $G_1$ and $G_2$. There are two common ancestors, and each contributes one path: $P_1 \to$ parent $\to G \to$ parent $\to P_2$. Each path includes 5 individuals ($P_1$, one parent of $P_1$, $G$, one parent of $P_2$, $P_2$), so $n = 5$ and the contribution is $(1/2)^{5}$... in the individual-count formulation this becomes $(1/2)^{n}$ with $n = 5$ per path, giving:

$$F = 2 \times \left(\tfrac{1}{2}\right)^{5} = \frac{2}{32} = \frac{1}{16} = 0.0625$$

**Output**

The offspring of first cousins has a 6.25% probability of being homozygous by descent at any given locus.

```python
def F_first_cousins():
    # Two common ancestors (the shared grandparents), one path each, 5 individuals per path
    return 2 * (0.5) ** 5

def F_full_sibs():
    # Two common ancestors (the shared parents), one path each, 3 individuals per path
    return 2 * (0.5) ** 3

print(f"First cousins: F = {F_first_cousins():.4f}")
print(f"Full sibs:     F = {F_full_sibs():.4f}")
```

#### Inbreeding in Finite Populations

Even with random mating, a finite population accumulates inbreeding because individuals share ancestors by chance. The inbreeding coefficient rises as:

$$F_t = 1 - \left(1 - \frac{1}{2N_e}\right)^t \approx 1 - e^{-t/(2N_e)}$$

or in recursive form:

$$F_t = \frac{1}{2N_e} + \left(1 - \frac{1}{2N_e}\right)F_{t-1}$$

The rate of inbreeding per generation is $\Delta F = \dfrac{1}{2N_e}$. Conservation genetics often sets targets of $\Delta F \leq 1\%$ per generation (corresponding to $N_e \geq 50$) to limit short-term inbreeding depression. [Inference] These are heuristics and appropriate thresholds depend on the species and management goals.

**Example**

A captive population with $N_e = 25$ accumulates $\Delta F = 1/50 = 2\%$ per generation. After 10 generations: $F_{10} = 1 - 0.98^{10} = 1 - 0.817 = 0.183$.

#### Population Substructure and $F$-Statistics

Wright's hierarchical **$F$-statistics** partition inbreeding-like effects across levels:

$$(1 - F_{IT}) = (1 - F_{IS})(1 - F_{ST})$$

- $F_{IS}$: inbreeding of individuals relative to their subpopulation (nonrandom mating within subpopulations).
- $F_{ST}$: differentiation among subpopulations (drift and limited gene flow).
- $F_{IT}$: overall inbreeding of individuals relative to the total population.

**Example**

$F_{IS} = 0.10$ and $F_{ST} = 0.05$. Then $1 - F_{IT} = 0.90 \times 0.95 = 0.855$, so $F_{IT} = 0.145$.

The **Wahlund effect** produces an apparent heterozygote deficit when subpopulations with different allele frequencies are pooled in a sample. For equal-sized subpopulations with allele frequencies $p_i$, the deficit in pooled heterozygosity relative to the pooled Hardy-Weinberg expectation is $2\,\text{Var}(p)$.

### Assortative and Disassortative Mating

#### Positive Assortative Mating

In positive assortative mating, individuals preferentially mate with phenotypically similar partners. If the phenotype is determined by genotype at a locus, matings between like genotypes are more frequent than under random mating, leading to a **deficit of heterozygotes** at that locus and, potentially, at loci correlated with the trait. Allele frequencies remain unchanged.

**Complete assortative mating for a recessive trait (illustrative):** Suppose $aa$ individuals mate only with other $aa$ individuals, whereas dominant-phenotype individuals ($AA$ and $Aa$) mate at random among themselves. Over generations, $aa$ genotype frequency rises above $q^2$ and heterozygote frequency falls, though at a rate slower than under selfing because only one phenotypic class is constrained.

**Human examples of assortative mating:**

- **Height:** Modest positive correlation between spouses in many populations.
- **Educational attainment and cognitive test performance:** Documented positive correlations between spouses. Genomic studies report assortative mating signatures in polygenic scores for educational attainment and for some other traits. [Inference] The extent to which correlations reflect direct assortment on the trait, social homogamy, or convergence over time varies between studies.
- **Skin color, religion, and social background:** Frequently show positive assortment in many societies.

**Genetic consequences of assortative mating for quantitative traits:**

- Increases **additive genetic variance** ($V_A$) in the trait and the genetic correlation between spouses at trait-influencing loci.
- Inflates the resemblance between relatives and can bias heritability estimates from family studies if unaccounted for.
- Generates **linkage disequilibrium** between trait-increasing alleles across the genome (Wright's gametic phase disequilibrium), which is partly reversed each generation by recombination but partly retained.

At equilibrium under positive assortative mating with spousal phenotypic correlation $\rho$ for a highly heritable trait, the increase in genetic variance can be approximated by a factor related to $1/(1 - \rho\,h^2)$, where $h^2$ is heritability. [Inference] Exact expressions depend on the genetic architecture and assumptions such as additivity, and they vary in the literature.

#### Negative (Disassortative) Mating

Individuals preferentially mate with phenotypically dissimilar partners. At the relevant locus, this increases heterozygosity relative to Hardy-Weinberg expectations.

**Examples**

- **Self-incompatibility systems in plants:** The S-locus in many flowering plants prevents fertilization when pollen and pistil share an S-allele, enforcing outcrossing and maintaining very large numbers of S-alleles by negative frequency-dependent selection.
- **MHC-dependent mate choice:** Evidence in several vertebrates (mice, sticklebacks, some humans in studies) that individuals prefer mates with dissimilar MHC genotypes, possibly increasing offspring heterozygosity at immune loci and avoiding inbreeding. [Inference] Findings in humans are mixed and contested.
- **Mating-type systems in fungi and some protists:** Only compatible mating types can mate, enforcing outcrossing between types.

#### Comparison of Inbreeding and Assortative Mating

| Feature | Inbreeding | Positive assortative mating |
| --- | --- | --- |
| Basis | Genealogical relatedness | Phenotypic similarity |
| Loci affected | All loci genome-wide | Loci affecting the trait, plus correlated loci |
| Genotype frequency change | Homozygosity increases at all loci | Homozygosity increases at trait-related loci |
| Allele frequency change | None (alone) | None (alone) |
| Expression of recessive deleterious alleles | Genome-wide increase | Limited to related loci |
| Inbreeding depression | Yes | Not typically, unless deleterious loci are involved |

### Inbreeding Depression and Its Genetic Basis

#### Definition and Measurement

Inbreeding depression (ID) is the reduction in mean fitness or trait value in inbred individuals relative to outbred individuals. A common measure for a fitness component $W$ is:

$$\delta = 1 - \frac{W_{\text{inbred}}}{W_{\text{outbred}}}$$

For a given inbreeding coefficient $F$, the expected fitness under a log-linear model is:

$$\ln W_F = \ln W_0 - B\,F$$

where $B$ is the **inbreeding load**, the slope of log fitness on $F$. The **number of lethal equivalents** ($2B$ for the diploid genome when $B$ is defined per gamete) is a common metric: one lethal equivalent is a group of deleterious alleles that would cause death on average if homozygous. In a review of captive mammal populations (Ralls et al., 1988), the median number of lethal equivalents per gamete for juvenile survival was about 3 (with substantial variation), and humans show estimated values in a similar range in some datasets. [Inference] Estimates vary widely among species, traits, environments, and estimation methods.

**Example**

With $B = 3$ per diploid genome for survival, offspring of full-sibs ($F = 0.25$) have expected relative survival:

$$\frac{W_F}{W_0} = e^{-3 \times 0.25} = e^{-0.75} \approx 0.47$$

**Output**

Survival in full-sib offspring is predicted to be roughly half of that in outbred offspring under this load, though real values differ among species and conditions.

#### Genetic Mechanisms

Two main hypotheses explain inbreeding depression, and they are not mutually exclusive:

1. **Partial dominance (dominance) hypothesis:** Most deleterious alleles are partially recessive, so their effects are largely hidden in heterozygotes. Inbreeding increases homozygosity, exposing deleterious recessive effects. Many rare deleterious alleles contribute small effects each and a few of large effect contribute lethal or semilethal load.
2. **Overdominance hypothesis:** Heterozygotes have higher fitness than either homozygote at some loci, so increased homozygosity directly reduces fitness. Evidence for widespread true overdominance is limited, though pseudo-overdominance (linked deleterious alleles in repulsion) can mimic it.

Current evidence favors partial dominance as the main contributor, though overdominance may play a role at certain loci (for example, some MHC loci or specific polymorphisms).

#### Quantifying the Effect at a Single Locus

For a locus with a deleterious allele $a$ at frequency $q$, selection coefficient $s$ against $aa$, and dominance coefficient $h$ (heterozygous fitness reduction $hs$), the mean fitness at inbreeding coefficient $F$ is approximately:

$$\bar{w} \approx 1 - s\,(q^2 + F\,pq) - h\,s\,2pq\,(1 - F)$$

The difference between $\bar{w}$ at $F = 0$ and at $F = 1$ (the inbreeding depression at that locus) is:

$$\delta_{\text{locus}} = s\,pq\,\left[\,1 - 2h\,(1 - 2)\cdots\right]$$

More simply, the reduction in mean fitness due to a unit increase in $F$ is:

$$\frac{d\bar{w}}{dF} = -s\,pq\,(1 - 2h)$$

so inbreeding depression at a locus is proportional to $s\,pq\,(1 - 2h)$, which is largest when alleles are recessive ($h$ near 0) and disappears when $h = 0.5$ (additive effects). This shows why **recessive** deleterious alleles are the main source of inbreeding depression.

**Example**

A recessive lethal ($s = 1$, $h = 0$) at $q = 0.02$: $\dfrac{d\bar{w}}{dF} = -1 \times 0.98 \times 0.02 \times 1 = -0.0196$, so full inbreeding ($F = 1$) would reduce mean fitness by about 2% at this single locus. Summed across many such loci across the genome, the total effect can be substantial.

#### Purging

If inbreeding is sustained over multiple generations, selection acts against deleterious recessive alleles as they are exposed in homozygotes, potentially reducing the load. Purging is most effective for **strongly deleterious recessive** alleles and less effective for mildly deleterious ones, which behave as nearly neutral in small populations and can drift to higher frequency. Empirical evidence is mixed:

- Some studies find evidence of purging in captive or naturally small populations (reduced inbreeding depression over generations).
- Others find that purging is slight or absent, and in some cases that fitness declines as mildly deleterious alleles accumulate.

[Inference] Purging efficiency depends on the rate of inbreeding, the dominance and selection coefficients of deleterious alleles, and the environment, so conclusions should be drawn cautiously. Rapid inbreeding tends to produce more inbreeding depression and less purging than slow inbreeding.

#### Environmental Dependence

Inbreeding depression is often **greater under stressful conditions** (harsh climate, competition, disease, poor nutrition) than in benign environments, in part because recessive alleles with small effects become more deleterious under stress. Estimates from benign laboratory conditions may therefore understate inbreeding depression in the wild.

### Inbreeding in Humans

#### Consanguinity

Consanguineous marriages (between second cousins or closer) occur in various cultures and are common in some regions. Global estimates suggest that a substantial minority of the world population lives in communities with a tradition of consanguineous marriage, with high frequencies in parts of North Africa, the Middle East, and South Asia. [Inference] Figures vary by source and definition.

Approximate risk increases for first-cousin offspring, relative to unrelated parents, are commonly cited as small in absolute terms but measurable: baseline risk of congenital anomalies or neonatal/childhood mortality is about 2 to 3%, with an excess risk in the range of roughly 1.5 to 3 percentage points for children of first cousins. [Inference] Estimates differ among studies and populations.

**Autosomal recessive disease risk.** For a recessive disease with allele frequency $q$ and first-cousin mating ($F = 1/16$), the probability of an affected child is:

$$P(\text{affected}) = q^2 + F\,pq \approx q^2 + \frac{q}{16}$$

For rare alleles, the second term dominates. With $q = 0.01$: $q^2 = 10^{-4}$ and $Fpq = 0.0625 \times 0.0099 = 6.2 \times 10^{-4}$, so risk is about $7.2 \times 10^{-4}$, about 7 times higher than for unrelated parents. With $q = 0.001$, the ratio rises to roughly 63 times higher.

**Output**

The relative risk from consanguinity is larger for rarer recessive alleles, though the absolute risk remains low in each case.

```python
def p_affected(q, F):
    p = 1 - q
    return q**2 + F * p * q

for q in (0.1, 0.01, 0.001):
    r0 = p_affected(q, 0.0)
    r1 = p_affected(q, 1/16)
    print(f"q={q:<6} unrelated={r0:.2e}  first cousins={r1:.2e}  relative risk={r1/r0:.1f}")
```

#### Runs of Homozygosity

Genomic data reveal **runs of homozygosity (ROH)**, long stretches of homozygous genotypes arising from IBD segments. The total length of long ROH (for example, above 1.5 Mb or 5 Mb, thresholds vary) estimates individual autozygosity:

$$F_{ROH} = \frac{\text{total length of ROH}}{\text{length of autosomal genome covered}}$$

Longer ROH indicate more recent common ancestors, since recombination breaks IBD segments over generations. The expected length of an IBD segment inherited from a common ancestor $g$ meioses back is approximately $\dfrac{100}{g}$ cM (with the exact expression depending on assumptions). This makes ROH useful for detecting recent inbreeding, small population history, and founder effects, and for disease gene mapping ("homozygosity mapping") in consanguineous families.

**Genomic estimators of $F$:**

| Estimator | Basis |
| --- | --- |
| $F_{ROH}$ | Proportion of genome in long ROH |
| $F_{HOM}$ | Excess homozygosity relative to expectation from allele frequencies |
| $F_{GRM}$ | Diagonal of the genomic relationship matrix minus 1 |
| Pedigree $F$ | Genealogical path method |

Genomic estimates often capture inbreeding from deeper ancestors and Mendelian sampling variation in realized autozygosity, which pedigree estimates miss.

### Inbreeding in Plants and Animals

#### Selfing in Plants

Mating systems in flowering plants range from obligate outcrossing to predominant selfing.

| System | Typical $s$ | Genetic consequences |
| --- | --- | --- |
| Obligate outcrossing (self-incompatibility) | 0 | High heterozygosity, high genetic load masked |
| Mixed mating | intermediate | Intermediate $F_{eq}$, partial purging |
| Predominant selfing (e.g., *Arabidopsis thaliana*, many grasses, *Caenorhabditis elegans* in animals) | close to 1 | High homozygosity, reduced effective recombination and effective population size, purging of strongly deleterious alleles, reduced inbreeding depression |

**Selfing and effective size.** Complete selfing reduces effective population size to about half: $N_e \approx N/2$ under selfing versus $N$ under random mating at equilibrium, also increasing linkage disequilibrium and reducing the efficacy of selection (through linked selection). Selfing evolves readily in plants because of the **automatic transmission advantage** (a selfing genotype passes copies through both pollen and ovules) and reproductive assurance when mates or pollinators are scarce. Selfing is opposed by inbreeding depression: a rare selfing mutant spreads if inbreeding depression $\delta < 1/2$ (Fisher's condition, under simple assumptions). [Inference] The condition holds under a simple model (ignoring pollen discounting and other complications).

**Corn (maize) inbreeding and hybrid vigor.** Repeated selfing of maize lines causes inbreeding depression (reduced vigor and yield), and crossing distinct inbred lines yields F1 hybrids with higher yield than either parent (**heterosis**). This forms the basis of modern hybrid seed production. Explanations of heterosis include dominance (masking of deleterious recessive alleles from each parent), overdominance at some loci, and epistasis.

#### Inbreeding in Animals and Avoidance Mechanisms

Many animals exhibit **inbreeding avoidance**:

- **Sex-biased dispersal:** In many mammals, males disperse farther from the natal area; in many birds, females disperse.
- **Kin recognition and mate choice:** Olfactory or MHC-based cues, familiarity, or the Westermarck effect in humans (reduced sexual attraction between individuals reared closely in childhood).
- **Delayed maturation or reproductive suppression** in family groups.
- **Pre- and post-copulatory mechanisms:** Cryptic female choice, sperm competition with unrelated males' sperm favored in some species.

Some species have evolved tolerance of inbreeding, often after purging (for example, naked mole-rats have very high relatedness in colonies and some social insects with haplodiploidy). In haplodiploid Hymenoptera (ants, bees, wasps), males are haploid, so deleterious recessive alleles are exposed each generation in males, which may facilitate purging and permit tolerance of inbreeding.

### Nonrandom Mating and Selection: Interactions

#### Inbreeding Exposes Genetic Variation to Selection

Because inbreeding increases homozygosity, recessive variants are exposed to selection more often. The rate of allele frequency change under selection against a recessive allele increases with $F$:

$$\Delta q \approx -\frac{s\,q\,(1-q)\,\left[q + F(1-q)\right]}{1 - s\,(q^2 + F\,q(1-q))} \quad\text{(approximate, recessive selection in an inbred population)}$$

so selection against recessive deleterious alleles is **more efficient** in inbred populations, an argument for purging.

#### Effective Population Size and Recombination Under Inbreeding

Inbreeding, particularly selfing, reduces effective recombination because crossing over between identical homologous chromosomes produces no new haplotypes. This increases linkage disequilibrium and can reduce the efficiency of selection through hitchhiking and background selection.

### Simulation: Inbreeding, Heterozygosity, and Genetic Load

```python
import numpy as np

rng = np.random.default_rng(101)

def simulate_selfing_load(generations, q0, s, h, L=200, N=2000, replicates=20):
    """
    Simulate L independent biallelic loci with a deleterious allele at frequency q0.
    Population starts randomly mating (Hardy-Weinberg), then reproduces by 100% selfing.
    Track mean heterozygosity and mean fitness (multiplicative across loci).
    """
    hets = np.zeros((replicates, generations + 1))
    fits = np.zeros((replicates, generations + 1))
    for r in range(replicates):
        # genotypes: array of shape (N, L) with values 0, 1, 2 = copies of deleterious allele
        pop = rng.binomial(2, q0, size=(N, L))
        for g in range(generations + 1):
            hets[r, g] = np.mean(pop == 1)
            # multiplicative fitness across loci: aa -> 1-s, Aa -> 1-hs
            w_locus = np.where(pop == 2, 1 - s, np.where(pop == 1, 1 - h * s, 1.0))
            w_ind = np.prod(w_locus, axis=1)
            fits[r, g] = w_ind.mean()
            if g == generations:
                break
            # selection: choose parents proportional to fitness
            probs = w_ind / w_ind.sum()
            parents = rng.choice(N, size=N, p=probs)
            # selfing: each offspring gets one allele from each of two gametes of the same parent
            par = pop[parents]
            # gamete allele: 0 -> 0, 2 -> 1, 1 -> Bernoulli(0.5)
            def gamete(g_array):
                out = np.where(g_array == 2, 1, 0)
                het_mask = g_array == 1
                out = out + (het_mask & (rng.random(g_array.shape) < 0.5))
                return out
            pop = gamete(par) + gamete(par)
    return hets.mean(axis=0), fits.mean(axis=0)

het, fit = simulate_selfing_load(generations=8, q0=0.05, s=0.5, h=0.05)
for g in range(9):
    print(f"gen {g}: mean heterozygosity per locus={het[g]:.4f}, mean fitness={fit[g]:.4f}")
```

**Output**

Results depend on the random seed and parameters, but the qualitative pattern is that mean heterozygosity per locus halves each generation under selfing (before accounting for selection), while mean fitness first declines because recessive deleterious alleles are exposed, and may then partially recover as selection purges strongly deleterious recessive alleles. The magnitude of recovery depends on $s$, $h$, and the number of loci, and with many mildly deleterious loci, purging is incomplete.

### Illustrations

```mermaid
flowchart TD
    A[Nonrandom mating] --> B{Basis of mate choice}
    B -->|Relatedness| C[Inbreeding]
    B -->|Phenotypic similarity| D[Positive assortative mating]
    B -->|Phenotypic dissimilarity| E[Negative assortative mating]
    C --> F[Homozygosity increases at ALL loci]
    D --> G[Homozygosity increases at trait-related loci]
    E --> H[Heterozygosity increases at trait-related loci]
    F --> I[Allele frequencies unchanged, genotype frequencies change]
    G --> I
    H --> I
    F --> J[Recessive deleterious alleles exposed]
    J --> K[Inbreeding depression]
    J --> L[Purging by selection]
    K --> M[Reduced fitness, higher extinction risk in small populations]
    L --> N[Partial recovery in fitness for strongly deleterious alleles]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif">
<title>Genotype Frequencies Versus Inbreeding Coefficient (svg_diagram)</title>
<rect width="640" height="340" fill="#fbfcff" />
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold">Genotype Frequencies Versus Inbreeding Coefficient (svg_diagram)</text>

<line x1="80" y1="280" x2="580" y2="280" stroke="#333" stroke-width="2" />
<line x1="80" y1="280" x2="80" y2="60" stroke="#333" stroke-width="2" />
<text x="330" y="318" text-anchor="middle" font-size="13">Inbreeding coefficient (F)</text>
<text x="28" y="170" font-size="13" transform="rotate(-90 28 170)" text-anchor="middle">Genotype frequency (p = 0.5)</text>
<text x="80" y="296" text-anchor="middle" font-size="11">0</text>
<text x="330" y="296" text-anchor="middle" font-size="11">0.5</text>
<text x="580" y="296" text-anchor="middle" font-size="11">1.0</text>
<text x="70" y="284" text-anchor="end" font-size="11">0</text>
<text x="70" y="174" text-anchor="end" font-size="11">0.25</text>
<text x="70" y="64" text-anchor="end" font-size="11">0.5</text>

<line x1="80" y1="60" x2="580" y2="280" stroke="#c62828" stroke-width="3" />
<text x="180" y="105" font-size="13" fill="#c62828">Aa: 2pq(1 - F)</text>

<line x1="80" y1="170" x2="580" y2="60" stroke="#1565c0" stroke-width="3" />
<text x="400" y="88" font-size="13" fill="#1565c0">AA and aa: p² + Fpq (each)</text>

<text x="330" y="335" text-anchor="middle" font-size="11">Allele frequency stays 0.5 throughout; only genotype frequencies change</text>
</svg>

### Worked Example: Comprehensive Analysis of an Inbred Captive Population

**Scenario:** A zoo population of an endangered mammal was founded by 6 unrelated individuals and has been maintained for several generations. Genotyping at a neutral microsatellite locus in the current adults gives the following counts (n = 100): $AA = 46$, $Aa = 28$, $aa = 26$. A separate recessive disorder affects 1.5% of individuals (all $aa$ genotype at a disease locus).

**Step 1: Allele frequencies at the microsatellite biallelic locus**

$$p = \frac{2(46) + 28}{200} = \frac{120}{200} = 0.60, \qquad q = 0.40$$

**Step 2: Expected versus observed heterozygosity**

- $H_e = 2pq = 0.48$
- $H_o = 28/100 = 0.28$

**Step 3: Estimate $F_{IS}$**

$$\hat{F} = 1 - \frac{0.28}{0.48} = 0.417$$

**Step 4: Check that genotype counts match the inbreeding-adjusted expectation**

Expected with $F = 0.417$: $f_{AA} = 0.36 + 0.417 \times 0.24 = 0.460$, $f_{Aa} = 0.48 \times 0.583 = 0.280$, $f_{aa} = 0.16 + 0.100 = 0.260$, matching the observed 46, 28, 26.

**Step 5: Predict the effect on the recessive disorder**

The frequency of the disorder is $0.015 = q_d^2 + F\,p_d q_d$. Solving with $F = 0.417$ for $q_d$: try $q_d = 0.06$, $q_d^2 + 0.417 \times 0.94 \times 0.06 = 0.0036 + 0.0235 = 0.0271$ (too high). Try $q_d = 0.035$: $0.001225 + 0.417 \times 0.965 \times 0.035 = 0.001225 + 0.01408 = 0.01530$. So $q_d \approx 0.035$. Under random mating with the same allele frequency, the disorder frequency would be $q_d^2 = 0.0012$, roughly 12 times lower.

**Step 6: Management response**

- **Reduce $F$ growth:** Manage breeding to minimize mean kinship (using pedigrees or genomic relatedness), equalize founder representation, and equalize family sizes to raise $N_e$.
- **Reduce the rate of inbreeding:** Target $\Delta F \leq 1\%$ per generation, which requires $N_e \geq 50$.
- **Introduce unrelated individuals** (genetic rescue) where feasible, considering the risk of outbreeding depression if sources are highly divergent.
- **Avoid pairings of carriers:** If carriers of the disorder can be identified, pair carriers with noncarriers.

**Output**

The population has $F \approx 0.42$, meaning heterozygosity is reduced by about 42% relative to random mating, and the recessive disorder is expected to be about 12 times more common than under random mating at the same allele frequency, illustrating how inbreeding exposes recessive alleles without changing allele frequencies.

```python
import numpy as np

n_AA, n_Aa, n_aa = 46, 28, 26
N = n_AA + n_Aa + n_aa
p = (2 * n_AA + n_Aa) / (2 * N)
q = 1 - p
He, Ho = 2 * p * q, n_Aa / N
F = 1 - Ho / He
print(f"p={p:.2f}, q={q:.2f}, He={He:.3f}, Ho={Ho:.3f}, F={F:.3f}")

# Solve q_d from disease frequency d = q^2 + F*(1-q)*q  (quadratic in q)
d = 0.015
a, b, c = (1 - F), F, -d
q_d = (-b + np.sqrt(b**2 - 4 * a * c)) / (2 * a)
print(f"Disease allele frequency q_d = {q_d:.3f}")
print(f"Expected affected under random mating: {q_d**2:.4f}  vs observed {d:.4f}")
```

### Common Misconceptions

- **Misconception:** "Inbreeding changes allele frequencies."

  **Clarification:** Inbreeding alone changes genotype frequencies (more homozygotes, fewer heterozygotes) but not allele frequencies. Allele frequencies change only through mutation, selection, drift, or gene flow, though inbreeding can interact with selection by exposing recessive alleles.
- **Misconception:** "Inbreeding creates harmful mutations."

  **Clarification:** Inbreeding does not create mutations. It increases the chance that existing recessive deleterious alleles are present in two copies, thereby expressing their effects.
- **Misconception:** "Inbreeding is always harmful."

  **Clarification:** Effects depend on the genetic load of the population. Inbreeding depression is common but variable, and some populations that have inbred for long periods have purged much of their strongly deleterious load. Selfing species (and inbred crop lines) persist and can thrive, though they may lose adaptability.
- **Misconception:** "Assortative mating and inbreeding are the same."

  **Clarification:** Inbreeding is based on relatedness and affects the whole genome, whereas assortative mating is based on phenotype and mainly affects loci related to the trait.
- **Misconception:** "Only close relatives mate in inbred populations."

  **Clarification:** In small populations, all individuals are relatively related, so random mating leads to inbreeding through drift. Inbreeding is measured relative to a reference population, and the choice of reference determines the estimated $F$.
- **Misconception:** "Heterozygote deficit always means inbreeding."

  **Clarification:** A heterozygote deficit can also arise from population substructure (Wahlund effect), null alleles, genotyping errors, or selection. Multi-locus and genome-wide patterns help distinguish these causes.
- **Misconception:** "Outbreeding is always beneficial."

  **Clarification:** Crosses between very divergent populations can cause outbreeding depression through disruption of local adaptation or co-adapted gene complexes.

### Limitations and Caveats

- The formulas $f_{AA} = p^2 + Fpq$, etc. assume a single value of $F$ applies to all individuals, whereas real populations have individual variation in $F$, and the population average may hide heterogeneity.
- Pedigree-based $F$ depends on pedigree depth and accuracy and is relative to an assumed founder base population with $F = 0$. Genomic estimates may differ because of deeper ancestry and stochastic variation.
- Estimates of lethal equivalents and inbreeding load vary widely by species, trait, environment, and method, and values cited are illustrative.
- Purging is not guaranteed and depends on the rate of inbreeding, dominance, and selection coefficients. Predictions from single-locus models do not fully capture multilocus dynamics.
- Assortative mating results depend on the assumed genetic architecture, and estimates of spousal correlations and their genetic causes differ across studies and populations.
- Estimated risks for consanguineous unions in humans vary by population, baseline disease burden, and study design, and should be interpreted within a genetic counseling context.
- Simulations use simplified assumptions (independent loci, constant size, discrete generations), and outputs vary with parameters and random seeds.

### Study Summary Table

| Concept | Formula or Statement | Notes |
| --- | --- | --- |
| Genotype frequencies with inbreeding | $p^2 + Fpq$, $2pq(1-F)$, $q^2 + Fpq$ | Allele frequencies unchanged |
| Estimating $F$ | $\hat{F} = 1 - H_o/H_e$ | Also written $F_{IS}$ |
| Selfing recursion | $F_t = \tfrac{1}{2}(1 + F_{t-1})$ | Heterozygosity halves each generation |
| Partial selfing equilibrium | $F_{eq} = s/(2 - s)$ | $s$ = selfing rate |
| Finite population inbreeding | $F_t = 1 - (1 - 1/2N_e)^t$ | $\Delta F = 1/(2N_e)$ |
| Hierarchical $F$-statistics | $(1-F_{IT}) = (1-F_{IS})(1-F_{ST})$ | Wright's partition |
| $F$ of offspring of relatives | Full sibs 1/4, half sibs 1/8, first cousins 1/16 | Assuming non-inbred ancestors |
| Recessive disease risk | $q^2 + Fpq$ | Relative risk greater for rare alleles |
| Inbreeding depression (log-linear) | $\ln W_F = \ln W_0 - BF$ | $B$ = inbreeding load |
| Locus-level depression | $-s\,pq\,(1 - 2h)$ per unit $F$ | Largest for recessive alleles |
| Wahlund deficit | $2\,\text{Var}(p)$ | Not inbreeding per se |
| $F_{ROH}$ | ROH length / genome length | Genomic autozygosity |
| Fisher's selfing condition | Selfing favored if $\delta < 1/2$ | Simplified model |

**Conclusion**

Nonrandom mating alters the distribution of alleles into genotypes without changing allele frequencies. Inbreeding, defined by genealogical relatedness, raises homozygosity across the entire genome in proportion to the inbreeding coefficient $F$, with heterozygosity reduced by the factor $(1 - F)$; assortative mating produces homozygote excess or heterozygote excess only at loci connected to the trait used in mate choice. Increased homozygosity exposes recessive deleterious alleles, generating inbreeding depression that is greatest under stress and in populations with a large masked load, while sustained inbreeding can partially purge strongly deleterious alleles. Inbreeding accumulates inevitably in small populations through drift, connecting it closely to effective population size, conservation genetics, and captive management. Pedigree, heterozygosity, and runs-of-homozygosity approaches allow $F$ to be estimated, and interpretation requires distinguishing true inbreeding from population structure, genotyping artifacts, and selection.

**Related Topics**

- Hardy Weinberg Equilibrium
- Genetic Drift
- Effective Population Size and Its Estimation
- Founder Effect and Bottlenecks
- Gene Flow and Migration
- Population Structure and $F$-Statistics
- Genetic Load, Purging, and Genetic Rescue
- Linkage Disequilibrium and Runs of Homozygosity
- Mating Systems and Sexual Selection
- Conservation Genetics and Captive Breeding