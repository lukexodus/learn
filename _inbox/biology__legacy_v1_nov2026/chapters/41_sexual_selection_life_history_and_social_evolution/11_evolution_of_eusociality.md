## Evolution of Eusociality


### Learning Path and Prerequisites

Eusociality is the most extreme form of animal cooperation. Some individuals give up reproduction almost entirely to help others breed. Five building blocks are needed, in this order:

1. **Fitness and inclusive fitness.** Fitness is an individual's expected genetic contribution to future generations. Inclusive fitness adds the fitness effects an individual has on relatives, weighted by relatedness. We need this first because a sterile worker has zero direct fitness, so any explanation must come from effects on relatives.
2. **Relatedness ($r$).** $r$ is the probability that two individuals share a given allele (a variant of a gene) through common descent, relative to the population average. We need this second because it converts a relative's benefit into the helper's own genetic gain.
3. **Hamilton's rule.** A helping trait is favoured when $rb > c$, where $b$ is the fitness benefit to the recipient and $c$ is the fitness cost to the actor. We need this third because every genetic explanation of eusociality is an application of it.
4. **Haplodiploidy.** This is a sex-determination system in which females are diploid (develop from fertilized eggs) and males are haploid (develop from unfertilized eggs). We need this fourth because it changes sibling relatedness in a way that was historically linked to eusociality.
5. **Evolutionarily stable strategy (ESS).** An ESS is a strategy that, once common, cannot be displaced by a rare alternative. We need this last because the question is whether sterile helping can persist once evolved.

### What Eusociality Is

**Definition.** A species is eusocial when it shows all of the following (Wilson 1971, building on earlier classifications):

- **Reproductive division of labour:** some individuals (queens, kings) reproduce, while others (workers, soldiers) do not or do so rarely.
- **Cooperative care of the brood:** individuals care for offspring that are not their own.
- **Overlapping generations:** offspring assist parents during part of their lives.

**Levels of sociality (a conventional ladder)**

| Level | Features |
| --- | --- |
| Solitary | Each female nests and breeds alone |
| Communal | Females share a nest but each rears her own brood |
| Quasisocial and semisocial | Females share a nest and cooperatively care for brood, with or without a reproductive division |
| Primitively eusocial | Reproductive division with little or no morphological difference between queens and workers |
| Highly (complex) eusocial | Morphologically distinct castes and workers who often cannot mate |

The ladder is a convenient description. It does not claim that lineages must climb every rung in order, and some lineages have moved down it (see halictid bees below).

**Taxa in which eusociality has evolved**

| Group | Examples | Notes |
| --- | --- | --- |
| Hymenoptera (haplodiploid) | Ants, vespid wasps, honey bees, bumble bees, stingless bees, some halictid ("sweat") bees | Most origins of eusociality known to date |
| Termites (diploid) | All termite species | Termites are nested within the cockroach order (Blattodea). Both sexes are diploid and colonies are headed by a king and queen |
| Aphids and thrips | Gall-forming aphids with soldier castes, *Kladothrips* thrips | Soldiers defend a gall |
| Ambrosia beetles | *Austroplatypus incertus* | Eusocial beetle |
| Snapping shrimp | *Synalpheus regalis* and relatives | Eusocial marine animals living in sponges |
| Mammals | Naked mole-rat, Damaraland mole-rat | Burrowing rodents of Africa |

[Inference] Eusociality has evolved independently a limited number of times, on the order of a dozen or more by many counts, and the number depends on how strictly it is defined.

**Key Points**

- Eusocial lineages are ecologically important. In some tropical habitats, ants and termites account for a large share of animal biomass, though estimates vary by site.
- Eusociality evolved from non-eusocial ancestors that already showed some parental care. It is a transition built on family life, not a de novo invention.

### Relatedness Under Haplodiploidy

**The original idea (Hamilton 1964).** In haplodiploid species, a queen mated to a single male produces daughters that share all of their father's genes, since he is haploid and passes on his whole genome. The daughters also share half of their mother's genes on average. A worker's relatedness to a full sister is therefore

$$r_{\text{sister}} = \underbrace{\tfrac{1}{2}\times 1}_{\text{paternal}} \times \tfrac{1}{2}...$$

More simply, with one male mating partner:

$$r_{\text{sister}} = \tfrac{1}{2}\times 1 + \tfrac{1}{2}\times\tfrac{1}{2} = 0.75$$

The first term is the chance that a given allele came from the father (probability $\tfrac{1}{2}$) times the certainty that the sister has it. The second term is the chance it came from the mother ($\tfrac{1}{2}$) times the chance of $\tfrac{1}{2}$ that the sister inherited the same maternal copy.

By comparison:

- A worker is related to her own daughters or sons by $r = 0.5$.
- A worker is related to her brothers by $r = 0.25$, because a brother has no father and inherits only maternal genes.

A worker that helps raise sisters is therefore more related to them ($0.75$) than she would be to her own offspring ($0.5$). This appeared to explain why helping evolved so often in the Hymenoptera.

**The complication: sex ratio.** If the queen produces equal numbers of sisters and brothers, a worker's average relatedness to the brood is

$$\bar{r} = \tfrac{1}{2}(0.75) + \tfrac{1}{2}(0.25) = 0.5$$

which is no better than $0.5$ for her own offspring. The advantage returns only if workers can bias investment toward sisters. In a colony with a single-mated queen, workers favour investing in sisters and brothers at a $3:1$ ratio, whereas the queen favours $1:1$ (Trivers and Hare 1976). With a $3:1$ investment ratio,

$$\bar{r} = \tfrac{3}{4}(0.75) + \tfrac{1}{4}(0.25) = 0.625$$

Trivers and Hare interpreted ant sex-ratio data as supporting worker control. Later work found considerable variation, including colony-level "split" sex ratios that track relatedness asymmetries differing between colonies (Boomsma and Grafen 1990).

**Multiple mating lowers the advantage.** If a queen mates with $m$ males and each fathers an equal share of the offspring:

$$r_{\text{sisters, haplodiploid}} = \tfrac{1}{4} + \tfrac{1}{2m}, \qquad r_{\text{sibs, diploid}} = \tfrac{1}{4} + \tfrac{1}{4m}$$

As $m$ grows, both values approach $0.25$. The $0.75$ advantage exists only under single mating.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" width="600" height="340" role="img" aria-label="Worker relatedness by queen mating number for haplodiploid and diploid species">
<rect width="600" height="340" fill="#ffffff" />
<text x="300" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Worker Relatedness by Queen Mating Number (svg_diagram)</text>
<rect x="160" y="40" width="14" height="14" fill="#2f6fb3" />
<text x="180" y="52" font-family="sans-serif" font-size="12" fill="#222222">Haplodiploid sisters</text>
<rect x="320" y="40" width="14" height="14" fill="#d98c2b" />
<text x="340" y="52" font-family="sans-serif" font-size="12" fill="#222222">Diploid siblings</text>
<line x1="60" y1="290" x2="560" y2="290" stroke="#222222" stroke-width="1.5" />
<line x1="60" y1="90" x2="60" y2="290" stroke="#222222" stroke-width="1.5" />
<text x="54" y="294" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">0</text>
<text x="54" y="231" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">0.25</text>
<text x="54" y="169" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">0.5</text>
<text x="54" y="106" text-anchor="end" font-family="sans-serif" font-size="11" fill="#222222">0.75</text>
<line x1="60" y1="165" x2="560" y2="165" stroke="#aa2222" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="556" y="158" text-anchor="end" font-family="sans-serif" font-size="11" fill="#aa2222">r = 0.5 (own offspring)</text>
<rect x="80" y="102.5" width="35" height="187.5" fill="#2f6fb3" />
<rect x="120" y="165" width="35" height="125" fill="#d98c2b" />
<text x="97.5" y="98" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.75</text>
<text x="137.5" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.50</text>
<text x="117.5" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">m = 1</text>
<rect x="170" y="165" width="35" height="125" fill="#2f6fb3" />
<rect x="210" y="196.25" width="35" height="93.75" fill="#d98c2b" />
<text x="187.5" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.50</text>
<text x="227.5" y="191" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.375</text>
<text x="207.5" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">m = 2</text>
<rect x="260" y="185.83" width="35" height="104.17" fill="#2f6fb3" />
<rect x="300" y="206.67" width="35" height="83.33" fill="#d98c2b" />
<text x="277.5" y="181" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.417</text>
<text x="317.5" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.333</text>
<text x="297.5" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">m = 3</text>
<rect x="350" y="196.25" width="35" height="93.75" fill="#2f6fb3" />
<rect x="390" y="211.88" width="35" height="78.12" fill="#d98c2b" />
<text x="367.5" y="191" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.375</text>
<text x="407.5" y="207" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.313</text>
<text x="387.5" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">m = 4</text>
<rect x="440" y="215" width="35" height="75" fill="#2f6fb3" />
<rect x="480" y="221.25" width="35" height="68.75" fill="#d98c2b" />
<text x="457.5" y="210" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.300</text>
<text x="497.5" y="216" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">0.275</text>
<text x="477.5" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">m = 10</text>
<text x="300" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Number of males the queen mates with (equal paternity assumed)</text>
</svg>

**Worked calculation with code.** The script below computes relatedness for different mating numbers, the break-even benefit-to-cost ratio for helping, and a test of Hamilton's rule. Here $B$ is the number of extra siblings reared and $C$ is the number of own offspring forgone. Helping is favoured when $r_{\text{brood}}B > 0.5\,C$, so the break-even ratio is $B/C = 0.5/r_{\text{brood}}$.

```python
from fractions import Fraction as F

def r_sisters_haplodiploid(m):
    """Worker-to-worker relatedness, haplodiploid, queen mated to m males with equal paternity."""
    return F(1, 4) + F(1, 2) / m

def r_sisters_diploid(m):
    """Full/half-sib relatedness, diploid, one queen mated to m males with equal paternity."""
    return F(1, 4) + F(1, 4) / m

R_SISTER_TO_BROTHER = F(1, 4)      # haplodiploid: brother has no father
R_OWN_OFFSPRING = F(1, 2)          # worker to own son or daughter

print("m | haplodiploid sisters | diploid sibs | haplodiploid nephews")
for m in (1, 2, 3, 4, 10):
    hs = r_sisters_haplodiploid(m)
    ds = r_sisters_diploid(m)
    nephew = hs / 2
    print(f"{m:>2} | {float(hs):.4f} ({str(hs):>5}) | {float(ds):.4f} ({str(ds):>5}) | {float(nephew):.4f}")

def avg_relatedness(m, f_sisters):
    return f_sisters * r_sisters_haplodiploid(m) + (1 - f_sisters) * R_SISTER_TO_BROTHER

print()
print("Average worker relatedness to brood (haplodiploid) and break-even B/C = 0.5 / r_avg")
for m, f in ((1, F(1, 2)), (1, F(3, 4)), (2, F(3, 4)), (4, F(3, 4))):
    ra = avg_relatedness(m, f)
    print(f"m={m}, sister investment fraction={float(f):.2f}: r_avg={float(ra):.4f}, break-even B/C={float(R_OWN_OFFSPRING/ra):.3f}")

def helping_favoured(B, C, r_brood, r_own=R_OWN_OFFSPRING):
    return r_brood * B > r_own * C

print()
print("B=6 extra siblings per C=5 forgone offspring")
for label, r in (("diploid full sibs", F(1, 2)),
                 ("haplodiploid m=1, 1:1 ratio", avg_relatedness(1, F(1, 2))),
                 ("haplodiploid m=1, 3:1 ratio", avg_relatedness(1, F(3, 4))),
                 ("haplodiploid m=4, 3:1 ratio", avg_relatedness(4, F(3, 4)))):
    print(f"{label:<30} r={float(r):.4f}  favoured={helping_favoured(6, 5, r)}")
```

**Output**

```text
m | haplodiploid sisters | diploid sibs | haplodiploid nephews
 1 | 0.7500 (  3/4) | 0.5000 (  1/2) | 0.3750
 2 | 0.5000 (  1/2) | 0.3750 (  3/8) | 0.2500
 3 | 0.4167 ( 5/12) | 0.3333 (  1/3) | 0.2083
 4 | 0.3750 (  3/8) | 0.3125 ( 5/16) | 0.1875
10 | 0.3000 ( 3/10) | 0.2750 (11/40) | 0.1500

Average worker relatedness to brood (haplodiploid) and break-even B/C = 0.5 / r_avg
m=1, sister investment fraction=0.50: r_avg=0.5000, break-even B/C=1.000
m=1, sister investment fraction=0.75: r_avg=0.6250, break-even B/C=0.800
m=2, sister investment fraction=0.75: r_avg=0.4375, break-even B/C=1.143
m=4, sister investment fraction=0.75: r_avg=0.3438, break-even B/C=1.455

B=6 extra siblings per C=5 forgone offspring
diploid full sibs              r=0.5000  favoured=True
haplodiploid m=1, 1:1 ratio    r=0.5000  favoured=True
haplodiploid m=1, 3:1 ratio    r=0.6250  favoured=True
haplodiploid m=4, 3:1 ratio    r=0.3438  favoured=False
```

**Reading the output**

- With one mate and equal sex ratio, haplodiploidy gives no relatedness advantage over diploid full siblings ($0.5$ in both cases). The break-even $B/C$ is $1.0$ in each.
- Female-biased investment ($3:1$) lowers the break-even to $0.8$. Helping then pays even when the helper rears fewer extra siblings than the offspring she gives up.
- With four mates, the average relatedness falls to about $0.34$ and the break-even rises to about $1.46$. Helping now needs a large ecological benefit.

**Limits of the haplodiploidy hypothesis**

- Termites are fully diploid and eusocial, and many haplodiploid lineages (such as sawflies) are solitary, so haplodiploidy is neither necessary nor sufficient.
- Multiple mating and multiple queens (polygyny) lower the sister relatedness advantage.
- The calculation uses relatedness to the brood. It does not address whether the ecological benefit $b$ is large enough, which depends on nest defence, foraging and survival.

### Lifetime Monogamy and the Key Role of High Relatedness

Comparative analysis across the Hymenoptera (Hughes et al. 2008) reconstructed the ancestral mating system of lineages that evolved eusociality and found that it was monogamy in each case examined. Multiple mating by queens appears to have evolved later, in lineages that already had a workforce of sterile or reproductively restricted workers. Boomsma (2009) formalized this as the lifetime monogamy hypothesis: obligate lifetime monogamy of the parents is the condition under which helpers are as related to siblings as to their own offspring ($r = 0.5$), so that even a modest ecological benefit favours helping.

**Why this fits the chapter theme of sexual selection.** Monogamy removes sexual competition for mates from the helpers' perspective. Once queens mate with a single male for life, a worker's genetic interest is aligned with the queen's. When queens later evolved to mate multiply, the colony was already organized so that workers could not reproduce, so the higher genetic diversity was not undermined by worker–queen conflict.

**Hypotheses for later multiple mating**

- Genetically diverse colonies may resist disease better (a hypothesis in the literature).
- Genetic variety among workers may allow more flexible division of tasks.
- Larger colonies may need more sperm than one male can supply.

[Inference] Because these hypotheses are not mutually exclusive, the relative importance of each likely varies among taxa.

**Example.** A honey bee (*Apis mellifera*) queen mates with on the order of a dozen drones. With equal paternity, worker-to-worker relatedness would be $0.25 + 0.5/12 \approx 0.29$. This is low compared with $0.75$, yet honey bee workers are strongly cooperative. In real colonies paternity is not exactly equal, so actual values differ.

### Ecological Routes and Life-History Prerequisites

Relatedness explains why helping can be favoured. Ecology and life history explain why the benefits $b$ are large and the costs $c$ small.

**Two routes to group formation**

- **Subsocial (family) route.** Parents care for offspring, offspring delay dispersal and help. This is the route followed by most social insects with high relatedness.
- **Parasocial route.** Individuals of the same generation, such as sisters, aggregate and nest together.

**Ecological factors**

| Hypothesis | Core claim | Example |
| --- | --- | --- |
| Ecological constraints | Independent breeding is difficult (scarce nest sites, high mortality), so staying to help is the best option | Cooperative birds, paper wasps |
| Fortress defence (Queller and Strassmann 1998) | Individuals live inside a defendable, food-rich shelter that is costly to lose, so soldiers defend it | Gall aphids, thrips, snapping shrimp, ambrosia beetles |
| Life insurance | A helper that dies mid-task leaves the brood to be completed by others, so larval survival is higher in groups | Paper wasps (*Polistes*) |
| Aridity and food distribution (mole-rats) | Food is patchy and digging is costly in hard soil, so group digging pays | African mole-rats |
| Parental manipulation (Alexander 1974) | Parents coerce offspring into helping | Proposed for some insects |

These are not mutually exclusive. Queller and Strassmann (1998) contrasted "fortress defenders" with "life insurers" as two ecological pathways. [Inference] Most real transitions probably combined high relatedness with at least one ecological benefit.

**Key Points**

- High relatedness lowers the benefit needed for helping to pay. High ecological benefit lowers the relatedness needed.
- The two factors together determine whether $rb > c$.

### Pathway to Complex Eusociality

```mermaid
flowchart TD
    A["Solitary ancestor"] --> B["Parental care of offspring at a defended nest"]
    B --> C["Offspring delay dispersal and stay as helpers in a family group"]
    C --> D{"High relatedness such as lifetime monogamy, or costly independent breeding?"}
    D -- "Yes" --> E["Helping becomes favoured: rb > c"]
    D -- "No" --> X["Group living stays facultative or breaks down"]
    E --> F["Reproductive division of labour: queen and totipotent workers"]
    F --> G["Conflict suppression: policing, queen signals, worker sterility"]
    G --> H["Irreversible castes and colony-level adaptation: superorganism"]
```

**Transitions in individuality.** Eusociality is often treated as a major evolutionary transition (Maynard Smith and Szathmáry 1995) in which a group of individuals becomes a higher-level entity, a superorganism. Such transitions need conflict among group members to be suppressed. Transitions among relatives of one species, as in eusociality, are called fraternal transitions, in contrast to egalitarian ones among unrelated partners (Queller 1997).

### Conflict and Its Suppression

Even in a closely related colony, genetic interests diverge. Conflicts include:

- **Who produces males.** In a single-mated haplodiploid colony, a worker's relatedness is $0.5$ to her own sons, $0.375$ to her sister's sons (nephews) and $0.25$ to the queen's sons (her brothers). The queen is related to her own sons by $0.5$ and to workers' sons (grandsons) by $0.25$. Workers might therefore prefer to produce sons themselves, while the queen prefers that workers do not.
- **Sex ratio.** The queen favours equal investment in each sex while workers in a single-mated colony favour a $3:1$ female-biased ratio.

**Mechanisms that reduce conflict**

- **Worker policing.** Workers destroy eggs laid by other workers. This is favoured when the queen mates with more than two males, because then workers are more related to the queen's sons than to other workers' sons (nephew relatedness $0.125 + 0.25/m$ falls below $0.25$ when $m > 2$).
- **Queen signals.** Queen pheromones may act as honest signals of fertility that workers use to refrain from reproducing, rather than as control (Keller and Nonacs 1993). The interpretation varies among species.
- **Worker sterility.** When workers lose ovaries or the ability to mate, conflict over reproduction disappears. This is common in advanced species.
- **Early commitment.** Lifetime monogamy aligns interests at the outset.

### Caste Determination and Developmental Mechanisms

A caste is a group of individuals specialized in a task. Eusocial species differ in how castes are produced.

- **Environmental or nutritional.** In honey bees, larvae fed royal jelly develop as queens, while others become workers. Experimentally silencing a DNA methyltransferase gene (*Dnmt3*) shifted larvae toward the queen phenotype (Kucharski et al. 2008), implicating epigenetic regulation.
- **Genetic influences.** Some species show genetic biases toward caste, with variation that depends on the species.
- **Hormones.** Juvenile hormone and vitellogenin (an egg-yolk protein) are involved in caste-related physiology in several insects.

**Reproductive ground plan hypothesis.** This proposal (West-Eberhard; Amdam and colleagues) holds that the physiology of the solitary ancestor's reproductive cycle, switching between egg-laying and brood-care phases, was repurposed so that queens express the egg-laying phase and workers the care phase. [Inference] Comparative genomic studies suggest that both conserved and lineage-specific genetic changes accompany eusociality, though the generality of any single pathway remains under investigation.

### Case Studies

**Paper wasps (*Polistes*).** Workers are totipotent, meaning they can still become queens. Foundresses may nest in groups, and subordinates may inherit the nest when the dominant female dies. These features illustrate the life-insurance and nest-inheritance routes.

**Sweat bees (Halictidae).** Some species show social polymorphism within a species. For example, *Halictus rubicundus* populations nest solitarily in cool climates and eusocially in warmer ones (Eickwort et al. 1996). Phylogenetic work shows several secondary losses of eusociality in the family (Wcislo and Danforth 1997), so reversions occur where castes are not morphologically fixed.

**Ants.** Ants originated more than 100 million years ago and have a single origin of eusociality. Species differ widely in queen number and mating number. Some leafcutter ants have multiply mated queens, consistent with the later evolution of multiple mating.

**Honey bees.** *Apis mellifera* has morphologically distinct queens and workers, and workers that police one another's eggs, which is consistent with the multiple-mating policing argument.

**Termites.** Termites are diploid, and a colony is headed by a reproductive king and queen. They live in wood or other resources that provide both food and shelter, which aligns with the fortress-defence idea. Inbreeding and chromosomal rearrangements have also been proposed as relatedness-raising factors in some lineages. [Inference] These proposals are not universally accepted.

**Naked mole-rats.** Colonies typically contain tens to a few hundred animals, with a single breeding female. Early genetic work (Reeve et al. 1990) reported very high relatedness within colonies, attributed to inbreeding. Ecological explanations such as the aridity and food-distribution hypothesis are also proposed.

**Snapping shrimp (*Synalpheus*).** Duffy (1996) reported eusociality in a coral-reef shrimp that lives in sponges, which function as a defendable resource, in line with the fortress-defence hypothesis.

### The Inclusive Fitness Debate

**Position critical of inclusive fitness (Nowak, Tarnita and Wilson 2010).** These authors argued that inclusive fitness theory is not needed and that standard population-genetic models, with ecological conditions such as a defendable nest and the genetic variants that suppress dispersal, explain the origin of eusociality.

**Responses (Abbot et al. 2011, and others).** A large group of researchers argued that the critique misrepresented inclusive fitness theory and that empirical work, particularly the monogamy finding, supports a central role for relatedness.

**Where the debate stands.** Many researchers treat Hamilton's rule as a general organizing framework, with disputes about its formulation, the role of group-level selection and how best to model each transition. The disagreement is documented in the literature and is not fully resolved.

### Comparison of Hypotheses

| Hypothesis | Emphasises | Strength | Limitation |
| --- | --- | --- | --- |
| Haplodiploidy | Relatedness of $0.75$ among sisters | Intuitive link between genetics and helping | Termites are diploid; sex-ratio and multiple-mating complications |
| Lifetime monogamy | High symmetrical relatedness | Supported by ancestral-state reconstructions in the Hymenoptera | Requires correct reconstruction of ancestral states |
| Ecological constraints | Costs of independent breeding | Explains why helpers stay | Does not alone explain sterility |
| Fortress defence | Defendable resource | Fits gall insects, shrimp, termites | Not all eusocial species live in fortresses |
| Life insurance | Assured brood survival | Fits primitively social wasps | Weaker for advanced species |
| Standard natural selection model | Ecological conditions and allele dynamics | Alternative formalism | Disputed as a replacement for inclusive fitness |

### Common Misconceptions

- **"Haplodiploidy caused eusociality."** It can raise relatedness under single mating, but diploid termites are eusocial and many haplodiploid groups are not.
- **"All members of a eusocial colony are sterile."** The queen and some workers (in many species) reproduce, and workers of primitively eusocial species often retain reproductive ability.
- **"Workers are acting for the good of the colony."** A helping allele spreads because of its effect on relatives' reproduction. The group benefit is a consequence.
- **"Eusociality is irreversible."** Secondary loss of eusociality has been documented in sweat bees.
- **"Termites are social ants."** Termites belong to a different order, are diploid and evolved eusociality independently.

### Caveats on Evidence

- Ancestral-state reconstructions depend on the phylogeny used and on how mating systems are inferred.
- Relatedness estimates depend on assumptions such as equal paternity, which real colonies often violate.
- Models predict conditions under which helping is favoured. Actual transitions occurred once in deep time, so tests rely on comparative methods and living intermediates. Outcomes may differ across lineages.

### Checkpoints

Try each before moving on. Brief answers follow.

1. In a haplodiploid species with a singly mated queen, what is a worker's relatedness to her sister, her brother, and her own son?
2. A queen mates with $3$ males with equal paternity. What is worker-to-worker relatedness in a haplodiploid species?
3. Why does a $1:1$ investment ratio remove the haplodiploid advantage for a worker in a singly mated colony?
4. Why is the existence of eusocial termites a problem for a pure haplodiploidy explanation?

**Answers**

1. Sister $0.75$, brother $0.25$, own son $0.5$.
2. $0.25 + 0.5/3 \approx 0.417$.
3. The average of $0.75$ and $0.25$ weighted equally is $0.5$, equal to relatedness to her own offspring.
4. Termites are diploid, so eusociality can evolve without a haplodiploid relatedness asymmetry.

**Conclusion**

Eusociality evolved from ancestors with parental care when helping at the nest paid off in inclusive fitness. High relatedness, especially from lifetime monogamy, and large ecological benefits, such as a defendable resource or costly independent breeding, both contribute. Once workers lose the ability to reproduce, conflicts are reduced and multiple mating can evolve. Haplodiploidy is neither necessary nor sufficient, and the role of inclusive fitness theory in the formal explanation continues to be debated.

**Related Topics**

- Hamilton's rule extensions, synergy and the Price equation
- Sex-ratio theory, including local mate competition and split sex ratios
- Cooperative breeding in birds and mammals, including reproductive skew
- Major evolutionary transitions: multicellularity and endosymbiosis
- Caste determination, epigenetics and the genomics of social insects
- Social parasitism and the evolution of conflict in insect societies
- Colony-level selection and superorganism theory
- Disease defence and social immunity in insect colonies