## Island Biogeography

### Overview

Island biogeography is the study of the distribution and diversity of species on islands (or, by extension, any isolated habitat patch functioning analogously to an island — habitat fragments, mountaintops, lakes). Its central theoretical framework, the **Theory of Island Biogeography**, developed by Robert MacArthur and E.O. Wilson (1967), proposes that species richness on an island represents a dynamic equilibrium between the opposing rates of species immigration and species extinction, rather than a static, saturated endpoint.

### The Equilibrium Theory of Island Biogeography

MacArthur and Wilson's model proposes that the number of species present on an island at any given time reflects a balance between two ongoing, opposing processes:

- **Immigration rate**: the rate at which new species arrive on the island from a mainland or other source pool of species.
- **Extinction rate**: the rate at which species already present on the island go locally extinct.

The equilibrium species number ($\hat{S}$) occurs at the intersection point where the immigration rate curve and extinction rate curve cross — species richness continues to change (turnover continues, with new colonizations offsetting local extinctions) even once this equilibrium point is reached, meaning species identity is not static even when total richness is.

```mermaid
flowchart TD
    A["Species Pool
    (mainland source)"] --> B["Immigration rate:
    decreases as island
    richness increases
    (fewer new species
    remain to arrive)"]
    A --> C["Local extinction rate:
    increases as island
    richness increases
    (more competition,
    smaller populations)"]
    B --> D["Equilibrium richness (S-hat):
    where immigration rate =
    extinction rate"]
    C --> D
    D --> E["Species turnover
    continues at equilibrium:
    identity changes even as
    total richness stabilizes"]
```

### Key Predictor Variables: Island Size and Isolation

The theory identifies two primary island attributes predicted to shift the immigration and extinction curves, and thereby the equilibrium richness:

- **Island area**: larger islands are predicted to have lower extinction rates (larger, more resource-abundant area generally supports larger populations, which are less vulnerable to stochastic extinction) and, in some formulations, are also associated with greater habitat heterogeneity supporting more niches — both effects raising equilibrium richness on larger islands relative to smaller ones.
- **Island isolation (distance from source pool)**: more isolated islands are predicted to have lower immigration rates (fewer individuals/propagules successfully reach a more distant island), lowering equilibrium richness on more isolated islands relative to less isolated ones.

This yields four combinations and predicted richness outcomes:

|  | Near source | Far from source |
| --- | --- | --- |
| **Large island** | Highest equilibrium richness | Intermediate richness |
| **Small island** | Intermediate richness | Lowest equilibrium richness |

**Key Points**

- Larger islands are also predicted to reach equilibrium at a slower turnover rate (lower overall immigration and extinction rates at equilibrium) compared to smaller islands, which are predicted to reach a lower equilibrium richness but with higher species turnover rate at that equilibrium.
- More isolated islands are similarly predicted to show a lower turnover rate at equilibrium (since immigration itself is constrained) relative to less isolated islands at a comparable equilibrium richness.

### The Species-Area Relationship

A closely associated empirical pattern, observed well before and independently of the equilibrium theory itself, is the **species-area relationship**: larger sampled areas (islands or, by extension, mainland habitat patches) generally contain more species. This is commonly described by the power-law function:

$$S = cA^{z}$$

or, in linearized log-log form:

$$\log(S) = \log(c) + z\log(A)$$

where $S$ is species richness, $A$ is area, $c$ is a fitted constant reflecting the taxon and region-specific baseline richness, and $z$ is a fitted exponent (slope in log-log space) describing how steeply richness increases with area.

**Key Points**

- Empirically observed $z$ values for true oceanic island systems are commonly reported in the range of approximately 0.25–0.35, [Unverified — exact typical ranges vary somewhat by taxon, region, and specific dataset examined in the literature], generally steeper than $z$ values observed for comparably sized mainland (non-isolated) sample plots, consistent with the idea that isolation itself (not area alone) contributes to the steepness of the island species-area relationship.
- The species-area relationship is one of the most robust, widely replicated empirical patterns in ecology and biogeography, though the precise mechanistic contribution of pure area effects (larger sampling area encountering more habitat heterogeneity, more individuals, and thus more species by sampling probability alone) versus isolation-driven immigration/extinction dynamics specifically (as emphasized in the equilibrium theory) can be difficult to fully disentangle in any given empirical dataset. [Inference]

### Extensions and Applications Beyond True Oceanic Islands

The "island" concept in island biogeography extends metaphorically to any isolated habitat patch surrounded by an inhospitable or unsuitable matrix:

- **Habitat fragments**: forest fragments surrounded by agricultural or urban land, where fragment size and isolation from other fragments are predicted to influence species richness analogously to true island area and isolation, forming a direct theoretical foundation for **habitat fragmentation** research and **landscape ecology** more broadly.
- **Mountaintops (montane "sky islands")**: high-elevation habitat patches isolated from one another by intervening lowland habitat unsuitable for montane-adapted species, functioning ecologically as islands for such species.
- **Lakes and other isolated aquatic habitats**: functioning as islands for aquatic and semi-aquatic species relative to a matrix of unsuitable terrestrial habitat.
- **Caves and other isolated subterranean habitats**: similarly isolated relative to a surrounding unsuitable matrix for specialized cave-adapted species.

### Reserve Design Implications: SLOSS and Related Debates

Island biogeography theory has been influential (and, in certain respects, controversial) in informing **conservation reserve design**, particularly the long-running **SLOSS debate** ("Single Large Or Several Small" reserves) — given a fixed total area available for conservation, is species richness and long-term persistence better served by one single large reserve, or by several smaller reserves summing to the same total area?

**Key Points**

- Arguments favoring a single large reserve emphasize lower extinction risk for area-demanding or low-density species (e.g., large predators, wide-ranging species) that require large contiguous area to maintain viable population sizes, and generally lower edge-effect exposure (proportionally less perimeter relative to interior area).
- Arguments favoring several smaller reserves emphasize the potential to capture greater total beta diversity if the smaller reserves span more environmental heterogeneity or more distinct community types than a single large reserve of equivalent total area would encompass, and can provide a hedge against catastrophic loss of any single reserve (e.g., to disease, fire, or localized disaster).
- [Inference] There is no single universally correct answer to the SLOSS question; the appropriate reserve design depends heavily on the specific taxa of conservation concern (particularly their area requirements and dispersal ability), the degree of habitat heterogeneity across the landscape, and the specific threats the reserve network is intended to mitigate, and the debate remains actively discussed and context-dependent in applied conservation planning.
- Additional reserve design considerations informed by island biogeography include the value of **habitat corridors** connecting otherwise isolated reserve fragments (predicted to increase effective immigration rates between fragments, analogous to reducing effective isolation in the classic theory) and attention to reserve shape (compact shapes reduce edge-to-interior ratio relative to elongated shapes of equivalent area).

### Limitations and Refinements to the Classical Theory

- The original MacArthur-Wilson model treats all species within a taxonomic group as ecologically equivalent for the purposes of immigration and extinction rate calculation; subsequent theoretical and empirical work has incorporated species-specific traits (dispersal ability, competitive ability, resource requirements, trophic position) that can substantially modify these baseline predictions for any specific species or community.
- The theory as originally formulated emphasizes area and isolation as the primary predictors, but subsequent research has also emphasized the importance of **habitat heterogeneity** (a larger or more topographically/environmentally varied island supporting more distinct niches, independent of area alone) as a contributing driver of island species richness.
- **Unified neutral theory of biodiversity** (Hubbell) extends and reformulates concepts closely related to island biogeography (immigration, speciation, and stochastic local extinction operating on a "local community" analogous to an island, relative to a larger regional "metacommunity" source pool) into a broader, explicitly neutral (non-niche-based) theoretical framework for community assembly and biodiversity patterns more generally, illustrating the continued theoretical influence of the original island biogeography framework well beyond literal islands.

**Conclusion**

Island biogeography theory reframes island species richness as a dynamic equilibrium between ongoing immigration and extinction rates, rather than a fixed or saturated endpoint, with island area and isolation identified as the two primary predictors shifting this equilibrium and the associated species turnover rate. Beyond true oceanic islands, the framework extends directly to habitat fragments, mountaintops, and other isolated habitat patches, giving it substantial applied significance for conservation reserve design (notably the SLOSS debate and the value of habitat corridors), while subsequent theoretical refinements have incorporated habitat heterogeneity, species-specific traits, and connections to broader neutral theory frameworks of biodiversity and community assembly.

**Related Topics**

- Species-area relationships
- Habitat fragmentation and landscape ecology
- Metapopulation dynamics
- SLOSS debate and conservation reserve design
- Unified neutral theory of biodiversity
- Community structure and diversity
- Dispersal ecology and colonization dynamics