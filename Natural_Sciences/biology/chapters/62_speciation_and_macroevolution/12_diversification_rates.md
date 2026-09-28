## Diversification Rates


Diversification rate is the net rate at which lineages accumulate over evolutionary time, determined by the balance of **speciation** (lineage origination) and **extinction** (lineage loss). It is the central quantity of macroevolutionary dynamics: it explains why some clades are species-rich and others depauperate, why diversity is unevenly distributed across latitudes, habitats, and regions, and how radiations, slowdowns, and mass extinctions shape the tree of life. Estimating diversification rates requires combining birth–death theory, time-calibrated phylogenies, fossil occurrence data, and increasingly complex statistical models, each with distinct assumptions and known biases. This reference covers definitions and units, birth–death process theory, estimators for clades and trees, detecting rate variation (rate shifts, diversity dependence, time dependence, trait dependence), fossil-based approaches, empirical patterns (latitudinal gradients, island radiations, and rates across the tree of life), identifiability and inference problems, and worked computational examples.

---

### Foundations

#### Definitions and Notation

| Symbol / Term | Definition |
| --- | --- |
| $\lambda$ | Speciation (birth) rate: expected number of speciation events per lineage per unit time |
| $\mu$ | Extinction (death) rate: expected number of extinction events per lineage per unit time |
| $r = \lambda - \mu$ | Net diversification rate |
| $\epsilon = \mu / \lambda$ | Relative extinction rate (extinction fraction) |
| Turnover | $\lambda + \mu$, the rate of lineage replacement |
| $N(t)$ | Number of lineages at time $t$ |
| Crown age | Age of the most recent common ancestor of all extant members of a clade |
| Stem age | Age of the branch leading to the clade, from the divergence with its sister group |
| Extant sampling fraction $\rho$ | Proportion of extant species included in the phylogeny |
| Reconstructed tree | Phylogeny containing only lineages that survive to the present (and are sampled) |
| Complete tree | Phylogeny including extinct lineages (unobservable in practice without fossils) |
| Lineage-through-time (LTT) plot | Plot of the number of reconstructed lineages against time |
| Pull of the recent | Apparent increase in lineage accumulation toward the present in reconstructed trees, arising because recent lineages have not yet had time to go extinct |
| Diversity dependence | Dependence of speciation or extinction rates on the number of coexisting lineages |
| Rate shift | Change in $\lambda$, $\mu$, or both across a clade or time interval |

#### Rates and Units

Rates are typically given **per lineage per million years**. For example, $\lambda = 0.2$ per lineage per Myr means that each lineage is expected to produce 0.2 speciation events per million years, corresponding to a mean waiting time of $1/\lambda = 5$ Myr between speciation events along a lineage.

Time to next event on a lineage in a constant-rate process is exponentially distributed:

$$P(T > t) = e^{-(\lambda + \mu)t}$$

with mean waiting time to any event $1/(\lambda + \mu)$.

**Key Points**

- Net diversification $r$ determines growth, but $\lambda$ and $\mu$ separately matter for tree shape, lineage turnover, and risk of clade extinction.
- The **expected species richness** of a clade increases exponentially when $r > 0$ and decays when $r < 0$.
- Diversification rate is a lineage-level rate and is **not** the same as species richness: a clade may be species-rich because it is old, not because it diversified quickly (**clade-age effect**, McPeek & Brown, 2007).

---

### The Birth–Death Process

#### Model

In the constant-rate birth–death model (Kendall, 1948), each lineage independently speciates at rate $\lambda$ and goes extinct at rate $\mu$. A pure-birth (Yule) process is the special case $\mu = 0$.

```mermaid
flowchart TD
    A[Single lineage at time 0] --> B{Event in dt}
    B -->|Probability lambda dt| C[Speciation: lineage splits into two]
    B -->|Probability mu dt| D[Extinction: lineage lost]
    B -->|Otherwise| E[Lineage continues]
    C --> F[Two independent lineages<br/>each follows same process]
    E --> B
```

#### Expected Number of Lineages

Starting from one lineage at time 0, the expected number of lineages at time $t$ is

$$E[N(t)] = e^{(\lambda - \mu)t} = e^{rt}$$

The probability that a lineage starting at time 0 is extinct by time $t$ (for $\lambda \ne \mu$):

$$P_{\text{ext}}(t) = \frac{\mu\left(e^{(\lambda-\mu)t} - 1\right)}{\lambda e^{(\lambda-\mu)t} - \mu}$$

As $t \to \infty$, ultimate extinction probability is $\mu/\lambda$ if $\lambda > \mu$ (and 1 if $\lambda \le \mu$). Hence even a clade with positive net diversification has a nonzero chance of dying out early: a clade starting from a single lineage with $\epsilon = 0.5$ has a 50% chance of eventual extinction.

**Worked example:** With $\lambda = 0.4$ and $\mu = 0.2$ per Myr (so $r = 0.2$, $\epsilon = 0.5$), the expected number of lineages after 10 Myr from a single ancestor is

$$E[N(10)] = e^{0.2 \times 10} = e^{2} \approx 7.39$$

but the probability that the clade goes extinct by 10 Myr is

$$P_{\text{ext}}(10) = \frac{0.2\,(e^{2} - 1)}{0.4\,e^{2} - 0.2} = \frac{0.2 \times 6.389}{0.4 \times 7.389 - 0.2} = \frac{1.2778}{2.7556} \approx 0.464$$

so the expected value is driven by a minority of surviving clades that become large (clade sizes are highly skewed).

#### The Reconstructed Process

Because only surviving lineages are observed, molecular phylogenies of extant species follow the **reconstructed birth–death process** (Nee et al., 1994), which has a time-varying effective speciation rate. Under this model, the expected number of reconstructed lineages through time is roughly exponential going back in time but with a steeper slope toward the present (pull of the recent), because young lineages have not yet had time to go extinct.

The likelihood of a reconstructed tree with $n$ tips and branching times $t_2, \dots, t_n$ (measured back from the present, with crown age $t_1$) is a function of $\lambda$ and $\mu$ through the probability that a lineage originating at time $t$ leaves at least one sampled descendant:

$$P(t) = \frac{\rho\,(\lambda - \mu)}{\rho\lambda + \left[\lambda(1 - \rho) - \mu\right]e^{-(\lambda - \mu)t}}$$

where $\rho$ is the sampling fraction. The tree likelihood (conditioned on survival of the clade) uses these functions for each branching event (Nee et al., 1994; Stadler, 2009).

**Key Points**

- Under a pure-birth model, the LTT plot on a log scale is a straight line with slope $\lambda$. Under birth–death, the log-LTT curve bends upward toward the present (pull of the recent).
- Estimates of $\lambda$ and $\mu$ separately from extant-only phylogenies can be poorly constrained, and are non-identifiable under some model classes (see below).

---

### Estimating Diversification Rates

#### 1. Clade-Level Estimators from Species Richness and Age

When only the number of extant species $N$ and clade age $t$ are known, net diversification rate can be estimated with the **method-of-moments estimators** (Magallón & Sanderson, 2001), assuming a constant-rate birth–death process and conditioning on the clade having survived.

**Stem-group age** (clade age measured from the split with its sister group):

$$\hat{r} = \frac{1}{t}\left[\ln\left(N(1 - \epsilon) + \epsilon\right)\right]$$

**Crown-group age:**

$$\hat{r} = \frac{1}{t}\left[\ln\left(\frac{N}{2}(1 - \epsilon^2) + 2\epsilon + \frac{1}{2}(1 - \epsilon)\sqrt{N\left[N\epsilon^2 - 8\epsilon + 2N\epsilon + N\right]}\right) - \ln 2\right]$$

**Special case with no extinction ($\epsilon = 0$):**

$$\hat{r} = \frac{\ln N}{t} \quad (\text{stem}), \qquad \hat{r} = \frac{\ln(N/2)}{t} \quad (\text{crown})$$

**Worked example (stem age):** A clade of $N = 500$ species with a stem age of 40 Myr.

- With $\epsilon = 0$: $\hat{r} = \ln(500)/40 = 6.215/40 \approx 0.155$ per Myr.
- With $\epsilon = 0.9$: $\hat{r} = \frac{1}{40}\ln(500 \times 0.1 + 0.9) = \frac{\ln(50.9)}{40} = \frac{3.930}{40} \approx 0.098$ per Myr.

The estimate is sensitive to the assumed $\epsilon$, illustrating the uncertainty introduced by not knowing extinction rates. **[Inference]** The choice of stem versus crown age also matters: crown ages are often younger than stem ages, leading to higher estimates of $r$ for the same clade size.

Under the **Yule model** with $\mu = 0$, the maximum likelihood estimate of $\lambda$ from a phylogeny with $n$ tips and $n-1$ internal nodes given the sum of all branch lengths $L$ is

$$\hat{\lambda} = \frac{n - 1}{L}$$

**Worked example:** A tree with 20 tips and total branch length of 190 Myr gives $\hat{\lambda} = 19/190 = 0.10$ per lineage per Myr.

#### 2. Sister-Clade Comparisons

Because sister clades share the same age, differences in richness reflect differences in net diversification (Slowinski & Guyer, 1993; Barraclough et al., 1998).

Under an equal-rates null, the probability that a pair of sister clades with total $N$ species splits with the larger clade containing at least $n$ species is

$$P = \frac{2(N - n + 1)}{N - 1} \quad \text{for } n > N/2 \text{ (two-tailed)}$$

**[Inference]** Formulations vary depending on how the test is defined; the original Slowinski–Guyer treatment should be consulted for exact conditions.

Worked example: Sister clades with 90 and 10 species ($N = 100$, $n = 90$):

$$P = \frac{2(100 - 90 + 1)}{99} = \frac{22}{99} \approx 0.222$$

which is not significant, showing that a single sister-pair comparison has low power. Multiple independent pairs must be combined (sign test or Fisher's method).

#### 3. Phylogeny-Based Maximum Likelihood and Bayesian Estimation

Software and packages implementing birth–death likelihoods include:

| Tool | Purpose |
| --- | --- |
| `ape`, `geiger` (R) | LTT plots, gamma statistic, basic birth–death fitting |
| `diversitree` (R) | Constant and state-dependent birth–death likelihoods (BiSSE, MuSSE, QuaSSE, GeoSSE) |
| `RPANDA` (R) | Time-dependent and diversity-dependent models, and environment-dependent diversification |
| `TreePar`, `TESS` (R) | Episodic birth–death models and mass extinction detection |
| `BAMM` | Bayesian analysis of rate shifts across a tree (reversible-jump MCMC) |
| `hisse`, `secsse` | Hidden-state SSE models |
| `RevBayes`, `BEAST2` | Bayesian framework with birth–death tree priors, including fossilized birth–death |
| `PyRate` | Bayesian estimation of speciation and extinction from fossil occurrences |

---

### Detecting Variation in Diversification Rates

```mermaid
flowchart TD
    A[Rate variation hypotheses] --> B[Clade-specific rate shifts]
    A --> C[Time-dependent rates<br/>early burst, slowdown, acceleration]
    A --> D[Diversity-dependent rates<br/>niche filling]
    A --> E[Trait-dependent rates<br/>key innovations]
    A --> F[Environment-dependent rates<br/>temperature, CO2, sea level]
    A --> G[Geography-dependent rates<br/>region, latitude, area]
    A --> H[Episodic events<br/>mass extinctions and radiations]
    B --> B1[MEDUSA, BAMM, LASER]
    C --> C1[Gamma statistic, LTT, RPANDA]
    D --> D1[Diversity-dependent models]
    E --> E1[BiSSE, HiSSE, QuaSSE]
    F --> F1[Environment-dependent birth-death]
    G --> G1[GeoSSE, latitudinal analyses]
    H --> H1[TreePar, CoMET]
```

#### The Gamma Statistic and Lineage-Through-Time Plots

The **gamma statistic** ($\gamma$; Pybus & Harvey, 2000) tests whether internal nodes are closer to the root or to the tips than expected under a constant-rate pure-birth model.

For a tree with $n$ tips, internode intervals $g_2, \dots, g_n$ (where $g_k$ is the time during which the tree has $k$ lineages), and $T = \sum_{j=2}^{n} j\,g_j$:

$$\gamma = \frac{\dfrac{1}{n-2}\displaystyle\sum_{i=2}^{n-1}\left(\sum_{k=2}^{i} k\,g_k\right) - \dfrac{T}{2}}{T\sqrt{\dfrac{1}{12(n-2)}}}$$

- $\gamma \approx 0$: constant rate
- $\gamma < 0$: nodes closer to the root than expected (diversification slowdown; early burst, niche filling, or extinction, or incomplete sampling)
- $\gamma > 0$: nodes closer to the tips (acceleration, or the pull of the recent)

Under the null, $\gamma$ follows a standard normal distribution; $\gamma < -1.645$ indicates a significant slowdown at 5% (one-tailed).

**Caveats:**

- **Incomplete taxon sampling** biases $\gamma$ downward (artificial slowdowns). The **MCCR test** (Monte Carlo constant rates; Pybus & Harvey, 2000) accounts for sampling fraction by simulating incomplete sampling.
- **Extinction** produces positive $\gamma$ because of the pull of the recent, so negative $\gamma$ is conservative evidence for slowdown when extinction is present.
- Slowdowns also arise from **protracted speciation** (Etienne & Rosindell, 2012), where recently split populations have not yet become distinct species, and from **species-level taxonomic artifacts**.

#### Rate Shifts Across a Tree

**MEDUSA** (Alfaro et al., 2009): stepwise AIC-based procedure that adds rate shifts to a tree, using both phylogeny and species richness of unsampled clades. It fits shifts in $r$ and $\epsilon$ across a set of clades.

**BAMM** (Rabosky, 2014): Bayesian reversible-jump MCMC that estimates a posterior distribution of the number and locations of diversification rate shifts, and allows within-regime time-varying rates.

- **Criticisms** (Moore et al., 2016): the model's likelihood may not be correct for extinct lineage accounting, and posterior inferences are sensitive to the prior on the number of shifts.
- **Response** (Rabosky et al., 2017): argued that criticisms are overstated, but the debate led to alternative implementations and awareness of prior sensitivity.

Alternative approaches include **LASER** (Rabosky, 2006), **CoMET** and **TESS** (episodic birth–death, with mass extinction and rate shifts through time; May et al., 2016), and **CLaDS** (Cladogenetic Diversification rate Shift; Maliet et al., 2019), which models rates as changing at every speciation event.

#### Time-Dependent and Diversity-Dependent Models

**Time-dependent rates** are modeled as functions of time:

$$\lambda(t) = \lambda_0 e^{\alpha t}, \qquad \mu(t) = \mu_0 e^{\beta t}$$

with $\alpha < 0$ indicating a declining speciation rate through time.

**Diversity-dependent (density-dependent) models** relate rates to the number of lineages $N$, with carrying capacity $K$:

$$\lambda(N) = \lambda_0\left(1 - \frac{N}{K}\right), \qquad \mu(N) = \mu_0 + \mu_1\frac{N}{K}$$

The **DDL (linear diversity-dependent speciation)** and **DDX (exponential)** models (Etienne et al., 2012; `DDD` R package) can be compared to constant-rate models via likelihood or AIC.

At equilibrium, $\lambda(N^*) = \mu(N^*)$ and diversity fluctuates around $N^*$. **Interpretation:** an inferred slowdown is often taken as evidence for ecological limits, but see Rabosky (2013) for alternatives (e.g., time-dependent rates, taxonomic effects) and evidence that many clades show no evidence of diversity-bounded dynamics **[Inference: whether ecological limits generally bound clade diversity is debated]**.

#### Trait-Dependent Diversification: SSE Models

State-dependent speciation and extinction models jointly estimate trait evolution and diversification rates (Maddison et al., 2007).

| Model | Trait type | Notes |
| --- | --- | --- |
| BiSSE | Binary | Six main parameters: $\lambda_0, \lambda_1, \mu_0, \mu_1, q_{01}, q_{10}$ |
| MuSSE | Multistate | Generalization to multiple discrete states |
| QuaSSE | Continuous | Speciation and extinction as functions of a quantitative trait |
| GeoSSE | Geographic range | Speciation, extinction, and dispersal among regions |
| ClaSSE | Cladogenetic state change | Trait shifts at speciation |
| HiSSE | Binary + hidden states | Reduces false positives by allowing unmeasured traits to influence rates (Beaulieu & O'Meara, 2016) |
| FiSSE | Nonparametric test | Fast, robust to certain misspecifications (Rabosky & Goldberg, 2017) |

**False-positive problem:** SSE models show inflated Type I error when rate heterogeneity exists that is unrelated to the focal trait (Rabosky & Goldberg, 2015; Maddison & FitzJohn, 2015). Remedies include hidden-state null models (character-independent diversification, CID), replicate origins of the trait, and simulation-based tests.

#### Environment-Dependent Diversification

Rates modeled as functions of an external time series $E(t)$ such as temperature, atmospheric CO₂, or sea level (Condamine et al., 2013):

$$\lambda(t) = \lambda_0\,e^{\alpha E(t)}$$

with $\alpha$ estimated by likelihood. Positive $\alpha$ for temperature indicates faster speciation in warmer periods, as found in some clades (e.g., cetaceans, Cenozoic mammals **[Inference: effects are clade-dependent]**).

#### Detecting Mass Extinctions and Episodic Change

**TreePar** and **CoMET** fit episodic birth–death models allowing rate shifts and instantaneous mass extinction events at fixed or estimated times, testing whether reconstructed phylogenies carry signals of past mass extinctions.

**Limitations:** Detecting mass extinctions from phylogenies of extant species is difficult, as survivors' phylogenies may retain a weak signal (though mass extinctions leave signatures such as a sudden drop in the LTT slope followed by rapid accumulation of lineages).

---

### Identifiability and Statistical Issues

#### The Congruence Problem

Louca and Pennell (2020) showed that for phylogenies of extant taxa, an infinite set of birth–death models with time-varying $\lambda(t)$ and $\mu(t)$ produce exactly the same likelihood (**congruent models**). Consequences:

- Speciation and extinction histories **cannot be uniquely determined** from reconstructed phylogenies alone.
- Only certain composite quantities (e.g., the **pulled diversification rate**, $r_p$, and the **pulled speciation rate**) are identifiable.

The **pulled diversification rate** (Louca & Pennell, 2020) is

$$r_p(t) = \lambda(t) - \mu(t) + \frac{1}{\lambda(t)}\frac{d\lambda(t)}{dt}$$

which combines the net diversification rate with the relative rate of change of speciation.

**Key Points**

- The congruence problem applies to time-varying rates in a birth–death model with only extant data; it does not imply that all inferences are impossible, but that conclusions about the separate roles of speciation and extinction require additional data (e.g., fossils) or additional assumptions (parametric forms, priors).
- This finding sparked debate: Morlon et al. (2022) and others argued that biologically motivated constraints (e.g., smoothness, parametric families, the use of fossil data, and environmental dependence) can restore identifiability in practice, while acknowledging the fundamental limits **[Inference: consensus is that unconstrained time-varying rate estimates from extant-only trees should be interpreted with caution]**.

#### Extinction Rates from Molecular Phylogenies

Rabosky (2010) showed that estimates of $\mu$ from molecular phylogenies of extant taxa are often imprecise and can be biased, and that the estimates of $\lambda$ and $\mu$ are strongly correlated (their difference $r$ is better estimated than either alone). Fossil data are more informative about extinction.

#### Sampling and Taxonomy Effects

| Issue | Effect |
| --- | --- |
| Incomplete taxon sampling | Biases gamma and inferred slowdowns; requires modeling $\rho$ |
| Non-random sampling | Sampling one species per genus produces a bias toward older splits |
| Species delimitation | Over-splitting or lumping influences the number of tips, especially recent splits |
| Protracted speciation | Population-level processes cause an apparent slowdown near the present |
| Age uncertainty | Errors in divergence dates propagate to rates; fossil calibrations and clock model choice matter |
| Unmodeled rate variation | Shifts across the tree give spurious support for trait dependence or time dependence |

#### Model Comparison

Standard tools: likelihood ratio tests for nested models, and information criteria:

$$\text{AIC} = -2\ln L + 2k, \qquad \text{AICc} = \text{AIC} + \frac{2k(k+1)}{n - k - 1}$$

Models with more parameters (e.g., rate-shift or time-dependent models) can overfit, so parsimony and out-of-sample validation (simulation, cross-validation) are important. **Bayes factors** compare marginal likelihoods in Bayesian frameworks.

---

### Fossil-Based Approaches

#### Rates from Stratigraphic Ranges

Fossil data provide direct observations of origination (first appearance) and extinction (last appearance) events but suffer from incomplete preservation.

**Foote's per-capita rates** (see the mass extinction reference): for time interval $i$ with duration $\Delta t$, $N_{bt}$ = number of taxa crossing both boundaries, $N_{Ft}$ = number crossing the top boundary only (originating in the interval), and $N_{bL}$ = number crossing the bottom boundary only (going extinct in the interval):

$$\hat{q} = -\frac{1}{\Delta t}\ln\left(\frac{N_{bt}}{N_{bt} + N_{bL}}\right), \qquad \hat{p} = -\frac{1}{\Delta t}\ln\left(\frac{N_{bt}}{N_{bt} + N_{Ft}}\right)$$

with $\hat{q}$ the per-capita extinction rate and $\hat{p}$ the per-capita origination rate.

**Worked example:** In a 5 Myr interval, 120 taxa cross both boundaries, 40 cross only the top (originations), and 30 cross only the bottom (extinctions).

$$\hat{q} = -\frac{1}{5}\ln\left(\frac{120}{150}\right) = -\frac{1}{5}(-0.2231) = 0.0446\ \text{per lineage per Myr}$$



$$\hat{p} = -\frac{1}{5}\ln\left(\frac{120}{160}\right) = -\frac{1}{5}(-0.2877) = 0.0575\ \text{per lineage per Myr}$$

The net diversification rate is $\hat{p} - \hat{q} \approx 0.0129$ per lineage per Myr, and turnover is $\hat{p} + \hat{q} \approx 0.102$.

#### Bayesian Fossil-Based Methods and Fossilized Birth–Death

- **PyRate** (Silvestro et al., 2014): jointly estimates preservation rates, origination and extinction times, and time-varying speciation and extinction rates using fossil occurrence data (reversible-jump MCMC), correcting for incomplete sampling.
- **Fossilized birth–death (FBD) process** (Stadler, 2010; Heath et al., 2014): tree prior that incorporates fossil sampling as a Poisson process along lineages with rate $\psi$; enables joint estimation of $\lambda$, $\mu$, $\psi$, and divergence times using extant and fossil taxa. Implemented in BEAST2 and RevBayes.
- **Capture–mark–recapture (CMR)** frameworks (Liow, Nichols) estimate preservation probability and survival.

Advantages: fossils directly inform extinction and can break the congruence problem. Limitations: preservation bias, taxonomic uncertainty, geographic and temporal sampling heterogeneity.

#### Sampling Standardization

**Rarefaction** and **shareholder quorum subsampling (SQS)** standardize sampling coverage before computing diversity and turnover (Alroy, 2010).

#### Combining Fossil and Molecular Data

Total-evidence and FBD approaches integrate fossils and molecular data, permitting inference of rates through time that account for extinct lineages.

---

### Empirical Patterns of Diversification

#### Diversification Rates Across the Tree of Life

Rates vary by orders of magnitude among clades.

| Group | Approx. net diversification rate (per lineage per Myr) | Notes |
| --- | --- | --- |
| Angiosperms (overall) | ~0.05–0.1 | Rapid Cretaceous radiation; high variation among clades **[Inference]** |
| Andean *Lupinus* | ~2.5–3.7 (among the fastest documented in plants; Hughes & Eastwood, 2006) | Rapid Andean radiation in the last ~1.2–3.5 Myr |
| Cichlid fishes, Lake Victoria region | Extremely high (>1–5 per Myr for recent flocks, depending on age assumptions) **[Inference]** | Recent (<0.15 Myr) radiation |
| Birds | ~0.1–0.3 (varies by clade) | Jetz et al. (2012): rates vary strongly, with highest rates in some passerine and tropical lineages |
| Mammals | ~0.1–0.2 | Rate variation; Cenozoic radiations |
| Ray-finned fishes | Variable; some marine lineages show rate increases post K–Pg | Rabosky et al. (2018) analyzed rates across ray-finned fishes |
| Horseshoe crabs, coelacanths, *Ginkgo* | Very low | "Living fossils" with low species richness and slow apparent evolutionary rates |
| Ferns and lycophytes | Low to moderate (except some derived groups) | Polyploidy and epiphytism may increase in some |

**[Inference]** Values shown are approximate and depend on the extinction assumption, age estimates, and method; numbers should be treated as order-of-magnitude illustrations.

Rabosky and colleagues (Rabosky et al., 2018) found in ray-finned fishes that speciation rate is strongly heterogeneous across lineages, and **marine fishes have had recent bursts** in some clades, while diversification rates in other lineages have declined.

#### Latitudinal Diversity Gradient

Species richness increases toward the tropics in most groups. Hypotheses for the underlying diversification patterns:

| Hypothesis | Prediction |
| --- | --- |
| "Out of the tropics" (OTT) | Tropics are a cradle and museum: high speciation and low extinction rates; lineages originate in the tropics and disperse poleward (Jablonski et al., 2006) |
| Tropical conservatism | Most clades originated in tropical (warm) climates; niche conservatism limits dispersal to cold regions (Wiens & Donoghue, 2004) |
| Cradle vs. museum | Higher speciation (cradle) vs. lower extinction (museum) in the tropics |
| Time and area | Tropical biomes were older and larger through geological time, permitting greater accumulation |
| Metabolic theory | Higher temperatures accelerate metabolic rates, mutation, and speciation (Allen et al., 2006) **[Inference: contested]** |
| Diversity dependence | Tropical regions have more niches, permitting higher carrying capacity |

**Empirical findings:** Analyses across taxa show mixed results: some clades exhibit higher speciation rates in the tropics (e.g., some marine bivalves, plants), while others show similar or even lower rates with higher richness maintained by lower extinction or longer time (Rolland et al., 2014; Jetz et al., 2012 found that bird speciation rates are not consistently higher in the tropics and that rates are often higher at high latitudes, suggesting that the gradient arises from other processes such as time and dispersal **[Inference]**).

#### Island and Lake Radiations

- Very high speciation rates in **young, isolated systems** with ecological opportunity (Hawaii, Galápagos, crater lakes, Rift Valley lakes), with **rate slowdowns** as niches fill (Phillimore & Price, 2008).
- The relationship between area and speciation (the **species–area** effect on speciation): larger islands support higher in situ speciation (Losos & Schluter, 2000; Kisel & Barraclough, 2010).

#### Mass Extinction and Recovery Signatures

- Rates show sharp increases in extinction and subsequent bursts of origination after mass extinctions.
- Molecular phylogenies of extant lineages show speciation-rate increases in some clades following the K–Pg boundary (e.g., mammals and birds), though the magnitude and timing remain debated **[Inference]**.

#### Diversity-Dependent Slowdowns

Many clades show a negative $\gamma$ and a decline in apparent speciation rate through time, interpreted as niche filling (Rabosky & Lovette, 2008; Phillimore & Price, 2008; Morlon et al., 2010). Alternatives include incomplete sampling artifacts and protracted speciation.

#### Environment and Climate Links

- Temperature-dependent diversification in Cenozoic marine plankton and mammals (Condamine et al., 2013).
- Aridification and C4 grasslands linked to diversification in grasses and some mammal lineages.
- Andean uplift and the *Lupinus* radiation.

---

### Quantitative Worked Examples

#### Example 1: Comparing Two Clades

Clade X: 250 species, stem age 30 Myr. Clade Y: 40 species, stem age 30 Myr. Assume $\epsilon = 0.5$.

$$\hat{r}_X = \frac{1}{30}\ln(250 \times 0.5 + 0.5) = \frac{\ln(125.5)}{30} = \frac{4.832}{30} \approx 0.161$$



$$\hat{r}_Y = \frac{1}{30}\ln(40 \times 0.5 + 0.5) = \frac{\ln(20.5)}{30} = \frac{3.020}{30} \approx 0.101$$

Clade X diversifies about 1.6 times faster than Clade Y (0.161 vs. 0.101 per Myr). Even so, richness differs by a factor of ~6, showing that modest differences in rate lead to large differences in size over long times because growth is exponential.

Expected richness ratio for the same age:

$$\frac{N_X}{N_Y} \approx e^{(r_X - r_Y)t} = e^{(0.161 - 0.101) \times 30} = e^{1.8} \approx 6.05$$

#### Example 2: Impact of Extinction Assumption

For a clade of $N = 1000$ species and stem age $t = 50$ Myr:

| $\epsilon$ | $\hat{r}$ (per Myr) |
| --- | --- |
| 0.0 | $\ln(1000)/50 = 0.138$ |
| 0.5 | $\ln(500.5)/50 = 0.125$ |
| 0.9 | $\ln(100.9)/50 = 0.092$ |

The range across plausible $\epsilon$ (0–0.9) is roughly 0.09–0.14, a 1.5-fold spread, illustrating how the unknown extinction fraction limits precision.

#### Example 3: Gamma Statistic Interpretation

Suppose an analysis of a 60-tip phylogeny gives $\gamma = -3.1$ with a complete taxon sampling. Because $-3.1 < -1.645$, the constant-rate pure-birth null is rejected in favor of a slowdown. If only 60% of species are sampled, the MCCR test simulates incomplete sampling and might yield a critical value near $-2.4$ (instead of $-1.645$), so $\gamma = -3.1$ would remain significant, but a value of $-2.0$ would no longer be significant **[Inference: illustrative critical values]**.

#### Example 4: Simulating Birth–Death Trees, Estimating Rates, and Detecting Bias

```python
import numpy as np

def simulate_birth_death(lam=0.4, mu=0.1, t_max=20.0, n_max=5000, seed=0):
    """
    Gillespie simulation of a constant-rate birth-death process.
    Returns (times, counts) of the complete lineage-through-time record,
    the final number of lineages, and whether the clade survived.
    """
    rng = np.random.default_rng(seed)
    t, n = 0.0, 1
    times, counts = [0.0], [1]
    while t < t_max and 0 < n < n_max:
        total_rate = n * (lam + mu)
        t += rng.exponential(1.0 / total_rate)
        if t > t_max:
            break
        if rng.random() < lam / (lam + mu):
            n += 1
        else:
            n -= 1
        times.append(t)
        counts.append(n)
    return np.array(times), np.array(counts), n

def estimate_r_from_clades(lam, mu, t_max, n_sims=2000, seed=1):
    """
    Simulate many clades from single-lineage starts, keep those that survive,
    and estimate r under the (biased) assumption mu = 0 (Yule),
    and under the correct epsilon via the stem-age moment estimator.
    """
    rng_seeds = np.random.default_rng(seed).integers(0, 10**9, n_sims)
    r_true = lam - mu
    eps = mu / lam
    r_yule, r_corr = [], []
    survived = 0
    for s in rng_seeds:
        _, _, n_final = simulate_birth_death(lam, mu, t_max, seed=int(s))
        if n_final > 0:
            survived += 1
            r_yule.append(np.log(n_final) / t_max)
            r_corr.append(np.log(n_final * (1 - eps) + eps) / t_max)
    return survived / n_sims, r_true, np.mean(r_yule), np.mean(r_corr)

p_surv, r_true, r_y, r_c = estimate_r_from_clades(lam=0.4, mu=0.2, t_max=20.0)
print(f"True r = {r_true:.3f}")
print(f"Survival probability (t=20) = {p_surv:.2f}")
print(f"Mean r estimate ignoring extinction (Yule): {r_y:.3f}")
print(f"Mean r estimate with correct epsilon (stem):   {r_c:.3f}")
```

**Output** (illustrative; values vary with random seed and parameters)



```
True r = 0.200
Survival probability (t=20) = ~0.50
Mean r estimate ignoring extinction (Yule): ~0.21-0.25
Mean r estimate with correct epsilon (stem):   ~0.18-0.21
```

**Interpretation:** Only about half the clades survive (theoretical survival probability $1 - \epsilon = 0.5$ for large $t$). Conditioning on survival leaves clades that have on average grown faster than the expectation, so a Yule estimate ($\ln N / t$) overestimates the true net diversification rate $r$, while the moment estimator that accounts for extinction removes most of this bias. This illustrates the **survivorship bias** inherent in studying extant clades. **[Inference: numerical values are illustrative and depend on random draws.]**

---

### Diversification, Disparity, and Ecology

- **Diversity vs. disparity:** high diversification does not necessarily imply high morphological or ecological disparity. **Adaptive radiations** couple high speciation to ecological divergence, whereas **non-adaptive radiations** may show species richness with limited ecological differentiation.
- **Ecological limits:** carrying capacities and niche packing produce diversity dependence, although the strength and generality of ecological limits are debated.
- **Traits affecting diversification:** dispersal ability, geographic range, body size, mating system, life history, and genome duplication (polyploidy) have been proposed as correlates of diversification rate (see the key innovations reference).
- **Species selection:** differential diversification among clades due to clade-level traits can produce macroevolutionary trends.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Species-rich clades have high diversification rates | Richness depends on both rate and age; old clades can be rich with modest rates (clade-age effect) |
| Net diversification rate can be reliably decomposed into speciation and extinction from any tree | Separate estimates are uncertain and can be non-identifiable for time-varying models on extant-only trees |
| A negative gamma proves ecological limits | Slowdowns also arise from incomplete sampling, protracted speciation, taxonomic artifacts, and other processes |
| Extinction cannot be estimated from molecular phylogenies | It can, under model assumptions, but estimates are imprecise; fossils provide better information |
| A positive $r$ guarantees clade survival | Even with $r > 0$, a new clade has probability $\mu/\lambda$ of eventual extinction |
| A rate shift coinciding with a trait origin proves a key innovation | Correlation may arise by chance or through hidden factors; replication and mechanism are needed |
| Higher tropical richness means higher tropical speciation rates | Richness can arise from longer time, larger area, lower extinction, or immigration; empirical rate patterns are mixed |
| Rate estimates from different methods are directly comparable | Estimates depend on model, sampling, calibration, and species concepts |
| The pull of the recent is a real acceleration | It is a statistical artifact of survivors' phylogenies under extinction |
| Diversification rate equals evolutionary rate | Diversification rate refers to lineage accumulation, not the rate of trait or molecular evolution |

---

### Study Questions

1. Define speciation rate, extinction rate, net diversification rate, and relative extinction. Explain why a clade with $r > 0$ can still go extinct.
2. Derive the expected number of lineages at time $t$ under a constant-rate birth–death process. What is the ultimate extinction probability of a single lineage with $\lambda = 0.3$ and $\mu = 0.2$?
3. A clade of 400 species has a stem age of 25 Myr. Estimate net diversification rate using the Magallón–Sanderson method for $\epsilon = 0$ and $\epsilon = 0.8$. Discuss the sensitivity.
4. Explain the pull of the recent and describe how it affects LTT plots and the gamma statistic.
5. Discuss three alternative explanations for a negative gamma statistic other than ecological limits.
6. Describe the congruence problem of Louca and Pennell (2020) and its implications for inferring past speciation and extinction from extant-only phylogenies.
7. Compare BAMM, MEDUSA, and CLaDS in terms of their assumptions and outputs.
8. Why are SSE models prone to false positives, and how do HiSSE and FiSSE address the problem?
9. How do fossil data improve estimates of extinction rates? Outline the advantages of the fossilized birth–death process and PyRate.
10. Evaluate the evidence for and against higher speciation rates in the tropics as an explanation for the latitudinal diversity gradient.
11. Using the Foote estimators, compute $\hat{p}$ and $\hat{q}$ for an interval of 2 Myr with $N_{bt} = 90$, $N_{Ft} = 30$, and $N_{bL} = 20$.
12. Explain the relationship between diversification rate and clade age, and describe how ignoring clade age can mislead comparisons of richness.

---

**Conclusion**

Diversification rates quantify the balance between speciation and extinction and are the fundamental parameters linking microevolutionary processes to the macroevolutionary distribution of biodiversity. Birth–death theory provides estimators for clade-level and tree-based rates, while modern methods detect rate shifts, time and diversity dependence, trait and environment dependence, and episodic events. The statistical challenges are substantial: extinction is poorly identified from extant-only phylogenies, time-varying models have congruent alternatives, sampling and taxonomic artifacts mimic slowdowns, and trait-dependent models suffer from false positives when unmodeled heterogeneity is present. Fossil data, fossilized birth–death models, and replicate comparative designs offer the most direct route to reliable inference. Empirically, diversification rates vary by orders of magnitude across the tree of life, are elevated in young radiations with ecological opportunity, often slow as diversity accumulates, and show complex relationships with latitude, area, environment, and traits. **[Inference]** The relative roles of ecological limits, environmental change, geography, and key traits in shaping diversification remain active research areas, and quantitative conclusions should be presented with explicit uncertainty regarding model assumptions and data quality.

**Related Topics**

- Adaptive radiation and diversity-dependent diversification
- Key innovations and state-dependent speciation and extinction models
- Mass extinctions, background extinction, and recovery dynamics
- Fossil sampling, preservation, and paleobiological rate estimation
- Phylogenetic comparative methods and tree priors (birth–death, coalescent, fossilized birth–death)
- Latitudinal diversity gradients and biogeography
- Punctuated equilibrium and gradualism
- Species concepts, protracted speciation, and species delimitation
- Molecular clocks and divergence-time estimation
- Macroevolutionary patterns: disparity, evolutionary faunas, and clade dynamics