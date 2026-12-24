## Competitive Exclusion Principle

### Overview

The competitive exclusion principle, also known as Gause's Principle or Gause's Law, states that two species with identical resource requirements and ecological niches cannot stably coexist indefinitely in the same habitat with constant, limiting resource availability. One species will inevitably gain even a marginal reproductive or resource-acquisition advantage, allowing it to competitively displace the other to local extinction or force sufficient niche divergence for coexistence.

### Historical Origin

The principle is named for Georgii Gause, whose laboratory experiments (1930s) with two species of *Paramecium* — *P. aurelia* and *P. caudatum* — grown together in a shared culture medium demonstrated that when the two species had overlapping resource requirements, *P. aurelia* consistently outcompeted and eliminated *P. caudatum*, whereas each species thrived when grown separately. When Gause instead paired *P. caudatum* with *P. bursaria*, which partitioned the culture vessel by occupying different vertical zones (a form of spatial niche partitioning), stable coexistence resulted.

**Key Points**

- The principle formalizes an idea with earlier roots in Darwin's discussion of competition between closely related forms, but Gause's controlled experiments gave it quantitative, testable grounding.
- It is sometimes stated as: "complete competitors cannot coexist" — the operative word being *complete*, i.e., identical in every resource-use dimension.

### Formal Basis: Lotka-Volterra Competition Model

The principle is the qualitative prediction that emerges from the Lotka-Volterra competition equations:

$$\frac{dN_1}{dt} = r_1 N_1 \left(\frac{K_1 - N_1 - \alpha_{12}N_2}{K_1}\right)$$



$$\frac{dN_2}{dt} = r_2 N_2 \left(\frac{K_2 - N_2 - \alpha_{21}N_1}{K_2}\right)$$

where $N_1, N_2$ are the population sizes, $r_1, r_2$ the intrinsic growth rates, $K_1, K_2$ the carrying capacities, and $\alpha_{12}$, $\alpha_{21}$ the competition coefficients (the per-capita competitive effect of one species on the other, relative to intraspecific effects).

When niches fully overlap, competition coefficients approach or exceed 1, and the zero-growth isocline analysis on the $N_1$–$N_2$ phase plane yields only two stable outcomes: species 1 excludes species 2, or species 2 excludes species 1 (with the specific outcome sometimes depending on starting population sizes — the "founder effect" case). Stable coexistence is mathematically only possible when $\alpha_{12}\alpha_{21} < 1$, which requires that each species limits itself (via intraspecific competition) more than it limits the other — a condition that itself requires some degree of niche differentiation.

```mermaid
flowchart TD
    A["Two species, identical
    resource requirements"] --> B["Complete niche overlap"]
    B --> C["alpha12 * alpha21 >= 1
    (per Lotka-Volterra model)"]
    C --> D{"Small fitness or
    resource-use asymmetry
    exists?"}
    D -->|Yes, always true
    in practice| E["Superior competitor's
    population grows;
    inferior competitor's
    population declines"]
    E --> F["Local extinction of
    inferior competitor
    (Competitive Exclusion)"]
    D -->|No divergence possible| F
```

### Conditions Required for Exclusion to Occur

Competitive exclusion is predicted specifically when:

1. Resources are limiting (not superabundant).
2. The environment is stable/constant enough for a consistent competitive advantage to compound over time.
3. The two species' niches overlap so completely that no resource axis exists along which the inferior competitor can specialize to escape competition.
4. There is sufficient time for exclusion to run to completion (in fluctuating or disturbed environments, exclusion may never reach completion — see below).

### How Species Avoid Exclusion: Niche Differentiation

In nature, complete niche overlap is rare, which is why exclusion is not universally observed despite widespread competitive interaction. Species avoid exclusion primarily through **niche partitioning**, differentiating along:

- Spatial axes (different microhabitats, foraging strata)
- Temporal axes (different activity periods)
- Dietary/resource-type axes (different prey sizes, food sources)
- Morphological/physiological specialization (via **character displacement**, the evolutionary divergence of traits in sympatry that reduces competitive overlap)

This differentiation lowers the competition coefficients below the threshold required for exclusion, converting a competitive-exclusion scenario into a stable-coexistence scenario.

### Exceptions and Complications: The Paradox of the Plankton

A well-known challenge to strict application of the principle is the **paradox of the plankton** (G. Evelyn Hutchinson, 1961): many phytoplankton species coexist in open water despite apparently competing for the same few limiting resources (light, a small set of dissolved nutrients), seemingly violating the expectation of exclusion.

Proposed resolutions include:

- **Non-equilibrium dynamics**: environmental conditions (turbulence, seasonal nutrient pulses, temperature fluctuation) change faster than competitive exclusion can run to completion, so no single competitor ever "wins."
- **Fine-scale spatial or temporal heterogeneity**: apparently uniform water is heterogeneous at the scale relevant to microorganisms, providing hidden niche differentiation.
- **Predation and disturbance**: grazing by zooplankton (a form of top-down control) can suppress the dominant competitor before exclusion completes, a mechanism related to the **intermediate disturbance hypothesis** and **keystone predation**.
- [Inference] — the relative importance of each mechanism likely varies by system, and no single resolution is considered universally sufficient; this remains an active area of study in theoretical ecology.

### Distinguishing Exclusion from Related Concepts

- **Competitive exclusion** vs. **competitive release**: competitive release is the converse phenomenon — when a competing species is removed (e.g., locally extinct, or absent from an island), the remaining species may expand its realized niche toward its fundamental niche, since the competitive constraint is lifted.
- **Fundamental niche** vs. **realized niche**: competitive exclusion is fundamentally a statement about the compression of the realized niche by biotic interaction; a species' fundamental niche is unaffected by competitors, but its ability to actually occupy the full fundamental niche is constrained when competitors are present.

**Example**

On islands lacking a particular competitor species, a bird or lizard species is often observed to broaden its diet or habitat use relative to conspecific populations on islands where the competitor is present — an empirical signature consistent with competitive exclusion normally compressing the realized niche on competitor-present islands.

**Conclusion**

The competitive exclusion principle predicts that two species cannot indefinitely coexist while competing for an identical, limiting resource under stable conditions; mathematically, this follows from the Lotka-Volterra competition model whenever competition coefficients are too high to permit a stable joint equilibrium. In practice, apparent violations (such as the paradox of the plankton) and the widespread observation of coexisting, ecologically similar species are reconciled by recognizing that true, complete niche overlap is uncommon in nature, and that non-equilibrium dynamics, spatial/temporal heterogeneity, and top-down control can prevent exclusion from running to completion even when overlap is substantial.

**Related Topics**

- Niche partitioning and character displacement
- Lotka-Volterra competition equations and isocline analysis
- Fundamental vs. realized niche
- Paradox of the plankton and non-equilibrium coexistence theory
- Competitive release
- Intermediate disturbance hypothesis
- Guild structure and limiting similarity