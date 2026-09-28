## Nitrogen Cycle


### Overview

The nitrogen cycle is the biogeochemical pathway by which nitrogen is converted between its various chemical forms as it moves among the atmosphere, biosphere, hydrosphere, and lithosphere. Unlike carbon, the largest nitrogen reservoir (atmospheric N₂, ~78% of the atmosphere by volume) is chemically inert and inaccessible to most organisms, making biological nitrogen transformation the central bottleneck of the cycle.

### Major Nitrogen Reservoirs

| Reservoir | Approximate Size | Notes |
| --- | --- | --- |
| Atmosphere (N₂ gas) | ~3.9 × 10⁹ Gt N | Triple-bonded, highly stable, biologically unavailable without fixation |
| Ocean (dissolved organic + inorganic N) | ~600–700 Gt N | Includes NO₃⁻, NH₄⁺, dissolved organic nitrogen |
| Soil organic nitrogen | ~95–140 Gt N | Bound in humus, microbial biomass |
| Terrestrial biomass | ~3–5 Gt N | Plant and animal tissue |
| Sedimentary rock | Very large but largely inert | [Unverified: recently recognized as a more significant bioavailable N source than previously assumed in some geologic settings] |

**Key Points**

- Only specialized prokaryotes can break the N≡N triple bond (bond energy ~945 kJ/mol), making biological nitrogen fixation energetically expensive and rate-limiting for primary productivity in many ecosystems.
- Nitrogen frequently acts as the limiting nutrient in terrestrial and marine ecosystems, governing net primary productivity (Liebig's Law of the Minimum).
- Human activity (Haber-Bosch synthesis, fossil fuel combustion, agriculture) has roughly doubled the rate of biologically available nitrogen entering the terrestrial cycle relative to pre-industrial baselines.

### Core Processes

#### 1. Nitrogen Fixation

Conversion of inert N₂ gas into biologically usable ammonia (NH₃) or ammonium (NH₄⁺):

$$N_2 + 8H^+ + 8e^- + 16ATP \xrightarrow{\text{nitrogenase}} 2NH_3 + H_2 + 16ADP + 16P_i$$

Carried out by:

- **Free-living diazotrophs**: *Azotobacter* (aerobic), *Clostridium* (anaerobic), cyanobacteria (e.g., *Anabaena*, *Nostoc*)
- **Symbiotic diazotrophs**: *Rhizobium* species in root nodules of legumes (Fabaceae); *Frankia* in actinorhizal plants (e.g., alder)
- **Abiotic fixation**: Lightning (thermal fixation of N₂ and O₂ into NOₓ), industrial Haber-Bosch process ($N_2 + 3H_2 \rightarrow 2NH_3$, catalyzed at high temperature/pressure)

The nitrogenase enzyme complex is irreversibly inhibited by O₂, requiring specialized protective mechanisms such as leghemoglobin in root nodules or heterocyst compartmentalization in filamentous cyanobacteria.

#### 2. Nitrification

Two-step aerobic oxidation of ammonium to nitrate, performed by chemoautotrophic bacteria/archaea that derive energy from the reaction:

$$NH_4^+ + 1.5O_2 \xrightarrow{\text{Nitrosomonas}} NO_2^- + H_2O + 2H^+$$



$$NO_2^- + 0.5O_2 \xrightarrow{\text{Nitrobacter}} NO_3^-$$

**Key Points**

- Nitrification requires aerobic (oxygenated) conditions and is inhibited in waterlogged or anoxic soils.
- Nitrate ($NO_3^-$) is anionic and does not bind to negatively charged soil colloids, making it highly mobile and prone to leaching into groundwater — a major driver of agricultural nitrate pollution.

#### 3. Assimilation

Plants and microorganisms uptake inorganic nitrogen ($NH_4^+$ or $NO_3^-$) and incorporate it into organic biomolecules (amino acids, nucleic acids, chlorophyll) via enzymes such as nitrate reductase and glutamine synthetase:

$$NO_3^- \xrightarrow{\text{nitrate reductase}} NO_2^- \xrightarrow{\text{nitrite reductase}} NH_4^+ \xrightarrow{\text{GS-GOGAT}} \text{amino acids}$$

Animals obtain organic nitrogen by consuming plants or other animals (trophic transfer), as they cannot assimilate inorganic nitrogen directly.

#### 4. Ammonification (Mineralization)

Decomposers break down nitrogenous organic waste and dead biomass, releasing ammonium:

$$\text{organic-N (proteins, nucleic acids)} \xrightarrow{\text{decomposer enzymes}} NH_4^+$$

This returns fixed nitrogen from organic matter back into the soil inorganic nitrogen pool, making it available for either nitrification or direct plant re-uptake.

#### 5. Denitrification

Anaerobic respiration by facultative anaerobic bacteria (e.g., *Pseudomonas*, *Paracoccus denitrificans*) that use nitrate as a terminal electron acceptor in place of O₂, reducing it stepwise back to N₂ gas:

$$NO_3^- \rightarrow NO_2^- \rightarrow NO \rightarrow N_2O \rightarrow N_2$$

This is the primary pathway returning fixed nitrogen to the atmosphere, closing the cycle. It occurs predominantly in anoxic microsites: waterlogged soils, wetland sediments, and oxygen minimum zones in the ocean.

**Key Points**

- Incomplete denitrification releases nitrous oxide ($N_2O$), a greenhouse gas with roughly 265–300 times the global warming potential of CO₂ over a 100-year horizon and a major stratospheric ozone-depleting agent.
- Denitrification rate is controlled by nitrate availability, organic carbon supply (electron donor), and anoxia.

#### 6. Anammox (Anaerobic Ammonium Oxidation)

A chemolithoautotrophic pathway discovered relatively recently (1990s), in which specialized bacteria (*Planctomycetes*, e.g., *Brocadia*) directly combine ammonium and nitrite to form N₂ gas without an oxygen requirement:

$$NH_4^+ + NO_2^- \rightarrow N_2 + 2H_2O$$

Anammox is now recognized as contributing substantially to N₂ production in marine oxygen minimum zones and engineered wastewater treatment systems, in some settings rivaling classical denitrification in importance.

### Nitrogen Cycle Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 600" font-family="sans-serif">
<text x="450" y="30" text-anchor="middle" font-size="20" font-weight="bold">Nitrogen Cycle (svg_diagram)</text>
<rect x="330" y="55" width="240" height="55" rx="8" fill="#cfe8ff" stroke="#2b6cb0" stroke-width="2" />
<text x="450" y="88" text-anchor="middle" font-size="15" font-weight="bold">Atmospheric N₂</text>
<rect x="330" y="180" width="240" height="55" rx="8" fill="#fefcbf" stroke="#975a16" stroke-width="2" />
<text x="450" y="213" text-anchor="middle" font-size="15" font-weight="bold">Ammonium (NH₄⁺)</text>
<rect x="330" y="300" width="240" height="55" rx="8" fill="#fed7d7" stroke="#9b2c2c" stroke-width="2" />
<text x="450" y="333" text-anchor="middle" font-size="15" font-weight="bold">Nitrite/Nitrate (NO₂⁻/NO₃⁻)</text>
<rect x="60" y="420" width="220" height="55" rx="8" fill="#c6f6d5" stroke="#276749" stroke-width="2" />
<text x="170" y="453" text-anchor="middle" font-size="15" font-weight="bold">Plant/Organic N</text>
<rect x="620" y="420" width="220" height="55" rx="8" fill="#e2d5c3" stroke="#7b5e3b" stroke-width="2" />
<text x="730" y="453" text-anchor="middle" font-size="15" font-weight="bold">Animal Tissue N</text>
<rect x="330" y="530" width="240" height="55" rx="8" fill="#e2e8f0" stroke="#4a5568" stroke-width="2" />
<text x="450" y="563" text-anchor="middle" font-size="14" font-weight="bold">Dead Organic Matter / Waste</text>
<line x1="450" y1="110" x2="450" y2="178" stroke="#2d3748" stroke-width="2" marker-end="url(#arrowN)" />
<text x="460" y="150" font-size="12">N-Fixation</text>
<line x1="450" y1="235" x2="450" y2="298" stroke="#2d3748" stroke-width="2" marker-end="url(#arrowN)" />
<text x="460" y="270" font-size="12">Nitrification</text>
<line x1="330" y1="325" x2="280" y2="425" stroke="#2d3748" stroke-width="2" marker-end="url(#arrowN)" />
<text x="250" y="380" font-size="12">Assimilation</text>
<line x1="570" y1="325" x2="700" y2="422" stroke="#2d3748" stroke-width="2" marker-end="url(#arrowN)" />
<text x="620" y="380" font-size="12">Trophic transfer</text>
<line x1="170" y1="475" x2="380" y2="533" stroke="#2d3748" stroke-width="2" marker-end="url(#arrowN)" />
<line x1="730" y1="475" x2="500" y2="533" stroke="#2d3748" stroke-width="2" marker-end="url(#arrowN)" />
<text x="440" y="510" font-size="12">Death/Excretion</text>
<path d="M400,530 C300,530 250,300 340,205" stroke="#2d3748" stroke-width="1.5" fill="none" stroke-dasharray="4,3" marker-end="url(#arrowN)" />
<text x="230" y="450" font-size="12">Ammonification</text>
<path d="M560,320 C700,300 700,120 570,90" stroke="#9b2c2c" stroke-width="2.5" fill="none" marker-end="url(#arrowN)" />
<text x="620" y="210" font-size="12" fill="#9b2c2c">Denitrification</text>
<path d="M340,190 C280,190 280,320 400,325" stroke="#0b5394" stroke-width="1.5" fill="none" stroke-dasharray="3,2" marker-end="url(#arrowN)" />
<text x="220" y="260" font-size="11" fill="#0b5394">Anammox (NH₄⁺+NO₂⁻→N₂)</text>
</svg>

### Human Perturbation: The Haber-Bosch Effect

```mermaid
flowchart LR
    A[Haber-Bosch Synthesis] --> B[Synthetic Fertilizer Production]
    B --> C[Agricultural Application]
    C --> D[Crop Uptake]
    C --> E[Runoff to Waterways]
    E --> F[Eutrophication]
    F --> G[Algal Blooms]
    G --> H[Hypoxia / Dead Zones]
    C --> I[Volatilization as NH3/N2O]
    I --> J[Atmospheric Deposition]
    I --> K[Greenhouse Gas Forcing]
```

[Unverified: precise global figures vary by source and year] Estimates place anthropogenic nitrogen fixation (industrial + agricultural, including biological fixation from cultivated legumes) as roughly comparable to, or exceeding, natural terrestrial biological nitrogen fixation, making humans the dominant force altering the global nitrogen cycle.

### Eutrophication Pathway

**Example**

A simplified eutrophication cascade in a freshwater lake:

1. Excess $NO_3^-$ and $PO_4^{3-}$ enter via agricultural runoff
2. Algal and cyanobacterial populations undergo exponential growth (bloom)
3. Bloom biomass dies and sinks; aerobic decomposers consume dissolved $O_2$
4. Hypolimnion becomes hypoxic/anoxic (dissolved $O_2 < 2$ mg/L)
5. Fish kills and loss of benthic biodiversity occur
6. Sediment phosphorus release under anoxic conditions can create a self-reinforcing feedback (internal loading)

### Coupling to Other Cycles

- **Redfield ratio**: Marine phytoplankton biomass approximates a stoichiometric ratio of C:N:P = 106:16:1, linking nitrogen availability directly to carbon fixation capacity in the ocean.
- **Carbon-nitrogen coupling**: Terrestrial net primary productivity is frequently nitrogen-limited; the CO₂ fertilization effect on plant growth is constrained by soil nitrogen availability in many biomes.

**Related Topics**

- Carbon Cycle and coupled biogeochemical stoichiometry (Redfield ratio)
- Phosphorus Cycle and co-limitation dynamics
- Eutrophication and Hypoxic (Dead) Zones
- Symbiotic Nitrogen Fixation (Rhizobium-legume symbiosis, root nodule structure)
- Agricultural Nitrogen Management and Fertilizer Use Efficiency
- Nitrous Oxide as a Greenhouse Gas and Ozone-Depleting Substance
- Marine Oxygen Minimum Zones and Anammox Ecology