## Mate Choice


### Overview and Definitions

**Mate choice** is any pattern of behavior, physiology, or morphology that causes an individual to mate non-randomly with respect to the phenotype or genotype of potential partners. It is the main mechanism of **intersexual selection**, the branch of sexual selection arising from one sex's preferences for traits in the other. The other branch, intrasexual selection, is competition within a sex for mates or fertilizations.

Three terms are often confused:

| Term | Definition | Measured by |
| --- | --- | --- |
| **Preference** | The sensory and psychological predispositions that bias mating toward certain phenotypes | The shape of the response function across a range of trait values |
| **Choosiness** | The effort an individual is prepared to invest in assessing potential mates, or its selectivity | Time or energy spent sampling, rejection rate, threshold stringency |
| **Mating bias** | The realized non-random mating outcome | Observed mating or paternity patterns |

Preference and choosiness are separate properties. An individual can have a strong preference (a steep response function) but be non-choosy because search is costly. Realized mating patterns also depend on male availability, male–male competition, and coercion, so an observed mating bias does not by itself demonstrate a preference.

Related concepts:

- **Female choice** is the commonest form because anisogamy (large, few eggs versus small, numerous sperm) usually makes females the sex that invests more per offspring. Male choice and mutual choice also occur.
- **Precopulatory choice** acts before mating (courtship, partner assessment). **Postcopulatory (cryptic) choice** acts after insemination (sperm storage, ejection, fertilization bias).
- **Signal** and **cue** differ. A signal is a trait that evolved because it conveys information to a receiver, and a cue is a trait that carries information without having evolved for that purpose.

### Historical Foundations

- **Darwin (1871)** proposed that females choose males on the basis of ornaments and displays, so that mating success affects evolution independently of survival. Many contemporaries rejected female choice, and it stayed controversial for about a century.
- **Fisher (1930)** proposed that a preference and the preferred trait can become genetically correlated and drive each other's exaggeration (runaway selection).
- **Zahavi (1975)** proposed the **handicap principle**: costly traits are reliable signals of quality because only high-quality individuals can bear the cost.
- **Lande (1981)** and **Kirkpatrick (1982)** built quantitative genetic and population genetic models showing how preferences and traits can coevolve.
- **Hamilton and Zuk (1982)** linked ornaments to heritable resistance to parasites.
- **Andersson (1982)** showed experimentally that tail length in the long-tailed widowbird affects male mating success.
- **Ryan (1990)** and colleagues developed the **sensory exploitation** view, in which preferences can predate the trait they favor.
- **Grafen (1990)** formalized the handicap principle as an evolutionarily stable strategy (ESS) model of honest signaling.
- **Holland and Rice (1998)** developed **chase-away selection**, in which male traits exploit female sensory biases at a cost to females.
- **Kokko et al. (2003)** unified models of preference evolution into a framework based on direct and indirect effects on offspring and on preference-trait genetic covariance.

### Conceptual Framework

#### Components of the Choice Process

```mermaid
flowchart TD
    A["Receiver encounters candidate or candidates"] --> B["Signal detection and sensory processing"]
    B --> C["Assessment of traits: ornaments, displays, resources, genotype cues"]
    C --> D{"Compare with preference function and acceptance threshold"}
    D -->|"Meets criteria"| E["Accept and mate"]
    D -->|"Below criteria"| F{"Is further search affordable?"}
    F -->|"Yes"| G["Continue sampling"]
    G --> B
    F -->|"No"| H["Settle for best available or abstain"]
    E --> I["Postcopulatory processes: sperm storage, ejection, fertilization bias"]
    H --> I
    I --> J["Offspring fitness and direct benefits feed back on preference evolution"]
```

#### Preference Function Shapes

A **preference function** relates trait value $x$ to the relative propensity to accept (or the strength of response to) a trait value. Its shape strongly affects the evolution of the trait.

| Shape | Description | Consequence for trait evolution |
| --- | --- | --- |
| **Open-ended (directional)** | Response increases monotonically with trait value | Favors continued exaggeration, limited by natural selection costs |
| **Peak (unimodal, stabilizing)** | Maximum response at an intermediate value, falling off on both sides | Favors the preferred value and maintains signal stereotypy (species recognition is a typical case) |
| **Closed or threshold** | Acceptance above a minimum value, flat beyond it | Weaker directional selection above the threshold |
| **Relative (comparative)** | Depends on the other candidates available, not on absolute trait value | Selection depends on the male trait distribution and sampling |

Preference functions can be characterized by their **peak** (most preferred value), **tolerance** (width), **strength** (steepness), and **responsiveness** (overall threshold of response). Open-ended and peak functions can coexist in the same animal for different traits.

### Why Choose? Benefits of Choosiness

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" height="480" font-family="Arial, Helvetica, sans-serif" font-size="14">
<rect x="0" y="0" width="800" height="480" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">Benefits and Origins of Mate Preferences (svg_diagram)</text>
<rect x="250" y="50" width="300" height="44" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="400" y="77" text-anchor="middle" fill="#111111">Why do preferences evolve?</text>
<rect x="20" y="130" width="240" height="56" rx="8" fill="#fff4e5" stroke="#333333" />
<text x="140" y="154" text-anchor="middle" fill="#111111">Direct benefits</text>
<text x="140" y="173" text-anchor="middle" fill="#111111">(own survival or fecundity)</text>
<rect x="280" y="130" width="240" height="56" rx="8" fill="#fff4e5" stroke="#333333" />
<text x="400" y="154" text-anchor="middle" fill="#111111">Indirect genetic benefits</text>
<text x="400" y="173" text-anchor="middle" fill="#111111">(offspring fitness)</text>
<rect x="540" y="130" width="240" height="56" rx="8" fill="#fff4e5" stroke="#333333" />
<text x="660" y="154" text-anchor="middle" fill="#111111">Non-benefit routes</text>
<text x="660" y="173" text-anchor="middle" fill="#111111">(sensory bias, conflict)</text>
<rect x="20" y="228" width="240" height="116" rx="8" fill="#e6f4ea" stroke="#333333" />
<text x="140" y="254" text-anchor="middle" fill="#111111">Territory and resources</text>
<text x="140" y="276" text-anchor="middle" fill="#111111">Parental care</text>
<text x="140" y="298" text-anchor="middle" fill="#111111">Nuptial gifts</text>
<text x="140" y="320" text-anchor="middle" fill="#111111">Fertilization, low disease risk</text>
<rect x="280" y="228" width="240" height="116" rx="8" fill="#e6f4ea" stroke="#333333" />
<text x="400" y="254" text-anchor="middle" fill="#111111">Good genes (viability)</text>
<text x="400" y="276" text-anchor="middle" fill="#111111">Compatible genes (MHC)</text>
<text x="400" y="298" text-anchor="middle" fill="#111111">Attractive sons (Fisher)</text>
<text x="400" y="320" text-anchor="middle" fill="#111111">Condition-dependent signals</text>
<rect x="540" y="228" width="240" height="116" rx="8" fill="#e6f4ea" stroke="#333333" />
<text x="660" y="254" text-anchor="middle" fill="#111111">Sensory exploitation</text>
<text x="660" y="276" text-anchor="middle" fill="#111111">Pre-existing biases</text>
<text x="660" y="298" text-anchor="middle" fill="#111111">Chase-away selection</text>
<text x="660" y="320" text-anchor="middle" fill="#111111">Bias without net benefit</text>
<rect x="150" y="390" width="500" height="56" rx="8" fill="#f3e8fd" stroke="#333333" />
<text x="400" y="414" text-anchor="middle" font-weight="bold" fill="#111111">Outcomes: preference evolution, trait exaggeration,</text>
<text x="400" y="433" text-anchor="middle" fill="#111111">mating isolation between populations</text>
<line x1="360" y1="94" x2="170" y2="128" stroke="#333333" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="400" y1="94" x2="400" y2="128" stroke="#333333" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="440" y1="94" x2="630" y2="128" stroke="#333333" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="140" y1="186" x2="140" y2="226" stroke="#333333" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="400" y1="186" x2="400" y2="226" stroke="#333333" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="660" y1="186" x2="660" y2="226" stroke="#333333" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="140" y1="344" x2="300" y2="388" stroke="#333333" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="400" y1="344" x2="400" y2="388" stroke="#333333" stroke-width="1.5" marker-end="url(#arw)" />
<line x1="660" y1="344" x2="500" y2="388" stroke="#333333" stroke-width="1.5" marker-end="url(#arw)" />
</svg>

#### Direct Benefits

Direct benefits raise the chooser's own survival or fecundity. They are the easiest to demonstrate and the least controversial.

- **Resources:** high-quality territories, nest sites, or food (dragonflies, many frogs, and many birds).
- **Parental care:** better paternal provisioning or nest defense (many birds, fishes with male care).
- **Nuptial gifts:** food items or secretions transferred at mating (some insects, such as scorpionflies and katydids).
- **Fertilization assurance:** choosing males with high sperm quality or quantity.
- **Reduced risk of disease or parasite transmission** from the mate.
- **Reduced harassment or mating costs.**

Preferences for direct benefits can evolve even when the male trait is not heritable, since the benefit accrues to the chooser regardless of offspring genotype.

#### Indirect (Genetic) Benefits

Indirect benefits raise the fitness of the chooser's offspring through the genes of the chosen mate. Three non-exclusive types are recognized.

- **Good genes** (viability or quality indicators): the chosen male's alleles raise offspring survival or condition.
- **Compatible genes:** the benefit depends on the combination of maternal and paternal genotypes, as in inbreeding avoidance or the major histocompatibility complex (MHC).
- **Attractive-son (Fisherian) benefits:** sons inherit the attractive trait, so daughters' choice increases the mating success of their sons.

An indirect-benefit advantage is bounded by heritabilities and genetic correlations (see the quantitative framework below), so it tends to be small per generation. Selection on preferences from indirect benefits is therefore weak compared with selection from direct benefits.

### Models of Preference Evolution

```mermaid
flowchart LR
    A["Genetic variation in preference and trait"] --> B["Choosy females mate with preferred males"]
    B --> C["Offspring inherit both alleles: preference-trait genetic covariance"]
    C --> D["Selection on the trait through mating advantage"]
    D --> E["Correlated increase in preference"]
    E --> B
    D --> F["Natural selection against costly trait"]
    F --> G["Equilibrium where sexual and natural selection balance"]
```

#### Fisher–Lande–Kirkpatrick (Runaway) Models

In **Fisherian runaway selection**, a female preference and a male trait become genetically correlated because choosy females produce offspring that carry both preference alleles and trait alleles. Selection on the male trait through mating success then drags the preference along as a correlated response.

In a simplified form of the quantitative genetic model by Lande (1981), for a male-limited trait $x$ and a female-limited preference $p$ with additive genetic variance $G_{xx}$ for the trait and genetic covariance $G_{px}$ between preference and trait:

$$\Delta\bar{x}\approx\tfrac{1}{2}G_{xx}\beta_x,\qquad \Delta\bar{p}\approx\tfrac{1}{2}G_{px}\beta_x$$

Here $\beta_x$ is the total selection gradient on the male trait, the sum of a sexual component from female choice and a natural selection component from costs of the trait. The factor $\tfrac{1}{2}$ reflects that selection acts on only one sex while genes are transmitted through both [approximate form; the full model contains additional terms].

Key properties:

- **Preferences have no direct fitness effect in the baseline model**, so they evolve only as a correlated response to selection on the trait.
- The trait equilibrates where sexual selection and natural selection balance, so that $\beta_x=0$.
- With no cost to the preference, there is a **line of equilibria** rather than a single point, so the outcome can depend on initial conditions and drift. Whether the line is stable depends on the genetic parameters and the strength of natural selection.
- **Costly preferences** (reduced survival or fecundity for choosers) can prevent the runaway, because direct selection pushes preferences back. Models by Pomiankowski, Iwasa, and Nee (1991) show that mutation biased toward reduced male trait size, combined with condition dependence, can maintain preferences even when they are costly.
- Fisherian dynamics need no information content in the trait. A trait can be arbitrary with respect to quality.

#### Good-Genes, Handicap, and Condition-Dependent Models

The **handicap principle** states that a signal can be honest because it is costly in a way that matters more to low-quality individuals. In Grafen's (1990) strategic model, honesty is maintained when the marginal cost of signaling is lower for higher-quality signalers, so the signal–quality relationship is stable.

**Condition dependence** is the empirical expression of this idea. Ornament size depends on the individual's overall condition, which depends on nutrition, parasite load, and genetic quality. **Genic capture** (Rowe and Houle 1996) proposes that because condition integrates variation at a large number of loci, condition-dependent traits "capture" much of the genome's additive genetic variance and so maintain heritable variation in the face of strong directional selection.

This addresses the **lek paradox**, the question of why additive genetic variance in male quality persists when females consistently choose the same males (Kirkpatrick and Ryan 1991). Candidate resolutions include genic capture, recurrent mutation, environmental heterogeneity, and host–parasite coevolution.

The quantitative genetic expectation for the indirect benefit is bounded by heritability. If $S_q$ is the selection differential on the underlying quality $q$ among chosen sires and $h_q^2$ is its heritability:

$$\Delta q_{\text{offspring}}=\tfrac{1}{2}\,h_q^2\,S_q,\qquad S_q=\beta_{q|x}\,S_x$$

where $\beta_{q|x}$ is the regression of quality on the ornament and $S_x$ is the selection differential on the ornament. The factor $\tfrac{1}{2}$ reflects that only the sire's half of the offspring genome is influenced by the choice. A weak ornament–quality relationship or low heritability yields a small benefit.

#### Parasite-Mediated Models

The **Hamilton–Zuk hypothesis** proposes that host–parasite coevolution continually generates heritable variation in resistance, and that ornaments indicate resistance because parasites reduce ornament expression. It predicts negative associations between parasite load and ornament expression and heritability of resistance. Tests across species have given mixed results [Inference: effect sizes vary substantially among taxa and methods].

#### Genetic Compatibility Models

Under compatible-genes models, the best mate depends on the chooser's own genotype.

- **MHC-based choice:** MHC genes encode molecules involved in pathogen recognition. Mating that yields offspring with an intermediate or complementary MHC diversity is proposed to improve immune function. Evidence from laboratory studies includes mice and three-spined sticklebacks, where females preferentially mate with males that would give offspring an intermediate number of MHC alleles. Evidence in humans is contested, and a genome-wide study found no clear MHC-dependent mate choice [Inference: findings differ among studies].
- **Inbreeding avoidance:** preferences against close relatives, mediated by kin recognition, olfactory cues, or familiarity.

#### Sensory Bias and Pre-existing Preference Models

**Sensory exploitation** (or sensory bias) proposes that a preference may arise for reasons other than mate choice, such as foraging, predator avoidance, or sensory system tuning, and males subsequently evolve traits that exploit it. The preference then predates the trait.

- In the túngara frog (*Physalaemus pustulosus*), females prefer calls that include a "chuck" added to a whine. In a related species, *P. coloradorum*, whose males do not produce chucks, females preferred conspecific calls to which a synthetic chuck had been added.
- In platyfish (*Xiphophorus maculatus*), which lack swords, females preferred conspecific males with an artificially attached sword over unmodified males.

These results indicate pre-existing biases but do not by themselves identify their origin. Alternative explanations (for example, loss of a trait in the species that lacks it) are difficult to exclude, and conclusions rely on phylogenetic reconstructions [Inference].

#### Sexual Conflict and Chase-Away Selection

Under **chase-away selection** (Holland and Rice 1998), a male trait exploits a female sensory bias to increase mating rate beyond the female's optimum. Females then evolve resistance (reduced responsiveness), and males evolve more exaggerated traits, producing antagonistic coevolution. In this model, preference evolution is driven by costs of mating rather than by benefits of choice. Distinguishing it from Fisherian and good-genes processes requires evidence that mating with preferred males reduces female fitness.

#### Model Comparison

| Model | Main benefit type | Predicts ornament–offspring fitness link | Typical test |
| --- | --- | --- | --- |
| Direct benefits | Chooser's own fecundity or survival | Not required | Does male trait predict resource or care quality? |
| Fisherian runaway | Attractive sons | Offspring mating success only | Paternal ornament versus son attractiveness |
| Good genes / handicap | Offspring viability | Yes | Paternal ornament versus offspring survival in common environments |
| Hamilton–Zuk | Parasite resistance | Yes, for resistance | Heritability of resistance, ornament–parasite correlation |
| Compatible genes | Genotype-dependent offspring fitness | Depends on pairing | Offspring fitness by parental genotype combination |
| Sensory bias | None required for origin | Not required | Phylogenetic tests, preferences for novel traits |
| Chase-away | Negative for choosers | No | Fitness costs of mating with preferred males |

The models are not mutually exclusive. The same trait can be favored by several processes at once, and their relative contributions are difficult to partition.

### Quantitative Framework

#### Preference and Mating Probability

For a female with preference function $w(x)$ encountering $N$ males with trait values $x_1,\ldots,x_N$, the relative-preference probability of mating with male $i$ is:

$$P_i=\frac{w(x_i)}{\sum_{j=1}^{N}w(x_j)}$$

Two common functional forms are:

$$w(x)=\exp\left(-\frac{(x-\mu_p)^2}{2\omega^2}\right)\quad\text{(peak preference)}$$



$$w(x)=e^{\alpha x}\quad\text{(open-ended preference)}$$

Here $\mu_p$ is the most preferred trait value, $\omega$ is the tolerance (width of the preference), and $\alpha$ is the strength of the open-ended preference.

The resulting **sexual selection differential** on the trait is:

$$S=\sum_{i=1}^{N}P_i\,x_i-\bar{x}$$

An open-ended preference gives $S>0$ for a trait distribution below its maximum, while a peak preference at the population mean gives $S\approx 0$ for a symmetric distribution, so it exerts stabilizing selection.

#### Fitness Accounting for the Chooser

$$W_{\text{chooser}}=W_0+B_{\text{direct}}+B_{\text{indirect}}-C_{\text{search}}-C_{\text{preference}}$$

Choosiness is favored when the marginal benefit of greater selectivity exceeds its marginal cost. The costs include time, energy, increased predation or parasite exposure while searching, and missed mating opportunities.

#### Repeatability of Preference

Preference consistency within individuals is measured as repeatability:

$$R=\frac{V_{\text{among}}}{V_{\text{among}}+V_{\text{within}}}$$

where $V_{\text{among}}$ is the variance among individuals and $V_{\text{within}}$ is the variance within individuals across repeated trials. A high $R$ indicates stable individual preferences, which are a prerequisite for heritable variation in preference.

### Mate Sampling and Search Strategies

Because information about potential mates must be gathered, search rules affect the strength of selection on male traits.

| Strategy | Rule | Notes |
| --- | --- | --- |
| **Random mating** | Accept the first encountered | No selection from choice |
| **Fixed threshold** | Accept the first male whose quality exceeds a threshold | Sampling effort varies with threshold stringency |
| **Best-of-$n$** | Sample $n$ males, then choose the best | Requires comparison and memory |
| **Sequential (reservation value) search** | Accept the first male above an optimal threshold set by search costs | Based on search theory |
| **Comparative sampling with recall** | Return to previously sampled males | Requires memory, but is more efficient |
| **Mate-choice copying** | Use the choices of other females as information | A social information strategy |

For best-of-$n$, the expected quality of the best of $n$ males drawn from a standard normal distribution is:

$$E[Z_{(n)}]=\int_{-\infty}^{\infty}n\,z\,\phi(z)\,\Phi(z)^{n-1}\,dz$$

where $\phi$ and $\Phi$ are the standard normal density and cumulative distribution function. With a per-male sampling cost $c$ (in quality units), the net gain is:

$$G(n)=\sigma\,E[Z_{(n)}]-c\,(n-1)$$

and the optimal sample size $n^*$ maximizes $G(n)$. The marginal benefit diminishes with $n$, so even modest sampling costs limit the optimal number of males assessed.

For sequential search with fixed per-male cost $c$ and quality density $f$, the optimal acceptance threshold $t^*$ (assuming infinite horizon and no recall) satisfies:

$$\int_{t^*}^{\infty}(x-t^*)\,f(x)\,dx=c$$

so a female should accept a male once his quality exceeds the point where the expected improvement from one more sample equals the cost of sampling. Real animals face finite time windows, imperfect information, and variable costs, so empirical tests of which rule is used are difficult [Inference].

### Signals and Cues

#### Honest Signaling

A signal is expected to remain informative if it is costly to produce, costly to maintain, or otherwise constrained so that low-quality individuals cannot fake it.

- **Index signals** are physically constrained to correlate with quality (for example, body size indicated by the pitch of a call that depends on body size).
- **Handicap signals** carry differential costs.
- **Conventional signals** rely on social costs such as retaliation.

#### Multiple Ornaments and Multimodal Signals

Males often display several traits simultaneously, such as color, song, and behavior. Hypotheses for multiple signals include the following (after Møller and Pomiankowski 1993):

- **Redundant signal:** several signals provide partly overlapping information about the same quality, which improves accuracy.
- **Multiple messages:** different signals convey different aspects of quality (for example, current condition versus long-term genetic quality).
- **Unreliable signal:** some traits carry little information and persist for other reasons, such as sensory bias.

Multimodal signals (visual, acoustic, chemical, and tactile) can improve detection in variable environments and allow assessment of multiple aspects of quality.

#### Signal Environment and Sensory Drive

The efficacy of signals depends on the environment. **Sensory drive** is the idea that signal, receiver sensory system, and habitat coevolve: the light environment, background noise, or chemical conditions influence which signals are detectable and therefore which are favored.

### Variation in Mate Choice

Mate choice is not fixed for a species. Preferences vary among individuals, populations, and contexts.

- **Genetic variation in preference.** Preferences are heritable in some species, as shown by artificial selection and quantitative genetic studies (see case studies).
- **Condition and age.** Females in poor condition or with high time costs may be less choosy. Preferences can also change with age or experience.
- **Mating status and reproductive state.** Receptivity, hormonal state, and prior mating all alter selectivity.
- **Social and environmental context.** Population density, the operational sex ratio (OSR, the ratio of sexually receptive males to receptive females at a given time), predation risk, and the quality of available males all affect choosiness.
- **Learning and experience.** **Sexual imprinting** is the formation of mate preferences by exposure to parents or other individuals early in life, as in many birds. It can produce assortative mating and contribute to divergence.
- **Mate-choice copying.** Females may increase their preference for males they observe being chosen by other females. It has been demonstrated experimentally in guppies, Japanese quail, and *Drosophila*, and it can generate rapid, non-genetic transmission of preferences.
- **Assortative and disassortative mating.** **Assortative mating** means mating between similar phenotypes more often than expected by chance (for example, body size or color), and **disassortative mating** means mating between dissimilar types (as proposed for MHC genotypes).
- **Individual consistency.** Repeatability of preference is often significant but moderate, and measurement conditions influence estimates [Inference: values vary among studies].

### Male Mate Choice and Mutual Mate Choice

Male choosiness is favored when males invest heavily in each mating (large ejaculates, nuptial gifts, parental care), when mating opportunities are limited by time or energy, or when female quality varies substantially (for example, in fecundity).

- In **sex-role-reversed** species, such as some pipefishes (for example, *Syngnathus typhle*), males brood the young, females compete and display, and males are choosy.
- In some insects such as katydids and Mormon crickets, nutrient-limited females compete for males that provide nuptial gifts, which reverses typical roles under some conditions.
- **Mutual mate choice** occurs in species with biparental care and similar investment, such as many seabirds and penguins, where both sexes display and assess.

Theory links the OSR, parental investment, and choosiness, but the relationship is not straightforward, since the effect of OSR on choosiness depends on mating-time costs and on how many mates the choosing sex can obtain [Inference].

### Cryptic Female Choice

**Cryptic female choice** is the biasing of paternity by female processes that occur after copulation begins (Eberhard 1996). Mechanisms include selective sperm storage, sperm ejection, selective ovulation or oviposition, and variation in female reproductive tract physiology.

**Example:** Sperm ejection in red junglefowl

Female feral fowl (*Gallus gallus*) have been shown to eject the sperm of subordinate males more often after copulation, so paternity is biased toward dominant males even when subordinates mate with the female (Pizzari and Birkhead 2000).

Cryptic choice is difficult to distinguish from sperm competition outcomes without experiments that manipulate sperm numbers, mating order, and female condition. Cryptic choice and male–male sperm competition often interact.

### Costs of Choosiness

Costs reduce the strength of selection on preferences and constrain preference evolution.

- **Search costs:** time and energy used to find and assess males, and delayed reproduction.
- **Predation risk:** visiting leks or moving between males can expose females to predators. In guppies (*Poecilia reticulata*), females in some contexts shift choosiness with predation risk [Inference: effects vary by population].
- **Missed mating opportunities:** a choosy female may fail to mate before the breeding window closes.
- **Cognitive and sensory costs:** discrimination requires neural and sensory processing.
- **Costs of mating with preferred males:** harassment, sexually transmitted disease, or toxic seminal effects (relevant for chase-away selection).

The magnitude of these costs relative to the benefits determines the equilibrium level of choosiness.

### Empirical Case Studies

**Example:** Long-tailed widowbird tails

Male long-tailed widowbirds (*Euplectes progne*) have very long tails. In a classic experiment (Andersson 1982), tails were shortened or lengthened by cutting and gluing. Males with elongated tails attracted more nests to their territories than controls, while shortening did not reduce nest number. The study indicates female preference for long tails and, depending on interpretation, a limit to natural selection costs in that population.

**Example:** Peafowl train and eyespots

Peahens (*Pavo cristatus*) in a captive study preferred males with more eyespots in the train, and offspring of more ornamented males showed higher growth and survival (Petrie 1994), which was interpreted as a good-genes effect. A later field study of a different feral population found no consistent female preference for eyespot number, which illustrates that preferences and benefits may be context- or population-dependent.

**Example:** Gray treefrog call duration

In the gray treefrog (*Hyla versicolor*), females prefer calls of longer duration. In an experimental breeding design, offspring sired by long-calling males had higher larval growth and survival than offspring of short-calling males (Welch et al. 1998), which supports an indirect benefit under controlled conditions.

**Example:** Stalk-eyed fly eye span and correlated response

In the stalk-eyed fly *Teleopsis dalmanni* (formerly *Cyrtodiopsis dalmanni*), females prefer males with wider eye span. Artificial selection on male eye span in lines produced correlated changes in female preference (Wilkinson and Reillo 1994), consistent with genetic covariance between preference and trait as predicted by Fisherian models.

**Example:** Guppy coloration

Female guppies often prefer males with more orange carotenoid coloration, though preferences vary among populations. Selection experiments on female preference have shown correlated changes in male coloration, consistent with genetic covariance between preference and trait. Male coloration also varies with predation, so sexual selection and natural selection act in opposition.

**Example:** MHC and mate choice in three-spined sticklebacks

Laboratory choice tests in the three-spined stickleback (*Gasterosteus aculeatus*) indicate that females prefer males that would produce offspring with an intermediate number of MHC alleles. This is interpreted as an optimum for immune defense that balances variety against the loss of useful receptor types [Inference: the mechanisms are still debated].

**Example:** Cichlid color preferences and speciation

In Lake Victoria cichlids of the genus *Pundamilia*, red-type and blue-type males differ in color, and females tend to prefer males of their own color type. Light environment differences are associated with variation in female visual sensitivity, which is consistent with a sensory drive contribution to divergence. Males and females in turbid water show weaker color-based assortment, and hybridization can occur [Inference: the relative role of drive versus other processes remains debated].

**Example:** Human mate preferences

Humans show assortative mating for several traits, such as height, education, and age, and stated preferences vary with culture and context. Reports of MHC-dependent choice from body odor ratings are contested, and a genome-wide analysis found no clear MHC-based mate choice. Evolutionary interpretations of human preferences are heavily debated, and results from stated preferences may not match actual mating behavior [Inference].

### Mate Choice and Speciation

Divergence in preferences and traits between populations can create **prezygotic isolation**.

- **Sexual selection and speciation:** divergence in preference–trait combinations can arise by Fisherian processes, sensory drive, or drift, and population-specific preferences reduce gene flow.
- **Reinforcement:** where partly isolated populations meet and hybrids are less fit, selection can strengthen preferences for conspecifics.
- **Species recognition:** peak preferences for the conspecific signal help avoid costly hybridization.
- **Sexual imprinting** and learned preferences can speed divergence and maintain isolation.
- **Examples:** Lake cichlid radiations, *Heliconius* butterflies (wing-pattern-based assortative mating), crickets and frogs (song divergence), and Darwin's finches (song and beak shape).

The speed and generality of speciation by mate choice are active research areas, and the relative contributions of ecological and sexual selection are difficult to separate.

### Methods in Mate Choice Research

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Dichotomous (two-choice) test** | A chooser selects between two stimuli (live males, models, or playbacks) | Direct comparison, easy to control | Ignores sampling dynamics and the effect of the choice context |
| **No-choice (single-stimulus) test** | Response to one stimulus at a time, measured as latency or response strength | Maps preference functions | Response depends on motivation and may differ from choice among options |
| **Playback experiments** | Manipulated acoustic stimuli | Isolates signal features | Playback may lack multimodal cues |
| **Model and video presentations** | Artificial or recorded visual stimuli | Controls specific traits | Limited realism |
| **Phenotype manipulation** | Altering ornaments (for example, tail trimming, color painting) | Tests causality | Manipulation may have side effects |
| **Free-mating arenas and field observations** | Choice in more natural contexts | Realistic | Hard to separate preference from competition and constraints |
| **Paternity analysis (microsatellites, SNPs)** | Genetic parentage of offspring | Measures realized outcome, including postcopulatory effects | Cannot distinguish choice from competition without additional experiments |
| **Quantitative genetic designs** | Breeding, selection lines, and half-sib designs | Estimates heritability and genetic covariance | Labor-intensive, requires large samples |

Good practice includes randomizing stimuli and presentation order, replicating stimulus individuals to avoid pseudoreplication, testing repeatability, and reporting both preference strength and choosiness. Mixed-effects models with chooser identity as a random effect are standard for repeated-measures data.

### Computational Examples

**Example:** Optimal number of males to sample (best-of-$n$)

```python
import math
import numpy as np

def expected_max(n, lo=-8.0, hi=8.0, steps=16001):
    """E[max of n standard normal draws], by numerical integration."""
    if n == 1:
        return 0.0
    z = np.linspace(lo, hi, steps)
    phi = np.exp(-0.5 * z**2) / math.sqrt(2 * math.pi)
    Phi = 0.5 * (1 + np.vectorize(math.erf)(z / math.sqrt(2)))
    integrand = n * z * phi * Phi ** (n - 1)
    return np.trapz(integrand, z)

cost = 0.15  # cost per additional male sampled, in SD units of male quality

best_n, best_net = 1, 0.0
for n in range(1, 11):
    net = expected_max(n) - cost * (n - 1)
    if net > best_net:
        best_n, best_net = n, net
    if 2 <= n <= 8:
        print(f"n={n}: E[max]={expected_max(n):.3f}, net={net:.3f}")

print(f"Optimal n = {best_n} (net gain {best_net:.3f})")
```

**Output:**



```
n=2: E[max]=0.564, net=0.414
n=3: E[max]=0.846, net=0.546
n=4: E[max]=1.029, net=0.579
n=5: E[max]=1.163, net=0.563
n=6: E[max]=1.267, net=0.517
n=7: E[max]=1.352, net=0.452
n=8: E[max]=1.424, net=0.374
Optimal n = 4 (net gain 0.579)
```

Final decimals may differ slightly across numerical library versions (for example, `np.trapz` is renamed `np.trapezoid` in recent NumPy versions). The model assumes normally distributed quality, perfect assessment, and a constant per-male cost.

**Example:** Open-ended versus peak preference and the sexual selection differential

```python
import numpy as np

traits = np.array([-1.0, 0.0, 1.0, 2.0])   # male trait values
mean_trait = traits.mean()                  # 0.5

def mating_probs(weights):
    return weights / weights.sum()

# Open-ended preference: w(x) = exp(alpha * x), alpha = 1
p_open = mating_probs(np.exp(1.0 * traits))

# Peak preference: Gaussian with mu = 0, omega = 1
p_peak = mating_probs(np.exp(-(traits - 0.0) ** 2 / (2 * 1.0 ** 2)))

S_open = (p_open * traits).sum() - mean_trait
S_peak = (p_peak * traits).sum() - mean_trait

print("open-ended:", np.round(p_open, 3))
print("peak      :", np.round(p_peak, 3))
print(f"S_open = {S_open:+.3f}, S_peak = {S_peak:+.3f}")
```

**Output:**



```
open-ended: [0.032 0.087 0.237 0.644]
peak      : [0.258 0.426 0.258 0.058]
S_open = +0.993, S_peak = -0.385
```

The open-ended preference concentrates matings on the largest trait values and produces strong positive directional selection. The peak preference centered at 0 favors intermediate males and shifts the mean trait of mated males below the population mean. Real analyses estimate $w(x)$ from choice data rather than assuming a form.

### Common Misconceptions

- **"Mate choice is always by females."** Male choice and mutual choice occur when male investment is high or female quality varies.
- **"A preference is the same as a mating outcome."** Observed mating patterns can reflect male competition, coercion, or limited availability rather than preference.
- **"Ornaments always signal good genes."** Ornaments can be arbitrary (Fisherian), exploit sensory biases, or signal direct benefits. Meta-analyses find, on average, small positive links between ornament expression and offspring viability, and results vary among systems [Inference].
- **"Choosiness and preference are the same thing."** Preference concerns which traits are favored, and choosiness concerns how selective an individual is.
- **"Honest signals must be costly in the same way for everyone."** Honesty requires differential costs or constraints, not equal costs.
- **"Mate choice ends at copulation."** Postcopulatory processes can bias paternity.
- **"Sexual selection by choice always produces runaway exaggeration."** Costs, natural selection, and weak genetic covariance often prevent it, and equilibria are common.
- **"Preferences are fixed species traits."** They vary with condition, experience, social context, and genotype.

### Limitations and Open Questions

- Separating direct benefits, indirect benefits, sensory bias, and conflict in a given system is difficult. They can act together, and experiments that isolate one are hard to design.
- The size and generality of indirect benefits are debated. The expected benefit per generation is small, and direct benefits and other costs can outweigh it.
- Estimating genetic covariance between preference and trait requires large breeding designs, and few systems have such estimates.
- How preferences are encoded neurally, and how sensory processing shapes preference functions, is incompletely understood.
- The role of social learning and cultural transmission of preferences in evolution is an active area.
- The contribution of mate choice to speciation relative to ecological divergence varies among taxa and is difficult to quantify.
- Preference and choosiness measured in the laboratory may not predict behavior in natural conditions, and conclusions may vary with population, environment, and methodology.

**Key Points**

- Mate choice is non-random mating based on partner traits and is the core of intersexual selection. Preference (which traits), choosiness (how selective), and realized mating bias (what happens) are distinct concepts.
- Preferences can evolve through direct benefits, indirect genetic benefits (good genes, compatible genes, attractive sons), sensory biases, and sexual conflict.
- The Fisher–Lande–Kirkpatrick framework explains how preferences and traits become genetically correlated and can coevolve, with natural selection costs setting equilibria.
- Honest signaling requires differential costs or constraints, and condition dependence and genic capture help maintain genetic variance (the lek paradox).
- Preference function shape (open-ended, peak, relative) and search strategy (best-of-$n$, threshold, sequential) determine how strongly choice selects on male traits.
- Choosiness is limited by search, predation, and opportunity costs, and it varies with condition, experience, context, and genotype.
- Postcopulatory (cryptic) choice and male choice extend the concept beyond precopulatory female choice.
- Divergent preferences can generate prezygotic isolation and contribute to speciation.

**Related Topics**

- Intrasexual selection and male–male competition
- Sexual dimorphism and the evolution of ornaments and weapons
- Parental investment, Bateman's principle, and the operational sex ratio
- Handicap principle and honest signaling theory
- Sensory ecology and sensory drive
- Sexual conflict and antagonistic coevolution
- Cryptic female choice and sperm competition
- Mate-choice copying and social learning
- Sexual imprinting and assortative mating
- MHC and the genetics of immune-based mate choice
- Reinforcement and speciation by sexual selection
- Lek paradox and maintenance of genetic variance