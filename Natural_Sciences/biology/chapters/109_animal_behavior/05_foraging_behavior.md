## Foraging Behavior


### Overview

Foraging behavior encompasses the strategies organisms employ to locate, select, capture, and process food resources, representing a central domain of behavioral ecology due to its direct link to survival and, indirectly, reproductive fitness. Foraging theory integrates economic decision-making frameworks with ecological constraints, seeking to explain observed foraging patterns as outcomes of selection acting on strategies that maximize net energetic or fitness returns under specified constraints.

### Optimal Foraging Theory: Diet Selection

**Prey/Diet Choice Model**

The optimal diet (prey choice) model addresses which prey types a forager should include in its diet when encountering a range of potential prey with differing profitability and encounter rates. Profitability of a prey item is typically expressed as energetic gain relative to handling time:

$$Profitability = \frac{E_i}{h_i}$$

Where $E_i$ is the net energy gain from prey type $i$ and $h_i$ is the handling time required to capture and consume it. The model predicts that prey types should be ranked by profitability, and that whether a lower-ranked prey type should be included in the diet depends on the encounter rate with higher-ranked prey, not on the encounter rate with the lower-ranked prey itself—a counterintuitive prediction that has received substantial empirical support across diverse taxa.

**Key Points**

- The prey choice model predicts an all-or-nothing inclusion rule for each prey type under the simplest model formulation: a prey type should either always be included or never included in the optimal diet, given a stable environment, rather than being partially included in proportion to encounter frequency.
- As encounter rate with high-ranked prey increases, the model predicts diet narrowing (specialization), since pursuing lower-ranked prey becomes energetically unfavorable relative to continued search for higher-ranked prey.
- [Inference] Deviations from strict optimal diet model predictions observed in some empirical studies are commonly attributed to factors outside the simplest model's assumptions, including nutrient balancing requirements, predation risk during foraging, incomplete information, and cognitive or perceptual constraints on prey discrimination.

### Optimal Foraging Theory: Patch Use

**The Marginal Value Theorem**

When food occurs in discrete patches requiring travel time between them and exhibiting diminishing returns with continued exploitation (due to local resource depletion), the **Marginal Value Theorem (MVT)**, formalized by Eric Charnov, predicts the optimal patch residence time that maximizes long-term average energy intake rate across the whole foraging bout.

```mermaid
flowchart TD
    A[Forager Enters Patch] --> B[Cumulative Energy Gain Increases with Diminishing Returns]
    B --> C{Instantaneous Intake Rate = Average Rate for Environment?}
    C -->|No, still above average| D[Continue Exploiting Patch]
    C -->|Yes, has declined to average| E[Leave Patch, Travel to Next]
    D --> B
    E --> A
```

The graphical solution to the MVT involves plotting a patch's cumulative gain curve (with diminishing returns) against travel time, and finding the tangent line from the point representing travel time that touches the gain curve—the corresponding intake rate at that tangent point represents the optimal habitat-wide average rate, and the point of tangency indicates the optimal patch departure time.

**Key Points**

- The Marginal Value Theorem predicts that foragers should leave a patch when the instantaneous intake rate within that patch declines to match the average intake rate achievable across the entire habitat, accounting for travel time between patches.
- Increased travel time between patches predicts longer optimal patch residence times, since the opportunity cost of continuing to exploit a depleting patch decreases when relocating is more costly.
- Empirical tests of MVT predictions have been conducted across a wide range of taxa, including foraging birds, bumblebees on flower patches, and grazing herbivores, generally providing qualitative support for the model's directional predictions, though quantitative fit varies by system and by how well model assumptions (such as accurate assessment of patch depletion) are met.

### Risk-Sensitive Foraging

Risk-sensitive foraging theory extends optimal foraging models beyond maximizing mean energetic intake to account for variance in outcomes, recognizing that foragers may adopt different strategies depending on their current energetic state relative to a required threshold.

$$U(x) = \begin{cases} \text{risk-averse: concave utility, prefers lower variance} \\ \text{risk-prone: convex utility, prefers higher variance} \end{cases}$$

**Key Points**

- The energy budget rule predicts that foragers below their required energetic intake threshold (facing a shortfall) should become risk-prone, preferring a variable food source with a chance of achieving the needed intake over a constant source guaranteed to fall short.
- Conversely, foragers above or comfortably meeting their energetic requirement are predicted to become risk-averse, preferring a reliable, lower-variance food source over a riskier alternative with equal mean value.
- This framework has been tested experimentally in a range of species (notably several bird taxa in operant foraging paradigms), generally providing support for state-dependent shifts in risk preference consistent with the energy budget rule, though the strength and consistency of this effect vary across studied systems.

### Central Place Foraging

Central place foraging theory applies to organisms that must return captured food to a fixed location (a nest, den, or breeding colony) rather than consuming it immediately at the capture site, introducing a load-size trade-off between the cost of additional foraging trips and the cost of transporting increasingly large loads.

**Key Points**

- The central place foraging model predicts an optimal load size that increases with travel distance to the central place, since longer trips favor maximizing the payload per trip to offset increased travel cost, a pattern well-documented in central-place-foraging birds and social insects.
- Provisioning parents of altricial offspring (requiring extended parental feeding) face an additional layer of complexity, balancing offspring nutritional needs, travel costs, and the number of dependent offspring being provisioned simultaneously.

### Group Foraging and Social Information Use

Foraging frequently occurs in social contexts, introducing additional considerations beyond solitary optimal foraging models, including competition for discovered resources, information sharing, and predation risk trade-offs associated with group size.

**Key Points**

- The **producer-scrounger model** describes a foraging population divided into individuals that search for and discover food resources (producers) versus individuals that exploit discoveries made by others (scroungers), with the relative payoff of each strategy being frequency-dependent, generating conditions for a stable mixed strategy equilibrium within a population.
- **Ideal Free Distribution** theory predicts that foragers distributing themselves across patches of differing resource quality will settle such that per-capita intake rate is equalized across patches, assuming foragers have complete information and equal competitive ability—a foundational, if simplified, prediction subsequently refined by models incorporating unequal competitive ability (ideal despotic distribution) and incomplete information.
- Group foraging can provide benefits including increased predator vigilance (allowing more time allocated to foraging per individual) and information transfer regarding resource locations, offset by costs including increased resource competition (scramble or interference competition) and increased conspicuousness to predators.

### Foraging Under Predation Risk

Foraging decisions are frequently shaped by trade-offs against predation risk, formalized in models addressing the **landscape of fear** concept—the spatial variation in perceived predation risk across a habitat—which predicts that foragers should adjust habitat use, vigilance allocation, and giving-up densities (the resource density remaining in a patch at the point a forager abandons it) in response to spatially variable risk, independent of underlying resource distribution alone.

**Related Topics**

- Marginal Value Theorem: Empirical Tests and Model Extensions
- Producer-Scrounger Dynamics and Frequency-Dependent Selection
- Ideal Free Distribution and Habitat Selection Theory
- Landscape of Fear and Predation Risk Effects on Behavior
- Central Place Foraging in Social Insect Colonies
- Risk-Sensitive Foraging and Energy Budget Rules
- Information Use and Public Information in Group Foraging