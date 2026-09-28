## Extreme Events and Ecosystem Disturbance


### Overview

Extreme climatic and weather events — including heatwaves, droughts, floods, wildfires, and intensified storms — represent acute, discrete perturbations to ecosystems, distinct from the gradual, chronic pressures of mean-state climate change. Anthropogenic climate change is altering the frequency, intensity, duration, and spatial extent of many extreme event categories, with disturbance ecology providing the conceptual framework for understanding ecosystem responses.

### Disturbance Ecology Framework

**Key Points**

- A **disturbance** is defined as a discrete event that disrupts ecosystem, community, or population structure and alters resource availability, substrate availability, or the physical environment.
- Disturbance regimes are characterized by several key parameters: **frequency** (how often events occur), **intensity** (physical force or energy of the event), **severity** (magnitude of ecological impact), **extent** (spatial area affected), and **timing/seasonality**.
- **Ecological resilience** refers to a system's capacity to absorb disturbance while retaining its fundamental structure, function, and feedbacks; **resistance** refers to a system's capacity to remain unchanged during a disturbance event itself.
- Climate change can shift disturbance regimes along any of these parameters — for example, increasing wildfire frequency without necessarily changing per-event intensity, or increasing storm intensity without changing frequency.

$$R = f(regime\ history, species\ traits, landscape\ context)$$

Ecosystem response to a disturbance regime shift is a function of the system's disturbance history (which shapes existing species trait composition and adaptation), the functional traits of resident species (e.g., fire tolerance, drought tolerance, recolonization ability), and landscape context (fragmentation, connectivity to recolonization sources).

```mermaid
flowchart TD
    A[Climate change] --> B[Altered disturbance regime parameters]
    B --> C[Frequency change]
    B --> D[Intensity change]
    B --> E[Seasonal timing change]
    B --> F[Spatial extent change]
    C --> G{Ecosystem resilience threshold}
    D --> G
    E --> G
    F --> G
    G -->|Within capacity| H[Recovery to prior state]
    G -->|Exceeded| I[Regime shift to alternative stable state]
```

### Heatwaves

**Key Points**

- Defined generally as periods of anomalously high temperature persisting over multiple consecutive days, though specific thresholds vary by region and application (agricultural, public health, ecological).
- Marine heatwaves are a parallel oceanic phenomenon, defined as periods of anomalously warm sea surface temperature, and have been linked to mass coral bleaching events, kelp forest die-off, and shifts in marine species distributions.
- Physiological mechanisms of heat-related mortality include protein denaturation, oxidative stress, and, in ectotherms, exceedance of critical thermal maxima ($CT_{max}$) beyond which normal physiological function fails.
- Terrestrial heatwave impacts include direct mortality in heat-sensitive species, reduced reproductive success, and interaction with drought stress to compound plant mortality.

### Drought

**Key Points**

- Ecological drought impact depends on both meteorological drought intensity (precipitation deficit) and the resulting soil/plant water stress, which is mediated by evapotranspiration demand — meaning warming alone can intensify ecological drought severity even without a change in precipitation.
- Tree mortality during severe drought is commonly attributed to two, potentially interacting, mechanisms: **hydraulic failure** (xylem cavitation disrupting water transport under extreme water stress) and **carbon starvation** (stomatal closure to limit water loss reduces photosynthetic carbon gain below metabolic maintenance needs).
- Drought frequently interacts synergistically with other disturbance agents — drought-stressed trees typically show reduced defensive capacity against bark beetle and other pest outbreaks, and drought-cured vegetation increases wildfire fuel flammability.

### Wildfire

**Example**

Fire regime shifts have been documented in numerous fire-adapted biomes worldwide, with warming and drying trends contributing to longer fire seasons and, in some regions, increased area burned — though attribution of any specific fire event or season to climate change specifically (versus fuel accumulation from fire suppression history, ignition patterns, or other factors) requires case-specific analysis rather than blanket assumption.

- **Fire-adapted ecosystems**: Many biomes (Mediterranean shrubland, some coniferous forests, savanna grasslands) have evolved fire-dependent regeneration strategies (e.g., serotinous cones requiring fire heat to release seeds, resprouting from fire-resistant root structures).
- **Regime shift risk**: When fire frequency or intensity exceeds the tolerance threshold of the historically dominant vegetation type (e.g., repeated short-interval fire preventing tree seedling maturation to reproductive age), ecosystems can convert to an alternative vegetation state (e.g., forest to shrubland or grassland) — a disturbance-driven regime shift.
- **Post-fire succession**: Recovery trajectory depends on fire severity, seed bank/resprout survival, and post-fire climate conditions (e.g., drought during the critical seedling establishment window can prevent forest recovery even where historical fire regime would have allowed it).

```mermaid
flowchart LR
    A[Historical fire regime] --> B[Species adapted to<br/>frequency/intensity range]
    C[Climate-driven regime shift:<br/>increased frequency/intensity] --> D{Exceeds species<br/>tolerance threshold?}
    D -->|No| E[Ecosystem persists,<br/>possible compositional shift]
    D -->|Yes| F[Alternative stable state<br/>e.g. forest to shrubland]
```

### Flooding and Storm Intensification

**Key Points**

- Warmer atmospheric temperatures increase atmospheric water vapor holding capacity (per the Clausius-Clapeyron relation, approximately 7% increase per °C), providing physical basis for increased precipitation intensity during extreme rainfall events.
- Coastal ecosystem impacts from storm intensification interact with sea-level rise, compounding flood extent and saltwater intrusion into previously freshwater or terrestrial systems.
- Riparian and floodplain ecosystems have evolved with natural flood disturbance regimes; altered flood timing, frequency, or magnitude can disrupt life-cycle timing of flood-dependent species (e.g., fish spawning cued to natural flood pulses) while extreme floods exceeding historical range can cause erosion and habitat structural damage beyond adapted tolerance.

### Compound and Cascading Events

**Key Points**

- **Compound events** occur when multiple extreme conditions co-occur or occur in rapid succession, producing combined impacts exceeding the sum of individual event effects (e.g., simultaneous heatwave and drought amplifying vegetation stress beyond either factor alone).
- **Cascading disturbances** occur when one disturbance event alters conditions that increase vulnerability to a subsequent, different disturbance type (e.g., drought-killed trees becoming wildfire fuel; wildfire-denuded slopes becoming vulnerable to erosion and landslides during subsequent rainfall).
- [Inference] Compound and cascading event dynamics are increasingly emphasized in the disturbance ecology literature as more ecologically consequential than isolated single-hazard analysis, though quantitative attribution of compound-event probability change to climate change specifically remains methodologically complex and is an active research area.

```mermaid
flowchart TD
    A[Heatwave] --> B[Increased evapotranspiration]
    B --> C[Compounded drought stress]
    C --> D[Tree mortality/fuel accumulation]
    D --> E[Elevated wildfire risk]
    E --> F[Post-fire denuded slopes]
    F --> G[Increased erosion/landslide risk<br/>during subsequent rainfall]
```

### Ecological Recovery and Regime Shifts

**Key Points**

- **Succession**: The process of community reassembly following disturbance; primary succession (from bare substrate) and secondary succession (from partially intact substrate/seed bank) proceed at different rates and via different mechanisms.
- **Alternative stable states**: Some ecosystems exhibit multiple possible stable configurations under similar environmental conditions; sufficiently severe or repeated disturbance can push a system across a threshold into a different stable state that may resist reversion even if the original disturbance driver is removed (hysteresis).
- **Recovery time**: Return to pre-disturbance structure and function can range from years (some grassland systems) to centuries (some old-growth forest systems), meaning increased disturbance frequency under climate change can prevent full recovery between successive events — a phenomenon termed "disturbance interaction" or reduced **inter-disturbance interval**.

### Methodological Approaches

- **Dendrochronology and fire scar analysis**: Tree-ring records used to reconstruct historical drought and fire regime timelines predating instrumental records.
- **Remote sensing burn severity mapping**: Satellite-derived indices (e.g., differenced Normalized Burn Ratio) used to quantify wildfire severity and extent.
- **Event attribution studies**: Statistical climate modeling approaches comparing observed extreme event probability against modeled counterfactual scenarios without anthropogenic climate forcing, used to estimate the degree to which climate change altered event likelihood or intensity.
- **Long-term ecological monitoring plots**: Enable direct measurement of pre- and post-disturbance ecosystem states and recovery trajectories.

**Conclusion**

Extreme events function as the acute, high-visibility mechanism through which gradual climate change translates into abrupt ecological change. Understanding disturbance regime parameters — frequency, intensity, severity, extent, and timing — combined with recognition of compound and cascading event dynamics, provides the framework for anticipating which ecosystems face reduced resilience and elevated risk of crossing thresholds into alternative, potentially less desirable, stable states.

**Related Topics**

- Alternative Stable States and Ecological Hysteresis
- Fire Ecology and Serotiny
- Marine Heatwaves and Coral Bleaching
- Climate Event Attribution Methodology
- Hydraulic Failure vs. Carbon Starvation in Tree Mortality
- Succession Theory and Recovery Trajectories