## Mining, Metals and Critical Minerals

<syllabot_broad_topic/>

### Scope and Definitions

This topic covers how mineral resources are extracted, processed into metals and chemicals, and fed through tiered supplier networks into manufactured goods. A **tiered supply chain** is one in which a buyer (the OEM) contracts directly with Tier 1 suppliers, who in turn depend on Tier 2 suppliers, and so on until the physical origin of raw material is reached. In minerals, the deepest tiers (mines, smelters, refiners, artisanal producers) are often invisible to the OEM, which makes tiering and visibility the central architectural problem.

- **Mining**: extraction of ore or brine from the earth (open pit, underground, placer, in-situ, brine).
- **Beneficiation**: physical upgrading of ore into a concentrate (crushing, grinding, flotation, magnetic or gravity separation).
- **Extractive metallurgy**: chemical or thermal conversion of concentrate into metal, matte, or chemical intermediates (smelting, leaching, solvent extraction).
- **Refining**: purification to a traded specification (for example, LME-grade copper cathode or battery-grade lithium carbonate).
- **Critical minerals**: minerals with high economic importance to a jurisdiction and elevated supply risk. Each government maintains its own list, and lists are revised periodically.

**Key Points**

- Mineral supply chains are *narrow in the middle*: mining is geographically dispersed in many cases, but processing and refining are concentrated in a few countries and firms.
- Physical flow runs from mine to OEM, but contractual and data visibility usually degrades with each tier of depth.
- By-product (companion) metals have supply that depends on the economics of a *host* metal, not on their own price.
- Lead times are long (often 10 to 20 years from discovery to production), so supply responds slowly to price signals.
- Policy (export controls, quotas, tariffs, stockpiles, subsidies) is a first-order architectural variable, not an external footnote.

### Value Chain Architecture

| Stage | Core activities | Typical outputs | Key constraints |
| --- | --- | --- | --- |
| Exploration and development | Geophysics, drilling, resource estimation, feasibility studies, permitting, financing | Resource and reserve statements, permits, final investment decision | 10 to 20 year lead time, capital, social license |
| Mining | Drill, blast, load, haul; underground methods; brine pumping; in-situ leaching | Run-of-mine ore, brine | Grade, strip ratio, water, power |
| Beneficiation | Crushing, grinding, flotation, dense media separation, magnetic separation | Concentrates (copper, zinc, spodumene, rare earth), iron ore pellets and fines | Energy (grinding), water, tailings |
| Extractive metallurgy | Smelting, converting, heap leach and solvent extraction/electrowinning, high pressure acid leach, roasting and leaching | Matte, blister copper, nickel pig iron, mixed hydroxide precipitate, cobalt hydroxide, crude lithium chemicals | Acid and sulfur balance, emissions, by-product recovery |
| Refining | Electrorefining, solvent extraction, crystallization, purification | Cathode copper, refined nickel, cobalt sulfate, battery-grade lithium, rare earth oxides | Purity specifications, process know-how, capacity |
| Materials manufacturing | Alloying, casting, rolling, precursor synthesis, sintering | Wire rod, sheet, precursor and cathode active material, anode material, NdFeB magnets | Process IP, customer qualification cycles |
| Components and products | Cell, motor, cable, and chip manufacturing; vehicle and turbine assembly | Batteries, motors, grids, electronics | Qualification, scale, logistics |
| End of life | Collection, shredding, black mass production, scrap remelting | Secondary metal and chemicals | Collection rates, scrap quality, economics |

```mermaid
flowchart LR
    A["Exploration and Development"] --> B["Mining"]
    B --> C["Beneficiation"]
    C --> D["Smelting or Hydrometallurgy"]
    D --> E["Refining"]
    E --> F["Materials Manufacturing"]
    F --> G["Components"]
    G --> H["OEM and End Product"]
    H --> I["Use Phase"]
    I --> J["Collection and Recycling"]
    J -->|"Secondary feed"| D
    J -->|"Recovered materials"| F
```

### Tiered Supplier Structure

From an OEM's perspective, tiers can be mapped by working backward from the bill of materials to material composition, process route, facility, and finally mine. Enabling suppliers (equipment makers, reagent suppliers, power utilities, logistics operators, traders, and financiers) sit alongside the material flow and shape cost, capacity, and risk.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" role="img" aria-labelledby="tiers-title tiers-desc">
<title id="tiers-title">Mineral Supply Chain Tiers (svg_diagram)</title>
<desc id="tiers-desc">Six stacked tiers from OEM down to artisanal, contract and enabling suppliers, with an arrow showing decreasing OEM visibility with depth.</desc>
<rect width="820" height="470" fill="#ffffff" />
<text x="410" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Mineral Supply Chain Tiers (svg_diagram)</text>
<line x1="64" y1="56" x2="64" y2="434" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<text transform="translate(40 245) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#334155">Decreasing OEM visibility</text>
<rect x="100" y="50" width="700" height="56" rx="8" fill="#e0e7ff" stroke="#334155" />
<text x="118" y="74" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">OEM and Brand Owners</text>
<text x="118" y="94" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">EV, wind, grid, electronics, defense, construction</text>
<rect x="100" y="116" width="700" height="56" rx="8" fill="#c7d2fe" stroke="#334155" />
<text x="118" y="140" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Tier 1: Components and Assembly</text>
<text x="118" y="160" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Cells, packs, motors, magnet assemblies, cables, castings</text>
<rect x="100" y="182" width="700" height="56" rx="8" fill="#bfdbfe" stroke="#334155" />
<text x="118" y="206" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Tier 2: Materials Manufacturing</text>
<text x="118" y="226" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Cathode, anode, electrolyte, NdFeB alloy, wire rod, steel and aluminum semis</text>
<rect x="100" y="248" width="700" height="56" rx="8" fill="#a7f3d0" stroke="#334155" />
<text x="118" y="272" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Tier 3: Refining and Smelting</text>
<text x="118" y="292" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Cathode copper, lithium carbonate and hydroxide, cobalt sulfate, rare earth oxides</text>
<rect x="100" y="314" width="700" height="56" rx="8" fill="#fde68a" stroke="#334155" />
<text x="118" y="338" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Tier 4: Mining and Beneficiation</text>
<text x="118" y="358" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Ore, concentrates, intermediates (mixed hydroxide precipitate, cobalt hydroxide, spodumene)</text>
<rect x="100" y="380" width="700" height="56" rx="8" fill="#fed7aa" stroke="#334155" />
<text x="118" y="404" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Tier 5: Artisanal, Contract and Enabling Suppliers</text>
<text x="118" y="424" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Artisanal miners, contractors, equipment, reagents, power, logistics, traders</text>
<text x="410" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#334155">Physical flow runs upward from Tier 5 to the OEM; contractual visibility typically fades with depth.</text>
</svg>

**Example: Illustrative EV battery tier map** (generic, not a statement about any specific company)

| Tier | Role | Typical output |
| --- | --- | --- |
| OEM | Vehicle maker | Electric vehicle |
| Tier 1 | Cell and pack manufacturer | Cells, modules, packs |
| Tier 2 | Cathode and anode material producers | Cathode active material, coated spherical graphite |
| Tier 3 | Precursor and refining operations | Precursor, nickel and cobalt sulfates, lithium hydroxide |
| Tier 4 | Intermediate and concentrate producers | Mixed hydroxide precipitate, cobalt hydroxide, spodumene concentrate |
| Tier 5 | Mines (industrial and artisanal) | Ore, brine |

```mermaid
flowchart TD
    M1["Spodumene or Brine Operations"] --> C1["Lithium Conversion"]
    M2["Nickel Laterite or Sulfide Mines"] --> R1["Nickel Refining or HPAL"]
    M3["Copper-Cobalt Mines"] --> R2["Cobalt Refining"]
    M4["Graphite Mines or Needle Coke"] --> A1["Anode Processing"]
    C1 --> P1["Precursor and Cathode Active Material"]
    R1 --> P1
    R2 --> P1
    A1 --> CELL["Cell Manufacturing"]
    P1 --> CELL
    CELL --> PACK["Pack Assembly"]
    PACK --> EV["EV OEM"]
    EV --> RECY["Black Mass Recycling"]
    RECY --> R1
    RECY --> R2
    RECY --> C1
```

### Commodity Taxonomy and Process Routes

| Commodity | Dominant primary route | Commonly traded intermediates | Architectural notes |
| --- | --- | --- | --- |
| Copper | Sulfide ore: flotation, smelting, electrorefining. Oxide ore: heap leach, solvent extraction, electrowinning | Concentrate (roughly 25 to 30% Cu), blister and anode, cathode | By-products include gold, silver, molybdenum, cobalt, and sulfuric acid |
| Aluminum | Bauxite, Bayer process to alumina, Hall-Héroult electrolysis | Bauxite, alumina, primary ingot, billet | Electricity is the dominant cost and emissions driver |
| Nickel | Sulfide: flotation, smelting, refining. Laterite: rotary kiln electric furnace (nickel pig iron, ferronickel) or high pressure acid leach (mixed hydroxide precipitate) | Nickel pig iron, matte, mixed hydroxide precipitate, Class 1 cathode | Indonesia dominates mined nickel growth; Class 1 vs Class 2 product quality matters for batteries |
| Lithium | Hard rock: spodumene concentrate, roasting and leaching conversion. Brine: evaporation ponds, carbonate. Direct lithium extraction is emerging | Spodumene concentrate (SC6), lithium carbonate, lithium hydroxide monohydrate | Conversion capacity is heavily concentrated in China |
| Cobalt | Mostly a by-product of copper (DRC, Zambia) and nickel | Cobalt hydroxide, refined metal, cobalt sulfate | Supply is price-inelastic because it follows host-metal economics |
| Rare earths | Concentrate, solvent extraction separation, oxide, metal/alloy, magnet | Rare earth concentrates, NdPr oxide, NdFeB magnets | Heavy rare earths (Dy, Tb) come largely from ionic clay deposits |
| Graphite | Natural: flake mining, purification, spheroidization, coating. Synthetic: needle coke, graphitization | Flake concentrate, coated spherical graphite, synthetic anode | Anode processing is highly concentrated |
| Steel | Blast furnace and basic oxygen furnace (iron ore, coking coal) or electric arc furnace (scrap, direct reduced iron) | Iron ore fines and pellets, direct reduced iron, slab, coil | Route choice determines emissions and input dependence |
| Platinum group metals | Reef mining, concentrator, smelter, base metal refinery, precious metals refinery | PGM matte, sponge | Supply concentrated in South Africa and Russia |
| Minor and specialty metals | Recovered as by-products of zinc, aluminum, copper, tungsten and other processing | Gallium, germanium, indium, tellurium, rhenium, antimony, tungsten | Tiny markets with outsized strategic importance |

#### By-Product and Co-Product Dependency

A **by-product** is recovered incidentally from processing a host metal; its output follows host economics. A **co-product** has a revenue share large enough to influence mine decisions.

| Minor metal | Typical host |
| --- | --- |
| Gallium | Alumina (Bayer liquor) and zinc processing |
| Germanium | Zinc smelting residues, coal fly ash |
| Indium | Zinc processing |
| Tellurium | Copper anode slimes |
| Rhenium | Molybdenum roasting from porphyry copper |
| Cobalt | Copper (central Africa) and nickel |

**Key Points**

- Raising the price of a by-product does not reliably increase its supply, because host-mine throughput drives output.
- Concentration risk can sit in the *host* chain (for example, one country's zinc or alumina refining capacity) rather than the by-product itself.

### Unit Conventions and Measurement

Misreading units is a frequent source of costly errors in trade and traceability data.

| Term | Meaning |
| --- | --- |
| Contained metal | Metal physically present in ore or concentrate |
| Payable metal | Contained metal × metallurgical payable rate agreed in the contract |
| dmt / wmt | Dry metric tonne / wet metric tonne (moisture is deducted for dmt) |
| Unit | 1% of a dry tonne of concentrate (contract convention) |
| LCE | Lithium carbonate equivalent; $\text{Li} \times 5.323 = \text{LCE}$ and $\text{Li}_2\text{O} \times 2.473 = \text{LCE}$ |
| TREO | Total rare earth oxide content |
| SC6 | Spodumene concentrate with approximately 6% $\text{Li}_2\text{O}$ |
| Troy ounce | 31.1035 grams (precious metals) |
| Pound per tonne | 2,204.62 lb per metric tonne (used for copper refining charges in cents per lb) |

Recovery through a processing step is:

$$R = \frac{m_{\text{conc}} \cdot g_{\text{conc}}}{m_{\text{feed}} \cdot g_{\text{feed}}}$$

where $m$ is mass and $g$ is grade. Mass balance for any node requires $\sum m_{\text{in}} = \sum m_{\text{out}} + m_{\text{loss}}$.

### Mining Architecture (Upstream)

#### Resource and Reserve Classification

Public reporting codes in the CRIRSCO family (JORC in Australasia, NI 43-101 in Canada, SAMREC in South Africa, SEC S-K 1300 in the US) define confidence categories. **Mineral Resources** (Inferred, Indicated, Measured) describe geological confidence. **Ore Reserves** (Probable, Proved) are the economically mineable portion after applying modifying factors (mining, processing, metallurgical, economic, legal, social, governmental). Supply-chain planners should treat resources as potential and reserves as bankable.

#### Mining Methods

| Method | Typical use | Characteristics |
| --- | --- | --- |
| Open pit | Large, shallow, low-grade deposits (porphyry copper, iron ore) | High throughput, strip ratio drives cost |
| Underground (block caving, sublevel stoping, room-and-pillar) | Deep or high-grade deposits | Higher unit cost, lower surface footprint |
| Placer and dredging | Alluvial gold, tin, mineral sands | Lower capital, environmental sensitivity |
| In-situ recovery | Uranium, some copper | Minimal excavation, hydrogeology dependent |
| Brine extraction | Lithium, potash | Evaporation ponds (slow, water intensive) or direct lithium extraction (emerging, site-specific performance) |
| Artisanal and small-scale mining | Cobalt, gold, tin, tantalum, tungsten | Significant employment, traceability and safety challenges |

#### Mine Lifecycle

```mermaid
flowchart LR
    E["Exploration"] --> S["Scoping or PEA"]
    S --> P["Pre-Feasibility"]
    P --> F["Definitive Feasibility"]
    F --> L["Permitting and Financing"]
    L --> I["Final Investment Decision"]
    I --> K["Construction"]
    K --> R["Ramp-Up"]
    R --> O["Steady-State Operation"]
    O --> C["Closure and Rehabilitation"]
```

Lead times from discovery to first production commonly span a decade or more; IEA analysis has cited an average of roughly 16 years for recent projects. Actual timelines vary widely by jurisdiction and commodity.

#### Mine Economics

The **cutoff grade** is the grade below which material is not worth mining and processing:

$$g_c = \frac{C_{\text{mine}} + C_{\text{proc}} + C_{\text{G\&A}}}{r \cdot (P - S)}$$

where costs are per tonne of ore, $r$ is recovery, $P$ is metal price per tonne, and $S$ is selling cost per tonne of metal.

**Example**

Assume combined mining, processing, and G&A cost of $18 per tonne of ore, copper recovery of 88\%, copper price of $9,500/t, and selling cost of $600/t:

$$g_c = \frac{18}{0.88 \times (9500 - 600)} = \frac{18}{7832} \approx 0.0023$$

The cutoff grade is approximately 0.23% Cu. A price decline or cost rise raises the cutoff, shrinking the economic reserve.

**Key Points**

- Declining ore grades over time increase energy, water, and waste per tonne of metal produced.
- Tailings storage facilities carry long-term liability; the Global Industry Standard on Tailings Management (2020) is the principal industry benchmark.
- Mining equipment (haul trucks, shovels, autonomous systems), explosives, grinding media, and reagents form a significant enabling supply tier.

### Processing, Smelting and Refining (Midstream)

#### Why the Midstream Is the Chokepoint

Concentrating ore into metal requires capital-intensive plants, specialized know-how, environmental permits for acid and sulfur handling, and large power supply. Capacity, once built, tends to cluster, and so does the expertise. A producer that mines an ore in one country frequently ships concentrate or intermediate to a processor in another, which is why the country of *mining* often differs from the country of *refining*.

#### Concentrate Trade and Net Smelter Return

Copper and other concentrates are sold with a smelter's **treatment charge** (TC, per tonne of concentrate) and **refining charge** (RC, per unit of payable metal). Annual benchmark TC/RC levels have historically been negotiated between large miners and smelters; spot TC/RCs are volatile and have been reported at very low or negative levels during periods of concentrate scarcity.

The miner's **net smelter return** for a lot is:

$$\text{NSR} = Q \cdot g \cdot p \cdot P - TC \cdot Q - RC \cdot (Q \cdot g \cdot p) - F - \Pi$$

where $Q$ is dry tonnes of concentrate, $g$ is grade, $p$ is payable rate, $P$ is metal price, $F$ is freight and insurance, and $\Pi$ is penalties (for example, arsenic).

**Example**

```python
LB_PER_TONNE = 2204.62

def concentrate_nsr(dmt, grade, payable_rate, price, tc_per_dmt,
                    rc_cents_per_lb, freight_per_dmt, penalties):
    contained = dmt * grade
    payable = contained * payable_rate
    gross = payable * price
    tc = dmt * tc_per_dmt
    rc = payable * LB_PER_TONNE * rc_cents_per_lb / 100
    freight = dmt * freight_per_dmt
    nsr = gross - tc - rc - freight - penalties
    return contained, payable, gross, tc, rc, freight, nsr

c, p, g, tc, rc, f, nsr = concentrate_nsr(
    dmt=1000, grade=0.28, payable_rate=0.965, price=9500,
    tc_per_dmt=80, rc_cents_per_lb=8.0, freight_per_dmt=60, penalties=4000)

print(f"Contained Cu (t): {c:,.1f}")
print(f"Payable Cu (t): {p:,.1f}")
print(f"Gross payable value (USD): {g:,.0f}")
print(f"Treatment charge (USD): {tc:,.0f}")
print(f"Refining charge (USD): {rc:,.0f}")
print(f"Freight and insurance (USD): {f:,.0f}")
print(f"Penalties (USD): {4000:,.0f}")
print(f"NSR (USD): {nsr:,.0f}")
print(f"NSR per dmt (USD): {nsr/1000:,.0f}")
```

**Output**

```text
Contained Cu (t): 280.0
Payable Cu (t): 270.2
Gross payable value (USD): 2,566,900
Treatment charge (USD): 80,000
Refining charge (USD): 47,655
Freight and insurance (USD): 60,000
Penalties (USD): 4,000
NSR (USD): 2,375,245
NSR per dmt (USD): 2,375
```

All inputs are illustrative and do not represent market benchmarks.

#### Energy and Emissions Intensity (Approximate)

| Product / route | Approximate intensity | Notes |
| --- | --- | --- |
| Primary aluminum | Roughly 13 to 15 MWh of electricity per tonne; roughly 14 to 17 t CO2e per tonne | Strongly dependent on power source |
| Steel, blast furnace route | Roughly 2 t CO2 per tonne of crude steel | Varies by plant and boundary |
| Steel, scrap-based electric arc furnace | Substantially lower than blast furnace | Depends on grid and scrap availability |
| Nickel pig iron from laterite | Among the most carbon-intensive nickel routes | Coal-powered captive generation raises intensity |

These ranges are approximate and vary by source, year, and accounting boundary.

### Downstream: Materials, Components and Demand Drivers

- **Copper**: wire rod, cable, motors, transformers, grids. Battery electric vehicles are commonly cited as using roughly three to four times the copper of an internal combustion vehicle.
- **Battery materials**: IEA analysis indicates an electric car requires about six times the mineral inputs of a conventional car, and an onshore wind plant about nine times the mineral resources of a gas-fired plant per unit of capacity.
- **Permanent magnets**: NdFeB magnets (neodymium, praseodymium, dysprosium, terbium) used in EV traction motors and wind turbine generators.
- **Semiconductors and photonics**: gallium, germanium, high-purity quartz, polysilicon.
- **Defense and aerospace**: tungsten, antimony, titanium, rare earths, gallium, germanium.
- **Steel and aluminum**: construction, automotive, packaging, machinery.

**Key Points**

- Technology substitution (for example, LFP vs NMC cathode chemistries, sodium-ion cells, rare-earth-free motor designs) shifts demand between minerals and can rapidly change criticality.
- Qualification cycles in automotive and aerospace make switching suppliers slow even when alternative material exists.

### Concentration and Criticality Assessment

#### Criticality Framework

Criticality is commonly framed as the product of economic importance and supply risk:

$$C = EI \times SR$$

Supply risk typically combines producer concentration, governance quality of producing countries, import reliance, recycling rate, and substitutability. Methods differ by jurisdiction (for example, USGS, European Commission, Japan, Australia).

#### Herfindahl-Hirschman Index

Concentration at any stage is measured using the HHI:

$$HHI = \sum_{i=1}^{n} s_i^{2}$$

where $s_i$ is the percentage market share of participant $i$. The maximum is 10,000 (monopoly). Antitrust practice has used thresholds roughly in the range of 1,800 to 2,500 to label a market "highly concentrated".

**Example**

```python
def hhi(shares_pct):
    total = sum(shares_pct.values())
    return sum((v * 100 / total) ** 2 for v in shares_pct.values())

mined = {"DRC": 70, "Indonesia": 10, "Russia": 5, "Australia": 5,
         "Philippines": 4, "Canada": 3, "Cuba": 3}
refined = {"China": 75, "Finland": 6, "Belgium": 5, "Canada": 5,
           "Japan": 5, "Norway": 4}

print(f"Mining HHI: {hhi(mined):.0f}")
print(f"Refining HHI: {hhi(refined):.0f}")
```

**Output**

```text
Mining HHI: 5084
Refining HHI: 5752
```

The shares above are illustrative and designed to resemble the *pattern* (high concentration at both mining and refining stages) rather than exact statistics.

#### Approximate Concentration Patterns

Publicly cited figures vary by year and source, so treat these as order-of-magnitude indications:

| Mineral / stage | Pattern |
| --- | --- |
| Cobalt mining | DRC accounts for roughly 70% of global mined supply |
| Cobalt refining | China accounts for roughly three quarters |
| Nickel mining | Indonesia accounts for a majority of recent mined supply |
| Lithium chemical conversion | China accounts for a majority share |
| Rare earth separation and magnet production | China accounts for the large majority of separation and a very high share of sintered magnet output |
| Graphite anode material | China accounts for a very high share (well above 90%) |
| Gallium | China accounts for the large majority of primary production |
| Copper mining | Chile and Peru are the largest producers; DRC has grown rapidly |
| PGMs | South Africa and Russia dominate |

#### Chokepoint Analysis Method

1. Decompose the product into its bill of materials and material composition.
2. For each material, identify the process route and its required intermediates.
3. For each route, list the facilities and firms at each stage and compute stage-level HHI and top-3 share.
4. Flag stages where one country or firm exceeds a chosen threshold (for example, 50% share) or where no qualified alternative exists.
5. Overlay governance, sanctions, logistics, and policy risk on each flagged node.
6. Prioritize mitigation by impact (cost of disruption) and likelihood.

### Trading, Pricing and Commercial Architecture

#### Price Discovery

| Mechanism | Examples |
| --- | --- |
| Exchange-traded benchmarks | LME (copper, aluminum, zinc, lead, nickel, tin), COMEX and CME, Shanghai Futures Exchange, Guangzhou Futures Exchange (lithium carbonate, industrial silicon) |
| Price reporting agencies | Fastmarkets, Benchmark Mineral Intelligence, Argus, S&P Global Platts, SMM |
| Negotiated benchmarks | Annual concentrate TC/RCs, iron ore index-linked contracts |
| Bilateral formula pricing | Index plus premium or discount, used widely for battery chemicals and minor metals |

Thinly traded or opaque markets (rare earths, graphite, cobalt intermediates, minor metals) have fewer transparent benchmarks, so prices can diverge sharply by region and specification.

#### Contract Architecture

| Instrument | Description | Typical use |
| --- | --- | --- |
| Spot sale | One-off transaction at prevailing price | Balancing and opportunistic trade |
| Term contract / long-term agreement | Multi-year volumes with indexed pricing | Securing supply or demand |
| Offtake | Buyer commits to purchase future output, often prepaying or financing | Project financing, strategic security |
| Tolling | Owner of material pays a processor a fee to convert it | Processing without owning the plant |
| Streaming and royalty | Upfront payment for rights to future production or revenue | Mine financing |
| Provisional pricing | Invoice at provisional assay and price, settle after the quotational period | Concentrate sales |

```mermaid
sequenceDiagram
    participant Mine as Mine and Concentrator
    participant Port as Port and Carrier
    participant Smelter as Smelter or Buyer
    participant Lab as Umpire Laboratory
    Mine->>Smelter: Contract with benchmark price, TC and RC, payables, penalties
    Mine->>Port: Ship lot with weight and sampling at load port
    Port->>Smelter: Deliver lot with weight and sampling at discharge
    Mine->>Smelter: Provisional invoice at estimated assay and price
    Smelter->>Mine: Provisional payment, commonly 80 to 90 percent of value
    Smelter->>Lab: Send sample splits if assays are disputed
    Lab-->>Smelter: Umpire assay result
    Smelter->>Mine: Final invoice using agreed assays and quotational period average
```

In battery supply chains, cell and cathode contracts frequently use *pass-through* clauses that index the price of lithium, nickel, and cobalt content, often with a time lag, so raw material price volatility is transmitted to downstream customers.

#### Financing Architecture

Mining projects are financed through combinations of corporate balance sheets, project finance, development finance institutions, export credit agencies, royalty and streaming companies, offtaker prepayments, and state-backed vehicles. Because offtake commitments often underpin lender approval, commercial and financial architecture are tightly coupled.

#### Corporate Operating Models

| Model | Description | Trade-off |
| --- | --- | --- |
| Vertical integration | One group spans mine, processing, and manufacturing | Control and cost advantage; capital intensity and concentrated risk |
| Merchant specialization | Firms focus on one stage and sell to the market | Flexibility; exposure to price and counterparty risk |
| Joint venture | Partners share capital and offtake | Risk sharing; governance complexity |
| Equity-backed offtake | Downstream buyer takes stake in upstream asset | Secures supply; may constrain asset flexibility |
| State champion | State-owned enterprise controls resource development | Policy alignment; commercial inefficiency risk |

Large industry participants include diversified miners (BHP, Rio Tinto, Vale, Anglo American, Glencore, Freeport-McMoRan), state-owned producers (Codelco), battery metal specialists (Albemarle, SQM, Ganfeng, Tianqi), rare earth producers (MP Materials, Lynas, China Northern Rare Earth), and refiners and materials makers (Umicore, Huayou Cobalt, CMOC, Tsingshan).

### Logistics and Physical Distribution

- **Bulk logistics**: iron ore, bauxite, coal, and large-volume concentrates move on capesize and panamax vessels, rail, and dedicated port terminals.
- **Container and specialty logistics**: refined metals, chemicals, and magnets frequently move in containers or drums; some intermediates carry dangerous goods classification.
- **IMSBC Code**: governs solid bulk cargoes; certain nickel ores are classified as liable to liquefy (Group A), and improper moisture control has caused vessel losses.
- **Inland corridors**: landlocked producers depend on multi-modal corridors. Central African copper and cobalt exports use routes through East and Southern African ports, and the Lobito Corridor (Atlantic) is a prominent development effort.
- **Warehousing**: LME-approved warehouses issue warrants that underpin exchange delivery; physical stock location can influence regional premiums.

### Geopolitics, Policy and Risk Architecture

**Time-sensitive note**: Policy measures below reflect publicly reported developments through roughly late 2025. Status changes frequently and should be verified against current official sources before use [Unverified for later periods].

| Instrument | Examples |
| --- | --- |
| Export controls and licensing | China has imposed licensing on gallium and germanium (2023), graphite (2023), antimony (2024), tungsten, tellurium, bismuth, molybdenum, and indium (early 2025), and several medium and heavy rare earths (April 2025); further expansion was announced in October 2025 and then partially suspended under a US-China arrangement |
| Export bans and quotas | Indonesia's ban on raw nickel ore exports to force domestic processing; DRC's 2025 cobalt export suspension followed by a quota regime; Zimbabwe's restrictions on raw lithium exports |
| Trade measures | US tariffs on semi-finished copper products introduced in 2025; Section 232 investigation into processed critical minerals |
| Sanctions | LME and CME bans on newly produced Russian-origin aluminum, copper, and nickel (from April 2024) |
| Industrial policy | EU Critical Raw Materials Act, US tax credits with foreign entity of concern restrictions, Defense Production Act funding, government equity stakes and price floors (for example, the 2025 US Department of Defense arrangement with MP Materials) |
| Strategic stockpiles | US National Defense Stockpile, Japan's JOGMEC, South Korea's KOMIR, China's national reserve system |
| Multilateral initiatives | Minerals Security Partnership, G7 critical minerals work, bilateral critical mineral agreements |

**EU Critical Raw Materials Act benchmarks for 2030**: at least 10% of annual consumption from EU extraction, at least 40% from EU processing, at least 25% from recycling, and no more than 65% of any strategic raw material from a single third country at any relevant stage.

#### Risk Register

| Risk category | Examples | Typical mitigations |
| --- | --- | --- |
| Geological | Lower than modeled grades, ore variability | Conservative reserve estimates, infill drilling |
| Operational | Tailings failure, power outage, strikes, water shortage | Redundancy, closure planning, community agreements |
| Geopolitical | Export controls, nationalization, sanctions, civil unrest | Diversification, political risk insurance, stockpiles |
| Price | Boom-bust commodity cycles | Hedging, price floors, offtake indexation |
| Concentration | Single-country refining dependence | Dual sourcing, new processing capacity, recycling |
| Logistics | Port congestion, corridor closure, vessel loss | Alternate routes, buffer stock |
| ESG and legal | Forced or child labor, environmental harm, conflict financing | Due diligence, audits, traceability |

### Due Diligence, Traceability and ESG

#### Frameworks and Standards

| Framework | Scope |
| --- | --- |
| OECD Due Diligence Guidance for Responsible Supply Chains of Minerals from Conflict-Affected and High-Risk Areas | Five-step risk-based framework (management systems, risk identification, risk response, third-party audit, public reporting) |
| US Dodd-Frank Section 1502 and EU Conflict Minerals Regulation | Disclosure and due diligence obligations for tin, tantalum, tungsten, and gold (3TG) |
| Responsible Minerals Initiative (RMAP) | Audits of smelters and refiners for 3TG and expanding commodities |
| LBMA Responsible Gold Guidance | Refiner standard for gold |
| IRMA, ICMM, Towards Sustainable Mining | Mine-site performance standards |
| Aluminium Stewardship Initiative, ResponsibleSteel | Sector standards for aluminum and steel |
| EU Battery Regulation | Battery due diligence, carbon footprint, recycled content, and digital battery passport (phased obligations; verify current dates) |
| EU Corporate Sustainability Due Diligence Directive | Corporate human rights and environmental due diligence (scope and timing subject to ongoing revision) |

#### The Smelter and Refiner as Audit Chokepoint

Because the number of smelters and refiners is far smaller than the number of mines or downstream manufacturers, auditing these facilities provides the most leverage for responsible sourcing schemes. A downstream company typically verifies that its smelters and refiners are conformant rather than tracing every mine directly.

#### Chain-of-Custody Models

| Model | Description | Use case |
| --- | --- | --- |
| Identity preserved | Material tracked from a single origin, never mixed | High-assurance premium products |
| Segregation | Compliant material kept separate from non-compliant | Certified streams |
| Mass balance | Inputs and outputs reconciled in volume over a period, mixing allowed | Most industrial processing |
| Book and claim | Credits traded separately from physical material | Attributes such as green energy |

#### Technology for Traceability

- Lot and batch identifiers linked through each transformation step.
- Assay and weight certificates attached to each lot.
- Digital product passports and shared registries.
- Analytical origin fingerprinting (geochemical or isotopic) to verify claims independently, used for example in tantalum and gold studies.
- Distributed ledgers or shared databases where multiple parties need tamper-evident records.

**Key Points**

- Blending at smelters and refiners breaks physical traceability; mass balance and documentary evidence substitute for it.
- Artisanal and small-scale mining requires formalization programs, not just exclusion; blanket avoidance can harm livelihoods and push material into informal channels.

### Data Architecture for Tiered Traceability

A minimal relational model tracks facilities, lots, and lot-to-lot transformations.

**Example**

```sql
CREATE TABLE facility (
  facility_id TEXT PRIMARY KEY,
  name        TEXT NOT NULL,
  type        TEXT NOT NULL,   -- MINE, CONCENTRATOR, SMELTER, REFINERY, CAM_PLANT, CELL_PLANT
  country     TEXT NOT NULL
);

CREATE TABLE lot (
  lot_id      TEXT PRIMARY KEY,
  facility_id TEXT NOT NULL REFERENCES facility(facility_id),
  material    TEXT NOT NULL,
  mass_kg     NUMERIC NOT NULL,
  assay_json  TEXT,            -- grades, moisture, impurities
  produced_at TIMESTAMP NOT NULL
);

CREATE TABLE lot_input (
  output_lot_id TEXT NOT NULL REFERENCES lot(lot_id),
  input_lot_id  TEXT NOT NULL REFERENCES lot(lot_id),
  mass_kg       NUMERIC NOT NULL,
  PRIMARY KEY (output_lot_id, input_lot_id)
);

-- PostgreSQL: trace a finished lot back through tiers with mass-weighted shares
WITH RECURSIVE trace AS (
  SELECT l.lot_id, l.facility_id, 0 AS depth, 1.0::numeric AS share
  FROM lot l
  WHERE l.lot_id = 'CELL-2026-000123'
  UNION ALL
  SELECT li.input_lot_id, l2.facility_id, t.depth + 1,
         t.share * li.mass_kg /
           NULLIF((SELECT SUM(mass_kg) FROM lot_input x
                   WHERE x.output_lot_id = li.output_lot_id), 0)
  FROM trace t
  JOIN lot_input li ON li.output_lot_id = t.lot_id
  JOIN lot l2       ON l2.lot_id = li.input_lot_id
)
SELECT f.type, f.name, f.country, t.depth,
       ROUND(SUM(t.share), 4) AS contribution
FROM trace t
JOIN facility f ON f.facility_id = t.facility_id
GROUP BY f.type, f.name, f.country, t.depth
ORDER BY t.depth, contribution DESC;
```

**Output** (illustrative, hypothetical data)

| type | name | country | depth | contribution |
| --- | --- | --- | --- | --- |
| CELL_PLANT | Cell Plant A | Hungary | 0 | 1.0000 |
| CAM_PLANT | Cathode Plant B | South Korea | 1 | 1.0000 |
| REFINERY | Refinery C | China | 2 | 0.7000 |
| REFINERY | Refinery D | Finland | 2 | 0.3000 |
| CONCENTRATOR | Intermediate Plant E | Indonesia | 3 | 0.7000 |
| MINE | Mine F | DRC | 3 | 0.3000 |

**Key Points**

- This mass-weighted attribution is a simplification; yield losses, co-product allocation, and blended inputs mean share by mass is not identical to share by contained metal or by economic value.
- Real implementations add timestamps, certificates, versioned assays, and access controls so that commercially sensitive supplier relationships are not exposed unnecessarily.

#### Traceability Maturity Levels (Conceptual Framework)

| Level | Visibility | Description |
| --- | --- | --- |
| 1 | Contract counterparty | Names of direct suppliers only |
| 2 | Facility | Smelters, refiners, and processors identified |
| 3 | Lot or batch | Material genealogy through each transformation |
| 4 | Mine of origin | Verified source mines or brine operations |
| 5 | Site-level performance | Origin plus environmental and social data per mine |

This is a descriptive framework for planning rather than a formal standard.

### Resilience Strategies and Design Patterns

| Strategy | Mechanism | Trade-offs |
| --- | --- | --- |
| Diversified sourcing | Qualify multiple origins and processors | Qualification cost, possible price premium |
| Strategic and commercial stockpiles | Buffer inventory held by states or firms | Carrying cost, rotation and quality management |
| Recycling and urban mining | Recover metals from scrap, black mass, end-of-life products | Collection logistics, volatile scrap and black mass economics |
| Substitution and thrifting | Redesign products to reduce or replace critical inputs | R&D cost, performance trade-offs |
| Long-term offtakes and equity stakes | Secure supply upstream | Capital commitment, asset risk |
| Price floors and contracts for difference | Stabilize revenue for new, non-incumbent producers | Fiscal cost, market distortion |
| Domestic and allied processing | Build midstream capacity outside concentrated hubs | Higher cost, permitting delays, skills shortage |
| Digital visibility | N-tier mapping and monitoring | Data sharing friction, cost |

Recycled supply already contributes meaningfully to some metals (roughly a third of copper and aluminum consumption is often cited, and electric arc furnaces account for a substantial share of steel output), whereas secondary supply of many minor metals and rare earths remains small.

### Common Pitfalls

- Confusing contained, payable, and refined metal when reconciling volumes.
- Assuming the country that mines a metal also refines it.
- Treating mine-level reserves as guaranteed production, ignoring permitting, grade, and recovery uncertainty.
- Ignoring by-product dependency when forecasting minor metal supply.
- Relying on single-source price assessments for opaque markets.
- Treating physical blending at a smelter as if traceability to mine were intact.
- Underestimating logistics lead times and corridor dependence for landlocked producers.
- Mixing unit conventions (LCE vs lithium content, $\text{Li}_2\text{O}$ vs spodumene tonnage, wet vs dry tonnes).

### Key Performance Indicators

| KPI | Purpose |
| --- | --- |
| Stage-level HHI and top-3 share | Concentration risk |
| Import reliance ratio | National or firm dependence |
| Share of spend traced to facility or mine level | Visibility maturity |
| Recycled content share | Circularity |
| Days of inventory cover | Buffer adequacy |
| Supplier qualification lead time | Switching agility |
| Share of volume under indexed long-term contracts | Price risk exposure |
| Smelter and refiner audit conformance rate | Responsible sourcing assurance |

**Conclusion**

Mining, metals, and critical minerals form a deep, multi-tier network in which geology determines where resources exist, metallurgy and capital determine where they are processed, and policy increasingly determines where they can legally and economically move. Effective architecture combines three capabilities: quantitative mapping of tiers and chokepoints (HHI, process-route analysis, lot-level genealogy), commercial structures that align incentives across tiers (indexed offtakes, tolling, financing), and resilience mechanisms (diversification, stockpiling, recycling, substitution). Because policy and market data change rapidly, any specific quantitative or regulatory claim should be refreshed against current authoritative sources before operational use.

**Related Topics**

- Battery supply chain architecture (cell, cathode, anode, and precursor tiers)
- Rare earth separation and magnet manufacturing networks
- Steel and aluminum decarbonization pathways (hydrogen DRI, inert anode smelting)
- Conflict minerals due diligence and OECD five-step implementation
- Commodity hedging, LME warrants, and physical-financial trade structures
- Strategic stockpile design and critical mineral reserve policy
- Recycling and black mass economics
- Digital product passport and battery passport data models
- Mining project finance, royalties, and streaming agreements
- Tailings governance and mine closure planning
- Ocean and deep-sea mineral prospects and governance
- Logistics corridors for landlocked mineral exporters