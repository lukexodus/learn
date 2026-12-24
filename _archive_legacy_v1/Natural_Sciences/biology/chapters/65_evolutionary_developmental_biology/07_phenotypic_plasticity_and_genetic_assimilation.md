## Phenotypic Plasticity and Genetic Assimilation


### Overview

**Phenotypic plasticity** is the ability of a single genotype to produce different phenotypes in response to different environmental conditions. **Genetic assimilation** is the evolutionary process by which a phenotype that was originally produced only in response to an environmental stimulus becomes genetically encoded and is expressed even in the absence of that stimulus. Together, these concepts address a central question in evolutionary developmental biology: how the environment, development, and genes interact in generating and stabilizing new phenotypes.

The concepts have a long history:

| Year | Contributor | Contribution |
| --- | --- | --- |
| 1909 | Richard Woltereck | Introduced the term "Reaktionsnorm" (norm of reaction) after studies of *Daphnia* |
| 1942 | C. H. Waddington | Coined "canalization" and, later, "genetic assimilation" |
| 1953 | Waddington | Published experiments on genetic assimilation of the crossveinless phenotype in *Drosophila* |
| 1953 | Schmalhausen | Proposed "stabilizing selection" and related mechanisms of the transformation of modifications into hereditary traits |
| 1896 | J. M. Baldwin, Morgan, Osborn | Proposed the "organic selection" idea (Baldwin effect) |
| 2003 | Mary Jane West-Eberhard | *Developmental Plasticity and Evolution*, articulating the plasticity-first hypothesis and genetic accommodation |

**Key Points**

- Plasticity is a **property of a genotype** (a norm of reaction), not merely of an individual, and it is itself a heritable, evolvable trait.
- Not all plasticity is adaptive: some environmentally induced variation is **non-adaptive** or **maladaptive** (for example, developmental disruption by toxins).
- **Genetic assimilation** requires selection on a threshold or norm of reaction; it does not imply Lamarckian inheritance of acquired characters.
- The **plasticity-first hypothesis** proposes that novel phenotypes often first appear as environmentally induced variants and are later refined genetically. The frequency of this route relative to mutation-first evolution is debated.

---

### Foundational Concepts

#### Definitions

| Term | Meaning |
| --- | --- |
| **Phenotypic plasticity** | Capacity of one genotype to express different phenotypes in different environments |
| **Reaction norm** | The function (graph) relating phenotype to environment for a genotype |
| **Developmental plasticity** | Plasticity that occurs during development and may be irreversible (for example, polyphenism) |
| **Phenotypic flexibility** | Reversible, often physiological or behavioral plasticity within an individual's lifetime |
| **Polyphenism** | Discrete alternative phenotypes produced by one genotype (for example, castes, seasonal morphs) |
| **Continuous plasticity** | Graded phenotypic response along an environmental gradient |
| **Canalization** | Robustness of a phenotype to genetic or environmental perturbation (Waddington) |
| **Decanalization** | Loss of buffering so that cryptic variation is expressed |
| **Cryptic genetic variation (CGV)** | Genetic variation that has little or no effect on the phenotype under standard conditions but is expressed under altered conditions |
| **Genetic accommodation** | Evolutionary adjustment of the regulation and form of a plastic trait through selection on genetic variation (West-Eberhard) |
| **Genetic assimilation** | A special case of genetic accommodation in which the environmentally induced trait becomes constitutively expressed (loss of environmental dependence) |
| **Genetic compensation / genetic accommodation (broader sense)** | Selection changes the threshold, magnitude, or environmental sensitivity of a response |
| **Baldwin effect** | Learned or plastic behavior guides selection, leading to genetic fixation of an initially acquired trait |
| **Phenotypic accommodation** | Adjustment of the phenotype (without genetic change) to a novel input through the flexibility of developmental systems |

#### Reaction Norms

A reaction norm describes phenotype $P$ as a function of environment $E$ for a given genotype $G$:

$$P = f_G(E)$$

For a linear reaction norm with intercept $a_G$ and slope $b_G$:

$$P = a_G + b_G\,E$$

The slope $b_G$ quantifies plasticity: $b_G = 0$ indicates no plasticity (a flat reaction norm), and larger $|b_G|$ indicates greater plasticity. Genetic variation for $b_G$ (a genotype-by-environment interaction, $G \times E$) is the raw material for the evolution of plasticity.

#### Partitioning Phenotypic Variance

Phenotypic variance can be partitioned into genetic, environmental, and interaction components:

$$V_P = V_G + V_E + V_{G \times E} + V_{\varepsilon}$$

where $V_G$ is genetic variance, $V_E$ is variance attributable to environmental differences, $V_{G\times E}$ is the genotype-by-environment interaction variance, and $V_{\varepsilon}$ is residual (developmental noise) variance. Significant $V_{G\times E}$ indicates that genotypes differ in their reaction norms, which is a prerequisite for the evolution of plasticity by natural selection.

#### Types of Reaction Norm Patterns

| Pattern | Description |
| --- | --- |
| **Flat, parallel** | No plasticity, or plasticity without G×E |
| **Parallel, sloped** | Plasticity, no G×E (all genotypes respond equally) |
| **Non-parallel** | G×E present; genotypes differ in plasticity |
| **Crossing** | Rank order of genotypes changes across environments; supports local adaptation and the maintenance of variation |

---

### Adaptive and Non-Adaptive Plasticity

| Category | Definition | Example |
| --- | --- | --- |
| **Adaptive plasticity** | The plastic response increases fitness in the inducing environment | Inducible defenses (for example, *Daphnia* helmets induced by predator cues) |
| **Non-adaptive plasticity** | Response is a byproduct of the environmental effect and has neutral fitness consequences | Some stress-induced size reductions |
| **Maladaptive plasticity** | Response reduces fitness | Developmental abnormalities from teratogens |
| **Costs of plasticity** | Fitness costs of maintaining the sensory and regulatory machinery, production costs, and genetic costs | Proposed as constraints on the evolution of plasticity |
| **Limits of plasticity** | Inability to produce an optimal phenotype (information reliability, lag time, developmental range) | Errors when cues are unreliable |

Conditions favoring the evolution of adaptive plasticity include:

- **Environmental heterogeneity** at spatial or temporal scales experienced by the organism within its lifetime or across generations.
- **Reliable cues** that predict the future selective environment.
- **Different phenotypes favored in different environments** (a fitness tradeoff).
- **Costs of plasticity that are low enough** relative to the benefit.
- **Sufficient genetic variation** for the response.

A classical theoretical prediction (for example, from Levins, Via and Lande) is that plasticity is favored over fixed specialization when environmental variation is substantial and cues are reliable, and that fixed (canalized) phenotypes are favored when environments are stable. [Inference] Empirical tests of these predictions are mixed, and many populations show plasticity patterns that do not correspond to simple optimal-plasticity models.

---

### Mechanisms of Plasticity

#### Molecular and Developmental Bases

| Mechanism | Description | Example |
| --- | --- | --- |
| **Signal transduction and hormones** | Environmental cues are transduced by endocrine signals that shift developmental trajectories | Juvenile hormone and ecdysone in insect polyphenism; thyroid hormone in amphibian metamorphosis timing |
| **Gene regulatory switches** | Threshold-dependent regulatory networks convert continuous cues into discrete morphs | Bistable circuits underlying caste differentiation |
| **Epigenetic modifications** | DNA methylation, histone modifications, and non-coding RNAs mediate environmentally induced expression states | Caste determination in honeybees (DNA methylation and nutrition) |
| **Nutrient-sensing pathways** | Insulin/IGF and TOR signaling link nutrition to growth and morphology | Beetle horn size; queen vs. worker development |
| **Thermosensory and photoperiod pathways** | Temperature and day length modulate developmental timing and morph choice | Seasonal wing patterns in *Bicyclus*; photoperiodic diapause |
| **Chemical cues and receptors** | Kairomones from predators induce defenses | Inducible defenses in *Daphnia*, rotifers, and tadpoles |
| **Mechanical and physical inputs** | Load, strain, or use guides tissue remodeling | Bone remodeling under load; muscle hypertrophy |
| **Behavioral flexibility** | Learning and behavior provide rapid, reversible responses | Diet or habitat shifts expose new selection pressures |

#### Developmental Buffering and Cryptic Variation

**Canalization** (Waddington) refers to the robustness of developmental outcomes. It can be visualized as an **epigenetic landscape** in which a ball (a cell or developing system) rolls down valleys (developmental pathways). Steep valley walls represent strong buffering.

Buffering mechanisms include:

- **Molecular chaperones** (notably Hsp90), which help fold and stabilize signaling proteins, buffering the effects of mutations.
- **Gene duplication and redundancy** (shadow enhancers, paralogs).
- **Network robustness** (feedback loops, canalizing functions in regulatory logic).
- **microRNAs**, which can dampen noise in gene expression.

When buffering is compromised (by stress, mutation of a buffering gene, or extreme environments), **cryptic genetic variation** can be released and expressed, exposing variation to selection.

**Example: Hsp90 and Cryptic Variation**

Rutherford and Lindquist (1998) showed that reduced Hsp90 function (by mutation or inhibitor) in *Drosophila* produced a range of morphological abnormalities that varied by genetic background and could be selected to become independent of the Hsp90 perturbation. Related work in *Arabidopsis*, yeast, and other organisms found that Hsp90 inhibition reveals cryptic variation. [Inference] The proposed interpretation that Hsp90 is an evolutionary "capacitor" is supported by several studies, but the size of its role in natural evolution, relative to other buffering systems, is debated and may vary by taxon.

---

### Genetic Assimilation

#### Waddington's Experiments

Waddington (1953, 1956) studied *Drosophila melanogaster* pupae exposed to heat shock during a sensitive developmental period, which induced a **crossveinless** phenotype (loss of the posterior crossvein) in a fraction of adults. He then selected flies showing the phenotype and bred them for successive generations, repeating the heat shock in each generation.

| Generation | Observation |
| --- | --- |
| Early generations | Crossveinless phenotype appears in a minority of individuals only after heat shock |
| After ~14-20 generations of selection | The proportion of individuals showing the trait after heat shock increases substantially |
| Later generations | Some lines expressed the crossveinless phenotype **without heat shock** |

Waddington also reported the assimilation of the **bithorax-like phenotype** induced by ether exposure in *Drosophila* embryos, again producing lines that expressed the phenotype without the ether treatment. Waddington argued that the results showed that the environmental response had been transformed into a genetically determined trait.

#### The Threshold Model

Genetic assimilation is commonly explained using a **quantitative genetic threshold model**:

- An underlying continuous variable (**liability**, $L$) is affected by many genes and by the environment.
- The phenotype is expressed when $L$ exceeds a threshold $T$.
- The environmental stimulus shifts the distribution of $L$ upward, so that individuals with the highest genetic liability cross the threshold.
- Selection on the phenotype increases the frequency of alleles that raise liability, moving the distribution of genetic liability upward until a fraction of individuals cross the threshold even without the stimulus.

The proportion of individuals expressing the trait is:

$$\Pr(\text{trait}) = \Pr(L > T) = 1 - \Phi\!\left(\frac{T - \mu_L}{\sigma_L}\right)$$

where $\mu_L$ is the mean liability, $\sigma_L$ is the standard deviation of liability, and $\Phi$ is the standard normal cumulative distribution function. An environmental induction increases $\mu_L$ by an amount $\delta$, and selection increases the genetic component of $\mu_L$. Assimilation is complete when the genetic contribution alone brings $\mu_L$ (without $\delta$) above the threshold for most individuals.

```mermaid
flowchart TD
    A[Ancestral population: trait absent] --> B[Novel environment or stimulus]
    B --> C[Trait induced in a fraction of individuals: phenotypic plasticity]
    C --> D[Selection favors individuals expressing trait]
    D --> E[Alleles increasing liability rise in frequency]
    E --> F[Threshold sensitivity to stimulus increases: genetic accommodation]
    F --> G[Trait expressed with weaker or no stimulus]
    G --> H[Genetic assimilation: trait constitutive]
```

#### Mechanistic Explanations Beyond Standard Selection

| Explanation | Description |
| --- | --- |
| **Selection on standing genetic variation in liability** | The standard quantitative genetic explanation; no new mutation required |
| **Release of cryptic variation under stress** | Stress reduces buffering and reveals variants that selection can act on |
| **Selection on new mutations** | Mutations that shift the developmental threshold or constitutively activate the pathway |
| **Epigenetic stabilization** | Environmentally induced chromatin states may be maintained (and possibly transmitted) for some generations, giving selection something to act on; [Inference] the role of stable epigenetic inheritance in genetic assimilation is not established in most systems |

Recent work indicates that the assimilation of the Waddington trait may depend on standing variation and that de novo mutations, including transposable element insertions in stress-responsive regions, may contribute in some cases. [Inference] The relative importance of each mechanism varies among systems and is under investigation.

#### Genetic Accommodation vs. Genetic Assimilation

Genetic accommodation is the broader concept and includes:

| Outcome | Description |
| --- | --- |
| **Genetic assimilation** | Loss of environmental dependence; constitutive expression |
| **Genetic compensation** | Evolution to reduce (buffer) the effect of an environmental input |
| **Change in threshold** | Shift in the environmental cue level at which the response is triggered |
| **Change in magnitude or form of the response** | Refinement of the induced phenotype (fine-tuning, integration of the trait) |
| **Evolution of plasticity itself** | Change in slope of the reaction norm |

Genetic accommodation is the more general and more commonly documented outcome, and complete assimilation (loss of plasticity) is a special case.

---

### Plasticity and the Origin of Novelty

#### The Plasticity-First Hypothesis

West-Eberhard's hypothesis (2003, 2005) proposes the following sequence:

1. A **novel environmental or genetic input** (for example, a new diet, temperature, or mutation) elicits a phenotype through the **flexibility of existing developmental systems** (phenotypic accommodation).
2. If the phenotype is initially rare or only occurs in some environments, individuals expressing it may have higher fitness.
3. **Selection acts on genetic variation** affecting the threshold, form, and frequency of the response (genetic accommodation).
4. The trait may become constitutive (genetic assimilation) or remain plastic but refined.

The hypothesis makes the following points:

- Environmental induction can produce **many individuals** with the novel phenotype at once, rather than a single mutant, which could accelerate fixation.
- The **form** of the novel trait is determined by the pre-existing developmental system, and selection refines it.
- Plasticity can **facilitate colonization** of new environments by permitting immediate response.

**Key Points**

- The hypothesis does not claim that plasticity always leads novelty; mutation-first routes also occur.
- Testing the hypothesis requires comparing **ancestral-like and derived populations**, showing that the ancestral genotype can produce the derived phenotype under the relevant conditions, and demonstrating heritable changes in regulation.

#### Baldwin Effect

The **Baldwin effect** describes how the ability to acquire a beneficial trait (by learning or plasticity) can lead to selection for genetic changes that make the trait more easily or reliably acquired, and eventually innate. In modern terms, the Baldwin effect is closely related to genetic accommodation and assimilation, with the emphasis on behavioral or learned responses.

| Feature | Baldwin Effect | Genetic Assimilation |
| --- | --- | --- |
| Origin | Psychology and behavior (Baldwin, Morgan, Osborn, 1896) | Developmental genetics (Waddington, 1942) |
| Focus | Learning or ontogenetic adaptation guiding selection | Environmentally induced developmental variants becoming constitutive |
| Mechanism | Selection for genotypes that acquire the trait more readily | Selection on threshold or liability |
| Lamarckian? | No | No |

---

### Case Studies

#### Spadefoot Toad Tadpole Morphs (*Spea*)

Tadpoles of *Spea multiplicata* and *Spea bombifrons* exhibit two morphs: an **omnivore** morph (small jaw muscles, long gut) and a **carnivore** morph (large jaw muscles, short gut, with cannibalistic and predatory capabilities on fairy shrimp). The carnivore morph is induced by feeding on animal prey (shrimp) and by conspecific cues in ephemeral ponds.

- The ancestor (*Scaphiopus*) is omnivorous and shows limited plasticity; *Spea* species show a **derived, expanded** capacity for carnivore morph production.
- *Spea bombifrons* shows greater propensity to develop the carnivore morph and is more sensitive to induction than *S. multiplicata*, suggesting **genetic accommodation** of the threshold. Some populations of *S. bombifrons* show a high frequency of carnivore morphs even with limited diet stimulation. [Inference] The comparison is consistent with the plasticity-first hypothesis, but the direction and mechanism of the accommodation depend on details of population and phylogeny.

#### Threespine Stickleback (*Gasterosteus aculeatus*)

Sticklebacks display plasticity in trophic morphology (for example, gill raker number and jaw shape in response to diet), and marine-freshwater divergence involves both plastic and genetic components. Experiments with marine sticklebacks raised on different diets can produce phenotypes resembling freshwater ecotypes, and the direction of plasticity in ancestral marine populations often matches the direction of evolved divergence in freshwater populations. [Inference] Such correspondence (plasticity aligned with adaptive divergence) is consistent with plasticity-first evolution or with parallel selection acting on similar developmental systems; distinguishing the two requires additional evidence.

#### *Daphnia* Inducible Defenses

*Daphnia* exposed to kairomones from predators (for example, larval *Chaoborus* or fish) develop **neckteeth**, **helmets**, and **spines**, and modify life history (earlier maturation, smaller size). These are classic adaptive plastic responses. Genetic variation in inducibility (G×E) exists among clones and populations, and populations from habitats with regular predators tend to show stronger induced defenses. The system is a standard model for studying the evolution of plasticity, costs of defense, and the ecological consequences of induced defenses.

#### Insect Polyphenisms and Caste Systems

| System | Environmental Cue | Morphs |
| --- | --- | --- |
| **Honeybee (*Apis mellifera*)** | Larval diet (royal jelly) | Queen vs. worker |
| **Ants** | Nutrition, temperature, pheromones | Queen, minor and major workers, soldiers |
| **Desert locust (*Schistocerca gregaria*)** | Crowding | Solitary vs. gregarious phase |
| **Aphids** | Crowding, photoperiod | Winged vs. wingless; sexual vs. asexual |
| **Butterflies (*Bicyclus anynana*)** | Temperature (seasonal) | Wet-season vs. dry-season wing patterns |
| **Horned beetles (*Onthophagus*)** | Larval nutrition | Horned vs. hornless males |

Caste systems in social insects illustrate how **plastic polyphenisms** can become elaborated and canalized. In some ant species, castes appear to have become genetically determined (for example, genetic caste determination in some *Pogonomyrmex* hybrid populations and some other ants), consistent with genetic assimilation of ancestrally plastic castes. [Inference] The extent to which genetic caste determination reflects assimilation as opposed to other evolutionary routes is under study.

#### Ant Soldier Caste Re-Evolution (Rajakumar et al.)

In *Pheidole* ants, treatment of larvae with juvenile hormone analogs induced a **supersoldier** phenotype in species that do not normally produce it, resembling a supersoldier caste seen in some related species. This suggests that the ancestral developmental potential to produce such a caste was retained in a latent form and could be reactivated by hormonal manipulation. [Inference] This is often interpreted as evidence for the preservation of latent developmental potential (with implications for the evolution of novel castes), but the ecological function of induced supersoldiers in the species studied remains untested.

#### Cave Fish (*Astyanax mexicanus*)

Cave populations of *Astyanax* show loss of eyes and pigmentation, along with enhancements in other senses. Studies suggest a role for Hsp90 and other buffers in the expression of eye-size variation, and that the developmental and physiological plasticity of surface fish may have pre-adapted them to cave environments. Cave fish also show regulatory changes affecting metabolism and behavior. [Inference] The extent to which plasticity guided the evolution of cave phenotypes, and the relative roles of drift and selection in eye loss, remain debated.

#### Tropical Butterflies and Seasonal Forms

*Bicyclus anynana* shows temperature-induced wing pattern polyphenism mediated by ecdysone titers during pupal development. Artificial selection experiments produced lines in which the wet-season phenotype could be expressed at dry-season temperatures, and vice versa, consistent with **evolvability of the reaction norm** and possible assimilation. This species is a standard system for testing how hormone-mediated plasticity evolves.

#### Human Examples

- **Skin pigmentation tanning response** is a facultative plastic response to UV exposure, and populations differ in baseline pigmentation and in tanning capacity (genetic differentiation in reaction norms).
- **High-altitude adaptation** includes both acclimatization (plastic physiological responses) and genetic adaptation in some populations (for example, *EPAS1* variants in Tibetans, with population-specific patterns). The relationship between plasticity and genetic adaptation at altitude is an example of how plasticity and genetic change interact. [Inference] Whether physiological plasticity in ancestral lowlanders facilitated or constrained the evolution of high-altitude adaptations is uncertain.
- **Callus formation and skeletal remodeling** are plastic responses to mechanical stress; genetic assimilation of callus-like traits (for example, ostrich foot pads, which appear before birth) is sometimes cited as an example (Waddington suggested such cases), though the underlying evolutionary history is not well documented.

#### Plants

Plants are particularly plastic because of their modular growth and sessile habit:

| Example | Plastic Response |
| --- | --- |
| **Shade avoidance** | Stem elongation and altered leaf angle in response to low red:far-red light ratio (phytochrome-mediated) |
| **Heterophylly** | Different leaf forms in aquatic vs. aerial environments (for example, in *Ranunculus aquatilis*) |
| **Phase change** | Juvenile vs. adult leaf morphology, regulated by miR156/miR172 |
| **Root architecture** | Response to nutrient and water patchiness |
| **Flowering time** | Vernalization and photoperiod responses (*FLC*, *CO*, *FT*) |
| **Stomatal density** | CO2 and light responses |

Plants also illustrate cases of assimilation-like evolution, such as loss of vernalization requirements in some cultivated cereals and *Arabidopsis* accessions (through *FRI* and *FLC* variants), converting an environmentally dependent flowering pathway into a constitutive one. [Inference] Whether such changes represent assimilation of an induced response or loss of a repression mechanism depends on the molecular details.

---

### Epigenetic Inheritance, Transgenerational Plasticity, and Their Relation to Assimilation

**Transgenerational plasticity (parental effects)** occurs when the parental environment influences offspring phenotype through non-genetic routes (maternal provisioning, hormones, small RNAs, chromatin marks).

| Mechanism | Example |
| --- | --- |
| **Maternal provisioning** | Egg size and hormone content depend on maternal condition |
| **DNA methylation and histone marks** | Stress-induced marks in plants and some animals persist across generations |
| **Small RNAs** | Transgenerational inheritance of RNAi-mediated silencing in *C. elegans* |
| **Cultural or behavioral transmission** | Learned behaviors transmitted socially |

**Key Points**

- Transgenerational effects can produce **heritable phenotypic variation without changes in DNA sequence**, and thereby influence the pace of selection, but the duration of such effects is often short (a few generations) in most animals. [Inference] Whether epigenetic inheritance contributes significantly to long-term adaptive evolution is debated and likely varies among taxa.
- Epigenetic marks can be **genetically determined** (cis-acting sequences specifying methylation), and, in the longer term, selection may act on the genetic basis, which links epigenetic effects with genetic accommodation.
- Epigenetic inheritance does not remove the need to distinguish it from **genetic assimilation**, in which the underlying change is in DNA sequence, unless changes in the underlying chromatin state are inherited stably.

---

### Measuring Plasticity and Testing for Assimilation

#### Experimental Designs

| Design | Purpose |
| --- | --- |
| **Common-garden / reciprocal transplant** | Separate genetic from environmental effects by rearing genotypes in shared conditions |
| **Split-family (clonal or full-sib) designs** | Estimate reaction norms by exposing genetically identical or related individuals to different environments |
| **Artificial selection experiments** | Test whether selection on an induced trait leads to constitutive expression (Waddington-style) |
| **Experimental evolution** | Track evolution of plasticity in populations under fluctuating or novel environments |
| **QTL mapping of plasticity (QTL×E)** | Identify loci whose effects depend on environment |
| **Ancestral-descendant comparison** | Compare descendants with extant proxies of the ancestor (for example, marine sticklebacks) to test whether ancestral plasticity anticipates derived phenotype |
| **Transcriptomics across environments** | Identify plastic expression changes and their evolution (for example, comparing ancestral plastic expression to derived constitutive expression) |
| **Epigenomic profiling** | Test for environmentally induced chromatin changes and their heritability |

#### Analysis of Reaction Norms (R Example)

```r
# Simulated data: two genotypes (G1, G2) measured in two environments (E1, E2)
set.seed(1)
data <- expand.grid(genotype = c("G1", "G2"), env = c("E1", "E2"), rep = 1:20)
data$pheno <- with(data,
  10 + ifelse(env == "E2", 3, 0) +                     # plasticity (environment effect)
  ifelse(genotype == "G2" & env == "E2", 2, 0) +       # G x E interaction
  rnorm(nrow(data), sd = 1))

fit <- lm(pheno ~ genotype * env, data = data)
anova(fit)
```

**Output**

The ANOVA table reports F-tests for the main effects of `genotype` (genetic differences), `env` (plasticity), and the `genotype:env` interaction (G×E, differences in reaction norm slope among genotypes). A significant interaction indicates genetic variation in plasticity, which is necessary for plasticity to evolve by selection. Numeric results depend on the simulated data and the random seed. In real studies, mixed models (with random genotype and family effects), appropriate error structures, and multiple-testing control are typically required.

#### Simulating Genetic Assimilation with a Threshold Model (Python)

```python
import numpy as np
from scipy.stats import norm

rng = np.random.default_rng(42)

def simulate(gens=30, n=2000, h2=0.5, thresh=2.0, env_shift=1.5, top_frac=0.3):
    """
    Liability model: L = G + E_noise (+ env_shift when stimulus is present).
    Individuals with L > thresh express the trait. Selection: breed only from
    expressing individuals (stimulus applied every generation).
    Returns the fraction expressing the trait WITH and WITHOUT the stimulus.
    """
    varG, varE = h2, 1 - h2
    G = rng.normal(0.0, np.sqrt(varG), n)
    out = []
    for g in range(gens):
        # measure expression with and without stimulus
        L_with = G + rng.normal(0, np.sqrt(varE), n) + env_shift
        L_without = G + rng.normal(0, np.sqrt(varE), n)
        out.append(((L_with > thresh).mean(), (L_without > thresh).mean()))
        # selection under stimulus: parents are the expressing individuals
        parents = np.where(L_with > thresh)[0]
        if len(parents) < 10:
            parents = np.argsort(L_with)[-int(top_frac * n):]
        mid = G[parents].mean()
        # offspring genetic values: midparent-like inheritance with segregation variance
        G = rng.normal(mid, np.sqrt(varG / 2), n)
    return out

res = simulate()
print("gen  with_stimulus  without_stimulus")
for i in [0, 5, 10, 20, 29]:
    print(f"{i:>3}  {res[i][0]:.3f}          {res[i][1]:.3f}")
```

**Output**

Illustrative output (exact values vary with the random seed and parameters):



```
gen  with_stimulus  without_stimulus
  0  0.290          0.030
  5  0.55           0.12
 10  0.78           0.31
 20  0.95           0.68
 29  0.99           0.88
```

Under repeated selection on individuals expressing the induced trait, the fraction expressing the trait **without** the stimulus rises, illustrating genetic assimilation as a shift in the underlying genetic liability. The model is a simplified illustration: it assumes a single polygenic liability with fixed heritability, ignores mutation, drift, linkage, and the loss of variance under selection, so it is not a quantitative prediction for real populations.

---

### Illustration: Reaction Norms and Assimilation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" role="img" aria-label="Reaction norms showing plasticity, G-by-E interaction, and genetic assimilation">
<title>Reaction Norms and Genetic Assimilation (svg_diagram)</title>
<rect width="680" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="340" y="24" text-anchor="middle" font-family="Arial" font-size="15" font-weight="bold">Reaction Norms and Genetic Assimilation (svg_diagram)</text>


<text x="170" y="52" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Ancestor: plastic</text>

<line x1="50" y1="260" x2="290" y2="260" stroke="#333" stroke-width="2" />

<line x1="50" y1="260" x2="50" y2="70" stroke="#333" stroke-width="2" />

<text x="170" y="290" text-anchor="middle" font-family="Arial" font-size="12">Environment (E1 to E2)</text>

<text x="24" y="165" text-anchor="middle" font-family="Arial" font-size="12" transform="rotate(-90 24 165)">Phenotype</text>

<line x1="70" y1="230" x2="270" y2="110" stroke="`#1f6feb`" stroke-width="3" />

<text x="170" y="98" text-anchor="middle" font-family="Arial" font-size="11" fill="`#1f6feb`">Trait induced only in E2</text>



<text x="510" y="52" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold">Descendant: assimilated</text>

<line x1="390" y1="260" x2="630" y2="260" stroke="#333" stroke-width="2" />

<line x1="390" y1="260" x2="390" y2="70" stroke="#333" stroke-width="2" />

<text x="510" y="290" text-anchor="middle" font-family="Arial" font-size="12">Environment (E1 to E2)</text>

<line x1="410" y1="110" x2="610" y2="110" stroke="`#1a7f37`" stroke-width="3" />

<text x="510" y="98" text-anchor="middle" font-family="Arial" font-size="11" fill="`#1a7f37`">Trait expressed in both (flat reaction norm)</text>


<line x1="300" y1="170" x2="380" y2="170" stroke="#9a6700" stroke-width="3" />
<polygon points="380,163 394,170 380,177" fill="#9a6700" />
<text x="340" y="150" text-anchor="middle" font-family="Arial" font-size="11" fill="#9a6700">selection on threshold</text>
<text x="340" y="164" text-anchor="middle" font-family="Arial" font-size="11" fill="#9a6700">and liability</text>
</svg>

---

### Constraints, Debates, and Open Questions

- **How common is plasticity-first evolution?** Many case studies show correspondence between plastic responses and evolved differences, but such correspondence is also expected if selection favors similar developmental outcomes independently, so demonstrating causal priority of plasticity requires phylogenetic and mechanistic evidence.
- **Is genetic assimilation frequent in nature?** Laboratory demonstrations exist (Waddington and later replications in *Drosophila*, *Bicyclus*, *Manduca*, and others), but documented natural examples are fewer and harder to prove. Some proposed natural cases (for example, ostrich callosities, loss of vernalization requirement, and cave fish traits) have alternative explanations.
- **Role of cryptic variation.** Evidence for release of cryptic variation under stress is strong in some experimental systems, but its contribution to adaptation in nature is unresolved.
- **Plasticity can accelerate or hinder adaptation.** Plasticity may allow persistence in new environments (buying time for genetic adaptation), but by shielding genotypes from selection it could also **slow** adaptive genetic change (the "Bogert effect"). Theory and empirical work indicate that both outcomes are possible depending on the cost, accuracy, and range of plasticity.
- **Costs and limits of plasticity.** Direct measurement of costs is difficult and often small, which raises questions about why plasticity is not more widespread or greater in magnitude.
- **Relationship to the extended evolutionary synthesis.** Plasticity-first evolution, niche construction, and developmental bias are central themes in calls for an extended evolutionary synthesis, whereas critics argue that these processes are compatible with standard population-genetic theory and do not require a new framework. The disagreement concerns emphasis and explanatory priorities more than the existence of the phenomena.
- **Distinguishing assimilation from ordinary selection.** Genetic assimilation involves a change in the environmental dependence of a trait during selection; distinguishing it from de novo mutation, changes in allele frequency at a single locus, or loss of an inducing pathway requires molecular evidence.

---

### Common Pitfalls and Caveats

- **Lamarckian misinterpretation.** Genetic assimilation does not involve direct inheritance of acquired traits; it relies on selection acting on genetic variation for the response.
- **Plasticity is not always adaptive.** Observed environmental effects may be passive consequences, so adaptive value must be tested experimentally.
- **Confusing acclimation with adaptation.** Reversible physiological changes within an individual differ from evolved genetic differences.
- **Ignoring G×E.** Comparing populations without considering reaction norms can misattribute differences to genetic or environmental causes.
- **Population differences in plasticity.** A trait's plasticity differs among populations, so extrapolating plasticity across populations is unreliable.
- **Epigenetic overinterpretation.** Correlation of methylation changes with phenotype does not show causation or stable inheritance across generations.
- **Terminology overlap.** Terms such as accommodation, assimilation, canalization, and Baldwin effect are used inconsistently, so definitions should be stated explicitly.
- **Experimental artifacts.** Waddington-style experiments can be confounded by inadvertent selection, inbreeding, or contamination, so replication and controls are essential.

Results described here may vary by species, trait, environment, and experimental design.

---

**Conclusion**

Phenotypic plasticity allows a single genotype to produce alternative phenotypes in response to environmental conditions, and it is itself an evolvable property described by reaction norms and genotype-by-environment interactions. Genetic accommodation and its special case, genetic assimilation, explain how selection on the regulation and threshold of an induced phenotype can refine it or make it constitutive without requiring inheritance of acquired characters. Waddington's experiments, the threshold model, cryptic variation and buffering by systems such as Hsp90, and case studies from spadefoot toads, sticklebacks, insects, and plants illustrate how plasticity can guide, facilitate, or in some cases constrain evolutionary change. The prevalence and causal importance of plasticity-first evolution remain active research questions that require careful experimental and phylogenetic tests.

**Related Topics**

- Reaction Norms and Genotype-by-Environment Interaction
- Canalization, Robustness, and Cryptic Genetic Variation
- Hsp90 and Evolutionary Capacitance
- The Baldwin Effect
- Developmental Bias and Facilitated Variation
- Evolution of Novelty
- Polyphenism and Caste Evolution in Social Insects
- Transgenerational Epigenetic Inheritance
- Experimental Evolution of Plasticity
- Extended Evolutionary Synthesis
- Adaptive Radiation and Ecological Opportunity