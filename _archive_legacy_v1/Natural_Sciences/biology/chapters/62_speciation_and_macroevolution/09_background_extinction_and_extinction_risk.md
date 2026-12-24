## Background Extinction and Extinction Risk


Background extinction is the continuous, low-level loss of species that occurs throughout geological time outside of mass extinction events. **Extinction risk** is the probability that a species, population, or clade will go extinct within a specified time frame, and it is shaped by intrinsic biological traits (range size, body size, ecology), extrinsic pressures (habitat loss, climate change, invasive species, overexploitation), and stochastic demographic, environmental, and genetic processes. Together, these concepts link paleontology (extinction rates measured from the fossil record), population biology (viability of small populations), and conservation science (assessment and prioritization of threatened species). This reference covers definitions and measurement, the fossil record of background extinction, theories of extinction dynamics, population-level drivers, trait-based and phylogenetic risk analyses, quantitative frameworks (population viability analysis, IUCN criteria), and the modern extinction crisis.

---

### Foundations

#### Definitions

| Term | Definition |
| --- | --- |
| Extinction | Permanent disappearance of all individuals of a species (or higher taxon) |
| Background extinction | Continuous, low-magnitude extinction that characterizes most of geologic time |
| Mass extinction | Short interval of globally elevated extinction affecting many taxa across habitats (see the mass extinction reference) |
| Pseudoextinction | Disappearance of a taxon because it evolved into a descendant form (phyletic transformation), not because the lineage ended |
| Local extinction (extirpation) | Loss of a species from part of its range while it persists elsewhere |
| Functional extinction | Population reduced so severely that it no longer performs its ecological role or cannot recover, though some individuals remain |
| Ecological extinction | Abundance so low that the species no longer affects community structure |
| Extinction rate | Number of extinctions per unit time, per lineage, or per unit species-time |
| Extinction risk | Probability of extinction within a defined time horizon |
| Extinction debt | Future extinctions that are already committed by current conditions (e.g., past habitat loss) but have not yet occurred |
| Extinction vortex | Self-reinforcing feedback among demographic, genetic, and environmental factors that drives a small population to extinction |
| Minimum viable population (MVP) | The smallest population size with a specified probability of persisting for a specified time |
| Species longevity (duration) | Time between origination and extinction of a species in the fossil record |
| Survivorship curve | Distribution of taxon durations, describing the probability of surviving to a given age |

#### Rates and Units

Extinction rates are commonly reported as:

- **Extinctions per lineage per million years:** $\mu$ (per-capita rate)
- **Extinctions per million species-years (E/MSY):** number of extinctions per million species per year
- **Percent of taxa lost per interval**

Relationship between the per-lineage rate and expected lifespan under a constant extinction rate:

$$E[\text{longevity}] = \frac{1}{\mu}$$

For example, a background rate of $\mu = 0.25$ per lineage per Myr implies an average species duration of ~4 Myr.

**Key Points**

- Background extinction is not zero, but it is low and approximately balanced over long timescales by speciation, keeping diversity within bounds (with net diversity change determined by $\lambda - \mu$, where $\lambda$ is the origination rate).
- Estimates of background rates depend heavily on taxon, time interval, and how sampling bias is treated.
- The distinction between background and mass extinction is one of degree and statistical outlier status, and it is debated whether they represent different regimes or the ends of a continuum **[Inference]**.

---

### Background Extinction in the Fossil Record

#### Typical Background Rates and Species Durations

Fossil species durations vary widely among groups.

| Group | Typical species duration (approx.) |
| --- | --- |
| Marine invertebrates (average) | ~1–10 Myr |
| Bivalves and gastropods | Often ~5–10+ Myr |
| Planktonic foraminifera | ~5–10 Myr (well-sampled) |
| Mammals | ~1–2 Myr (short in Cenozoic terrestrial record) |
| Birds | Estimated ~2–3+ Myr |
| Insects | Often longer, but poorly sampled |
| Diatoms and other microfossils | Often several million years |

**[Inference]** These are order-of-magnitude approximations; estimates vary among studies, datasets, and definitions of species in the fossil record.

Background extinction rates are often expressed in E/MSY. A commonly used baseline is approximately **0.1 to 1 E/MSY** (roughly 1 extinction per 1 million species per year corresponds to 1 E/MSY). Pimm et al. (1995) and De Vos et al. (2015) used background rates near 0.1–1 E/MSY for comparisons with modern rates.

Worked example: if the per-lineage extinction rate is $\mu = 0.5$ per Myr, then

$$\mu = 0.5 \times 10^{-6}\ \text{per year} = 0.5\ \text{E/MSY}$$

so an assemblage of 1,000,000 species would lose about 0.5 species per year on average, or about 1 species every 2 years.

#### Van Valen's Law of Constant Extinction

Van Valen (1973) observed that when the survivorship of taxa within homogeneous groups is plotted on a log scale against age, the curves are approximately linear. This implies a roughly constant probability of extinction independent of a taxon's age:

$$S(t) = S_0\, e^{-\mu t}$$

where $S(t)$ is the number of taxa still extant after time $t$ and $\mu$ is the constant per-lineage extinction rate.

**Interpretation and the Red Queen hypothesis:** if extinction risk does not depend on age, then taxa do not become better adapted with longer persistence relative to their environments, which Van Valen explained by continuous adaptive change of competing and interacting species ("running to stay in place"). This is the **Red Queen hypothesis**.

**Key Points**

- Later analyses found deviations: some taxa show age-dependent extinction (e.g., young taxa at higher risk, or older taxa at higher risk in some datasets), and curvature in survivorship curves indicates heterogeneity among lineages.
- Age-dependent extinction can be analyzed with Weibull survival models (see below).
- Heterogeneity among species (some with high risk and some with low risk) can produce concave-up survivorship curves even when each species has a constant hazard.

#### Weibull and Other Survival Models

The hazard function $h(t)$ is the instantaneous extinction rate for taxa of age $t$. The Weibull model allows age dependence:

$$h(t) = \frac{k}{\lambda}\left(\frac{t}{\lambda}\right)^{k-1}$$

with survival function

$$S(t) = \exp\!\left[-\left(\frac{t}{\lambda}\right)^{k}\right]$$

- $k = 1$: constant hazard (Van Valen's Law; exponential distribution)
- $k > 1$: hazard increases with age (senescence-like)
- $k < 1$: hazard decreases with age (young taxa are most vulnerable)

Worked example: With $\lambda = 5$ Myr and $k = 1$ the mean duration is 5 Myr and the median duration is $\lambda \ln 2 \approx 3.47$ Myr. The probability of surviving beyond 10 Myr is

$$S(10) = \exp\!\left[-\left(\frac{10}{5}\right)^{1}\right] = e^{-2} \approx 0.135$$

**[Inference]** Empirical hazard shapes differ among taxa and depend on sampling bias, so results vary.

#### Bias and Measurement Issues in the Fossil Record

| Bias | Description | Consequence |
| --- | --- | --- |
| Signor–Lipps effect | Last recorded occurrence is earlier than true extinction time, especially for rare taxa | Spreads apparent extinction backward and smears sudden events |
| Pull of the Recent | Living taxa have complete recent ranges, boosting apparent diversity toward the present | Underestimates recent extinction rate, inflates diversity |
| Uneven sampling | Changes in rock volume, preservation potential, and research effort | Apparent diversity changes may reflect sampling, not biology |
| Edge effects | Truncation of ranges at interval boundaries | Bias in rate estimates |
| Taxonomic issues | Over-splitting and lumping, pseudoextinction | Inflated or deflated extinction estimates |
| Range-through assumption | Assumes taxa were present between first and last occurrences | Can overestimate diversity in poorly sampled intervals |

**Statistical solutions:**

- **Capture–mark–recapture (CMR) and Bayesian birth–death models** (e.g., PyRate) estimate preservation rates and infer origination and extinction times and rates with uncertainty.
- **Rarefaction and shareholder quorum subsampling (SQS)** standardize sampling coverage.
- **Foote's per-capita rates** ($\hat{q}$, $\hat{p}$) use boundary-crossing taxa to correct for edge effects.

Foote's estimator for the per-capita extinction rate in interval $i$ of duration $\Delta t$, with $N_{bt}$ taxa crossing both boundaries and $N_{bL}$ taxa crossing the bottom boundary only (going extinct within the interval):

$$\hat{q} = -\frac{1}{\Delta t}\ln\!\left(\frac{N_{bt}}{N_{bt} + N_{bL}}\right)$$

Worked example: In a 4 Myr interval, 80 taxa cross both boundaries and 20 taxa cross only the lower boundary:

$$\hat{q} = -\frac{1}{4}\ln\!\left(\frac{80}{100}\right) = -\frac{1}{4}(-0.2231) = 0.0558\ \text{per lineage per Myr}$$

which corresponds to an expected duration of roughly $1/0.0558 \approx 17.9$ Myr for this taxon set. **[Inference]** This value reflects taxa that span the interval and may underestimate rates for short-lived taxa.

---

### Theoretical Frameworks for Extinction Dynamics

#### Diversity Dynamics and Equilibrium

Sepkoski's coupled logistic model of diversity assumes speciation and extinction rates depend on total diversity, with equilibrium at the carrying capacity $K$. Simplified per-lineage form:

$$\lambda(N) = \lambda_0\left(1 - \frac{N}{K}\right), \quad \mu(N) = \mu_0\left(1 + \frac{N}{K}\right)$$

At equilibrium ($\lambda = \mu$), diversity is stable. This provides a conceptual link between background extinction and diversity regulation (**diversity-dependent diversification**), though the existence and universality of equilibrium diversity are debated **[Inference]**.

#### Red Queen versus Court Jester

| Hypothesis | Driver of extinction | Prediction |
| --- | --- | --- |
| Red Queen (Van Valen) | Biotic interactions (competition, predation, parasitism) | Extinction risk roughly constant with age; independent of the physical environment |
| Court Jester (Barnosky) | Abiotic environmental change (climate, tectonics, sea level) | Extinction and origination clustered around environmental perturbations |
| Stationary/Pulsed (Benton) | Combination; biotic effects at the local scale, abiotic effects at the large scale | Scale-dependent patterns |

**Key Points**

- Evidence suggests both operate, with abiotic factors often correlated with bursts of turnover and biotic interactions shaping long-term dynamics.
- Turnover pulses (Vrba's turnover-pulse hypothesis) link climate change to coordinated extinctions and originations in African mammals, though later analyses questioned the strength of the pattern **[Inference]**.

#### Species Selection and Extinction

Extinction can be a component of **species selection**, when species-level traits (geographic range, dispersal ability, population size) influence differential speciation and extinction.

- **Geographic range** is one of the strongest predictors of extinction risk in the fossil record: taxa with larger ranges persist longer (Jablonski, 1986; Payne & Finnegan, 2007).
- **Ecological specialization** raises extinction risk in many groups.
- **Body size** effects vary: large body size increases risk in many terrestrial vertebrates (low population density, slow reproduction), while smaller organisms may be at risk for other reasons.
- **Dispersal ability** influences geographic range and gene flow.

---

### Extinction Risk: Population-Level Processes

Small populations are vulnerable to stochastic processes that are negligible in large ones. Shaffer (1981) classified four forms of uncertainty:

| Type of stochasticity | Description |
| --- | --- |
| Demographic stochasticity | Random variation in births, deaths, and sex ratio among individuals |
| Environmental stochasticity | Random fluctuations in environmental conditions affecting all individuals (weather, food supply, disease) |
| Genetic stochasticity | Inbreeding, loss of heterozygosity, and drift in small populations |
| Natural catastrophes | Rare, severe events (fires, floods, epidemics, hurricanes) |

#### The Extinction Vortex

Small populations enter feedback loops (Gilpin & Soulé, 1986):

```mermaid
flowchart TD
    A[Habitat loss, overharvest,<br/>or environmental stress] --> B[Population decline<br/>small N]
    B --> C[Increased inbreeding<br/>and genetic drift]
    B --> D[Demographic stochasticity<br/>Allee effects]
    B --> E[Increased sensitivity to<br/>environmental fluctuation]
    C --> F[Inbreeding depression<br/>reduced fitness and fecundity]
    D --> G[Reduced reproduction<br/>and survival]
    E --> G
    F --> H[Further population decline]
    G --> H
    H --> B
    H --> I[Extinction]
```

#### Allee Effects

An **Allee effect** is a positive relationship between population density (or size) and per capita fitness at low density. Sources include difficulty finding mates, loss of cooperative behaviors (e.g., group hunting or antipredator vigilance), and reduced fertilization success in broadcast spawners.

A strong Allee effect can be modeled by the per capita growth rate:

$$\frac{1}{N}\frac{dN}{dt} = r\left(1 - \frac{N}{K}\right)\left(\frac{N}{A} - 1\right)$$

with Allee threshold $A$ ($0 < A < K$). Populations below $A$ have negative growth and are driven to extinction; populations above $A$ grow toward $K$.

#### Genetic Risk Factors

- **Inbreeding depression:** reduction in fitness from mating between relatives, exposing deleterious recessive alleles.
- **Loss of genetic diversity:** reduces adaptive potential.
- **Genetic drift:** loss of alleles by chance in small populations.

Inbreeding coefficient increase per generation in a population of effective size $N_e$:

$$\Delta F = \frac{1}{2N_e}$$

and expected loss of heterozygosity:

$$H_t = H_0\left(1 - \frac{1}{2N_e}\right)^t$$

Worked example: A population with $N_e = 50$ retains after 20 generations

$$\frac{H_{20}}{H_0} = \left(1 - \frac{1}{100}\right)^{20} = 0.99^{20} \approx 0.818$$

so ~18% of the initial heterozygosity is lost. With $N_e = 10$:

$$\left(1 - \frac{1}{20}\right)^{20} = 0.95^{20} \approx 0.358$$

so ~64% is lost, illustrating the strong genetic effects of small population size.

**The 50/500 rule (Franklin, 1980; Soulé, 1980):** $N_e \geq 50$ to limit short-term inbreeding depression and $N_e \geq 500$ to retain evolutionary potential (balance between mutation and drift). Later proposals (Frankham et al., 2014) suggest $N_e \geq 100$ and $N_e \geq 1000$, respectively **[Inference]**, and the appropriate thresholds are debated and vary by species and context.

**Effective population size** differs from census size $N$. For fluctuating population sizes over $t$ generations, $N_e$ is the harmonic mean:

$$N_e = \frac{t}{\sum_{i=1}^{t} 1/N_i}$$

For unequal sex ratios:

$$N_e = \frac{4N_mN_f}{N_m + N_f}$$

Worked example: with 10 breeding males and 90 breeding females,

$$N_e = \frac{4 \times 10 \times 90}{100} = 36$$

far below the census size of 100. Populations typically have $N_e/N$ ratios of ~0.1–0.5 in the wild **[Inference: varies widely among species]** (Frankham, 1995).

#### Minimum Viable Population

An MVP is defined with a persistence probability and time horizon (e.g., 95% for 100 years, or 99% for 1000 years). Traill et al. (2007, 2010), in a meta-analysis of vertebrate PVAs, estimated a median MVP of about 4,169 adult individuals (with wide variation, 3,142–5,816 for 95% CI on the median) for long-term persistence **[Inference: values depend on assumptions and taxa]**, higher than the older 50/500 heuristics.

---

### Extrinsic Drivers of Extinction Risk

```mermaid
flowchart TD
    A[Extinction risk] --> B[Extrinsic drivers]
    A --> C[Intrinsic traits]
    A --> D[Stochastic processes]
    B --> B1[Habitat loss and fragmentation]
    B --> B2[Overexploitation]
    B --> B3[Invasive species and disease]
    B --> B4[Climate change]
    B --> B5[Pollution]
    B --> B6[Coextinction and trophic cascades]
    C --> C1[Small geographic range]
    C --> C2[Low population density and small N]
    C --> C3[Large body size, slow life history]
    C --> C4[Ecological specialization]
    C --> C5[Low dispersal ability]
    C --> C6[Low genetic diversity]
    D --> D1[Demographic]
    D --> D2[Environmental]
    D --> D3[Genetic]
    D --> D4[Catastrophes]
```

#### Major Anthropogenic Drivers

The IPBES (2019) Global Assessment ranks direct drivers of biodiversity loss, in descending relative global impact on land and sea:

1. Changes in land and sea use (habitat loss and degradation)
2. Direct exploitation of organisms (hunting, fishing, logging)
3. Climate change
4. Pollution
5. Invasive alien species

(Acronym often used in the literature: **HIPPO** for Habitat destruction, Invasive species, Pollution, Population growth, Overharvesting.)

**Habitat loss and fragmentation** (see also the species–area relationship): reduces habitat area and connectivity, decreasing population sizes and gene flow.

Species–area relationship:

$$S = cA^{z}$$

where $S$ is species richness, $A$ is area, $c$ is a constant, and $z$ is the scaling exponent (commonly ~0.15–0.35 for many datasets **[Inference: varies among systems]**). Loss of habitat area can then be used to predict species loss:

$$\frac{S_{\text{new}}}{S_{\text{old}}} = \left(\frac{A_{\text{new}}}{A_{\text{old}}}\right)^{z}$$

Worked example: with $z = 0.25$, losing 90% of habitat ($A_{\text{new}}/A_{\text{old}} = 0.1$) gives $0.1^{0.25} \approx 0.562$, so ~44% of species are eventually predicted to be lost (at equilibrium). Losing 50% of habitat gives $0.5^{0.25} \approx 0.841$, or ~16% eventual species loss. **[Inference]** The SAR approach may overestimate extinction when applied via the "backward" method (He & Hubbell, 2011), and the estimates depend on the spatial pattern of habitat loss.

**Extinction debt** arises because species loss lags habitat loss (relaxation time). Estimated committed extinction includes species that are still extant but will decline to extinction as populations dwindle.

**Overexploitation:** e.g., great auk, passenger pigeon, Steller's sea cow, and many fisheries (Atlantic cod collapse).

**Invasive species and disease:** e.g., brown tree snake on Guam (loss of most native forest birds), chytrid fungus (*Batrachochytrium dendrobatidis*) driving amphibian declines, avian malaria in Hawaiian honeycreepers, Nile perch in Lake Victoria.

**Climate change:** range shifts, phenological mismatches, thermal tolerance limits, and sea level rise. Estimated extinction risk from climate change, e.g., Thomas et al. (2004) projected ~15–37% of species "committed to extinction" by 2050 under mid-range scenarios; subsequent syntheses (Urban, 2015) estimated an average ~7.9% of species at risk of extinction globally under climate change with strong scenario-dependence (about 5.2% at 2 °C and 16% under high-emission trajectories) **[Inference: estimates vary widely by method]**.

**Coextinction:** loss of dependent species (parasites, mutualists, specialized herbivores) when host or partner species are lost (Koh et al., 2004).

**Trophic cascades and defaunation:** loss of top predators or large herbivores triggers cascading effects (e.g., sea otter–urchin–kelp systems, wolves in Yellowstone).

---

### Intrinsic Traits Associated with Extinction Risk

#### Correlates from Comparative Studies

| Trait | Effect on risk | Explanation |
| --- | --- | --- |
| Small geographic range | Increases | Vulnerability to localized threats, low total abundance |
| Small population size / low density | Increases | Stochastic processes and Allee effects |
| Large body size (in many vertebrates) | Increases | Low reproductive rates, high hunting pressure, large area requirements |
| Slow life history (late maturity, low fecundity) | Increases | Slow recovery from population reductions |
| Habitat or dietary specialization | Increases | Dependence on a narrow set of resources |
| Low dispersal ability | Increases | Limits to tracking changing conditions |
| High trophic level | Increases | Lower population density, dependence on prey base |
| Island endemism | Increases | Small ranges, naïveté to introduced predators and pathogens |
| Low genetic variation | Increases | Reduced adaptive capacity |
| Wide environmental tolerance | Decreases | Ability to persist across conditions |
| High reproductive rate | Decreases | Rapid recovery after disturbances |

**Key Points**

- Trait effects are often **non-additive** and vary among taxa and threats (e.g., Purvis et al., 2000, found that extinction risk in mammals is influenced by interactions between intrinsic traits and extrinsic factors).
- **Phylogenetic clustering of extinction risk:** threatened species tend to be clustered in certain clades (e.g., parrots, pheasants, primates, cetaceans, sturgeons, cycads), so extinction risk is phylogenetically non-random and loss of whole branches of the tree of life is possible (Purvis et al., 2000; Fritz & Purvis, 2010).
- Extinction-risk patterns can differ between the fossil record and the present (e.g., large body size is a risk factor now but has variable effects in the geological past).

#### Range Size and Abundance

- The relationship between abundance and range size is generally positive across species (abundance–occupancy relationship), so range-restricted species are also often rare.
- **Rabinowitz's seven forms of rarity** classify rare species by combinations of geographic range (large/small), habitat specificity (wide/narrow), and local population size (large/small): only species with a large range, broad habitat tolerance, and large local populations are "common", while the other seven combinations are forms of rarity with differing extinction risks.

```mermaid
flowchart TD
    A[Geographic range] --> A1[Large]
    A[Geographic range] --> A2[Small]
    A1 --> B1[Habitat: broad]
    A1 --> B2[Habitat: narrow]
    A2 --> B3[Habitat: broad]
    A2 --> B4[Habitat: narrow]
    B1 --> C1[Pop: large = COMMON]
    B1 --> C2[Pop: small = rare, sparse]
    B2 --> C3[Pop: large = rare, constant]
    B2 --> C4[Pop: small = rare, sparse specialist]
    B3 --> C5[Pop: large = endemic, locally abundant]
    B3 --> C6[Pop: small = endemic, sparse]
    B4 --> C7[Pop: large = endemic specialist, abundant locally]
    B4 --> C8[Pop: small = most vulnerable form of rarity]
```

---

### Quantifying and Assessing Extinction Risk

#### Population Viability Analysis (PVA)

PVA uses demographic models (often stochastic) to estimate extinction probability, expected time to extinction, and sensitivity to threats and management.

**Common model structures**

| Model | Description |
| --- | --- |
| Count-based PVA | Uses time series of population counts to fit a stochastic growth model (diffusion approximation) |
| Matrix (stage- or age-structured) models | Leslie or Lefkovitch matrices with stochastic vital rates |
| Individual-based models (IBMs) | Track individuals with explicit demography, genetics, behavior, and spatial structure |
| Metapopulation models | Consider colonization–extinction dynamics among habitat patches (Levins) |
| Spatially explicit models | Incorporate habitat maps and dispersal |

Software: VORTEX, RAMAS Metapop, RAMAS GIS, ALEX, Poptools, and R packages such as `popbio` and `popdemo`.

**Count-based PVA (Dennis et al., 1991).** Assuming log-population growth follows a random walk with drift $\mu$ and variance $\sigma^2$:

$$\ln N_{t+1} - \ln N_t \sim \text{Normal}(\mu,\ \sigma^2)$$

The probability of extinction (reaching a quasi-extinction threshold $N_x$) from initial size $N_0$ eventually is, for $\mu < 0$, equal to 1, and for $\mu > 0$ it is

$$P_{\text{ext}} = \exp\!\left(-\frac{2\mu\,\ln(N_0/N_x)}{\sigma^2}\right)$$

Worked example: with $\mu = 0.02$, $\sigma^2 = 0.04$, $N_0 = 500$, and $N_x = 10$:

$$\ln(500/10) = \ln 50 = 3.912$$



$$P_{\text{ext}} = \exp\!\left(-\frac{2 \times 0.02 \times 3.912}{0.04}\right) = \exp(-3.912) \approx 0.020$$

so a ~2% ultimate probability of quasi-extinction. If environmental variance doubles ($\sigma^2 = 0.08$), then $P_{\text{ext}} = \exp(-1.956) \approx 0.141$, showing the strong sensitivity of extinction risk to variability.

**Metapopulation persistence (Levins model).** The fraction of occupied patches $p$ changes according to

$$\frac{dp}{dt} = c\,p\,(1-p) - e\,p$$

with colonization rate $c$ and local extinction rate $e$. The equilibrium fraction occupied is

$$\hat{p} = 1 - \frac{e}{c}$$

and the metapopulation persists only if $c > e$. Habitat destruction with fraction $D$ of patches removed modifies the equilibrium to $\hat{p} = 1 - D - e/c$ (Nee & May, 1992; Tilman et al., 1994), so persistence requires $D < 1 - e/c$. The model also predicts an **extinction debt** for the best competitors (the "extinction debt" of Tilman et al., 1994).

#### Simulating a Stochastic PVA

```python
import numpy as np

def stochastic_pva(N0=200, r=0.02, sigma_env=0.2, K=500,
                   quasi_ext=10, years=100, n_sims=5000,
                   demographic=True, seed=7):
    """
    Density-dependent (Ricker) stochastic PVA with environmental
    and demographic stochasticity.
    r: intrinsic growth rate, sigma_env: SD of environmental noise on log growth,
    K: carrying capacity, quasi_ext: quasi-extinction threshold.
    Returns extinction probability by the end of the simulation and time-to-extinction stats.
    """
    rng = np.random.default_rng(seed)
    extinct = 0
    times = []
    for _ in range(n_sims):
        N = N0
        hit = None
        for t in range(1, years + 1):
            eps = rng.normal(0.0, sigma_env)                # environmental stochasticity
            expected = N * np.exp(r * (1 - N / K) + eps)    # Ricker growth
            if demographic:
                N = rng.poisson(expected)                   # demographic stochasticity
            else:
                N = expected
            if N <= quasi_ext:
                hit = t
                break
        if hit is not None:
            extinct += 1
            times.append(hit)
    p_ext = extinct / n_sims
    mean_time = np.mean(times) if times else np.nan
    return p_ext, mean_time

for label, N0, sigma in [("large N, low var", 400, 0.10),
                         ("large N, high var", 400, 0.35),
                         ("small N, low var", 30, 0.10),
                         ("small N, high var", 30, 0.35)]:
    p, mt = stochastic_pva(N0=N0, sigma_env=sigma)
    print(f"{label:<20} P(quasi-ext in 100y) = {p:.3f}, mean time to ext = {mt:.1f}")
```

**Output** (illustrative; exact values vary with the random seed and parameters)



```
large N, low var     P(quasi-ext in 100y) = ~0.000, mean time to ext = nan
large N, high var    P(quasi-ext in 100y) = ~0.1-0.4, mean time to ext = ~40-70
small N, low var     P(quasi-ext in 100y) = ~0.1-0.3, mean time to ext = ~30-60
small N, high var    P(quasi-ext in 100y) = ~0.7-0.95, mean time to ext = ~10-30
```

**Interpretation:** Extinction risk rises steeply with both smaller initial population size and greater environmental variability. Small populations face both demographic stochasticity (random variation in individual births and deaths) and amplified environmental noise, illustrating why small populations are disproportionately vulnerable.

#### IUCN Red List Categories and Criteria

The IUCN Red List (Version 3.1) classifies species into categories based on quantitative criteria.

| Category | Abbreviation | Meaning |
| --- | --- | --- |
| Extinct | EX | No reasonable doubt that the last individual has died |
| Extinct in the Wild | EW | Survives only in cultivation, captivity, or as naturalized populations outside the historic range |
| Critically Endangered | CR | Extremely high risk of extinction in the wild |
| Endangered | EN | Very high risk of extinction in the wild |
| Vulnerable | VU | High risk of extinction in the wild |
| Near Threatened | NT | Close to qualifying for a threatened category |
| Least Concern | LC | Widespread and abundant, low risk |
| Data Deficient | DD | Inadequate information for assessment |
| Not Evaluated | NE | Not yet assessed |

**Threatened** = CR, EN, and VU.

**Five criteria (A–E)** are used; a species qualifies for a category if it meets any one of the criteria at the corresponding threshold.

| Criterion | Basis | Example thresholds for CR / EN / VU (approximate) |
| --- | --- | --- |
| A | Population size reduction (past, present, or projected) over 10 years or three generations (whichever is longer, up to 100 years) | ≥90% / ≥70% / ≥50% (for reversible, understood causes) |
| B | Geographic range size (extent of occurrence, EOO; area of occupancy, AOO) plus fragmentation, decline, or fluctuation | EOO <100 km² or AOO <10 km² (CR); EOO <5,000 km² or AOO <500 km² (EN); EOO <20,000 km² or AOO <2,000 km² (VU) |
| C | Small population size and decline | <250 mature individuals (CR); <2,500 (EN); <10,000 (VU) with continuing decline |
| D | Very small or restricted population | <50 mature individuals (CR); <250 (EN); <1,000 or AOO <20 km² (VU) |
| E | Quantitative analysis (e.g., PVA) | Probability of extinction in the wild ≥50% within 10 years or three generations (CR); ≥20% within 20 years or five generations (EN); ≥10% within 100 years (VU) |

**[Inference]** Threshold values are quoted from the IUCN guidelines in simplified form; consult the current IUCN Red List Categories and Criteria documentation for exact wording, subcriteria, and updates.

**Key Points**

- The Red List classifies **risk of extinction**, not priority for conservation action; other tools (e.g., the Green Status of Species, the Red List Index, EDGE scores) add complementary information.
- The **Red List Index (RLI)** tracks changes in aggregate extinction risk over time by weighting category changes for a group of species.
- The **EDGE** (Evolutionarily Distinct and Globally Endangered) metric combines phylogenetic distinctiveness (evolutionary distinctiveness, ED) and threat (GE) to prioritize species that represent large amounts of unique evolutionary history.

#### Fossil-Based and Model-Based Risk Estimation

- **Trait-based models** (e.g., random forests, phylogenetic generalized linear models) predict extinction risk from traits to help assess Data Deficient species (e.g., Bland et al., 2015; Jetz & Freckleton, 2015).
- **Machine learning** classifiers using range, body size, life history, and threat data are applied to prioritize assessments.
- **Extinction risk from fossil ranges:** logistic regression of extinction status on traits within stratigraphic stages.
- **Species distribution models (SDMs)** project range change under climate scenarios to estimate climate-induced extinction risk.

---

### Modern Extinction Rates and Comparison with Background

#### Comparing Current Rates to Background

| Metric | Estimate |
| --- | --- |
| Background rate | ~0.1–1 E/MSY (Pimm et al., 1995; De Vos et al., 2015 suggest ~0.1) |
| Recent documented rate | Substantially above background; estimates from ~10 to over 1,000 times background depending on taxon, method, and assumptions |
| Vertebrates since 1900 | Ceballos et al. (2015) estimated about 100 times the background rate (using a conservative background of 2 E/100 years per 10,000 species; about 22–53 additional vertebrate species lost compared with an expectation of ~9 or fewer) |
| Projected rates | Pimm et al. (2014) estimated the current rate at ~1,000 times the background and future rates 10 times higher; other analyses give lower values |

**[Inference]** Estimates of modern extinction rates vary widely because of differences in background rate assumptions, undiscovered and undocumented species, definitions of extinction (documented vs. possibly extinct), and methods (e.g., species–area versus direct counts).

**Rate ratio:**

$$\text{Rate ratio} = \frac{\text{observed extinction rate}}{\text{background rate}}$$

Worked example: If the observed vertebrate extinction rate is 2 per 10,000 species per 100 years... Standard reference: 2 E/10,000 species per 100 years = 2 per 1,000,000 species-years = 2 E/MSY. If a modern estimate is 20 E/MSY against a background of 0.2 E/MSY, the ratio is 100.

#### Documented Recent Extinctions and Threat Status

- Since 1500 CE, the IUCN has documented several hundred extinct vertebrates and many invertebrates and plants **[Inference: precise counts change with each update]**.
- IUCN assessments (updated regularly) find that a large fraction of assessed taxa are threatened, with high proportions in amphibians (~40%), cycads (~60%+), reef-building corals (~33%), conifers (~34%), and sharks and rays (~37%) **[Inference: percentages change with each Red List release]**.
- **Extinction debt** implies that a substantial fraction of current species are committed to extinction without recovery actions.

#### Anthropocene, Holocene, and the Sixth Mass Extinction Debate

- Current losses are far above the background rate, but cumulative losses are still well below the Big Five thresholds (≥75% of species) (Barnosky et al., 2011).
- Whether the present is a "sixth mass extinction" depends on the rate, the projected trajectory, and the time frame considered.
- The extinction rate is influenced by both **known extinctions** (a lower bound) and **projected extinctions** (uncertain).

---

### Conservation Responses to Reduce Extinction Risk

| Strategy | Purpose | Example |
| --- | --- | --- |
| Habitat protection and restoration | Reduce habitat loss, maintain connectivity | Protected areas, wildlife corridors |
| Invasive species control | Reduce predation and competition | Eradication on islands (e.g., rats on South Georgia) |
| Reduction of overexploitation | Regulate harvest | CITES, fisheries quotas |
| Captive breeding and reintroduction | Buffer against extinction and re-establish populations | California condor, black-footed ferret, Arabian oryx |
| Genetic rescue | Introduce individuals to reduce inbreeding | Florida panther (Texas pumas) |
| Assisted colonization / managed relocation | Move species to suitable habitat under climate change | Debated **[Inference]** |
| Ex situ conservation | Seed banks, zoos, cryobanks | Svalbard Global Seed Vault |
| Policy and legal protection | Endangered Species Act (US), EU Habitats Directive, IUCN Red List guidance | Legal listing and recovery plans |
| Ecosystem-level management | Maintain ecosystem function and trophic structure | Trophic rewilding |

**Prioritization frameworks:**

- **Biodiversity hotspots** (Myers et al., 2000): regions with ≥1,500 endemic vascular plant species and ≥70% habitat loss.
- **Key Biodiversity Areas (KBAs)** and **Alliance for Zero Extinction (AZE)** sites: sites holding the last remaining populations of Endangered or Critically Endangered species.
- **Systematic conservation planning:** algorithms such as Marxan and Zonation for cost-effective reserve design.
- **Cost-effectiveness:** e.g., prioritization by threat, cost, and probability of success (Joseph et al., 2009, "Project Prioritization Protocol").

---

### Worked Example: Integrating Fossil and Modern Data

**Scenario:** A mammalian clade has 200 fossil species over a 20 Myr interval, with an average duration of 2.5 Myr per species. Compute the implied per-lineage extinction rate and the number of extinctions expected in a 1-Myr window for a standing diversity of 100 species.

Per-lineage extinction rate:

$$\mu = \frac{1}{2.5} = 0.4\ \text{per lineage per Myr}$$

Expected extinctions per Myr with 100 standing species:

$$100 \times 0.4 = 40\ \text{extinctions per Myr}$$

Convert to E/MSY:

$$\mu = 0.4 \times 10^{-6}\ \text{per year} = 0.4\ \text{E/MSY}$$

A modern assemblage of 100 mammal species losing 2 species in the past 100 years would have

$$\frac{2}{100 \times 100} \times 10^{6} = 200\ \text{E/MSY}$$

so 500 times the fossil-derived rate of 0.4 E/MSY. **[Inference]** This hypothetical shows how modern counts, even for small numbers of losses, exceed fossil background rates when standardized by species-years, though real comparisons need care with sample size and time-scale effects.

**Time-scale dependence:** measured rates depend on the length of the observation interval: short intervals show higher apparent rates (the "Sadler effect" in stratigraphic rates), and per-lineage rates in the fossil record measured over million-year intervals are not directly comparable to rates measured over decades without accounting for this scaling **[Inference]**.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Extinction only occurs during mass extinctions | Most extinctions occur as background events over geological time, though mass extinctions produce sharp spikes |
| Background extinction rate is zero or constant across all times | Rates vary by taxon, interval, and environment; Van Valen's Law is an approximation |
| Species that persist long are "better adapted" and less likely to go extinct | Under Van Valen's Law, extinction probability can be independent of age |
| Population size is the only predictor of risk | Range size, traits, threats, stochasticity, and genetic factors all matter |
| A population of 500 individuals is always safe | Adequate size depends on $N_e$, life history, threats, and time horizon; MVP estimates are often several thousand |
| Census size equals effective population size | $N_e$ is typically much smaller than $N$ |
| Extinction is instantaneous when the last individual dies | Populations can be functionally or ecologically extinct earlier; extinction debt creates delays |
| Fossil and modern extinction rates are directly comparable without adjustment | Differences in time scale, taxonomic resolution, and sampling require careful standardization |
| Large body size always increases extinction risk | This is common in modern terrestrial vertebrates but varies by taxon, time, and threat |
| Conservation status reflects only the number of individuals | IUCN criteria also incorporate range, decline rate, fragmentation, and quantitative analyses |

---

### Study Questions

1. Define background extinction, and explain how it differs from mass extinction, pseudoextinction, and local extinction.
2. State Van Valen's Law of Constant Extinction. What does a linear log-survivorship curve imply, and what does the Red Queen hypothesis add?
3. Use the Weibull hazard function to explain how shape parameter $k$ changes the interpretation of age-dependent extinction risk.
4. A taxon has a per-lineage extinction rate of 0.2 per Myr. Calculate its expected duration and the probability of surviving 10 Myr under a constant hazard.
5. Explain the Signor–Lipps effect and the Pull of the Recent, and describe how each biases extinction rate estimates.
6. Compare demographic, environmental, and genetic stochasticity. Which is most important at small vs. large population sizes?
7. Explain how the extinction vortex works and give a concrete example.
8. Compute $N_e$ for a population with 8 breeding males and 40 breeding females, and calculate the heterozygosity remaining after 15 generations.
9. Using $S = cA^{0.25}$, predict the proportion of species eventually lost when 75% of habitat is destroyed. What caveats apply?
10. Describe the IUCN criteria A–E and explain how a species is assigned to a threatened category.
11. Discuss why phylogenetic clustering of extinction risk matters for conservation and for the shape of the tree of life.
12. How do stochastic PVA and count-based models differ, and what do their outputs (e.g., quasi-extinction probability) tell managers?

---

**Conclusion**

Background extinction is the ever-present, low-level loss of taxa that balances speciation over long timescales and sets the baseline against which mass extinctions and the present biodiversity crisis are measured. Extinction risk arises from the interplay of intrinsic traits (small range, low abundance, slow life history, specialization), extrinsic pressures (habitat loss, overexploitation, invasive species, climate change), and stochastic processes that dominate in small populations and can drive extinction vortices. Quantitative tools, from survival analysis of fossil ranges and Foote's per-capita rates to population viability analysis, effective population size calculations, and the IUCN Red List criteria, allow extinction risk to be estimated, compared across taxa, and translated into conservation priorities. Current extinction rates are far above fossil-derived background rates, and extinction debt implies that many losses are yet to be realized. **[Inference]** The magnitude of modern extinction rates, the precise thresholds for viability, and the strength of trait–risk relationships differ among studies and depend on methods and assumptions, so uncertainty should be reported alongside point estimates.

**Related Topics**

- Mass extinctions and recovery radiations
- Population viability analysis and metapopulation dynamics
- Conservation genetics: inbreeding depression, effective population size, and genetic rescue
- Island biogeography and the species–area relationship
- Phylogenetic comparative methods and phylogenetic conservation prioritization (EDGE)
- Species distribution modeling and climate-change vulnerability assessment
- Diversity-dependent diversification and Red Queen versus Court Jester dynamics
- Fossil sampling bias and paleobiological rate estimation (PyRate, SQS, Foote's rates)
- Extinction debt, coextinction, and trophic cascades
- Macroevolutionary patterns: species selection, clade dynamics, and evolutionary faunas