## Plankton and Marine Food Webs


### Overview

Plankton — organisms that drift with ocean currents rather than swimming strongly against them — form the base and much of the intermediate structure of marine food webs, encompassing an enormous taxonomic and size range from submicron viruses to large gelatinous zooplankton several meters in length. Understanding plankton ecology and its trophic linkages is foundational to understanding marine primary production, fisheries productivity, and the ocean's role in global biogeochemical cycling.

### Classification by Function

```mermaid
flowchart TD
    A[Plankton] --> B[Phytoplankton]
    A --> C[Zooplankton]
    A --> D[Bacterioplankton]
    A --> E[Virioplankton]
    A --> F[Mixoplankton]
    B --> B1[Photosynthetic primary producers]
    C --> C1[Heterotrophic consumers, holoplankton and meroplankton]
    D --> D1[Heterotrophic and chemosynthetic bacteria/archaea]
    E --> E1[Viruses infecting plankton hosts]
    F --> F1[Organisms combining photosynthesis and phagotrophy]
```

### Classification by Size

| Size Class | Approximate Range | Example Taxa |
| --- | --- | --- |
| Femtoplankton | <0.2 μm | Viruses |
| Picoplankton | 0.2–2 μm | Cyanobacteria (*Prochlorococcus*, *Synechococcus*), heterotrophic bacteria |
| Nanoplankton | 2–20 μm | Small flagellates, small diatoms |
| Microplankton | 20–200 μm | Larger diatoms, dinoflagellates, ciliates, copepod nauplii |
| Mesoplankton | 200 μm–20 mm | Copepods, krill larvae, chaetognaths |
| Macroplankton | 20–200 mm | Krill, larger jellyfish, salps |
| Megaplankton | >200 mm | Large jellyfish (e.g., lion's mane jellyfish), some siphonophores |

**Key Points**

- Size structures nearly every aspect of plankton ecology, including predator-prey feeding relationships (predator gape/capture mechanism constrains prey size range), sinking rate (larger particles/organisms generally sink faster, per Stokes' Law, with direct consequences for the biological carbon pump), and metabolic rate scaling.
- *Prochlorococcus*, a picoplanktonic cyanobacterium, is understood to be numerically the most abundant photosynthetic organism on Earth and a major contributor to global oceanic primary production despite its extremely small individual cell size, illustrating that numerical/biomass dominance in plankton communities does not track intuitively with organism size.

### Life History Classification

- **Holoplankton**: Organisms that spend their entire life cycle as plankton (e.g., copepods, most diatoms, salps, chaetognaths)
- **Meroplankton**: Organisms that are planktonic only during a specific life stage, typically larval, before settling into a benthic or nektonic adult form (e.g., larvae of most benthic invertebrates — barnacles, crabs, mollusks, echinoderms — and many fish larvae)

**Key Points**

- Meroplanktonic larval stages provide the primary dispersal mechanism for many otherwise sessile or low-mobility benthic adult organisms, directly linking benthic population connectivity to physical oceanographic transport processes (currents, upwelling/downwelling) that determine larval dispersal distance and settlement success.

### Phytoplankton and Primary Production

Phytoplankton (diatoms, dinoflagellates, coccolithophores, cyanobacteria, and various smaller flagellate groups) account for a substantial majority of total global primary production, despite constituting a comparatively small fraction of total global photosynthetic biomass relative to terrestrial vegetation — a disparity explained by phytoplankton's very rapid turnover rate (days, versus years to decades for most terrestrial plant biomass) rather than by standing biomass comparison alone.

$$\text{Net Primary Production (NPP)} = \text{Gross Primary Production} - \text{Autotrophic Respiration}$$

**Key Points**

- Phytoplankton growth is governed by light availability (interacting with the euphotic zone depth discussed under Ocean Zones), temperature, and nutrient availability (nitrogen and phosphorus predominantly, with iron serving as an additional, often overlooked limiting micronutrient in specific high-nutrient, low-chlorophyll oceanic regions such as the Southern Ocean and equatorial Pacific, per the iron limitation hypothesis).
- Phytoplankton community composition (diatom- versus dinoflagellate- versus cyanobacteria-dominated) has direct food web consequences: diatoms, with their relatively large size and silica frustules, are generally more efficiently grazed and channel more energy directly into larger zooplankton and, subsequently, fish production, while smaller picoplanktonic/nanoplanktonic taxa more typically channel energy through the microbial loop (below) before reaching higher trophic levels.

### Zooplankton

The dominant heterotrophic grazers and micro/mesopredators of the pelagic food web, spanning an enormous taxonomic range but numerically and functionally dominated in most marine systems by copepods (small crustaceans), widely considered the most numerically abundant multicellular animal group on Earth.

**Key Points**

- Copepods and other mesozooplankton graze directly on phytoplankton, transferring primary production energy to higher trophic levels (planktivorous fish, baleen whales in the case of larger zooplankton such as krill), and their grazing rate and selectivity substantially shape phytoplankton community composition and bloom dynamics.
- Gelatinous zooplankton (true jellyfish, ctenophores, salps, siphonophores) constitute a functionally distinct and, in many systems, increasingly prominent component of zooplankton communities; some evidence suggests certain jellyfish populations have increased in specific regions in recent decades (potentially linked to overfishing of competing/predatory fish, eutrophication, or warming), though the generality and drivers of this pattern across different regional systems remain actively studied and are not uniformly established. [Inference] Claims of a globally general "jellyfish increase" trend should be treated with appropriate caution given substantial regional variability and methodological challenges in obtaining consistent long-term jellyfish abundance data.

### The Microbial Loop

A conceptually important refinement to classical linear marine food chain models (Azam et al., 1983), recognizing that a substantial fraction of phytoplankton-derived organic carbon (dissolved organic carbon released by phytoplankton exudation, viral lysis, and "sloppy feeding" by zooplankton) is not directly consumed by classical grazing food chains but instead enters a separate microbial pathway.

```mermaid
flowchart TD
    A[Phytoplankton] --> B[Dissolved Organic Carbon Release]
    B --> C[Heterotrophic Bacteria Uptake]
    C --> D[Bacterial Biomass Production]
    D --> E[Heterotrophic Nanoflagellate Grazing]
    E --> F[Ciliate Grazing]
    F --> G[Reintegration into Classical Food Chain via Mesozooplankton]
    A --> H[Direct Grazing by Mesozooplankton - Classical Food Chain]
```

**Key Points**

- The microbial loop effectively "recaptures" otherwise-lost dissolved organic carbon and channels it back toward higher trophic levels via a chain of progressively larger microbial and protistan intermediaries, though with substantial trophic transfer efficiency loss at each additional step, meaning energy processed through the microbial loop generally reaches fish and other larger consumers considerably less efficiently than energy transferred via direct classical grazing food chains.
- Viral lysis of phytoplankton and bacterial cells ("viral shunt") is now recognized as a major, quantitatively substantial pathway diverting organic carbon away from grazing food chains and into the dissolved organic carbon pool feeding the microbial loop, representing a comparatively recently appreciated (relative to grazing) but ecologically substantial component of marine carbon flow.

### Trophic Structure and the Biological Pump

```mermaid
flowchart LR
    A[Phytoplankton - Primary Production] --> B[Zooplankton Grazing]
    B --> C[Planktivorous Fish]
    C --> D[Piscivorous Fish, Marine Mammals]
    A --> E[Sinking Particulate Organic Matter]
    B --> F[Fecal Pellets]
    E --> G[Export to Deep Ocean]
    F --> G
    G --> H[Deep-Sea Food Web / Long-Term Carbon Sequestration]
```

**Key Points**

- The "biological pump" describes the net downward transport of organic carbon from the euphotic zone to deeper waters via sinking particulate organic matter (dead cells, fecal pellets, aggregated "marine snow"), diel vertical migration (organisms feeding at the surface and metabolizing/excreting at depth, actively transporting carbon downward), and occasional larger sinking events (e.g., whale falls), constituting a major pathway by which the ocean sequesters atmospheric carbon on timescales ranging from years to millennia depending on the depth and fate of exported material.
- Trophic transfer efficiency (the proportion of energy/biomass successfully transferred from one trophic level to the next) in marine pelagic food webs is commonly estimated in the range of approximately 10% per trophic step (a widely cited rule-of-thumb ecological efficiency figure), though with substantial documented variation depending on prey quality, predator physiology, and specific trophic linkage; this efficiency constraint fundamentally limits the total biomass achievable at higher trophic levels relative to primary production.

### Harmful Algal Blooms (HABs)

A specific, ecologically and economically consequential phytoplankton phenomenon in which certain toxin-producing phytoplankton taxa (notably certain dinoflagellate and cyanobacteria genera) proliferate to high density, directly linking back to the nutrient limitation and eutrophication material addressed under Ecosystem Ecology, since HAB frequency and intensity are frequently associated with nutrient enrichment (particularly in coastal and estuarine systems receiving substantial anthropogenic nutrient loading).

**Key Points**

- HAB toxins can bioaccumulate through the food web (notably in filter-feeding shellfish, which concentrate toxins from ingested toxic phytoplankton), posing direct human health risks (paralytic shellfish poisoning and related syndromes) in addition to direct ecological impacts (fish kills, marine mammal mortality events).

### Diel Vertical Migration

Discussed under Ocean Zones, the daily vertical movement of many mesopelagic and zooplankton taxa (ascending to feed near the surface at night, descending to depth during daylight, generally interpreted as a predator-avoidance strategy balancing feeding opportunity against visual predation risk) constitutes both a major food web linkage mechanism (connecting surface primary production to deeper water column and benthic communities via excretion, mortality, and predation at depth) and a substantial contributor to the biological pump's active transport component.

### Integration with Broader Marine Ecology

Plankton ecology and marine food web structure directly link to the physical oceanographic processes discussed under Ocean Zones (light availability, thermocline structure, upwelling-driven nutrient delivery all directly govern phytoplankton production and, cascading upward, zooplankton and fish production), and to global biogeochemical cycling (marine primary production and the biological pump constitute a major component of the global carbon cycle addressed under Ecosystem Ecology, while phytoplankton nutrient uptake and zooplankton excretion directly couple to the nitrogen and phosphorus cycles at ocean scale).

**Related Topics**

- Ocean Zones, Upwelling, and Nutrient Delivery to the Euphotic Zone
- The Biological Pump and Ocean Carbon Sequestration
- Microbial Loop and Viral Shunt Dynamics
- Harmful Algal Blooms and Coastal Eutrophication
- Iron Limitation and High-Nutrient Low-Chlorophyll Ocean Regions
- Diel Vertical Migration and Predator Avoidance Strategy
- Trophic Transfer Efficiency and Marine Fisheries Productivity