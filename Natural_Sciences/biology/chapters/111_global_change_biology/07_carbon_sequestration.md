## Carbon Sequestration


### Overview

Carbon sequestration refers to the capture and long-term storage of atmospheric carbon dioxide in biological, geological, or engineered reservoirs, removing it from active exchange with the atmosphere. It encompasses both naturally occurring biological processes and deliberate technological or management interventions, and is increasingly central to climate mitigation strategy as a complement to emissions reduction.

### Categories of Carbon Sequestration

**Key Points**

- **Biological (natural) sequestration**: Carbon uptake and storage via photosynthesis and subsequent incorporation into biomass, soil organic matter, and sediment across terrestrial, freshwater, and marine systems.
- **Geological sequestration**: Injection of captured CO₂ into deep geological formations (depleted oil/gas reservoirs, saline aquifers, basalt formations) for long-term storage.
- **Technological/engineered carbon removal**: Direct air capture (DAC), enhanced weathering, and other engineered approaches that actively extract CO₂ from the atmosphere for storage or utilization.
- **Ocean-based sequestration**: Both natural oceanic carbon uptake (solubility pump, biological pump) and proposed enhancement approaches (ocean alkalinity enhancement, iron fertilization).

```mermaid
flowchart TD
    A[Carbon Sequestration] --> B[Biological/Natural]
    A --> C[Geological]
    A --> D[Technological/Engineered]
    A --> E[Ocean-based]
    B --> B1[Forest & soil carbon]
    B --> B2[Wetland/blue carbon]
    C --> C1[Deep saline aquifers]
    C --> C2[Depleted oil/gas reservoirs]
    D --> D1[Direct air capture]
    D --> D2[Enhanced weathering]
    E --> E1[Solubility pump]
    E --> E2[Biological pump]
```

### Terrestrial Biological Sequestration

**Key Points**

- **Forest carbon pools**: Carbon is stored across multiple pools within a forest ecosystem — aboveground living biomass, belowground root biomass, deadwood, litter, and soil organic carbon — with relative pool size varying substantially by forest type and climate.
- **Net Ecosystem Production (NEP)**: A key flux metric representing the balance between gross ecosystem carbon uptake (gross primary production) and total ecosystem respiration (autotrophic plus heterotrophic).

$$NEP = GPP - R_{eco} = GPP - (R_a + R_h)$$

Where $GPP$ is gross primary production, $R_a$ is autotrophic respiration (plant metabolic respiration), and $R_h$ is heterotrophic respiration (decomposer respiration). A positive NEP indicates the ecosystem is a net carbon sink over the measurement period; a negative NEP indicates a net source.

- **Soil organic carbon (SOC)**: Represents the largest terrestrial carbon pool in many biomes, accumulated through root inputs, litter decomposition, and microbial processing into stable and labile soil carbon fractions with differing residence times.
- **Old-growth vs. young forest dynamics**: [Inference] The relative sequestration rate of young, actively growing forest stands versus mature/old-growth forest stands is context-dependent — young stands often show higher annual biomass accumulation rates per unit area, while old-growth stands typically hold substantially larger total accumulated carbon stocks and may continue to act as net sinks over long timescales, so "which sequesters more carbon" depends on the specific metric (rate vs. total stock) and time horizon under consideration.

### Blue Carbon (Coastal and Marine Vegetated Ecosystems)

**Example**

Mangroves, seagrass meadows, and tidal salt marshes are collectively termed "blue carbon" ecosystems, and are frequently cited as sequestering carbon at markedly higher rates per unit area than many terrestrial forest types, primarily due to high burial rates of organic carbon in anoxic, waterlogged sediments that slow decomposition.

- Anoxic sediment conditions in these systems limit heterotrophic decomposition, allowing organic carbon to accumulate in sediment over centuries to millennia rather than being rapidly respired back to CO₂.
- These ecosystems are simultaneously carbon-dense and highly vulnerable to disturbance (drainage, land conversion, sea-level rise), meaning their degradation can convert a long-accumulated carbon sink into a rapid emissions source.

### Soil Carbon Dynamics and Agricultural Management

**Key Points**

- **Soil carbon saturation**: Soils have a finite capacity to stabilize additional organic carbon, meaning sequestration rate under a given management practice typically declines as soil carbon approaches this saturation point, rather than continuing linearly indefinitely.
- **Management practices associated with increased soil carbon**: Reduced/no-till cultivation, cover cropping, diversified crop rotations, and organic matter amendments (compost, biochar) are commonly cited practices, though realized sequestration outcomes vary by soil type, climate, and baseline management history. [Unverified] Reported soil carbon sequestration rates for specific agricultural practices vary substantially across studies and regions, and some practices previously assumed to reliably increase soil carbon (e.g., no-till in certain contexts) have shown more limited or depth-dependent effects in more recent measurement studies using full soil-profile sampling rather than surface-only sampling.
- **Biochar**: Pyrolyzed organic material added to soil as a relatively stable, slow-decomposing carbon form, proposed both for soil carbon storage and potential soil fertility co-benefits.

### Ocean Carbon Sequestration Mechanisms

**Key Points**

- **Solubility pump**: Physical dissolution of atmospheric CO₂ into surface seawater, enhanced by cold water's higher CO₂ solubility, followed by transport of dissolved carbon to depth via thermohaline circulation.
- **Biological pump**: Photosynthetic fixation of CO₂ by marine phytoplankton, with a fraction of resulting organic carbon sinking as particulate matter (marine snow) to deep water or sediment before remineralization, effectively transferring carbon from the surface mixed layer to long-term deep-ocean or sediment storage.
- **Carbonate pump**: Formation of calcium carbonate shells/structures by marine calcifiers, a fraction of which sink to become sedimentary carbon upon organism death.

```mermaid
flowchart LR
    A[Atmospheric CO2] -->|Dissolution| B[Surface ocean<br/>dissolved inorganic carbon]
    B -->|Photosynthesis| C[Phytoplankton organic carbon]
    C -->|Sinking particulate<br/>organic matter| D[Deep ocean/sediment]
    B -->|Deep water formation,<br/>thermohaline circulation| D
    C -->|Remineralization<br/>at depth| B
```

### Engineered/Technological Carbon Removal

| Method | Mechanism | Key Considerations |
| --- | --- | --- |
| Direct Air Capture (DAC) | Chemical sorbents/solvents extract CO₂ directly from ambient air | Energy-intensive; requires low-carbon energy source to achieve net removal benefit |
| Geological storage (post-capture) | Injection of captured CO₂ into deep porous rock formations, typically capped by impermeable seal rock | Storage security depends on geological site characterization and long-term monitoring |
| Enhanced weathering | Application of crushed silicate rock (e.g., basalt) to accelerate natural CO₂-consuming mineral weathering reactions | Reaction rates and net carbon accounting remain active areas of research |
| Bioenergy with Carbon Capture and Storage (BECCS) | Combustion or processing of biomass for energy, with resulting CO₂ captured and geologically stored | Net carbon benefit depends heavily on biomass sourcing sustainability and full lifecycle accounting |
| Ocean alkalinity enhancement | Addition of alkaline substances to seawater to increase CO₂ absorption capacity and reduce ocean acidification locally | [Unverified] Ecological side effects and measurement/verification methodology remain areas of active research and are not yet fully standardized |

### Quantification and Accounting Challenges

**Key Points**

- **Permanence**: Sequestration methods vary substantially in storage duration — biological pools (especially living biomass) remain vulnerable to disturbance-driven re-release (fire, land-use change, pest outbreak), whereas geological storage is generally characterized as more permanent on human-relevant timescales, assuming site integrity is maintained.
- **Additionality**: A core requirement in carbon accounting/offset frameworks — sequestration must represent carbon storage that would not have occurred under a business-as-usual baseline to be counted as a genuine emissions offset.
- **Leakage**: The risk that protecting or sequestering carbon in one location simply displaces the emitting activity (e.g., logging, agricultural conversion) to another location, netting out the intended benefit.
- **Measurement, Reporting, and Verification (MRV)**: Standardized protocols for quantifying actual sequestration achieved, increasingly incorporating remote sensing, soil sampling, and modeling approaches to reduce uncertainty in carbon credit and offset markets.

### Sequestration in the Global Carbon Budget Context

$$\Delta C_{atm} = E_{FF} + E_{LUC} - S_{ocean} - S_{land}$$

Where $\Delta C_{atm}$ is the net atmospheric carbon increase, $E_{FF}$ is fossil fuel emissions, $E_{LUC}$ is land-use change emissions, and $S_{ocean}$ and $S_{land}$ represent ocean and terrestrial sink uptake respectively. Natural land and ocean sinks currently absorb a substantial fraction of annual anthropogenic emissions, meaning their continued function is critical to current climate trajectories — but sink capacity is itself sensitive to climate change (e.g., warming-driven reduction in ocean CO₂ solubility, drought-driven reduction in terrestrial sink strength), introducing a feedback that could reduce net sink effectiveness over time.

**Conclusion**

Carbon sequestration spans a wide range of biological, geological, and engineered mechanisms operating across vastly different timescales, capacities, and permanence characteristics. Natural biological sinks — forests, soils, and blue carbon ecosystems — currently provide the dominant share of global carbon uptake but face vulnerability to disturbance and climate feedbacks, while engineered removal technologies remain comparatively limited in current deployed capacity but are increasingly incorporated into long-term climate mitigation pathways alongside emissions reduction.

**Related Topics**

- Blue Carbon Ecosystem Conservation and Restoration
- Soil Organic Carbon Saturation Dynamics
- Direct Air Capture Technology and Energy Requirements
- Carbon Offset Markets and Additionality Verification
- Ocean Biological Pump and Marine Snow
- Global Carbon Budget Modeling