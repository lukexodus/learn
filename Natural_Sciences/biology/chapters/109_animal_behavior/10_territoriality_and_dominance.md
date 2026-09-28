## Territoriality and Dominance


### Territoriality: Definition and Core Concept

Territoriality refers to the defense of a spatially defined area against intrusion by conspecifics (and occasionally heterospecifics), typically to secure exclusive or priority access to resources contained within that area, including food, mates, nesting sites, or shelter. A territory is distinguished from a broader **home range** (the total area an individual utilizes for its activities) by the presence of active defense; a home range need not be defended, whereas a territory, by definition, involves some degree of exclusion effort directed at conspecific intruders.

### Economic Defensibility

**Key Points**

- Territoriality is predicted to be evolutionarily favored only when the fitness benefits of exclusive resource access exceed the energetic and risk costs of defense, a relationship formalized in the concept of **economic defensibility**.
- Resource distribution strongly influences whether territoriality is favored: spatially and temporally predictable, moderately (not too sparsely or densely) distributed resources are generally most conducive to economically defensible territories, whereas highly dispersed, unpredictable, or superabundant resources typically favor non-territorial strategies.
- As resource density increases beyond a certain threshold, the cost of excluding the growing number of competing intruders can eventually exceed the benefit of exclusivity, predicting a breakdown of territoriality at very high resource densities (or conversely, at very low densities where defense costs are disproportionate to the limited resource available).

$$Territoriality\ favored\ when: \quad B_{exclusive\ access} > C_{defense}$$

```mermaid
flowchart TD
    A[Resource Distribution] --> B{Density and Predictability}
    B -->|Too Sparse/Unpredictable| C[Territoriality Not Economically Defensible]
    B -->|Moderate, Predictable| D[Territoriality Favored]
    B -->|Too Dense/Superabundant| E[Defense Cost Exceeds Benefit of Exclusivity]
```

### Types of Territories

**Key Points**

- **All-purpose territories**: encompass all resources required by the defending individual or group (feeding, nesting, mating), common in many songbird species during the breeding season.
- **Mating territories (leks)**: defended solely for the purpose of attracting mates, containing no other economically significant resources, characteristic of lek-mating species.
- **Feeding territories**: defended specifically around food resources, which may be held seasonally or transiently depending on resource availability (e.g., nectar-feeding territoriality in some hummingbird species).
- **Breeding/nesting territories**: defended around a nest site specifically, which may be considerably smaller than the individual's full foraging range.

### Territory Defense Mechanisms and Cost Minimization

Territory holders frequently employ signaling strategies to advertise ownership and deter intrusion without resorting to costly physical contests, since escalated fights carry injury risk and energetic cost for both parties.

**Key Points**

- Acoustic advertisement (e.g., bird song, frog calls) and scent-marking represent widespread low-cost mechanisms for advertising territory occupancy and boundaries without requiring direct confrontation with every potential intruder.
- The **"dear enemy" phenomenon** describes the reduced aggressive response frequently observed between neighboring territory holders with an established, stable boundary relationship, relative to the more intense aggressive response directed at unfamiliar, non-neighbor intruders—interpreted as an adaptive reduction in unnecessary conflict once boundaries are mutually settled.
- The **"prior residence" or "resident advantage" effect**, in which territory holders tend to win contests against intruders even independent of relative fighting ability, has been documented across numerous taxa and is explained through several non-mutually-exclusive hypotheses, including asymmetric resource valuation (residents may value the specific territory more highly than a non-resident competitor) and honest correlation with underlying quality (only genuinely competitive individuals successfully establish and hold territories in the first place).

### Dominance Hierarchies: Definition and Function

Dominance describes an asymmetric relationship between two individuals in which one (the dominant) consistently gains priority access to contested resources over the other (the subordinate), typically established following an initial contest or assessment interaction and then maintained through recognition without requiring repeated full-intensity conflict.

**Key Points**

- Dominance hierarchies reduce the cumulative cost of repeated conflict within a stable social group by replacing continual re-assessment contests with recognition-based deference once rank relationships are established.
- **Resource holding potential (RHP)** refers to an individual's underlying capacity to win an escalated contest, typically correlated with factors such as body size, weaponry, physiological condition, and prior fighting experience, and is a key determinant of dominance rank outcomes.
- **Winner and loser effects** describe the documented phenomenon whereby the outcome of a previous contest influences an individual's probability of winning or losing subsequent contests, independent of any change in underlying RHP, suggesting a role for physiological or psychological state changes (e.g., hormonal shifts) following contest outcomes.

### Hierarchy Structure

**Key Points**

- **Linear (transitive) hierarchies**, colloquially termed "pecking orders" (originally described in domestic chickens), represent the simplest structural pattern, in which dominance relationships can be ranked in a strict linear order (A dominates B, B dominates C, and A dominates C).
- **Non-linear (intransitive) hierarchies** occur when dominance relationships violate strict transitivity (e.g., A dominates B, B dominates C, but C dominates A), documented in some social species and generally attributed to factors including coalition formation, context-dependent contest outcomes, or triadic social dynamics not captured by simple pairwise RHP comparison.
- Hierarchy stability and steepness (the magnitude of rank-related power or resource access differences between adjacent ranks) vary considerably across species and social systems, with some systems showing steep, highly despotic hierarchies and others showing more egalitarian rank structures with modest differences in resource access between ranks.

### Game-Theoretic Models of Contest Behavior

Contest behavior between territorial competitors or hierarchy-establishing individuals has been extensively modeled using evolutionary game theory, most notably through the **Hawk-Dove game**, which examines the evolutionary stability of aggressive ("hawk," escalate to injury-risking contest) versus non-aggressive ("dove," display and retreat if opposed) strategies under varying payoff structures.

$$Payoff_{Hawk\ vs\ Hawk} = \frac{V - C}{2}, \quad Payoff_{Dove\ vs\ Dove} = \frac{V}{2}, \quad Payoff_{Hawk\ vs\ Dove} = V, \quad Payoff_{Dove\ vs\ Hawk} = 0$$

Where $V$ is the value of the contested resource and $C$ is the cost of injury from an escalated Hawk-Hawk contest. When $C > V$, the model predicts a stable mixed evolutionary strategy (or a stable polymorphic population mix) of hawk and dove strategies, rather than the fixation of pure aggression, since a population of all hawks would suffer disproportionate injury costs, favoring some proportion of non-escalating individuals.

**Key Points**

- The Hawk-Dove game and its extensions provide a foundational framework for understanding why escalated, injurious fighting is relatively rare in nature despite frequent resource competition, since evolutionarily stable strategies generally favor a mix of assessment, display, and conditional escalation rather than unconditional aggression.
- Extended models incorporating asymmetries (such as differing RHP, resource value, or prior residence status between contestants) generally predict that contests are resolved through mutual assessment of these asymmetries, with escalation to costly physical conflict reserved for situations where asymmetries are unclear or closely matched between competitors.

**Related Topics**

- Hawk-Dove Game and Evolutionary Stable Strategies
- Resource Holding Potential and Contest Assessment Strategies
- The Dear Enemy Phenomenon in Territorial Neighbors
- Winner and Loser Effects: Physiological Mechanisms
- Lek Mating Systems and Mating Territory Defense
- Economic Defensibility and Resource Distribution Models
- Coalition Formation and Non-Linear Dominance Hierarchies