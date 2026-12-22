## Selection Coefficients

### Definition and Conventions

A **selection coefficient** ($s$) measures the strength of natural selection acting on a genotype, allele, or phenotype. It is the relative difference in fitness between that type and a reference type. In the most common population-genetics convention, the reference type is assigned a relative fitness of 1, and the selection coefficient is the fractional reduction in fitness of the other type:

$$w=1-s\quad\Longleftrightarrow\quad s=1-w$$

- $s>0$ means the type is disadvantaged (selected against).
- $s<0$ means the type is advantaged, in this convention.
- $s=0$ means the types are selectively neutral.

Many authors, especially in studies of beneficial mutations and selective sweeps, use the opposite sign convention in which an advantage is positive:

$$w=1+s$$

Because both conventions are in wide use, the definition of $s$ (which genotype is the reference, and which sign denotes advantage) must be checked each time a formula or published estimate is used. This reference states the convention explicitly for each model.

### Prerequisite Refresher

- **Absolute fitness**: the expected number of offspring (or surviving offspring) of an individual of a given type.
- **Relative fitness ($w$)**: absolute fitness divided by the absolute fitness of a chosen reference type, which makes the reference fitness equal to 1.
- **Mean fitness ($\bar{w}$)**: the frequency-weighted average of genotype fitnesses in the population.
- **Allele frequencies**: for a biallelic locus, $p$ and $q=1-p$. Under random mating, genotype frequencies before selection follow Hardy–Weinberg proportions $p^2$, $2pq$, and $q^2$.
- **Dominance coefficient ($h$)**: the degree to which the heterozygote's fitness resembles that of one homozygote, with $h=0$ and $h=1$ marking the two extremes of complete dominance and $h=1/2$ marking additivity.

### Fitness Models and Dominance Coefficients

The table lists three standard parameterizations for a biallelic locus with alleles $A$ and $a$.

| Parameterization | $w_{AA}$ | $w_{Aa}$ | $w_{aa}$ | Interpretation of $h$ |
| --- | --- | --- | --- | --- |
| Advantage of $A$ | $1+s$ | $1+hs$ | $1$ | $h=0$: $A$ recessive; $h=1$: $A$ dominant |
| Disadvantage of $a$ | $1$ | $1-hs$ | $1-s$ | $h=0$: $a$ recessive; $h=1$: $a$ dominant |
| Additive (heterozygote has selection coefficient $s$) | $1+2s$ | $1+s$ | $1$ | Fixed at $h=1/2$ |

Different parameterizations assign $s$ to different genotype contrasts, so numerical values of $s$ from different sources are not directly comparable without conversion. In the additive parameterization with $w_{Aa}=1+s$, the fitness difference between the two homozygotes is $2s$.

### Core Equations

#### Haploid Selection

Two haploid types $A$ and $B$ have $w_A=1+s$ and $w_B=1$, with $A$ at frequency $p$. The mean fitness is $\bar{w}=1+sp$, and the frequency after selection is:

$$p'=\frac{p\,(1+s)}{1+sp},\qquad \Delta p=\frac{s\,p\,q}{1+sp}$$

The ratio of the two types changes by a constant factor each generation:

$$\frac{p_t}{q_t}=\frac{p_0}{q_0}\,(1+s)^t\quad\Longrightarrow\quad \ln\frac{p_t}{q_t}=\ln\frac{p_0}{q_0}+t\,\ln(1+s)$$

so the log-odds of the allele frequency (the logit) increases linearly with time at a rate $\ln(1+s)\approx s$ for small $s$.

#### Diploid Selection

For the parameterization $w_{AA}=1+s$, $w_{Aa}=1+hs$, $w_{aa}=1$:

$$\bar{w}=1+s\,p^2+2hs\,p\,q$$



$$\Delta p=\frac{s\,p\,q\,\left[h+p\,(1-2h)\right]}{\bar{w}}$$

For weak selection ($\bar{w}\approx 1$), the main special cases are:

| Case | $h$ | $\Delta p\approx$ | Behavior |
| --- | --- | --- | --- |
| $A$ recessive | $0$ | $s\,p^2 q$ | Slow initial spread when $A$ is rare |
| Additive | $1/2$ | $\tfrac{1}{2}\,s\,p\,q$ | Intermediate |
| $A$ dominant | $1$ | $s\,p\,q^2$ | Rapid initial spread, slow completion |

A rare recessive beneficial allele spreads slowly at first because it is mostly found in heterozygotes, which do not express its benefit. A rare dominant beneficial allele spreads quickly at first but takes a long time to reach fixation, because the last few non-carrier alleles are only weakly selected against.

#### Selection Against a Deleterious Allele

For the parameterization $w_{AA}=1$, $w_{Aa}=1-hs$, $w_{aa}=1-s$, with $q$ the frequency of the deleterious allele $a$:

$$\bar{w}=1-2hs\,pq-s\,q^2$$



$$\Delta q=-\frac{s\,p\,q\,\left[h\,p+(1-h)\,q\right]}{\bar{w}}$$

When the deleterious allele is completely recessive ($h=0$), this reduces to:

$$\Delta q=-\frac{s\,p\,q^2}{1-s\,q^2}$$

Because heterozygotes shield the recessive allele from selection, removal slows markedly as $q$ becomes small.

### Continuous Time and Malthusian Parameters

In populations with overlapping generations, such as microbial cultures, fitness is usually expressed as a growth rate. The **Malthusian parameter** $m$ of a type growing exponentially satisfies $N(t)=N(0)\,e^{mt}$. The selection coefficient between two types is the difference in their Malthusian parameters:

$$s=m_A-m_B$$

and the type frequency changes according to:

$$\frac{dp}{dt}=s\,p\,q$$

The solution is a logistic curve in which the logit of $p$ increases at rate $s$ per unit time. Relative fitness over a time interval is $W=e^{s\,\Delta t}$ per interval.

For direct competition assays, a standard estimate of relative fitness of strain $A$ against $B$ uses the ratio of realized growth rates:

$$W=\frac{\ln\left(A_{\text{final}}/A_{\text{initial}}\right)}{\ln\left(B_{\text{final}}/B_{\text{initial}}\right)}$$

with $s_{\text{per interval}}=W-1$ under this convention.

### Mutation–Selection Balance

Deleterious alleles are continually introduced by mutation at rate $\mu$ and removed by selection. At equilibrium, assuming small $q$ and negligible back mutation:

| Dominance | Equilibrium frequency $\hat{q}$ |
| --- | --- |
| Completely recessive ($h=0$) | $\sqrt{\mu/s}$ |
| Partially dominant ($h>0$, not extremely small) | $\mu/(hs)$ |

The **mutation load** is the reduction in mean fitness caused by recurrent deleterious mutation. By the Haldane–Muller principle, it depends mainly on the mutation rate, not on the harm each mutation causes. For a completely recessive allele, $s\hat{q}^2=\mu$, and for a substantially dominant allele the load is approximately $2\mu$.

### Overdominance and Equilibrium

Heterozygote advantage can be written as $w_{AA}=1-s$, $w_{AS}=1$, $w_{SS}=1-t$, where $s$ and $t$ are the selection coefficients against the two homozygotes. A stable polymorphism exists at:

$$\hat{q}_S=\frac{s}{s+t}$$

with mean fitness at equilibrium:

$$\bar{w}=1-\frac{s\,t}{s+t}$$

The equilibrium allele frequency is set by the *relative* strength of selection against each homozygote, not by their absolute magnitudes. The quantity $st/(s+t)$ is the **segregation load**, the fitness cost of maintaining the polymorphism through the production of less-fit homozygotes.

### Selection and Genetic Drift

In finite populations, whether selection or drift dominates depends on the product of selection coefficient and effective population size ($N_e$), not on $s$ alone.

- If $|N_e s|\ll 1$, the allele behaves as effectively neutral. Drift dominates its fate.
- If $|N_e s|\gg 1$, selection dominates.
- Values near 1 define the **nearly neutral** range. The precise threshold depends on ploidy and parameterization, and conventions such as $2N_e s$ and $4N_e s$ both appear in the literature.

#### Fixation Probability

For the additive parameterization ($w_{AA}=1+2s$, $w_{Aa}=1+s$, $w_{aa}=1$), Kimura's diffusion approximation gives the probability that an allele at initial frequency $p$ is eventually fixed:

$$u(p)=\frac{1-e^{-4N_e s\,p}}{1-e^{-4N_e s}}$$

For a single new copy in a diploid population of size $N$ ($p=1/2N$), with $N_e=N$ and $Ns$ large, this approaches **Haldane's approximation**:

$$u\approx 2s$$

A new neutral mutation has fixation probability $1/2N$. A beneficial mutation with $2Ns\gg 1$ is therefore far more likely to fix than a neutral one, but the great majority of new beneficial mutations (about $1-2s$ of them) are still lost to drift soon after arising.

For deleterious mutations ($s<0$ in this parameterization), the fixation probability falls steeply once $|N_e s|$ exceeds about 1, which is why larger populations purge slightly deleterious variants more effectively than small populations.

#### Population-Scaled Selection Coefficients

Because outcomes depend on $N_e s$, studies often report the scaled coefficient $\gamma=2N_e s$ or $S=4N_e s$. The factor depends on the model and must be stated.

### Distribution of Fitness Effects

New mutations do not all share one selection coefficient. The **distribution of fitness effects (DFE)** describes the probability distribution of $s$ among new mutations. Typical features:

- Most new mutations that affect fitness are deleterious, a minority are beneficial, and many are effectively neutral.
- The deleterious portion is often modeled with a gamma distribution, which can accommodate both a mass of weakly deleterious mutations and a tail of strongly deleterious ones.
- Beneficial mutations are often modeled with an exponential distribution, motivated by extreme value theory.
- The DFE varies between genomic regions (for example, coding versus noncoding), species, and environments.

[Inference] Estimates of DFE parameters depend on the demographic model and inference method used, so numerical values reported in different studies are not interchangeable.

### Components of Fitness and Total Selection

The selection coefficient acting on a genotype is the net result of selection through several life-history stages, such as viability, mating success, fecundity, and gamete competition. Under independent multiplicative effects:

$$w=w_{\text{viability}}\times w_{\text{mating}}\times w_{\text{fecundity}}\times\cdots$$

and for small coefficients the total selection coefficient is approximately the sum of the component coefficients, $s\approx\sum_k s_k$. Selection coefficients measured at one stage, such as juvenile survival, therefore underestimate or misstate total selection when other stages also differ between genotypes.

### Context Dependence of Selection Coefficients

A selection coefficient is not a fixed property of an allele. It can depend on:

- **Genetic background (epistasis).** On the multiplicative scale, epistasis between alleles at two loci can be defined as $\varepsilon=w_{AB}-w_A\,w_B$, where each fitness is measured relative to the double wild type. A mutation's $s$ can change magnitude or even sign depending on other alleles present (sign epistasis).
- **Environment.** A mutation beneficial in one environment can be neutral or deleterious in another, for example antibiotic resistance with and without the drug.
- **Allele frequency.** Under frequency dependent selection, $s$ is itself a function of $p$, so a single constant does not describe selection. A rare-advantage regime gives $s$ that declines as the allele becomes common.
- **Pleiotropy.** One allele can raise one fitness component and lower another (antagonistic pleiotropy), so the net $s$ is the balance of opposing effects.
- **Time and space.** Selection coefficients that vary across seasons, years, or locations make a single average value an incomplete summary.

### Relation to Quantitative-Genetic Measures

For continuous traits, selection is often measured with quantities related to, but distinct from, a genotype-level $s$:

- **Selection differential**: $S=\text{Cov}(w_{\text{rel}},z)$, the covariance between relative fitness and the trait value $z$ (the Robertson–Price identity). It equals the change in the trait mean within a generation caused by selection.
- **Selection gradient**: $\beta=\text{Cov}(w_{\text{rel}},z)/\text{Var}(z)$, the slope of relative fitness on the trait, which isolates direct selection on the trait.
- **Response to selection**: $\Delta\bar{z}=G\,\beta$ in the multivariate Lande equation, or $R=h^2 S$ for a single trait, where $G$ is the additive genetic variance–covariance matrix and $h^2$ is narrow-sense heritability.

A selection gradient describes selection on a phenotype, while the selection coefficient $s$ describes selection between specific genotypes at a locus. The two are connected through the allele's effect on the trait but are not interchangeable.

### Estimating Selection Coefficients

| Data type | Approach | Notes |
| --- | --- | --- |
| Direct competition assays (microbes) | Compare growth of mixed strains and compute $W$ or $s=m_A-m_B$ | Precise for culturable organisms; depends on the assay environment |
| Allele frequency time series | Regress $\ln(p/q)$ on time. The slope estimates $\ln(1+s)$ for haploid selection, and about $s/2$ for additive diploid selection | Requires accounting for drift, sampling noise, and linkage |
| Fitness components in the field | Measure survival, mating, and fecundity differences among genotypes | Hard to capture all components; sample sizes must be large for small $s$ |
| Sequence polymorphism and divergence | Fit DFE models (for example to site frequency spectra) or use sweep footprints | Strongly model-dependent; assumes a demographic history |
| Experimental evolution with sequencing | Track allele frequencies across replicate populations | Combines time-series power with replication |

[Inference] Published examples such as lactase persistence in humans have yielded estimates on the order of a few percent per generation, but estimates vary with data type, method, and assumed demographic model, so specific values should be taken from the original study and not treated as fixed constants.

**Common statistical considerations:**

- Genetic drift adds variance to allele frequency trajectories, so small $s$ cannot be distinguished from neutrality without large samples, many replicates, or long time series.
- Linkage means a neutral allele on the same haplotype as a selected allele will appear to be under selection (hitchhiking).
- Estimated coefficients are biased if the reference genotype, environment, or measurement stage differs from the intended one.

### Time Scales and Selective Sweeps

For haploid logistic selection, the number of generations required for an allele to go from frequency $p_0$ to $p_1$ is:

$$t=\frac{\ln\left[\dfrac{p_1\,q_0}{q_1\,p_0}\right]}{\ln(1+s)}$$

For an allele that starts as a single copy ($p_0=1/2N$) and ends one copy short of fixation, this reduces to approximately:

$$t\approx\frac{2\ln(2N)}{s}$$

This deterministic expression ignores the stochastic early phase, in which a new allele is most likely to be lost, and it applies to the haploid-style model and not to diploid dominance variants. It shows that sweep time scales as $1/s$ and only logarithmically with population size, so strongly selected variants sweep quickly and leave a narrower genomic footprint of reduced diversity.

### Illustration: Effect of Dominance on the Rate of Allele Frequency Change

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="sans-serif" font-size="13" fill="none" stroke="currentColor">
<title>Change in allele frequency per generation for different dominance coefficients (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" fill="currentColor" stroke="none" font-size="16" font-weight="bold">Change in allele frequency for different dominance (svg_diagram)</text>
<line x1="80" y1="300" x2="560" y2="300" stroke-width="1.5" />
<line x1="80" y1="50" x2="80" y2="300" stroke-width="1.5" />
<polyline points="80,300 104,296 128,285 152,267 176,245 200,220 224,193 248,165 272,138 296,113 320,91 344,73 368,62 392,57 416,60 440,72 464,94 488,127 512,172 536,229 560,300" stroke="#d62728" stroke-width="2.5" />
<polyline points="80,300 104,259 128,224 152,192 176,166 200,143 224,125 248,112 272,102 296,97 320,96 344,99 368,106 392,117 416,132 440,150 464,173 488,199 512,229 536,263 560,300" stroke="#2ca02c" stroke-width="2.5" />
<polyline points="80,300 104,223 128,164 152,119 176,88 200,69 224,60 248,60 272,68 296,82 320,101 344,123 368,148 392,175 416,201 440,227 464,250 488,270 512,286 536,296 560,300" stroke="#1f77b4" stroke-width="2.5" />
<text x="80" y="320" text-anchor="middle" fill="currentColor" stroke="none">0</text>
<text x="320" y="320" text-anchor="middle" fill="currentColor" stroke="none">0.5</text>
<text x="560" y="320" text-anchor="middle" fill="currentColor" stroke="none">1</text>
<text x="70" y="304" text-anchor="end" fill="currentColor" stroke="none">0</text>
<text x="70" y="218" text-anchor="end" fill="currentColor" stroke="none">0.005</text>
<text x="70" y="132" text-anchor="end" fill="currentColor" stroke="none">0.010</text>
<line x1="75" y1="214" x2="80" y2="214" />
<line x1="75" y1="128" x2="80" y2="128" />
<text x="320" y="348" text-anchor="middle" fill="currentColor" stroke="none">Frequency of beneficial allele A (p)</text>
<text x="22" y="175" text-anchor="middle" fill="currentColor" stroke="none" transform="rotate(-90 22 175)">Change in p per generation</text>
<line x1="585" y1="90" x2="615" y2="90" stroke="#1f77b4" stroke-width="2.5" />
<text x="622" y="94" fill="currentColor" stroke="none">h = 1 (A dominant)</text>
<line x1="585" y1="115" x2="615" y2="115" stroke="#2ca02c" stroke-width="2.5" />
<text x="622" y="119" fill="currentColor" stroke="none">h = 0.5 (additive)</text>
<line x1="585" y1="140" x2="615" y2="140" stroke="#d62728" stroke-width="2.5" />
<text x="622" y="144" fill="currentColor" stroke="none">h = 0 (A recessive)</text>
<text x="585" y="185" fill="currentColor" stroke="none">s = 0.1</text>
<text x="585" y="205" fill="currentColor" stroke="none">w_AA = 1 + s</text>
<text x="585" y="225" fill="currentColor" stroke="none">w_Aa = 1 + hs</text>
<text x="585" y="245" fill="currentColor" stroke="none">w_aa = 1</text>
</svg>

The dominant case peaks when $A$ is rare ($p\approx 1/3$), the recessive case peaks when $A$ is common ($p\approx 2/3$), and the additive case is symmetric about $p=1/2$.

### Selection Strength Regimes

```mermaid
flowchart TD
    A["Estimate the product Ne times |s|"] --> B{"Is Ne |s| much less than 1?"}
    B -->|Yes| C["Effectively neutral: drift dominates fate"]
    B -->|No| D{"Is Ne |s| much greater than 1?"}
    D -->|Yes| E["Selection dominates"]
    D -->|No| F["Nearly neutral: selection and drift both matter"]
    E --> G{"Sign of s"}
    G -->|Beneficial| H["Rapid spread and possible sweep"]
    G -->|Deleterious| I["Purged; held at low frequency by mutation"]
```

### Workflow for Estimating a Selection Coefficient

```mermaid
flowchart LR
    S["Choose the data type"] --> T1["Competition assay"]
    S --> T2["Allele frequency time series"]
    S --> T3["Field fitness components"]
    S --> T4["Population sequence data"]
    T1 --> E1["Ratio of growth rates or Malthusian difference"]
    T2 --> E2["Logit of p regressed on time"]
    T3 --> E3["Combine component effects"]
    T4 --> E4["Fit DFE or sweep model"]
    E1 --> R["Report s with stated convention and uncertainty"]
    E2 --> R
    E3 --> R
    E4 --> R
```

### Practical Simulation

The Python code below illustrates six calculations: the per-generation change in allele frequency for different dominance levels, estimation of $s$ from a noisy time series, fixation probability compared with theory, sweep duration, the overdominance equilibrium, and mutation–selection balance. Numerical results depend on parameter values, the random seed, and library versions, so outputs may vary between runs and environments.

**Example**

```python
import numpy as np

# 1. Single-generation change in p for diploid selection: w_AA=1+s, w_Aa=1+h*s, w_aa=1
def delta_p(p, s, h):
    q = 1 - p
    wAA, wAa, waa = 1 + s, 1 + h * s, 1.0
    wbar = p**2 * wAA + 2 * p * q * wAa + q**2 * waa
    wA = p * wAA + q * wAa
    return p * wA / wbar - p

print("1. Delta p per generation (s = 0.1)")
print(f"{'h':>5} {'p=0.10':>10} {'p=0.50':>10} {'p=0.90':>10}")
for h in [0.0, 0.5, 1.0]:
    print(f"{h:5.1f} " + " ".join(f"{delta_p(p, 0.1, h):10.5f}" for p in [0.1, 0.5, 0.9]))

# 2. Estimating s from allele-frequency time series (haploid selection + drift)
rng = np.random.default_rng(7)
def wf_series(p0, N, s, T):
    p = p0
    out = [p]
    for _ in range(T):
        p = p * (1 + s) / (1 + s * p)
        p = rng.binomial(N, p) / N
        out.append(p)
    return np.array(out)

true_s, N, T = 0.05, 100000, 40
ests = []
for r in range(10):
    ser = wf_series(0.05, N, true_s, T)
    t = np.arange(T + 1)
    y = np.log(ser / (1 - ser))
    slope = np.polyfit(t, y, 1)[0]
    ests.append(np.exp(slope) - 1)
ests = np.array(ests)
print()
print(f"2. Regression estimate of s from ln(p/q) vs t (true s = {true_s}, N = {N}, 10 replicates)")
print(f"   mean s_hat = {ests.mean():.4f}, sd = {ests.std(ddof=1):.4f}")

# 3. Fixation probability of a new additive mutation (fitness 1+2s, 1+s, 1)
def fix_prob(N, s, reps, rng):
    p = np.full(reps, 1.0 / (2 * N))
    alive = np.ones(reps, dtype=bool)
    while alive.any():
        pa = p[alive]
        wbar = 1 + 2 * s * pa
        pa = pa * (1 + s + s * pa) / wbar
        pa = rng.binomial(2 * N, pa) / (2 * N)
        p[alive] = pa
        alive = (p > 0) & (p < 1)
    return (p == 1).mean()

N, s, reps = 100, 0.02, 40000
rng2 = np.random.default_rng(123)
sim = fix_prob(N, s, reps, rng2)
p0 = 1 / (2 * N)
kimura = (1 - np.exp(-4 * N * s * p0)) / (1 - np.exp(-4 * N * s))
print()
print(f"3. Fixation probability (N = {N}, s = {s}, N*s = {N*s:.1f}, {reps} replicates)")
print(f"   simulated        = {sim:.4f}")
print(f"   Kimura formula   = {kimura:.4f}")
print(f"   Haldane 2s       = {2*s:.4f}")
print(f"   neutral 1/(2N)   = {p0:.4f}")

# 4. Sweep time, haploid logistic approximation
N, s = 10000, 0.01
eps = 1 / (2 * N)
t_formula = np.log(((1 - eps) / eps) ** 2) / np.log(1 + s)
p, t = eps, 0
while p < 1 - eps:
    p = p * (1 + s) / (1 + s * p)
    t += 1
print()
print(f"4. Deterministic sweep time (s = {s}, from 1/(2N) to 1-1/(2N), N = {N})")
print(f"   formula = {t_formula:.0f} generations; iteration = {t} generations; 2ln(2N)/s = {2*np.log(2*N)/s:.0f}")

# 5. Overdominance equilibrium: w_AA = 1-s, w_AS = 1, w_SS = 1-t
s_, t_ = 0.1, 0.5
q = 0.01
for _ in range(5000):
    p = 1 - q
    wbar = p**2 * (1 - s_) + 2 * p * q + q**2 * (1 - t_)
    wS = p * 1 + q * (1 - t_)
    q = q * wS / wbar
p = 1 - q
wbar = p**2 * (1 - s_) + 2 * p * q + q**2 * (1 - t_)
print()
print(f"5. Overdominance (s = {s_}, t = {t_})")
print(f"   iterated q = {q:.4f}; predicted s/(s+t) = {s_/(s_+t_):.4f}")
print(f"   iterated mean fitness = {wbar:.4f}; predicted 1 - st/(s+t) = {1 - s_*t_/(s_+t_):.4f}")

# 6. Mutation-selection balance
def msb(mu, s, h, T=200000):
    q = 0.0
    for _ in range(T):
        p = 1 - q
        wAA, wAa, waa = 1.0, 1 - h * s, 1 - s
        wbar = p**2 * wAA + 2 * p * q * wAa + q**2 * waa
        wa = p * wAa + q * waa
        q = q * wa / wbar
        q = q + mu * (1 - q)
    return q

mu = 1e-5
print()
print(f"6. Mutation-selection balance (mu = {mu})")
for s, h, label in [(1.0, 0.0, "recessive lethal"), (0.5, 0.0, "recessive, s=0.5"), (0.1, 0.05, "partly dominant h=0.05, s=0.1")]:
    qh = msb(mu, s, h)
    pred = np.sqrt(mu / s) if h == 0 else mu / (h * s)
    print(f"   {label:32s} iterated q = {qh:.5f}; approx = {pred:.5f}")
```

**Output**

```text
1. Delta p per generation (s = 0.1)
    h     p=0.10     p=0.50     p=0.90
  0.0    0.00090    0.01220    0.00749
  0.5    0.00446    0.01190    0.00413
  1.0    0.00795    0.01163    0.00082

2. Regression estimate of s from ln(p/q) vs t (true s = 0.05, N = 100000, 10 replicates)
   mean s_hat = 0.0499, sd = 0.0011

3. Fixation probability (N = 100, s = 0.02, N*s = 2.0, 40000 replicates)
   simulated        = 0.0399
   Kimura formula   = 0.0392
   Haldane 2s       = 0.0400
   neutral 1/(2N)   = 0.0050

4. Deterministic sweep time (s = 0.01, from 1/(2N) to 1-1/(2N), N = 10000)
   formula = 1991 generations; iteration = 1991 generations; 2ln(2N)/s = 1981

5. Overdominance (s = 0.1, t = 0.5)
   iterated q = 0.1667; predicted s/(s+t) = 0.1667
   iterated mean fitness = 0.9167; predicted 1 - st/(s+t) = 0.9167

6. Mutation-selection balance (mu = 1e-05)
   recessive lethal                 iterated q = 0.00316; approx = 0.00316
   recessive, s=0.5                 iterated q = 0.00447; approx = 0.00447
   partly dominant h=0.05, s=0.1    iterated q = 0.00193; approx = 0.00200
```

**Interpretation of the output:**

1. **Dominance.** At $p=0.1$ the dominant beneficial allele ($h=1$) changes about nine times faster per generation than the recessive one ($h=0$). At $p=0.9$ the ranking reverses. This matches the formula $\Delta p\approx sp q[h+p(1-2h)]$.
2. **Estimating $s$.** Regressing $\ln(p/q)$ on time recovered the true value of $0.05$ to within about $0.001$ across replicates, because the population size was large and drift was small. Smaller populations or shorter series would give noisier estimates.
3. **Fixation probability.** A new mutation with $Ns=2$ fixed about 8 times more often than a neutral one ($0.0399$ versus $0.005$). The simulated value agrees with Kimura's formula to within sampling and approximation error, and Haldane's $2s$ is close.
4. **Sweep time.** A mutation with $s=0.01$ in a population of $10^4$ takes roughly 2,000 generations to sweep under the deterministic logistic approximation. The iteration matches the closed form exactly, and $2\ln(2N)/s$ is a good shortcut.
5. **Overdominance.** The iterated equilibrium frequency and mean fitness match the analytical predictions $s/(s+t)$ and $1-st/(s+t)$.
6. **Mutation–selection balance.** For recessive alleles, the iterated frequency matches $\sqrt{\mu/s}$. For the partly dominant case the approximation $\mu/(hs)$ is slightly high ($0.00200$ versus $0.00193$) because the approximation neglects higher-order terms, which is expected when $h$ is small.

### Common Pitfalls

- **Sign and reference confusion.** Using a formula written for $w=1+s$ with a value of $s$ reported under $w=1-s$ reverses the direction of selection.
- **Mixing parameterizations.** An $s$ defined as the heterozygote effect (additive model) differs by a factor of 2 from an $s$ defined as the homozygote difference.
- **Ignoring drift.** In small populations, an apparent change in frequency may be drift. Neutral expectations should be the null model.
- **Treating $s$ as constant.** Selection coefficients can vary with environment, genetic background, allele frequency, and time.
- **Single-stage measurement.** Total selection acts across the life cycle, so a coefficient measured at one stage may not represent net fitness.
- **Over-applying weak-selection formulas.** Approximations such as $\bar{w}\approx 1$ and $\ln(1+s)\approx s$ fail when $s$ is large, for example for lethal alleles.
- **Misreading scaled coefficients.** Quantities such as $2N_es$ and $4N_es$ combine population size with selection, so identical $s$ values can have very different consequences in different populations.

**Key Points**

- A selection coefficient quantifies the relative fitness difference between genotypes. The sign convention ($w=1-s$ versus $w=1+s$) and reference genotype must always be stated.
- The dominance coefficient $h$ governs how selection acts on heterozygotes and strongly affects the trajectory of allele frequency, especially at low and high frequencies.
- For haploid selection, $\ln(p/q)$ rises linearly in time with slope $\ln(1+s)$. For additive diploid selection, the allele-level coefficient is about $s/2$ under the common parameterization.
- In continuous time, the selection coefficient is the difference in Malthusian parameters, and $dp/dt=spq$.
- Deleterious alleles persist at mutation–selection balance, $\sqrt{\mu/s}$ for recessives and $\mu/(hs)$ for partially dominant alleles.
- The effectiveness of selection depends on $N_e s$. Alleles with $|N_e s|\ll 1$ are effectively neutral, and the fixation probability of a new beneficial mutation is roughly $2s$ when $N_e s$ is large.
- Selection coefficients are estimated from competition assays, allele frequency time series, field fitness components, or sequence data. Each has distinct biases and depends on model assumptions.
- The coefficient is not an intrinsic property of an allele: it depends on genetic background, environment, allele frequency, and life-history stage.

**Conclusion**

The selection coefficient is the basic unit of quantitative analysis in population genetics. It translates fitness differences into predictions about changes in allele frequency, the time scale of evolutionary change, the fate of new mutations, and the equilibrium levels of deleterious and balanced polymorphisms. Reliable use requires care about conventions, an understanding of how dominance and population size modify its effects, and attention to the ways in which real selection varies across environments, backgrounds, and life stages.

**Related Topics**

- Relative fitness and absolute fitness measurement
- Dominance, overdominance, and heterozygote advantage
- Mutation–selection balance and genetic load
- Genetic drift and effective population size
- Kimura's diffusion approximation and fixation probability
- Nearly neutral theory of molecular evolution
- Distribution of fitness effects (DFE)
- Selective sweeps and genetic hitchhiking
- Epistasis, pleiotropy, and fitness landscapes
- Frequency dependent selection
- Selection gradients and the Lande equation
- Experimental evolution and competitive fitness assays