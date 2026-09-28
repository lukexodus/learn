## Ecological Biogeography


### Overview

Ecological biogeography examines present-day geographic distribution patterns of species and communities through the lens of contemporary environmental determinants — climate, resource availability, habitat structure, species interactions, and dispersal ability — as distinct from historical biogeography's emphasis on deep-time geological and evolutionary causation. The two subdisciplines are complementary: ecological biogeography explains why a species' current distribution has the shape it does given present conditions and dispersal constraints, while historical biogeography explains how that distribution came to occupy its current geographic position through evolutionary time.

### Core Determinants of Species Distribution

```mermaid
flowchart TD
    A[Species Geographic Distribution] --> B[Abiotic Tolerance Limits]
    A --> C[Biotic Interactions]
    A --> D[Dispersal Ability and Barriers]
    A --> E[Historical Contingency]
    B --> B1[Climate, Soil, Physiological Tolerance]
    C --> C1[Competition, Predation, Mutualism, Facilitation]
    D --> D1[Colonization Ability, Physical/Ecological Barriers]
    E --> E1[Evolutionary Origin, Past Range Shifts]
```

**Key Points**

- A species' realized geographic distribution is generally narrower than its fundamental niche (the full range of conditions under which it could physiologically persist in the absence of competitors/predators) due to biotic interactions restricting occupation of otherwise suitable abiotic conditions — a direct application of the fundamental/realized niche distinction to spatial distribution.
- Distribution limits are frequently asymmetric in their determining mechanism: range edges toward physiologically stressful conditions (e.g., a species' poleward or high-elevation range limit) are often set primarily by abiotic tolerance, while range edges toward more benign conditions (e.g., equatorward or low-elevation limits) are more frequently set by biotic interactions (competitive exclusion, predation pressure) — a pattern with reasonably broad empirical support though not universal. [Inference] The generality of this asymmetric pattern across taxa and biome types remains an area of ongoing empirical investigation rather than a fully settled rule.

### Species-Area Relationships

One of the most robust empirical patterns in ecological biogeography: species richness increases with sampled area, typically following a power-law relationship:

$$S = cA^z$$

or, in log-linearized form:

$$\log S = \log c + z \log A$$

where $S$ is species richness, $A$ is area, $c$ is a constant reflecting taxon- and region-specific richness density, and $z$ is the slope, empirically typically falling in the range of approximately 0.2–0.35 for most terrestrial taxa on continuous mainland areas, and characteristically higher (often approximately 0.25–0.45 or greater) for oceanic island systems.

**Key Points**

- The species-area relationship is considered one of ecology's few genuinely near-universal empirical laws, holding across an exceptionally broad range of taxa, spatial scales (from local plots to continents), and habitat types, though the specific mechanistic explanation (sampling effect, habitat heterogeneity effect, area-per-se/extinction-immigration dynamics) contributing to any given observed relationship can vary by context and is not always separable from a single dataset alone.
- Island species-area relationships (steeper $z$ values) are mechanistically explained within the theory of island biogeography (below) as reflecting the joint influence of area on both extinction rate (smaller islands support smaller, more extinction-prone populations) and, to a lesser degree, immigration rate.

### The Theory of Island Biogeography

Developed by MacArthur and Wilson (1963, 1967), providing the foundational equilibrium model explaining island species richness as a dynamic balance between ongoing colonization and extinction rates, rather than a static function of area alone:

$$\hat{S} = \frac{IE}{I+E}$$

conceptually, where equilibrium species richness $\hat{S}$ occurs at the point where immigration rate $I$ (declining with existing richness, since fewer new species remain available to colonize, and declining with isolation/distance from source pool) equals extinction rate $E$ (increasing with existing richness due to increased competition, and decreasing with island area due to larger, more extinction-resistant populations).

```mermaid
flowchart LR
    A[Distance from Mainland Source Pool] -->|Increases| B[Reduced Immigration Rate]
    C[Island Area] -->|Decreases| D[Increased Extinction Rate]
    B --> E[Lower Equilibrium Species Richness]
    D --> E
    F[Larger Area] --> G[Lower Extinction Rate]
    H[Closer Distance] --> I[Higher Immigration Rate]
    G --> J[Higher Equilibrium Species Richness]
    I --> J
```

**Key Points**

- The model's central predictions — smaller and more isolated islands support lower equilibrium species richness, and species composition undergoes continual, ongoing turnover even at equilibrium richness (species identity changes even as total richness remains stable) — have received substantial though not unqualified empirical support across numerous island systems and, by extension, habitat "islands" more broadly (montane sky islands, forest fragments in an agricultural matrix, lake systems).
- The theory of island biogeography directly underpins the application of these same area-isolation principles to habitat fragmentation and landscape connectivity, since a habitat fragment surrounded by an inhospitable matrix functions analogously to a true oceanic island for area-sensitive, dispersal-limited species — a conceptual bridge extensively developed in the reserve design and conservation biology literature (the "SLOSS" debate — single large or several small reserves — drew directly on island biogeography predictions, though subsequent work has substantially qualified simple area-based reserve design rules).

### Latitudinal Diversity Gradient

One of the most extensively documented large-scale ecological biogeographic patterns: species richness for most taxonomic groups increases from the poles toward the equator, observed with notable consistency across terrestrial, marine, and freshwater systems and across a very wide range of taxa.

| Proposed Mechanism | Core Logic |
| --- | --- |
| Energy/productivity hypothesis | Higher solar energy input and primary productivity at low latitudes support more individuals and, by extension, more species |
| Evolutionary time/tropical stability hypothesis | Tropical regions experienced less severe Pleistocene climatic disruption, allowing longer uninterrupted diversification |
| Diversification rate hypothesis | Higher speciation rates and/or lower extinction rates in tropical regions, potentially linked to higher ambient temperature accelerating molecular evolutionary rate |
| Area hypothesis | Historically greater total tropical land/ocean area available for diversification |
| Biotic interactions hypothesis | More intense biotic interactions (competition, predation, parasitism) in the tropics drive finer niche partitioning and higher coexisting diversity |

**Key Points**

- [Inference] No single mechanism among those proposed above is generally considered fully sufficient on its own to explain the latitudinal diversity gradient; most contemporary syntheses treat several of these mechanisms as jointly contributing, non-mutually-exclusive explanations, and the relative contribution of each remains an actively researched and debated question rather than a resolved matter, despite the pattern itself being extremely well documented empirically.
- The gradient is not perfectly universal; some taxonomic groups (e.g., certain parasitoid wasp families, some soil-dwelling invertebrate groups, and various Northern Hemisphere-biased groups) show weak, absent, or even reversed latitudinal richness patterns, indicating the gradient, while broadly general, is not an inviolable ecological law.

### Rapoport's Rule

An additional, more contested latitudinal pattern proposing that species' geographic range sizes (particularly latitudinal range extent) tend to increase with increasing latitude, such that high-latitude species typically occupy broader latitudinal ranges than tropical species.

**Key Points**

- [Inference] Empirical support for Rapoport's rule is considerably more mixed and taxon-/region-dependent than support for the latitudinal diversity gradient itself, with numerous documented exceptions, and its status as a broadly general ecological pattern (as opposed to a pattern restricted to particular taxa or regions, notably originally described for North American groups) remains actively debated in the biogeography literature.

### Elevational Diversity Gradients

An analogous pattern along elevational gradients within mountainous regions, though empirically more variable than the latitudinal gradient:

**Key Points**

- While richness often declines monotonically with increasing elevation (mirroring the latitudinal pattern, consistent with an energy/productivity-based mechanism), a substantial number of studies instead document a mid-elevation richness peak (a hump-shaped rather than monotonically declining pattern), attributed to the interaction of decreasing energy/productivity with elevation and increasing habitat heterogeneity or intermediate climatic conditions at mid-elevations, along with domain constraint effects (the "mid-domain effect," a purely geometric null model prediction that random placement of species ranges within a bounded elevational or latitudinal domain alone produces a mid-domain richness peak, independent of any environmental gradient).

### Biome Classification and Distribution

Ecological biogeography also addresses the large-scale distribution of biomes (major terrestrial community types defined by characteristic vegetation structure and climate), classically formalized through climate-vegetation correlational frameworks such as the Whittaker biome classification (organizing biomes along temperature and precipitation axes) and the Köppen-Geiger climate classification system, both widely used as baseline frameworks for projecting biome distribution shifts under climate change scenarios.

**Example**

Climate envelope/species distribution modeling: Statistically relating current species or biome occurrence to climatic covariates (mean annual temperature, precipitation seasonality, etc.) to generate a quantitative "climate envelope," subsequently projected onto future climate scenario data to predict potential future range shifts — a widely used ecological biogeographic tool for climate change impact assessment, though carrying the significant caveat (discussed under Ecosystem Modeling) that it generally assumes current climate-distribution relationships remain valid under novel future climatic conditions and does not explicitly incorporate dispersal constraints or biotic interaction changes unless specifically extended to do so.

### Integration with Landscape Ecology and Connectivity

Ecological biogeographic principles governing dispersal, colonization, and area-richness relationships directly inform landscape-scale connectivity and fragmentation theory: the equilibrium theory of island biogeography's emphasis on isolation and area as joint determinants of richness provides the conceptual foundation subsequently extended into metapopulation theory and the landscape connectivity frameworks addressed elsewhere in this chapter, illustrating the close conceptual continuity between biogeographic pattern at continental/global scale and landscape-scale fragmentation dynamics at finer spatial resolution.

**Related Topics**

- Theory of Island Biogeography and the SLOSS Debate
- Species-Area Relationships and Sampling Effect Mechanisms
- Latitudinal Diversity Gradient Hypotheses
- Fundamental vs. Realized Niche Theory
- Mid-Domain Effect and Elevational Diversity Patterns
- Species Distribution Modeling and Climate Envelope Projection
- Metapopulation Theory and Landscape Connectivity