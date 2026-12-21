## Materials, Minerals and Resource Extraction


Materials, minerals, and resource extraction cover how the Earth's crust, soils, forests, and fossil reserves are converted into the physical basis of the economy: buildings, vehicles, energy systems, and digital hardware. Extraction and primary processing are among the largest direct drivers of greenhouse gas (GHG) emissions, land-use change, and water stress. They are also a precondition for the low-carbon technologies that climate mitigation depends on. This reference covers the physical and economic concepts, the extraction and processing methods, the environmental and climate linkages, the circular-economy levers, the governance frameworks, and the digital tools used to measure and manage material systems.

**Key Points**

- Material extraction is on the order of 100 billion tonnes per year globally, roughly a threefold increase since 1970 [figures vary by dataset, definitions, and year].
- Most of the mass is non-metallic minerals (sand, gravel, limestone) and biomass. Metals are a smaller share by mass but dominate energy use, toxicity, and supply-risk concerns.
- Falling ore grades raise the energy, waste, and emissions per unit of metal produced.
- Energy-transition and digital technologies concentrate demand on specific minerals (copper, lithium, nickel, cobalt, rare earths, silicon, gallium, and others).
- Recycling, material efficiency, and traceability reduce primary demand but cannot eliminate it in a growing system.

---

### Scope and Definitions

#### Material Categories

| Category | Examples | Typical Uses |
| --- | --- | --- |
| Biomass | Timber, crops, fodder | Food, fibre, bioenergy, construction |
| Fossil energy carriers | Coal, oil, natural gas | Energy, petrochemical feedstock |
| Metal ores | Iron, copper, bauxite (aluminium), gold, nickel | Structures, wiring, electronics, batteries |
| Non-metallic minerals | Sand, gravel, limestone, clay, phosphate | Concrete, glass, ceramics, fertilizer |
| Industrial minerals | Silica, graphite, fluorspar, potash | Semiconductors, anodes, chemicals |

#### Resources versus Reserves

Mineral reporting codes (for example the JORC Code, Canada's NI 43-101, and the CRIRSCO family of codes) separate geological knowledge from economic viability:

- **Mineral resource:** a concentration of material with reasonable prospects for eventual economic extraction, classified as inferred, indicated, or measured by geological confidence.
- **Mineral reserve:** the economically mineable portion of measured and indicated resources, demonstrated by at least a pre-feasibility study that accounts for mining, processing, metallurgical, economic, legal, and social factors.

Reserves are an economic construct, not a fixed stock. They shift with commodity prices, technology, and regulation. The reserves-to-production ratio is a snapshot, not a depletion forecast:

$$R/P = \frac{\text{Reserves}}{\text{Annual production}}$$

#### Primary, Secondary, and Companion Metals

- **Primary production:** metal from mined ore.
- **Secondary production:** metal from scrap or recycled streams.
- **Companion (by-product) metals:** metals recovered mainly as by-products of a host metal. Indium and germanium come with zinc, tellurium with copper, gallium with aluminium, and cobalt with copper and nickel. Their supply is constrained by the economics of the host metal, not by their own demand.

---

### Global Material Flows and Accounting Indicators

**Material Flow Analysis (MFA)** is a mass-balance method that tracks materials through extraction, processing, use, and disposal. Its governing principle is conservation of mass:

$$\sum \text{Inputs} = \sum \text{Outputs} + \Delta \text{Stock}$$

Common national and global indicators:

| Indicator | Definition |
| --- | --- |
| Domestic Extraction (DE) | Mass of materials extracted within a territory |
| Domestic Material Consumption (DMC) | $DMC = DE + Imports - Exports$ (direct mass only) |
| Material Footprint (MF) | Raw materials extracted anywhere in the world to satisfy a country's final demand, including upstream material embedded in traded goods |
| Material Intensity | Material use per unit of GDP or per unit of service |
| Circular Material Use Rate (CMUR) | $CMUR = \frac{U}{DMC + U}$, where $U$ is recycled material fed back into the economy |

**Key Points**

- DMC understates the burden of import-dependent economies because it ignores upstream extraction. The material footprint corrects for this.
- Decoupling economic growth from material use has been only partial at the global level [based on international resource panel assessments; regional results differ].

---

### Extraction Methods

| Method | Description | Typical Resources | Main Environmental Concerns |
| --- | --- | --- | --- |
| Open-pit mining | Benches excavated in a widening pit | Copper, iron, gold, bauxite | Land disturbance, waste rock, dust, pit lakes |
| Strip and mountaintop removal | Overburden removed in layers or by levelling | Coal | Landscape change, stream burial |
| Quarrying and aggregate extraction | Cutting or blasting rock; dredging of sand | Limestone, gravel, sand | Habitat loss, riverbed and coastal erosion |
| Underground mining | Room-and-pillar, longwall, block caving, cut-and-fill | Coal, base metals, deep gold | Subsidence, ventilation energy, methane |
| In-situ recovery (ISR) | Leaching solution pumped through the ore body | Uranium, some copper, potash | Groundwater contamination risk |
| Brine extraction | Pumping brine to evaporation ponds or processing plants | Lithium, potash | Water use, ecosystem effects in arid basins |
| Direct lithium extraction (DLE) | Selective adsorption, ion exchange, or membranes on brine | Lithium | Energy and reagent demand; maturity varies |
| Placer and dredge mining | Recovering minerals from alluvial deposits | Gold, tin, diamonds | Sedimentation, mercury use in informal operations |
| Artisanal and small-scale mining (ASM) | Informal or low-mechanization operations | Gold, cobalt, tin, gemstones | Mercury, unsafe working conditions, deforestation |
| Offshore and deep-sea mining | Collecting nodules, crusts, or sulphides from the seabed | Nickel, cobalt, manganese, copper | Benthic ecosystem disruption, sediment plumes; regulatory status is evolving, verify current status |

#### Mine Project Lifecycle

```mermaid
flowchart LR
    A["Exploration"] --> B["Feasibility and permitting"]
    B --> C["Construction"]
    C --> D["Operation: extraction and processing"]
    D --> E["Closure and rehabilitation"]
    E --> F["Post-closure monitoring"]
    D -.->|"Waste rock, tailings, water, emissions"| G["Environmental management system"]
    G -.-> D
```

---

### Mineral Processing and Metallurgy

#### Processing Chain

1. **Comminution:** crushing and grinding to liberate valuable minerals. This is often the largest electricity consumer on a mine site.
2. **Beneficiation:** concentrating the target mineral by flotation, gravity separation, or magnetic separation.
3. **Extractive metallurgy:**
   - **Pyrometallurgy:** high-temperature smelting and converting (for example copper sulphide concentrates, iron blast furnaces).
   - **Hydrometallurgy:** leaching followed by solvent extraction and electrowinning (SX-EW), or precipitation.
   - **Electrometallurgy:** electrolytic reduction, such as the Hall–Héroult process for aluminium.
4. **Refining and fabrication:** purification to market grade and conversion to semi-finished products.

#### Comminution Energy: Bond's Law

Bond's third theory of comminution estimates the specific energy needed to reduce particle size:

$$W = 10\,W_i\left(\frac{1}{\sqrt{P_{80}}}-\frac{1}{\sqrt{F_{80}}}\right)$$

Here $W$ is the specific energy in kWh per short ton, $W_i$ is the Bond work index of the ore, and $F_{80}$ and $P_{80}$ are the feed and product sizes (in micrometres) through which 80% of the mass passes.

**Example**

For $W_i = 14$ kWh/short ton, $F_{80} = 10{,}000\ \mu m$, and $P_{80} = 100\ \mu m$:

$$W = 10 \times 14 \times \left(\frac{1}{10} - \frac{1}{100}\right) = 140 \times 0.09 = 12.6\ \text{kWh/short ton}$$

This is about 13.9 kWh per metric tonne. Real circuits include efficiency factors, so treat this as a first-order estimate.

#### Process Chemistry of Climate Relevance

- **Cement calcination:** $CaCO_3 \rightarrow CaO + CO_2$. The stoichiometric yield is $44.01/56.08 \approx 0.785$ t CO₂ per tonne of CaO. Clinker is roughly 65% CaO by mass, so process emissions are about $0.785 \times 0.65 \approx 0.51$ t CO₂ per tonne of clinker, before any fuel combustion emissions.
- **Aluminium smelting:** $2Al_2O_3 + 3C \rightarrow 4Al + 3CO_2$. Anode consumption adds process CO₂, and "anode effects" can release perfluorocarbons (CF₄, C₂F₆), which are potent greenhouse gases. Primary smelting uses roughly 13–15 MWh of electricity per tonne of aluminium [approximate; varies by smelter technology].
- **Iron and steel:** blast furnace–basic oxygen furnace (BF-BOF) routes use coking coal as both reductant and fuel. Electric arc furnaces (EAF) melt scrap, or direct reduced iron produced with natural gas or hydrogen.

---

### Material Lifecycle and Flows

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="100%" role="img" aria-labelledby="lifecycle-title">
<title id="lifecycle-title">Material Lifecycle and Flows (svg_diagram)</title>
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Material Lifecycle and Flows (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="10" y="100" width="130" height="50" rx="6" />
<rect x="160" y="100" width="130" height="50" rx="6" />
<rect x="310" y="100" width="130" height="50" rx="6" />
<rect x="460" y="100" width="130" height="50" rx="6" />
<rect x="610" y="100" width="130" height="50" rx="6" />
<line x1="140" y1="125" x2="158" y2="125" marker-end="url(#arrow)" />
<line x1="290" y1="125" x2="308" y2="125" marker-end="url(#arrow)" />
<line x1="440" y1="125" x2="458" y2="125" marker-end="url(#arrow)" />
<line x1="590" y1="125" x2="608" y2="125" marker-end="url(#arrow)" />
<path d="M 675 150 L 675 230 L 225 230 L 225 152" marker-end="url(#arrow)" />
<line x1="75" y1="150" x2="75" y2="190" stroke-dasharray="5 4" marker-end="url(#arrow)" />
</g>
<g font-size="13" text-anchor="middle" fill="currentColor">
<text x="75" y="130">Extraction</text>
<text x="225" y="130">Processing</text>
<text x="375" y="130">Manufacturing</text>
<text x="525" y="130">Use</text>
<text x="675" y="130">End of life</text>
</g>
<g font-size="12" fill="currentColor">
<text x="10" y="210">Waste rock, tailings, emissions</text>
<text x="450" y="250" text-anchor="middle">Recycling, remanufacture, and reuse (secondary materials)</text>
</g>
</svg>

---

### Environmental and Earth-System Impacts

Extraction links directly to the carbon cycle and to the lithosphere, hydrosphere, biosphere, and atmosphere.

#### Greenhouse Gas Emissions

Emissions arise from several sources:

- **Energy:** diesel for haulage and excavation, electricity for grinding and electrowinning, and heat for smelting.
- **Process emissions:** calcination, anode consumption, and reductant use.
- **Fugitive emissions:** methane released from coal seams and from oil and gas operations. Over a 100-year horizon, methane's global warming potential is roughly 27–30 times that of CO₂ (IPCC AR6).
- **Land-use change:** clearing vegetation and soils releases stored carbon.

The UNEP International Resource Panel's Global Resources Outlook (2019) attributed about half of global GHG emissions and the large majority of biodiversity loss and water stress to resource extraction and processing [model-dependent estimate; definitions of system boundaries vary].

**Indicative Carbon Intensity of Materials**

| Material | Indicative Range | Notes |
| --- | --- | --- |
| Crude steel, BF-BOF | ~1.8–2.4 t CO₂/t | Coal-based reduction |
| Crude steel, scrap EAF | ~0.3–0.7 t CO₂/t | Depends strongly on grid electricity |
| Cement | ~0.55–0.9 t CO₂/t | Depends on clinker ratio and fuel |
| Primary aluminium | ~4 to over 20 t CO₂e/t | Hydro versus coal-based power |
| Copper cathode | ~2.5–5 t CO₂e/t | Ore grade and route dependent |
| Lithium compounds | Highly variable | Hard-rock conversion is typically more carbon-intensive than brine routes [route and region dependent] |

These ranges are approximate and differ by study, boundary, and year.

#### Water and Chemistry

**Acid mine drainage (AMD)** forms when sulphide minerals are exposed to air and water. For pyrite:

$$4FeS_2 + 15O_2 + 14H_2O \rightarrow 4Fe(OH)_3 + 8H_2SO_4$$

The resulting acidic, metal-laden water can persist for decades or centuries after mine closure unless it is managed by capping, water treatment, or passive treatment systems.

#### Tailings and Waste

Tailings are the finely ground residue left after minerals are extracted. They are stored in impoundments, dry stacks, or paste-fill. Dam failures have caused severe loss of life and ecological damage, including the Mariana (Fundão), Brazil, failure in 2015 and the Brumadinho, Brazil, failure in 2019. The Global Industry Standard on Tailings Management (GISTM, 2020) was developed in response.

#### Biodiversity, Soil, and Air

- Habitat fragmentation and loss of biodiverse sites, including in tropical forests and fragile arid basins.
- SO₂ and particulate emissions from smelting and dust.
- Mercury use and release in artisanal gold mining.

#### Social Dimensions

- Free, prior, and informed consent (FPIC) for Indigenous peoples and affected communities.
- Occupational safety, child labour, and conflict financing in some supply chains.

---

### Energy-Transition and Digital Minerals

Low-carbon and digital technologies are mineral-intensive. Typical examples:

| Technology | Key Materials |
| --- | --- |
| Lithium-ion batteries | Lithium, nickel, cobalt, manganese, graphite, copper, aluminium |
| Wind turbines | Steel, copper, rare earths (neodymium, praseodymium, dysprosium) in permanent-magnet designs |
| Solar photovoltaics | Silicon, silver, copper, aluminium; tellurium (CdTe); indium and gallium (CIGS) |
| Electricity grids | Copper, aluminium, electrical steel |
| Electrolyzers | Nickel, platinum-group metals (iridium for PEM designs) |
| Servers and electronics | Copper, gold, tantalum, gallium, germanium, cobalt, high-purity silicon, rare earths |

#### Supply Concentration

Mining and especially refining are geographically concentrated for several minerals. For example, the Democratic Republic of Congo accounts for a majority of mined cobalt, and China holds a dominant share of rare earth processing and of battery-material refining [approximate; shares change annually]. Concentration creates supply-chain, geopolitical, and price-volatility risks.

#### The Mining-for-Climate Trade-off

Life cycle assessments generally find that low-carbon technologies avoid far more emissions over their lifetimes than are embodied in their materials, though results are case-dependent. The challenge is to minimize extraction burdens (water, land, tailings, community impacts) while scaling supply.

---

### Declining Ore Grades and Rising Resource Intensity

For metal mass $m$, ore grade $g$ (mass fraction), and overall recovery $r$, the ore that must be processed is:

$$M_{ore} = \frac{m}{g \cdot r}$$

Waste rock and tailings are approximately $M_{ore} - m$, excluding overburden.

**Example: Mass Balance and Energy**

```python
from dataclasses import dataclass

@dataclass
class OrePlan:
    name: str
    grade: float        # mass fraction of metal in ore (0.006 = 0.6%)
    recovery: float     # overall metallurgical recovery (0-1)
    kwh_per_t_ore: float  # mine + mill electricity per tonne of ore (illustrative)
    grid_ef: float      # kg CO2e per kWh (illustrative)

def ore_required(metal_t: float, grade: float, recovery: float) -> float:
    return metal_t / (grade * recovery)

def footprint(metal_t: float, plan: OrePlan) -> dict:
    ore_t = ore_required(metal_t, plan.grade, plan.recovery)
    waste_t = ore_t - metal_t                 # approximate tailings mass
    energy_kwh = ore_t * plan.kwh_per_t_ore
    co2_kg = energy_kwh * plan.grid_ef
    return {"ore_t": ore_t, "waste_t": waste_t,
            "energy_kwh": energy_kwh, "co2_kg": co2_kg}

if __name__ == "__main__":
    for grade in (0.006, 0.004):
        plan = OrePlan("copper", grade, 0.88, 25.0, 0.5)
        r = footprint(1.0, plan)  # 1 tonne of refined metal
        print(f"grade={grade*100:.2f}% ore={r['ore_t']:,.1f} t "
              f"waste={r['waste_t']:,.1f} t "
              f"energy={r['energy_kwh']:,.0f} kWh "
              f"co2={r['co2_kg']:,.1f} kg")
```

**Output**

```text
grade=0.60% ore=189.4 t waste=188.4 t energy=4,735 kWh co2=2,367.4 kg
grade=0.40% ore=284.1 t waste=283.1 t energy=7,102 kWh co2=3,551.1 kg
```

Input values are illustrative, not measured site data. The script covers only mine-and-mill electricity (indirect "Scope 2" emissions), not diesel, smelting, or refining, and numeric results depend on the parameters chosen.

**Key Points**

- Dropping the grade from 0.6% to 0.4% raises ore throughput and electricity-related emissions per tonne of metal by about 50% in this model.
- Waste per unit of product rises roughly in proportion to the inverse of grade.
- Energy efficiency, renewable electricity, and electrified fleets can offset part of the grade effect.

---

### Circular Economy and Material Efficiency

#### Strategies

The "R-strategies" (refuse, reduce, reuse, repair, refurbish, remanufacture, repurpose, recycle, recover) form a hierarchy in which higher options typically save more material and energy than lower ones. Levers include:

- **Design for durability, repairability, and disassembly.**
- **Material substitution** and lightweighting.
- **Urban mining:** recovering metals from end-of-life products, buildings, and infrastructure.
- **Sharing and service models** that raise utilization.

#### Recycling Metrics

| Metric | Definition |
| --- | --- |
| End-of-life recycling rate (EOL-RR) | Recycled metal from end-of-life products divided by the metal available in end-of-life flows |
| Recycled content (RC) | Share of secondary material in the total input to production |
| Collection rate | Share of discarded products entering formal recycling channels |

Secondary production typically uses much less energy than primary production. Remelting aluminium saves up to roughly 95% of the energy needed for primary smelting, and scrap-based steel via EAF saves a large share relative to ore-based routes [commonly cited approximations; actual savings vary]. Downcycling, contamination by tramp elements, and dissipative uses (such as small quantities of metals in electronics) limit achievable recycling.

#### Electronic Waste

The Global E-waste Monitor 2024 reported about 62 million tonnes of e-waste generated worldwide in 2022, of which only about 22% was documented as formally collected and recycled. E-waste contains substantial amounts of copper, gold, silver, and other metals, along with hazardous substances that require controlled handling.

---

### Governance, Standards, and Reporting

| Instrument | Scope |
| --- | --- |
| ICMM Mining Principles | Industry sustainability performance commitments |
| IRMA Standard | Independent third-party assurance of responsible mining |
| GISTM | Tailings management safety and governance |
| EITI | Revenue transparency in extractive sectors |
| OECD Due Diligence Guidance for Minerals from Conflict-Affected and High-Risk Areas | Supply-chain due diligence framework |
| EU Conflict Minerals Regulation (2017/821) | Due diligence for tin, tantalum, tungsten, and gold importers |
| EU Critical Raw Materials Act (2024) | 2030 benchmarks of 10% domestic extraction, 40% processing, 25% recycling, and no more than 65% of any strategic raw material from a single third country |
| EU Battery Regulation (2023/1542) | Carbon footprint declarations, recycled-content targets, and digital battery passports [phase-in dates may be amended; verify current text] |
| ISO 14040/14044 | Life cycle assessment (LCA) methodology |
| ISO 14025 / EN 15804 | Environmental Product Declarations (EPDs) |
| GHG Protocol | Corporate accounting, including Scope 3 Category 1 (purchased goods and services) |

**Life Cycle Assessment (LCA)** quantifies environmental impacts across a product's life, from raw material extraction to disposal. Common databases and tools include ecoinvent, Sphera (GaBi), openLCA, and the open-source Brightway framework.

---

### Digital Maturity Dimensions

#### Exploration and Monitoring

- **Remote sensing:** multispectral and hyperspectral satellite imagery (for example Sentinel-2, Landsat) for geological mapping, land-cover change, and rehabilitation tracking.
- **Machine learning:** mineral prospectivity modelling from geophysical, geochemical, and geological layers.
- **InSAR (interferometric synthetic aperture radar):** millimetre-scale ground deformation monitoring for tailings dams and pit walls.

#### Operations

- **Digital twins and process control:** sensor-driven optimization of grinding, flotation, and leaching to reduce energy and reagent use.
- **Electrification and autonomy:** battery-electric haul trucks, trolley-assist systems, and autonomous haulage, all dependent on grid decarbonization for full benefit.
- **Water and energy telemetry:** continuous metering supports efficiency targets and disclosure.

#### Traceability and Transparency

- **Digital Product Passports (DPPs):** structured, machine-readable records of a product's materials, origin, and repairability. The EU's Ecodesign for Sustainable Products Regulation (ESPR) establishes the framework, with product-specific requirements phased in by delegated acts [timelines may change].
- **Chain-of-custody systems:** audit schemes such as the Responsible Minerals Assurance Process (RMAP), plus pilots using distributed ledgers or cryptographic provenance [effectiveness depends on data integrity at the point of entry].
- **Material flow analysis software:** tools such as STAN, and Python or R workflows for dynamic stock-flow modelling.

#### The Digital Sector as a Material Consumer

- Device manufacturing is often the largest share of a smartphone's or laptop's life-cycle emissions, so extending device lifetime is a powerful lever [based on manufacturer and academic LCAs; magnitude varies by product and usage].
- Data-centre buildout drives demand for copper, aluminium, steel, concrete, and semiconductor-grade materials, in addition to electricity.
- Reporting should cover embodied emissions and materials of hardware, not just operational electricity.

---

### Practical Assessment Workflow

1. **Define goal and boundary:** product, facility, or national scale; cradle-to-gate or cradle-to-grave.
2. **Compile material and energy inventory:** masses, grades, recoveries, energy carriers, water, and waste flows.
3. **Apply emission and impact factors:** from a recognized database, noting the region and year.
4. **Run a mass balance check:** confirm that inputs equal outputs plus stock change.
5. **Evaluate hotspots and sensitivity:** ore grade, electricity mix, recycling rate, transport.
6. **Identify levers:** design changes, substitution, secondary sourcing, supplier engagement, renewable power.
7. **Report with uncertainty:** document assumptions, data quality, and allocation choices (particularly for co-products).

---

**Conclusion**

Materials and minerals underpin both the climate problem and its solutions. Extraction and primary processing generate large emissions, waste, and ecological pressures, while decarbonization and digitalization require sustained supply of specific minerals. Managing this tension relies on accurate accounting (MFA and LCA), efficient and lower-carbon production, circular design and recycling, responsible governance, and digital tools for traceability and monitoring. Quantitative figures in this field are sensitive to methodology, data vintage, and system boundaries, so assessments should always state their assumptions.

**Related Topics**

- Life Cycle Assessment methods and allocation of co-products
- Material Flow Analysis and dynamic stock-flow modelling
- Embodied carbon in construction materials
- Critical raw materials and supply-chain risk assessment
- Lithium, cobalt, and nickel battery supply chains
- Tailings management and mine closure planning
- E-waste management and urban mining
- Digital Product Passports and traceability systems
- Green steel, low-carbon cement, and aluminium decarbonization
- Water stewardship and acid mine drainage treatment
- Responsible sourcing standards and due diligence
- Circular economy indicators and policy