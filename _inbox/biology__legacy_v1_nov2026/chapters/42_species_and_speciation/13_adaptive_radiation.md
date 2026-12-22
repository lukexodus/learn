## Adaptive Radiation

### Definition and Scope

**Adaptive radiation** is the rapid evolutionary diversification of a single ancestral lineage into multiple species that occupy different ecological niches and show correspondingly different morphological, physiological, or behavioral adaptations. The ecological and phenotypic divergence is driven mainly by natural selection acting on traits that give access to different resources or habitats.

A **niche** is the set of environmental conditions and resources a species uses. **Natural selection** is the differential survival and reproduction of individuals with heritable traits that fit their environment. **Speciation** is the evolution of reproductively isolated lineages from a common ancestor.

The concept was named by Henry Fairfield Osborn (1902) and developed by George Gaylord Simpson (*Tempo and Mode in Evolution*, 1944; *The Major Features of Evolution*, 1953), who linked radiations to the invasion of new **adaptive zones**. David Lack (*Darwin's Finches*, 1947) and Dolph Schluter (*The Ecology of Adaptive Radiation*, 2000) put the concept on an ecological and quantitative footing.

**Key Points**

- Adaptive radiation combines three elements: speciation, ecological divergence, and phenotype–environment fit.
- It is a *process* and a *pattern*. Biologists usually infer it from phylogenies, trait data, and ecological data.
- It is increasingly treated as a **continuum** rather than a binary category (Gillespie et al., 2020).
- It is not restricted to islands, to vertebrates, or to any one timescale.

### Diagnostic Criteria

Schluter (2000) proposed four criteria that are widely used to identify an adaptive radiation.

| Criterion | Meaning | Typical evidence |
| --- | --- | --- |
| Common ancestry | Species form a monophyletic group (clade) descended from one ancestor | Molecular phylogenetics, phylogenomics |
| Phenotype–environment correlation | Trait values correlate with the environments or resources used | Comparative analysis, ecomorphology, stable isotopes, diet data |
| Trait utility | Traits confer performance or fitness advantages in their own environments | Performance assays, field selection studies, biomechanics |
| Rapid speciation | One or more bursts of speciation early in the clade's history | Lineage-through-time plots, diversification-rate estimates, the $\gamma$ statistic |

Gillespie et al. (2020) additionally emphasize replication across space and time, a component of ecological opportunity, and quantitative comparison between radiations. Their framework is used for cross-taxon comparison rather than as strict pass/fail criteria.

### Historical and Conceptual Framework

#### Adaptive Zones and Fitness Landscapes

Simpson described lineages moving between **adaptive zones**: broad regions of ecological space with distinct selective regimes. On an **adaptive landscape** (a fitness surface over trait space), an adaptive radiation corresponds to a population splitting and climbing multiple distinct fitness peaks. Ecological opportunity can both create new peaks and flatten valleys between them.

#### Ecological Opportunity

**Ecological opportunity** is a set of evolutionarily accessible resources that are little used by competing taxa (Stroud & Losos, 2016). It is generally considered the most important precondition for radiation. Its main sources are listed below.

1. **Colonization of species-poor environments**: oceanic islands, newly formed lakes, glacially released lakes, and uplifted mountain ranges.
2. **Extinction of competitors**: mass extinctions, such as the Cretaceous–Paleogene event about 66 million years ago, open niches for survivors.
3. **Key innovations**: traits that give access to new resources, such as the cichlid pharyngeal jaw apparatus, flight, angiosperm floral structures, and nectar spurs.
4. **Environmental change**: new habitats created by geological or climatic change, or new resources created by the evolution of other organisms.

Opportunity does not guarantee radiation. The lineage also needs sufficient genetic variation, a capacity for reproductive isolation, and ecological interactions that favor divergence.

#### Key Innovation

A **key innovation** is a trait whose evolution is associated with increased diversification of the clade carrying it. Typical tests compare species richness of sister clades with and without the trait (Slowinski & Guyer, 1993). Examples:

- Pharyngeal jaws in cichlids (Liem, 1973), which free the oral jaws for prey capture while the pharyngeal jaws process food.
- Nectar spurs in *Aquilegia*, associated with pollinator-mediated divergence.
- Flight in insects and birds.

A key innovation usually has its effect only in combination with ecological opportunity and other traits. This is sometimes called a *synnovation* (Donoghue & Sanderson, 2015).

### Process Overview

```mermaid
flowchart TD
    A1["Colonization of islands or lakes"] --> A["Ecological opportunity"]
    A2["Extinction of competitors"] --> A
    A3["Key innovation"] --> A
    A --> B["Ancestral population enters under-used niches"]
    B --> C["Divergent natural selection and reduced competition"]
    C --> D["Ecological speciation: reproductive isolation evolves"]
    D --> E["Phenotypic and ecological disparity increases"]
    E --> F["Niche filling and diversity-dependent slowdown"]
    F --> G["Ecological limits reached: speciation slows, extinction may rise"]
    D -->|"Repeated cycles"| C
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-labelledby="ar-title">
<title id="ar-title">Adaptive Radiation Schematic (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Adaptive Radiation Schematic (svg_diagram)</text>
<g stroke="#1f4e79" stroke-width="3" fill="none" stroke-linecap="round">
<line x1="50" y1="176" x2="130" y2="176" />
<line x1="130" y1="115" x2="130" y2="237" />
<line x1="130" y1="115" x2="300" y2="115" />
<line x1="130" y1="237" x2="230" y2="237" />
<line x1="300" y1="90" x2="300" y2="140" />
<line x1="300" y1="90" x2="500" y2="90" />
<line x1="300" y1="140" x2="500" y2="140" />
<line x1="230" y1="200" x2="230" y2="275" />
<line x1="230" y1="200" x2="500" y2="200" />
<line x1="230" y1="275" x2="360" y2="275" />
<line x1="360" y1="250" x2="360" y2="300" />
<line x1="360" y1="250" x2="500" y2="250" />
<line x1="360" y1="300" x2="500" y2="300" />
</g>
<g fill="#c0392b">
<circle cx="130" cy="176" r="5" />
<circle cx="300" cy="115" r="5" />
<circle cx="230" cy="237" r="5" />
<circle cx="360" cy="275" r="5" />
</g>
<g fill="#1f4e79">
<circle cx="500" cy="90" r="5" />
<circle cx="500" cy="140" r="5" />
<circle cx="500" cy="200" r="5" />
<circle cx="500" cy="250" r="5" />
<circle cx="500" cy="300" r="5" />
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<text x="515" y="95">Seed specialist</text>
<text x="515" y="145">Insect specialist</text>
<text x="515" y="205">Nectar specialist</text>
<text x="515" y="255">Fruit specialist</text>
<text x="515" y="305">Wood-boring specialist</text>
<text x="50" y="166" font-size="12">Ancestor</text>
</g>
<line x1="50" y1="335" x2="500" y2="335" stroke="#555555" stroke-width="2" />
<polygon points="500,330 512,335 500,340" fill="#555555" />
<text x="275" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Time</text>
<circle cx="60" cy="366" r="4" fill="#c0392b" />
<text x="70" y="370" font-family="Arial, sans-serif" font-size="11" fill="#333333">speciation event</text>
<circle cx="190" cy="366" r="4" fill="#1f4e79" />
<text x="200" y="370" font-family="Arial, sans-serif" font-size="11" fill="#333333">extant, ecologically distinct species</text>
</svg>

### Mechanisms

#### Ecological Speciation

**Ecological speciation** is speciation in which reproductive isolation evolves as a consequence of divergent natural selection between environments. In adaptive radiation, reproductive barriers arise as by-products of ecological divergence. The main routes are:

- **Habitat isolation**: ecologically divergent populations use different microhabitats and rarely meet.
- **Immigrant inviability and selection against hybrids**: migrants and hybrids have lower fitness in the "wrong" environment (extrinsic postzygotic isolation).
- **Assortative mating on ecological traits**: if a trait under divergent selection also influences mate choice (a "magic trait"), isolation can evolve rapidly (Servedio et al., 2011).

#### Competition and Character Displacement

When closely related species overlap in resource use, competition favors individuals using alternative resources. This produces **character displacement**, in which traits diverge more in sympatry than in allopatry. A classic model uses a Lotka–Volterra framework with a continuous trait $x$ and Gaussian competition:

$$\frac{dN_i}{dt} = rN_i\left(1 - \frac{\sum_j \alpha(x_i, x_j)N_j}{K(x_i)}\right)$$

where $\alpha(x_i,x_j) = \exp\left(-\frac{(x_i - x_j)^2}{2\sigma_\alpha^2}\right)$ is the competition kernel and $K(x) = K_0\exp\left(-\frac{x^2}{2\sigma_K^2}\right)$ is the carrying capacity. In adaptive dynamics models of this type (Dieckmann & Doebeli, 1999), a population at the trait optimum experiences disruptive selection and can undergo **evolutionary branching** when competition is narrower than the resource distribution, $\sigma_\alpha < \sigma_K$. The outcome depends on model assumptions, so these results should be treated as theoretical expectations.

#### Sexual Selection

Divergence in mating signals and preferences (coloration, song, courtship) can drive or reinforce speciation. In Lake Victoria cichlids, female preferences for male nuptial coloration are linked to visual pigment (opsin) variation and water-clarity gradients. Eutrophication that reduced water clarity weakened this isolation and led to hybridization (Seehausen et al., 1997).

#### Genetic Basis

Genomic studies show that radiations often draw on several sources of variation.

- **Standing genetic variation**: pre-existing alleles can be quickly recruited. The "transporter hypothesis" (Schluter & Conte, 2009) proposes that marine stickleback populations carry freshwater-adaptive alleles at low frequency and transport them to new lakes.
- **Hybridization and introgression**: gene flow between lineages can supply new allele combinations. A "combinatorial" view (Marques et al., 2019) holds that radiations reshuffle ancestral variation. Lake Victoria cichlids descend from hybridization between divergent riverine lineages (Meier et al., 2017), and *Heliconius* butterflies exchange wing-pattern alleles across species (Heliconius Genome Consortium, 2012).
- **Regulatory evolution**: beak shape in Darwin's finches is associated with *BMP4* (Abzhanov et al., 2004), calmodulin (Abzhanov et al., 2006), *ALX1* (Lamichhaney et al., 2015), and *HMGA2* (Lamichhaney et al., 2016).
- **Gene duplication, transposable elements, and non-coding RNA**: African cichlid genomes show elevated rates of duplication, regulatory change, and novel microRNAs compared with other teleosts (Brawand et al., 2014).
- **Large effect loci and chromosomal rearrangements**: *Pitx1* underlies pelvic spine reduction in freshwater sticklebacks and *Eda* underlies lateral plate reduction.

Introgression can be detected with the ABBA–BABA test. For four taxa with the topology ((P1,P2),P3),O, the D statistic is:

$$D = \frac{N_{ABBA} - N_{BABA}}{N_{ABBA} + N_{BABA}}$$

Under incomplete lineage sorting alone, $D \approx 0$. Significant deviations suggest gene flow between P3 and either P1 or P2.

### Stages of Radiation

Streelman and Danley (2003) proposed a three-stage model for vertebrate radiations. It is a generalization, and not all radiations follow this sequence.

1. **Macrohabitat divergence**: lineages split along broad habitat axes (for example, rocky versus sandy shores).
2. **Microhabitat or trophic divergence**: lineages specialize on different foods or feeding strategies within habitats.
3. **Divergence in communication or mating signals**: sexual selection and signal divergence generate further species.

Diversification typically begins rapidly and then slows as niches fill, a pattern called an **early burst** or **niche filling**.

### Quantifying Radiation

#### Diversification Rates

Under a constant-rate birth–death model with speciation rate $\lambda$ and extinction rate $\mu$, the net diversification rate is $r = \lambda - \mu$, and the expected richness is:

$$E[N(t)] = N_0 e^{rt}$$

For a clade of $n$ species with stem age $t$ and relative extinction $\epsilon = \mu/\lambda$, the method-of-moments estimator (Magallón & Sanderson, 2001) is:

$$\hat{r} = \frac{1}{t}\ln\left[n(1-\epsilon) + \epsilon\right]$$

**Example** (illustrative numbers): $n = 100$ species and $t = 2$ million years.

- With $\epsilon = 0$: $\hat{r} = \ln(100)/2 \approx 2.30$ per lineage per million years.
- With $\epsilon = 0.5$: $\hat{r} = \ln(50.5)/2 \approx 1.96$ per lineage per million years.

Rates in celebrated radiations are often much higher than in typical clades, but estimates depend on methods, sampling, and extinction assumptions, so results may vary.

#### Lineage-Through-Time and the Gamma Statistic

A **lineage-through-time (LTT) plot** shows the number of lineages in a phylogeny against time. The **gamma statistic** (Pybus & Harvey, 2000) tests whether internal nodes are closer to the root than expected under a constant-rate pure-birth process. With $g_k$ the time during which $k$ lineages exist, $T = \sum_{k=2}^{n} k g_k$, and $S_i = \sum_{k=2}^{i} k g_k$:

$$\gamma = \frac{\frac{1}{n-2}\sum_{i=2}^{n-1} S_i - \frac{T}{2}}{T\sqrt{\frac{1}{12(n-2)}}}$$

Under the null model, $\gamma$ is approximately standard normal. Values significantly below zero (for example below $-1.645$ for a one-tailed test at $\alpha = 0.05$) suggest early rapid diversification or a later slowdown. Incomplete taxon sampling biases $\gamma$ downward, and extinction can bias it upward through the "pull of the recent". Interpretation therefore requires caution and complementary models.

#### Morphological Disparity and Early-Burst Models

Disparity is the spread of species in morphospace. An **early-burst (EB) model** of trait evolution lets the Brownian rate decline through time (Blomberg et al., 2003; Harmon et al., 2010):

$$\sigma^2(t) = \sigma_0^2 e^{rt}, \quad r < 0$$

Disparity-through-time plots compare observed disparity with simulated expectations. A comparative survey found that clear EB signal is rarer than expected in comparative data (Harmon et al., 2010). This may reflect real biology, or the difficulty of detecting early bursts from living species alone [Inference].

#### Diversity-Dependent Diversification

A common model is a speciation rate that declines linearly with richness $N$:

$$\lambda(N) = \lambda_0\left(1 - \frac{N}{K}\right)$$

where $K$ is an ecological carrying capacity for species. This model produces the slowdown seen in many radiations, and it can be fitted by maximum likelihood (for example, with the R package `DDD`).

### Worked Example: Simulating Slowdown and the Gamma Statistic

**Example**

```python
import numpy as np

def simulate_pure_birth(n_tips, lam=1.0, rng=None):
    """Waiting times g_k (k = 2..n_tips) under a constant-rate Yule process."""
    rng = rng or np.random.default_rng()
    return np.array([rng.exponential(1.0 / (k * lam)) for k in range(2, n_tips + 1)])

def simulate_diversity_dependent(n_tips, lam0=1.0, K=None, rng=None):
    """Speciation rate declines linearly with richness: lam_k = lam0 * (1 - k/K)."""
    rng = rng or np.random.default_rng()
    K = K or 1.5 * n_tips          # K must exceed n_tips so rates stay positive
    g = []
    for k in range(2, n_tips + 1):
        lam_k = lam0 * (1 - k / K)
        g.append(rng.exponential(1.0 / (k * lam_k)))
    return np.array(g)

def gamma_statistic(g):
    """Pybus & Harvey (2000) gamma from internode intervals g_k, k = 2..n."""
    n = len(g) + 1
    k = np.arange(2, n + 1)
    kg = k * g
    T = kg.sum()
    S = np.cumsum(kg)[:-1]                      # S_i for i = 2..n-1
    return (S.mean() - T / 2) / (T * np.sqrt(1.0 / (12.0 * (n - 2))))

rng = np.random.default_rng(42)
n = 50
gam_pb = [gamma_statistic(simulate_pure_birth(n, rng=rng)) for _ in range(1000)]
gam_dd = [gamma_statistic(simulate_diversity_dependent(n, rng=rng)) for _ in range(1000)]

print(f"Pure birth:          mean gamma = {np.mean(gam_pb):.2f}")
print(f"Diversity-dependent: mean gamma = {np.mean(gam_dd):.2f}")
```

**Output**

Exact values depend on the random seed, the number of replicates, and the library version. Qualitatively, the pure-birth mean $\gamma$ is close to 0, while the diversity-dependent mean is clearly negative, reflecting speciation concentrated early in the radiation and slowing later.

**Key Points**

- Negative $\gamma$ is consistent with, but not proof of, adaptive radiation. Incomplete sampling can produce the same signal.
- Ecological and phenotypic data are needed to distinguish adaptive radiation from other rapid diversifications.

### Classic Systems

| System | Setting | Approximate scale | Main axes of divergence |
| --- | --- | --- | --- |
| Darwin's finches | Galápagos (and Cocos Island) | About 15–18 species depending on taxonomy; roughly 1–2 million years [estimates vary] | Beak size and shape, diet, song |
| Hawaiian honeycreepers | Hawaiian Islands | Dozens of historical taxa; many extinct | Bill shape (seed-cracking, nectar-feeding, insect-probing) |
| Hawaiian silversword alliance | Hawaiian Islands | About 30 species; descended from California tarweeds | Growth form, leaf morphology, habitat |
| *Anolis* lizards | Greater Antilles | Over 100 species on the four islands combined | Limb length, toe pads, body size ("ecomorphs") |
| African cichlids | Lakes Victoria, Malawi, Tanganyika | Hundreds of species per lake (about 500 in Victoria, 500+ in Malawi, about 250 in Tanganyika) | Jaw and tooth shape, trophic niche, coloration, depth |
| Threespine sticklebacks | Post-glacial lakes | Species pairs in some lakes; about 10,000 years | Body armor, body shape, trophic traits |
| Andean *Lupinus* | Andes | About 80 species in a few million years or less [dating uncertain] | Habit, habitat, altitude |
| Mammals after the Cretaceous–Paleogene extinction | Global | Placental orders diversified; timing debated | Body size, locomotion, diet |

#### Darwin's Finches

Finches on the Galápagos descended from a South American colonist and diversified in beak size and shape, which determines feeding performance on seeds of different size and hardness. Peter and Rosemary Grant's long-term study on Daphne Major documented natural selection in action. During the 1976–77 drought, small soft seeds became scarce. Medium ground finches (*Geospiza fortis*) with deeper beaks survived better, and mean beak depth increased by roughly half a millimeter. Beak depth is highly heritable (reported $h^2$ around 0.7–0.9). The breeder's equation predicts the response to selection:

$$R = h^2 S$$

With illustrative values $S = 0.5$ mm and $h^2 = 0.8$, $R = 0.4$ mm.

Hybridization is also important. A new lineage arose on Daphne Major after an immigrant *G. conirostris* male bred with resident *G. fortis*, and the lineage became reproductively isolated within a few generations (Lamichhaney et al., 2018).

#### Anolis Lizards

On each of the four Greater Antillean islands, *Anolis* lizards have independently evolved a similar set of **ecomorphs** (for example trunk-ground, twig, grass-bush, crown-giant) adapted to different microhabitats. Species of the same ecomorph on different islands are more similar to each other than to their closest relatives. This repeated convergence is strong evidence that natural selection, not chance, produces ecological diversity (Losos, 1998; Mahler et al., 2013).

#### African Cichlids

Cichlid species flocks are among the fastest known vertebrate radiations. Contributing factors include:

- The pharyngeal jaw apparatus, which allows trophic specialization.
- Strong sexual selection on coloration linked to opsin variation.
- Hybridization between ancestral lineages in Lake Victoria (Meier et al., 2017).
- Very low genome-wide divergence between Lake Malawi species (about 0.1–0.25%; Malinsky et al., 2018).
- Rapid lake-level changes that repeatedly fragmented and merged populations.

Ages of the Lake Victoria radiation are debated, with estimates ranging from about 15,000 to about 100,000 years.

#### Island Plants and Invertebrates

The Hawaiian silversword alliance (Argyroxiphium, Dubautia, Wilkesia) evolved from a single colonist related to North American tarweeds (Baldwin & Sanderson, 1998) into forms as different as rosette plants, trees, shrubs, mats, and vines. Hawaiian *Tetragnatha* spiders have independently evolved a similar set of ecomorphs on different islands (Gillespie, 2004).

### Experimental Adaptive Radiation

Experimental evolution in microbes demonstrates that adaptive radiation can be reproduced in the laboratory. In *Pseudomonas fluorescens* grown in static (unshaken) liquid microcosms, a single genotype diversifies within days into distinct colony morphotypes, including a smooth type, a wrinkly spreader, and a fuzzy spreader, each specialized to a different niche in the structured environment. Shaken (spatially homogeneous) cultures do not diversify, which shows the importance of ecological opportunity and environmental heterogeneity (Rainey & Travisano, 1998).

### Research Workflow

1. **Define the candidate clade**: sample all or most species and build a time-calibrated phylogeny.
2. **Quantify ecology and phenotype**: collect morphometrics, diet, habitat, performance, and behavior data (for example, stable isotopes $\delta^{13}C$ and $\delta^{15}N$ as diet proxies).
3. **Test correlations**: run phylogenetic comparative analyses of trait–environment association.
4. **Estimate diversification dynamics**: use LTT plots, $\gamma$, birth–death models, and diversity-dependent models.
5. **Test selection and performance**: use field selection studies, common-garden experiments, and biomechanical assays.
6. **Study the genomic basis**: use whole-genome resequencing, genome-wide association or QTL mapping, scans for selection, and introgression tests such as ABBA–BABA.
7. **Test reproductive isolation**: mate choice trials, hybrid fitness assays, and measurement of gene flow.

### Contrasts With Related Concepts

- **Non-adaptive radiation**: lineages diversify mainly through geographic isolation with little ecological divergence (Rundell & Price, 2009). Some land snail and salamander radiations are commonly cited examples.
- **Evolutionary radiation (general)**: any rapid increase in lineage number, with no requirement for ecological divergence.
- **Convergent evolution**: independent evolution of similar traits in unrelated lineages. It can occur within a radiation (ecomorphs) or between radiations (marsupial and placental carnivores).
- **Ecological release**: expansion of a species' niche in the absence of competitors. It is often a first step in radiation.
- **Species flock**: a monophyletic group of closely related, ecologically diverse species in a confined area, such as a lake.

### Limits, Collapse, and Conservation

Radiations are neither endless nor irreversible.

- **Ecological limits**: as niches fill, speciation slows and extinction can rise (Rabosky & Hurlbert, 2015).
- **Speciation reversal**: when environmental change weakens reproductive barriers, species can merge. Examples include eutrophication in Lake Victoria (Seehausen, 1997 onward) and the collapse of benthic–limnetic stickleback pairs in Enos Lake after crayfish introduction (Taylor et al., 2006).
- **Introduced species and disease**: Hawaiian honeycreepers have suffered extensive extinction, linked to habitat loss and to avian malaria and mosquito vectors at lower elevations. More than half of the known taxa are extinct [approximate].

Because radiations often occur in isolated, species-rich, and ecologically specialized communities, they are frequent conservation priorities.

### Common Misconceptions

1. **"Adaptive radiation only happens on islands."** Lakes, continents, and mountain ranges also host radiations.
2. **"Any rapid diversification is adaptive radiation."** Ecological divergence and trait utility are required.
3. **"Evolution is directed toward niches."** Selection acts on existing variation. There is no goal.
4. **"A key innovation always triggers radiation."** Ecological opportunity and other traits are usually also needed.
5. **"Radiations are always fast and short."** Duration and pace vary widely, and the "rapid" criterion is relative to background rates.
6. **"Similar-looking species are close relatives."** Convergent ecomorphs can be distantly related.

### Study Questions

1. How would you distinguish an adaptive radiation from a non-adaptive radiation using only a phylogeny, trait data, and geographic ranges?
2. Under what conditions does the model with $\sigma_\alpha < \sigma_K$ predict evolutionary branching, and what ecological interpretation does this have?
3. Why can incomplete taxon sampling produce a spuriously negative $\gamma$?
4. How does hybridization both facilitate and threaten adaptive radiation?

**Conclusion**

Adaptive radiation links ecology, genetics, and macroevolution. It begins with ecological opportunity and is driven by divergent selection, competition, and sexual selection, with ecological speciation producing many ecologically distinct species from one ancestor. It is diagnosed by common ancestry, phenotype–environment correlation, trait utility, and rapid speciation, and studied using phylogenetics, comparative methods, field and laboratory experiments, and genomics. Classic systems such as Darwin's finches, *Anolis* lizards, cichlids, and Hawaiian plants and spiders show both the generality of the process and its fragility.

**Related Topics**

- Ecological speciation and reproductive isolation
- Character displacement and niche partitioning
- Allopatric, parapatric, and sympatric speciation
- Key innovations and diversification-rate shifts
- Hybridization, introgression, and hybrid speciation
- Phylogenetic comparative methods and macroevolutionary models
- Island biogeography and species flocks
- Convergent evolution and ecomorphs
- Genomics of adaptation and speciation
- Experimental evolution in microbes
- Speciation reversal and conservation of radiations