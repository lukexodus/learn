## Product Carbon Footprint and Life Cycle Assessment


### Overview

A **Product Carbon Footprint (PCF)** quantifies the greenhouse gas (GHG) emissions and removals attributable to one unit of a product, expressed in kilograms of carbon dioxide equivalent (kg CO₂e) per declared or functional unit. A **Life Cycle Assessment (LCA)** is the broader methodology, standardized in ISO 14040 and ISO 14044, that compiles and evaluates inputs, outputs, and potential environmental impacts across a product's life cycle. A PCF is an LCA restricted to a single impact category, climate change (global warming potential, GWP).

In a tiered supply chain, the PCF is the unit of exchange between organizations. An OEM's final-product footprint is built recursively from the footprints of purchased components, which are in turn built from the footprints of their own inputs. Tier-N suppliers produce primary data, and each tier above aggregates, allocates, and re-publishes it.

**Key Points**

- A PCF answers "how much does this product emit?", whereas a corporate inventory (Scope 1, 2, 3) answers "how much does this organization emit?".
- PCF is the cleanest way to replace spend-based or average-data estimates in Scope 3 Category 1 (Purchased Goods and Services) with supplier-specific data.
- Comparability depends on consistent system boundaries, allocation rules, GWP characterization factors, and data quality. A PCF number without its methodology metadata is not reliably comparable.
- Regulatory timelines and framework versions change frequently. Verify the current status of any standard or regulation before using it for compliance.

### LCA vs. PCF vs. Related Concepts

| Concept | Scope of impacts | Typical unit | Primary standard(s) | Typical use |
| --- | --- | --- | --- | --- |
| LCA | Multiple impact categories (climate, acidification, water use, toxicity, resource use) | Per functional unit | ISO 14040/14044 | Eco-design, hotspot analysis, comparisons |
| PCF (Carbon Footprint of a Product) | Climate change only | kg CO₂e per declared/functional unit | ISO 14067, GHG Protocol Product Standard | Supplier data exchange, Scope 3, labeling |
| EPD (Environmental Product Declaration) | Multiple categories, rule-based | Per declared unit | ISO 14025, EN 15804 (construction), PCRs | Third-party verified, sector-specific disclosure |
| Product Environmental Footprint (PEF) | 16 EF impact categories | Per functional unit | EU Recommendation (EU) 2021/2279, PEFCRs | EU harmonized assessments |
| Corporate Carbon Footprint | Organization-wide GHG | t CO₂e per reporting year | GHG Protocol Corporate Standard, ISO 14064-1 | Organizational reporting |
| Transport chain emissions | Logistics GHG | kg CO₂e per tonne-km or shipment | ISO 14083, GLEC Framework | Logistics leg of PCF |

### Standards and Frameworks Landscape

| Framework | Role | Notes |
| --- | --- | --- |
| ISO 14040 / ISO 14044 | Core LCA principles, framework, and requirements | 14044 has amendments (2017, 2020) |
| ISO 14067:2018 | Quantification and reporting of the carbon footprint of products | Supersedes ISO/TS 14067:2013 |
| GHG Protocol Product Life Cycle Accounting and Reporting Standard | Product-level GHG accounting | Published 2011; a revision process has been underway [Unverified: current status] |
| GHG Protocol Scope 3 Standard | Corporate value chain accounting | Category 1 consumes supplier PCFs |
| PEF / PEFCRs | EU-harmonized LCA method and category rules | Includes the Circular Footprint Formula |
| PACT Pathfinder Framework (WBCSD) | Cross-industry rules for exchanging PCFs between companies | Built on GHG Protocol and ISO 14067, with a data model and API spec |
| Catena-X PCF Rulebook | Automotive-specific PCF rules and data-space exchange | Aligned with PACT and the Eclipse Dataspace Components |
| TfS PCF Guideline | Chemical industry PCF rules | Aligned with the Pathfinder Framework |
| ISO 14025 / EN 15804 | EPD program and construction-product rules | Third-party verified declarations |
| ISO 14083:2023 | Quantification of GHG emissions from transport chain operations | Used for the distribution stage |

**Regulatory drivers** (details and timelines are version-dependent, so verify the current status):

- EU Battery Regulation (EU) 2023/1542 introduces carbon footprint declarations for certain battery categories. Application dates depend on delegated acts [Unverified: current status].
- EU CBAM Regulation (EU) 2023/956 requires embedded-emission reporting for covered goods, with a definitive financial phase beginning in 2026 [Unverified: current implementation details]. Embedded emissions under CBAM follow their own methodology, which is related to but not identical to a PCF.
- EU Ecodesign for Sustainable Products Regulation (EU) 2024/1781 and the Digital Product Passport (DPP) create a vehicle for carrying product-level environmental data [Unverified: product-group-specific delegated acts and dates].

### System Boundaries and Life Cycle Stages

The choice of boundary determines which supply chain tiers contribute to the number.

| Boundary | Covers | Typical tier relevance |
| --- | --- | --- |
| Gate-to-gate (partial PCF) | A single process or facility | One supplier's own operations |
| Cradle-to-gate | Raw material extraction through the producer's factory gate | The default for B2B PCF exchange |
| Cradle-to-grave | Cradle-to-gate plus distribution, use, and end-of-life | OEM and consumer-facing declarations |
| Cradle-to-cradle | Cradle-to-grave with recycling loops | Circular-economy assessments |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 330" width="940" height="330" role="img" aria-labelledby="t1">
<title id="t1">Life Cycle Stages and System Boundaries (svg_diagram)</title>
<rect x="0" y="0" width="940" height="330" fill="#ffffff" stroke="#e5e7eb" />
<text x="470" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Life Cycle Stages and System Boundaries (svg_diagram)</text>
<text x="86" y="98" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">Tier 3</text>
<text x="214" y="98" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">Tier 2</text>
<text x="342" y="98" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">Tier 1</text>
<text x="470" y="98" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">OEM</text>
<text x="598" y="98" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">Downstream</text>
<text x="726" y="98" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">Customer</text>
<text x="854" y="98" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#374151">Waste / Recycler</text>
<rect x="30" y="110" width="112" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="86" y="140" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Raw Material</text>
<text x="86" y="158" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Extraction</text>
<rect x="158" y="110" width="112" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="214" y="140" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Material</text>
<text x="214" y="158" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Processing</text>
<rect x="286" y="110" width="112" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="342" y="140" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Component</text>
<text x="342" y="158" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Manufacturing</text>
<rect x="414" y="110" width="112" height="70" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="470" y="140" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">OEM Assembly</text>
<text x="470" y="158" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">&amp; Packaging</text>
<rect x="542" y="110" width="112" height="70" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="598" y="140" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Distribution</text>
<text x="598" y="158" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">&amp; Retail</text>
<rect x="670" y="110" width="112" height="70" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="726" y="149" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Use Phase</text>
<rect x="798" y="110" width="112" height="70" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="854" y="140" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">End-of-Life</text>
<text x="854" y="158" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">&amp; Recycling</text>
<line x1="142" y1="145" x2="156" y2="145" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="270" y1="145" x2="284" y2="145" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="398" y1="145" x2="412" y2="145" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="526" y1="145" x2="540" y2="145" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="654" y1="145" x2="668" y2="145" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="782" y1="145" x2="796" y2="145" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M30,205 L30,215 L526,215 L526,205" fill="none" stroke="#1d4ed8" stroke-width="2" />
<text x="278" y="236" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#1d4ed8">Cradle-to-gate (typical B2B PCF exchange boundary)</text>
<path d="M30,255 L30,265 L910,265 L910,255" fill="none" stroke="#b45309" stroke-width="2" />
<text x="470" y="286" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#b45309">Cradle-to-grave (consumer-facing declaration boundary)</text>
<text x="470" y="312" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#6b7280">Gate-to-gate = a single box (one facility or process); cradle-to-cradle adds a recycling loop back to material processing</text>
</svg>

### The Four Phases of LCA (ISO 14040/14044)

```mermaid
flowchart TD
    A["1. Goal and Scope Definition"] --> B["2. Life Cycle Inventory (LCI)"]
    B --> C["3. Life Cycle Impact Assessment (LCIA)"]
    C --> D["4. Interpretation"]
    D -.->|"refine boundary / functional unit"| A
    D -.->|"fill data gaps"| B
    D -.->|"change method / sensitivity"| C
    E["Critical Review (optional / required for comparative assertions)"] -.-> A
    E -.-> D
```

The process is iterative. Interpretation findings routinely send the practitioner back to revise the scope or collect better data.

### Phase 1: Goal and Scope Definition

The goal and scope fix every methodological choice that affects comparability.

**Goal elements**

- Intended application (internal hotspot analysis, customer disclosure, regulatory declaration)
- Reasons for the study and intended audience
- Whether results support a comparative assertion intended for public disclosure (this triggers stricter requirements, including critical review)

**Scope elements**

| Element | Description | Example |
| --- | --- | --- |
| Product system | The collection of unit processes linked by material, energy, and information flows | Die-cast aluminium motor housing |
| Function and functional unit | Quantified performance of the product system, which is the basis of comparison | "Enclosing a motor of type X for 10 years" |
| Declared unit | Used when function is unspecified, as in cradle-to-gate B2B data | 1 finished housing (2.0 kg) |
| Reference flow | Amount of product needed to fulfil the functional unit | 1 housing |
| System boundary | Which unit processes and life cycle stages are included | Cradle-to-gate |
| Cut-off criteria | Thresholds (mass, energy, significance) below which flows may be excluded | Exclude flows under 1% of mass unless carbon-intensive |
| Allocation procedures | How multi-output or recycling burdens are split | See the allocation section |
| Impact categories and method | GWP, with the horizon and report version | GWP100, IPCC AR6 |
| Data quality requirements | Temporal, geographic, technological representativeness | Primary data from the last 12 months |
| Time period and geography | Reference period and production region | Calendar year, one plant |

### Phase 2: Life Cycle Inventory (LCI)

The LCI quantifies inputs (materials, energy, water) and outputs (emissions, products, waste) for each unit process within the boundary.

**Data categories**

- **Foreground data** are specific to the product and under the practitioner's or direct supplier's control: bill of materials (BOM), plant energy meters, process yields, scrap rates.
- **Background data** describe generic upstream and downstream processes, such as grid electricity or steel production. They typically come from LCI databases.
- **Primary data** are directly measured or supplier-specific.
- **Secondary data** are generic, drawn from databases or literature.

**Common secondary data sources** (examples, not exhaustive): ecoinvent, Sphera LCA for Experts (formerly GaBi) databases, Agribalyse, EF datasets, national LCI databases, DESNZ/DEFRA conversion factors, and environmentally extended input-output (EEIO) databases such as USEEIO and EXIOBASE.

**Core calculation**

The simplest PCF calculation multiplies activity data by an emission factor and sums over all flows:

$$PCF = \sum_{i} A_i \times EF_i$$

where $A_i$ is the amount of flow $i$ per declared unit and $EF_i$ is its emission factor in kg CO₂e per unit of that flow.

**Matrix formulation (as used by LCA software)**

$$A s = f, \qquad g = B s, \qquad h = Q g$$

- $A$ is the technology matrix (inter-process flows)
- $s$ is the process scaling vector, solved as $s = A^{-1} f$
- $f$ is the final demand vector (the reference flow)
- $B$ is the intervention matrix (emissions and resource flows per process)
- $g$ is the resulting inventory vector
- $Q$ is the characterization matrix (for example, GWP factors)
- $h$ is the impact vector (kg CO₂e for the climate category)

**Allocation of multi-output processes**

ISO 14044 prescribes a hierarchy:

1. Avoid allocation by subdividing the process or expanding the system.
2. Where allocation is unavoidable, partition by physical relationships (mass, energy, volume).
3. Where physical relationships cannot be used, partition by other relationships such as economic value.

Economic allocation share for co-product $k$:

$$\alpha_k = \frac{m_k \, p_k}{\sum_{j} m_j \, p_j}$$

where $m_k$ is the mass (or other physical quantity) and $p_k$ the price of co-product $k$.

**Recycling and end-of-life allocation approaches**

| Approach | Logic | Consequence |
| --- | --- | --- |
| Cut-off (recycled content) | Burdens of primary production stay with the first life. The recycled input arrives burden-free apart from recycling processes. | Rewards use of recycled input |
| End-of-life recycling (avoided burden) | Credit given for displacing primary material at end of life | Rewards recyclability and recycling |
| Circular Footprint Formula (PEF) | Blends both with allocation factor $A$ and quality ratios | A parameterized compromise |

Material part of the PEF Circular Footprint Formula:

$$(1-R_1)E_V + R_1\left(A E_{recycled} + (1-A)E_V\frac{Q_{S,in}}{Q_p}\right) + (1-A)R_2\left(E_{recyclingEoL} - E_V^{*}\frac{Q_{S,out}}{Q_p}\right)$$

- $R_1$ is the recycled content share of the input.
- $R_2$ is the share of material recycled at end of life.
- $E_V$ and $E_V^{*}$ are the emissions of virgin material production (actual and substituted).
- $E_{recycled}$ and $E_{recyclingEoL}$ are the emissions of recycling input processing and end-of-life recycling.
- $A$ is the allocation factor between producer and user of recycled material.
- $Q_{S,in}/Q_p$ and $Q_{S,out}/Q_p$ are quality ratios of secondary to primary material.

Energy recovery and disposal terms are additional and omitted here.

**Electricity accounting**

Product-level frameworks differ on whether market-based instruments (power purchase agreements, energy attribute certificates) may be used instead of grid-average location-based factors. Treatment varies by framework and version, so consult the applicable rulebook. At minimum, document which method was used.

**Chain-of-custody models for tiered supply chains**

| Model | Description | Use in PCF |
| --- | --- | --- |
| Identity preserved | The exact material is traceable to a single source | Strongest basis for claiming a supplier-specific footprint |
| Segregation | Certified material is kept separate from non-certified | Supports claims for the segregated lot |
| Mass balance | Certified and non-certified inputs are mixed. Attribute credits are assigned administratively to outputs. | Acceptability depends on the rulebook [Unverified for any specific framework version] |
| Book and claim | Attributes are traded independently of physical flow | Generally treated cautiously in product-level accounting |

### Phase 3: Life Cycle Impact Assessment (LCIA)

LCIA translates inventory flows into impact indicators through **classification** (assigning flows to categories), **characterization** (applying factors), and optional **normalization** and **weighting** (ISO 14044 prohibits weighting for public comparative assertions).

**Global warming potential characterization**

$$CO_2e = \sum_{j} m_j \times GWP_{j,H}$$

where $m_j$ is the mass of gas $j$ emitted and $GWP_{j,H}$ its warming potential over horizon $H$ (commonly 100 years).

Illustrative GWP100 values (verify against the report version your framework mandates):

| Gas | IPCC AR5 | IPCC AR6 |
| --- | --- | --- |
| CO₂ | 1 | 1 |
| CH₄ (fossil) | 28 to 30 depending on the climate-carbon feedback treatment | 29.8 |
| N₂O | 265 | 273 |
| HFC-134a | 1,300 | 1,530 |
| SF₆ | 23,500 | 25,200 |

Mixing GWP report versions between suppliers and the OEM introduces avoidable inconsistency. State the version in the PCF metadata.

**Biogenic carbon and land use**

ISO 14067 requires separate reporting of several GHG categories:

- Fossil GHG emissions
- Biogenic GHG emissions and removals
- Emissions from direct land-use change (dLUC)
- Aircraft transport emissions (reported separately in the Pathfinder model)

Frameworks commonly report PCF both "excluding biogenic" and "including biogenic" values. Biogenic carbon content in the product and its subsequent fate (storage, combustion, decay) must be tracked consistently.

**Broader LCA impact categories** (EF-style method, shown for context)

| Category group | Examples |
| --- | --- |
| Climate | Climate change (fossil, biogenic, land use) |
| Air and atmosphere | Ozone depletion, photochemical ozone formation, particulate matter, acidification |
| Water and soil | Eutrophication (freshwater, marine, terrestrial), water use, land use |
| Toxicity | Human toxicity (cancer, non-cancer), freshwater ecotoxicity |
| Resources | Mineral and metal resource use, fossil resource use, ionizing radiation |

Common LCIA methods include EF 3.x, ReCiPe 2016, TRACI 2.1, and CML. Optimizing for carbon alone can shift burdens to other categories (for example, biomass substitution increasing land use), which is a primary reason to prefer a full LCA for design decisions.

### Phase 4: Interpretation

Interpretation checks that conclusions are supported by the data.

- **Hotspot (contribution) analysis** ranks life cycle stages, tiers, and flows by share of total.
- **Sensitivity analysis** varies key assumptions (allocation method, grid factor, yield, transport distance).
- **Uncertainty analysis** propagates parameter uncertainty, commonly through Monte Carlo simulation.
- **Completeness and consistency checks** confirm the boundary and data treatment are uniform.
- **Conclusions and limitations** are reported against the stated goal.

**Pedigree-based uncertainty (ecoinvent convention)**

Basic uncertainty $U_b$ and six data-quality indicators $U_1 \dots U_6$ (reliability, completeness, temporal, geographic, technological correlation, sample size) combine into a geometric standard deviation squared of a lognormal distribution:

$$\sigma_g^2 = \exp\sqrt{\sum_{i=1}^{6}\left[\ln(U_i)\right]^2 + \left[\ln(U_b)\right]^2}$$

### Tiered Supply Chain PCF Propagation

For a product $p$ with supplier set $S(p)$, the cradle-to-gate PCF is the product's own processes plus the PCFs of purchased inputs plus inbound logistics:

$$PCF_p = E_{own,p} + \sum_{k \in S(p)} q_{k,p} \cdot PCF_k + E_{transport,p}$$

- $E_{own,p}$ is the emissions from the producer's own operations per unit (energy, process emissions, internal waste), after allocation.
- $q_{k,p}$ is the quantity of input $k$ consumed per unit of $p$, including yield losses.
- $PCF_k$ is the supplier-reported cradle-to-gate PCF of input $k$ per unit of $k$.

This recursion terminates when a tier has no further supplier-specific data. At that point, secondary or average data are used for the remaining upstream, and the primary data share falls.

```mermaid
flowchart LR
    T3["Tier 3: Smelter<br/>PCF_ingot = 9.0 kgCO2e/kg"] -->|"PCF + quantity"| T2["Tier 2: Die Caster<br/>own emissions + ingot PCF"]
    T2 -->|"PCF_casting"| T1["Tier 1: Machining and Coating<br/>own emissions + casting PCF"]
    T1 -->|"PCF_housing"| OEM["OEM: Motor Assembly<br/>own emissions + all component PCFs"]
    OEM -->|"PCF_motor (cradle-to-gate)"| DS["Downstream: distribution, use, end-of-life"]
    SEC["Secondary data (database EFs)"] -.->|"gap filling"| T3
    SEC -.->|"gap filling"| T2
    SEC -.->|"gap filling"| T1
```

**Key Points**

- Each tier must pass on a **cradle-to-gate** PCF (including its own upstream). A gate-to-gate value passed upstream-to-downstream causes under-counting, because upstream burdens vanish.
- Never add a supplier's PCF to a value that already contains it. Define clearly whether each reported figure is partial (gate-to-gate) or complete (cradle-to-gate).
- Allocate supplier-level emissions to individual products through documented rules so that the sum over a supplier's products does not exceed the facility total.
- Track the **primary data share (PDS)**. A PCF with 5% primary data and one with 80% primary data carry very different decision value.

### Worked Example: Die-Cast Aluminium Motor Housing

**Goal and scope.** Declared unit is 1 finished housing (2.0 kg). Boundary is cradle-to-gate (delivered to the OEM gate). The GWP100 report version and all inputs below are illustrative and should not be reused as real emission factors.

**Inventory and calculation (per housing)**

| Flow | Tier | Quantity | Emission factor | kg CO₂e |
| --- | --- | --- | --- | --- |
| Aluminium ingot (supplier PCF, 2.4 kg input for 2.0 kg finished, about 83% yield) | 3 | 2.4 kg | 9.0 kg CO₂e/kg | 21.600 |
| Electricity, die casting | 2 | 5.0 kWh | 0.45 kg CO₂e/kWh | 2.250 |
| Natural gas, melting | 2 | 30 MJ | 0.066 kg CO₂e/MJ | 1.980 |
| Release agent | 2 | 0.1 kg | 3.0 kg CO₂e/kg | 0.300 |
| Electricity, machining | 1 | 1.5 kWh | 0.45 kg CO₂e/kWh | 0.675 |
| Powder coating | 1 | 0.05 kg | 5.0 kg CO₂e/kg | 0.250 |
| Transport, Tier 3 to Tier 2 | n/a | 1.92 t·km | 0.10 kg CO₂e/t·km | 0.192 |
| Transport, Tier 2 to Tier 1 | n/a | 0.42 t·km | 0.10 kg CO₂e/t·km | 0.042 |
| Transport, Tier 1 to OEM | n/a | 3.0 t·km | 0.05 kg CO₂e/t·km | 0.150 |
| Packaging (cardboard) | 1 | 0.15 kg | 1.0 kg CO₂e/kg | 0.150 |
| **Total (cradle-to-gate)** |  |  |  | **27.589** |

**Result.** The cradle-to-gate PCF is about 27.6 kg CO₂e per housing, or about 13.8 kg CO₂e per kg of finished product.

**Hotspot.** The Tier-3 aluminium input contributes about 78% of the total. Decarbonization effort is therefore best directed at the smelting stage (recycled content, low-carbon electricity), not the OEM's own operations.

**Sensitivity scenario.** If the ingot PCF falls from 9.0 to 4.0 kg CO₂e/kg through low-carbon-electricity smelting, the ingot term becomes 9.6 kg CO₂e and the total falls to about 15.6 kg CO₂e, a reduction of about 43.5%.

**Implementation**

```python
from dataclasses import dataclass
import numpy as np

@dataclass
class Flow:
    name: str
    tier: str
    qty: float      # per declared unit
    unit: str
    ef: float       # kg CO2e per unit (treated as the median)
    gsd: float = 1.0  # geometric std. dev.; 1.0 means deterministic
    source: str = "secondary"

FLOWS = [
    Flow("Aluminium ingot (supplier PCF)", "T3", 2.4,  "kg",   9.0,   1.15, "primary-supplier"),
    Flow("Electricity - die casting",      "T2", 5.0,  "kWh",  0.45,  1.10, "primary-activity"),
    Flow("Natural gas - melting",          "T2", 30.0, "MJ",   0.066, 1.10, "primary-activity"),
    Flow("Release agent",                  "T2", 0.1,  "kg",   3.0,   1.50),
    Flow("Electricity - machining",        "T1", 1.5,  "kWh",  0.45,  1.10, "primary-activity"),
    Flow("Powder coating",                 "T1", 0.05, "kg",   5.0,   1.50),
    Flow("Transport T3->T2",               "TR", 1.92, "t.km", 0.10,  1.30),
    Flow("Transport T2->T1",               "TR", 0.42, "t.km", 0.10,  1.30),
    Flow("Transport T1->OEM",              "TR", 3.0,  "t.km", 0.05,  1.30),
    Flow("Packaging (cardboard)",          "T1", 0.15, "kg",   1.0,   1.30),
]

def pcf(flows):
    return sum(f.qty * f.ef for f in flows)

def monte_carlo(flows, n=50_000, seed=42):
    rng = np.random.default_rng(seed)
    total = np.zeros(n)
    for f in flows:
        if f.gsd > 1.0:
            total += f.qty * rng.lognormal(np.log(f.ef), np.log(f.gsd), n)
        else:
            total += f.qty * f.ef
    return total

total = pcf(FLOWS)
print(f"{'Flow':<34}{'Tier':<5}{'kgCO2e':>8}{'Share %':>9}")
for f in FLOWS:
    c = f.qty * f.ef
    print(f"{f.name:<34}{f.tier:<5}{c:>8.3f}{100*c/total:>9.1f}")
print(f"{'TOTAL (cradle-to-gate)':<39}{total:>8.3f}")
sim = monte_carlo(FLOWS)
p5, p50, p95 = np.percentile(sim, [5, 50, 95])
print(f"MC (n=50000, seed=42): P5={p5:.2f}  P50={p50:.2f}  P95={p95:.2f}  CV={sim.std()/sim.mean():.3f}")
```

**Output**

```text
Flow                              Tier   kgCO2e  Share %
Aluminium ingot (supplier PCF)    T3     21.600     78.3
Electricity - die casting         T2      2.250      8.2
Natural gas - melting             T2      1.980      7.2
Release agent                     T2      0.300      1.1
Electricity - machining           T1      0.675      2.4
Powder coating                    T1      0.250      0.9
Transport T3->T2                  TR      0.192      0.7
Transport T2->T1                  TR      0.042      0.2
Transport T1->OEM                 TR      0.150      0.5
Packaging (cardboard)             T1      0.150      0.5
TOTAL (cradle-to-gate)                   27.589
MC (n=50000, seed=42): P5=23.20  P50=27.66  P95=33.33  CV=0.111
```

The geometric standard deviations are assumed for demonstration. Real uncertainty ranges should be derived from data quality assessment, and the Monte Carlo percentiles depend on those assumptions and on the random seed.

### Use Phase and End-of-Life Modeling (Cradle-to-Grave)

When the boundary extends beyond the factory gate, use-phase and end-of-life stages require scenario assumptions.

**Use-phase emissions** for an energy-consuming product over lifetime $L$ years:

$$E_{use} = \sum_{y=1}^{L} Q_y \times EF_{grid,y}$$

where $Q_y$ is annual energy consumption (kWh) and $EF_{grid,y}$ the grid emission factor in year $y$. Using a declining grid trajectory instead of a constant factor changes the result materially. State the choice explicitly.

**End-of-life scenarios** to specify:

- Collection and recycling rates by material
- Disposal split (landfill, incineration with or without energy recovery)
- Allocation method for recycling credits (cut-off, avoided burden, or Circular Footprint Formula)
- Biogenic carbon release and landfill methane assumptions

Because these stages depend on user behavior and future infrastructure, treat them as scenarios, report them separately from cradle-to-gate results, and test their sensitivity.

### Data Quality and Primary Data Share

| Dimension | Question | Typical rating approach |
| --- | --- | --- |
| Technological representativeness | Does the data reflect the actual technology used? | Score from specific process to generic proxy |
| Geographical representativeness | Does the data reflect the actual region? | Score from plant-specific to global average |
| Temporal representativeness | How old is the data relative to the reference period? | Score by age in years |
| Completeness | What share of the emissions is covered by the data? | Coverage percentage |
| Precision / reliability | How measured or verified is the data? | Measured vs. calculated vs. estimated |

PACT-style frameworks summarize this with a data quality rating (coverage, technological, temporal, and geographical scores) and the **primary data share**, the proportion of total emissions modeled from company-specific data.

### Digital Exchange of PCFs

**Pathfinder-style data model (illustrative)**

The following JSON is a simplified illustration. Exact field names, required fields, and enumerations vary by data model version, so consult the current specification before implementing.

```json
{
  "id": "3fa85f64-5717-4562-b3fc-2c963f66afa6",
  "specVersion": "2.x",
  "version": 1,
  "created": "2026-03-01T00:00:00Z",
  "status": "Active",
  "companyName": "Example Machining GmbH",
  "companyIds": ["urn:example:company:123"],
  "productDescription": "Die-cast aluminium motor housing, coated",
  "productIds": ["urn:example:product:HSG-2000"],
  "productCategoryCpc": "4291",
  "productNameCompany": "Housing HSG-2000",
  "comment": "Illustrative data only",
  "pcf": {
    "declaredUnit": "piece",
    "unitaryProductAmount": "1",
    "productMassPerDeclaredUnit": "2.0",
    "referencePeriodStart": "2025-01-01T00:00:00Z",
    "referencePeriodEnd": "2025-12-31T23:59:59Z",
    "pCfExcludingBiogenic": "27.589",
    "fossilGhgEmissions": "27.589",
    "biogenicCarbonContent": "0",
    "characterizationFactors": "AR6",
    "crossSectoralStandardsUsed": ["ISO14067", "GHGP-Product"],
    "boundaryProcessesDescription": "Cradle-to-gate, including raw material, casting, machining, coating, inbound transport, packaging",
    "packagingEmissionsIncluded": true,
    "allocationRulesDescription": "Physical allocation by mass for shared furnace energy",
    "primaryDataShare": 82.5,
    "dqi": {
      "coveragePercent": 95,
      "technologicalDQR": 2,
      "temporalDQR": 1,
      "geographicalDQR": 2
    }
  }
}
```

**Request and publish workflow**

```mermaid
sequenceDiagram
    participant OEM as OEM (Data Recipient)
    participant T1 as Tier-1 Supplier
    participant T2 as Tier-2 Supplier
    OEM->>T1: Authenticate (OAuth2 client credentials)
    OEM->>T1: Request PCF for product (request event)
    T1->>T2: Request PCF for purchased input (request event)
    T2-->>T1: Fulfil request with cradle-to-gate PCF (fulfilled event)
    T1->>T1: Aggregate own emissions + T2 PCF, allocate, assure
    T1-->>OEM: Publish PCF (ProductFootprint, versioned)
    OEM->>OEM: Validate metadata, store, feed Scope 3 and eco-design
```

**Key Points**

- Open interoperable APIs, such as the PACT Pathfinder protocol, and data-space connectors, such as those used in the Catena-X ecosystem, move the PCF and its metadata between tiers without bilateral file exchange.
- Metadata (boundary, standards used, GWP version, allocation, data quality, assurance) must travel with the number.
- PCFs should be versioned and carry validity periods. A superseded footprint should be traceable.
- Behavior of specific platforms and API versions may vary, so test against the current specification and the counterpart's implementation.

### Reference Architecture for an Enterprise PCF System

| Layer | Responsibilities | Typical sources / components |
| --- | --- | --- |
| Source data | BOMs, routings, production volumes, energy and fuel meters, logistics records | ERP, PLM, MES, utility and fleet data |
| Ingestion and master data | Mapping products and materials to LCI datasets, unit harmonization, supplier master | ETL pipelines, material and process mapping tables |
| Factor library | Emission factors and LCI datasets with versioning and provenance | LCI databases, supplier PCFs, regulator factors |
| Calculation engine | Recursive BOM roll-up, allocation, GWP characterization, uncertainty | LCA software or custom engine |
| PCF registry | Versioned PCF store with validity period, boundary, and data quality metadata | Database with audit trail |
| Assurance and governance | Internal review, third-party verification, approval workflows | Verification records, evidence store |
| Exchange | Publish and consume PCFs via standard APIs or data spaces | PACT-compatible API, connectors |
| Consumption | Scope 3 Category 1 inventory, DPP data, customer disclosures, eco-design, supplier engagement | Reporting systems, PLM, procurement tools |

### Integration with Corporate Scope 3 Accounting

For Scope 3 Category 1, the GHG Protocol describes a data quality hierarchy of calculation methods:

| Method | Calculation | Data quality |
| --- | --- | --- |
| Supplier-specific | $\sum_i Q_i \times PCF_i$ using cradle-to-gate PCFs | Highest |
| Hybrid | Supplier data for some inputs plus secondary data for others | Medium to high |
| Average-data | $\sum_i Q_i \times EF_{avg,i}$ using physical averages | Medium |
| Spend-based | $\sum_i Spend_i \times EF_{spend,i}$ using EEIO factors per currency unit | Lowest |

Moving from spend-based to supplier-specific data makes reported emissions responsive to real supplier decarbonization, so procurement decisions can influence the reported footprint.

### Supplier Data Maturity Model

| Level | Description | Typical data basis |
| --- | --- | --- |
| 1 | Spend-based estimation | Purchase value × EEIO factor |
| 2 | Average-data | Quantity × generic emission factor |
| 3 | Hybrid | Supplier data for top-contributing parts, averages elsewhere |
| 4 | Supplier-specific PCF | Primary activity data, documented methodology |
| 5 | Verified and automated | Third-party assured, exchanged via API, refreshed regularly |

A pragmatic approach is to prioritize by materiality: first obtain supplier-specific PCFs for the few inputs that dominate a product's footprint (as the aluminium ingot does in the worked example), and leave low-contribution inputs at lower maturity levels.

### Verification, Assurance, and Claims

- **Critical review** under ISO 14044 is required for comparative assertions disclosed to the public and recommended for externally shared studies.
- **Third-party verification** of PCFs or underlying GHG data can be performed against ISO 14067 and related verification standards. Assurance scope varies (corporate-level, product-line, PCF-system, or individual-product-level) as does assurance level (limited vs. reasonable).
- **Communication standards**: ISO 14021 (self-declared environmental claims), ISO 14025 (Type III declarations), and ISO 14026 (footprint communication) govern how results may be presented.
- **Green-claims regulation** in various jurisdictions restricts unsubstantiated product environmental claims. Check current requirements before using a PCF in marketing [Unverified: current status of specific proposals].

### Common Pitfalls and Controls

| Pitfall | Consequence | Control |
| --- | --- | --- |
| Passing gate-to-gate values as cradle-to-gate | Upstream burden is lost | Require boundary metadata and validate on receipt |
| Double counting purchased-input emissions | Inflated footprint | Separate own emissions from purchased-input PCFs in the roll-up |
| Mixed GWP report versions | Inconsistent totals | Standardize on one version and record it |
| Ignoring yield and scrap | Under-count of upstream material | Use input quantity per finished unit |
| Averaging at facility level without allocation | Distorted product-level results | Apply documented allocation rules per product |
| Inconsistent recycled-content treatment | Non-comparable results | Declare the recycling allocation approach explicitly |
| Biogenic carbon treated inconsistently | Misstated totals | Report fossil, biogenic, and land-use components separately |
| Stale or mismatched reference periods | Misleading trends | Record reference period and refresh on schedule |
| Treating a PCF as a lifetime guarantee | Over-reliance on a single value | Record validity period and uncertainty |
| Comparing PCFs built on different rulebooks | Invalid conclusions | Compare only with aligned boundaries, rules, and data quality |

### Reduction Levers Identified through PCF

| Lever | Where it acts | Example |
| --- | --- | --- |
| Material substitution or lightweighting | Upstream tiers | Lower mass per function |
| Recycled content increase | Material processing tiers | Higher secondary aluminium share |
| Low-carbon energy | Any energy-intensive tier | Renewable electricity at smelter or caster |
| Process efficiency | Manufacturing tiers | Lower scrap rate, heat recovery |
| Logistics optimization | Transport legs | Mode shift, load factor improvement |
| Design for longevity and recyclability | Use and end-of-life | Modular, repairable design |
| Supplier selection and contracting | Procurement | PCF thresholds in sourcing criteria |

**Conclusion**

Product Carbon Footprinting and Life Cycle Assessment together provide the quantitative foundation for environmental sustainability architecture in tiered supply chains. LCA supplies the rigorous, multi-category methodology (goal and scope, inventory, impact assessment, interpretation), while the PCF distills it into a transferable climate metric. Its value in a multi-tier network depends on consistent boundaries, documented allocation, transparent data quality, and standardized digital exchange so that each tier's primary data propagates faithfully to the final product.

**Related Topics**

- Scope 3 Category 1 Calculation Methods and Supplier-Specific Data Integration
- Allocation Methods and Co-Product Treatment in Multi-Output Processes
- Circular Footprint Formula and Recycled Content Accounting
- PACT Pathfinder Data Exchange Protocol and Catena-X Data Space Integration
- Digital Product Passport Data Architecture
- Environmental Product Declarations and Product Category Rules
- Biogenic Carbon and Land-Use Change Accounting
- Uncertainty Propagation and Monte Carlo Methods in LCA
- Transport Chain Emissions (ISO 14083 and the GLEC Framework)
- Supplier Decarbonization Programs and Science-Based Targets
- Carbon Border Adjustment Mechanism Embedded Emissions Reporting
- Third-Party Verification and Assurance of Product-Level GHG Data