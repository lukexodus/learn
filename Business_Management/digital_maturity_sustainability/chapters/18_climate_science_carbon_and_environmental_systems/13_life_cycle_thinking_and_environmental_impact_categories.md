## Life Cycle Thinking and Environmental Impact Categories


Life cycle thinking is the practice of evaluating a product, service, or system across every stage of its existence, from raw material extraction through production, distribution, use, and end of life, rather than at a single facility or moment. Life Cycle Assessment (LCA) is the standardized quantitative method that puts this thinking into practice. It converts physical flows (resources taken from the environment and emissions released to it) into potential environmental impacts, grouped into impact categories such as climate change, acidification, eutrophication, toxicity, land use, water use, and resource depletion. This reference covers the conceptual foundations, the ISO 14040/14044 framework, the computational structure, a detailed treatment of each impact category, characterization and weighting methods, uncertainty and limitations, and applications to digital sustainability and carbon reporting.

**Key Points**

- Life cycle thinking exists to prevent **burden shifting**: reducing one impact, stage, or region while increasing another.
- An LCA has four iterative phases under ISO 14040/14044: goal and scope definition, life cycle inventory (LCI), life cycle impact assessment (LCIA), and interpretation.
- All results are expressed relative to a **functional unit**, which makes systems with different physical outputs comparable.
- LCIA converts inventory flows into impact scores by multiplying each flow by a **characterization factor** and summing within a category.
- Midpoint categories (for example kg CO₂e) have lower uncertainty and clearer causal chains, while endpoint categories (for example disability-adjusted life years) are easier to communicate but carry more modelling uncertainty.
- Climate change is only one of many categories. Reporting carbon alone can hide trade-offs.

---

### Foundations of Life Cycle Thinking

#### Definition and Rationale

Life cycle thinking asks that decisions account for upstream and downstream consequences. A product's most important environmental burden often occurs outside the organization that makes or sells it. Many electronic devices have most of their climate impact in manufacturing, while many appliances and vehicles have most of theirs during use.

The approach emerged from 1960s–1970s resource and energy analyses of packaging (so-called Resource and Environmental Profile Analysis) and was formalized through SETAC working groups in the 1990s and the ISO 14040 series. The UNEP/SETAC Life Cycle Initiative continues to coordinate methodological development.

#### Burden Shifting

Burden shifting occurs when an intervention improves one metric while worsening another. Common patterns:

- **Between stages:** a lightweight material reduces transport emissions but increases production emissions.
- **Between impact categories:** a biofuel lowers fossil carbon but raises land use, water use, and eutrophication.
- **Between regions:** relocating manufacturing to a cleaner-looking site while moving emissions to a supplier overseas.
- **Between media:** a scrubber moves sulphur from air emissions into solid waste or wastewater.

Assessing the full life cycle across multiple categories exposes these shifts.

#### Life Cycle Stages

Typical stages of a physical product system:

1. **Raw material acquisition:** mining, farming, forestry, and fossil extraction.
2. **Material processing:** refining, smelting, polymer synthesis.
3. **Manufacturing and assembly.**
4. **Distribution and transport.**
5. **Use and maintenance:** energy and consumables consumed during the service life.
6. **End of life:** reuse, remanufacturing, recycling, incineration with or without energy recovery, landfill.

#### System Boundary Variants

| Boundary | Covers | Typical Use |
| --- | --- | --- |
| Cradle-to-gate | Extraction through factory gate | Environmental Product Declarations for intermediates, supplier data |
| Gate-to-gate | One process or facility | Site-level hotspot studies |
| Cradle-to-grave | Extraction through disposal | Full consumer product assessment |
| Cradle-to-cradle | Extraction through recycling into a new product | Circular economy evaluations |
| Well-to-wheel | Fuel production through vehicle use | Transport fuels and vehicles |

#### The Life Cycle Family of Methods

| Method | Question Answered | Unit of Result |
| --- | --- | --- |
| LCA (environmental) | What are the environmental impacts? | Impact category scores |
| Life Cycle Costing (LCC) | What are the total costs over the life cycle? | Currency per functional unit |
| Social LCA (S-LCA) | What are the social effects on workers, communities, consumers? | Indicator or performance-reference-point scores (UNEP S-LCA Guidelines) |
| Life Cycle Sustainability Assessment (LCSA) | Combined view | LCA + LCC + S-LCA |

---

### The Standardized LCA Framework

ISO 14040 (principles and framework) and ISO 14044 (requirements and guidelines) define four phases. The process is iterative, and findings in later phases often send the practitioner back to refine earlier ones.

```mermaid
flowchart TD
    A["1. Goal and Scope Definition"] --> B["2. Life Cycle Inventory (LCI)"]
    B --> C["3. Life Cycle Impact Assessment (LCIA)"]
    C --> D["4. Interpretation"]
    D -.->|"Refine boundaries, data, functional unit"| A
    D -.->|"Fill data gaps"| B
    D -.->|"Change method or categories"| C
    E["Direct applications: product design, EPDs, policy, marketing, procurement"] --- D
```

#### Phase 1: Goal and Scope Definition

The goal states the intended application, the reasons for the study, the intended audience, and whether results will support public comparative assertions. The scope defines:

- **Product system and function:** what service is delivered.
- **Functional unit (FU):** the quantified performance the system delivers, for example "1,000 hours of video streaming at 1080p" or "2 m² of wall insulated to a thermal resistance of 4 m²·K/W for 50 years."
- **Reference flow:** the amount of product needed to fulfil the FU.
- **System boundary and cut-off criteria:** which processes are included and when small flows may be omitted (often by mass, energy, or environmental relevance).
- **Allocation procedures, impact categories and methods, data quality requirements, assumptions, and limitations.**

The reference flow scales to the functional unit through:

$$RF = \frac{FU}{\text{performance per unit of product}}$$

**Example**

Comparing two lamps for the FU "provide 600 lumens of light for 25,000 hours." If lamp A lasts 25,000 hours, its reference flow is 1 lamp. If lamp B lasts 5,000 hours, its reference flow is $25{,}000 / 5{,}000 = 5$ lamps. Comparing "one lamp" to "one lamp" would disguise the difference.

#### Phase 2: Life Cycle Inventory (LCI)

The LCI quantifies inputs and outputs for each unit process in the system boundary:

- **Technosphere flows:** products exchanged between processes (electricity, steel, transport services).
- **Elementary flows (interventions):** resources taken from nature (water, minerals, land occupation, fossil energy) and emissions released to air, water, and soil.

Data may be primary (measured at the site), secondary (from databases such as ecoinvent, Sphera, or national inventories), or modelled. Calculation proceeds by scaling every process to the quantity required by the functional unit, then summing the elementary flows across all processes.

#### Allocation and Multifunctionality

When a process produces several products (for example a refinery producing petrol, diesel, and bitumen), burdens must be divided. ISO 14044 gives this hierarchy:

1. **Avoid allocation** by subdividing the process or by expanding the system boundary (**system expansion** or substitution).
2. **Partition** by an underlying physical relationship (mass, energy content, exergy).
3. **Partition** by another relationship, usually economic value.

Allocation choices can change results significantly, so they require a sensitivity analysis.

#### Attributional versus Consequential LCA

| Aspect | Attributional LCA | Consequential LCA |
| --- | --- | --- |
| Question | What share of global burdens is attributable to this product? | How do global burdens change as a result of a decision? |
| Data | Average data | Marginal data (the technologies that actually respond to a change in demand) |
| Multifunctionality | Allocation | System expansion with substitution |
| Typical use | Footprints, declarations, reporting | Policy and strategic decisions |

#### Phase 3: Life Cycle Impact Assessment (LCIA)

ISO 14044 defines mandatory and optional LCIA elements:

- **Mandatory:** selection of impact categories, indicators, and models; **classification** (assigning each inventory flow to the categories it affects); **characterization** (calculating category indicator results).
- **Optional:** **normalization** (relating results to a reference), **grouping** (sorting or ranking categories), **weighting** (aggregating by relative importance).

Characterization applies a linear form:

$$I_c = \sum_i CF_{c,i} \cdot m_i$$

where $I_c$ is the indicator result for category $c$, $m_i$ is the mass (or quantity) of inventory flow $i$, and $CF_{c,i}$ is the characterization factor relating a unit of flow $i$ to category $c$. A single flow may contribute to several categories (for example NOₓ contributes to acidification, eutrophication, photochemical ozone formation, and particulate matter).

#### Phase 4: Interpretation

Interpretation identifies significant issues (**hotspots**), evaluates completeness, sensitivity, and consistency, and draws conclusions and recommendations. ISO 14044 requires critical review by an independent panel when a comparative assertion is disclosed to the public.

---

### Computational Structure of LCA

Most LCA software implements a matrix formulation. Let $A$ be the technosphere matrix (columns are processes, rows are products, with outputs positive and inputs negative), $f$ the final demand vector, $B$ the intervention matrix (elementary flows per unit process), and $Q$ the characterization matrix:

$$s = A^{-1} f$$



$$g = B s$$



$$h = Q g$$

Here $s$ is the scaling vector (how much of each process is required), $g$ is the life cycle inventory, and $h$ is the vector of impact category results. Contribution analysis follows from $Q\,(B \circ s)$, where the column scaling attributes each category result to individual processes.

**Example**

The system delivers 1 kg of a widget. The widget process consumes 2 kWh of electricity and 0.5 kg of steel and itself emits 0.1 kg CO₂. Electricity emits 0.4 kg CO₂ and 0.002 kg CH₄ per kWh. Steel emits 1.9 kg CO₂ and 0.003 kg SO₂ per kg. The climate change characterization factors are CO₂ = 1 and fossil CH₄ = 29.8 kg CO₂e/kg (IPCC AR6, 100-year horizon). The acidification factor for SO₂ is 1 kg SO₂e/kg.

```python
import numpy as np

# Technosphere matrix A: rows = products (widget kg, electricity kWh, steel kg)
# columns = processes (widget assembly, electricity supply, steel production)
A = np.array([
    [ 1.0, 0.0, 0.0],
    [-2.0, 1.0, 0.0],
    [-0.5, 0.0, 1.0],
])
f = np.array([1.0, 0.0, 0.0])        # final demand: 1 kg widget
s = np.linalg.solve(A, f)             # scaling vector

# Intervention matrix B: rows = CO2, CH4, SO2 (kg); same process columns
B = np.array([
    [0.1, 0.4,   1.9  ],
    [0.0, 0.002, 0.0  ],
    [0.0, 0.0,   0.003],
])
g = B @ s                             # life cycle inventory

# Characterization matrix Q: rows = climate change (kg CO2e), acidification (kg SO2e)
Q = np.array([
    [1.0, 29.8, 0.0],
    [0.0,  0.0, 1.0],
])
h = Q @ g                             # impact scores

contrib = Q @ (B * s)                 # process contributions per category
names = ["widget assembly", "electricity", "steel"]

print("scaling vector s:", np.round(s, 4).tolist())
print(f"CO2: {g[0]:.4f} kg | CH4: {g[1]:.4f} kg | SO2: {g[2]:.4f} kg")
print(f"Climate change: {h[0]:.4f} kg CO2e")
print(f"Acidification:  {h[1]:.4f} kg SO2e")
print("Climate change contributions:")
for name, v in zip(names, contrib[0]):
    print(f"  {name}: {v:.4f} kg CO2e ({100 * v / h[0]:.1f}%)")
```

**Output**

```text
scaling vector s: [1.0, 2.0, 0.5]
CO2: 1.8500 kg | CH4: 0.0040 kg | SO2: 0.0015 kg
Climate change: 1.9692 kg CO2e
Acidification:  0.0015 kg SO2e
Climate change contributions:
  widget assembly: 0.1000 kg CO2e (5.1%)
  electricity: 0.9192 kg CO2e (46.7%)
  steel: 0.9500 kg CO2e (48.2%)
```

The numbers are illustrative and not measured data. Real systems contain thousands of processes and hundreds of elementary flows, and practitioners use sparse-matrix solvers in tools such as openLCA, Brightway, SimaPro, or GaBi.

---

### Environmental Impact Categories

#### Impact Pathway: From Inventory to Damage

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="100%" role="img" aria-labelledby="pathway-title">
<title id="pathway-title">Impact Pathway from Inventory Flows to Areas of Protection (svg_diagram)</title>
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Impact Pathway from Inventory Flows to Areas of Protection (svg_diagram)</text>
<g font-size="13" font-weight="bold" text-anchor="middle" fill="currentColor">
<text x="105" y="58">Inventory flows</text>
<text x="400" y="58">Midpoint categories</text>
<text x="695" y="58">Areas of protection (endpoints)</text>
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="20" y="75" width="170" height="40" rx="6" />
<rect x="20" y="130" width="170" height="40" rx="6" />
<rect x="20" y="185" width="170" height="40" rx="6" />
<rect x="20" y="240" width="170" height="40" rx="6" />
<rect x="315" y="75" width="170" height="40" rx="6" />
<rect x="315" y="130" width="170" height="40" rx="6" />
<rect x="315" y="185" width="170" height="40" rx="6" />
<rect x="315" y="240" width="170" height="40" rx="6" />
<rect x="610" y="90" width="170" height="50" rx="6" />
<rect x="610" y="160" width="170" height="50" rx="6" />
<rect x="610" y="230" width="170" height="50" rx="6" />
<line x1="190" y1="95" x2="313" y2="95" marker-end="url(#arr2)" />
<line x1="190" y1="150" x2="313" y2="150" marker-end="url(#arr2)" />
<line x1="190" y1="205" x2="313" y2="205" marker-end="url(#arr2)" />
<line x1="190" y1="260" x2="313" y2="260" marker-end="url(#arr2)" />
<line x1="485" y1="95" x2="608" y2="115" marker-end="url(#arr2)" />
<line x1="485" y1="95" x2="608" y2="180" marker-end="url(#arr2)" />
<line x1="485" y1="150" x2="608" y2="115" marker-end="url(#arr2)" />
<line x1="485" y1="205" x2="608" y2="185" marker-end="url(#arr2)" />
<line x1="485" y1="260" x2="608" y2="255" marker-end="url(#arr2)" />
</g>
<g font-size="13" text-anchor="middle" fill="currentColor">
<text x="105" y="100">CO2, CH4, N2O</text>
<text x="105" y="155">SO2, NOx, NH3</text>
<text x="105" y="210">N and P to water</text>
<text x="105" y="265">Metals, minerals, fuels</text>
<text x="400" y="100">Climate change</text>
<text x="400" y="155">Acidification</text>
<text x="400" y="210">Eutrophication</text>
<text x="400" y="265">Resource scarcity</text>
<text x="695" y="120">Human health</text>
<text x="695" y="190">Ecosystem quality</text>
<text x="695" y="260">Natural resources</text>
</g>
</svg>

The diagram is a simplified selection. Real impact pathways connect many more flows and categories, and one flow often branches into several pathways.

#### Midpoint versus Endpoint Indicators

| Level | Description | Examples | Characteristics |
| --- | --- | --- | --- |
| Midpoint | Indicator positioned along the cause-effect chain before final damage | kg CO₂e, kg SO₂e, kg P eq, CTUe | Closer to the inventory, lower uncertainty, more categories to interpret |
| Endpoint | Indicator expressing damage to an area of protection | DALY (human health), species·year (ecosystem quality), currency (resource scarcity in ReCiPe) | Fewer indicators, easier communication, higher uncertainty |

The three classic **areas of protection** are human health, natural environment (ecosystem quality), and natural resources. Some frameworks add the built environment or cultural heritage.

#### Overview of Common Categories

| Category | Indicator Unit (typical) | Reference Substance | Main Contributing Flows |
| --- | --- | --- | --- |
| Climate change | kg CO₂e | CO₂ | CO₂, CH₄, N₂O, fluorinated gases |
| Stratospheric ozone depletion | kg CFC-11e | CFC-11 | CFCs, halons, N₂O |
| Acidification | kg SO₂e or mol H⁺e | SO₂ or H⁺ | SO₂, NOₓ, NH₃ |
| Eutrophication (freshwater) | kg P e | Phosphorus | Phosphate, phosphorus runoff |
| Eutrophication (marine) | kg N e | Nitrogen | Nitrate, ammonia, NOₓ |
| Eutrophication (terrestrial) | mol N e | Nitrogen | NH₃, NOₓ |
| Photochemical ozone formation | kg NMVOC e | NMVOC | VOCs, NOₓ |
| Particulate matter | disease incidence or kg PM2.5e | PM2.5 | Primary PM, SO₂, NOₓ, NH₃ (secondary PM) |
| Human toxicity (cancer, non-cancer) | CTUh | USEtox comparative toxic units | Metals, organics, pesticides |
| Freshwater ecotoxicity | CTUe | USEtox comparative toxic units | Metals, pesticides, organics |
| Ionizing radiation | kBq U-235e (EF) or kBq Co-60e (ReCiPe) | Method-dependent | Radionuclides from nuclear fuel cycle |
| Land use | m²·year, or species·year, or soil quality index | Method-dependent | Occupation and transformation |
| Water use (scarcity) | m³ world equivalent | Average world m³ | Consumptive water use |
| Resource use, minerals and metals | kg Sb e | Antimony | Metal and mineral extraction |
| Resource use, fossils | MJ | Energy content | Coal, oil, gas |

#### Climate Change

Greenhouse gases alter Earth's radiative balance. The standard midpoint is the **Global Warming Potential (GWP)**, the time-integrated radiative forcing from a pulse emission of a gas relative to CO₂ over a time horizon $H$:

$$GWP_H(x) = \frac{\int_0^H RF_x(t)\,dt}{\int_0^H RF_{CO_2}(t)\,dt}$$

The climate indicator for a system is then:

$$I_{climate} = \sum_i GWP_{H,i}\, m_i$$

| Gas | GWP 100-year (IPCC AR6, approximate) | Notes |
| --- | --- | --- |
| CO₂ | 1 | Reference |
| CH₄, fossil | 29.8 | Includes CO₂ from oxidation of fossil methane |
| CH₄, non-fossil | 27.0 | Biogenic methane |
| N₂O | 273 | Long atmospheric lifetime |
| HFC-134a | about 1,500 | Refrigerant |
| SF₆ | about 25,000 | Insulating gas in electrical equipment |

Values differ between IPCC assessment reports, and LCIA methods pin specific versions. Always record which report and horizon were used.

**Time horizon choice:** a 20-year horizon gives short-lived gases like methane a GWP of roughly 80, so a 20-year view emphasizes near-term warming, while a 100-year horizon is the common default in reporting. Alternative metrics such as the Global Temperature change Potential (GTP) and the GWP* approach for short-lived climate pollutants exist, and their use is a subject of ongoing methodological debate.

**Biogenic carbon and land use:** most LCIA methods separate three streams so users can see them individually: fossil CO₂ and other GHGs, biogenic carbon (uptake and release in living biomass), and emissions from land-use change. Treating biogenic CO₂ as neutral is a modelling convention with exceptions (for example long-rotation forest products or delayed release), so assumptions must be stated.

#### Stratospheric Ozone Depletion

Halogenated compounds release chlorine and bromine radicals that catalytically destroy stratospheric ozone, raising ground-level UV-B exposure. The indicator is the **Ozone Depletion Potential (ODP)**, normalized to CFC-11 (kg CFC-11 equivalent). Controlled ozone-depleting substances have been phased down under the Montreal Protocol, so N₂O now features prominently in LCI results for this category [based on atmospheric science literature]. Remaining relevant sources include legacy refrigerants and foam blowing agents, and N₂O from agriculture and combustion.

#### Acidification

Acidifying pollutants (SO₂, NOₓ, NH₃) deposit as acids on soils and water, lowering pH, mobilizing aluminium, and damaging forests and aquatic life. Two common formulations:

- **Equivalence-based (CML-type):** kg SO₂e, using the acid-forming potential per unit mass. Illustrative ratios are SO₂ = 1, NOₓ about 0.5–0.7, NH₃ about 1.9, though values vary by method.
- **Accumulated Exceedance (EF/ReCiPe-type):** mol H⁺ equivalents, considering where the deposition lands and the receiving ecosystem's critical load. This is spatially differentiated, so the same emission can have different effects in different regions.

#### Eutrophication

Excess nutrients (nitrogen and phosphorus) fuel algal growth, deplete oxygen, and degrade aquatic ecosystems. Methods separate:

- **Freshwater eutrophication**, typically limited by phosphorus (kg P eq).
- **Marine eutrophication**, typically limited by nitrogen (kg N eq).
- **Terrestrial eutrophication**, from atmospheric nitrogen deposition (mol N eq).

Agriculture dominates many systems through fertilizer runoff and ammonia emissions. Older methods lumped these into one phosphate-equivalent score.

#### Photochemical Ozone Formation

NOₓ and volatile organic compounds react in sunlight to produce ground-level ozone, which damages human respiratory health and vegetation. The indicator is kg NMVOC eq (non-methane volatile organic compounds) or kg C₂H₄ eq in older methods. The effect is strongly dependent on local NOₓ/VOC regime and weather, so global averages introduce uncertainty.

#### Particulate Matter and Respiratory Effects

Fine particles (PM2.5) penetrate deep into the lungs. Both primary particles and precursors (SO₂, NOₓ, NH₃, which form secondary particles) contribute. Impact is expressed as disease incidence (EF method, based on UNEP-SETAC modelling) or as DALYs (ReCiPe). Urban emissions have much greater human exposure per kilogram than remote ones, so the spatial resolution of the characterization factors matters.

#### Toxicity and Ecotoxicity

The consensus model is **USEtox**, which evaluates fate (where a substance travels and persists), exposure (who or what takes it up), and effect (dose-response). Results are given in:

- **CTUh:** Comparative Toxic Units for humans, expressed as estimated disease cases per kg emitted.
- **CTUe:** Comparative Toxic Units for ecosystems, expressed as potentially affected fraction of species integrated over volume and time (PAF·m³·day).

These categories have the highest uncertainty in LCIA, often spanning orders of magnitude, and they rely on large characterization-factor sets with data gaps for many chemicals. Metals pose particular modelling challenges (speciation and bioavailability). EF recommends treating toxicity results as lower maturity (the EF framework labels its category quality levels) [verify against the current EF method documentation].

#### Ionizing Radiation

Radionuclide releases (for example from nuclear power and fuel cycle stages, and from certain mining operations) produce collective dose and potential health effects. Indicators are kBq U-235 eq or kBq Co-60 eq depending on the method. The category covers routine releases, not accident risk.

#### Land Use

Land is both occupied (m²·year) and transformed (m²). Characterization addresses effects on biodiversity (potential species loss), soil organic carbon, erosion, and biotic production. Different methods use different indicators, and ecosystem-specific data (biome, ecoregion) is increasingly used to improve realism. Land-use change also feeds back into the climate category through carbon stock changes.

#### Water Use and Scarcity

Total water volume is a weak indicator on its own because the same litre of water has different consequences in a humid versus an arid basin. The **AWARE** method (developed by the WULCA working group) characterizes consumptive water use by the inverse of available water remaining per area after human and ecosystem demand, normalized to the world average, yielding m³ world equivalent. Characterization factors are bounded (commonly 0.1 to 100), reflecting relative scarcity.

#### Resource Use

- **Minerals and metals:** the **Abiotic Depletion Potential (ADP)** from CML relates the extraction rate and reserve size of a resource to those of antimony:

$$ADP_i = \frac{DR_i / R_i^2}{DR_{ref} / R_{ref}^2}$$

where $DR$ is the extraction rate and $R$ the reserve (or other stock estimate). Which stock estimate to use (economic reserves, reserve base, ultimate reserves) is debated, and alternatives (surplus ore potential, resource dissipation approaches) exist.

- **Fossils:** typically expressed as energy content (MJ, lower heating value) or via scarcity-weighted methods.

#### Additional and Emerging Categories

- **Biodiversity:** direct habitat and species indicators are being integrated (LC-IMPACT, IMPACT World+) but remain methodologically developing.
- **Plastics and microplastics:** release and ecotoxic effects are under active development, with no consensus category yet [method status evolving].
- **Noise, odour, and visual impacts:** locally relevant but rarely included.
- **Circularity indicators:** metrics such as recycled content and material circularity are complements to LCIA rather than impact categories.

---

### LCIA Methods and Frameworks

| Method | Origin | Typical Features |
| --- | --- | --- |
| CML-IA | Leiden University | Midpoint-focused, widely used baseline categories |
| TRACI 2.1 | US EPA | North American context, midpoint categories |
| ReCiPe 2016 | RIVM, Radboud, Norwegian University of Science and Technology, PRé | 18 midpoint categories and 3 endpoint areas of protection, with different cultural perspectives (individualist, hierarchist, egalitarian) |
| EF 3.x (Environmental Footprint) | European Commission JRC | 16 midpoint categories, with normalization and weighting sets, used for the Product and Organisation Environmental Footprint |
| IMPACT World+ | International consortium | Midpoint and endpoint, regionalized |
| USEtox | UNEP-SETAC | Toxicity and ecotoxicity consensus model |
| AWARE | WULCA / UNEP-SETAC Life Cycle Initiative | Water scarcity |

Common databases and software include ecoinvent, Sphera (GaBi), Agri-footprint, openLCA, Brightway (open-source Python framework), and SimaPro. Practitioners choose methods based on regional relevance, regulatory expectations, and the questions asked. Method versions change, so results from different method versions are not directly comparable.

---

### Normalization, Grouping, and Weighting

**Normalization** divides each category result by a reference value, often the annual per-capita burden of a region or the world:

$$N_c = \frac{I_c}{R_c}$$

It reveals which categories are large relative to the background, but not which are most important. **Weighting** assigns relative importance factors $w_c$ to produce a single score:

$$S = \sum_c w_c\, N_c$$

Weights involve value judgments (expert panels, distance-to-target, monetization, or policy preferences). ISO 14044 prohibits weighting in comparative assertions disclosed to the public. Single scores are useful for internal design decisions, but they hide trade-offs and should always be accompanied by the underlying category results.

---

### Uncertainty, Data Quality, and Limitations

#### Sources of Uncertainty

- **Parameter uncertainty:** variability in measured or estimated inputs.
- **Model uncertainty:** simplifications in fate, exposure, and effect models.
- **Scenario and choice uncertainty:** allocation method, end-of-life assumptions, time horizon, use-phase behaviour.
- **Spatial and temporal variability:** grid mix differences by country and hour, regional ecosystem sensitivity.

#### Handling Uncertainty

- **Pedigree matrix** (used in ecoinvent): scores data on reliability, completeness, temporal, geographic, and technological correlation, which are converted to lognormal uncertainty distributions.
- **Monte Carlo simulation:** repeated sampling of input distributions to produce a distribution of results. For comparisons, the proportion of runs in which system A outperforms system B is more informative than comparing two mean values.
- **Sensitivity analysis:** vary one assumption at a time (grid mix, lifetime, recycling rate, allocation rule).
- **Contribution and hotspot analysis:** concentrate data collection effort on the processes that dominate results.

#### Limitations

- LCA expresses **potential** impacts per functional unit, not predicted real-world damage at specific sites.
- Thresholds, local conditions, and time of emission are mostly not represented. Dynamic LCA approaches address timing but add complexity.
- Social, economic, and rebound effects are outside a standard environmental LCA. A more efficient service that becomes cheaper may be used more, offsetting savings (the rebound effect).
- Data gaps and proxy datasets can dominate results in novel technologies and complex supply chains.
- Category coverage is incomplete (for example biodiversity, plastics, and many chemical emissions).

---

### Relationship to Planetary Boundaries and Absolute Sustainability

Conventional LCA expresses relative performance (impact per functional unit). **Absolute environmental sustainability assessment** compares total impacts to an allocated share of the **planetary boundaries**, the Earth-system limits proposed for climate change, biosphere integrity, land-system change, freshwater use, biogeochemical flows of nitrogen and phosphorus, ocean acidification, atmospheric aerosol loading, stratospheric ozone depletion, and novel entities. Several LCIA categories map to these boundaries (climate change, ozone depletion, land use, water use, nutrient flows). Allocation of a "safe operating space" to a product or company involves ethical choices (equal per capita, economic value, grandfathering) and is an active methodological area [approaches not yet standardized].

---

### Applications in Digital Maturity and Sustainability

#### Product and Corporate Reporting Frameworks

| Framework | Role |
| --- | --- |
| ISO 14067 | Carbon footprint of products (climate change only, built on LCA principles) |
| ISO 14025 and EN 15804 | Type III Environmental Product Declarations, including construction products, with Product Category Rules (PCR) to harmonize calculation |
| EU Product Environmental Footprint (PEF) | Multi-category footprint method using EF impact categories |
| GHG Protocol Product Standard and Scope 3 Standard | Product-level footprint and value-chain emissions for corporate inventories (for example Category 1 purchased goods and services, Category 11 use of sold products) |
| ITU-T L.1410 and related ICT standards | Methodology for LCA of ICT goods, networks, and services |

#### ICT and Software Systems

Digital services have material and energy burdens that LCA can make visible:

- **Embodied versus operational:** device manufacturing (mining, wafer fabrication, assembly) typically dominates the life cycle impact of end-user devices, while electricity use dominates for always-on infrastructure and for energy-intensive workloads. The balance depends on the grid mix and utilization.
- **Multiple categories:** semiconductors and batteries raise resource use (metals), toxicity, water, and land-use impacts alongside carbon.
- **Software Carbon Intensity (SCI):** the Green Software Foundation specification, published as ISO/IEC 21031:2024 [verify current edition], computes a rate rather than a total:

$$SCI = \frac{(E \times I) + M}{R}$$

where $E$ is energy consumed by the software (kWh), $I$ is the location-based marginal or average grid carbon intensity (g CO₂e/kWh), $M$ is the embodied emissions of the hardware, amortized to the software's share, and $R$ is the functional unit (for example per user, per API call, per transaction). The amortized embodied term is commonly computed as:

$$M = TE \times \frac{TS}{EL} \times \frac{RS}{TR}$$

with $TE$ the total embodied emissions of the hardware, $TS$ the time share reserved for the software, $EL$ the hardware's expected lifespan, $RS$ the resources reserved by the software, and $TR$ the total resources available.

SCI addresses only carbon. A full LCA of a digital service would also screen other categories.

**Example**

A web service runs on a server with embodied emissions of 1,200 kg CO₂e, an expected life of 4 years, and 100% of its time reserved, using 10% of the server's resources. In a month, the service consumes 30 kWh on a grid at 400 g CO₂e/kWh and handles 500,000 requests. Over one month (1/48 of the 4-year life):

- $E \times I = 30 \times 400 = 12{,}000$ g CO₂e.
- $M = 1{,}200{,}000\ \text{g} \times \frac{1}{48} \times 0.1 = 2{,}500$ g CO₂e.
- $SCI = \frac{12{,}000 + 2{,}500}{500{,}000} = 0.029$ g CO₂e per request.

The values are illustrative.

#### Digital Tools for Life Cycle Practice

- **Databases and APIs** for inventory and impact factors, increasingly delivered as machine-readable datasets.
- **Digital Product Passports** and structured EPD data exchange to automate supply-chain data collection.
- **BIM-integrated LCA** in construction, linking material quantities to embodied impact data.
- **Automated pipelines** combining ERP or bill-of-materials data with LCA engines to calculate footprints at scale, with careful data governance to avoid false precision.

---

### Practical Workflow for an LCA Study

1. **Define the decision** the study supports and who will use the result.
2. **Set the functional unit and reference flow,** making sure compared options deliver equivalent function over equivalent lifetimes.
3. **Draw the system boundary** and justify cut-offs and exclusions.
4. **Collect inventory data,** preferring primary data for processes under your control and for the main contributors, and secondary data elsewhere. Record sources, years, and geographies.
5. **Resolve multifunctionality** using the ISO hierarchy and document the choice.
6. **Select LCIA method and categories,** and keep the full category set rather than reporting only carbon.
7. **Calculate and run a mass-balance and plausibility check** against literature or industry benchmarks.
8. **Perform contribution, sensitivity, and uncertainty analysis.**
9. **Interpret and report,** including limitations, assumptions, and trade-offs between categories.
10. **Undergo critical review** if the study makes public comparative claims.

---

**Conclusion**

Life cycle thinking provides the systems perspective needed to avoid shifting environmental burdens between stages, categories, and regions. LCA operationalizes it through a disciplined sequence of goal and scope, inventory, impact assessment, and interpretation. The set of impact categories (climate change, ozone depletion, acidification, eutrophication, photochemical ozone formation, particulate matter, toxicity, ionizing radiation, land use, water use, and resource use) reflects distinct environmental mechanisms that cannot be collapsed into a single carbon number without losing information. Reliable use depends on a clearly defined functional unit, transparent allocation and boundary choices, appropriate method selection, and honest treatment of uncertainty. For digital and corporate sustainability work, these methods connect directly to carbon reporting, product declarations, and software and hardware footprinting.

**Related Topics**

- Life Cycle Inventory data sources, databases, and data quality assessment
- Allocation, system expansion, and consequential modelling
- GWP, GTP, and alternative climate metrics, including treatment of biogenic carbon
- USEtox, AWARE, and other specialized characterization models
- Normalization and weighting sets in the EU Environmental Footprint
- Dynamic and prospective LCA for emerging technologies
- Life Cycle Costing and Social LCA integration into LCSA
- Product Category Rules and Environmental Product Declarations
- Absolute sustainability assessment and planetary boundaries
- Embodied and operational carbon of ICT hardware and data centres
- Software Carbon Intensity and carbon-aware computing
- GHG Protocol Scope 3 accounting and supply-chain data engagement