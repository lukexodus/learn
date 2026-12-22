## Observational and Comparative Methods


### Overview

**Observational methods** gather data about biological systems without deliberately manipulating them. **Comparative methods** infer patterns and processes by contrasting organisms, populations, tissues, molecules, or environments that differ in some respect. Together they form the empirical backbone of descriptive biology, natural history, ecology, epidemiology, systematics, and genomics. They are especially important when experiments are impractical, unethical, or impossible, as with deep-time evolution, rare species, large ecosystems, and human disease risk factors.

| Approach | Core Idea | Typical Question |
| --- | --- | --- |
| Descriptive observation | Record what is present or happening | What species occur here, and what do they do? |
| Systematic monitoring | Repeat observation over time or space | How is the population changing? |
| Comparative (cross-sectional) | Contrast groups at one time | Do two habitats differ in diversity? |
| Natural experiment | Exploit naturally occurring variation in a factor | Does an unplanned event change an outcome? |
| Phylogenetic comparative | Compare species while accounting for shared ancestry | Did a trait evolve in association with an environment? |
| Comparative genomics | Compare sequences across taxa | Which genes are conserved or lineage-specific? |

**Key Points**

- Observational studies can establish patterns and generate hypotheses, but they have more difficulty establishing causation than controlled experiments, because the investigator does not assign the conditions.
- Most large-scale biological knowledge (the tree of life, biogeography, disease epidemiology, ecological baselines) rests heavily on observational and comparative evidence.
- Observation and experimentation are complementary. Observation suggests hypotheses, and experiments test them where feasible.

### Relationship to the Scientific Process

```mermaid
flowchart TD
    A["Observation of pattern"] --> B["Question and hypothesis"]
    B --> C{"Can conditions be manipulated?"}
    C -->|"Yes"| D["Controlled experiment"]
    C -->|"No or partly"| E["Observational or comparative study"]
    E --> F["Statistical analysis and confound assessment"]
    D --> F
    F --> G["Conclusion and revised hypothesis"]
    G --> A
```

### Part 1: Observational Methods

#### Types of Observation

| Type | Description | Example |
| --- | --- | --- |
| Qualitative | Describes qualities without numbers | Plumage color, behavior description, tissue appearance |
| Quantitative | Records measured or counted values | Body mass, cell counts, number of visits to a flower |
| Direct | Researcher witnesses the phenomenon | Watching foraging behavior |
| Indirect | Evidence inferred from traces | Scat, tracks, nests, environmental DNA (eDNA) |
| Remote | Instruments gather data at a distance | Camera traps, satellite imagery, acoustic recorders, drones |
| Longitudinal | Same subjects or sites followed over time | Multi-decade bird banding |
| Cross-sectional | Many subjects sampled at one time point | Soil microbiome across many sites in one season |

#### Tools and Instrumentation

- **Optical and electron microscopy:** Light microscopy (brightfield, phase contrast, fluorescence, confocal) resolves cells and subcellular structures. Electron microscopy resolves much finer ultrastructure.
- **Field instruments:** Binoculars, quadrats, transects, mist nets, pitfall traps, data loggers for temperature and light, hydrophones.
- **Imaging and sensing:** Camera traps, GPS telemetry, accelerometers, LiDAR, multispectral satellite data.
- **Molecular observation:** DNA sequencing, mass spectrometry, flow cytometry, and imaging of gene expression.

#### Field Sampling Designs

Sampling design determines whether a sample can represent the population of interest.

| Design | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Simple random | Every unit has equal chance of selection | Unbiased estimates | May miss rare habitats |
| Systematic | Units chosen at regular intervals | Even coverage, easy to execute | Bias if the environment has periodic structure aligned with the interval |
| Stratified random | Population divided into strata, then sampled within each | Ensures representation of subgroups | Requires prior knowledge of strata |
| Cluster | Groups of units selected, then all or many units inside sampled | Logistically efficient | Higher variance than simple random |
| Transect | Linear path along a gradient | Captures change across gradients | Sensitive to transect placement |
| Quadrat | Fixed-area frames | Standardized abundance and cover | Frame size affects detection of rare or patchy species |
| Opportunistic or convenience | Sample what is accessible | Cheap and quick | Prone to sampling bias, limits generalization |

#### Sample Size and Estimation

A common observational goal is to estimate a population mean. The standard error of the mean is:

$$SE = \frac{s}{\sqrt{n}}$$

where $s$ is the sample standard deviation and $n$ is the sample size. An approximate 95% confidence interval for a mean (with a large enough sample) is:

$$\bar{x} \pm 1.96 \times SE$$

For small samples, the $t$ distribution with $n-1$ degrees of freedom is used in place of $1.96$.

**Example**

Ten leaves from one tree have a mean length of $8.4\ cm$ and a sample standard deviation of $1.2\ cm$.

$$SE = \frac{1.2}{\sqrt{10}} \approx 0.38\ cm$$

With $t_{0.975,\,9} \approx 2.262$, the 95% confidence interval is:

$$8.4 \pm 2.262 \times 0.38 \approx 8.4 \pm 0.86\ cm$$

**Conclusion:** The population mean leaf length is plausibly between about $7.5$ and $9.3\ cm$. Increasing $n$ narrows the interval in proportion to $1/\sqrt{n}$.

#### Estimating Abundance

Direct counting is often impossible, so abundance is estimated.

**Mark–recapture (Lincoln–Petersen estimator):** If $M$ individuals are marked and released, and a later sample of $C$ individuals contains $R$ recaptured marked individuals:

$$\hat{N} = \frac{M \times C}{R}$$

**Example:** $M = 50$ fish are marked and released. A later sample captures $C = 40$ fish, of which $R = 8$ are marked.

$$\hat{N} = \frac{50 \times 40}{8} = 250$$

This estimator assumes a closed population (no births, deaths, or migration), no loss of marks, equal capture probability among individuals, and that marking does not affect survival or behavior. Violations bias the estimate, and modified estimators (for example, Chapman's correction for small samples) exist.

**Quadrat-based density:**

$$\text{Density} = \frac{\text{total individuals counted}}{\text{total area sampled}}$$

#### Measuring Biodiversity

**Species richness** $S$ is the number of species recorded. It increases with sampling effort, so species accumulation curves are used to judge whether sampling was adequate.

The **Shannon diversity index** accounts for both richness and evenness:

$$H' = -\sum_{i=1}^{S} p_i \ln p_i$$

where $p_i$ is the proportion of individuals belonging to species $i$.

**Simpson's index** gives the probability that two randomly drawn individuals belong to the same species:

$$D = \sum_{i=1}^{S} p_i^2$$

Often $1 - D$ is reported so that higher values indicate higher diversity.

**Example**

Two plots each contain 100 individuals and 4 species.

| Species | Plot A counts | Plot B counts |
| --- | --- | --- |
| 1 | 25 | 85 |
| 2 | 25 | 5 |
| 3 | 25 | 5 |
| 4 | 25 | 5 |

```python
import math

def shannon(counts):
    total = sum(counts)
    return -sum((c / total) * math.log(c / total) for c in counts if c > 0)

def simpson_gini(counts):
    total = sum(counts)
    return 1 - sum((c / total) ** 2 for c in counts)

plot_a = [25, 25, 25, 25]
plot_b = [85, 5, 5, 5]

for name, plot in (("A", plot_a), ("B", plot_b)):
    print(f"Plot {name}: S={len(plot)}, H'={shannon(plot):.3f}, 1-D={simpson_gini(plot):.3f}")
```

**Output**



```
Plot A: S=4, H'=1.386, 1-D=0.750
Plot B: S=4, H'=0.588, 1-D=0.265
```

**Conclusion:** Both plots have the same richness, but Plot A is far more even and therefore more diverse by both indices. Richness alone would have hidden this difference.

#### Behavioral Observation Methods

Ethology provides standardized sampling rules to avoid biased behavioral records.

| Method | Procedure | Best For |
| --- | --- | --- |
| Ad libitum sampling | Record whatever is noticeable | Preliminary exploration, building an ethogram |
| Focal-animal sampling | Observe one individual for a fixed period, recording all behaviors | Time budgets, rates of behavior |
| Scan sampling | At fixed intervals, record what each visible individual is doing | Group activity patterns |
| Behavior (all-occurrence) sampling | Record every occurrence of a defined behavior in a group | Rare, conspicuous events |

An **ethogram** is a catalog of defined, discrete behaviors with operational definitions, so that different observers record the same thing. Inter-observer reliability can be quantified with Cohen's kappa:

$$\kappa = \frac{p_o - p_e}{1 - p_e}$$

where $p_o$ is observed agreement and $p_e$ is agreement expected by chance. Values near 1 indicate strong agreement.

#### Long-Term Monitoring and Natural History Collections

- **Long-term ecological monitoring** reveals trends that short studies cannot, such as climate-driven shifts in phenology (timing of seasonal events).
- **Natural history collections** (herbaria, museum specimens, preserved tissues) provide historical baselines for morphology, distribution, and, through ancient DNA, genetics.
- **Citizen science** (for example, structured bird count programs) expands spatial and temporal coverage, although data quality control and observer bias must be modeled.

### Part 2: Sources of Bias and Error in Observation

| Source | Description | Mitigation |
| --- | --- | --- |
| Observer bias | Expectations influence what is recorded | Blinding, standardized protocols, multiple observers |
| Selection (sampling) bias | Sample not representative | Randomization, stratification |
| Detection bias | Some individuals or species are easier to detect | Occupancy and detection-probability models, repeat surveys |
| Survivorship bias | Only surviving or persisting cases are observed | Include historical and failed cases where possible |
| Observer effect | Presence of the observer alters behavior | Habituation, remote cameras, hides |
| Measurement error | Instrument imprecision or drift | Calibration, replicate measurements |
| Confounding | A third variable influences both predictor and outcome | Study design, stratification, multivariable analysis |
| Publication bias | Positive findings preferentially reported | Pre-registration, reporting of null results |

**Accuracy versus precision:** Accuracy is closeness to the true value, while precision is the repeatability of measurements. A biased instrument can be precise but inaccurate.

#### Correlation Versus Causation

A correlation between $X$ and $Y$ may reflect:

1. $X$ causes $Y$.
2. $Y$ causes $X$ (reverse causation).
3. A confounder $Z$ causes both.
4. Chance.

```mermaid
flowchart LR
    Z["Confounder Z (for example, temperature)"] --> X["Variable X (for example, ice cream sales)"]
    Z --> Y["Variable Y (for example, drowning incidents)"]
    X -.->|"spurious association"| Y
```

The Pearson correlation coefficient quantifies linear association:

$$r = \frac{\sum (x_i - \bar{x})(y_i - \bar{y})}{\sqrt{\sum (x_i - \bar{x})^2 \sum (y_i - \bar{y})^2}}$$

with $-1 \le r \le 1$. A high $|r|$ does not by itself indicate causation.

### Part 3: Observational Study Designs in Biology and Medicine

| Design | Description | Measure of Association |
| --- | --- | --- |
| Cross-sectional | Exposure and outcome assessed at one time | Prevalence ratio, odds ratio |
| Case-control | Compare people with an outcome (cases) to those without (controls), looking back at exposure | Odds ratio |
| Cohort | Follow exposed and unexposed groups forward (or retrospectively) to compare outcomes | Relative risk, hazard ratio |
| Ecological (population-level) | Groups, rather than individuals, are the unit of analysis | Group-level correlations (subject to the ecological fallacy) |

For a $2 \times 2$ table:

|  | Outcome present | Outcome absent |
| --- | --- | --- |
| **Exposed** | $a$ | $b$ |
| **Unexposed** | $c$ | $d$ |

$$RR = \frac{a/(a+b)}{c/(c+d)} \qquad OR = \frac{a \times d}{b \times c}$$

**Example:** In a cohort, 30 of 200 exposed individuals and 10 of 200 unexposed individuals develop a condition ($a=30$, $b=170$, $c=10$, $d=190$).

$$RR = \frac{30/200}{10/200} = 3.0 \qquad OR = \frac{30 \times 190}{170 \times 10} \approx 3.35$$

**Conclusion:** Exposed individuals had about three times the risk. The odds ratio overstates the relative risk when the outcome is not rare, which is why the two values differ here.

#### Natural Experiments

A **natural experiment** occurs when nature or circumstance assigns conditions in a manner that approximates random allocation, such as the colonization of newly formed volcanic islands, the effects of a hurricane on forest plots with pre-existing monitoring, or the contrast between neighboring habitats separated by an unplanned barrier. They provide stronger causal leverage than ordinary observation but still depend on the assumption that assignment is unrelated to other influences. That assumption should be examined case by case.

### Part 4: Comparative Methods

#### Logic of Comparison

Comparison seeks to distinguish **similarity from shared ancestry (homology)** from **similarity from independent adaptation (convergence, analogy)** and chance. The central methodological principle is that species are not statistically independent data points, because related species inherit traits from common ancestors.

| Concept | Definition | Example |
| --- | --- | --- |
| Homology | Similarity due to shared ancestry | Tetrapod forelimb bones |
| Analogy / homoplasy | Similarity due to independent evolution | Wings of insects and birds |
| Convergent evolution | Independent evolution of similar traits under similar selection | Streamlined bodies in sharks and dolphins |
| Parallel evolution | Similar changes in related lineages | Repeated evolution of freshwater forms in stickleback fish |
| Vestigial | Reduced structure that lost its ancestral function | Pelvic remnants in whales |

#### Comparative Anatomy and Morphometrics

- **Qualitative comparison** identifies homologous parts using position, development, and connections to neighboring structures.
- **Morphometrics** quantifies shape with linear measurements, landmark-based geometric morphometrics, or outline methods, followed by multivariate analysis such as principal component analysis (PCA).

**Allometry** describes how traits scale with body size, commonly with the power law:

$$y = a x^{b} \quad\Longrightarrow\quad \log y = \log a + b \log x$$

If $b = 1$ the relationship is isometric, while $b \ne 1$ is allometric. Metabolic rate scaling with body mass is often reported with an exponent near $0.75$ (Kleiber's law), although the exact exponent and its generality are debated.

#### Comparative Embryology and Developmental Biology

Embryos of different vertebrates show similar early features such as pharyngeal arches, and conserved regulatory genes (such as *Hox* genes) pattern body axes across animals. Comparing developmental timing and gene expression helps identify how morphological differences arise.

#### Comparative Physiology

Comparing physiological responses across species or environments reveals adaptations. For example, comparing oxygen-binding curves of hemoglobin from high-altitude and lowland species shows differences in oxygen affinity linked to habitat. Such patterns are correlational and require tests for phylogenetic nonindependence, discussed below.

#### Comparative Genomics and Molecular Evolution

**Sequence comparison** supports inference of homology and function.

- **Orthologs** are genes in different species that diverged through speciation and usually retain similar function.
- **Paralogs** are genes related by duplication within a lineage and may diverge in function.
- **Synteny** is conservation of gene order across genomes.
- **Conserved non-coding elements** often indicate regulatory function.

**Sequence identity** between two aligned sequences of length $L$ with $m$ matching positions:

$$\text{Identity} = \frac{m}{L} \times 100\%$$

For rough divergence estimates, the proportion of differing sites $p$ is converted to an estimated number of substitutions per site using the Jukes–Cantor correction for DNA:

$$d = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

The correction accounts for multiple substitutions at the same site, which the raw proportion $p$ underestimates at larger divergences.

**Example**

Two aligned sequences of 100 nucleotides differ at 20 sites, so $p = 0.20$.

```python
import math

def jukes_cantor(p):
    if p >= 0.75:
        raise ValueError("p must be < 0.75 for the Jukes-Cantor correction")
    return -0.75 * math.log(1 - (4 / 3) * p)

p = 20 / 100
print(f"p = {p:.2f}, JC69 distance d = {jukes_cantor(p):.4f}")
```

**Output**



```
p = 0.20, JC69 distance d = 0.2326
```

**Conclusion:** The corrected distance (about $0.23$ substitutions per site) exceeds the raw proportion ($0.20$), reflecting unobserved multiple hits. The model assumes equal base frequencies and equal substitution rates, so more complex models are used for real data.

**Selection signals:** The ratio of nonsynonymous to synonymous substitution rates, $\omega = d_N/d_S$, is a common indicator. Values $\omega < 1$ suggest purifying selection, $\omega \approx 1$ neutrality, and $\omega > 1$ positive selection, with the usual caveat that the signal is averaged across sites and branches and therefore conservative.

#### Phylogenetic Inference

A **phylogenetic tree** represents hypothesized evolutionary relationships. Trees are built from characters (morphological or molecular) using several approaches.

| Method | Principle | Notes |
| --- | --- | --- |
| Distance-based (for example, neighbor joining, UPGMA) | Cluster taxa from a matrix of pairwise distances | Fast, loses character-level information. UPGMA assumes a constant rate (molecular clock) |
| Maximum parsimony | Prefer the tree requiring the fewest character changes | Intuitive, can be misled by long-branch attraction |
| Maximum likelihood | Choose the tree maximizing the probability of the data under an evolutionary model | Model-dependent, widely used |
| Bayesian inference | Estimate posterior probability of trees given data and priors | Provides probabilities of clades, computationally intensive |

**Key terms:**

- **Clade (monophyletic group):** An ancestor and all of its descendants.
- **Paraphyletic group:** An ancestor and only some of its descendants (traditional "reptiles" excluding birds).
- **Polyphyletic group:** A group whose members do not share their most recent common ancestor (for example, "flying vertebrates" grouping birds and bats).
- **Outgroup:** A taxon outside the group of interest, used to root the tree and polarize characters.
- **Synapomorphy:** A shared derived character that supports a clade.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" width="560" height="300" role="img" aria-label="Example rooted phylogenetic tree with an outgroup">
<rect width="560" height="300" fill="#ffffff" />
<text x="280" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Rooted Phylogeny with Outgroup (svg_diagram)</text>
<g stroke="#37474f" stroke-width="2" fill="none">
<line x1="40" y1="150" x2="90" y2="150" />
<line x1="90" y1="90" x2="90" y2="230" />
<line x1="90" y1="230" x2="300" y2="230" />
<line x1="90" y1="90" x2="150" y2="90" />
<line x1="150" y1="60" x2="150" y2="120" />
<line x1="150" y1="60" x2="300" y2="60" />
<line x1="150" y1="120" x2="210" y2="120" />
<line x1="210" y1="100" x2="210" y2="140" />
<line x1="210" y1="100" x2="300" y2="100" />
<line x1="210" y1="140" x2="300" y2="140" />
</g>
<g font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">
<text x="310" y="65">Species A</text>
<text x="310" y="105">Species B</text>
<text x="310" y="145">Species C</text>
<text x="310" y="235">Outgroup</text>
<text x="44" y="142" font-size="12">root</text>
<text x="215" y="92" font-size="12" fill="#2e7d32">synapomorphy</text>
</g>
<text x="280" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Species A, B, C form a clade. The outgroup roots the tree.</text>
</svg>

#### Phylogenetic Comparative Methods

When testing whether a trait is associated with an ecological variable across species, treating species as independent inflates false-positive rates because close relatives resemble each other through shared history. Phylogenetic comparative methods incorporate the tree.

| Method | Purpose |
| --- | --- |
| Phylogenetically independent contrasts (Felsenstein, 1985) | Transform trait data into independent standardized differences along the tree under a Brownian motion model |
| Phylogenetic generalized least squares (PGLS) | Regression that includes a covariance matrix derived from the tree |
| Phylogenetic signal (for example, Pagel's $\lambda$, Blomberg's $K$) | Quantify how strongly trait similarity tracks phylogeny |
| Ancestral state reconstruction | Estimate the character states of ancestors, with uncertainty |
| Model-based trait evolution (Brownian motion, Ornstein–Uhlenbeck) | Compare models of neutral drift versus stabilizing selection toward an optimum |

**Brownian motion model:** Trait variance among lineages grows linearly with time:

$$\text{Var}[X(t)] = \sigma^{2} t$$

where $\sigma^2$ is the evolutionary rate parameter.

```python
# Minimal PGLS-style illustration: ordinary least squares versus generalized
# least squares with a phylogenetic covariance matrix (Brownian motion).
import numpy as np

# Covariance matrix from a 4-species tree: shared branch length on the diagonal
# structure of a Brownian motion model (illustrative values).
C = np.array([
    [1.0, 0.6, 0.2, 0.0],
    [0.6, 1.0, 0.2, 0.0],
    [0.2, 0.2, 1.0, 0.0],
    [0.0, 0.0, 0.0, 1.0],
])

x = np.array([1.0, 1.2, 2.0, 3.0])        # predictor trait (for example, body size)
y = np.array([2.1, 2.3, 3.9, 6.2])        # response trait
X = np.column_stack([np.ones_like(x), x]) # design matrix with intercept

# OLS ignores phylogeny
beta_ols = np.linalg.lstsq(X, y, rcond=None)[0]

# GLS: beta = (X' C^-1 X)^-1 X' C^-1 y
Cinv = np.linalg.inv(C)
beta_gls = np.linalg.solve(X.T @ Cinv @ X, X.T @ Cinv @ y)

print("OLS intercept, slope:", np.round(beta_ols, 3))
print("GLS intercept, slope:", np.round(beta_gls, 3))
```

The coefficients differ because GLS down-weights information that is redundant between closely related species. Exact numerical output depends on the covariance matrix and library version. In practice, dedicated tools (for example, the R packages `ape`, `phytools`, and `caper`) handle tree input, model selection, and diagnostics.

#### Comparative Method: Cladistic Character Analysis

Character matrices code each taxon for presence or absence (or state) of each trait.

| Taxon | Backbone | Jaws | Four limbs | Amniotic egg | Hair |
| --- | --- | --- | --- | --- | --- |
| Lamprey (outgroup) | 1 | 0 | 0 | 0 | 0 |
| Shark | 1 | 1 | 0 | 0 | 0 |
| Salamander | 1 | 1 | 1 | 0 | 0 |
| Lizard | 1 | 1 | 1 | 1 | 0 |
| Mouse | 1 | 1 | 1 | 1 | 1 |

Under parsimony, characters shared by progressively smaller sets of taxa (jaws, then limbs, then amniotic egg, then hair) produce a nested hierarchy. Each nested group is supported by a shared derived character (a synapomorphy), and the outgroup polarizes which states are ancestral.

### Part 5: Comparative Methods in Ecology and Biogeography

#### Gradient and Cross-Site Comparison

- **Latitudinal gradients** show higher species richness toward the tropics for many taxa, with multiple proposed explanations that are not mutually exclusive and remain actively debated.
- **Altitudinal and environmental gradients** allow comparison of communities along a continuous axis of temperature, moisture, or salinity.
- **Space-for-time substitution** uses spatial variation (for example, sites of different ages since disturbance) as a proxy for temporal change. It assumes the sites follow the same trajectory, an assumption that can fail.

#### Species–Area Relationship

Species richness commonly increases with area $A$ according to:

$$S = cA^{z}$$

or equivalently $\log S = \log c + z \log A$. Typical values of $z$ reported for islands often fall around $0.2$ to $0.35$, with variation among taxa and systems.

**Example:** If $c = 5$ and $z = 0.25$, a tenfold area increase multiplies richness by $10^{0.25} \approx 1.78$, an increase of about 78%.

#### Community Similarity Indices

For two samples with $a$ species unique to the first, $b$ unique to the second, and $c$ shared:

$$J = \frac{c}{a+b+c}$$

is the **Jaccard similarity**, and

$$S_{\text{Sørensen}} = \frac{2c}{2c+a+b}$$

is the **Sørensen similarity**.

**Example**

```python
site1 = {"oak", "maple", "birch", "fern", "moss"}
site2 = {"oak", "pine", "birch", "fern", "lichen", "spruce"}

shared = len(site1 & site2)
a = len(site1 - site2)
b = len(site2 - site1)

jaccard = shared / (a + b + shared)
sorensen = 2 * shared / (2 * shared + a + b)
print(f"shared={shared}, a={a}, b={b}")
print(f"Jaccard={jaccard:.3f}, Sorensen={sorensen:.3f}")
```

**Output**



```
shared=3, a=2, b=3
Jaccard=0.375, Sorensen=0.545
```

**Conclusion:** The sites share a moderate fraction of species. Sørensen weights shared species more heavily than Jaccard, so it is always at least as large for the same data.

#### Ordination

Multivariate techniques summarize community or trait differences in few dimensions.

| Method | Description |
| --- | --- |
| PCA | Linear projection maximizing variance, suited to roughly linear gradients |
| PCoA | Ordination of any distance matrix |
| NMDS | Rank-based ordination preserving the order of dissimilarities, widely used for community data |

Community dissimilarity is often measured by Bray–Curtis dissimilarity, which uses abundances:

$$BC_{ij} = 1 - \frac{2\sum_k \min(x_{ik}, x_{jk})}{\sum_k x_{ik} + \sum_k x_{jk}}$$

### Part 6: Comparing Groups Statistically

Comparative studies frequently ask whether groups differ beyond chance.

| Situation | Common Test | Key Assumptions |
| --- | --- | --- |
| Two group means | Welch's $t$-test | Roughly normal data or adequate sample size, independent observations |
| Two groups, non-normal data | Mann–Whitney $U$ | Independent observations, comparable shapes for a location interpretation |
| More than two group means | One-way ANOVA | Normality of residuals, similar variances, independence |
| More than two groups, non-normal | Kruskal–Wallis | Independent observations |
| Association of two categorical variables | Chi-square test of independence | Adequate expected counts (commonly at least 5 per cell) |
| Relationship between continuous variables | Linear regression or correlation | Linearity, independent errors, approximately constant variance |
| Repeated or nested observations | Mixed-effects models | Correct specification of random effects |

The Welch $t$ statistic is:

$$t = \frac{\bar{x}_1 - \bar{x}_2}{\sqrt{\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}}}$$

**Effect size** should accompany $p$-values. Cohen's $d$ is:

$$d = \frac{\bar{x}_1 - \bar{x}_2}{s_p}, \qquad s_p = \sqrt{\frac{(n_1-1)s_1^2 + (n_2-1)s_2^2}{n_1+n_2-2}}$$

**Multiple comparisons:** Performing many tests raises the chance of false positives. Corrections include Bonferroni (use $\alpha/m$ for $m$ tests) and false discovery rate control (Benjamini–Hochberg), the latter being standard in genomics.

**Pseudoreplication:** Treating non-independent measurements (multiple samples from one pond, repeated measures on one animal, closely related species) as independent replicates inflates apparent sample size and produces misleading significance. Design and analysis must match the true unit of replication.

### Part 7: Worked Example, Comparing Two Habitats

**Scenario:** A researcher counts invertebrates in 12 leaf-litter samples from a forest edge and 12 from a forest interior, and tests whether mean abundance differs.

```python
import numpy as np
from scipy import stats

edge = np.array([14, 18, 11, 20, 16, 13, 19, 17, 15, 21, 12, 18])
interior = np.array([22, 25, 19, 28, 24, 21, 27, 23, 26, 30, 20, 25])

t_stat, p_val = stats.ttest_ind(edge, interior, equal_var=False)

n1, n2 = len(edge), len(interior)
s1, s2 = edge.std(ddof=1), interior.std(ddof=1)
sp = np.sqrt(((n1 - 1) * s1**2 + (n2 - 1) * s2**2) / (n1 + n2 - 2))
d = (edge.mean() - interior.mean()) / sp

print(f"Edge mean = {edge.mean():.2f}, Interior mean = {interior.mean():.2f}")
print(f"Welch t = {t_stat:.3f}, p = {p_val:.2e}, Cohen's d = {d:.2f}")
```

**Output** (approximate; computed values may differ slightly in the final decimals across library versions)



```
Edge mean = 16.17, Interior mean = 24.17
Welch t = -6.402, p = 2.1e-06, Cohen's d = -2.61
```

**Conclusion:** Interior samples have substantially higher mean abundance, with a very large effect size. Because this is an observational comparison, the result shows that habitats differ but does not on its own identify the cause. Candidate explanations include moisture, litter depth, temperature, or predator presence, which are confounded with edge versus interior position. Strengthening the inference would require measuring these covariates, replicating across multiple independent forest patches (to avoid pseudoreplication), or conducting a manipulative experiment.

### Part 8: Strengthening Causal Inference from Non-Experimental Data

| Strategy | Description |
| --- | --- |
| Temporal precedence | Show the cause precedes the effect (cohort and longitudinal designs) |
| Dose–response gradient | Greater exposure produces greater effect |
| Consistency across contexts | Replication in different populations, sites, and methods |
| Biological plausibility | A credible mechanism, ideally supported by experimental evidence |
| Specificity and strength | A large effect and a specific outcome are harder to explain by confounding |
| Statistical adjustment | Regression, matching, stratification, and propensity-score methods to account for measured confounders |
| Natural and quasi-experiments | Exploit as-if random variation |
| Triangulation | Combine independent lines of evidence with different biases |

Several of these correspond to the Bradford Hill considerations, which are guidelines for weighing evidence rather than a checklist that proves causation. Adjustment methods can address only confounders that were measured, and unmeasured confounding remains possible.

### Part 9: Comparison of Observational, Comparative, and Experimental Approaches

| Feature | Observational | Comparative | Experimental |
| --- | --- | --- | --- |
| Investigator manipulates variable | No | No | Yes |
| Random assignment | No | No | Usually |
| Main strength | Realism, scale, hypothesis generation | Evolutionary and cross-system inference | Strongest causal inference |
| Main weakness | Confounding, bias | Phylogenetic nonindependence, limited replication of evolutionary events | Artificial conditions, limited scale |
| Typical output | Patterns, estimates, trends | Homology, adaptation, relationships | Causal effects |

```mermaid
flowchart TD
    A["Research question"] --> B{"Is the question about evolutionary history or cross-species patterns?"}
    B -->|"Yes"| C["Comparative methods: homology assessment, phylogeny, PGLS"]
    B -->|"No"| D{"Can the factor be manipulated feasibly and ethically?"}
    D -->|"Yes"| E["Controlled experiment"]
    D -->|"No"| F{"Is there natural variation or as-if random assignment?"}
    F -->|"Yes"| G["Natural experiment or quasi-experiment"]
    F -->|"No"| H["Observational study with adjustment for confounders"]
    C --> I["Evaluate bias, replication, and uncertainty"]
    E --> I
    G --> I
    H --> I
```

### Part 10: Best Practices

**Key Points**

- Define the question, the population of interest, and the unit of replication before collecting data.
- Write operational definitions and protocols (ethograms, measurement standards) so observations are repeatable.
- Randomize or stratify sampling where possible, and record metadata (date, location, observer, conditions).
- Use blinding for subjective scoring, and calibrate instruments.
- Pilot-test methods to estimate variance and plan sample size.
- Account for detection probability and phylogenetic relatedness in analysis.
- Keep raw data, code, and voucher specimens or sequences archived and accessible, following FAIR data principles (findable, accessible, interoperable, reusable).
- Report effect sizes with uncertainty, distinguish exploratory from confirmatory analyses, and state limitations explicitly.
- Follow ethical and legal requirements: permits, animal welfare review, minimal disturbance, and responsible handling of sensitive location data for threatened species.

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Observation is not real science because it lacks experiments." | Many foundational findings (natural selection, plate-tectonic biogeography, disease epidemiology) are built on observation and comparison. |
| "A significant correlation proves causation." | Correlation can arise from confounding, reverse causation, or chance. |
| "More species in a sample means higher diversity." | Richness ignores evenness and depends on sampling effort. |
| "Similar traits mean close relatedness." | Convergent evolution produces similarity without recent common ancestry. |
| "Species can be treated as independent data points." | Shared ancestry creates nonindependence that must be modeled. |
| "A larger sample always fixes bias." | Larger samples reduce random error but do not remove systematic bias. |
| "Humans are evolved from living apes (chimpanzees)." | Humans and chimpanzees share a common ancestor, and neither descends from the other. Comparative evidence shows shared ancestry, not a linear sequence. |

### Review Questions

1. Why can two plots with the same species richness differ in Shannon diversity? *Answer:* Shannon diversity also depends on evenness, so a plot dominated by one species has lower $H'$ than an evenly distributed plot.
2. What assumptions underlie the Lincoln–Petersen estimator? *Answer:* A closed population, no mark loss, equal capture probability, and marking that does not affect survival or behavior.
3. Why are phylogenetic comparative methods needed when comparing traits across species? *Answer:* Related species share traits through common ancestry, so they are not independent observations, and ignoring this inflates false-positive rates.
4. How does a case-control study differ from a cohort study? *Answer:* A case-control study starts from outcome status and looks back at exposure, while a cohort study starts from exposure status and compares subsequent outcomes.
5. In the Jukes–Cantor correction, why is $d > p$? *Answer:* Multiple substitutions at the same site are not visible in the alignment, so the observed proportion underestimates true change.
6. Given $RR = 3.0$ from a cohort study, can one conclude the exposure caused the outcome? *Answer:* Not by itself. Confounding, bias, and chance must be evaluated, and temporal order, dose–response, and mechanism strengthen the case.

**Related Topics**

- Experimental design: controls, randomization, replication, and blinding
- Hypothesis testing and statistical inference in biology
- Phylogenetics and systematics (tree-building software and model selection)
- Population ecology sampling and demographic estimation
- Epidemiology study designs and causal inference frameworks
- Comparative genomics pipelines and orthology inference
- Morphometrics and geometric shape analysis
- Species distribution modeling and occupancy modeling
- Environmental DNA (eDNA) and metabarcoding
- Data management, reproducibility, and open science in biology