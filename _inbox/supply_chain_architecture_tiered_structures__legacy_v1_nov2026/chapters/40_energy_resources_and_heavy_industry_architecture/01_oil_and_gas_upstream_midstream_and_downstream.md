## Oil and Gas Upstream, Midstream and Downstream


The oil and gas value chain is conventionally split into three segments: **upstream** (finding and producing hydrocarbons), **midstream** (gathering, processing, transporting and storing them), and **downstream** (refining, petrochemical conversion, distribution and marketing). Each segment has its own capital intensity, contract structures, price exposure, supplier tiers and risk profile. This reference covers each segment's physical flows, commercial structures, supplier tiering, data architecture and resilience considerations.

**Key Points**

- Upstream is exploration and production (E&P). It has the highest geological and price risk and the longest supply chain lead times for offshore megaprojects.
- Midstream is the logistics backbone, typically monetized through fee-based, capacity-reservation contracts (ship-or-pay, take-or-pay).
- Downstream converts crude into specification-grade products, and its margins depend on the spread between product and crude prices (crack spreads).
- Supplier tiers (operators, prime contractors, equipment OEMs, component makers, raw materials) cut across all three segments.
- Integrated majors operate all three segments. Many firms specialize in one.

---

### Fundamentals and Unit Conventions

| Quantity | Convention |
| --- | --- |
| 1 barrel (bbl) | 42 US gallons, approximately 158.987 L |
| Barrel of oil equivalent (boe) | Gas converted at 6 Mcf per boe (an energy-equivalence convention, not a price equivalence) |
| MMBtu | One million British thermal units, about 1.055 GJ |
| LNG mass to energy | Roughly 52 MMBtu per tonne (varies with composition) |
| LNG volume reduction | About 600:1 gas-to-liquid at roughly −162 °C |
| Bcf | Billion cubic feet of gas |

Crude quality is characterized by density (API gravity) and sulfur content:

$$^\circ\text{API} = \frac{141.5}{SG_{60^\circ F}} - 131.5$$

- **Light** crude has high API (roughly above 31), and **heavy** crude has low API (below roughly 22).
- **Sweet** crude has low sulfur (below about 0.5% by weight), and **sour** crude has higher sulfur (above about 1%).

| Crude (approximate, varies over time) | API | Sulfur | Character |
| --- | --- | --- | --- |
| Brent blend | ~38 | ~0.4% | Light, sweet |
| WTI | ~39–40 | ~0.2–0.3% | Light, sweet |
| Arab Light | ~33 | ~1.8% | Medium, sour |
| Dubai | ~31 | ~2% | Medium, sour |
| Maya | ~22 | ~3.3% | Heavy, sour |

Barrel-equivalent conversion for reserves:

$$boe = Q_{oil} + \frac{Q_{gas,\,Mcf}}{6}$$



---

### Value Chain Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 440" width="960" height="440" role="img" aria-labelledby="vc-title">
<title id="vc-title">Oil and Gas Value Chain (svg_diagram)</title>
<rect x="0" y="0" width="960" height="440" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">Oil and Gas Value Chain: Upstream, Midstream, Downstream (svg_diagram)</text>
<rect x="20" y="50" width="280" height="270" rx="10" fill="#fde9d0" stroke="#c2410c" stroke-width="2" />
<text x="36" y="80" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">UPSTREAM (E&amp;P)</text>
<text x="36" y="110" font-family="Arial, sans-serif" font-size="13" fill="#111827">Exploration and seismic</text>
<text x="36" y="134" font-family="Arial, sans-serif" font-size="13" fill="#111827">Appraisal, FEED, FID</text>
<text x="36" y="158" font-family="Arial, sans-serif" font-size="13" fill="#111827">Drilling and completion</text>
<text x="36" y="182" font-family="Arial, sans-serif" font-size="13" fill="#111827">Production and artificial lift</text>
<text x="36" y="206" font-family="Arial, sans-serif" font-size="13" fill="#111827">Decommissioning</text>
<text x="36" y="248" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Output:</text>
<text x="36" y="268" font-family="Arial, sans-serif" font-size="13" fill="#111827">Crude, condensate, raw gas</text>
<rect x="340" y="50" width="280" height="270" rx="10" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="356" y="80" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">MIDSTREAM</text>
<text x="356" y="110" font-family="Arial, sans-serif" font-size="13" fill="#111827">Gathering systems</text>
<text x="356" y="134" font-family="Arial, sans-serif" font-size="13" fill="#111827">Gas processing, NGL fractionation</text>
<text x="356" y="158" font-family="Arial, sans-serif" font-size="13" fill="#111827">Pipelines, rail, trucks, tankers</text>
<text x="356" y="182" font-family="Arial, sans-serif" font-size="13" fill="#111827">LNG liquefaction and regasification</text>
<text x="356" y="206" font-family="Arial, sans-serif" font-size="13" fill="#111827">Storage and terminals</text>
<text x="356" y="248" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Output:</text>
<text x="356" y="268" font-family="Arial, sans-serif" font-size="13" fill="#111827">Custody-transferred crude, gas, NGLs, LNG</text>
<rect x="660" y="50" width="280" height="270" rx="10" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="676" y="80" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">DOWNSTREAM</text>
<text x="676" y="110" font-family="Arial, sans-serif" font-size="13" fill="#111827">Crude distillation and conversion</text>
<text x="676" y="134" font-family="Arial, sans-serif" font-size="13" fill="#111827">Treating and product blending</text>
<text x="676" y="158" font-family="Arial, sans-serif" font-size="13" fill="#111827">Petrochemical integration</text>
<text x="676" y="182" font-family="Arial, sans-serif" font-size="13" fill="#111827">Product terminals and distribution</text>
<text x="676" y="206" font-family="Arial, sans-serif" font-size="13" fill="#111827">Wholesale and retail marketing</text>
<text x="676" y="248" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Output:</text>
<text x="676" y="268" font-family="Arial, sans-serif" font-size="13" fill="#111827">Fuels, lubricants, asphalt, petchem feed</text>
<line x1="300" y1="185" x2="338" y2="185" stroke="#374151" stroke-width="3" marker-end="url(#arrow)" />
<line x1="620" y1="185" x2="658" y2="185" stroke="#374151" stroke-width="3" marker-end="url(#arrow)" />
<rect x="20" y="340" width="920" height="80" rx="10" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="480" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Cross-segment enablers</text>
<text x="480" y="394" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">Oilfield services, EPC contractors, equipment OEMs, shipping, trading and ETRM, regulators, financiers</text>
</svg>

### Molecule Flow and Custody Transfer

Hydrocarbons change ownership and measurement basis at defined custody transfer points. Metering accuracy at these points drives revenue allocation and royalty calculations.

```mermaid
flowchart LR
    W["Wellhead"] --> S["Field separation"]
    S -->|"Crude and condensate"| G1["Crude gathering"]
    S -->|"Associated gas"| G2["Gas gathering"]
    G1 --> CT1{{"Custody transfer: LACT unit"}}
    CT1 --> TP["Trunk pipeline or tanker"]
    TP --> R["Refinery"]
    G2 --> GP["Gas processing plant"]
    GP -->|"Residue gas"| GT["Transmission pipeline"]
    GP -->|"NGL mix"| FR["Fractionation"]
    GP -->|"Export gas"| LQ["LNG liquefaction"]
    FR --> PC["Petrochemical crackers"]
    GT --> PW["Power, utilities, industry"]
    LQ --> SH["LNG carrier"]
    SH --> RG["Regasification terminal"]
    RG --> GT
    R --> PR["Gasoline, diesel, jet, asphalt"]
    PR --> TM["Product terminals"]
    TM --> RT["Wholesale and retail"]
```

---

### Tiered Supply Structure

The oil and gas supply base is organized in tiers radiating out from the **operator**, the party that holds the license and bears the capital and technical risk.

```mermaid
flowchart TD
    A["Tier 0: Resource owners and operators<br/>NOCs, IOCs, independents"] --> B["Tier 1: Prime contractors<br/>Drilling, EPC and EPCI, FPSO lessors, shipping, pipeline construction"]
    B --> C["Tier 2: Equipment OEMs and specialty services<br/>BOPs, subsea trees, compressors, valves, directional drilling"]
    C --> D["Tier 3: Component and sub-assembly makers<br/>Forgings, castings, seals, instrumentation, bearings"]
    D --> E["Tier 4: Raw materials<br/>Steel, corrosion-resistant alloys, barite, proppant sand, chemicals"]
```

| Tier | Role | Typical examples (illustrative) | Key supply chain concerns |
| --- | --- | --- | --- |
| Tier 0 | Owns the resource or license, funds the project, defines specifications | National oil companies, international oil companies, independent E&Ps, midstream and refining operators | Capital allocation, contract strategy, local content rules, HSE accountability |
| Tier 1 | Delivers integrated scopes: drilling rigs, EPC/EPCI projects, floating production units, shipping | Drilling contractors, major oilfield service companies, FPSO lessors, LNG shipowners | Day rates, schedule risk, yard and vessel availability, liability allocation |
| Tier 2 | Manufactures engineered equipment or provides specialized services | Blowout preventers, subsea trees, compressors, pumps, valves, mud logging, wireline | Long lead times, qualification, aftermarket and spares, intellectual property |
| Tier 3 | Supplies forged, cast or machined components and sub-assemblies | Forgings, castings, elastomers and seals, sensors, bearings | Material traceability, capacity constraints, quality escapes |
| Tier 4 | Supplies base materials | Steel plate and billets, nickel and chrome alloys, barite, bentonite, frac sand, polymers | Commodity price pass-through, mine and mill concentration, logistics |

#### Contracting Models

| Model | Description | Risk allocation |
| --- | --- | --- |
| Master Service Agreement (MSA) with call-offs | Framework terms with work released by purchase order or work order | Operator retains scope risk, contractor bears performance within scope |
| Day-rate | Fixed daily fee for a rig or vessel regardless of progress | Operator bears time risk |
| Lump-sum turnkey (LSTK) | Fixed price for a defined scope | Contractor bears cost and schedule risk |
| Reimbursable / cost-plus | Costs plus fee | Operator bears cost risk |
| EPC / EPCI | Engineering, procurement, construction (and installation) under one contract | Single-point accountability to Tier 1, with exposure to Tier 2–4 delays |
| Alliance / integrated delivery | Shared incentives against target cost | Pain-gain sharing |

**Key Points**

- Operators carry the highest regulatory and reputational exposure, yet rarely manufacture anything. Their supply chain performance depends on Tier 1–4 visibility.
- Tier 2 and Tier 3 opacity is a common failure source. Material certificates, positive material identification (PMI) and third-party inspection are the standard controls.
- Lead times for engineered equipment such as subsea trees and large compressors can span many months to over two years [Inference: varies by vendor backlog and market cycle].

---

### Upstream Segment

#### Lifecycle Stages

| Stage | Activities | Supply chain footprint |
| --- | --- | --- |
| Exploration | Seismic acquisition and processing, exploratory drilling | Seismic vessels or crews, drilling rigs, data licenses |
| Appraisal | Delineation wells, reservoir studies | Rigs, well testing services, laboratory analysis |
| Concept select and FEED | Front-end engineering and design, development concept (tie-back, FPSO, platform, onshore) | Engineering firms, early vendor engagement |
| Final investment decision (FID) | Capital commitment | Long-lead item orders (subsea trees, FPSO hull, turbines) |
| Development | Drilling, completions, facilities construction and installation | Rigs, OCTG, wellheads, SURF (subsea, umbilicals, risers, flowlines), heavy-lift vessels |
| Production | Operation, workovers, artificial lift, enhanced recovery | Spares, chemicals, intervention services, logistics (supply boats, helicopters) |
| Decommissioning | Plugging and abandonment, removal, site restoration | Heavy-lift, P&A services, waste handling |

#### Fiscal and Commercial Regimes

| Regime | Mechanism |
| --- | --- |
| Concession (royalty and tax) | Company holds title to produced hydrocarbons, pays royalties and taxes |
| Production sharing contract (PSC) | State owns resource, contractor recovers costs from "cost oil" and shares "profit oil" |
| Service contract | Contractor paid a fee, with or without risk |
| Joint venture under a Joint Operating Agreement (JOA) | Partners share costs and production by working interest, with a designated operator |

**Example**

Simplified PSC calculation (royalties and income taxes ignored):

- Gross revenue: $1,000M
- Cost recovery cap: 60% of revenue, so a maximum of $600M cost oil
- Recoverable costs: $450M, so cost oil is $450M
- Profit oil: $1,000M − $450M = $550M
- Split: government 60% ($330M), contractor 40\% ($220M)
- Contractor total take: $450M + $220M = $670M

Actual terms vary by jurisdiction and contract.

#### Reserves and Resources Classification

Under the SPE Petroleum Resources Management System (PRMS), volumes are classified by commerciality and certainty:

- **Reserves:** commercially recoverable volumes, reported as 1P (proved), 2P (proved plus probable) and 3P (proved plus probable plus possible).
- **Contingent resources:** discovered but not yet commercial.
- **Prospective resources:** undiscovered, estimated from geological evidence.

Reserve estimates drive financing, borrowing-base redeterminations and procurement timing.

#### Production Decline Modeling

Well and field rates decline over time. Arps decline curves are standard empirical models.

Exponential decline:

$$q(t) = q_i e^{-D t}$$

Hyperbolic decline:

$$q(t) = \frac{q_i}{(1 + b D_i t)^{1/b}}$$

Here $q_i$ is the initial rate, $D$ or $D_i$ is the nominal decline rate, and $b$ is the hyperbolic exponent ($0 < b < 1$ typical for conventional wells, with unconventional wells often fit with higher or transitional values). For exponential decline, cumulative production to rate $q$ is:

$$N_p = \frac{q_i - q}{D}$$

Rate and time units must be consistent (for example, bbl per day with decline per year requires a day-to-year conversion).

Decline behavior drives supply chain demand for replacement drilling. Shale operators must continuously drill and complete wells to hold output flat, whereas offshore fields decline more slowly but require major capital steps.

#### Offshore Long-Cycle Versus Shale Short-Cycle Supply Chains

| Dimension | Offshore / deepwater | Onshore unconventional (shale) |
| --- | --- | --- |
| Cycle time from FID to first production | Multi-year | Months |
| Capital per project | Very large | Small per well, large in aggregate |
| Supplier pattern | Few Tier 1 and Tier 2 suppliers, engineered-to-order equipment | Many service companies, standardized consumables |
| Critical logistics | Heavy-lift vessels, yards, installation windows | Frac sand, water, pad-to-pad crew mobility, trucking |
| Flexibility | Low once committed | High, can be flexed with prices |
| Typical procurement | Frame agreements, long-lead pre-orders | Spot and short-term pricing, call-offs |

#### Upstream Procurement Categories

- **Rigs and drilling services:** drilling contractors, directional drilling, cementing, mud, mud logging.
- **Tubulars:** OCTG (oil country tubular goods: casing, tubing) and line pipe. Material and sour-service requirements often follow API and NACE MR0175 / ISO 15156.
- **Wellheads and trees:** surface and subsea.
- **Facilities:** topsides modules, FPSO hulls and turrets, compression, separation, power generation.
- **SURF:** flexible and rigid pipes, umbilicals, subsea control systems.
- **Marine logistics:** platform supply vessels, crew boats, helicopters.
- **Chemicals:** drilling fluids, corrosion and scale inhibitors, demulsifiers.

**Key Points**

- Upstream cash flow is the most exposed to benchmark crude and gas prices, and cost inflation tends to follow price recoveries after a lag.
- Well-level and field-level technical risk (geology, reservoir performance) cannot be hedged away by commercial contracts.
- Flaring and venting of associated gas link upstream operations directly to midstream gathering and processing capacity.

---

### Midstream Segment

Midstream moves and conditions hydrocarbons between production and demand centers.

#### Gathering and Processing

- **Gathering systems** collect production from many wells via small-diameter lines to a central point.
- **Gas processing** removes water (dehydration), acid gases (sweetening of H₂S and CO₂), and heavier hydrocarbons, producing pipeline-spec **residue gas** and a liquids stream (**NGLs**).
- **Fractionation** separates NGLs into ethane, propane, normal butane, isobutane and natural gasoline (pentanes plus).

NGL products feed petrochemical crackers (ethane), heating and autogas (propane) and gasoline blending (butanes, natural gasoline).

#### Transportation Modes

| Mode | Strengths | Constraints |
| --- | --- | --- |
| Pipeline | Lowest unit cost at scale, continuous | High fixed cost, fixed routes, long permitting |
| Tanker (crude and product) | Global reach, flexible destinations | Port capacity, chartering rates, chokepoints |
| LNG carrier | Monetizes stranded gas, intercontinental | Capital intensive trains and ships, boil-off |
| Rail | Flexible, can reach areas without pipelines | Higher unit cost, safety exposure for volatile crude |
| Truck | Last-mile and small volumes | Highest unit cost, driver and road limits |
| Barge | Inland waterways | Seasonal water levels, weather |

#### Pipeline Mechanics and Batching

Liquid pipeline pressure drop follows the Darcy–Weisbach relation:

$$\Delta P = f \frac{L}{D} \frac{\rho v^2}{2}$$

where $f$ is the friction factor, $L$ the length, $D$ the internal diameter, $\rho$ the density and $v$ the velocity. Gas pipelines use compressible-flow correlations, with the exact choice depending on the operator's design standards.

Refined product pipelines commonly ship different grades in sequence (**batching**). The interface between batches creates **transmix**, which must be reprocessed or downgraded. Scheduling therefore sequences grades to minimize interfaces.

#### Custody Transfer and Measurement

- Crude custody transfer commonly uses LACT (Lease Automatic Custody Transfer) units with meter proving.
- Gas uses orifice, ultrasonic or Coriolis meters with chromatography for energy content.
- Measurement standards follow frameworks such as the API Manual of Petroleum Measurement Standards (MPMS).
- Allocation systems apportion commingled stream volumes back to individual producers.

#### Storage and Hubs

Storage buffers supply and demand and enables time arbitrage. Major physical pricing hubs include Cushing (Oklahoma) for WTI and Henry Hub (Louisiana) for US natural gas. Under the cost-of-carry framework, the forward price is bounded by:

$$F_{0,T} \le S_0 e^{(r+u)T}$$

where $S_0$ is the spot price, $r$ the financing rate and $u$ the storage cost rate. When forward prices exceed this bound, a trader can buy spot, store, and sell forward (contango arbitrage), which is limited by available tank capacity.

#### LNG Chain

1. **Upstream gas supply** to a liquefaction plant.
2. **Pretreatment** (acid gas, water, mercury removal).
3. **Liquefaction** into trains, cooling to about −162 °C.
4. **Storage and loading** at the export terminal.
5. **Shipping** by LNG carriers (boil-off gas is managed or used as fuel).
6. **Regasification** at import terminals (onshore or floating, FSRU).
7. **Gas grid delivery.**

Contracts have historically been long-term (often 15–25 years) with oil-indexed pricing, where price is a slope multiplied by a crude benchmark plus a constant. Spot and hub-indexed cargoes (such as JKM or TTF linked) are now a growing part of the market. Slopes and structures are contract-specific.

#### Commercial Structures

| Arrangement | Mechanism |
| --- | --- |
| Ship-or-pay | Shipper pays for a committed capacity whether used or not |
| Take-or-pay | Buyer pays for a minimum quantity even if not taken, typically with make-up rights |
| Regulated tariff | Rates set or approved by a regulator (for example, FERC oversight of US interstate pipelines) |
| Fee-based gathering and processing | Per-unit fee, sometimes with minimum volume commitments or acreage dedication |
| Percent-of-proceeds / keep-whole | Processor shares NGL value or is made whole for energy content |

Ship-or-pay revenue:

$$R = T \cdot \max(Q_{act},\,Q_{min})$$

where $T$ is the tariff, $Q_{act}$ the actual volume and $Q_{min}$ the contracted minimum.

In North America, gas pipeline capacity is released through scheduled **nominations** in standardized cycles (such as those defined by NAESB standards), where shippers state their intended volumes and the pipeline confirms them.

**Key Points**

- Midstream returns depend heavily on contracted volume commitments, which reduce direct commodity exposure but create counterparty credit and volume-ramp risk.
- Infrastructure is location-specific. A bottleneck in a single pipeline, plant or terminal can strand upstream production or starve downstream demand.
- Pipeline and plant construction depends on Tier 2–4 inputs such as line pipe, compressors, valves and large-diameter steel plate.

---

### Downstream Segment

#### Refining Process Units

| Unit | Function | Main products or role |
| --- | --- | --- |
| Crude distillation unit (CDU) | Atmospheric fractionation by boiling range | Naphtha, kerosene/jet, diesel, atmospheric residue |
| Vacuum distillation unit (VDU) | Distills atmospheric residue under vacuum | Vacuum gas oil, vacuum residue |
| Catalytic reformer | Converts naphtha to high-octane reformate | Gasoline blendstock, hydrogen |
| Fluid catalytic cracker (FCC) | Cracks gas oil into lighter products | Gasoline, LPG olefins, light cycle oil |
| Hydrocracker | Hydrogen-assisted cracking | Diesel, jet, naphtha |
| Hydrotreaters | Remove sulfur and nitrogen | Ultra-low-sulfur fuels |
| Coker | Thermally converts heavy residue | Light products, petroleum coke |
| Alkylation / isomerization | Produces high-octane blendstocks | Alkylate, isomerate |
| Sulfur recovery | Converts H₂S to elemental sulfur | Environmental compliance, sulfur |

#### Yields and Complexity

Refinery configuration determines which crudes can be processed and the resulting product slate. The Nelson Complexity Index (NCI) summarizes conversion capability:

$$NCI = \sum_k \frac{C_k}{C_{CDU}} f_k$$

where $C_k$ is the capacity of unit $k$, $C_{CDU}$ the crude distillation capacity and $f_k$ the unit's complexity factor. Simple topping refineries score close to 1, whereas deep-conversion refineries score substantially higher. Values vary by source and methodology.

Representative product slates from a complex refinery are illustrative only [Inference: actual yields depend on crude slate, unit configuration and operating mode]:

| Product group | Approximate yield range (volume % of crude) |
| --- | --- |
| Gasoline | 40–48% |
| Diesel / distillate | 25–32% |
| Jet / kerosene | 8–12% |
| LPG and other | 5–10% |
| Heavy products (fuel oil, asphalt, coke) | Remainder, lower in deep-conversion plants |

Total volume can exceed 100% of crude input because cracking and hydrotreating increase volume ("processing gain").

#### Crack Spreads

The refining margin proxy is the difference between product and crude prices. The standard 3-2-1 crack spread assumes 3 barrels of crude yield 2 barrels of gasoline and 1 barrel of distillate:

$$\text{Crack}_{3\text{-}2\text{-}1} = \frac{2P_{gasoline} + P_{diesel}}{3} - P_{crude}$$

Prices are in USD per barrel. It is a proxy, because actual refinery margins depend on feedstock cost, yields, energy cost, operating cost and product mix.

#### Refinery Planning as Linear Programming

Refiners select crude slates and operating modes using linear programming:

$$\max \; \sum_j p_j y_j - \sum_i c_i x_i - OPEX$$

subject to yield balances, unit capacity limits and quality specifications:

$$y_j = \sum_i a_{ij} x_i, \qquad \sum_i u_{ik} x_i \le C_k, \qquad \text{spec}_m(y) \in [L_m, U_m]$$

Here $x_i$ are crude purchases, $y_j$ are product volumes, $a_{ij}$ are assay-derived yields, $u_{ik}$ is the load on unit $k$ and $C_k$ its capacity. Inputs are updated as crude prices, differentials and product prices move.

#### Petrochemicals and Integration

Refineries and gas processors feed crackers and aromatics plants. Ethane and naphtha crack to ethylene and propylene, which are the building blocks for polyethylene, polypropylene and many other plastics and chemicals. Integrated refinery-petrochemical complexes capture value across the chain and shift margins when fuel demand is weaker than chemical demand.

#### Distribution and Marketing

- **Terminals** receive product by pipeline, barge, rail or ship and load trucks at the **rack**, where wholesale prices are posted.
- **Wholesale** supplies independent dealers, industrial and commercial users, airlines and utilities.
- **Retail** fuel stations earn margin from fuel and convenience sales, with fuel margins typically thin.
- **Product specifications** (sulfur content, octane, vapor pressure, biofuel blending) differ by region and season, and drive grade segregation and logistics.

**Key Points**

- Downstream margins are cyclical and depend on spreads rather than absolute price levels.
- Crude flexibility (the ability to process cheaper, heavier or more sour grades) is a major economic lever for complex refineries.
- Product quality specifications and seasonal grade changes impose logistics and inventory constraints.

---

### Pricing, Benchmarks and Netbacks

| Commodity | Common benchmarks |
| --- | --- |
| Crude oil | Brent (Dated Brent), WTI (Cushing), Dubai/Oman |
| Natural gas | Henry Hub (US), TTF (Europe), NBP (UK), JKM (Asia LNG) |
| Refined products | Regional wholesale and futures contracts (gasoline, ULSD, jet, fuel oil) |

Physical crude is sold at a **differential** to a benchmark reflecting quality and location. The **netback** to a producer or shipper is:

$$NB = P_{ref} + \Delta_{quality} - C_{gather} - C_{proc} - C_{transport} - C_{fees}$$

**Example**

A cargo prices at a benchmark of $78/bbl with a quality differential of −$3/bbl, a pipeline tariff of $4/bbl and terminal fees of $1/bbl. The netback is $78 − $3 − $4 − $1 = $70/bbl.

---

### Segment Comparison

| Attribute | Upstream | Midstream | Downstream |
| --- | --- | --- | --- |
| Primary value driver | Reserves, production volumes, price | Throughput and contracted capacity | Product-crude spreads, utilization, mix |
| Commodity price exposure | High, direct | Low to moderate, depends on contract type | Moderate, via spreads and inventory |
| Capital profile | Lumpy, geological risk | Long-life, fixed assets | Large plants, continuous reinvestment |
| Revenue model | Production sales | Fees, tariffs, minimum volume commitments | Product margins, retail and fuel marketing |
| Cyclicality | Very high | Moderate | High, with seasonal demand patterns |
| Principal risks | Dry holes, cost overruns, price, decline | Counterparty, volume, permitting, outage | Margin compression, outages, regulation |
| Core supplier tiers | Drillers, service firms, subsea OEMs | Pipe and compressor OEMs, EPCs, shipyards | Licensors, catalysts, equipment OEMs, turnaround contractors |

---

### Business Models and Integration

| Model | Description | Example pattern |
| --- | --- | --- |
| Integrated major | Operates in all three segments, with internal trading arm | Captures margins across chain, diversifies price exposure |
| National oil company | State-owned, often resource steward and policy instrument | Controls upstream concessions plus domestic refining and distribution |
| Independent E&P | Upstream pure-play | Highly price sensitive, relies on midstream third parties |
| Midstream operator | Pipelines, processing, storage, LNG | Fee-based, utility-like cash flows |
| Independent refiner / marketer | Downstream pure-play | Buys crude, sells products, margin driven |
| Oilfield service company | Tier 1 supplier to operators | Revenue follows operator capex and activity |

Integration reduces exposure to spread swings but increases capital intensity and concentration of internal transfer-pricing decisions.

---

### Digital and Data Architecture

Operations technology (OT) and information technology (IT) are layered, typically following the Purdue reference model.

| Layer | Systems | Function |
| --- | --- | --- |
| Field / Level 0 | Sensors, transmitters, valves, meters | Measurement and actuation |
| Control / Levels 1–2 | PLCs, RTUs, DCS | Real-time control |
| Supervisory / Level 3 | SCADA, historians, pipeline leak detection, alarm management | Monitoring, data capture |
| Operations management / Level 3.5 | Hydrocarbon accounting, scheduling and nominations, planning (LP), maintenance management | Allocation, balancing, planning |
| Business / Level 4 | ERP, procurement, ETRM (energy trading and risk management), contract management | Financial and commercial execution |

Integration points commonly include:

- **Measurement to accounting:** flow computer data feeds volume allocation and royalty statements.
- **Scheduling to trading:** nominations and cargo schedules link physical logistics to trade positions.
- **Procurement to project controls:** purchase orders, expediting and vendor document control link to project schedule and cost tracking.
- **Asset integrity to maintenance:** inspection findings trigger work orders and spares requisitions.

Cybersecurity segmentation between IT and OT is a standard control. Architecture specifics vary by operator and vendor.

---

### Worked Calculation

**Example**

The following Python script implements the decline, spread, netback and ship-or-pay calculations defined above.

```python
import math

def arps_exp(qi, d, t):
    return qi * math.exp(-d * t)

def arps_hyp(qi, di, b, t):
    return qi / (1 + b * di * t) ** (1 / b)

def crack_321(gasoline, diesel, crude):
    return (2 * gasoline + diesel) / 3 - crude

def netback(benchmark, differential, *costs):
    return benchmark + differential - sum(costs)

def ship_or_pay_revenue(tariff, q_min, q_actual):
    return tariff * max(q_min, q_actual)

for t in [0, 1, 2, 3, 5]:
    exp_q = arps_exp(1000, 0.6, t)
    hyp_q = arps_hyp(1000, 0.6, 0.5, t)
    print(f"t={t} yr  exp={exp_q:7.1f}  hyp={hyp_q:7.1f}")

print("Crack 3-2-1:", crack_321(95, 110, 80))
print("Netback:", netback(78, -3, 4, 1))
print("Revenue:", ship_or_pay_revenue(2.50, 100_000, 82_000))
```

**Output**

```plaintext
t=0 yr  exp= 1000.0  hyp= 1000.0
t=1 yr  exp=  548.8  hyp=  591.7
t=2 yr  exp=  301.2  hyp=  390.6
t=3 yr  exp=  165.3  hyp=  277.0
t=5 yr  exp=   49.8  hyp=  160.0
Crack 3-2-1: 20.0
Netback: 70
Revenue: 250000.0
```

Interpretation:

- The hyperbolic curve ($b = 0.5$) declines more slowly at late time than the exponential curve with the same $D_i$, which is why curve choice materially affects reserves estimates and replacement drilling plans.
- The 3-2-1 spread is $20/bbl for gasoline at $95, diesel at $110 and crude at $80.
- The shipper pays for the 100,000 bbl minimum even though only 82,000 bbl moved, so revenue is 2.50 × 100,000 = 250,000 in currency units.

---

### Risk and Resilience

#### Principal Risk Categories

| Risk | Examples | Mitigations |
| --- | --- | --- |
| Price and margin | Crude or gas price collapse, spread compression | Hedging, flexible capex, contract structuring |
| Geological and technical | Dry holes, reservoir underperformance, early water or gas breakthrough | Appraisal, staged development, surveillance |
| Project execution | Yard delays, long-lead items, cost inflation | Early vendor engagement, dual sourcing, fixed-price scopes where appropriate |
| Chokepoints and geopolitics | Closure or disruption of major straits and canals, sanctions | Route diversification, strategic storage, flexible sourcing |
| Weather and natural hazards | Hurricanes affecting offshore platforms and Gulf Coast refineries, freeze events affecting gas wells and plants | Shut-in and evacuation protocols, winterization, redundant utilities |
| Process safety | Fires, explosions, blowouts, leaks | Barrier management, API RP 754 metrics, safety cases, inspection |
| Cyber | Attacks on SCADA or business systems | Network segmentation, monitoring, incident response |
| Counterparty and credit | Shipper or offtaker default | Credit support, parent guarantees, diversified customers |
| Regulatory and permitting | Pipeline permits, emissions rules | Early engagement, scenario planning |

Major maritime chokepoints widely cited include the Strait of Hormuz (carrying roughly a fifth of global petroleum liquids consumption), the Strait of Malacca, the Suez Canal and SUMED pipeline, Bab-el-Mandeb, the Turkish Straits and the Panama Canal. Exact flow shares vary by year and source.

#### Resilience Practices

- Maintain safety stock of critical spares such as compressor and turbine parts, valves and catalysts.
- Qualify second sources for long-lead and sole-source equipment where specifications permit.
- Plan turnaround (planned shutdown) schedules several years ahead, because specialized labor, cranes and parts are scarce during busy seasons.
- Use commercial flexibility (swaps, exchanges, time-spread storage) to reroute molecules during outages.

---

### Standards, Regulation and Sustainability

| Area | Representative standards and frameworks |
| --- | --- |
| Quality management for suppliers | API Spec Q1 (manufacturing), API Spec Q2 (service), ISO 29001 |
| Line pipe | API 5L |
| Wellhead and tree equipment | API 6A, API 17D (subsea) |
| Blowout preventers | API 16A and related well-control standards |
| Sour service materials | NACE MR0175 / ISO 15156 |
| Storage tanks | API 650, API 653 |
| Measurement | API MPMS |
| Process safety | API RP 754, OSHA PSM (US), Seveso-type regimes (EU) |
| Offshore regulation | Jurisdiction-specific regulators and safety case regimes |

Sustainability topics that increasingly influence supply chain design:

- **Methane and flaring:** leak detection and repair, flare-gas capture, and initiatives targeting elimination of routine flaring.
- **Scope 1, 2 and 3 emissions:** operators and suppliers report emissions along the chain, and Scope 3 for oil and gas is dominated by end-use combustion.
- **Carbon capture and storage (CCS):** upstream gas processing and refining are candidate sources of concentrated CO₂ streams, requiring new midstream transport and storage infrastructure.
- **Low-carbon products:** biofuel co-processing, renewable diesel, sustainable aviation fuel (SAF) and hydrogen, which change refinery configurations and feedstock logistics.
- **Responsible sourcing:** traceability for materials, conflict minerals and labor standards among Tier 2–4 suppliers.

Regulatory details differ by country and change over time, so jurisdiction-specific verification is needed.

---

### Best Practices and Common Pitfalls

**Best Practices**

- Map the supplier base to Tier 3 or Tier 4 for critical equipment to expose single points of failure.
- Align procurement with project stage-gates so long-lead orders are placed at FID with defined spec freeze points.
- Pair commercial contracts with physical logistics models so capacity commitments reflect realistic ramp-up profiles.
- Use consistent measurement and allocation methods to reduce commercial disputes among co-venturers and shippers.
- Treat OT/IT integration as a design decision with cybersecurity controls, rather than a retrofit.

**Common Pitfalls**

- Treating the crack spread as actual refinery margin without adjusting for crude slate, yield and operating costs.
- Assuming midstream volumes are guaranteed because capacity is contracted, while ignoring producer decline and counterparty credit.
- Underestimating Tier 2–3 lead times and quality escapes when scheduling startup.
- Comparing boe figures without recognizing the energy-versus-value distinction for gas.
- Ignoring product specification differences by region and season when planning blending and logistics.

---

**Conclusion**

Upstream, midstream and downstream form a physically linked but commercially distinct chain. Upstream creates volume and carries geological and price risk. Midstream monetizes capacity and location through fee-based contracts. Downstream converts crude into specification products and earns margin from spreads. Across all three, a tiered supplier structure from operators down to raw-material producers determines schedule, cost and resilience, and measurement, scheduling and trading data layers hold the commercial chain together. Effective architecture requires visibility into deeper supplier tiers, contracts aligned to physical flows, and risk controls matched to each segment's exposure.

**Related Topics**

- Offshore project delivery: FPSO, SURF and subsea production systems
- Shale supply chain logistics: frac sand, water management and pad operations
- Gas value chain: LNG contracting, regasification and floating storage
- Refinery turnaround planning and catalyst supply
- Crude oil trading, ETRM and hedging
- Hydrocarbon accounting and allocation
- Pipeline integrity management and leak detection
- Strategic petroleum reserves and inventory policy
- Energy transition supply chains: CCS, hydrogen, biofuels and SAF
- Supplier qualification, material traceability and counterfeit part controls