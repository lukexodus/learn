## Kin Selection and Inclusive Fitness


Kin selection is the evolutionary process by which alleles spread because they cause their bearers to improve the reproductive success of genetic relatives, even at a cost to the bearer's own reproduction. Inclusive fitness is the accounting framework, introduced by W. D. Hamilton in 1964, that measures the evolutionary success of a trait by summing its direct effects on the actor's own reproduction and its indirect effects on relatives, each weighted by genetic relatedness. Together they explain how apparently self-sacrificial behavior (altruism, helping at the nest, worker sterility, alarm calling) can be favored by natural selection.

### Overview

**Key Points**

- Natural selection favors alleles that increase their own replication, regardless of which body carries the copies. Helping a relative can propagate copies of an allele the relative is likely to share.
- **Hamilton's rule**: a socially affecting allele is favored when $rb > c$, where $r$ is relatedness, $b$ is the fitness benefit to the recipient, and $c$ is the fitness cost to the actor.
- **Relatedness** here is a statistical measure of genetic similarity between actor and recipient relative to the population average, not simply "shared ancestry."
- Kin selection works through two routes: **kin discrimination** (directing help at relatives) and **limited dispersal** (population structure that makes neighbors relatives).
- Kin selection is central to explanations of eusociality, cooperative breeding, parent-offspring conflict, sex-ratio evolution, and microbial cooperation.
- Its strength depends on **kin competition**: if relatives compete for the same local resources, the benefits of helping can be cancelled.

### Conceptual Foundations

#### The Problem of Altruism

In evolutionary biology, **altruism** is a behavior that reduces the actor's lifetime direct fitness (expected number of own offspring) while increasing the fitness of another individual. Under a simple "individual survival" view of selection, such behavior should be eliminated. Darwin recognized the difficulty in the case of sterile insect workers and proposed that selection could act on the family. Fisher (1930) and Haldane (1932) sketched the logic of selection among relatives. Hamilton (1964) gave it a general mathematical form.

#### Direct, Indirect, and Inclusive Fitness

| Component | Definition |
| --- | --- |
| **Direct fitness** | Fitness gained through the actor's own offspring production |
| **Indirect fitness** | Fitness gained by increasing the reproduction of relatives, weighted by relatedness |
| **Inclusive fitness** | Actor's direct fitness stripped of the effects of others' behavior, plus the actor's effects on others' fitness weighted by relatedness |

Inclusive fitness is **not** simply "own fitness plus relatives' fitness." That sum double counts offspring, because a relative's offspring partly result from the relative's own efforts. Hamilton's definition assigns to each actor only the fitness effects it causes. Those effects are weighted by $r$ and summed:

$$w_{\text{incl}} = -c + \sum_j r_j b_j$$

Here $-c$ is the change in the actor's own fitness caused by its behavior, and $b_j$ is the change in the fitness of recipient $j$.

#### Historical Development

| Year | Contributor | Contribution |
| --- | --- | --- |
| 1859 | Darwin | Proposed that sterile insect castes could evolve if selection acts on families |
| 1930–1932 | Fisher, Haldane | Early arguments on selection favoring care of kin. Haldane is widely credited with a quip about dying for two brothers or eight cousins, though the attribution is anecdotal. |
| 1964 | Hamilton | Formalized inclusive fitness and Hamilton's rule |
| 1964 | Maynard Smith | Coined the term "kin selection" |
| 1970 | Price | Price equation, later used to derive Hamilton's rule rigorously |
| 1971–1976 | Trivers, Hare | Parent-offspring conflict, sex-ratio theory in haplodiploids |
| 1985 | Grafen | Geometric view of relatedness and inclusive fitness |
| 1992 | Taylor | Showed kin competition can cancel altruism in viscous populations |
| 2007–2011 | Gardner, West, Wild | Generalized kin selection theory beyond additive effects |

### Hamilton's Rule

#### Statement

$$rb > c$$

Equivalently, helping is favored when the benefit-to-cost ratio exceeds the reciprocal of relatedness:

$$\frac{b}{c} > \frac{1}{r}$$

Costs and benefits are measured in units of **reproductive value** (expected future genetic contribution), so that a benefit to a juvenile and a cost to an adult are comparable.

| Relatedness $r$ | Relationship (diploid, outbred) | Minimum $b/c$ required |
| --- | --- | --- |
| 1 | Identical twin, clone | 1 |
| 1/2 | Full sibling, parent, offspring | 2 |
| 1/4 | Half-sibling, grandparent, uncle/aunt | 4 |
| 1/8 | First cousin | 8 |
| 1/16 | Half-first-cousin | 16 |

#### Derivation via the Price Equation

The Price equation partitions the change in mean value of a trait. Let $g_i$ be the genic (breeding) value of individual $i$ for a social behavior, and $w_i$ be its fitness:

$$\bar{w}\,\Delta\bar{g} = \text{Cov}(w_i, g_i) + \text{E}(w_i\,\Delta g_i)$$

The second term describes transmission bias and is assumed to be zero under fair Mendelian transmission. Fitness is then modeled by linear regression on the actor's own genic value and the mean genic value $g_i'$ of the actor's social partners:

$$w_i = \alpha - c\,g_i + b\,g_i' + e_i$$

Substituting into the covariance term:

$$\text{Cov}(w_i, g_i) = -c\,\text{Var}(g) + b\,\text{Cov}(g', g)$$

Defining relatedness as a regression coefficient:

$$r = \frac{\text{Cov}(g', g)}{\text{Var}(g)}$$

gives:

$$\text{Cov}(w_i, g_i) = \text{Var}(g)\,(rb - c)$$

The allele increases in frequency when $rb - c > 0$. Three consequences follow:

- $r$ is defined by **statistical association between actor and recipient genotypes**, so it applies without pedigrees (for example, through shared location or recognition alleles).
- If $r < 0$ (the recipient is *less* genetically similar than the population average), harming the recipient can be favored: **spite**.
- The exact form of the rule depends on the additive-effects assumption. Non-additive fitness effects require generalized forms of the theory.

#### Classification of Social Behaviors

Hamilton's framework classifies behaviors by the sign of the effect on the actor and on the recipient:

|  | Recipient benefits ($b>0$) | Recipient harmed ($b<0$) |
| --- | --- | --- |
| **Actor benefits ($-c>0$)** | **Mutual benefit (cooperation)**: favored without any relatedness requirement | **Selfishness**: favored |
| **Actor pays ($-c<0$)** | **Altruism**: requires $rb > c$ with $r>0$ | **Spite**: requires $r<0$ and $\lvert r\rvert\lvert b\rvert > c$ |

#### Worked Examples

**Example**: Helper at the nest (hypothetical numbers)

A non-breeding bird helps its parents raise additional siblings. Helping costs it $c = 0.8$ offspring of its own over its lifetime. Its help raises the number of surviving full siblings by $b = 2.2$.

$$rb = 0.5 \times 2.2 = 1.1 > 0.8 = c$$

The behavior is favored. If the beneficiaries were half-siblings ($r = 0.25$), then $rb = 0.55 < 0.8$ and helping would not be favored.

**Example**: Alarm calling (hypothetical numbers)

A caller's survival drops by $c = 0.02$. The call raises survival by 0.05 for each of 2 full siblings and 4 first cousins in earshot; other neighbors are unrelated.

$$\sum_j r_j b_j = (2)(0.5)(0.05) + (4)(0.125)(0.05) = 0.05 + 0.025 = 0.075$$

Since $0.075 > 0.02$, calling is favored. If every neighbor were unrelated, the sum would be 0 and calling would be selected against.

### Coefficient of Relatedness

#### Identity by Descent

Two alleles are **identical by descent** (IBD) if they are copies of a single allele in a common ancestor. The **kinship coefficient** $\varphi_{XY}$ is the probability that a randomly drawn allele from $X$ and a randomly drawn allele from $Y$ at the same locus are IBD. For non-inbred individuals, relatedness is

$$r_{XY} = 2\varphi_{XY}$$

#### Path-Counting Method

For non-inbred diploids, relatedness is the sum, over all independent paths linking $X$ and $Y$ through a common ancestor, of $(1/2)^n$, where $n$ is the number of parent-offspring links in the path:

$$r_{XY} = \sum_{\text{paths}} \left(\frac{1}{2}\right)^{n}$$

Full siblings share two common ancestors (mother and father), each giving a 2-link path, so $r = \tfrac14 + \tfrac14 = \tfrac12$. First cousins share two common ancestors (a grandparent pair), each giving a 4-link path, so $r = \tfrac1{16} + \tfrac1{16} = \tfrac18$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 390" width="640" height="390" role="img" aria-labelledby="sibTitle">
<title id="sibTitle">Path Counting for Full-Sibling Relatedness (svg_diagram)</title>
<text x="320" y="28" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">Path Counting for Full-Sibling Relatedness (svg_diagram)</text>
<line x1="190" y1="116" x2="190" y2="244" stroke="#c0392b" stroke-width="2.5" />
<line x1="208" y1="112" x2="422" y2="250" stroke="#c0392b" stroke-width="2.5" />
<line x1="422" y1="112" x2="208" y2="250" stroke="#2471a3" stroke-width="2.5" stroke-dasharray="7,5" />
<line x1="440" y1="116" x2="440" y2="244" stroke="#2471a3" stroke-width="2.5" stroke-dasharray="7,5" />
<circle cx="190" cy="90" r="26" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="414" y="64" width="52" height="52" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="190" cy="270" r="26" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="440" cy="270" r="26" fill="none" stroke="currentColor" stroke-width="2" />
<text x="190" y="95" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">M</text>
<text x="440" y="95" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">F</text>
<text x="190" y="275" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">A</text>
<text x="440" y="275" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">B</text>
<text x="120" y="60" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Mother</text>
<text x="520" y="60" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Father</text>
<text x="120" y="312" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Sibling A</text>
<text x="520" y="312" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Sibling B</text>
<text x="320" y="338" text-anchor="middle" font-size="13" font-family="sans-serif" fill="#c0392b">Path 1 (solid): A - Mother - B, 2 links, (1/2)^2 = 1/4</text>
<text x="320" y="358" text-anchor="middle" font-size="13" font-family="sans-serif" fill="#2471a3">Path 2 (dashed): A - Father - B, 2 links, (1/2)^2 = 1/4</text>
<text x="320" y="380" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif" fill="currentColor">r(A,B) = 1/4 + 1/4 = 1/2</text>
</svg>

#### Common Coefficients of Relatedness

**Diploid, outbred, random mating**

| Relationship | $r$ |
| --- | --- |
| Identical (monozygotic) twins | 1 |
| Parent-offspring | 1/2 |
| Full siblings | 1/2 |
| Half-siblings | 1/4 |
| Grandparent-grandchild | 1/4 |
| Aunt/uncle-niece/nephew | 1/4 |
| First cousins | 1/8 |
| Second cousins | 1/32 |

**Haplodiploid (males haploid from unfertilized eggs, females diploid), singly mated queen.** Values are the probability that a gene in the actor is present in the recipient:

| Actor → Recipient | $r$ |
| --- | --- |
| Female → full sister | 3/4 |
| Female → brother | 1/4 |
| Male → sister | 1/2 |
| Female → her own offspring | 1/2 |
| Female (worker) → sister's son | 3/8 |
| Male → daughter | 1 |
| Male → son | 0 (sons develop from unfertilized eggs) |

Full sisters in haplodiploids share all paternal genes (the father is haploid, so every daughter receives an identical copy of his genome) and on average half of their maternal genes: $\tfrac12(1) + \tfrac12(\tfrac12) = \tfrac34$.

#### Relatedness with Inbreeding

When the common ancestor is itself inbred with inbreeding coefficient $F_A$, each path contributes $(1/2)^n(1 + F_A)$. Inbreeding raises relatedness among relatives, which can lower the threshold for altruism.

#### Computing Relatedness from a Pedigree

**Example**

```python
from functools import lru_cache

# pedigree: individual -> (mother, father); founders have (None, None)
# Parents must be listed before their offspring.
pedigree = {
    "M": (None, None), "F": (None, None),
    "A": ("M", "F"), "B": ("M", "F"),   # full siblings
    "C": (None, None),
    "D": ("M", "C"),                     # half-sibling of A and B
}
order = {name: i for i, name in enumerate(pedigree)}

@lru_cache(maxsize=None)
def phi(x, y):
    """Kinship coefficient: probability alleles drawn from x and y are IBD."""
    if x is None or y is None:
        return 0.0
    if x == y:
        m, f = pedigree[x]
        return 0.5 * (1.0 + phi(m, f))       # includes inbreeding term
    if order[x] < order[y]:
        x, y = y, x                          # make x the later individual
    m, f = pedigree[x]
    return 0.5 * (phi(m, y) + phi(f, y))

def relatedness(x, y):
    return 2.0 * phi(x, y)                   # valid for non-inbred x and y

def hamilton_favored(r, b, c):
    return r * b > c

for pair in [("A", "B"), ("A", "D"), ("A", "C"), ("M", "A")]:
    print(f"r{pair} = {relatedness(*pair):.2f}")

print(hamilton_favored(r=0.5, b=2.2, c=0.8))
```

**Output**



```
r('A', 'B') = 0.50
r('A', 'D') = 0.25
r('A', 'C') = 0.00
r('M', 'A') = 0.50
True
```

The code implements the standard recursive kinship algorithm for diploid pedigrees. It assumes founders are unrelated and non-inbred, and it does not model haplodiploid inheritance. Exact behavior may vary if the pedigree is modified (for example, if parents are listed after offspring).

### Mechanisms of Kin Recognition and Assortment

Hamilton identified two routes by which altruists can preferentially benefit carriers of the same allele:

1. **Kin discrimination**: behavior is conditional on cues of relatedness.
2. **Limited dispersal (population viscosity)**: offspring stay near birthplaces, so neighbors are relatives even without discrimination.

| Mechanism | Description | Example |
| --- | --- | --- |
| **Spatial or context rules** | Treat anything in a particular place (such as the nest) as kin | Parents feeding whatever is in the nest, which makes them vulnerable to brood parasites such as cuckoos |
| **Familiarity or association** | Learn the identity of individuals encountered early or repeatedly | Long-tailed tits learn calls of nestmates and help individuals whose calls they recognize |
| **Phenotype matching** | Compare a cue with a template, either the self (self-referent) or familiar relatives | Odor-based discrimination in social insects and many vertebrates |
| **Recognition alleles ("green-beard" effect)** | A single gene (or tightly linked genes) encodes a perceptible trait, recognition of the trait, and preferential help toward bearers | *csA* in the social amoeba *Dictyostelium discoideum*; *Gp-9* in the fire ant *Solenopsis invicta* |

Green-beard genes show that relatedness in Hamilton's rule is about genetic similarity **at the locus that influences the behavior**, rather than genome-wide kinship. Such systems are considered rare, possibly because they are vulnerable to cheaters that carry the marker but not the helping behavior.

### Empirical Evidence

| System | Observation | Link to kin selection |
| --- | --- | --- |
| Belding's ground squirrels (Sherman, 1977) | Females with kin nearby give alarm calls more frequently than those without | Alarm calling directed at relatives |
| Long-tailed tits (Russell and Hatchwell, 2001) | Failed breeders help at nests, preferentially of close relatives, using vocal cues | Kin discrimination in helping |
| Florida scrub-jays (Woolfenden and Fitzpatrick) | Non-breeding helpers, mostly offspring of the breeding pair, boost the pair's reproductive success | Indirect fitness benefits from helping family |
| Hymenopteran worker policing (Ratnieks and Visscher, 1989) | In multiply mated colonies, workers destroy worker-laid eggs | Workers are, on average, more related to the queen's sons than to other workers' sons |
| Naked mole-rats | Eusocial diploid mammal with a single breeding female. Colonies are reported to have high average relatedness and inbreeding. | Kin structure without haplodiploidy |
| *Dictyostelium discoideum* | Some cells form a sterile stalk and die so others can disperse as spores. Kin discrimination uses polymorphic cell-adhesion genes (such as *tgrB1* and *tgrC1*). | Relatedness within aggregates promotes cooperation |
| *Pseudomonas aeruginosa* (Griffin, West and Buckling, 2004) | Iron-scavenging siderophore production, a costly public good, is favored where relatedness is high | Kin selection in bacteria |

### Haplodiploidy, Eusociality, and Sex Ratios

#### Haplodiploidy Hypothesis

In haplodiploids, full sisters have $r = 3/4$, higher than the $r = 1/2$ that a female has to her own offspring. Hamilton proposed this relatedness asymmetry made sterile worker daughters favorable for helping the queen, which could help explain why eusociality evolved repeatedly in Hymenoptera.

**Limitations and revisions**

- Workers are only $r = 1/4$ related to their brothers. The *average* relatedness to siblings of both sexes is $\tfrac12(\tfrac34) + \tfrac12(\tfrac14) = \tfrac12$, so there is no net advantage unless the sex ratio is biased toward females.
- Multiple mating by the queen reduces relatedness among workers.
- Many haplodiploid lineages are not eusocial, and eusociality has evolved in diploids (termites, *Synalpheus* snapping shrimp, mole-rats).
- The **monogamy hypothesis** (Boomsma; Hughes et al., 2008) proposes that lifetime monogamy of the queen, giving $r = 1/2$ among all siblings regardless of ploidy, was the ancestral condition in the origins of eusociality studied. In that condition, the benefit-to-cost ratio needed for worker helping is more easily met, and polyandry evolved only after worker sterility was established.

#### Trivers–Hare Sex-Ratio Theory

Fisher's argument predicts equal *investment* in sons and daughters under outbreeding diploid conditions. In a haplodiploid colony with a singly mated queen:

- **Queen** is equally related ($r = 1/2$) to sons and daughters, so she favors a 1:1 investment ratio.
- **Workers** are $r = 3/4$ related to sisters and $r = 1/4$ to brothers, so workers in control of colony investment favor a 3:1 female-to-male investment ratio.

Observed ant investment ratios often fall between these values and show variation among colonies and species, consistent with queen-worker conflict and with factors such as local mate competition. Hamilton's local mate competition theory predicts female-biased sex ratios when related males compete for mates, as in fig wasps.

#### Worker Reproduction and Policing

Relatedness of a worker to potential male offspring in a colony with a singly mated queen:

| Male type | $r$ to worker |
| --- | --- |
| Worker's own son | 1/2 |
| Sister's son (nephew) | 3/8 |
| Queen's son (brother) | 1/4 |

With a singly mated queen, workers gain more from rearing other workers' sons (3/8) than the queen's sons (1/4), so policing is not expected. As queen mating frequency increases, relatedness to other workers' sons declines and approaches 1/4 or less, so workers are expected to police each other, as observed in multiply mated species.

### Parent–Offspring and Sibling Conflict

Kin selection also predicts conflicts. An offspring is related to itself by $r = 1$ and to a full sibling by $r = 1/2$, whereas a parent is related equally ($r = 1/2$) to all its offspring.

Let $B$ be the benefit to the current offspring of an extra unit of parental investment and $C$ the cost to the parent's future offspring (full siblings):

- The **parent** favors continued investment while $B > C$.
- The **offspring** favors continued investment while $B > rC = C/2$.

Conflict occurs in the zone

$$\frac{C}{2} < B < C$$

This theory (Trivers, 1974) explains weaning conflict, begging, and genomic imprinting hypotheses [Inference: the imprinting link is a theoretical proposal with mixed empirical support].

### Constraints on Kin Selection

**Kin competition.** Limited dispersal raises relatedness among neighbors, but it also increases competition among relatives. In a simple model with a fixed local population size and global competition for resources, the benefits of helping a relative can be exactly offset by increased competition from kin (Taylor, 1992). Altruism is favored when population structure produces relatedness *without* an equal increase in local competition, for example when helping increases total resources available locally, when dispersal occurs after cooperation, or when populations expand.

**Other constraints**

- Benefits $b$ often show **diminishing returns**, so helping more relatives may yield less per individual.
- Cost to the actor may depend on the number of helpers (synergy and non-additivity).
- Behaviors with indirect benefits to relatives can also have direct benefits (for example, group augmentation), which complicates the interpretation of observational data.

### Relationship to Other Frameworks

| Framework | Relationship to kin selection |
| --- | --- |
| **Direct reciprocity** | Cooperation can be favored by repeated interactions with non-relatives. Kin selection requires only relatedness, not repeated exchange. |
| **Mutualism and byproduct benefits** | Direct fitness gains require no appeal to relatedness. |
| **Group (multilevel) selection** | Selection acts at the level of groups and individuals within groups. Many researchers regard it as mathematically compatible with, and in many models equivalent to, kin selection, with $r$ interpretable as relatedness within groups relative to the population. |
| **Green-beard effects** | A special case in which relatedness is concentrated at a single locus. |

### Debates and Controversies

In 2010, Nowak, Tarnita and Wilson argued that inclusive fitness theory is neither necessary nor sufficient to explain eusociality and that standard natural selection models suffice. A large group of researchers responded (Abbot et al., 2011) that the critique misrepresented the theory and the supporting evidence. Current disagreement centers largely on the generality of Hamilton's rule, how $b$ and $c$ should be defined when fitness effects are non-additive, and whether inclusive fitness is a general tool or a useful heuristic for specific cases. Both sides generally agree that relatedness-based assortment and population structure matter for social evolution.

### Common Misconceptions

- **"Individuals consciously calculate relatedness."** Selection shapes behavioral rules (such as helping nestmates) that on average produce outcomes consistent with $rb > c$.
- **"Kin selection requires altruism toward close relatives only."** Any effective genetic assortment, including shared genes at the focal locus, can satisfy the rule.
- **"Inclusive fitness is own fitness plus relatives' fitness."** Inclusive fitness counts only the fitness effects caused by the actor, weighted by $r$.
- **"Relatedness of 1/2 means siblings share half their genes."** Relatedness is measured relative to the population average, so the proportion of identical *sequence* shared is much higher. $r$ measures the *excess* similarity due to recent common ancestry.
- **"Kin selection is separate from natural selection."** It is a form of natural selection that accounts for gene copies carried by relatives.
- **"Haplodiploidy alone explains eusociality."** Its role is limited and contested, as outlined above.

### Logical Structure of Kin Selection

```mermaid
flowchart TD
    A["Allele influences a social behavior"] --> B["Effect on actor fitness: cost c"]
    A --> C["Effect on recipient fitness: benefit b"]
    C --> D["Relatedness r: probability recipient carries the same allele"]
    D --> E["Indirect fitness gain = r x b"]
    B --> F["Net inclusive fitness effect = rb - c"]
    E --> F
    F -->|"rb > c"| G["Allele increases in frequency"]
    F -->|"rb < c"| H["Allele decreases in frequency"]
    I["Kin discrimination"] --> D
    J["Limited dispersal"] --> D
    K["Kin competition"] -->|"reduces effective b"| F
```

**Conclusion**

Kin selection and inclusive fitness extend natural selection from the individual's own offspring to all copies of an allele carried in relatives. Hamilton's rule, $rb > c$, gives a compact criterion for when costly helping evolves, and relatedness is best understood as a statistical association between actor and recipient genotypes that can arise through pedigree kinship, kin recognition, or population structure. The framework explains patterns from cooperative breeding to eusociality, from sex-ratio conflicts to microbial public goods. It also predicts conflict between relatives, and its predictions are limited by kin competition and non-additive fitness effects. Debate persists about its generality, though the importance of relatedness for social evolution is widely accepted.

**Related Topics**

- Price equation and covariance approaches to selection
- Multilevel (group) selection and the Price partition
- Reciprocal altruism, indirect reciprocity, and reputation
- Eusociality: major transitions and evolutionary origins
- Parent-offspring conflict, genomic imprinting, and sibling rivalry
- Sex-ratio theory: Fisher, local mate competition, Trivers–Willard
- Cooperative breeding and helping in birds and mammals
- Microbial cooperation: public goods, quorum sensing, cheating
- Green-beard genes and selfish genetic elements
- Policing, conflict resolution, and the evolution of cooperation in insect societies
- Social evolution theory with non-additive payoffs and evolutionary game theory