## Steel, Cement and Construction Materials


### Scope and Purpose

Construction materials supply chains turn mined and recycled raw materials into the structural and enclosure elements of buildings and infrastructure. Steel, cement, aggregates, and concrete dominate by mass and by emissions. Glass, bricks, gypsum products, asphalt, insulation, aluminium, and timber complete the set. The architecture differs from discrete-manufacturing chains in six ways:

- **Low value density.** Products are heavy and cheap per tonne, so freight is a large share of delivered cost and shapes market boundaries.
- **Local and global tiers coexist.** Iron ore, coking coal, and some steel products trade worldwide, while cement, aggregates, and ready-mix concrete are regional or local.
- **Chemistry fixes emissions.** Part of cement's CO2 is released by limestone decomposition, not by fuel, so fuel switching cannot remove it. Steel emissions depend on the reduction route chosen.
- **Assets are continuous and long-lived.** Kilns, blast furnaces, and glass furnaces run for years between relines and are costly to stop and restart.
- **Perishability and timing.** Fresh concrete has a short working window, so delivery is a scheduling problem as much as a transport problem.
- **Demand is derived and cyclical.** Material demand follows construction starts, public infrastructure budgets, and credit conditions, with long lags between planning and consumption.

This reference covers tiered structure, process routes, quantitative models, network topology, contracting, standards, regulation, resilience, decarbonization, and data architecture.

### Tiered Structure

A process-stage numbering is used here, running from raw material toward the construction site. OEM-centric numbering counts backward from the buyer instead. A contractor sees a rebar fabricator as Tier 1 and a mill as Tier 2, while the process-stage numbering below puts the mill earlier in the chain.

| Tier | Stage | Steel | Cement and Concrete | Other Materials |
| --- | --- | --- | --- | --- |
| 0 | Resource and feedstock sources | Iron ore, coking coal, scrap, flux, ferroalloys | Limestone, clay, gypsum, fly ash, slag | Sand and gravel pits, marine dredging, silica sand, bauxite, clay, forests |
| 1 | Primary processing | Blast furnaces, direct reduction (DRI) plants, basic oxygen and electric arc furnaces | Kilns producing clinker | Crushing and screening, float glass furnaces, brick kilns, alumina refineries and smelters, sawmills |
| 2 | Intermediate and semi-finished products | Slabs, blooms, billets | Cement, blended binders | Aggregates, lime, asphalt, plaster, bitumen blends |
| 3 | Fabrication and conversion | Rolling mills (rebar, sections, plate, coil), tube and wire mills | Ready-mix, precast, mortar, screed | Glass processing, insulation, plasterboard, pipes, extrusions, engineered wood |
| 4 | Distribution and preparation | Stockholders, service centers, rebar and structural fabricators | Silos, batching plants, bagged-cement channels | Builders' merchants, laydown and consolidation yards |
| 5 | Site assembly | Erection, rebar fixing | Pumping, placement, curing | Cladding, glazing, finishing trades |
| 6 | Built asset and end of life | Buildings, bridges, rail, utilities | Slabs, foundations, pavements | Demolition returns scrap steel, crushed concrete, and glass |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 350" width="100%" role="img">
<title>Construction Materials Value Chain Tiers (svg_diagram)</title>
<rect width="900" height="350" fill="#FFFFFF" />
<text x="15" y="24" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#1A1A1A">Construction Materials Value Chain Tiers (svg_diagram)</text>
<g font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#1A1A1A">
<text x="90" y="48">T0 Raw materials</text>
<text x="270" y="48">T1 Primary processing</text>
<text x="450" y="48">T2 Intermediates</text>
<text x="630" y="48">T3 Conversion</text>
<text x="810" y="48">T4 Distribution and site</text>
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#1A1A1A">
<text x="15" y="74">Steel</text>
<text x="15" y="164">Cement and concrete</text>
<text x="15" y="254">Aggregates and other materials</text>
</g>
<g fill="#DDEBF7" stroke="#2F5F98" stroke-width="1.5">
<rect x="15" y="80" width="150" height="56" rx="6" />
<rect x="195" y="80" width="150" height="56" rx="6" />
<rect x="375" y="80" width="150" height="56" rx="6" />
<rect x="555" y="80" width="150" height="56" rx="6" />
<rect x="735" y="80" width="150" height="56" rx="6" />
</g>
<g fill="#FFF2CC" stroke="#9C7A00" stroke-width="1.5">
<rect x="15" y="170" width="150" height="56" rx="6" />
<rect x="195" y="170" width="150" height="56" rx="6" />
<rect x="375" y="170" width="150" height="56" rx="6" />
<rect x="555" y="170" width="150" height="56" rx="6" />
<rect x="735" y="170" width="150" height="56" rx="6" />
</g>
<g fill="#E2F0D9" stroke="#3F7D2A" stroke-width="1.5">
<rect x="15" y="260" width="150" height="56" rx="6" />
<rect x="195" y="260" width="150" height="56" rx="6" />
<rect x="375" y="260" width="150" height="56" rx="6" />
<rect x="555" y="260" width="150" height="56" rx="6" />
<rect x="735" y="260" width="150" height="56" rx="6" />
</g>
<g stroke="#444444" stroke-width="1.5" marker-end="url(#arr2)">
<line x1="165" y1="108" x2="194" y2="108" /><line x1="345" y1="108" x2="374" y2="108" /><line x1="525" y1="108" x2="554" y2="108" /><line x1="705" y1="108" x2="734" y2="108" />
<line x1="165" y1="198" x2="194" y2="198" /><line x1="345" y1="198" x2="374" y2="198" /><line x1="525" y1="198" x2="554" y2="198" /><line x1="705" y1="198" x2="734" y2="198" />
<line x1="165" y1="288" x2="194" y2="288" /><line x1="345" y1="288" x2="374" y2="288" /><line x1="525" y1="288" x2="554" y2="288" /><line x1="705" y1="288" x2="734" y2="288" />
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="11" text-anchor="middle" fill="#1A1A1A">
<text x="90" y="104">Iron ore, coking</text><text x="90" y="120">coal, scrap, flux</text>
<text x="270" y="104">BF-BOF, DRI-EAF,</text><text x="270" y="120">scrap-EAF mills</text>
<text x="450" y="104">Slabs, blooms,</text><text x="450" y="120">billets</text>
<text x="630" y="104">Rolling mills:</text><text x="630" y="120">rebar, sections, coil</text>
<text x="810" y="104">Stockholders, service</text><text x="810" y="120">centers, fabricators</text>
<text x="90" y="194">Limestone, clay,</text><text x="90" y="210">gypsum, SCMs</text>
<text x="270" y="194">Preheater kiln,</text><text x="270" y="210">clinker cooler</text>
<text x="450" y="194">Cement milling</text><text x="450" y="210">and blending</text>
<text x="630" y="194">Ready-mix, precast,</text><text x="630" y="210">mortar, screed</text>
<text x="810" y="194">Pumping, formwork,</text><text x="810" y="210">curing on site</text>
<text x="90" y="284">Quarries, pits,</text><text x="90" y="300">marine, C&amp;D waste</text>
<text x="270" y="284">Crushing, screening,</text><text x="270" y="300">washing</text>
<text x="450" y="284">Aggregates, sand,</text><text x="450" y="300">asphalt, lime</text>
<text x="630" y="284">Glass, bricks, boards,</text><text x="630" y="300">insulation, pipes</text>
<text x="810" y="284">Builders' merchants,</text><text x="810" y="300">laydown yards</text>
</g>
<text x="15" y="340" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Rebar from the steel lane and aggregates from the third lane converge with cement at concrete placement on site.</text>
</svg>

### Steel Supply Chain

#### Production Routes

Steel is made by reducing iron oxide (ironmaking) or by remelting scrap, then refining and casting. Four route families matter for network design. The values below are approximate ranges, and actual figures vary by plant, ore quality, scrap mix, and electricity source.

| Route | Main Inputs per Tonne of Crude Steel | Typical Scope 1+2 Intensity | Network Implication |
| --- | --- | --- | --- |
| Blast furnace and basic oxygen furnace (BF-BOF) | About 1.4 to 1.6 t iron ore, about 0.6 to 0.8 t coking coal (less with pulverized coal injection), 10 to 30% scrap, flux | About 1.8 to 2.4 tCO2/t | Coastal or river-port sites for ore and coal. Very large scale. Relines are multi-year capital events. |
| Scrap-based electric arc furnace (EAF) | About 1.05 to 1.15 t scrap, about 350 to 500 kWh electricity, electrodes, alloys | About 0.1 to 0.8 tCO2/t, mostly set by grid carbon | Sited near scrap supply and strong power. Smaller scale, flexible, and quick to restart. |
| Natural-gas DRI plus EAF | Direct-reduction-grade pellets or lump ore, natural gas, electricity, some scrap | About 0.8 to 1.6 tCO2/t, grid- and gas-dependent | Needs cheap gas and high-grade ore. Can export hot briquetted iron (HBI). |
| Hydrogen DRI plus EAF | DR-grade ore, about 50 to 55 kg hydrogen per tonne of DRI, electricity | Low if hydrogen and power are low-carbon | Couples steel to renewable power and electrolyzer capacity. Few projects operate at commercial scale, and project status changes quickly. |

Globally, BF-BOF accounts for roughly 70% of output and EAF for roughly 30%, and about half of world crude steel is made in a single country. Verify current shares against annual statistics from the World Steel Association.

#### Product Families Used in Construction

| Family | Examples | Construction Use | Typical Tier 3 to 4 Handling |
| --- | --- | --- | --- |
| Long products | Rebar, wire rod, sections, rails | Reinforcement, frames, piling | Mills sell to stockholders and cut-and-bend fabricators |
| Flat products | Hot-rolled coil, plate, coated sheet | Decking, cladding, tanks, structural plate | Service centers slit, cut, and coat |
| Tubular products | Hollow sections, line pipe | Frames, scaffolding, utilities | Tube mills and distributors |
| Fabricated steelwork | Beams, trusses, connections | Structural frames | Fabricators with long engineering lead times |

#### Raw-Material Network Facts

- Seaborne iron ore is dominated by a few exporting regions, chiefly Western Australia and Brazil, and one importing country takes the majority of it. Loading ports and shipping lanes are therefore concentrated.
- Coking coal comes from a narrow set of origins (Australia, North America, Russia, Mongolia, and others), and its quality constrains blast furnace practice.
- Scrap is a regional, collected resource. Quality is set by residual copper and tin, which limit use in some flat products. Obsolete scrap returns from demolition years to decades after the steel was used, so scrap supply lags construction by the building's lifetime.
- Electrode supply (graphite electrodes depend on needle coke) is a hidden dependency for EAF capacity. A tightening in 2017 to 2018 produced sharp price spikes.

#### Mass Balance for Ore Demand

The iron ore required per tonne of crude steel, given scrap share $s$, is:

$$m_{\text{ore}} = \frac{(1-s)\,g_{\text{steel}}}{g_{\text{ore}}\,\eta_{\text{Fe}}}$$

where $g_{\text{steel}}$ is the iron fraction in steel, $g_{\text{ore}}$ is the iron grade of the ore, and $\eta_{\text{Fe}}$ is overall iron recovery. With $g_{\text{steel}} = 0.985$, $g_{\text{ore}} = 0.62$, and $\eta_{\text{Fe}} = 0.98$:

| Scrap share $s$ | Ore per tonne of steel |
| --- | --- |
| 0% | About 1.62 t |
| 15% | About 1.38 t |
| 30% | About 1.14 t |

Each 10 points of added scrap displaces roughly 0.16 t of ore per tonne of steel. Scrap availability therefore directly changes upstream ore and coal demand.

#### Steel Route Flow

```mermaid
flowchart LR
    ORE["Iron ore: pellets, lump, fines"] --> BF["Blast furnace"]
    COAL["Coking coal"] --> COKE["Coke ovens"]
    COKE --> BF
    BF -->|"hot metal"| BOF["Basic oxygen furnace"]
    ORE --> DRP["DR-grade pellets"]
    DRP --> DRI["Shaft direct reduction"]
    GAS["Natural gas or hydrogen"] --> DRI
    DRI -->|"DRI or HBI"| EAF["Electric arc furnace"]
    SCRAP["Scrap pool"] --> BOF
    SCRAP --> EAF
    POWER["Electricity"] --> EAF
    BOF --> CAST["Continuous casting"]
    EAF --> CAST
    CAST --> SEMI["Slabs, blooms, billets"]
    SEMI --> ROLL["Rolling mills"]
    ROLL --> LONG["Long products: rebar, sections"]
    ROLL --> FLAT["Flat products: coil, plate"]
    LONG --> FAB["Stockholders and rebar fabricators"]
    FLAT --> SC["Service centers"]
    FAB --> SITE["Construction sites"]
    SC --> SITE
    SITE -->|"demolition, years to decades later"| SCRAP
```

#### Steel Intensity by Route and Grid

**Example**

The model below computes Scope 1+2 intensity as direct emissions plus electricity use times the grid factor. The route parameters are illustrative placeholders, not measured plant data.

```python
routes = {
    #               scope1 (tCO2/t), electricity (MWh/t)
    "BF-BOF":      (1.90, 0.10),
    "Scrap-EAF":   (0.10, 0.40),
    "Gas DRI-EAF": (0.75, 0.70),
}

for grid in (0.70, 0.10):  # tCO2/MWh
    print(f"Grid factor {grid:.2f} tCO2/MWh")
    for name, (s1, mwh) in routes.items():
        print(f"  {name:12s} {s1 + mwh * grid:5.2f} tCO2/t steel")
```

**Output**

```text
Grid factor 0.70 tCO2/MWh
  BF-BOF        1.97 tCO2/t steel
  Scrap-EAF     0.38 tCO2/t steel
  Gas DRI-EAF   1.24 tCO2/t steel
Grid factor 0.10 tCO2/MWh
  BF-BOF        1.91 tCO2/t steel
  Scrap-EAF     0.14 tCO2/t steel
  Gas DRI-EAF   0.82 tCO2/t steel
```

(Exact spacing may vary slightly with formatting.)

**Interpretation**

- Grid decarbonization barely changes BF-BOF, because its emissions are mostly process carbon, but it cuts EAF routes sharply. The sourcing decision for a project should be made on the actual mill and its power contract, not on the route label alone.
- Route labels are averages. A scrap-EAF mill on a coal-heavy grid can approach the intensity of a lean integrated mill.

### Cement Supply Chain

#### Process and Chemistry

Cement is made by quarrying limestone and clay, grinding them to raw meal, and heating the meal in a preheater and precalciner kiln to about 1,450 °C to form clinker. Clinker is then ground with gypsum and supplementary cementitious materials (SCMs) such as slag, fly ash, calcined clay, and limestone filler.

Loss on ignition (mostly CO2 and water driven off the limestone) means about 1.5 to 1.6 t of raw meal is needed per tonne of clinker.

Clinker emissions come from two sources: calcination and fuel.

$$e_{\text{clinker}} = f_{\mathrm{CaO}}\,\frac{44.01}{56.08} + f_{\mathrm{MgO}}\,\frac{44.01}{40.30} + q\,\mathrm{EF}$$

where $f_{\mathrm{CaO}}$ and $f_{\mathrm{MgO}}$ are the oxide mass fractions in clinker, $q$ is kiln thermal energy per tonne of clinker, and $\mathrm{EF}$ is the fuel emission factor. With $f_{\mathrm{CaO}} = 0.65$, $f_{\mathrm{MgO}} = 0.02$, $q = 3.3$ GJ/t, and $\mathrm{EF} = 0.095$ tCO2/GJ:

| Term | Value (tCO2 per t clinker) |
| --- | --- |
| Calcination of CaO | $0.65 \times 0.785 \approx 0.51$ |
| Calcination of MgO | $0.02 \times 1.092 \approx 0.02$ |
| Kiln fuel | $3.3 \times 0.095 \approx 0.31$ |
| **Total** | **About 0.84** |

Roughly 60% of clinker emissions are process emissions that no fuel switch removes. This is why cement decarbonization focuses on clinker substitution, carbon capture, and alternative binders.

Cement emissions scale with the clinker factor $k$ (the clinker share of cement):

$$e_{\text{cement}} = k\,e_{\text{clinker}} + e_{\text{grind}} + e_{\text{SCM}}$$

| EN 197-1 Type | Approximate Clinker Content | Approx. tCO2 per t Cement (before grinding and SCM burden, at 0.84 per t clinker) |
| --- | --- | --- |
| CEM I (Portland) | 95 to 100% | About 0.82 |
| CEM II/A | 80 to 94% | About 0.73 |
| CEM II/B | 65 to 79% | About 0.60 |
| CEM III/A (blast furnace slag) | 35 to 64% | About 0.42 |
| CEM III/B (blast furnace slag) | 20 to 34% | About 0.23 |

The table uses range midpoints. Newer European standards add composite and lower-clinker classes, and US standards use a different classification (ASTM C150 and C595). Product-specific values should come from supplier EPDs.

#### Network Characteristics

- **Kilns sit at quarries.** A plant typically produces on the order of one to a few million tonnes of clinker per year and is built next to its limestone reserve, often with a conveyor from the quarry.
- **Clinker is the tradable intermediate.** Clinker can be stored in domes and shipped by sea. Grinding stations and import terminals near cities turn it into cement, which is how coastal markets are supplied without a local kiln.
- **Cement moves short distances by road and longer distances by rail or water.** Road delivery of bulk cement is economic over a limited radius, so market areas are regional.
- **Kilns run continuously.** Stopping a kiln loses heat and refractory life, so producers prefer to run at stable output and store clinker or cement when demand is soft.
- **SCM supply is tied to other industries.** Fly ash comes from coal power stations and blast furnace slag from ironmaking. As coal power and BF-BOF shrink, SCM supply tightens, which is a structural risk to low-clinker cements. [Inference] Calcined clay and ground limestone are the more scalable substitutes.

#### Market Boundary Between Two Plants

For two plants $A$ and $B$ separated by distance $D$ with road freight rate $t$ (currency per tonne-km), delivered costs are equal at distance $x^*$ from plant $A$:

$$C_A + t\,x^* = C_B + t\,(D - x^*) \quad\Rightarrow\quad x^* = \frac{D}{2} + \frac{C_B - C_A}{2t}$$

**Example**

```python
def boundary_km(distance_km, cost_a, cost_b, rate_per_t_km):
    """Distance from plant A at which delivered costs from A and B are equal."""
    x = distance_km / 2 + (cost_b - cost_a) / (2 * rate_per_t_km)
    return min(max(x, 0.0), distance_km)

D = 200                        # km between plants
cost_a, cost_b = 70.0, 80.0    # ex-works $/t
rate = 0.12                    # road freight $/t-km

x = boundary_km(D, cost_a, cost_b, rate)
print(f"Boundary at {x:.1f} km from A ({D - x:.1f} km from B)")
print(f"Delivered cost at boundary: {cost_a + rate * x:.2f} $/t")
```

**Output**

```text
Boundary at 141.7 km from A (58.3 km from B)
Delivered cost at boundary: 87.00 $/t
```

**Interpretation**

- A cost advantage of $10/t is worth about 83 km of road freight at $0.12 per tonne-km, so plant A's territory extends 41.7 km past the midpoint.
- Lowering the freight rate to a sea-freight-like figure (for example $0.01 per tonne-km) pushes the boundary past plant B. This is why coastal markets with import terminals face imported cement and clinker, while inland markets remain protected.
- The model ignores capacity limits, brand and service differences, product grades, and tolls. It is a screening tool, not a pricing model.

### Aggregates, Concrete, and Asphalt

#### Aggregates

Aggregates (crushed rock, sand, gravel) are the largest-volume solid material flow in construction, on the order of tens of billions of tonnes per year globally [approximate; verify against current UN and industry estimates]. The chain is intensely local:

- Quarries and pits need planning permits, and permitting is the usual binding constraint on supply growth.
- Delivered price rises quickly with distance. A common rule of thumb says freight can double the price within a few tens of kilometers by road, but this varies with local price levels.
- River and marine sand extraction raises environmental and governance concerns, and some jurisdictions restrict it. Manufactured (crushed-rock) sand and recycled construction and demolition (C&D) aggregate are growing substitutes.

#### Ready-Mix Concrete

Concrete is cement, water, aggregates, and admixtures, with typical contents per cubic metre of roughly 300 to 400 kg of cementitious material, 150 to 180 L of water, and 1,800 to 1,900 kg of aggregate. Mix design is governed by strength class, workability, exposure class, and water-to-cement ratio ($w/c$).

Fresh concrete is perishable. Common specifications (for example, ASTM C94) set a default limit of about 90 minutes from batching to discharge, which admixtures and temperature can alter. The maximum haul radius follows from the time budget:

$$r_{\max} = v\,\bigl(t_{\max} - t_{\text{load}} - t_{\text{wait}} - t_{\text{discharge}}\bigr)$$

With $t_{\max} = 90$ min, 10 min loading, 15 min waiting at site, 20 min discharge, and an average road speed of 30 km/h, the haul window is 45 min, so $r_{\max}$ is about 22 km. Congestion, hot weather, and unloading delays shrink this radius, which is why batching plants are dense in cities.

#### Asphalt and Bitumen

Asphalt is aggregate bound with bitumen, which is a refinery residue. Hot-mix asphalt must be laid within a limited temperature window, so plants are also local. Bitumen supply therefore links paving to refinery configuration and crude slate, a dependency with the energy and chemicals sectors.

#### Local Delivery Network

```mermaid
flowchart TD
    LQ["Limestone quarry"] --> KILN["Kiln"]
    KILN --> CLK["Clinker store"]
    CLK -->|"road or rail"| CM["Cement mill"]
    CLK -->|"sea"| GT["Coastal grinding terminal"]
    SCM["SCMs: slag, fly ash, calcined clay"] --> CM
    SCM --> GT
    GYP["Gypsum"] --> CM
    CM --> SILO["Bulk cement silo"]
    GT --> SILO
    AQ["Aggregate quarry or recycler"] --> BP["Batching plant"]
    SILO --> BP
    ADM["Admixtures"] --> BP
    WAT["Water"] --> BP
    BP -->|"time-limited truck delivery"| SITE["Construction site"]
    BP --> PRE["Precast yard"]
    REB["Rebar from fabricator"] --> SITE
    REB --> PRE
    PRE --> SITE
```

### Other Construction Materials

| Material | Process and Supply Chain | Network Constraint |
| --- | --- | --- |
| Flat glass | Soda-lime float furnace running continuously for many years, fed by silica sand, soda ash, and limestone | Furnaces cannot be shut down cheaply, so output is steady and regional. Gas supply and soda ash supply matter. |
| Bricks and ceramics | Clay extraction, forming, kiln firing | Local clay and fuel. Fired-clay demand is regional. |
| Gypsum and plasterboard | Natural gypsum or flue-gas desulfurization (FGD) gypsum from coal power plants, calcined and formed into board | FGD gypsum supply falls as coal plants close, shifting reliance to natural and recycled gypsum. |
| Mineral wool and foam insulation | Rock or glass melting, or petrochemical polymers (EPS, XPS, PUR) | Foam insulation depends on chemical feedstock and blowing agents, so it links to chemicals networks. |
| Aluminium | Alumina refining, electrolytic smelting (electricity-intensive), extrusion for facades and frames | Smelter location follows cheap power. Remelting scrap uses a small fraction of primary energy. |
| Engineered and sawn timber | Forestry, sawmilling, cross-laminated timber and glulam | Lower embodied carbon per unit and renewable, but constrained by certified forestry, moisture, and fire-code acceptance. |
| Pipes, cables, and fittings | Copper, plastics (PVC, PE), ductile iron | Linked to metals and polymer supply chains. |
| Lime | Limestone calcination | A calcination-emission process, similar in chemistry to clinker production. |

### Quantitative Foundations

#### Material Demand from Construction Activity

Demand for material $m$ in a period is the sum over building and infrastructure types $b$ of floor area or length times a material intensity:

$$Q_m = \sum_{b} A_b\,\mu_{b,m}$$

where $A_b$ is area (or length, or volume) of type $b$ being built, and $\mu_{b,m}$ is the material intensity. Intensities vary strongly by structural system, so they should be taken from the project's bill of quantities, not from generic values. This makes demand forecasting a derived-demand problem: pipeline data on permits and starts drives orders with lags of months for concrete and many months for fabricated steelwork.

#### Embodied Carbon of a Bill of Materials

Embodied carbon (the product stage, modules A1 to A3 in EN 15804) is the sum of mass times factor:

$$E = \sum_i m_i\,\epsilon_i$$

where $\epsilon_i$ is the supplier-specific or EPD-based emission factor. Transport to site (A4), construction (A5), use (B), end of life (C), and recycling credits beyond the system boundary (D) are reported separately. Scrap credits in module D follow different methodological conventions, so comparisons between steel products must state the accounting method.

**Example**

The following computes the product-stage emissions of a building element using illustrative factors. The steel factors are the BF-BOF and scrap-EAF values from the 0.70 tCO2/MWh grid case, and the cement factor assumes a CEM I-type binder.

```python
# kgCO2e per kg of material (illustrative cradle-to-gate factors)
factor = {"cem_i": 0.84, "ggbs": 0.08, "aggregate": 0.008,
          "rebar_bfbof": 1.97, "rebar_eaf": 0.38}

def concrete_kg_per_m3(cem_i, ggbs, aggregate):
    return (cem_i * factor["cem_i"]
            + ggbs * factor["ggbs"]
            + aggregate * factor["aggregate"])

mix_a = concrete_kg_per_m3(350, 0, 1850)     # CEM I only
mix_b = concrete_kg_per_m3(175, 175, 1850)   # 50% slag replacement

volume_m3, rebar_t = 1000, 80
baseline  = volume_m3 * mix_a + rebar_t * 1000 * factor["rebar_bfbof"]
lowcarbon = volume_m3 * mix_b + rebar_t * 1000 * factor["rebar_eaf"]

print(f"Mix A: {mix_a:.1f} kgCO2e/m3")
print(f"Mix B: {mix_b:.1f} kgCO2e/m3")
print(f"Baseline (Mix A + BF-BOF rebar): {baseline/1000:.1f} tCO2e")
print(f"Low-carbon (Mix B + EAF rebar):  {lowcarbon/1000:.1f} tCO2e")
print(f"Reduction: {(baseline - lowcarbon) / baseline:.1%}")
```

**Output**

```text
Mix A: 308.8 kgCO2e/m3
Mix B: 175.8 kgCO2e/m3
Baseline (Mix A + BF-BOF rebar): 466.4 tCO2e
Low-carbon (Mix B + EAF rebar):  206.2 tCO2e
Reduction: 55.8%
```

**Interpretation**

- Substituting half the cement with slag cuts mix emissions by about 43%, and sourcing rebar from a scrap-EAF mill cuts the steel emissions by about 80% in this example.
- The comparison is only as good as the factors. Real procurement should use batch- or mill-specific EPDs, and low-carbon substitutions may change setting time, early strength, and curing requirements, so they need engineering approval.
- The result excludes transport, site activities, use phase, and end of life.

#### Price Escalation Formula

Construction contracts often index material cost to published indices so that neither party bears all the commodity risk:

$$P_t = P_0\left(a + b\,\frac{I_t}{I_0} + c\,\frac{J_t}{J_0}\right), \qquad a + b + c = 1$$

where $a$ is the fixed (non-adjustable) share, $b$ and $c$ are the shares tied to, for example, a rebar index $I$ and a cement index $J$, and the subscript $0$ marks the base date.

#### Metal Spread for Scrap-Based Mills

$$\text{Spread} = P_{\text{rebar}} - \alpha\,P_{\text{scrap}}$$

where $\alpha$ is the scrap consumed per tonne of product (commonly about 1.05 to 1.15). The spread, after power and conversion costs, indicates EAF mill margin and is a leading indicator for output decisions.

### Network Topology Patterns

#### Pattern 1: Integrated Coastal Steel Complex

A large BF-BOF plant on a deepwater port imports ore and coal in bulk vessels and exports products by sea. It holds large stockyards, captures process gases for power, and uses slag for cement. Concentration gives scale and slag-cement synergies, but also single-site and single-port risk.

#### Pattern 2: Scrap-Fed Mini-Mill Cluster

EAF mills sit near cities (scrap) and power. They sell rebar and sections regionally and have short lead times. They exchange scrap quality, electrode, and power-contract risk for flexibility.

#### Pattern 3: Vertically Integrated Cement-and-Concrete Group

A producer owns quarries, kilns, grinding terminals, batching plants, and aggregates sites. Integration secures downstream demand and enables direct control of mix design and delivery, but shifts the producer's exposure to local construction cycles.

#### Pattern 4: Clinker Trade with Coastal Grinding

Clinker is exported from low-cost, high-capacity kilns and ground at import terminals. This pattern disciplines local prices but exposes markets to freight, exchange rate, and trade-policy changes.

#### Pattern 5: Distributor and Stockholder Layer

Stockholders buy mill lots, cut, bend, and deliver to projects. For small and mid-size contractors, they are the only practical access to mill products and often provide credit, certification handling, and just-in-time deliveries.

#### Pattern 6: Construction Logistics Centers

Urban sites with limited storage use consolidation centers that receive bulk deliveries, then dispatch scheduled loads to sites. This reduces truck movements and keeps heavy materials sequenced with the construction program.

#### Pattern 7: Offsite and Modular Manufacturing

Precast, prefabricated steel, and modular factories shift value-add upstream into controlled plants. They need steady material flows and quality-certified inputs, and they enable better traceability and waste control than site-based work.

### Logistics and Midstream Infrastructure

| Mode | Typical Materials | Constraints |
| --- | --- | --- |
| Capesize and Panamax bulk carriers | Iron ore, coking coal, coal, bulk clinker | Draft-limited ports, berth scheduling, weather closures |
| Rail | Ore, coal, cement, steel products, aggregates | Network capacity, wagon type, last-mile access |
| River barge | Aggregates, cement, steel | Water-level sensitivity |
| Road truck | Cement, ready-mix, aggregates, steel deliveries | Driver supply, axle limits, urban access, congestion |
| Conveyor | Quarry to kiln or plant | Fixed alignment, permits |
| Short-sea coaster | Cement, clinker, steel, aggregates | Port handling and storage |

**Storage and handling**

- Cement is stored in silos and clinker in domes or open stockpiles. Moisture control matters because cement hydrates when exposed.
- Steel is stored outdoors or in yards. Corrosion, bundle identification, and heat-number traceability are daily operational concerns.
- Fresh concrete cannot be stored. Placement-rate planning, pump capacity, and truck cycle time are coordinated by site logistics.
- Silica dust from cutting, grinding, and handling is a health hazard, so storage and handling facilities need dust controls and monitoring.

### Commercial Architecture

| Instrument | Typical Use | Risk Allocation |
| --- | --- | --- |
| Index-linked long-term contract | Iron ore, coking coal, some energy and electrode inputs | Price tracks published indices. Volume is committed. |
| Spot and monthly contract | Scrap, merchant steel, merchant cement and aggregates | Full price exposure |
| Annual or quarterly price agreement | Automotive and industrial flat steel, large cement supply | Price reset at intervals. Volume bands and rebates. |
| Framework agreement | Contractor-to-supplier supply across multiple projects | Price formula, availability commitments, quality terms |
| Fluctuation (escalation) clause | Construction contracts | Shares commodity risk between owner and contractor |
| Supply-and-fix or supply-fabricate-install | Rebar, structural steel, façades | Fabricator takes handling and fit-up risk |
| Tolling | Contract rolling or processing | Customer holds the steel price. Processor holds conversion risk. |
| Financial hedge | Exchange-listed iron ore, steel, and energy contracts | Transfers price risk. Basis risk remains. |

**Design considerations**

- Match contract tenor to asset life. A kiln or mill financed on short contracts carries unhedged cycle risk.
- Fixed-price construction contracts without escalation clauses pass commodity volatility to contractors, which has historically led to bid withdrawals and disputes in price spikes.
- Specify allowed substitutions (grades, cement types, mill sources) in tender documents so that supply disruptions can be handled without contract variations.

### Standards, Quality, and Traceability

| Domain | Examples | Network Impact |
| --- | --- | --- |
| Steel product standards | EN 10080 and ASTM A615 or A706 (rebar), EN 10025 (structural steel), ASTM A992 | Define chemistry, strength, ductility, and weldability |
| Inspection documents | EN 10204 type 3.1 mill certificates | Link a delivered lot to a heat and its test results |
| Cement standards | EN 197-1 and EN 197-5, ASTM C150, C595, C1157 | Define composition and performance classes |
| Concrete and aggregates | EN 206 and national complements, ASTM C94, EN 12620 | Define strength, exposure classes, delivery rules |
| Product regulation | EU Construction Products Regulation, with a revised regulation (EU) 2024/3110 phasing in [verify application dates] | Conformity marking, declaration of performance, and environmental information |
| Environmental declarations | ISO 14025, EN 15804, product category rules | Basis for comparing embodied carbon |
| Responsible sourcing | ResponsibleSteel certification, Aluminium Stewardship Initiative, forest certification | Chain-of-custody and site-level criteria |
| Digital product passports | EU Ecodesign for Sustainable Products Regulation (2024/1781) [verify the scope and timing for construction materials, steel, and aluminium] | Structured product data across the chain |

**Counterfeit and falsification risk.** Forged or recycled mill certificates and mismatched heat numbers are a documented problem in steel supply. Mitigations include independent testing of sampled lots, tamper-resistant tags on bundles, supplier audits, and electronic certificate exchange with verification.

### Regulatory and Trade Architecture

| Domain | Example Frameworks | Network Impact |
| --- | --- | --- |
| Carbon pricing | EU Emissions Trading System, national carbon taxes and schemes | Adds carbon cost to cement, steel, lime, and glass. Free allocation is phasing down in the EU [verify the schedule]. |
| Carbon border measures | EU Carbon Border Adjustment Mechanism (CBAM), covering iron and steel, cement, aluminium, fertilizers, electricity, and hydrogen | Importers report embedded emissions. The definitive period began in 2026, with certificate obligations following [verify current thresholds and dates, which have been revised]. |
| Trade remedies and tariffs | Antidumping and countervailing duties, safeguards, tariff-rate quotas, US Section 232 steel and aluminium measures | Shift steel trade flows and mill utilization. These measures change often, so verify the current status. |
| Public procurement | Buy Clean and low-embodied-carbon procurement policies, national embodied carbon limits for buildings | Make EPDs and carbon limits tender requirements |
| Industrial emissions | EU Industrial Emissions Directive and best-available-technique references, national air quality rules | Limits for dust, NOx, SO2, and waste co-processing in kilns |
| Permitting | Quarry, kiln, and landfill permits, marine dredging licenses | Limits supply growth and creates local monopolies |
| Occupational health | Respirable crystalline silica limits | Dust control and monitoring across quarries, cement, and sites |
| Waste and circularity | C&D waste targets, end-of-waste criteria for recycled aggregate and slag | Determines whether secondary materials can be sold as products |

Compliance should be treated as architecture. A cost-only sourcing model can recommend an import route that fails a carbon-border reporting requirement, a procurement carbon limit, or a conformity-marking rule.

### Risk and Resilience

#### Documented Disruption Patterns

- **Iron ore supply shocks.** The January 2019 dam failure at a Brazilian mine and tropical cyclones affecting Australian ports each cut seaborne ore supply and raised prices.
- **Post-pandemic construction price spike (2021).** Demand recovery against constrained supply raised steel and other building material prices rapidly and strained fixed-price contracts.
- **European energy crisis (2022).** High gas and power prices curtailed energy-intensive production of steel, cement, glass, and fertilizers, and changed import flows.
- **War in Ukraine (from 2022).** It disrupted semi-finished steel, pig iron, and ore exports and damaged Ukrainian steelmaking capacity.
- **Electrode shortage (2017 to 2018).** A tight graphite electrode market raised EAF costs.
- **River logistics.** Low water on major rivers restricted barge capacity for aggregates, coal, and steel.

Magnitudes and durations varied by event, so verify them against dated industry reports.

#### Interdependencies with Other Infrastructure

| Dependency | Why It Matters |
| --- | --- |
| Electricity | EAF, aluminium smelting, cement grinding, and hydrogen-based routes are electricity-intensive. |
| Natural gas | DRI, glass, lime, brick firing, and kiln fuel all depend on gas supply and price. |
| Industrial gases | Oxygen, nitrogen, and argon supply steelmaking and are usually provided by pipeline or on-site plants. |
| Chemicals | Lime, refractories, ferroalloys, admixtures, polymers for insulation and pipes, and bitumen come from the chemicals and refining sectors. |
| Rail and ports | Bulk flows depend on a small number of terminals and rail corridors. |
| Water | Concrete mixing, cooling, dust suppression, and quarry operations need water. |
| Labor and skills | Site trades and fabrication drive installation rates. |

#### Resilience Patterns

| Pattern | Mechanism | Trade-off |
| --- | --- | --- |
| Multi-source steel procurement | Qualify mills in more than one region and route | Qualification cost, mill-to-mill property variation |
| Approved-substitution lists | Pre-approve equivalent steel grades and cement types | Design and approval effort |
| Strategic stock | Hold rebar, cement, or aggregates at stockholders or sites | Working capital, storage limits, cement shelf life |
| Clinker and grinding flexibility | Combine local kilns with import terminals | Capital cost, trade-policy exposure |
| Scrap sourcing diversification | Contract several scrap origins and grades | Quality variation |
| Early procurement of long-lead items | Order structural steel and specialty products early | Early cash outlay, design freeze |
| Multi-tier visibility | Map suppliers beyond the first tier for critical materials | Data-sharing friction |
| Index-linked contracts | Share price risk transparently | Disputes over index choice |
| Batching plant redundancy | More than one plant within the delivery radius | Underused assets in slack periods |

**Key Points**

- Cement and concrete resilience is local: redundancy must exist within the delivery radius, not only at the national level.
- Steel resilience is mostly about route diversity, mill qualification, and lead-time planning.
- [Inference] Because kilns, furnaces, ports, and power grids are shared across many customers, a common-cause event can affect a whole region's supply of several materials at once.

### Decarbonization Pathways and Network Effects

| Material | Levers | Network Effect |
| --- | --- | --- |
| Steel | Higher scrap use and more EAF capacity, gas DRI then hydrogen DRI, carbon capture on blast furnaces, smelting reduction, iron ore electrolysis (pre-commercial) | Moves reduction toward cheap renewable power and gas. Raises demand for scrap and power infrastructure. |
| Cement | Lower clinker factor, calcined clay and other SCMs, alternative fuels, kiln electrification (pilot), carbon capture and storage, novel binders and mineralization | Needs CO2 transport and storage networks, SCM supply, and revised standards. |
| Concrete | Optimized mix design, performance-based specifications, recycled aggregate, carbon-cured products | Requires performance-based specifications and quality control. |
| Design | Less material per function, reuse of elements, timber hybrids | Reduces demand and shifts the mix of materials. |
| Operations | Electrified plant and site equipment, alternative fuels for logistics | Shifts load to the power system. |

#### Worked Calculation: Hydrogen-DRI Steel Power Demand

Hydrogen DRI needs roughly 50 to 55 kg of hydrogen per tonne of DRI. Take 55 kg H2 per tonne of steel, 52 kWh of electrolysis electricity per kg H2, and 0.65 MWh per tonne for the EAF and auxiliaries, for a plant making 1 million tonnes per year:

$$E_{\text{total}} = 10^{6}\ \text{t} \times \left(55 \times 52\ \text{kWh} + 650\ \text{kWh}\right) \approx 2.86\ \text{TWh} + 0.65\ \text{TWh} \approx 3.5\ \text{TWh/yr}$$

Dividing by 8,760 hours gives an average power demand of about 400 MW for one million tonnes of steel per year. A region planning several such plants must plan renewable generation, grid connections, and electrolyzer capacity on the same schedule. This is why green-steel projects are as much power-system projects as steel projects. All figures are illustrative and vary by technology, scale, and operating profile.

#### Where Reduction Happens

Because direct reduction can be located near cheap energy and ore, ore exporters may ship HBI or even finished steel instead of ore. [Inference] This could shift value-add toward ore-producing regions with renewable resources, and shrink the share of coking coal and ore moved as raw bulk, but commercial viability depends on power cost, project financing, and offtake commitments, and is not guaranteed.

### Digital and Data Architecture

| Layer | Function | Examples |
| --- | --- | --- |
| Field and plant control | Process control and quality measurement | Furnace and kiln controls, analyzers, weighbridges |
| Plant operations | Historians, laboratory systems, inventory | Heat tracking, cement quality labs, silo management |
| Planning | Scheduling, production planning, logistics | Mill scheduling, batching dispatch, truck telematics |
| Enterprise | Contracts, orders, finance, compliance | ERP, contract and tender platforms |
| Project and design | Quantities, schedules, material tracking | Building information modeling (BIM), procurement tracking |
| Exchange | Certificates, EPDs, carbon data | Digital mill certificates, structured EPD data, digital product passports |

#### Core Master Data

- **Material master:** grade, standard, dimensions, chemistry, strength class, binder type, aggregate source.
- **Traceability data:** heat number, lot, bundle, batch ticket, test results, certificate.
- **Carbon data:** EPD identifiers, factors, route, and electricity source, with validity dates.
- **Network data:** plants, terminals, yards, batching plants, delivery zones, and cutoff times.
- **Contract data:** price formulas, index references, escalation shares, volume bands, and substitution rules.

#### Heat-to-Site Traceability Schema

```sql
CREATE TABLE steel_heat (
  heat_id        VARCHAR(30) PRIMARY KEY,
  mill_id        VARCHAR(20)  NOT NULL,
  route          VARCHAR(12)  NOT NULL
      CHECK (route IN ('BF_BOF','SCRAP_EAF','DRI_EAF','OTHER')),
  grade          VARCHAR(30)  NOT NULL,
  cast_date      DATE         NOT NULL,
  epd_id         VARCHAR(40),
  intensity_tco2_per_t NUMERIC(6,3)
);

CREATE TABLE product_lot (
  lot_id         VARCHAR(30) PRIMARY KEY,
  heat_id        VARCHAR(30) NOT NULL REFERENCES steel_heat(heat_id),
  product_type   VARCHAR(20) NOT NULL,   -- rebar, section, plate ...
  weight_t       NUMERIC(10,3) NOT NULL CHECK (weight_t > 0),
  cert_ref       VARCHAR(40)  NOT NULL   -- e.g. EN 10204 3.1 certificate id
);

CREATE TABLE site_delivery (
  delivery_id    BIGINT PRIMARY KEY,
  lot_id         VARCHAR(30) NOT NULL REFERENCES product_lot(lot_id),
  project_id     VARCHAR(30) NOT NULL,
  delivered_t    NUMERIC(10,3) NOT NULL CHECK (delivered_t > 0),
  delivered_at   TIMESTAMP   NOT NULL
);

-- Invariant to enforce in application or trigger logic:
-- for each lot, SUM(delivered_t) <= weight_t, so no lot is delivered more
-- than once and every site delivery traces back to a heat and a certificate.
```

### Design Principles and Anti-Patterns

**Principles**

1. **Treat distance as a cost driver for heavy materials.** Model delivered cost and time windows, not ex-works price alone.
2. **Separate global and local tiers explicitly.** Ore, coal, scrap, and clinker are traded widely. Cement, aggregates, and concrete are regional and time-limited.
3. **Specify by performance where standards allow.** Performance-based specifications permit lower-clinker cements and alternative mills without redesign.
4. **Carry traceability and environmental data with the material.** Heat numbers, batch tickets, and EPD identifiers should accompany every lot.
5. **Plan for scrap and SCM supply.** Both depend on other industries' output and on demolition cycles.
6. **Tie contracts to indices with transparent shares.** Escalation clauses prevent disputes and bid distortion in volatile periods.
7. **Map beyond the first tier for critical materials,** so that mill, ore, and power dependencies are known before a disruption.

**Anti-patterns**

- Treating cement as a freely tradable global commodity when its market area is set by freight cost.
- Selecting steel by route label alone and ignoring the mill's actual power source.
- Writing prescriptive cement-content specifications that block low-clinker mixes.
- Ignoring the concrete time window when siting batching plants or planning pours.
- Using generic emission factors where supplier-specific EPDs are available.
- Accepting mill certificates without lot-to-heat verification for safety-critical steel.
- Fixed-price contracts for long programs with no escalation or substitution provisions.
- Assuming SCM supply (slag, fly ash) will remain at historical levels as coal power and BF-BOF shrink.

### Architect's Checklist

- Which tier does each material occupy, and which arcs are global versus local?
- What is the delivery radius for ready-mix and cement for each site, and what is the backup plant?
- Which steel route, mill, and electricity source supplies each product, and is there an EPD for it?
- How do scrap quality and availability constrain the grades required?
- Which clinker factor and SCM sources does the specification allow?
- Which contracts carry volume or price exposure, and how are escalation and substitution handled?
- Which regulations (carbon pricing, border measures, procurement limits, conformity marking) change the cost or availability of each sourcing option?
- How are certificates and heat numbers verified and stored?
- What single points of failure exist in ports, kilns, power, and gas?

**Key Points**

- Steel, cement, and aggregates form a high-mass, low-value-density chain in which freight and permits set market boundaries.
- Steel is a global chain whose route (BF-BOF, scrap-EAF, DRI-EAF) sets cost, emissions, and input dependencies.
- Cement is a regional chain tied to limestone and clinker, with a large share of emissions from calcination that fuel switching cannot remove.
- Concrete is perishable, so delivery is a time-window scheduling problem and batching plants are dense in cities.
- Contracts, standards, and traceability allocate risk and quality across tiers, and procurement and trade regulation increasingly add carbon and provenance requirements.
- Decarbonization shifts the network toward scrap, SCMs, clean power, hydrogen, and CO2 storage, so materials planning becomes linked to energy planning.

**Conclusion**

Steel, cement, and construction materials supply chains are physical networks of heavy flows, continuous plants, and local markets, overlaid by contracts, standards, and increasingly carbon and trade regulation. A sound architecture starts from the chemistry and mass balance of each route, adds freight and perishability to define market boundaries, and then layers contracting, quality, and regulatory constraints. Quantitative tools such as ore and clinker balances, delivered-cost boundaries, embodied-carbon bills of materials, and traceability schemas turn that structure into decisions. A disciplined view of concentration, interdependence with energy and chemicals, and tier-N visibility keeps the design resilient as decarbonization changes both inputs and routes.

**Related Topics**

- Blast furnace, basic oxygen, and electric arc steelmaking route economics
- Direct reduced iron and green iron trade networks
- Scrap supply chains and obsolete-scrap forecasting
- Cement kiln operations, alternative fuels, and clinker substitution
- Carbon capture, transport, and storage for cement and steel
- Aggregates permitting, recycled aggregate, and manufactured sand
- Ready-mix logistics, scheduling, and telematics
- Precast, prefabrication, and modular construction supply chains
- Embodied carbon accounting, EPDs, and EN 15804 modules
- Carbon border adjustment and trade-remedy impacts on materials
- Construction contract escalation and procurement design
- Material traceability, digital product passports, and certificate verification
- Hydrogen and power infrastructure for industrial decarbonization
- Timber, aluminium, and glass supply chains for building envelopes