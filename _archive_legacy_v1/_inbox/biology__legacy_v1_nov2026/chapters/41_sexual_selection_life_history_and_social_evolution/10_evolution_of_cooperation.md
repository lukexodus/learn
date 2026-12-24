## Evolution of Cooperation


### Learning Path and Prerequisites

Cooperation is easy to describe but hard to explain with natural selection. Four building blocks are needed first, in this order:

1. **Fitness and payoff.** Fitness is an individual's expected genetic contribution to future generations. It is usually measured as lifetime offspring number. A payoff is the fitness change an individual gets from one interaction. We need this first because every model of cooperation is a bookkeeping of fitness costs and benefits.
2. **Strategy and evolutionarily stable strategy (ESS).** A strategy is a heritable rule for behaving. An ESS is a strategy that, once common, cannot be displaced by any rare alternative strategy. We need this second because "does cooperation evolve?" becomes "is cooperation an ESS, or can it invade?"
3. **Relatedness ($r$).** $r$ is the probability that two individuals carry the same allele (a variant of a gene) because of common descent, measured relative to the population average. We need this third because it connects an individual's fitness to its relatives' fitness.
4. **Nash equilibrium.** A Nash equilibrium is a set of strategies in which no player gains by switching alone. An ESS is a refinement of it.

**Key Points**

- **Cooperation** is a behaviour that benefits another individual (the recipient) and that evolved at least partly because of that benefit.
- **Altruism** is the subset of cooperation in which the actor pays a fitness cost.
- The core problem is that a cheater who receives help but never pays should out-reproduce a cooperator, so cooperation needs a mechanism that makes it pay, directly or indirectly.

### The Puzzle, Concretely

**Example: vampire bats.** A common vampire bat (*Desmodus rotundus*) that fails to feed for about two nights can starve. Roost-mates regurgitate blood to hungry bats, at a cost to the donor. Field and captive studies (Wilkinson 1984; Carter and Wilkinson 2013) found that sharing is predicted by both kinship and prior help received, even after controlling for relatedness.

**Example: Belding's ground squirrels.** Individuals that give alarm calls draw attention to themselves. Sherman (1977) found that calling is more frequent among females with relatives nearby.

**Abstracting the principle.** In both cases a trait lowers the actor's own survival or reproduction while raising someone else's. A mutant "never help" allele would therefore spread by ordinary selection unless something compensates. Each mechanism below is a different answer to what that compensation is.

### Classifying Social Behaviours

Hamilton's classification sorts a behaviour by its fitness effect on the actor and on the recipient.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 330" width="560" height="330" role="img" aria-label="Four social behaviours classified by actor and recipient fitness effects">
<rect width="560" height="330" fill="#ffffff" />
<text x="280" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Hamilton's Four Social Behaviours (svg_diagram)</text>
<text x="230" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Recipient: fitness gain (+)</text>
<text x="440" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Recipient: fitness loss (−)</text>
<text x="70" y="140" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Actor: gain (+)</text>
<text x="70" y="260" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Actor: cost (−)</text>
<rect x="130" y="80" width="200" height="110" fill="#d9f2d9" stroke="#2f6b2f" stroke-width="2" />
<text x="230" y="125" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1b3d1b">Mutual benefit</text>
<text x="230" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1b3d1b">Both gain (cooperation)</text>
<rect x="340" y="80" width="200" height="110" fill="#ffe3cc" stroke="#a5500f" stroke-width="2" />
<text x="440" y="125" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#5a2c05">Selfishness</text>
<text x="440" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#5a2c05">Actor gains at recipient's expense</text>
<rect x="130" y="200" width="200" height="110" fill="#d6e6fb" stroke="#1f4f99" stroke-width="2" />
<text x="230" y="245" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#10294f">Altruism</text>
<text x="230" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#10294f">Actor pays, recipient gains</text>
<rect x="340" y="200" width="200" height="110" fill="#eadcf5" stroke="#6a2f99" stroke-width="2" />
<text x="440" y="245" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#35154f">Spite</text>
<text x="440" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#35154f">Both lose</text>
</svg>

**Key Points**

- Mutual benefit and altruism are both forms of cooperation. Only altruism is costly to the actor and so is the hard evolutionary case.
- These categories describe fitness consequences, not intentions or emotions. They are defined by lifetime fitness effects, not by one interaction.
- "Spite" is evolutionarily stable only under special conditions, for example when the harmed individuals are less related to the actor than average.

### Mechanism Map

The mechanisms below are not mutually exclusive. A real system usually involves several. This flowchart is a simplified guide, not a diagnostic procedure.

```mermaid
flowchart TD
    A["Cooperative behaviour observed"] --> B{"Do actor and recipient share the relevant gene copies?"}
    B -- "Yes" --> K["Kin selection: rb > c"]
    B -- "No" --> C{"Are interactions repeated?"}
    C -- "Yes, same partners" --> D["Direct reciprocity: w > c/b"]
    C -- "Yes, observed by others" --> E["Indirect reciprocity: q > c/b"]
    C -- "No" --> F{"Is the benefit private or self-enforced?"}
    F -- "Yes" --> G["By-product mutualism or synergy"]
    F -- "No" --> H["Partner choice, sanctions, policing, network structure, group selection"]
```

### Kin Selection and Inclusive Fitness

**Concrete idea first.** An allele for helping a sibling can spread even if the helper never reproduces, because the sibling carries a copy of that allele with probability $0.5$. The helper's genes still pass on through the relative.

**Hamilton's rule.** A gene for helping is favoured by selection when

$$rb > c$$

where:

- $c$ is the fitness cost to the actor, measured in lost offspring.
- $b$ is the fitness benefit to the recipient, measured in gained offspring.
- $r$ is the relatedness between actor and recipient.

Rearranged, helping is favoured when $b/c > 1/r$.

**Inclusive fitness.** This is the actor's own fitness effect (a loss of $c$) plus its effects on relatives weighted by relatedness (a gain of $rb$). Selection favours the behaviour when the net sum $-c + rb$ is positive. Individuals behave as if maximizing inclusive fitness, though no individual needs to calculate it.

**Typical relatedness values (diploid unless stated)**

| Relationship | $r$ |
| --- | --- |
| Parent–offspring | $0.5$ |
| Full siblings | $0.5$ |
| Half-siblings | $0.25$ |
| Grandparent–grandchild | $0.25$ |
| Aunt/uncle–niece/nephew | $0.25$ |
| First cousins | $0.125$ |
| Haplodiploid full sisters (same father) | $0.75$ |
| Haplodiploid sister–brother | $0.25$ |

**Worked example.** Suppose helping a full sibling costs the helper $c = 1$ offspring and gives the sibling $b = 4$ extra offspring.

- Siblings, $r = 0.5$: $rb = 2 > c = 1$, so helping is favoured.
- First cousins, $r = 0.125$: $rb = 0.5 < c = 1$, so helping is not favoured.
- The break-even benefit-to-cost ratio is $b/c = 2$ for siblings and $b/c = 8$ for first cousins.

**Sketch of a derivation (Price equation).** The Price equation partitions evolutionary change. Ignoring transmission bias, the change in the mean value $\bar{z}$ of a trait (here, a gene's tendency to cause helping) is

$$\bar{w}\,\Delta\bar{z} = \text{Cov}(w_i, z_i)$$

If an individual's fitness is $w_i = w_0 - c\,z_i + b\,z_i'$, where $z_i'$ is the partner's trait value, then

$$\text{Cov}(w_i, z_i) = -c\,\text{Var}(z) + b\,\text{Cov}(z_i', z_i) = \text{Var}(z)\,(-c + rb)$$

with $r = \text{Cov}(z_i', z_i)/\text{Var}(z)$. Selection favours helping when $-c + rb > 0$. This shows that $r$ is a statistical association between the actor's genotype and the recipient's genotype, so it need not come from a family tree.

**How individuals can direct help toward relatives (kin recognition)**

- **Spatial or context cues.** Treat whoever is in the nest or neighbourhood as kin, which works when dispersal is limited.
- **Familiarity.** Learn the identity of individuals encountered early in life.
- **Phenotype matching.** Compare another individual's cues, such as odour, with a learned template of one's own or one's relatives' cues.
- **Recognition alleles.** A gene that directly tags and recognizes carriers of itself (see greenbeard genes below).

**Limits of the simple rule.** When offspring do not disperse, relatives are neighbours. This can raise $r$, but relatives also compete for the same local resources, which can cancel the benefit of helping (Taylor 1992). Selection on cooperation therefore depends on both relatedness and the scale of competition.

**Haplodiploidy and eusociality.** In ants, bees and wasps, females are diploid and males are haploid. Full sisters sharing one father have $r = 0.75$, because they share all paternal genes and half of maternal genes. This was proposed as an explanation for why eusociality (colonies with sterile or non-reproducing workers) arose repeatedly in the Hymenoptera.

- The same workers are only $r = 0.25$ related to their brothers, which weakens the argument when the sex ratio is even.
- Comparative evidence (Hughes et al. 2008) indicates that single mating by the queen was the ancestral state in Hymenopteran lineages that evolved eusociality. This supports the importance of high relatedness, though not necessarily via haplodiploidy specifically.
- Termites are fully diploid and eusocial, so haplodiploidy is not required.

**Controversy.** Nowak, Tarnita and Wilson (2010) argued that inclusive fitness theory is not needed to explain eusociality. Abbot et al. (2011) rebutted this, and the disagreement is documented in the literature. Many researchers regard Hamilton's rule as general, while debating how it should be formulated and applied.

### Game Theory: The Prisoner's Dilemma

**Concrete example.** Two individuals each choose to cooperate ($C$) or defect ($D$). The payoffs below are in fitness units, with the row player's payoff listed first.

|  | Partner $C$ | Partner $D$ |
| --- | --- | --- |
| **Actor $C$** | $R, R$ | $S, T$ |
| **Actor $D$** | $T, S$ | $P, P$ |

Payoff names:

- $T$ is the temptation to defect.
- $R$ is the reward for mutual cooperation.
- $P$ is the punishment for mutual defection.
- $S$ is the sucker's payoff.

A Prisoner's Dilemma requires $T > R > P > S$. Many analyses also require $2R > T + S$, so that alternating exploitation does not beat steady cooperation.

**Why defection wins in a one-shot game.** Whatever the partner does, defecting pays more ($T > R$ if the partner cooperates, $P > S$ if the partner defects). So $D$ is a dominant strategy and mutual defection is the unique Nash equilibrium and ESS, even though mutual cooperation pays both players more.

**Related games**

- **Snowdrift (Hawk–Dove-like) game**, $T > R > S > P$: it pays to cooperate when the partner defects. This favours stable coexistence of cooperators and defectors.
- **Stag Hunt**, $R > T > P > S$: mutual cooperation and mutual defection are both stable, so cooperation can be trapped or reached depending on starting frequencies.
- **Public goods game with $n$ players:** each contributes cost $c$ (or nothing), the total is multiplied by $m$ with $1 < m < n$, and the result is shared equally. A contributor's net payoff change is $mc/n - c < 0$, so contributing loses privately although everyone gains if all contribute.

### Direct Reciprocity

**Idea.** Repeated interaction lets partners condition their behaviour on past behaviour. Defectors can then be punished by withdrawing cooperation, as proposed by Trivers (1971).

**Iterated Prisoner's Dilemma and Tit-for-Tat.** In computer tournaments (Axelrod and Hamilton 1981; Axelrod 1984), the winning entry was Tit-for-Tat (TFT):

1. Cooperate on the first round.
2. Afterwards copy the partner's previous move.

Axelrod summarized the features of successful strategies as nice (never defect first), retaliatory (punish defection), forgiving (return to cooperation after the partner does) and clear (easy for partners to read).

**Condition for TFT to resist invasion by always-defect (ALLD).** Let $w$ be the probability that another round follows each round. The expected number of rounds is $1/(1-w)$. A TFT pair earns $R$ every round, so its total is $R/(1-w)$. ALLD against TFT earns $T$ once and then $P$ forever:

$$T + \frac{wP}{1-w}$$

TFT is stable against ALLD when

$$\frac{R}{1-w} > T + \frac{wP}{1-w} \quad\Longleftrightarrow\quad w > \frac{T-R}{T-P}$$

With $T=5$, $R=3$, $P=1$: $w > (5-3)/(5-1) = 0.5$. For a "donation game" (cooperating costs $c$ and gives the partner benefit $b$, so $R = b - c$, $S = -c$, $T = b$, $P = 0$), this becomes

$$w > \frac{c}{b}$$

**Worked example (10 fixed rounds).** Use $T=5$, $R=3$, $P=1$, $S=0$ and three strategies: always cooperate (ALLC), ALLD and TFT. Each total is for the row strategy against the column strategy.

| Row strategy vs. column | ALLC | ALLD | TFT |
| --- | --- | --- | --- |
| ALLC | $30$ | $0$ | $30$ |
| ALLD | $50$ | $10$ | $14$ |
| TFT | $30$ | $9$ | $30$ |

How the key entries arise:

- ALLD vs. TFT: ALLD earns $5$ in round 1 (TFT cooperates), then both defect for $9$ rounds ($1$ each), giving $5 + 9 = 14$. TFT earns $0 + 9 = 9$.
- TFT vs. TFT: $10 \times 3 = 30$.

Using only TFT and ALLD, with $x$ the frequency of TFT:

- ALLD resists invasion by TFT because $P$ against ALLD ($10$) exceeds TFT's payoff against ALLD ($9$).
- TFT resists invasion by ALLD because TFT's payoff against TFT ($30$) exceeds ALLD's payoff against TFT ($14$).

Both are stable (bistability). The threshold frequency where payoffs are equal is

$$30x + 9(1-x) = 14x + 10(1-x) \;\Rightarrow\; 17x = 1 \;\Rightarrow\; x^* = \frac{1}{17} \approx 0.059$$

TFT spreads from any starting frequency above about $5.9\%$ and disappears below it. Cooperation can therefore invade a defecting population only if reciprocators arrive in a cluster rather than singly. This is why assortment (reciprocators meeting each other more than by chance) appears repeatedly in cooperation theory.

**Code: payoff matrix and replicator dynamics.** Replicator dynamics models strategy frequencies, where a strategy's share grows in proportion to how much its payoff exceeds the population average:

$$\dot{x}_i = x_i\,(f_i - \bar{f})$$

```python
import numpy as np

T, R, P, S = 5, 3, 1, 0
PAYOFF = {("C", "C"): (R, R), ("C", "D"): (S, T),
          ("D", "C"): (T, S), ("D", "D"): (P, P)}

def allc(my_hist, opp_hist): return "C"
def alld(my_hist, opp_hist): return "D"
def tft(my_hist, opp_hist):  return opp_hist[-1] if opp_hist else "C"

def play(strat_a, strat_b, rounds):
    ha, hb = [], []
    sa = sb = 0
    for _ in range(rounds):
        a = strat_a(ha, hb)
        b = strat_b(hb, ha)
        pa, pb = PAYOFF[(a, b)]
        sa += pa
        sb += pb
        ha.append(a)
        hb.append(b)
    return sa, sb

strategies = {"ALLC": allc, "ALLD": alld, "TFT": tft}
names = list(strategies)
rounds = 10
M = np.zeros((3, 3), dtype=int)
for i, ni in enumerate(names):
    for j, nj in enumerate(names):
        M[i, j] = play(strategies[ni], strategies[nj], rounds)[0]
print(names)
print(M)

def replicator(A, x0, steps=5000, dt=0.01):
    x = np.array([x0, 1.0 - x0])
    for _ in range(steps):
        f = A @ x
        x = x + dt * x * (f - x @ f)
        x = np.clip(x, 0, None)
        x = x / x.sum()
    return x

# 2x2 subgame: TFT (index 0) vs ALLD (index 1)
A = np.array([[M[2, 2], M[2, 1]],
              [M[1, 2], M[1, 1]]], dtype=float)
print(A)
print("threshold x* =", (A[1, 1] - A[0, 1]) / ((A[0, 0] - A[1, 0]) - (A[0, 1] - A[1, 1])))
for x0 in (0.03, 0.10):
    print(x0, np.round(replicator(A, x0), 3))
```

**Output**

```text
['ALLC', 'ALLD', 'TFT']
[[30  0 30]
 [50 10 14]
 [30  9 30]]
[[30.  9.]
 [14. 10.]]
threshold x* = 0.058823529411764705
0.03 [0. 1.]
0.1 [1. 0.]
```

The last two lines show the final strategy frequencies, TFT first. Starting TFT at $3\%$ leads to ALLD taking over. Starting TFT at $10\%$ leads to TFT taking over. This output was produced by running the script above.

**Important refinements**

- **Noise.** If moves are occasionally misperceived or mistaken, two TFT players can fall into long cycles of mutual retaliation. Generous TFT (forgiving some defections) and Win-Stay, Lose-Shift ("Pavlov": repeat your move if the last payoff was $R$ or $T$, otherwise switch) cope better with errors (Nowak and Sigmund 1993).
- **Neutral drift cycle.** When defection is rare, ALLC does as well as TFT and can drift in, which opens the door to ALLD. The classic cycle is shown below.
- **Zero-determinant strategies** (Press and Dyson 2012) are memory-one strategies that can enforce a linear relationship between the two players' payoffs. Their evolutionary success in populations is limited, depending on the model.
- **Known end point.** If both players are rational and know the final round, backward induction predicts defection in every round. Real animals rarely know the horizon, and the condition $w > c/b$ treats the horizon as uncertain.

```mermaid
flowchart LR
    ALLD["ALLD: always defect"] -->|"cluster of reciprocators above threshold"| TFT["TFT: reciprocator"]
    TFT -->|"neutral drift when defection is rare"| ALLC["ALLC: always cooperate"]
    ALLC -->|"exploited by defectors"| ALLD
```

**Evidence in animals.** Reciprocity has been reported in vampire bat food sharing, in predator inspection in sticklebacks (Milinski 1987) and in grooming in primates. A review of the literature (Clutton-Brock 2009) concluded that clear evidence for strict reciprocity in non-human animals is limited compared with the evidence for kin selection and mutualism. Many putative cases may be explained by other mechanisms such as by-product benefits or partner choice.

### Indirect Reciprocity

**Idea.** Helping someone can raise your reputation, which leads third parties to help you later. The helped individual need not be the one who reciprocates.

**Image scoring.** Each individual has a public score that rises when it helps and falls when it refuses. Donors help recipients with good scores. The condition for cooperation to be favoured is

$$q > \frac{c}{b}$$

where $q$ is the probability that a donor knows a recipient's reputation. Higher information about reputation, such as through gossip, makes cooperation easier.

**Limits.** Modelling shows that pure image scoring is not generally evolutionarily stable, because refusing to help a bad-reputation recipient can itself lower a donor's score. More sophisticated norms ("standing", "stern judging") separate justified from unjustified refusals, though they require more complex information.

**Example: cleaner fish.** Bshary and Grutter (2006) found that cleaner wrasse (*Labroides dimidiatus*) cheat less, by feeding less on client mucus, when potential client bystanders are watching. This is consistent with reputation effects.

**Key Points**

- Indirect reciprocity needs memory, observation or communication of past behaviour.
- It is regarded as especially important in humans, where language spreads reputation information cheaply.

### Network (Spatial) Reciprocity

**Idea.** When individuals interact only with neighbours, cooperators can form clusters in which they mostly meet other cooperators. Nowak and May (1992) showed in a spatial Prisoner's Dilemma that cooperators and defectors can coexist in shifting patterns.

**Condition.** For a population on a regular network where each individual has $k$ neighbours, and under death–birth updating in the Ohtsuki et al. (2006) analysis, cooperation is favoured when

$$\frac{b}{c} > k$$

Sparser networks (smaller $k$) therefore favour cooperation. The result depends on the update rule and on the network structure, and other update rules give different conditions.

### Multilevel (Group) Selection

**Idea.** Selection acts at more than one level. Within a group, defectors out-compete cooperators. Between groups, groups with more cooperators out-produce groups with fewer. Cooperation spreads if between-group selection outweighs within-group selection.

**Price equation with groups.** Writing $W_k$ and $Z_k$ for the mean fitness and mean trait value in group $k$:

$$\bar{w}\,\Delta\bar{z} = \text{Cov}_k(W_k, Z_k) + E_k\left[\text{Cov}_j(w_{jk}, z_{jk})\right]$$

The first term is selection between groups and the second is selection within groups. Cooperation requires the first (positive) term to exceed the second (typically negative) term.

**Worked example (Simpson's paradox).** Let fitness be $1 + p - 0.1\,\mathbb{1}_C$, where $p$ is the fraction of cooperators in the group and $\mathbb{1}_C$ is $1$ for cooperators. Cooperators pay $c=0.1$ and every group member gains from the cooperators present.

- Group 1: $10$ individuals, $8$ cooperators and $2$ defectors, so $p = 0.8$. Cooperator fitness is $1.7$ and defector fitness is $1.8$.
- Group 2: $10$ individuals, $2$ cooperators and $8$ defectors, so $p = 0.2$. Cooperator fitness is $1.1$ and defector fitness is $1.2$.

Offspring produced:

- Group 1: cooperators $8 \times 1.7 = 13.6$, defectors $2 \times 1.8 = 3.6$.
- Group 2: cooperators $2 \times 1.1 = 2.2$, defectors $8 \times 1.2 = 9.6$.
- Total offspring: $13.6 + 3.6 + 2.2 + 9.6 = 29$, of which cooperators are $15.8$.

The cooperator frequency rises from $10/20 = 0.5$ to $15.8/29 \approx 0.545$, although defectors do better inside both groups.

**A quantitative condition.** In one model (Traulsen and Nowak 2006) with $m$ groups of maximum size $n$, cooperation is favoured when

$$\frac{b}{c} > 1 + \frac{n}{m}$$

**Key Points**

- Multilevel selection and kin selection are widely regarded as mathematically related ways of partitioning the same selection process. Which is more useful in a given case is debated.
- Groups must be structured so that cooperators are clustered, so that variation between groups exists.

### Mutualism, Partner Choice and Sanctions

Mutualisms are cooperation between members of different species. They are vulnerable to cheating, since a partner might take rewards without paying.

**Routes to stable mutualism**

- **By-product benefits.** An individual's selfish action incidentally benefits others, so there is no cost to explain.
- **Partner fidelity feedback** (Sachs et al. 2004). If a host's fitness and its partner's fitness are tied together over time, such as when symbionts are transmitted vertically, helping the host helps the partner.
- **Partner choice.** Individuals switch to better partners and so reward cooperators.
- **Sanctions.** Hosts reduce the fitness of non-cooperating partners.
- **Biological markets** (Noë and Hammerstein 1994). Partners trade commodities and prices respond to supply and demand.

**Examples**

- **Legume–rhizobia.** Experiments (Kiers et al. 2003) indicate that soybean plants reduce rhizobia reproduction in nodules that fix little nitrogen.
- **Mycorrhizal fungi.** Kiers et al. (2011) reported that plants allocate more carbon to fungal partners that supply more phosphorus, and fungi reciprocate by supplying more to better-rewarding hosts.
- **Yucca and yucca moths.** The moth pollinates but also lays eggs in the flower. Yucca plants have been reported to abort flowers that receive too many eggs, limiting exploitation.
- **Endosymbiosis.** Mitochondria and chloroplasts originated from once-free-living cells and now function as organelles. This is a major example of conflict being suppressed by tight fitness alignment.

### Enforcement: Policing and Punishment

Policing means actively suppressing selfish behaviour by others. It is favoured when selfish behaviour reduces the group's productivity enough that suppressing it raises the policer's inclusive fitness.

**Worked example: worker policing in honey bees (Ratnieks 1988).** Workers can lay unfertilized (male) eggs, and they can also eat each other's eggs. Take a queen mated with $m$ males, with equal sperm use:

- Relatedness between two workers is $r_{ws} = 0.25 + 0.5/m$. The $0.25$ is the maternal contribution, and $0.5/m$ is the paternal contribution weighted by the chance they share a father.
- A worker's relatedness to a nephew (the son of a sister) is half of that, $r_{wn} = 0.125 + 0.25/m$, because the nephew is haploid and carries half of its mother's genes.
- A worker's relatedness to the queen's sons (the worker's brothers) is $0.25$.

| Queen mating number $m$ | $r_{wn}$ | Compared with brothers ($0.25$) |
| --- | --- | --- |
| 1 | $0.375$ | Nephews preferred |
| 2 | $0.25$ | Equal |
| 3 | $\approx 0.208$ | Brothers preferred, policing favoured |
| 10 | $0.15$ | Brothers preferred, policing favoured |

When queens mate more than twice, workers are more related to the queen's sons than to workers' sons, so each worker gains by destroying other workers' eggs. This is consistent with the observation that worker policing is common in species with multiple mating by the queen.

**Punishment in humans.** In public goods experiments, participants often pay to punish low contributors, and contributions rise when punishment is available (Fehr and Gächter 2002). Costly punishment is itself a cooperative act that needs explaining, because the punisher pays and everyone benefits.

**Cancer as failed policing.** Multicellular organisms have mechanisms such as immune surveillance and programmed cell death that suppress cells that proliferate selfishly. Cancer can be viewed as a breakdown in this enforcement.

### Eusociality and Cooperative Breeding

**Eusociality** is defined by cooperative brood care, overlapping generations and a reproductive division of labour in which some individuals largely forgo reproduction.

- **Insects:** ants, many bees and wasps, and termites.
- **Mammals:** naked mole-rats (*Heterocephalus glaber*) and Damaraland mole-rats.
- **Crustaceans:** some snapping shrimp of the genus *Synalpheus*.

**Cooperative breeding** is a looser form in which non-breeding helpers assist others' offspring, found in birds such as Florida scrub-jays and in mammals such as meerkats.

**Factors implicated:**

- High relatedness among group members, as in single mating and offspring remaining with parents.
- Ecological constraints that make independent breeding difficult, such as scarce territories.
- Defendable, long-lasting resources such as a nest site or a food-rich burrow system.

### Cooperation Among Microbes

Microbes provide experimentally tractable tests of theory.

- **Siderophore production in *Pseudomonas*.** These bacteria secrete iron-scavenging molecules that benefit neighbours. Griffin, West and Buckling (2004) found that cooperation is favoured when relatedness between interacting cells is high.
- **Yeast and sucrose.** Greig and Travisano (2004) showed that cells making the enzyme invertase, which breaks down sucrose, can be exploited by non-producing cheaters, and that cooperators and cheaters can coexist.
- ***Dictyostelium discoideum* (social amoeba).** When starved, cells aggregate into a fruiting body in which some cells form a sterile stalk and others become spores. Mixed-genotype aggregates (chimeras) allow cheating.
- ***Myxococcus xanthus*.** Social bacteria that form fruiting bodies, with cheater strains that over-produce spores in mixtures.
- **Quorum sensing.** Cells release signalling molecules, and a population-wide response occurs when the density of signal exceeds a threshold. Signalling and the public goods it controls are exposed to cheaters.

### Greenbeard Genes

A greenbeard gene is a single gene, or tightly linked genes, that (1) produces a perceptible trait, (2) enables recognition of that trait in others, and (3) causes preferential help toward those who have it. Because the gene recognizes copies of itself directly, helping does not depend on pedigree relatedness.

- Proposed examples include the *csA* gene in *Dictyostelium* (Queller et al. 2003) and the *Gp-9* supergene in fire ants (Keller and Ross 1998). Interpretations of both are debated.
- Greenbeards are theoretically vulnerable to "falsebeards" that display the trait without giving help, so they may be rare in nature. [Inference]

### Human Cooperation

Human cooperation with unrelated individuals, in large groups and at a cost to the actor, is unusual in scale. Candidate explanations combine mechanisms covered above:

- Direct and indirect reciprocity, supported by language and memory of reputation.
- Costly punishment and social norms that enforce cooperation.
- Cultural group selection, where groups with more cooperative norms outcompete others. Models exist, but the strength of the empirical support is debated.

[Inference] Human cooperation most likely reflects several of these mechanisms acting together, with the relative contribution varying across societies. The weight of each is an open research question.

### Comparison of Mechanisms

| Mechanism | Key condition | Main requirement | Example |
| --- | --- | --- | --- |
| Kin selection | $rb > c$ | Recognition or assortment of relatives | Alarm calling, helpers at the nest |
| Direct reciprocity | $w > c/b$ | Repeated encounters, memory | Food sharing in vampire bats |
| Indirect reciprocity | $q > c/b$ | Reputation information | Cleaner fish with an audience |
| Network reciprocity | $b/c > k$ | Local interactions, few neighbours | Structured microbial populations |
| Multilevel selection | $b/c > 1 + n/m$ (one model) | Variation between groups | Social amoebae, colonies |
| By-product mutualism | Self-interest | No cost to explain | Group vigilance as a side effect |
| Sanctions and partner choice | Detectable cheating, alternatives available | Ability to punish or switch | Legume–rhizobia, yuccas |
| Policing | Policer's inclusive fitness rises | Detectable selfish acts | Honey bee egg eating |

### Common Misconceptions

- **"Altruism evolves for the good of the species."** Models require a mechanism that increases the inclusive fitness of the altruistic gene. Species-level benefit alone is not sufficient.
- **"Individuals must consciously calculate relatedness."** Hamilton's rule describes the outcome of selection. Cues like odour, familiarity and location can implement it without calculation.
- **"Hamilton's rule applies only to siblings."** It applies to any relationship in which $r$ is non-zero, including non-kin when genes are statistically associated.
- **"Tit-for-Tat always wins."** Its success depends on the other strategies present, on error rates and on the number of rounds. In the 10-round worked example above, ALLD collects more total payoff than TFT in an equal three-strategy mixture, even though TFT outperforms ALLD once reciprocators are common.
- **"Cooperation and altruism mean the same thing."** Cooperation includes mutually beneficial acts. Altruism is the costly subset.

### Caveats on Models and Evidence

- Model conditions such as $w > c/b$ and $b/c > k$ depend on specific assumptions about payoffs, update rules, population structure and error rates. Real systems may differ.
- Field evidence for any one mechanism is often indirect. Distinguishing reciprocity from by-product benefits or kin effects can require controlled experiments, and outcomes may vary between species and environments.
- Different formal frameworks (inclusive fitness, multilevel selection, game theory) can describe the same system. Choosing among them is partly a matter of convenience.

### Checkpoints

Try each before moving on. Brief answers follow.

1. A helper loses $2$ offspring to give a cousin ($r=0.125$) a benefit of $b$. What minimum $b$ makes helping favoured?
2. In a donation game with $b=6$ and $c=2$, what minimum continuation probability $w$ lets TFT resist ALLD?
3. A queen mates with $4$ males. Does worker policing of other workers' eggs pay under the relatedness argument?
4. Why can cooperation be favoured in a population as a whole even if defectors win in every group?

**Answers**

1. $rb > c$ gives $b > 2/0.125 = 16$ offspring.
2. $w > c/b = 2/6 \approx 0.33$.
3. $r_{wn} = 0.125 + 0.25/4 = 0.1875 < 0.25$, so yes, policing is favoured.
4. Groups with more cooperators produce more offspring overall, so between-group selection can outweigh within-group selection (Simpson's paradox).

**Conclusion**

Cooperation evolves when its benefits are directed back to cooperators, through shared genes, repeated interaction, reputation, population structure, group competition, or enforcement of good behaviour. The central quantities are relatedness $r$, the continuation probability $w$, reputation knowledge $q$ and the network degree $k$. Each appears in a simple inequality comparing a benefit $b$ to a cost $c$.

**Related Topics**

- Hamilton's rule extensions: group-structured populations, the Price equation, and the generalised form with synergy
- Reciprocity models: stochastic strategies, evolutionary dynamics with errors, and finitely repeated games
- Major evolutionary transitions: multicellularity, endosymbiosis, and conflict mediation
- Social insects: colony-level selection, sex-ratio conflict, and caste determination
- Cooperative breeding: helpers, reproductive skew and ecological constraints
- Microbial social evolution: public goods, quorum sensing, biofilms and cheater dynamics
- Evolution of virulence and parasite–host conflict
- Cultural evolution and human cooperation: norms, institutions and experimental economics