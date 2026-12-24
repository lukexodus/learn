## Competition and Niche Partitioning

### Overview

Competition is the interaction in which two or more organisms are negatively affected by their shared use of a limiting resource (space, food, light, mates, nesting sites). Niche partitioning is the evolutionary and ecological response that reduces competitive overlap between species, allowing coexistence. Together these concepts explain how species assemblages are structured and why biodiversity can persist despite finite resources.

### The Ecological Niche

The niche is the full set of biotic and abiotic conditions and resources a species requires to maintain a viable population — its "role" in the ecosystem, not merely its physical location (habitat).

- **Fundamental niche**: the total range of conditions and resources a species could theoretically use in the absence of competitors or other biotic constraints.
- **Realized niche**: the actual range of conditions and resources a species uses once competition, predation, and other biotic interactions are accounted for. The realized niche is typically a subset of the fundamental niche.

(svg_diagram) Fundamental vs. realized niche

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">

\<style\>
.lbl { font-family: sans-serif; font-size: 14px; fill: #222; }
.ttl { font-family: sans-serif; font-size: 15px; font-weight: bold; fill: #111; }
\</style\>

<text x="250" y="25" class="ttl" text-anchor="middle">Fundamental vs. Realized Niche (svg_diagram)</text>

<circle cx="200" cy="150" r="90" fill="#a9c9e8" fill-opacity="0.5" stroke="#2c4a70" stroke-width="1.5" />
<text x="130" y="90" class="lbl">Fundamental niche</text>
<circle cx="260" cy="150" r="55" fill="#e8a9a9" fill-opacity="0.6" stroke="#8c2c2c" stroke-width="1.5" />
<text x="245" y="155" class="lbl" text-anchor="middle">Realized</text>
<text x="245" y="172" class="lbl" text-anchor="middle">niche</text>

<text x="150" y="230" class="lbl">Species A's potential range</text>

</svg>

### Types of Competition

**Intraspecific competition**: occurs between individuals of the same species; typically the most intense form since conspecifics share identical resource requirements. Drives density-dependent population regulation (see logistic growth model).

**Interspecific competition**: occurs between individuals of different species. Two principal mechanisms:

- **Exploitative (resource) competition**: species indirectly reduce each other's success by depleting a shared, limited resource; no direct interaction between individuals is required.
- **Interference competition**: species directly interact to limit each other's access to a resource, through aggression, territoriality, allelopathy (chemical inhibition in plants and some microbes), or other direct exclusion behaviors.

### The Competitive Exclusion Principle

Formalized from Georgii Gause's experiments with *Paramecium* species, the competitive exclusion principle (Gause's Principle) states that two species competing for the exact same limiting resource in the same niche cannot stably coexist indefinitely — one will eventually outcompete and locally exclude the other, given constant conditions.

Mathematically, this emerges from the **Lotka-Volterra competition equations**:

$$\frac{dN_1}{dt} = r_1 N_1 \left(\frac{K_1 - N_1 - \alpha_{12}N_2}{K_1}\right)$$



$$\frac{dN_2}{dt} = r_2 N_2 \left(\frac{K_2 - N_2 - \alpha_{21}N_1}{K_2}\right)$$

where:

- $N_1, N_2$: population sizes of species 1 and 2
- $r_1, r_2$: intrinsic growth rates
- $K_1, K_2$: carrying capacities
- $\alpha_{12}$: competition coefficient — the per-capita effect of species 2 on species 1's growth, relative to species 1's own intraspecific effect
- $\alpha_{21}$: the reciprocal competition coefficient

**Key Points**

- When $\alpha_{12}\alpha_{21} > 1$, competitive effects are strong enough that the outcome depends on initial population sizes, and one species typically excludes the other (unstable coexistence / founder-dependent outcome).
- When $\alpha_{12}\alpha_{21} < 1$, both species limit themselves more than they limit each other, permitting stable coexistence at an equilibrium point.
- Zero-growth isoclines for each species can be plotted on a phase plane ($N_1$ vs. $N_2$) to visually determine four possible outcomes: species 1 always wins, species 2 always wins, unstable equilibrium (founder effect determines winner), or stable coexistence.

```mermaid
flowchart TD
    A["Two species share a limiting resource"] --> B{"Niche overlap
    too high?"}
    B -->|Yes, alpha12*alpha21 > 1| C["Competitive exclusion
    One species wins,
    depends on starting N"]
    B -->|No, alpha12*alpha21 < 1| D["Stable coexistence
    via reduced overlap"]
    C --> E["Local extinction of
    inferior competitor,
    OR niche divergence over time"]
    E --> F["Niche partitioning
    evolves"]
    D --> F
```

### Niche Partitioning (Resource Partitioning)

Niche partitioning is the differentiation of resource use among competing species, reducing niche overlap and thereby weakening competition coefficients ($\alpha_{12}$, $\alpha_{21}$) enough to permit coexistence. It can arise through behavioral flexibility (ecological sorting) or through evolutionary change (character displacement).

Partitioning commonly occurs along one or more resource axes:

- **Spatial partitioning**: species use different microhabitats or strata (e.g., canopy vs. understory foraging birds; different soil depths for root systems).
- **Temporal partitioning**: species are active at different times (diurnal vs. nocturnal predators using the same hunting grounds).
- **Dietary/resource-type partitioning**: species consume different prey sizes, plant parts, or seed types.
- **Physiological/morphological partitioning**: differences in body size, beak shape, or other traits that specialize access to a resource subset.

**Example**

Robert MacArthur's classic study of five *Dendroica* warbler species in North American spruce forests showed that each species concentrated its foraging in a distinct zone of the same trees (e.g., outer branches vs. inner branches, upper vs. lower canopy), permitting all five to coexist despite superficially similar diets and habitat.

### Character Displacement

Character displacement is the evolutionary divergence of traits (e.g., beak size, body size) in sympatric (co-occurring) populations of two competing species, compared to when the same species occur in allopatry (separately). It is the evolutionary signature of past or ongoing interspecific competition selecting for reduced niche overlap.

- Classic evidence: Darwin's finches (*Geospiza* species) on the Galápagos show greater beak-size divergence where species co-occur than where they occur alone, consistent with competition for seed resources driving trait divergence.
- Character displacement can be distinguished from character convergence (which arises from other selective pressures, such as shared predators or mimicry) by comparing sympatric vs. allopatric trait distributions. [Inference] — attributing a specific observed divergence pattern to competition rather than another agent of selection generally requires additional evidence (e.g., resource-use data, experimental removal), not morphology alone.

### Ecological vs. Evolutionary Time Scales

- **Ecological niche partitioning**: can occur rapidly, within a single generation, via behavioral shifts in habitat or timing of activity (phenotypic plasticity).
- **Evolutionary niche partitioning (character displacement)**: requires many generations of selection acting on heritable traits, and results in permanent divergence independent of the competitor's continued presence.

### Consequences for Community Structure

- Niche partitioning is a principal mechanism explaining high species diversity within guilds that appear to use similar resources, and underlies concepts such as **limiting similarity** (there is a maximum degree of niche overlap compatible with stable coexistence).
- Competition, alongside predation and disturbance, is one of the primary forces structuring community composition and is often invoked in explanations of the **intermediate disturbance hypothesis** and **guild structure** in ecological communities.
- In applied contexts, understanding competitive dynamics and partitioning informs invasive species management (introduced species may lack partitioned competitors, enabling rapid population expansion) and conservation strategies (identifying resource axes along which reintroduced or endangered species might avoid competitive exclusion from established populations).

**Conclusion**

Competition — whether exploitative or interference-based — imposes fitness costs on the species involved and, per the competitive exclusion principle, cannot be indefinitely sustained between species with fully overlapping niches. Niche partitioning, whether behaviorally flexible or fixed through character displacement, is the mechanism that reduces this overlap along spatial, temporal, dietary, or morphological axes, permitting long-term coexistence and contributing to observed patterns of community diversity.

**Related Topics**

- Predator-prey dynamics and Lotka-Volterra predation equations
- Guild structure and functional redundancy in communities
- Character displacement case studies (Darwin's finches, *Anolis* lizards)
- Intermediate disturbance hypothesis
- Invasive species and competitive release
- Mutualism and facilitation as counterpoints to competitive interactions
- Keystone species and trophic cascades