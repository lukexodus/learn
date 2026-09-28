## Wildlife Management


### Overview and Scope

Wildlife management applies ecological principles to the management of wild animal populations and their habitats, addressing objectives that span conservation of threatened species, sustainable use of harvestable populations, control of overabundant or invasive populations, and mitigation of human-wildlife conflict. The field integrates population ecology, habitat science, and applied decision-making frameworks, historically rooted in game management traditions but substantially broadened in scope to encompass non-game and biodiversity conservation objectives.

### Population Monitoring and Estimation Methods

Effective wildlife management fundamentally depends on reliable estimation of population size, density, and demographic parameters (survival, reproduction, recruitment), since management decisions and harvest quotas require accurate baseline population data.

```mermaid
flowchart TD
    A[Population Estimation Methods] --> B[Mark-Recapture]
    A --> C[Distance Sampling]
    A --> D[Camera Trap Surveys]
    A --> E[Aerial Survey/Count]
    A --> F[Occupancy Modeling]
    B --> G[Population Size and Density Estimates]
    C --> G
    D --> G
    E --> G
    F --> H[Distribution and Detection Probability Estimates]
```

**Mark-Recapture Methods**

$$\hat{N} = \frac{n_1 \cdot n_2}{m_2}$$

The Lincoln-Petersen estimator, one of the simplest mark-recapture formulations, estimates population size $\hat{N}$ from the number of individuals marked in a first sample ($n_1$), the total number captured in a second sample ($n_2$), and the number of marked individuals recaptured in the second sample ($m_2$), based on the assumption that the proportion of marked individuals in the second sample reflects the proportion of marked individuals in the total population.

**Key Points**

- Mark-recapture methods have been substantially extended beyond the simple Lincoln-Petersen model to incorporate multiple capture occasions, individual heterogeneity in capture probability, and open-population dynamics (accounting for births, deaths, immigration, and emigration between sampling occasions), implemented through more sophisticated statistical frameworks such as Jolly-Seber and related open-population models.
- **Distance sampling** methods estimate population density from the perpendicular distance of detected individuals or groups from a transect line or point, modeling a detection function that accounts for declining detection probability with increasing distance from the observer.
- **Occupancy modeling** addresses the distinct question of species distribution and site-use probability rather than absolute abundance, explicitly accounting for imperfect detection probability to distinguish true absence from failure to detect a present species during a survey.
- Non-invasive monitoring methods, including camera trap surveys and environmental DNA (eDNA) sampling, are increasingly employed to supplement or replace more invasive or logistically intensive traditional survey methods, particularly valuable for elusive, low-density, or sensitive species.

### Harvest Management and Sustainable Yield Concepts

For harvestable wildlife populations (game species, furbearers), harvest management applies population dynamics theory to establish sustainable harvest levels balancing utilization objectives against long-term population persistence.

$$\frac{dN}{dt} = rN\left(1 - \frac{N}{K}\right) - H$$

This logistic growth model incorporating harvest rate $H$ provides a foundational, though simplified, framework underlying sustainable harvest concepts, with **Maximum Sustainable Yield (MSY)** representing the theoretical maximum harvest level achievable indefinitely without long-term population decline, occurring at $N = K/2$ under this basic model formulation.

**Key Points**

- Adaptive harvest management frameworks increasingly incorporate structured decision-making processes that explicitly account for uncertainty in population dynamics parameters, using ongoing population monitoring data to iteratively refine harvest quota-setting models over successive management cycles, rather than relying on a single fixed harvest model applied without revision.
- **Compensatory versus additive mortality** represents a key consideration in harvest management: compensatory mortality occurs when harvest mortality substitutes for natural mortality that would have occurred anyway (e.g., through reduced density-dependent competition for remaining individuals), resulting in limited net population impact, whereas additive mortality occurs when harvest mortality adds to, rather than substitutes for, natural mortality, more directly reducing population size.
- [Inference] The degree to which harvest mortality functions as compensatory versus additive varies by species, population density relative to carrying capacity, and specific demographic parameters affected, meaning that harvest management models calibrated using an assumption of compensatory mortality may substantially underestimate population-level harvest impact if the true mortality relationship is more additive in a given system.

### Habitat Management

Habitat management interventions address the quality, extent, and configuration of habitat supporting target wildlife populations, frequently employing active management techniques to maintain or restore habitat conditions favorable to management objectives.

**Key Points**

- **Prescribed fire** is widely employed as a habitat management tool in fire-adapted ecosystems, maintaining vegetation structure and successional stage favorable to particular wildlife species, and in some ecosystems substituting for historically more frequent natural fire regimes altered by human fire suppression practices.
- Vegetation manipulation techniques (including mowing, selective timber harvest, and controlled grazing) are used to create or maintain specific habitat structural characteristics (such as early successional habitat, canopy openings, or specific vegetation height and density) required by target species, often calibrated to species-specific habitat requirement research.
- Wetland and riparian habitat management frequently involves water level manipulation (through managed impoundments) to create seasonally appropriate conditions for waterfowl and other wetland-dependent species, requiring careful timing relative to species-specific breeding, migration, and foraging habitat needs.

### Managing Overabundant and Invasive Populations

Wildlife management addresses not only conservation of declining or harvestable populations but also management of overabundant native species (where population density exceeds levels compatible with habitat carrying capacity, human safety, or agricultural interests) and control of invasive non-native species.

**Key Points**

- Overabundant native ungulate populations (in some regions, driven by predator population reduction, habitat alteration favoring the species, or supplemental feeding) can produce documented negative impacts including habitat degradation, reduced biodiversity of co-occurring plant and animal species, and increased human-wildlife conflict, motivating population reduction management interventions including regulated hunting and, in some contexts, fertility control methods.
- Invasive species control programs employ a range of methods including mechanical or chemical removal, biological control (introduction of natural enemies, requiring careful risk assessment to avoid unintended non-target ecological impacts), and, for some eradication-feasible island or isolated population contexts, complete removal campaigns.
- **Fertility control** methods (including immunocontraception approaches) represent an alternative or complementary tool to lethal population control for certain overabundant wildlife management contexts, particularly relevant where lethal control faces public acceptability constraints, though logistical challenges (including the need for repeated treatment administration in many current formulations) can constrain large-scale field application.

### Human-Wildlife Conflict Management

**Key Points**

- Human-wildlife conflict management encompasses a range of approaches including physical exclusion barriers (fencing), aversive conditioning techniques, compensation programs for verified wildlife-caused damage, and, in some contexts, targeted lethal removal of specific conflict-causing individuals, with the appropriate approach varying by species, conflict type, and social context.
- Landscape-level planning approaches, including strategic habitat and land-use configuration to reduce spatial overlap between high-conflict-risk wildlife habitat and human settlement or agricultural areas, represent an increasingly emphasized preventive complement to reactive conflict-response management techniques.

### Wildlife Disease Management

Wildlife disease management addresses both diseases threatening wildlife population health directly and diseases with zoonotic (transmissible to humans) or livestock health significance, requiring coordination across wildlife management, veterinary, and, in the zoonotic disease context, public health institutional frameworks.

**Related Topics**

- Adaptive Harvest Management and Structured Decision-Making
- Compensatory versus Additive Mortality in Harvested Populations
- Prescribed Fire as a Habitat Management Tool
- Immunocontraception and Fertility Control in Wildlife Population Management
- Occupancy Modeling and Imperfect Detection Probability
- Invasive Species Eradication Campaigns on Islands
- Wildlife Disease Surveillance and Zoonotic Risk Management