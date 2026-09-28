## Biogeochemical Roles of Microbes


### Overview

Microorganisms are the primary catalysts of biogeochemical cycling on Earth, mediating the transformation and movement of essential elements between organic and inorganic forms and across atmospheric, terrestrial, and aquatic reservoirs. Because microbes collectively possess a far broader range of metabolic capabilities than plants and animals, they carry out most of the redox transformations required to sustain global elemental cycles, including many reactions that no other organisms are capable of performing.

### The Carbon Cycle

**Key Points**

- **Primary production**: photosynthetic microorganisms, including cyanobacteria and eukaryotic microalgae, fix atmospheric or dissolved inorganic carbon (CO2) into organic carbon, contributing substantially to global primary production, particularly in marine ecosystems
- **Decomposition and mineralization**: heterotrophic bacteria and fungi degrade complex organic matter (cellulose, lignin, chitin, and other biopolymers) back into simpler compounds and ultimately into CO2, returning fixed carbon to the atmosphere
- **Methanogenesis**: strictly anaerobic archaea (methanogens) produce methane (CH4) as a metabolic end product, typically using substrates such as CO2 and H2, acetate, or methylated compounds, occurring in anoxic environments such as wetlands, ruminant digestive tracts, and landfills
- **Methanotrophy (methane oxidation)**: specialized aerobic and anaerobic bacteria and archaea oxidize methane as an energy source, substantially limiting the amount of methane that escapes to the atmosphere from many environments
- **Carbon sequestration processes**: microbial activity contributes to long-term carbon burial through processes such as the biological pump in marine systems, where sinking organic particles produced by microbial and planktonic activity transport carbon to deep ocean sediments

### The Nitrogen Cycle

**Key Points**

- **Nitrogen fixation**: certain bacteria and archaea (diazotrophs), including free-living soil bacteria, cyanobacteria, and symbiotic rhizobia associated with legume root nodules, convert atmospheric dinitrogen gas (N2) into biologically available ammonia (NH3), using the enzyme complex nitrogenase
- **Nitrification**: a two-step aerobic process in which ammonia-oxidizing bacteria and archaea first convert ammonia to nitrite (NO2⁻), followed by nitrite-oxidizing bacteria converting nitrite to nitrate (NO3⁻)
- **Denitrification**: under anaerobic conditions, denitrifying bacteria sequentially reduce nitrate through nitrite, nitric oxide, and nitrous oxide, ultimately to N2 gas, returning fixed nitrogen to the atmosphere and closing the cycle
- **Anaerobic ammonium oxidation (anammox)**: specialized bacteria directly combine ammonium and nitrite to produce N2 gas under anaerobic conditions, representing a significant and, at the time of its discovery, unexpected pathway of nitrogen loss from aquatic and marine systems
- **Dissimilatory nitrate reduction to ammonium (DNRA)**: an alternative anaerobic pathway that reduces nitrate to ammonium rather than to N2, retaining fixed nitrogen within the ecosystem rather than releasing it to the atmosphere

### Diagram: The Microbial Nitrogen Cycle

```mermaid
flowchart TD
    A[Atmospheric N2] -->|Nitrogen fixation - diazotrophs| B[Ammonia / Ammonium]
    B -->|Nitrification step 1 - ammonia oxidizers| C[Nitrite]
    C -->|Nitrification step 2 - nitrite oxidizers| D[Nitrate]
    D -->|Denitrification| A
    B -->|Anammox with nitrite| A
    D -->|DNRA| B
    E[Organic nitrogen - proteins, nucleic acids] -->|Ammonification/mineralization| B
```

### The Sulfur Cycle

**Key Points**

- **Sulfate reduction**: anaerobic sulfate-reducing bacteria and archaea use sulfate (SO4²⁻) as a terminal electron acceptor during anaerobic respiration, producing hydrogen sulfide (H2S) as an end product, a process of major importance in anoxic marine sediments
- **Sulfide oxidation**: chemolithotrophic sulfur-oxidizing bacteria (including some found at hydrothermal vents) oxidize reduced sulfur compounds (H2S, elemental sulfur, thiosulfate) back to sulfate, often coupling this oxidation to carbon fixation in chemosynthetic primary production
- **Sulfur disproportionation**: certain specialized bacteria can simultaneously oxidize and reduce intermediate sulfur compounds (such as elemental sulfur or thiosulfate) in a single organism, generating both sulfate and sulfide from a single substrate
- Chemosynthetic sulfur-oxidizing symbionts support entire deep-sea hydrothermal vent and cold seep ecosystems, forming the primary productivity base for communities living in the complete absence of sunlight

### The Phosphorus Cycle

**Key Points**

- Unlike carbon, nitrogen, and sulfur, the phosphorus cycle has no significant atmospheric gaseous phase under normal environmental conditions, and cycling occurs predominantly through mineral weathering, solubilization, and biological uptake/release
- **Phosphate solubilization**: certain soil bacteria and fungi produce organic acids or phosphatase enzymes that convert insoluble mineral or organic phosphorus into soluble, bioavailable forms
- **Microbial phosphorus immobilization and mineralization**: microorganisms take up and store phosphorus intracellularly (immobilization) and later release it upon cell death and decomposition (mineralization), regulating phosphorus availability to plants and other organisms in an ecosystem
- Because phosphorus availability is frequently a limiting nutrient in many ecosystems, microbial solubilization and cycling activity can substantially influence overall ecosystem primary productivity

### Diagram: Elemental Cycles Mediated by Microbial Metabolism (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" font-family="Helvetica, Arial, sans-serif">
<text x="390" y="24" font-size="16" font-weight="bold" text-anchor="middle">Microbially Mediated Elemental Cycles (svg_diagram)</text>
<circle cx="150" cy="130" r="70" fill="#e9c46a" opacity="0.85" />
<text x="150" y="120" font-size="13" font-weight="bold" text-anchor="middle">Carbon</text>
<text x="150" y="138" font-size="9" text-anchor="middle">Fixation, decomposition,</text>
<text x="150" y="150" font-size="9" text-anchor="middle">methanogenesis</text>
<circle cx="340" cy="130" r="70" fill="#8ab17d" opacity="0.85" />
<text x="340" y="120" font-size="13" font-weight="bold" text-anchor="middle">Nitrogen</text>
<text x="340" y="138" font-size="9" text-anchor="middle">Fixation, nitrification,</text>
<text x="340" y="150" font-size="9" text-anchor="middle">denitrification, anammox</text>
<circle cx="530" cy="130" r="70" fill="#f4a261" opacity="0.85" />
<text x="530" y="120" font-size="13" font-weight="bold" text-anchor="middle">Sulfur</text>
<text x="530" y="138" font-size="9" text-anchor="middle">Sulfate reduction,</text>
<text x="530" y="150" font-size="9" text-anchor="middle">sulfide oxidation</text>
<circle cx="700" cy="130" r="55" fill="#a6a1a1" opacity="0.85" />
<text x="700" y="122" font-size="12" font-weight="bold" text-anchor="middle">Phosphorus</text>
<text x="700" y="140" font-size="9" text-anchor="middle">Solubilization,</text>
<text x="700" y="152" font-size="9" text-anchor="middle">mineralization</text>

<text x="390" y="260" font-size="11" text-anchor="middle" fill="#555">All four cycles are functionally interconnected through shared organic matter pools and coupled redox reactions</text>

</svg>

### Chemolithotrophy and Alternative Energy Metabolisms

**Key Points**

- Many biogeochemically important microorganisms are **chemolithotrophs**, deriving energy from the oxidation of inorganic compounds (ammonia, nitrite, reduced sulfur species, ferrous iron, hydrogen) rather than from organic carbon or light
- **Iron cycling**: iron-oxidizing bacteria convert ferrous iron (Fe²⁺) to ferric iron (Fe³⁺) under appropriate redox and pH conditions, while iron-reducing bacteria carry out the reverse reaction, often coupling iron reduction to anaerobic respiration using Fe³⁺ as a terminal electron acceptor
- **Manganese cycling**: analogous oxidation and reduction reactions occur for manganese, mediated by specialized manganese-oxidizing and manganese-reducing microorganisms
- Chemolithotrophic metabolism allows microbial life to persist and drive biogeochemical transformations in environments entirely lacking sunlight, including deep subsurface, deep-sea, and subglacial environments

### Practical Example

**Example: Assessing Denitrification Potential in a Wetland Soil Sample**

1. Collect soil cores from the wetland site under study, preserving anaerobic conditions during transport where feasible.
2. Incubate soil subsamples under anaerobic conditions with nitrate amendment and acetylene addition (acetylene blocks the final reduction step from nitrous oxide to N2, allowing nitrous oxide accumulation to be measured as a proxy for total denitrification activity).
3. Measure nitrous oxide accumulation over the incubation period using gas chromatography.
4. Quantify denitrification potential rates based on the measured nitrous oxide production, normalized to soil mass or volume.
5. Complement rate measurements with molecular quantification of denitrification functional genes (e.g., *nirS*, *nirK*, *nosZ*) via quantitative PCR to relate measured activity to the underlying denitrifying community's genetic potential.

[Results in steps 2–4 may vary depending on soil moisture, temperature, organic carbon availability, and native nitrate concentrations, all of which are known to substantially influence measured denitrification rates.]

### Global and Applied Significance

- Microbial biogeochemical activity directly regulates atmospheric greenhouse gas concentrations, since processes such as methanogenesis, methanotrophy, denitrification (producing the potent greenhouse gas nitrous oxide), and carbon mineralization collectively influence global carbon and nitrogen budgets.
- Agricultural practices, including fertilizer application and soil management, substantially influence microbial nitrogen cycling processes, with implications for both crop productivity and unintended environmental impacts such as nitrate leaching and nitrous oxide emissions.
- Engineered biological wastewater treatment systems deliberately harness microbial nitrogen and phosphorus cycling processes (e.g., nitrification-denitrification systems, and increasingly anammox-based processes for more energy-efficient nitrogen removal) to remove excess nutrients before effluent discharge.
- Understanding microbial biogeochemical cycling is essential for predicting ecosystem responses to climate change, since shifts in temperature, moisture, and oxygen availability can significantly alter the balance between competing microbial processes (e.g., the balance between methanogenesis and methanotrophy in thawing permafrost). [Inference: the precise magnitude and trajectory of such shifts under specific future climate scenarios remains an area of active modeling and research with meaningful uncertainty.]

**Related Topics**

- Chemolithotrophy and alternative electron donor/acceptor metabolisms
- Anaerobic ammonium oxidation (anammox) and engineered nitrogen removal
- Methanogenesis and methanotrophy in wetland and permafrost systems
- Microbial iron and manganese cycling
- Biological wastewater treatment processes
- Climate change impacts on microbial biogeochemical cycling
- Deep-sea hydrothermal vent chemosynthetic ecosystems