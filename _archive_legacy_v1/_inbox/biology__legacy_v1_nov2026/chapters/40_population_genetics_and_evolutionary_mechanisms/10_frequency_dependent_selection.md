## Frequency Dependent Selection

### Definition and Core Concept

**Frequency dependent selection (FDS)** is a mode of natural selection in which the fitness of a phenotype or genotype depends on how common it is in the population. Under constant-fitness models, such as simple directional selection, a genotype has a fixed relative fitness whatever the population composition. Under FDS the fitness of genotype $i$ is a function of the population's genotype or allele frequencies:

$$w_i = w_i(\mathbf{p})$$

where $\mathbf{p}$ is the vector of allele or phenotype frequencies. The selective environment is partly *made of the population itself*: the competitors, mates, predators, pathogens, or social partners an individual meets depend on what other individuals are doing or carrying.

Two forms are recognized:

- **Negative frequency dependent selection (NFDS)** favors rare types, and fitness declines as frequency increases. It tends to maintain polymorphism.
- **Positive frequency dependent selection (PFDS)** favors common types, and fitness rises as frequency increases. It tends to erode polymorphism and drive fixation of whichever type is already more frequent.

### Prerequisite Refresher

- **Allele frequency**: the proportion of gene copies at a locus that are a given allele. For two alleles $A$ and $a$ it is $p$ and $q=1-p$.
- **Relative fitness ($w$)**: the average reproductive contribution of a genotype or phenotype to the next generation, scaled relative to other types.
- **Mean fitness ($\bar{w}$)**: the frequency-weighted average fitness, $\bar{w}=\sum_i x_i w_i$, where $x_i$ is the frequency of type $i$.
- **Balancing selection**: any selection regime that maintains genetic variation at a locus over long timescales. FDS is one of its principal forms.

For two haploid types $A$ and $B$ with frequencies $p$ and $q=1-p$, one generation of selection changes the frequency of $A$ by:

$$p'=\frac{p\,w_A}{\bar{w}},\qquad \Delta p=\frac{p\,q\,(w_A-w_B)}{\bar{w}}$$

Under FDS, $w_A$ and $w_B$ are themselves functions of $p$, so $\Delta p$ becomes a nonlinear function of $p$.

### Classification of Frequency Dependent Selection

| Criterion | Categories | Notes |
| --- | --- | --- |
| Direction of dependence | Negative (rare advantage) vs. positive (common advantage) | Determines whether polymorphism is maintained or lost |
| Level of fitness assignment | Allelic, genotypic, or phenotypic | Phenotypic FDS is typical for behavior and color polymorphisms |
| Interaction partner | Intraspecific vs. interspecific (host–parasite, predator–prey, mimic–model) | Interspecific FDS often drives coevolutionary cycles |
| Source of dependence | Predation (apostatic selection), competition, mating system, pathogen resistance, pollination, social interaction | Each source defines a distinct mechanism |
| Temporal dynamics | Convergent to equilibrium, damped oscillations, or sustained cycles | Delays and multi-type interactions promote cycling |

**Apostatic selection** is a specific case of NFDS in which predators form a "search image" for common prey forms and overlook rare forms, so the rare prey form enjoys higher survival.

### Mathematical Framework

#### General Diploid Model

For a biallelic locus with genotype fitnesses $w_{AA}(p)$, $w_{Aa}(p)$, and $w_{aa}(p)$, the marginal fitnesses of the alleles are:

$$w_A=p\,w_{AA}+q\,w_{Aa},\qquad w_a=p\,w_{Aa}+q\,w_{aa}$$

and the change in allele frequency is:

$$\Delta p=\frac{p\,q\,(w_A-w_a)}{\bar{w}}$$

#### Equilibria and Stability

An interior equilibrium $p^*$ (with $0<p^*<1$) satisfies $w_A(p^*)=w_a(p^*)$. For a one-dimensional deterministic recursion $p'=f(p)$, the equilibrium is locally stable when:

$$\left|\,f'(p^*)\,\right|<1,\quad\text{equivalently}\quad -2<\left.\frac{d\,\Delta p}{dp}\right|_{p^*}<0$$

Within a monotone range, a negative slope of the fitness difference $(w_A-w_a)$ against $p$ at $p^*$ indicates a stable equilibrium (NFDS). A positive slope indicates an unstable equilibrium (PFDS).

#### Worked Linear Model: Negative FDS

Let the marginal fitnesses be linear functions of frequency, with $s$ measuring the strength of frequency dependence and $0<s<2$ so that fitnesses stay positive:

$$w_A=1+s\left(\tfrac{1}{2}-p\right),\qquad w_B=1+s\left(\tfrac{1}{2}-q\right)$$

Then:

$$w_A-w_B=s\,(1-2p),\qquad \bar{w}=1-\frac{s\,(1-2p)^2}{2}$$



$$\Delta p=\frac{s\,p\,q\,(1-2p)}{\bar{w}}$$

- The equilibrium is at $p^*=1/2$.
- When $p<1/2$, $\Delta p>0$. When $p>1/2$, $\Delta p<0$.
- At the equilibrium, $\left.d\Delta p/dp\right|_{p^*}=-s/2$, which lies within $(-2,0)$ for $0<s<2$. The equilibrium is therefore locally stable, and approach to it is monotone for this parameterization.

#### Worked Linear Model: Positive FDS

Reversing the sign of the frequency dependence:

$$w_A=1+s\left(p-\tfrac{1}{2}\right),\qquad w_B=1+s\left(q-\tfrac{1}{2}\right)$$



$$\Delta p=\frac{s\,p\,q\,(2p-1)}{\bar{w}}$$

The interior equilibrium $p^*=1/2$ is unstable. The system is bistable: whichever allele starts above $1/2$ goes to fixation. Only the boundaries $p=0$ and $p=1$ are stable. The final outcome depends on initial conditions (a priority effect), and chance drift near $p^*$ can decide it.

#### Mean Fitness Is Not Generally Maximized

With constant genotype fitnesses, selection increases mean fitness each generation. Under FDS this guarantee does not hold, because the fitness landscape changes as frequencies change. The Hawk–Dove game illustrates this. Its mean payoff is $\bar{w}=w_0+V/2-Cp^2/2$, where $w_0$ is a baseline fitness, $V$ the resource value, $C$ the cost of injury, and $p$ the frequency of Hawks. Mean fitness is highest in an all-Dove population ($p=0$). But the population converges to $p^*=V/C$, where mean fitness is lower. Evolutionary equilibria under FDS need not maximize population-level fitness.

#### Multiallelic Case: Self-Incompatibility Alleles

In gametophytic self-incompatibility, a pollen grain carrying allele $S_i$ is rejected by plants that carry $S_i$ in the style. In a simplified model ignoring homozygotes (which cannot form), the fraction of plants that accept pollen with allele $S_i$ is approximately $1-2p_i$. Pollen carrying a rare allele finds more compatible mates, so the fitness of allele $S_i$ declines as $p_i$ rises. With $n$ alleles at equilibrium, all alleles reach equal frequency:

$$p_i^*=\frac{1}{n}$$

Rare new alleles are favored when they arise, which makes selection push the allele count upward until limited by drift and mutation.

#### Fisher's Sex Ratio Argument

Let $m$ be the fraction of males in the population. Every offspring has exactly one mother and one father, so the average reproductive success per male is proportional to $1/m$ and per female to $1/(1-m)$. When males are rare, a parent producing sons has higher expected grandchildren, so selection favors male-biased broods. When males are common, the reverse holds. The stable equilibrium is $m^*=1/2$. This is a classic NFDS result, although the 1:1 ratio can shift under local mate competition and other conditions.

### Game-Theoretic View

When an individual's fitness depends on the strategies of others, FDS can be analyzed with **evolutionary game theory**.

**Evolutionary stable strategy (ESS)**: a strategy that, once common, cannot be invaded by any rare alternative strategy. If $E(I,J)$ is the payoff to strategy $I$ against $J$, strategy $I$ is an ESS if, for every alternative $J$, either $E(I,I)>E(J,I)$, or $E(I,I)=E(J,I)$ and $E(I,J)>E(J,J)$.

**Replicator dynamics** describe the change in the frequency $x_i$ of strategy $i$:

$$\frac{dx_i}{dt}=x_i\left(f_i-\bar{f}\right)$$

where $f_i$ is the payoff (fitness) of strategy $i$ and $\bar{f}$ is the population mean payoff.

#### Hawk–Dove Game

Hawks always escalate. Doves display and retreat. With $V<C$:

$$w_H-w_D=\frac{V-pC}{2},\qquad p^*=\frac{V}{C}$$

At $p^*$ the population is a mixed ESS, which can be realized as a polymorphism of pure types or as a mixed strategy within each individual. Hawks do well when rare (they meet mostly Doves), and Doves do well when Hawks are common (Hawk–Hawk fights are costly).

#### Rock–Paper–Scissors Dynamics

Three types with cyclic dominance (A beats B, B beats C, C beats A) have a zero-sum payoff matrix such as:

$$M=\begin{pmatrix}0&-1&1\\1&0&-1\\-1&1&0\end{pmatrix}$$

The interior equilibrium $(1/3,1/3,1/3)$ is neutrally stable in the basic continuous-time replicator model: trajectories are closed orbits and the types cycle indefinitely. Real systems add features (spatial structure, noise, payoff asymmetries) that change cycling into convergence or extinction of types. The behavior depends on payoff parameters and model structure.

### Biological Mechanisms Generating FDS

1. **Predator search image and apostatic selection.** Predators preferentially take the commonest prey morph, favoring rare morphs.
2. **Host–parasite coevolution (Red Queen dynamics).** Parasites adapt to the most common host genotypes, so common resistance genotypes lose their advantage and rare genotypes gain it. This can produce time-lagged allele frequency cycles.
3. **Mating system constraints.** Self-incompatibility systems give rare alleles more compatible partners.
4. **Mate choice and rare male advantage.** Females may prefer unfamiliar or rare phenotypes. Males with rare color patterns may escape predators or attract more mates.
5. **Intraspecific resource competition.** Individuals of a common phenotype compete with many similar individuals, while rare phenotypes use underexploited resources.
6. **Sex ratio selection.** The rarer sex has higher per-capita reproductive success.
7. **Mimicry and warning signals.** Müllerian mimicry shows positive FDS (more common signals are learned faster by predators), while Batesian mimicry shows negative FDS on the mimic relative to its model (too many mimics erode the signal).
8. **Microbial interactions.** Toxin production, resistance, and cross-feeding can generate cyclic or stable coexistence among strains.
9. **Behavioral strategies.** Alternative reproductive tactics, such as sneaking versus guarding, often pay off differently depending on the frequency of the competing tactics.

### Illustration: Fitness as a Function of Allele Frequency

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" font-family="sans-serif" font-size="13" fill="none" stroke="currentColor">
<title>Fitness as a function of allele frequency (svg_diagram)</title>
<text x="450" y="22" text-anchor="middle" fill="currentColor" stroke="none" font-size="16" font-weight="bold">Fitness as a function of allele frequency (svg_diagram)</text>
<text x="225" y="52" text-anchor="middle" fill="currentColor" stroke="none">Negative FDS: stable equilibrium</text>
<text x="665" y="52" text-anchor="middle" fill="currentColor" stroke="none">Positive FDS: unstable equilibrium</text>
<line x1="60" y1="290" x2="390" y2="290" stroke-width="1.5" />
<line x1="60" y1="70" x2="60" y2="290" stroke-width="1.5" />
<line x1="60" y1="70" x2="390" y2="290" stroke="#d62728" stroke-width="2.5" />
<line x1="60" y1="290" x2="390" y2="70" stroke="#1f77b4" stroke-width="2.5" />
<line x1="225" y1="180" x2="225" y2="290" stroke-dasharray="4,4" />
<circle cx="225" cy="180" r="5" fill="currentColor" />
<text x="95" y="95" fill="#d62728" stroke="none">w_A</text>
<text x="95" y="268" fill="#1f77b4" stroke="none">w_B</text>
<text x="60" y="307" text-anchor="middle" fill="currentColor" stroke="none">0</text>
<text x="225" y="307" text-anchor="middle" fill="currentColor" stroke="none">0.5</text>
<text x="390" y="307" text-anchor="middle" fill="currentColor" stroke="none">1</text>
<line x1="90" y1="322" x2="200" y2="322" marker-end="url(#arr)" stroke-width="1.5" />
<line x1="360" y1="322" x2="250" y2="322" marker-end="url(#arr)" stroke-width="1.5" />
<text x="225" y="348" text-anchor="middle" fill="currentColor" stroke="none">Frequency of allele A (p)</text>
<text x="20" y="180" text-anchor="middle" fill="currentColor" stroke="none" transform="rotate(-90 20 180)">Fitness (w)</text>
<line x1="500" y1="290" x2="830" y2="290" stroke-width="1.5" />
<line x1="500" y1="70" x2="500" y2="290" stroke-width="1.5" />
<line x1="500" y1="290" x2="830" y2="70" stroke="#d62728" stroke-width="2.5" />
<line x1="500" y1="70" x2="830" y2="290" stroke="#1f77b4" stroke-width="2.5" />
<line x1="665" y1="180" x2="665" y2="290" stroke-dasharray="4,4" />
<circle cx="665" cy="180" r="5" fill="none" stroke-width="2" />
<text x="780" y="95" fill="#d62728" stroke="none">w_A</text>
<text x="535" y="95" fill="#1f77b4" stroke="none">w_B</text>
<text x="500" y="307" text-anchor="middle" fill="currentColor" stroke="none">0</text>
<text x="665" y="307" text-anchor="middle" fill="currentColor" stroke="none">0.5</text>
<text x="830" y="307" text-anchor="middle" fill="currentColor" stroke="none">1</text>
<line x1="640" y1="322" x2="530" y2="322" marker-end="url(#arr)" stroke-width="1.5" />
<line x1="690" y1="322" x2="800" y2="322" marker-end="url(#arr)" stroke-width="1.5" />
<text x="665" y="348" text-anchor="middle" fill="currentColor" stroke="none">Frequency of allele A (p)</text>
<text x="460" y="180" text-anchor="middle" fill="currentColor" stroke="none" transform="rotate(-90 460 180)">Fitness (w)</text>
</svg>

The arrows along the bottom of each panel show the direction in which $p$ changes. Under NFDS the arrows point toward the crossing point, and under PFDS they point away from it.

### Feedback Structure of Negative FDS

```mermaid
flowchart TD
    A["Type X is rare"] --> B["Type X has higher fitness"]
    B --> C["Frequency of X increases"]
    C --> D["Type X becomes common"]
    D --> E["Type X loses its advantage"]
    E --> F["Frequency of X decreases"]
    F --> A
    C --> G["Equilibrium where fitnesses are equal"]
    F --> G
```

### Taxonomy of Mechanisms and Outcomes

```mermaid
flowchart LR
    FDS["Frequency dependent selection"] --> NEG["Negative: rare type favored"]
    FDS --> POS["Positive: common type favored"]
    NEG --> N1["Stable polymorphism"]
    NEG --> N2["Cycles with time lags"]
    NEG --> N3["Examples: S-alleles, MHC, sex ratio, guppy colors"]
    POS --> P1["Loss of variation"]
    POS --> P2["Bistability and priority effects"]
    POS --> P3["Examples: Mullerian mimicry, conformity bias"]
```

### Classic Empirical Examples

**Example 1: Self-incompatibility (S-locus) in flowering plants.**

Rare S-alleles are strongly favored because pollen carrying them can fertilize more plants. Populations typically maintain many alleles at this locus (tens in several species), and allelic lineages are often older than the species themselves, a pattern called trans-species polymorphism.

**Example 2: Major histocompatibility complex (MHC) in vertebrates.**

Rare MHC alleles may confer resistance to pathogens that have adapted to common alleles. MHC polymorphism is extreme and often shared across species. The relative contributions of FDS, heterozygote advantage, and fluctuating selection to MHC variation are debated.

**Example 3: Host–parasite dynamics in Daphnia and Pasteuria.**

Experiments using dormant stages archived in pond sediment (time-shift experiments) showed that parasites were generally better adapted to contemporary hosts than to hosts from the past, consistent with Red Queen dynamics driven by negative frequency dependence.

**Example 4: Scale-eating cichlid, Perissodus microlepis (Lake Tanganyika).**

Individuals have mouths twisted either left or right and attack prey from the corresponding side. Prey become more wary of the more common attack direction, favoring the rarer morph. Morph frequencies have been reported to oscillate around 1:1 over multi-year periods. The genetic basis of the asymmetry has been debated.

**Example 5: Side-blotched lizard, Uta stansburiana.**

Males have orange, blue, or yellow throats corresponding to alternative reproductive strategies. Orange males, with large territories, beat blue males, who guard a single mate. Blue males beat yellow sneakers. Yellow sneakers beat orange males, who cannot guard all their females. This cyclic dominance resembles rock–paper–scissors, and morph frequencies have been reported to fluctuate over multiple years.

**Example 6: Guppies, Poecilia reticulata.**

Males with rare color patterns have been reported to have higher mating success in experiments and higher survival in natural populations, consistent with NFDS maintaining color pattern variation.

**Example 7: Color polymorphism in the orchid Dactylorhiza sambucina.**

This species offers no reward to pollinators. Naive pollinators sample flower colors, and the rarer color morph receives disproportionately more visits and has higher reproductive success. This produces NFDS on flower color in a deceptive-pollination system.

**Example 8: Bacterial toxin–resistance interactions in Escherichia coli.**

Strains that produce a toxin (colicin), strains resistant to it, and strains sensitive to it show cyclic dominance. Resistance carries a cost, and toxin production carries a cost. In experiments, coexistence of all three required spatially structured environments. In well-mixed liquid cultures, diversity was lost.

**Example 9: Long-term evolution experiment in E. coli.**

In one experimental population, two lineages (called S and L) coexisted over long periods. Their coexistence depended on cross-feeding on metabolic by-products, and each lineage invaded when rare. This is a laboratory demonstration of NFDS with a metabolic mechanism.

**Example 10: Mimicry rings in Heliconius butterflies.**

Müllerian mimicry exhibits positive frequency dependence, because predators learn to avoid a warning pattern faster when it is common. Positive FDS helps explain why co-mimics converge on shared patterns, while geographic variation in patterns is maintained by migration, drift, and local population history.

**Example 11: Apostatic selection in banded snails (Cepaea).**

Thrush predation on shell color and banding morphs has been shown experimentally to favor common morphs being taken more often than expected. Shell polymorphism in the wild is also shaped by climate, microhabitat, and drift, so apostatic selection is only one contributor.

### Distinguishing FDS from Related Mechanisms

| Mechanism | Fitness depends on | Typical outcome | Example |
| --- | --- | --- | --- |
| Directional selection | Genotype only (constant) | Fixation of favored allele | Antibiotic resistance under drug exposure |
| Heterozygote advantage (overdominance) | Genotype only (constant, heterozygote highest) | Stable polymorphism | Sickle-cell allele in malarial regions |
| Negative FDS | Genotype and its frequency | Stable polymorphism or cycles | S-alleles, MHC |
| Positive FDS | Genotype and its frequency | Fixation of the common type | Müllerian mimicry |
| Fluctuating (temporal) selection | Environment varying in time | Variable allele frequencies, sometimes polymorphism | Seasonal color morph shifts |
| Spatially varying selection | Local environment | Clines, polymorphism with migration | Altitude adaptation |

Heterozygote advantage and NFDS both maintain polymorphism, but their diagnostic difference is how fitness responds to frequency. Under overdominance, genotype fitnesses stay constant as frequencies change. Under NFDS, the fitness of a given genotype itself changes with frequency.

### Evolutionary Consequences

- **Maintenance of genetic variation.** NFDS maintains polymorphism in the face of drift and is a major form of balancing selection.
- **Long coalescence times near the selected site.** Alleles maintained for long periods accumulate linked neutral variation, which can elevate nucleotide diversity locally.
- **Trans-species polymorphism.** When balancing selection is old and strong, allelic lineages can predate speciation events, so alleles from different species can be more similar to each other than to other alleles within the same species.
- **Cycles and non-equilibrium dynamics.** Time lags (for example, host–parasite generation delays) or multi-type cyclic dominance can generate sustained oscillations rather than a stable point.
- **Evolutionary branching and speciation.** Models of competition in which rare phenotypes face less competition show that populations can evolve toward a point where selection becomes disruptive, enabling evolutionary branching. Whether this contributes to sympatric speciation in nature is debated [Inference: the relative importance in natural populations is not firmly established].
- **Genetic load considerations.** Because mean fitness need not increase under FDS, equilibria may carry a load relative to a hypothetical optimum.
- **Drift interaction.** NFDS opposes loss of alleles by drift, while PFDS amplifies chance fluctuations and accelerates fixation.

### Detection and Measurement

#### Experimental Approaches

1. **Frequency manipulation experiments.** Establish replicate populations or cohorts at different starting frequencies of the types, measure fitness components (survival, mating success, fecundity), and test for a relationship between fitness and frequency.
2. **Regression of fitness on frequency.** Fit a linear model of relative fitness against the type's frequency:

$$w_i=a+b\,x_i+\varepsilon$$

A significantly negative slope $b$ indicates NFDS, and a significantly positive slope indicates PFDS. Because frequencies and fitness estimates both carry sampling error, and other factors co-vary with frequency, results should be interpreted with care.

3. **Invasion tests (invasibility from rarity).** Introduce a type at low frequency into a resident population. A rare type that increases (mutual invasibility among types) is a strong test of NFDS-based coexistence.
4. **Time-shift experiments.** Expose organisms to antagonists (such as parasites) from past, present, and future time points to detect time-dependent adaptation.

#### Observational and Genomic Approaches

1. **Temporal allele frequency series.** Long-term monitoring showing restoring dynamics (frequencies returning to a central value after perturbation) supports NFDS.
2. **Cyclic or oscillating frequencies.** Sustained oscillations with lags consistent with biology (for example, host–parasite generation times) are suggestive.
3. **Genomic signatures of balancing selection.** These include elevated local nucleotide diversity, an excess of intermediate-frequency variants (high Tajima's $D$), shared polymorphism across species, and clusters of SNPs at similar frequencies, which methods such as the $\beta$ statistic target.

**Caveat:** these genomic signatures indicate balancing selection broadly and do not distinguish NFDS from overdominance or fluctuating selection. Demographic history, such as population bottlenecks and admixture, can mimic or mask them.

### Practical Simulation

The following Python code implements the deterministic recursion for the linear models, a stochastic Wright–Fisher simulation that adds genetic drift, a Hawk–Dove replicator, and a rock–paper–scissors replicator. Numerical results depend on parameter values, the random seed, and library versions, so outputs may vary between environments.

**Example**

```python
import numpy as np

def fitnesses(p, s, mode):
    q = 1.0 - p
    if mode == "negative":
        wA = 1.0 + s * (0.5 - p)
        wB = 1.0 + s * (0.5 - q)
    elif mode == "positive":
        wA = 1.0 + s * (p - 0.5)
        wB = 1.0 + s * (q - 0.5)
    else:
        wA = wB = 1.0
    return wA, wB

def next_p(p, s, mode):
    wA, wB = fitnesses(p, s, mode)
    wbar = p * wA + (1 - p) * wB
    return p * wA / wbar

def trajectory(p0, s, mode, T):
    ps = [p0]
    for _ in range(T):
        ps.append(next_p(ps[-1], s, mode))
    return ps

s = 0.8
print("Deterministic trajectories (s = 0.8)")
for mode, starts in [("negative", [0.05, 0.95]), ("positive", [0.45, 0.55])]:
    for p0 in starts:
        tr = trajectory(p0, s, mode, 60)
        print(f"{mode:8s} p0={p0:.2f}  t=0:{tr[0]:.3f}  t=5:{tr[5]:.3f}  "
              f"t=10:{tr[10]:.3f}  t=20:{tr[20]:.3f}  t=60:{tr[60]:.3f}")

def wright_fisher(p0, N, s, mode, T, rng):
    p = p0
    for t in range(T):
        p = next_p(p, s, mode)
        k = rng.binomial(2 * N, p)
        p = k / (2 * N)
        if p in (0.0, 1.0):
            return p, t + 1
    return p, T

rng = np.random.default_rng(42)
N, T, reps = 100, 500, 200
print()
print(f"Wright-Fisher (N={N}, T={T}, reps={reps}, p0=0.5, s=0.8)")
for mode in ["neutral", "negative", "positive"]:
    finals, fixed = [], 0
    for _ in range(reps):
        pf, tf = wright_fisher(0.5, N, s, mode, T, rng)
        finals.append(pf)
        if pf in (0.0, 1.0):
            fixed += 1
    finals = np.array(finals)
    print(f"{mode:8s} fixed/lost: {fixed:3d}/{reps}  "
          f"mean final p: {finals.mean():.3f}  sd: {finals.std():.3f}")

def hawk_dove(V, C, p0, T, dt=0.1):
    p = p0
    for _ in range(T):
        wH = p * (V - C) / 2 + (1 - p) * V
        wD = (1 - p) * V / 2
        p += dt * p * (1 - p) * (wH - wD)
    return p

print()
for V, C in [(2, 4), (2, 6)]:
    print(f"Hawk-Dove V={V}, C={C}: predicted p*={V/C:.3f}; "
          f"simulated from 0.05 -> {hawk_dove(V, C, 0.05, 3000):.3f}; "
          f"from 0.95 -> {hawk_dove(V, C, 0.95, 3000):.3f}")

A = np.array([[0, -1, 1], [1, 0, -1], [-1, 1, 0]], dtype=float)
x = np.array([0.5, 0.3, 0.2])
dt = 0.01
print()
print("Rock-paper-scissors replicator (zero-sum payoff, dt=0.01)")
for t in range(0, 3001):
    if t % 600 == 0:
        print(f"step {t:4d}: {np.round(x, 3)}")
    f = A @ x
    fbar = x @ f
    x = x + dt * x * (f - fbar)
    x = x / x.sum()
```

**Output**

```text
Deterministic trajectories (s = 0.8)
negative p0=0.05  t=0:0.050  t=5:0.405  t=10:0.492  t=20:0.500  t=60:0.500
negative p0=0.95  t=0:0.950  t=5:0.595  t=10:0.508  t=20:0.500  t=60:0.500
positive p0=0.45  t=0:0.450  t=5:0.258  t=10:0.017  t=20:0.000  t=60:0.000
positive p0=0.55  t=0:0.550  t=5:0.742  t=10:0.983  t=20:1.000  t=60:1.000

Wright-Fisher (N=100, T=500, reps=200, p0=0.5, s=0.8)
neutral  fixed/lost: 179/200  mean final p: 0.481  sd: 0.481
negative fixed/lost:   0/200  mean final p: 0.496  sd: 0.046
positive fixed/lost: 200/200  mean final p: 0.530  sd: 0.499

Hawk-Dove V=2, C=4: predicted p*=0.500; simulated from 0.05 -> 0.500; from 0.95 -> 0.500
Hawk-Dove V=2, C=6: predicted p*=0.333; simulated from 0.05 -> 0.333; from 0.95 -> 0.333

Rock-paper-scissors replicator (zero-sum payoff, dt=0.01)
step    0: [0.5 0.3 0.2]
step  600: [0.195 0.308 0.496]
step 1200: [0.463 0.357 0.18 ]
step 1800: [0.221 0.257 0.522]
step 2400: [0.412 0.415 0.172]
step 3000: [0.258 0.217 0.525]
```

**Interpretation of the output:**

- **Negative FDS** pulls the frequency to $p^*=0.5$ from both starting points. With drift included, no replicate lost an allele over 500 generations, and the standard deviation of final frequency was small (0.046).
- **Positive FDS** drives the allele that starts slightly above 0.5 to fixation and the one starting slightly below to loss. With drift, all 200 replicates ended in fixation or loss.
- **Neutral drift** with $N=100$ fixed or lost the allele in most replicates within 500 generations (179 of 200).
- **Hawk–Dove** converges to $V/C$, matching the analytic ESS from both starting frequencies.
- **Rock–paper–scissors** shows the three types cycling. In the exact continuous-time model the orbits are closed. The slowly growing amplitude visible in the output (the largest frequency rising from 0.5 to about 0.525 at later peaks) is consistent with the known outward drift of explicit Euler integration on a neutrally stable center. It is a numerical artifact and not a biological prediction.

### Common Pitfalls and Limitations

- **Confusing FDS with overdominance.** Both maintain polymorphism, but they differ in whether fitness depends on frequency. Experiments are needed to tell them apart. Observing polymorphism alone is not evidence of FDS.
- **Assuming a single mechanism.** Polymorphisms, such as MHC variation or snail shell patterns, usually reflect several selective forces acting together.
- **Equilibrium assumption.** Time lags, finite population size, spatial structure, and environmental change can prevent stable equilibria and produce cycles or extinctions.
- **Inference from snapshots.** A single population sample cannot show that fitness depends on frequency. Frequency manipulation or time series data are needed.
- **Frequency vs. density dependence.** Density dependent selection depends on population size or density, while FDS depends on the relative proportions of types. The two can occur simultaneously and are sometimes hard to separate empirically.
- **Model parameterization.** The linear models in this reference are illustrative. Real fitness functions are generally nonlinear, and stability conclusions depend on their shape.

**Key Points**

- FDS makes the fitness of a type depend on its frequency in the population.
- Negative FDS favors rare types and maintains polymorphism. Positive FDS favors common types and drives fixation.
- The interior equilibrium is $w_A(p^*)=w_B(p^*)$, and its stability is determined by the slope of the fitness difference at $p^*$.
- Mean fitness is not generally maximized under FDS. The Hawk–Dove ESS has lower mean payoff than an all-Dove population.
- Evolutionary game theory (ESS, replicator dynamics) provides the natural framework for analyzing frequency-dependent interactions, including Hawk–Dove and rock–paper–scissors systems.
- Well-documented cases include S-alleles, sex ratio, host–parasite interactions, cichlid mouth asymmetry, side-blotched lizard morphs, guppy color patterns, and bacterial toxin systems.
- Inference of FDS requires frequency manipulation, invasion tests, or time series. Genomic signatures of balancing selection are consistent with FDS but not specific to it.

**Conclusion**

Frequency dependent selection is a central mechanism of balancing selection in which the selective environment is shaped by the population's own composition. Negative FDS provides a robust explanation for long-term maintenance of variation, from sex ratios and self-incompatibility alleles to immune and color polymorphisms. Positive FDS explains convergence, such as shared warning signals. The mathematics of $\Delta p$ with frequency-dependent fitness, the stability analysis at the equilibrium, and the game-theoretic extensions together give a complete toolkit for modeling and interpreting these dynamics.

**Related Topics**

- Balancing selection and heterozygote advantage (overdominance)
- Hardy–Weinberg equilibrium and deviations from it
- Evolutionary game theory and evolutionarily stable strategies
- Red Queen hypothesis and host–parasite coevolution
- Major histocompatibility complex polymorphism
- Self-incompatibility systems in plants
- Fisher's principle and sex ratio evolution
- Mimicry: Batesian and Müllerian systems
- Adaptive dynamics and evolutionary branching
- Genomic detection of balancing selection (Tajima's $D$, $\beta$ statistic, HKA test)
- Fluctuating selection and spatially varying selection
- Genetic drift and effective population size