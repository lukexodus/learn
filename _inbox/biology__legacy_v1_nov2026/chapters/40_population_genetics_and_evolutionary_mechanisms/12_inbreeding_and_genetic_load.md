## Inbreeding and Genetic Load


### Overview

**Inbreeding** is mating between individuals more closely related than two randomly chosen members of the population. Its central genetic effect is a rise in **homozygosity by descent (autozygosity)**, which exposes recessive or partially recessive deleterious alleles to selection. **Inbreeding depression** is the resulting decline in the mean fitness of inbred offspring relative to outbred offspring. **Genetic load** is the broader concept: the reduction in a population's mean fitness relative to an optimal genotype, caused by deleterious variation, drift, balancing selection, and other processes.

The two concepts are tightly linked. Part of a population's genetic load is "masked" in heterozygotes. Inbreeding and bottlenecks convert masked load into expressed (realized) load.

**Key Points**

- Inbreeding does not change allele frequencies by itself. It changes genotype frequencies, shifting them from heterozygotes toward homozygotes.
- Inbreeding depression is driven mainly by deleterious recessive (or partially recessive) alleles, with a smaller or contested role for overdominance.
- The Haldane–Muller principle states that, at mutation–selection balance, mutational load depends on the mutation rate and not on the harmfulness of the mutations.
- Small effective population size ($N_e$) increases drift load and inbreeding simultaneously. Selection can purge strongly deleterious recessives, but weakly deleterious alleles are effectively invisible to selection when $N_e s$ is small.

---

### Prerequisite Refreshers

- **Hardy–Weinberg equilibrium (HWE):** In a large, randomly mating population with no selection, mutation, migration, or drift, genotype frequencies for a biallelic locus with allele frequencies $p$ and $q=1-p$ are $p^2$, $2pq$, and $q^2$.
- **Identity by descent (IBD):** Two alleles are IBD if both are copies of the same single ancestral allele. Alleles that are identical in state but not IBD do not contribute to inbreeding.
- **Selection coefficient ($s$) and dominance coefficient ($h$):** For a deleterious allele $a$, relative fitnesses are $AA = 1$, $Aa = 1-hs$, and $aa = 1-s$. When $h=0$ the allele is completely recessive, when $h=1/2$ it is additive, and when $h=1$ it is completely dominant.
- **Effective population size ($N_e$):** The size of an idealized Wright–Fisher population that would experience the same rate of drift as the real population.

---

### Inbreeding

#### The Inbreeding Coefficient

The **inbreeding coefficient** $F$ of an individual is the probability that the two alleles at a randomly chosen autosomal locus are IBD. Equivalently, $F$ is the kinship coefficient $\Phi$ of the individual's parents (the probability that one allele drawn from each parent is IBD):

$$F_{X} = \Phi_{\text{sire},\,\text{dam}}$$

$F$ is always defined relative to a **reference population** (the base population whose founders are assumed unrelated). Its value therefore depends on how deep the pedigree is traced.

#### Effect on Genotype Frequencies

With allele frequencies $p$ and $q$ and inbreeding coefficient $F$, genotype frequencies are:

$$f(AA)=p^2+Fpq,\qquad f(Aa)=2pq(1-F),\qquad f(aa)=q^2+Fpq$$

Allele frequencies are unchanged, since $f(A)=f(AA)+\tfrac{1}{2}f(Aa)=p$. Expected heterozygosity declines linearly:

$$H_F=H_0(1-F)$$

When $F=1$ the population is fully homozygous by descent, and when $F=0$ the genotype frequencies are the Hardy–Weinberg proportions.

#### Calculating F from Pedigrees

**Path-counting formula (Wright):**

$$F_X=\sum_i \left(\tfrac{1}{2}\right)^{n_1+n_2+1}\left(1+F_{A_i}\right)$$

Here the sum runs over every path through a common ancestor $A_i$. $n_1$ and $n_2$ are the numbers of generational steps from the sire and the dam to that ancestor, and $F_{A_i}$ is the inbreeding coefficient of the ancestor itself.

**Tabular (kinship matrix) method:** The numerator relationship matrix $\mathbf{A}$ is built recursively for pedigree members ordered so that parents precede offspring. For individual $i$ with sire $s$ and dam $d$:

- $A_{ii}=1+F_i$, where $F_i=\tfrac{1}{2}A_{sd}$
- $A_{ji}=A_{ij}=\tfrac{1}{2}\left(A_{js}+A_{jd}\right)$ for $j<i$

Unknown parents are treated as unrelated founders and contribute 0.

**Inbreeding coefficients of common mating types (offspring of the mating):**

| Mating | $F$ of offspring |
| --- | --- |
| Selfing | 1/2 |
| Parent × offspring | 1/4 |
| Full siblings | 1/4 |
| Half siblings | 1/8 |
| Uncle × niece (or aunt × nephew) | 1/8 |
| Double first cousins | 1/8 |
| First cousins | 1/16 |
| First cousins once removed | 1/32 |
| Second cousins | 1/64 |

(svg_diagram) The pedigree below illustrates path counting for first-cousin mating.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 350" width="700" height="350" role="img" aria-labelledby="fc-title fc-desc" font-family="sans-serif" font-size="12">
<title id="fc-title">First-Cousin Mating Pedigree (svg_diagram)</title>
<desc id="fc-desc">Pedigree with grandparents G1 and G2, their children P1 and P2, grandchildren X and Y who mate, and inbred offspring Z with F equal to 1/16.</desc>
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">First-Cousin Mating Pedigree (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1.5" fill="none">
<rect x="232" y="42" width="36" height="36" stroke="#c0392b" />
<circle cx="450" cy="60" r="18" stroke="#c0392b" />
<line x1="268" y1="60" x2="432" y2="60" />
<line x1="350" y1="60" x2="350" y2="110" />
<line x1="200" y1="110" x2="500" y2="110" />
<line x1="200" y1="110" x2="200" y2="142" />
<line x1="500" y1="110" x2="500" y2="142" />
<rect x="182" y="142" width="36" height="36" />
<circle cx="500" cy="160" r="18" />
<circle cx="80" cy="160" r="18" />
<rect x="602" y="142" width="36" height="36" />
<line x1="98" y1="160" x2="182" y2="160" />
<line x1="518" y1="160" x2="602" y2="160" />
<line x1="140" y1="160" x2="140" y2="210" />
<line x1="560" y1="160" x2="560" y2="210" />
<circle cx="140" cy="228" r="18" />
<rect x="542" y="210" width="36" height="36" />
<line x1="158" y1="228" x2="542" y2="228" />
<line x1="350" y1="228" x2="350" y2="282" />
<circle cx="350" cy="300" r="18" stroke="#c0392b" fill="#c0392b" fill-opacity="0.25" />
</g>
<g fill="currentColor" stroke="none" text-anchor="middle">
<text x="250" y="64">G1</text>
<text x="450" y="64">G2</text>
<text x="200" y="164">P1</text>
<text x="500" y="164">P2</text>
<text x="80" y="164">U1</text>
<text x="620" y="164">U2</text>
<text x="140" y="232">X</text>
<text x="560" y="232">Y</text>
<text x="350" y="304">Z</text>
</g>
<g fill="currentColor" stroke="none" text-anchor="end">
<text x="690" y="290">Each ancestor: (1/2)^(2+2+1) = 1/32</text>
<text x="690" y="308">Two ancestors (G1, G2): F(Z) = 2 x 1/32 = 1/16</text>
</g>
<text x="20" y="338" fill="currentColor" font-size="11">Square = male, circle = female, red = common ancestors and inbred individual</text>
</svg>

#### Inbreeding in Regular Systems and Finite Populations

**Recurrence relations** give the inbreeding coefficient in generation $t$:

- **Continuous selfing:** $F_t=\tfrac{1}{2}\left(1+F_{t-1}\right)$, so $F_t=1-\left(\tfrac{1}{2}\right)^t$ and heterozygosity halves each generation.
- **Continuous full-sib mating:** $F_t=\tfrac{1}{4}\left(1+2F_{t-1}+F_{t-2}\right)$. Starting from $F_0=0$, the values are 0.25, 0.375, 0.5, 0.594, and so on. Asymptotically, heterozygosity declines by a factor of $(1+\sqrt{5})/4\approx0.809$ per generation.
- **Partial selfing with selfing rate $\sigma$:** The equilibrium value is $F_{eq}=\dfrac{\sigma}{2-\sigma}$.
- **Finite random-mating population (idealized):**

$$F_t=\frac{1}{2N_e}+\left(1-\frac{1}{2N_e}\right)F_{t-1},\qquad \Delta F=\frac{1}{2N_e},\qquad 1-F_t=\left(1-\frac{1}{2N_e}\right)^t$$

**Example:** Consider two isolated populations over 10 generations.

- $N_e=50$: $\Delta F=0.01$, so $F_{10}=1-0.99^{10}\approx0.096$.
- $N_e=10$: $\Delta F=0.05$, so $F_{10}=1-0.95^{10}\approx0.401$.

#### Wright's F-Statistics

In subdivided populations, inbreeding is partitioned hierarchically using heterozygosities: $H_I$ (observed, within individuals), $H_S$ (expected, within subpopulations), and $H_T$ (expected, in the total population).

$$F_{IS}=1-\frac{H_I}{H_S},\qquad F_{ST}=1-\frac{H_S}{H_T},\qquad F_{IT}=1-\frac{H_I}{H_T}$$



$$1-F_{IT}=(1-F_{IS})(1-F_{ST})$$

- $F_{IS}$ reflects non-random mating within subpopulations (for example, selfing or consanguinity).
- $F_{ST}$ reflects drift-driven differentiation among subpopulations.
- Pooling genetically differentiated subpopulations lowers observed heterozygosity relative to panmictic expectation (the **Wahlund effect**), which can mimic inbreeding when population structure is not modeled.

#### Sources of Inbreeding

| Source | Mechanism | Typical context |
| --- | --- | --- |
| Mating-system inbreeding | Selfing, biparental inbreeding, consanguineous marriage | Hermaphroditic plants, some invertebrates, human consanguineous communities |
| Drift-induced (small $N_e$) | Finite population size forces mating between relatives | Island and fragmented populations, captive herds |
| Founder effects and bottlenecks | Few ancestors contribute all later genomes | Introduced species, endangered species |
| Assortative mating | Preference for similar (often related) mates | Mostly affects loci underlying the assorting trait and linked regions |
| Population structure and philopatry | Limited dispersal increases chance of mating with kin | Social mammals, plants with restricted pollen and seed dispersal |

Many species have evolved **inbreeding avoidance** mechanisms. These include sex-biased dispersal, kin recognition, self-incompatibility systems in plants (such as the S-locus), dioecy, and heterodichogamy.

#### Estimating Inbreeding from Genomic Data

Pedigree $F$ is an expected value, so it misses the realized variance in autozygosity caused by random recombination and segregation. It also depends on pedigree depth and quality. Genomic estimators measure realized autozygosity. For $M$ biallelic SNPs, with $x_i\in\{0,1,2\}$ the genotype count at SNP $i$ and $p_i$ the allele frequency, three standard estimators (as implemented in GCTA) are:

$$\hat F_{\text{I}}=\frac{1}{M}\sum_{i}\frac{(x_i-2p_i)^2}{2p_i(1-p_i)}-1$$



$$\hat F_{\text{II}}=1-\frac{1}{M}\sum_{i}\frac{x_i(2-x_i)}{2p_i(1-p_i)}$$



$$\hat F_{\text{III}}=\frac{1}{M}\sum_{i}\frac{x_i^2-(1+2p_i)x_i+2p_i^2}{2p_i(1-p_i)}$$

These are, respectively, the variance-based estimator (diagonal of the genomic relationship matrix minus 1), the excess-homozygosity estimator, and the estimator based on the correlation between uniting gametes. All three have expectation $F$ under HWE with inbreeding. They differ in sensitivity to rare alleles and to errors in allele-frequency estimates.

**Runs of homozygosity (ROH):** Long, contiguous stretches of homozygous genotypes indicate autozygous segments.

$$F_{ROH}=\frac{\sum \text{length of ROH segments}}{\text{length of autosomal genome covered}}$$

ROH length carries information about timing. If the common ancestor lies $g$ generations back on each side of a pedigree loop, the total number of meioses is $2g$. The IBD segment length is approximately exponentially distributed with mean $\tfrac{1}{2g}$ Morgans, or about $50/g$ cM. For example, $g=5$ gives segments of roughly 10 cM on average and $g=25$ gives roughly 2 cM. Long ROH therefore indicate recent inbreeding and short ROH indicate ancient inbreeding or background relatedness. Thresholds for what counts as an ROH depend on marker density, recombination map, and calling parameters.

**Example (shell):** Calling ROH with PLINK 1.9 on a cohort VCF. Behavior and defaults may vary by version.

```bash
plink --vcf cohort.vcf.gz --double-id --allow-extra-chr \
      --homozyg --homozyg-snp 50 --homozyg-kb 500 \
      --homozyg-density 50 --homozyg-gap 1000 \
      --homozyg-window-snp 50 --homozyg-window-het 1 \
      --out roh_calls
# per-individual total ROH length is in roh_calls.hom.indiv (KB column)
# F_ROH = KB / autosomal_length_in_kb
```

---

### Inbreeding Depression

#### Definition and Measurement

Inbreeding depression ($\delta$) is the proportional reduction in a fitness component of inbred relative to outbred individuals:

$$\delta = 1-\frac{w_{\text{inbred}}}{w_{\text{outbred}}}$$

When fitness components are multiplicative and loci act independently, fitness declines log-linearly with $F$:

$$w(F)=w_0\,e^{-BF}\quad\Rightarrow\quad \delta(F)=1-e^{-BF}\approx BF\ \text{(for small } BF)$$

where $B$ is the **inbreeding load**, estimated as the negative slope of $\ln w$ on $F$.

Typical study designs:

- Controlled crosses (selfed vs. outcrossed progeny, sib mating vs. unrelated mating) with common-garden or common-environment rearing.
- Regression of fitness components on pedigree $F$ in captive or wild pedigreed populations.
- Regression of fitness or traits on genomic $F_{ROH}$ or on individual multilocus heterozygosity (heterozygosity–fitness correlations).

**Example (R):** Estimating the inbreeding load $B$ with a log-link GLM.

```r
fit <- glm(n_offspring ~ F, family = quasipoisson(link = "log"), data = pedigree_df)
B <- -coef(fit)["F"]   # per-gamete lethal equivalents correspond to B; diploid = 2B
```

#### Lethal Equivalents

Morton, Crow, and Muller (1956) proposed expressing inbreeding load in **lethal equivalents**, defined as a set of deleterious alleles whose combined effect, if made homozygous, would cause on average one death. In the model $-\ln S = A + BF$, $A$ is the damage expressed even in outbred individuals and $B$ is the number of lethal equivalents **per haploid genome (gamete)**. The number per diploid individual is $2B$.

**Example:** Suppose outbred offspring have survival $S_0=0.90$ and first-cousin offspring ($F=1/16=0.0625$) have survival $S=0.86$.

$$B=\frac{\ln(0.90)-\ln(0.86)}{0.0625}=\frac{-0.10536+0.15082}{0.0625}\approx0.73$$

This gives about 0.73 lethal equivalents per gamete, or about 1.45 per diploid genome, for the studied survival component.

Reported diploid lethal equivalents vary widely among taxa and fitness components. Compilations in captive mammals give a median around 3 per diploid genome for juvenile survival, and estimates for total lifetime fitness in wild populations are considerably higher. Exact values depend on the study, the fitness component, and the environment.

#### Genetic Basis: Dominance vs. Overdominance

- **Dominance (partial dominance) hypothesis:** Inbreeding depression arises because inbreeding increases homozygosity for deleterious recessive or partially recessive alleles that are otherwise masked in heterozygotes.
- **Overdominance hypothesis:** Heterozygotes are intrinsically fitter than either homozygote at some loci, so any loss of heterozygosity reduces fitness.

Most empirical evidence, including the rapid decline of inbreeding depression through purging in some lineages and genomic data on deleterious variants, favors the dominance hypothesis as the principal cause. The two hypotheses are not mutually exclusive, and some contribution from overdominance or pseudo-overdominance (linked deleterious recessives in repulsion, particularly in low-recombination regions) may occur [Inference].

#### A Per-Locus Quantitative Model

For one locus with fitnesses $AA=1$, $Aa=1-hs$, $aa=1-s$ and inbreeding coefficient $F$, mean fitness is:

$$\bar w_F=1-2pq\,hs\,(1-F)-s\,(q^2+Fpq)=\bar w_0-F\,pq\,s\,(1-2h)$$

Therefore the per-locus contribution to the inbreeding load is approximately:

$$B_{\text{locus}}\approx pq\,s\,(1-2h)$$

Key consequences:

- At $h=1/2$ (additive effects), the $F$-dependent term vanishes. Inbreeding depression requires **directional dominance** ($h<1/2$).
- Completely recessive alleles contribute the most inbreeding load per locus at a given $q$.
- Total load is approximately the sum $B\approx\sum_i p_iq_is_i(1-2h_i)$ across loci under multiplicative fitness.

#### Environmental Dependence

Inbreeding depression is often more severe in stressful or competitive environments, because stress can increase the phenotypic expression of deleterious alleles. The relationship varies among studies and systems. Life-history traits closely linked to fitness (survival, fecundity) generally show stronger inbreeding depression than morphological traits.

#### Purging

**Purging** is the reduction of inbreeding load via selection against homozygous deleterious genotypes that appear as inbreeding proceeds. Purging is most effective against **strongly deleterious, largely recessive** alleles. It is weak or absent for mildly deleterious alleles, for which drift can overpower selection when $N_e$ is small.

Practical implications:

- Purging is typically most evident in populations with a long history of inbreeding, such as highly selfing plant lineages, which generally show lower inbreeding depression than outcrossing relatives.
- Empirical evidence in captive and wild animal populations is mixed. Some populations show reduced inbreeding depression after bottlenecks, while others show none [Unverified for any given species without direct data].
- Purging does not eliminate the risk of extinction. Slightly deleterious alleles may drift to high frequency or fixation even as strongly deleterious ones are purged.

#### Inbreeding Depression and the Evolution of Selfing

In a simple model (Lande and Schemske, 1985), selfing is favored over outcrossing if the inbreeding depression $\delta<1/2$, because selfing confers an automatic transmission advantage (a selfer passes on 1.5 gene copies for each one gene copy passed on by an outcrosser). If $\delta>1/2$, outcrossing is maintained. Inbreeding depression can in turn evolve in response to the mating system, because selfing purges the load.

---

### Genetic Load

#### Definition and the Haldane–Muller Principle

Genetic load $L$ is defined (Haldane 1937, Muller 1950) as:

$$L=\frac{w_{\max}-\bar w}{w_{\max}}=1-\frac{\bar w}{w_{\max}}$$

where $w_{\max}$ is the fitness of the best possible genotype and $\bar w$ is the population's mean fitness.

At **mutation–selection balance**:

- Completely recessive deleterious allele: $\hat q\approx\sqrt{\mu/s}$ and $L\approx\mu$.
- Partially dominant allele ($h>0$): $\hat q\approx\dfrac{\mu}{hs}$ and $L\approx2\mu$.

Load is independent of the selection coefficient $s$. Across the genome, if $U$ is the total deleterious mutation rate per diploid genome per generation, mean fitness at equilibrium is approximately $e^{-U}$, so $L\approx1-e^{-U}$.

#### Components of Genetic Load

| Component | Cause | Key relationship |
| --- | --- | --- |
| Mutational load | Recurrent deleterious mutation balanced by selection | $L\approx\mu$ to $2\mu$ per locus |
| Segregation load | Heterozygote advantage produces less-fit homozygotes every generation | $L=\dfrac{st}{s+t}$ |
| Drift load | Random fixation or high frequency of mildly deleterious alleles in small populations | Increases as $N_es$ decreases toward and below about 1 |
| Inbreeding load | Expression of masked recessive load in homozygotes | $\delta\approx BF$ |
| Migration (gene flow) load | Influx of alleles locally maladapted | Depends on migration rate and local selection |
| Recombination load | Recombination breaks up favorable epistatic combinations | Depends on epistasis and linkage |
| Substitutional load | Cost of replacing one allele by another during adaptation (Haldane) | Total cost on the order of $\ln(1/p_0)$ for initial frequency $p_0$ |
| Lag load | Population lags behind a changing environment | Depends on rate of environmental change |
| Expansion load | Deleterious alleles surf to high frequency at expanding range edges | Predicted by models of range expansion |

#### Segregation Load Under Overdominance

For fitnesses $AA=1-s$, $Aa=1$, $aa=1-t$, the stable equilibrium is $\hat p=\dfrac{t}{s+t}$. Mean fitness is:

$$\bar w=1-s\hat p^2-t\hat q^2=1-\frac{st}{s+t}$$

so $L=\dfrac{st}{s+t}$. This load persists as long as balancing selection maintains the polymorphism, because Mendelian segregation repeatedly produces homozygotes.

#### Mutation–Selection Balance: Numerical Illustration

With $\mu=10^{-5}$ per generation per locus (values are approximations assuming small $q$):

| Scenario | $\hat q$ | Mutational load $L$ | Inbreeding load per locus $pqs(1-2h)$ |
| --- | --- | --- | --- |
| Recessive lethal ($s=1$, $h=0$) | $3.2\times10^{-3}$ | $1\times10^{-5}$ | $3.2\times10^{-3}$ |
| Partially dominant lethal ($s=1$, $h=0.05$) | $2.0\times10^{-4}$ | $2\times10^{-5}$ | $1.8\times10^{-4}$ |
| Mild recessive ($s=0.01$, $h=0$) | $3.2\times10^{-2}$ | $1\times10^{-5}$ | $3.1\times10^{-4}$ |
| Mild semi-dominant ($s=0.01$, $h=0.25$) | $4.0\times10^{-3}$ | $2\times10^{-5}$ | $2.0\times10^{-5}$ |

**Key insight:** Recessive deleterious alleles contribute little to ordinary (outbred) mutational load but dominate the inbreeding load, because they accumulate to higher frequency and are expressed mainly in homozygotes. In the table, the recessive lethal contributes roughly 17 times more inbreeding load per locus than the partially dominant lethal.

#### Drift Load and the Role of $N_es$

For an allele with selection coefficient $s$ (negative for deleterious) under genic selection, the fixation probability of a new mutation (initial frequency $1/2N$, with $N_e=N$) is approximately:

$$u=\frac{1-e^{-2s}}{1-e^{-4N_es}}$$

When $|4N_es|\ll1$, the allele behaves like a neutral allele and selection is ineffective. In small populations, mildly deleterious mutations can therefore drift to high frequency and fixation, lowering mean fitness (drift load, Kimura, Maruyama, and Crow 1963). In very small populations, accumulation of such mutations can feed back into demographic decline, a process described as **mutational meltdown** (Lynch and colleagues) and as part of the **extinction vortex** (Gilpin and Soulé 1986).

#### Realized vs. Masked Load

Modern genomic literature (for example, Bertorelle et al. 2022) separates load by whether it is expressed:

- **Realized (expressed) load:** The fitness reduction expressed in the current generation. It comes from deleterious alleles in homozygous state (recessive) plus dominant effects in heterozygotes.
- **Masked (inbreeding) load:** The fitness reduction that would be expressed if recessive deleterious alleles were made homozygous. It is carried in heterozygous form.

Inbreeding converts masked load into realized load. A population can therefore carry a large masked load while showing little fitness reduction until inbreeding rises.

(svg_diagram) is not used for the following concept map. The Mermaid diagram below summarizes how demographic processes interconvert load classes.

```mermaid
flowchart TD
    A["Deleterious variation in a population"] --> B["Masked load<br/>recessive alleles in heterozygotes"]
    A --> C["Realized load<br/>expressed in homozygotes and as dominant effects"]
    I["Inbreeding: rising F"] -->|"increases homozygosity"| B
    B -->|"converted by inbreeding"| C
    D["Bottleneck or small Ne"] -->|"drift raises frequency of mildly deleterious alleles"| B
    D -->|"exposes strongly deleterious recessives"| P["Purging by selection"]
    P -->|"reduces"| B
    C --> ID["Inbreeding depression and reduced fitness"]
    ID --> EV["Smaller population, stronger drift: extinction vortex"]
```

#### Genomic Estimation of Load

Typical workflow:

1. Call variants and polarize alleles (ancestral vs. derived) using an outgroup.
2. Annotate predicted functional consequence (loss-of-function: stop-gained, frameshift, splice-site; missense; synonymous as a neutral reference).
3. Score deleteriousness with evolutionary conservation (for example, GERP++, phyloP, PhastCons) and/or predictive tools (for example, SIFT, PolyPhen-2, CADD).
4. Summarize per individual:
   - **Additive (total) load proxy:** count of derived deleterious alleles.
   - **Realized load proxy (recessive model):** number of homozygous deleterious genotypes, optionally weighted by an estimate of $s$.
   - **Masked load proxy:** number of heterozygous deleterious genotypes.

```mermaid
flowchart LR
    V["Variant calls: VCF"] --> P["Polarize: ancestral vs derived"]
    P --> AN["Annotate consequence: SnpEff or VEP"]
    AN --> SC["Score constraint: GERP, phyloP, CADD"]
    SC --> CL["Classify: LoF, deleterious missense, neutral"]
    CL --> M["Per-individual metrics: additive, realized, masked"]
    V --> R["Call ROH: F_ROH"]
    R --> C["Compare load vs F_ROH and demography"]
    M --> C
```

**Example (Python):** Computing realized, masked, and additive load proxies from a genotype matrix.

```python
import numpy as np

# rows = individuals, columns = deleterious loci; entries = count of derived deleterious allele (0, 1, 2)
G = np.array([[0, 1, 0, 2, 1],
              [0, 0, 1, 1, 0],
              [2, 0, 0, 2, 1]])
s = np.array([0.5, 0.1, 0.9, 0.05, 0.2])   # per-locus selection coefficients (illustrative)

realized = (G == 2).sum(axis=1)     # homozygous deleterious genotypes
masked   = (G == 1).sum(axis=1)     # heterozygous deleterious genotypes
additive = G.sum(axis=1)            # total deleterious allele count
weighted_realized = (G == 2) @ s    # recessive-model load weighted by s

print("realized (homozygous):", realized)
print("masked   (heterozygous):", masked)
print("additive (allele count):", additive)
print("weighted realized load:", weighted_realized)
```

**Output**

```text
realized (homozygous): [1 0 2]
masked   (heterozygous): [2 2 1]
additive (allele count): [4 2 5]
weighted realized load: [0.05 0.   0.55]
```

Individual 3 carries the highest additive and realized load, but individual 2 carries a substantial masked load (two heterozygous sites) that would be expressed if its offspring were inbred.

**Caveats for genomic load estimates:**

- Predicted deleteriousness is a proxy. Predictors differ in accuracy, and reference bias, annotation quality, and outgroup choice can skew counts.
- Additive and recessive models of load can give opposite rankings of populations, so conclusions should be reported under explicit dominance assumptions.
- Loss-of-function calls require careful filtering, as annotation artifacts are common.

---

### Demography, Inbreeding, and Load

#### Bottlenecks and Founder Events

A bottleneck affects load in several simultaneous ways:

- It increases drift, so mildly deleterious alleles can rise in frequency.
- It increases homozygosity, converting some masked load to realized load.
- It may purge strongly deleterious recessive alleles that become homozygous often enough to be selected against.
- The net effect on fitness depends on the severity and duration of the bottleneck, the distribution of fitness effects (DFE), and the dominance of deleterious alleles.

#### Range Expansions

During range expansion, repeated founder events at the leading edge allow deleterious alleles to "surf" to high frequency, producing **expansion load**. Theoretical work predicts expansion load and some empirical evidence supports it. Its quantitative importance in particular taxa is still debated [Inference for any specific species].

#### Case Studies

| System | Reported observation | Interpretation |
| --- | --- | --- |
| Charles II of Spain (Habsburg dynasty) | Pedigree analysis gave $F\approx0.25$ | Consistent with severe inbreeding and expression of recessive conditions (Álvarez et al. 2009) |
| Isle Royale wolves | Genomes show extensive ROH and a decline associated with inbreeding; skeletal anomalies were reported | Illustrates inbreeding depression in an isolated population (Robinson et al. 2019) |
| Florida panther | Introduction of Texas pumas in 1995 was followed by increased heterozygosity and improved survival | Example of genetic rescue (Johnson et al. 2010) |
| Alpine ibex | Severe historic bottleneck; genomic evidence of purging of highly deleterious variants alongside accumulation of mildly deleterious ones | Illustrates differential effect of purging by selection strength (Grossen et al. 2020) |
| Mountain gorillas | Long-term small population; genomes suggest reduced load of highly deleterious alleles compared with a related, larger population | Consistent with purging (Xue et al. 2015) |
| Island fox | Extremely low genetic diversity; reported to persist without obvious severe inbreeding depression | Suggests purging or low load in some small populations; interpretation remains debated |
| Humans (out-of-Africa) | Non-African populations show a higher proportion of derived deleterious alleles in some analyses | Contested: conclusions depend on dominance and on the summary of load used |

Details of findings in specific studies may be revised by later work, and readers should consult the primary literature.

---

### Applications

#### Conservation Genetics

- **Minimize inbreeding:** Use mean kinship-based breeding in captive populations, and maintain connectivity or translocations in fragmented wild populations.
- **Genetic rescue:** Introducing unrelated individuals into inbred populations can restore heterozygosity and fitness. The risk of **outbreeding depression** is generally considered low when source and recipient are the same species, share karyotype, have no fixed adaptive differences, and have been separated for a modest time (criteria suggested by Frankham and colleagues), but risk assessment should be case-specific.
- **Genomic guidance:** Genomic estimates of $F_{ROH}$ and load can inform choice of source populations and monitoring after introductions. A source population with a heavy load of masked deleterious alleles may carry costs as well as benefits [Inference].
- **Population size targets:** The classical 50/500 rule (short-term inbreeding avoidance vs. long-term evolutionary potential) has been revised in later work to larger targets (for example, 100/1000). These should be treated as heuristics and not thresholds.

#### Plant and Animal Breeding

- Inbred lines are produced by repeated selfing or sib mating, which fixes alleles and exposes recessive deleterious variants. Hybrids between inbred lines display **heterosis** (hybrid vigor), the reverse of inbreeding depression, as in maize.
- Darwin documented inbreeding depression in plants in *The Effects of Cross and Self Fertilisation in the Vegetable Kingdom* (1876).
- Livestock breeding programs manage the rate of inbreeding $\Delta F$ per generation to limit loss of fitness and genetic variation.

#### Human Genetics

- **Consanguinity** increases the risk of autosomal recessive disease. For first-cousin unions, studies report an excess risk of congenital anomalies on the order of a few percentage points above background, with variation among populations and study designs.
- **Homozygosity mapping** exploits ROH in affected individuals from consanguineous families to locate recessive disease genes.
- Founder populations (for example, the Finnish, Ashkenazi Jewish, and Amish populations) show enrichment of specific recessive disorders caused by founder effects and drift.
- Each human genome carries many loss-of-function variants, with approximately 100 reported per individual and about 20 genes inactivated in both copies in typical genomes (MacArthur et al. 2012). Most are tolerated.

---

### Common Pitfalls

- Equating **identity in state** (homozygosity) with **identity by descent**. Only IBD contributes to $F$.
- Ignoring **population structure** and misinterpreting a heterozygote deficit as inbreeding (Wahlund effect).
- Assuming inbreeding depression is constant. It depends on environment, fitness component, allele-frequency distribution, and history of purging.
- Reporting "genetic load" without specifying the definition (total, realized, masked, or mutational) and the dominance model used.
- Using pedigree $F$ alone when the pedigree is shallow or incomplete.
- Assuming a bottleneck always increases load. Strongly deleterious recessives can be purged while mild deleterious alleles accumulate.

---

### Further Reading

- Charlesworth, D. and Willis, J. H. (2009). The genetics of inbreeding depression. *Nature Reviews Genetics*.
- Keller, L. F. and Waller, D. M. (2002). Inbreeding effects in wild populations. *Trends in Ecology & Evolution*.
- Hedrick, P. W. and Garcia-Dorado, A. (2016). Understanding inbreeding depression, purging, and genetic rescue. *Trends in Ecology & Evolution*.
- Bertorelle, G. et al. (2022). Genetic load: genomic estimates and applications in non-model animals. *Nature Reviews Genetics*.
- Kyriazis, C. C., Wayne, R. K. and Lohmueller, K. E. (2021). Strongly deleterious mutations are a primary determinant of extinction risk due to inbreeding depression. *Evolution Letters*.

**Conclusion**

Inbreeding raises the probability that alleles are identical by descent, shifting genotype frequencies from heterozygotes to homozygotes. This exposes the recessive deleterious variation that makes up the masked part of a population's genetic load, producing inbreeding depression. Whether a population suffers depends on how much load it carries, how recessive and how harmful that load is, how strongly drift overpowers selection (the size of $N_es$), and how selection has purged the strongest effects. Pedigree and genomic estimators of $F$, together with genomic estimates of load, allow quantitative assessment in conservation, breeding, and human genetics.

**Related Topics**

- Effective population size ($N_e$) and genetic drift
- Mutation–selection balance and the distribution of fitness effects (DFE)
- Heterosis and outbreeding depression
- Runs of homozygosity and identity-by-descent segment analysis
- Nearly neutral theory and Muller's ratchet
- Genetic rescue and population viability analysis
- Mating-system evolution and self-incompatibility
- Homozygosity mapping and consanguinity in medical genetics