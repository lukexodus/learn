## Trophic Cascades

### Overview

A trophic cascade is an indirect ecological effect in which changes at one trophic level (typically driven by predation or its removal) propagate through the food web to significantly alter the abundance, biomass, or behavior of species at non-adjacent trophic levels, often producing alternating patterns of suppression and release across successive levels. Trophic cascades are among the clearest empirical demonstrations that species interactions documented at one trophic level (predation, herbivory) can have consequences that extend well beyond the immediate interacting pair.

### Top-Down vs. Bottom-Up Control

Trophic cascades are the signature outcome of **top-down control**, in which predators regulate herbivore populations, which in turn affects plant biomass — the causal arrow runs from higher to lower trophic levels. This contrasts with **bottom-up control**, in which resource or nutrient availability at the base of the food web (primary productivity) constrains and drives abundance at successively higher trophic levels. Most real ecosystems are now understood to be shaped by some combination of both forces, with their relative strength varying by system, and trophic cascade research has been central to establishing that top-down forces can be as important as bottom-up resource limitation in structuring communities.

```mermaid
flowchart TD
    A["Top predator present"] --> B["Herbivore population
    suppressed"]
    B --> C["Plant biomass
    increases (released
    from herbivory pressure)"]
    C --> D["3-level trophic cascade:
    predator (+) -> herbivore (-) -> plant (+)"]

    E["Top predator removed"] --> F["Herbivore population
    increases (released
    from predation pressure)"]
    F --> G["Plant biomass
    decreases (increased
    herbivory pressure)"]
    G --> H["Cascade in reverse:
    predator loss (-) -> herbivore (+) -> plant (-)"]
```

### Three-Level and Multi-Level Cascades

The simplest and most commonly modeled trophic cascade involves three levels: predator, herbivore, and primary producer (plant/alga). The presence of an effective predator suppresses herbivore abundance or alters herbivore behavior, thereby releasing the plant level from herbivory pressure and increasing plant biomass; removal of the predator reverses this pattern.

Cascades are not restricted to three levels — four- and five-level cascades have been documented or proposed in some systems (e.g., a top predator suppressing a mesopredator, which in turn affects a smaller prey species, which in turn affects a lower trophic level), though [Inference] longer cascades are generally harder to detect unambiguously and their effect sizes often attenuate at greater trophic distance from the initiating change, an expectation with some empirical support but also documented exceptions.

### Density-Mediated vs. Trait-Mediated (Behaviorally-Mediated) Cascades

Trophic cascades can operate through two distinct mechanisms, which are not mutually exclusive:

- **Density-mediated indirect interactions (DMIIs)**: the cascade results from the predator directly reducing herbivore population size (through consumption), which mechanically reduces total herbivory pressure on the plant level.
- **Trait-mediated indirect interactions (TMIIs)**: the cascade results from herbivores altering their behavior (foraging time, habitat use, activity period) in response to perceived predation risk, without necessarily experiencing large population-level reductions in abundance — a mechanism closely tied to the **landscape of fear** concept. In some documented systems, trait-mediated effects have been found to contribute substantially to, or even exceed, the magnitude of density-mediated effects on plant biomass.

**Key Points**

- Distinguishing DMIIs from TMIIs in a given empirical system generally requires manipulative experiments that can separate direct consumption effects from behavioral/risk-avoidance effects (e.g., experiments comparing lethal predator presence to non-lethal predation-risk cues alone).
- [Inference] The relative contribution of each mechanism appears to vary considerably across systems, predator hunting mode (ambush vs. active-pursuit predators are hypothesized to differ in how strongly they induce prey behavioral change), and habitat structure.

### Marine and Aquatic Trophic Cascades

- **Sea otter–urchin–kelp system**: sea otters prey on sea urchins, which graze kelp holdfasts; where otter populations have been reduced or extirpated (historically through fur harvest, and in some regions linked to subsequent orca predation shifts), urchin populations have been documented to increase and can produce "urchin barrens" with substantially reduced kelp biomass, widely cited as one of the clearest documented marine trophic cascades.
- **Lake trophic cascades**: piscivorous fish suppress planktivorous fish, releasing zooplankton from predation pressure, which in turn increases grazing pressure on phytoplankton and can improve water clarity — a relationship studied extensively in lake ecosystem manipulation experiments and applied in some contexts as **biomanipulation**, a lake-management technique that adjusts fish community composition to influence water quality via cascading effects.

### Terrestrial Trophic Cascades: Yellowstone Wolves (A Widely Cited but Debated Case)

The reintroduction of gray wolves to Yellowstone National Park (1995) is one of the most widely cited proposed examples of a terrestrial trophic cascade: wolf predation and altered elk behavior were proposed to reduce browsing pressure on riparian woody vegetation (e.g., aspen and willow), with downstream effects proposed on beaver activity, stream morphology, and songbird habitat.

**Key Points**

- [Inference] While this case has been very widely publicized as a clear cascade, subsequent research has debated the magnitude, consistency across sites, and the degree to which vegetation recovery can be attributed specifically to wolf-driven trophic cascade effects versus other concurrent factors (climate variation, elk population changes from multiple causes, changes in other predator and management practices, and site-specific hydrological conditions).
- This case is a useful illustration that documenting a plausible trophic cascade narrative is not equivalent to rigorously establishing causal attribution, and that popularized cascade narratives should be evaluated against the specific primary literature rather than assumed to be fully settled.

### Mesopredator Release

A specific variant of cascading effect: removal or suppression of a top predator can release smaller "mesopredators" from top-down suppression (both via reduced direct predation on the mesopredator and via reduced competitive exclusion from shared resources), leading to mesopredator population increases that can, in turn, exert increased predation pressure on the mesopredators' own prey — effectively an inserted extra level in the cascade caused specifically by apex predator loss. This mechanism has been proposed as a contributing factor in some documented declines of ground-nesting bird and small-mammal populations following apex predator extirpation in certain systems.

### Human-Induced Trophic Cascades

Because apex predators are frequently the first species lost from human-modified or hunted ecosystems (due to large body size, low population density, and direct conflict with human activity), many documented or hypothesized trophic cascades in the applied ecology literature are linked to anthropogenic predator removal, making trophic cascade theory directly relevant to:

- **Rewilding and predator reintroduction programs**, which are sometimes justified partly on the basis of restoring historical top-down regulation.
- **Fisheries management**, where overharvest of top predatory fish has been linked in some systems to cascading shifts in lower trophic level abundance.
- **Conservation of keystone predators**, since species exerting strong cascading effects relative to their abundance meet the definition of a **keystone species**, a concept closely related to, but not strictly synonymous with, a trophic cascade initiator (a keystone species' effect need not always operate via a classic top-down predation cascade).

### Factors Influencing Cascade Strength

Empirical and theoretical work has identified several factors associated with stronger or weaker trophic cascades across systems:

- **Ecosystem type**: cascades have generally been documented more consistently and with larger effect sizes in aquatic (particularly lake and marine) systems than in many terrestrial systems, though [Inference] the underlying reasons for this pattern (e.g., differences in food web complexity, generation time, or alternative prey availability) remain debated.
- **Food web complexity**: highly complex food webs with multiple predator species, alternative prey, and omnivory are generally predicted to dampen or diffuse cascading effects compared to simpler, more linear food chains, since alternative pathways can buffer against a single strong top-down effect propagating cleanly through the system.
- **Productivity**: some theoretical models (e.g., extensions of the exploitation ecosystems hypothesis) propose that cascade strength and detectability vary with overall ecosystem productivity, though empirical support varies by system. [Inference]

**Conclusion**

Trophic cascades demonstrate that the direct predator-prey and herbivore-plant interactions covered elsewhere in this chapter can generate substantial indirect effects at non-adjacent trophic levels, operating through both direct density reduction (density-mediated) and behavioral risk-avoidance (trait-mediated) pathways. While clearly documented in numerous aquatic systems and invoked in several influential terrestrial case studies, cascade strength and mechanism vary considerably across ecosystems and food web structures, and even prominent examples such as the Yellowstone wolf case illustrate the importance of distinguishing a plausible, popularized cascade narrative from rigorously established causal attribution in the primary scientific literature.

**Related Topics**

- Predation and predator-prey dynamics
- Keystone species
- Landscape of fear and trait-mediated indirect interactions
- Mesopredator release
- Herbivory and plant community effects
- Bottom-up vs. top-down control in food webs
- Rewilding and predator reintroduction ecology