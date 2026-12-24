## Recycling and Material Recovery Chains


### Overview and Definitions

A **recycling and material recovery chain** is the sequence of actors, facilities, processes, and contracts that converts discarded products and production scrap into **secondary raw materials** and returns those materials to manufacturing. It is the **material level** of the product recovery hierarchy, which ranks recovery routes by how much product integrity they preserve: product-level recovery (reuse, repair, refurbishing, remanufacturing), component-level recovery (cannibalization), material-level recovery (recycling), energy recovery, and disposal. Recycling sits below the product and component levels because the product's form and function are destroyed to recover its constituent materials.

Key terms used in this reference:

- **Secondary raw material:** A material recovered from waste or scrap that is used in place of, or blended with, virgin (primary) material.
- **Pre-consumer scrap:** Offcuts, rejects, and trimmings generated during manufacturing. It is usually cleaner and better documented than post-consumer material.
- **Post-consumer material:** Material recovered from products after use. It is more heterogeneous and contaminated.
- **Closed-loop recycling:** Recovered material re-enters the same product system and function (for example, aluminum cans back into cans).
- **Open-loop recycling:** Recovered material enters a different product system (for example, bottle plastic into fiber or non-food packaging).
- **Downcycling / upcycling:** Recycling that yields lower or higher material quality or value than the original.
- **Material Recovery Facility (MRF):** A plant that sorts commingled recyclables into commodity-grade bales.
- **Extended Producer Responsibility (EPR):** A policy approach that makes producers responsible, financially or operationally, for the end-of-life management of their products.
- **Producer Responsibility Organization (PRO):** A collective body that fulfils EPR obligations on behalf of member producers.
- **Urban mining:** Recovering materials from products in use or waste stocks (buildings, electronics, infrastructure) as an alternative to extraction from ore.
- **End-of-waste status:** A regulatory determination that a recovered material has stopped being "waste" and can be traded as a product.

| Dimension | Product-Level Recovery (reuse, remanufacturing) | Material-Level Recovery (recycling) |
| --- | --- | --- |
| What is preserved | Product form and function, embedded labor | Material identity (chemical composition) |
| Input tolerance | Low (needs specific cores and grades) | Higher (mixed streams accepted) |
| Value retained | Highest | Lower, tied to commodity prices |
| Processing | Restoration, reassembly | Size reduction, separation, purification, melting or dissolution |
| Price driver | Product market | Virgin-material price and scrap quality |
| Typical scale | Moderate | Large, high-throughput |

### Chain Architecture

```mermaid
flowchart LR
    G["Generators: households, businesses, industry"] --> C["Collection and transport"]
    C --> AG["Aggregation, consolidation, baling"]
    AG --> SP["Sorting and pre-processing"]
    SP --> RP["Reprocessing: melting, washing, depolymerization, leaching"]
    RP --> RF["Refining, compounding, quality certification"]
    RF --> MF["Manufacturers and converters"]
    MF --> PR["New products"]
    PR --> G
    SP -.-> RS1["Residues"]
    RP -.-> RS2["Residues and by-products"]
    RS1 --> ER["Energy recovery or disposal"]
    RS2 --> ER
```

| Stage | Function | Typical Actors | Key Outputs |
| --- | --- | --- | --- |
| Generation | Source of used materials and scrap | Households, retailers, manufacturers, construction sites | Mixed or segregated waste |
| Collection | Gather and move material from sources | Municipal services, private haulers, deposit-return systems, take-back programs, informal collectors | Collected loads |
| Aggregation | Consolidate, compact, bale, store | Transfer stations, scrap yards, dealers, brokers | Bulk lots |
| Sorting and pre-processing | Separate by material, grade, and contamination; size reduction | MRFs, dismantlers, shredder operators | Graded commodity bales, fractions |
| Reprocessing | Convert sorted material into a usable intermediate | Smelters, reclaimers, pulp mills, glass furnaces, chemical recyclers | Ingots, flake, pulp, cullet, black mass |
| Refining and compounding | Purify, adjust composition, certify | Refiners, compounders, remelters | Specification-grade secondary material |
| Conversion and manufacturing | Use secondary material in products | Component suppliers, OEMs, packaging converters | New products |
| Residue handling | Manage non-recoverable fractions | Waste-to-energy operators, landfills, hazardous-waste handlers | Energy, ash, disposal |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img" aria-labelledby="yld-title yld-desc" font-family="Arial, Helvetica, sans-serif">
<title id="yld-title">Mass Retention Across a Material Recovery Chain (svg_diagram)</title>
<desc id="yld-desc">Horizontal bars showing illustrative tonnes of PET material remaining after collection, sorting, washing and flaking, and pelletizing.</desc>
<rect width="900" height="360" fill="#ffffff" />
<text x="20" y="28" font-size="18" font-weight="bold" fill="#111827">Mass Retention Across a Recovery Chain (svg_diagram)</text>
<text x="20" y="48" font-size="12" fill="#374151">Illustrative PET example: 1,000 t collected feed. Bar length is proportional to tonnes remaining.</text>
<text x="20" y="104" font-size="13" fill="#111827">Collected feed</text>
<rect x="200" y="80" width="600" height="36" fill="#bfdbfe" stroke="#374151" />
<text x="808" y="103" font-size="13" fill="#111827">1,000.0 t</text>
<text x="20" y="164" font-size="13" fill="#111827">After sorting (MRF)</text>
<rect x="200" y="140" width="510" height="36" fill="#bbf7d0" stroke="#374151" />
<text x="718" y="163" font-size="13" fill="#111827">850.0 t (residue 150.0 t)</text>
<text x="20" y="224" font-size="13" fill="#111827">After washing and flaking</text>
<rect x="200" y="200" width="408" height="36" fill="#fde68a" stroke="#374151" />
<text x="616" y="223" font-size="13" fill="#111827">680.0 t (residue 170.0 t)</text>
<text x="20" y="284" font-size="13" fill="#111827">After pelletizing</text>
<rect x="200" y="260" width="395.8" height="36" fill="#fed7aa" stroke="#374151" />
<text x="604" y="283" font-size="13" fill="#111827">659.6 t (residue 20.4 t)</text>
<line x1="200" y1="318" x2="800" y2="318" stroke="#374151" stroke-width="1" />
<text x="20" y="340" font-size="12" fill="#374151">Overall mass yield: 65.96%. Each stage loses mass as residue, moisture, contaminants, or fines.</text>
</svg>

### Tiered Structure of the Reverse Material Network

The reverse material network mirrors the forward tiers (Tier 3 raw materials, Tier 2 components, Tier 1 modules, OEM) but runs in the opposite direction. Secondary material producers act as a **reverse Tier 3**, supplying material that competes with virgin supply.

| Tier / Role | Description | Examples |
| --- | --- | --- |
| Generators (reverse Tier 0) | Source of used material; determine purity at source | Households, retailers, factories, demolition sites |
| Collectors and aggregators | Collect, consolidate, and sometimes pre-sort | Haulers, scrap dealers, municipal programs, informal collectors |
| Sorters and pre-processors | Create graded, specification-based fractions | MRFs, dismantlers, shredders |
| Reprocessors (reverse Tier 3) | Convert sorted fractions into secondary raw material | Smelters, plastics reclaimers, paper mills, glass remelters, battery recyclers |
| Compounders and refiners | Adjust properties to meet customer specification | Resin compounders, alloy producers |
| Converters (Tier 2) | Make components using secondary material | Packaging makers, parts casters, textile spinners |
| OEMs and brands | Specify recycled content and design for recycling | Consumer-goods, automotive, electronics firms |
| Intermediaries | Trade, certify, finance, or coordinate | Material traders, PROs, certification bodies, logistics providers |

Typical coordination arrangements between tiers include:

- **Offtake agreements:** Reprocessors commit to buy graded input, and converters commit to buy secondary material over a fixed term, often with a price formula linked to a virgin-material index.
- **Recycled-content commitments:** Brands specify minimum percentages of secondary material in products.
- **Deposit and fee systems:** Producer fees fund collection and sorting, and deposits create high-purity return streams.
- **Closed-loop partnerships:** An OEM and a reprocessor agree on recovery of the OEM's own scrap or end-of-life products.

### Collection Systems

Collection design sets the **quantity** and **quality** of everything downstream. Higher participation increases quantity, while separation at source increases quality.

| System | Description | Quality of Output | Typical Considerations |
| --- | --- | --- | --- |
| Single-stream kerbside | All recyclables in one bin | Lower purity, more contamination | Convenient; high participation; sorting cost shifts to MRFs |
| Dual-stream | Fibers separate from containers | Moderate | Better paper quality; two collection logistics |
| Source-separated multi-stream | Several bins by material | High | Higher household effort and collection cost |
| Deposit-return system (DRS) | Refundable deposit on containers | Very high, food-grade-capable | High return rates are commonly reported; needs return infrastructure |
| Retail and brand take-back | Products returned to store or manufacturer | High for targeted items | Suits batteries, electronics, textiles, film |
| Commercial and industrial collection | Direct pickup from businesses | Variable to high | Bulk, cleaner streams (cardboard, pallets, production scrap) |
| Dismantler and scrap-yard networks | Vehicles, appliances, equipment | High for metals | Depression of component recovery where tear-down is not done |
| Informal sector collection | Individuals collecting and selling recyclables | Variable | Large share of collection in many regions; integration into formal chains is a policy topic |

### Sorting and Pre-Processing

Sorting converts mixed inputs into streams that reprocessors will accept. Each separation step has a **purity** and **recovery** trade-off.

| Technology | Principle | Typical Use |
| --- | --- | --- |
| Manual picking | Visual identification | Quality control, large items, residual sorting |
| Magnetic separation | Magnetic attraction | Ferrous metals |
| Eddy-current separation | Induced repulsion of conductive non-ferrous metals | Aluminum and other non-ferrous metals |
| Screening (trommel, disc) | Size classification | Separating fines, 2D paper from 3D containers |
| Air classification | Aerodynamic separation of light and heavy | Paper and film from containers |
| Density separation (sink-float, jigging) | Differences in density | Plastics, metals, glass |
| Near-infrared (NIR) optical sorting | Polymer-specific spectral signature | Plastics, paper, cartons |
| Color / hyperspectral sorting | Color or wider spectrum detection | Glass by color, plastics by color |
| X-ray (XRF, XRT) and LIBS | Elemental or density analysis | Metals and alloy sorting, electronics fractions |
| AI and robotic picking | Machine vision with robotic arms | Residual sorting, brand or format recognition |
| Shredding and size reduction | Mechanical breakage | Liberation of materials before separation |
| Washing and delamination | Remove labels, adhesives, food residue, coatings | Plastics, glass, textiles |

Notable technical limits are that carbon-black-pigmented plastics are not reliably detected by standard NIR sensors, multilayer and composite packaging resist mechanical separation, and fine particles are hard to recover.

### Material-Specific Recovery Routes

| Material | Principal Recovery Route | Main Quality or Yield Constraint |
| --- | --- | --- |
| Ferrous metals (steel, iron) | Magnetic sorting, shredding, remelting in electric arc furnaces | Copper and other tramp elements limit achievable steel grades |
| Aluminum | Eddy-current or LIBS/XRF sorting, remelting | Alloy mixing, coatings, oxidation losses, cast and wrought alloy segregation |
| Copper and copper alloys | Sorting, smelting, refining | Mixed-metal contamination, dispersed small items |
| Precious and critical metals in electronics | Dismantling, shredding, pyrometallurgical smelting and refining, hydrometallurgical leaching | Dilute and dispersed elements are often lost in mechanical pre-processing |
| Plastics (mechanical) | Sorting by polymer and color, shredding, washing, extrusion into pellets | Polymer degradation, additives, odor, cross-contamination, regulatory approval for food contact |
| Plastics (chemical) | Pyrolysis, gasification, depolymerization, solvent-based purification | Energy intensity, feedstock tolerance, claim allocation methods, regulatory treatment |
| Paper and board | Pulping, screening, deinking | Fiber shortening limits the number of cycles; contaminants such as adhesives and coatings |
| Glass | Color-sorting, cullet production, remelting | Ceramic, stone, and mixed-color contamination |
| Lithium-ion batteries | Discharge, dismantling, shredding to produce black mass, then pyrometallurgical, hydrometallurgical, or direct recycling | Fire risk, diverse chemistries, changing composition, value depends on cobalt and nickel content |
| Tires | Shredding to crumb, devulcanization, pyrolysis, energy use | Composite structure; limited high-value outlets |
| Textiles | Sorting, mechanical shredding to fiber, chemical fiber regeneration | Blended fibers, dyes, and finishes |
| Construction and demolition waste | Crushing into aggregate, metals removal | Contamination, mixed materials, low unit value |

Energy savings from using secondary material instead of virgin material are largest for metals such as aluminum, where savings of the order of 90% or more are commonly cited. They vary with technology, scrap quality, and system boundaries [Unverified for any specific plant].

#### Closed-Loop and Open-Loop Routing

```mermaid
flowchart TD
    A["Sorted fraction or bale"] --> B{"Meets quality and regulatory spec for original application?"}
    B -- Yes --> C["Closed-loop recycling: same product system"]
    B -- No --> D{"Meets spec for a lower-demand application?"}
    D -- Yes --> E["Open-loop recycling or downcycling"]
    D -- No --> F{"Can chemical recycling or purification restore quality?"}
    F -- Yes --> G["Chemical recycling, depolymerization, refining"]
    F -- No --> H{"Energy content recoverable?"}
    H -- Yes --> I["Energy recovery"]
    H -- No --> J["Disposal"]
    G --> B
```

### Mass Balance and Yield Mathematics

#### Yield Cascade

The overall mass yield of a chain with $n$ stages is the product of stage yields:

$$Y = \prod_{s=1}^{n} \eta_s$$

where $\eta_s$ is the output mass divided by the input mass at stage $s$. The mass lost at stage $s$ is $m_{s-1}(1-\eta_s)$, where $m_{s-1}$ is the stage input mass.

#### Recycling Rate Decomposition

A recycling rate can be decomposed into the efficiency of collection, sorting, and reprocessing:

$$\text{RR} = \eta_c \cdot \eta_s \cdot \eta_r$$

where $\eta_c$ is the share of generated material collected, $\eta_s$ is the sorting recovery, and $\eta_r$ is the reprocessing yield. Official recycling-rate statistics differ in where they measure the quantity (at collection, at sorting input, or at the point of final recycling), so rates from different jurisdictions are not directly comparable without checking definitions.

#### Sorting Purity and Recovery

For a target material in a sorting step:

$$\text{Purity} = \frac{m_{\text{target,out}}}{m_{\text{out}}}, \qquad \text{Recovery} = \frac{m_{\text{target,out}}}{m_{\text{target,in}}}$$

Purity determines the price and acceptability of the output, and recovery determines how much of the target is captured. Pushing for higher purity usually lowers recovery, which creates an economic optimum.

#### Price Sensitivity to Contamination

A simplified linear price model is:

$$p = p_{\text{ref}} \left(1 - \kappa\, c\right)$$

where $p_{\text{ref}}$ is the reference price for a clean grade, $c$ is the contamination fraction, and $\kappa$ is a market-specific sensitivity coefficient [Inference; actual price-quality relationships are often non-linear and specification-based].

#### Material Quality Degradation Across Cycles

If a fraction $\eta$ of material remains usable at equivalent function after each cycle, the total number of use cycles obtained from one unit of material over $n$ recycling loops is:

$$U = \sum_{k=0}^{n} \eta^{k} = \frac{1-\eta^{n+1}}{1-\eta}$$

As $n \to \infty$ with $\eta < 1$, this approaches:

$$U_{\infty} = \frac{1}{1-\eta}$$

For example, $\eta = 0.7$ gives $U_{\infty} \approx 3.33$ uses per unit of material. Raising the loop efficiency from 0.7 to 0.9 raises it to 10 uses, which shows why small yield gains are valuable.

#### Recycled Content

$$\text{RC} = \frac{m_{\text{recycled}}}{m_{\text{total input}}}$$

where $m_{\text{recycled}}$ is the mass of qualifying recycled material in a product and $m_{\text{total input}}$ is the total material mass. Definitions of qualifying recycled material (pre-consumer versus post-consumer) differ across standards and regulations.

### Economics of Recycling Chains

#### Value Model

The net value of a chain over a period is:

$$\pi = \sum_{k} p_k\, m_k + G + S - C_{\text{acq}} - C_{\text{coll}} - C_{\text{sort}} - C_{\text{proc}} - C_{\text{disp}}$$

where $p_k$ and $m_k$ are the price and mass of output $k$, $G$ is gate fees or producer fees received, $S$ is subsidies, $C_{\text{acq}}$ is material acquisition cost, $C_{\text{coll}}$ is collection and transport cost, $C_{\text{sort}}$ is sorting cost, $C_{\text{proc}}$ is reprocessing cost, and $C_{\text{disp}}$ is residue disposal cost.

#### Economic Characteristics

- **Link to virgin prices:** Secondary material is typically priced at a discount or premium to virgin material, so recycling margins follow virgin-material and commodity cycles. Oil prices influence plastics, for example, and ore and energy prices influence metals.
- **Volatility:** Scrap and recyclate prices can swing quickly, so chain partners often use index-linked pricing, floor prices, or fee-supported systems.
- **Scale economies:** Sorting and reprocessing are capital-intensive, so utilization of plant capacity is a main profit driver.
- **Low density:** Many recyclables (film, foam, cartons) are bulky relative to value, so compaction and baling affect transport economics.
- **Fee funding:** Where material value does not cover cost, EPR fees, deposits, or gate fees fund the chain.
- **Grade specifications:** Standardized grades support trade. Examples include scrap-metal specifications from industry associations and the European list of standard grades of recovered paper and board (EN 643).

### Network Design and Logistics

| Design Decision | Considerations |
| --- | --- |
| Number and location of aggregation and sorting sites | Trade-off between transport cost (favors more sites) and scale economies (favors fewer) |
| Densification | Baling, shredding, or compaction before long-distance transport |
| Hub-and-spoke versus direct | Hubs consolidate loads from many small generators |
| Co-location | Sorting and reprocessing on one site reduces handling and transport |
| Reprocessor proximity | Heavy, low-value materials (glass, aggregate) favor local reprocessing |
| High-value flows | Electronics, catalysts, batteries can justify long-distance transport to specialized refiners |
| Cross-border trade | Export markets provide capacity but expose the chain to policy shocks |

Policy and trade conditions can alter chain design rapidly. Examples include China's 2018 restrictions on imports of many types of scrap and waste, which redirected global flows, and the amendments to the Basel Convention that came into force in 2021 and tightened control of plastic waste shipments.

### Policy, Governance, and Standards

Regulations vary by jurisdiction and change over time, so current requirements should be verified.

| Area | Examples |
| --- | --- |
| Extended producer responsibility | National and regional schemes for packaging, electronics, batteries, vehicles, tires; PRO-managed systems |
| Deposit-return mandates | Legislated deposit systems for beverage containers in several regions |
| Recycled-content mandates | Minimum recycled content in packaging and batteries under some regulations |
| Recyclability and design rules | EU packaging regulation (Regulation (EU) 2025/40) with recyclability requirements phased in |
| Battery rules | EU Batteries Regulation ((EU) 2023/1542) with collection, recovery-efficiency, material-recovery, and recycled-content provisions |
| Electronics | WEEE Directive (2012/19/EU) |
| Vehicles | End-of-Life Vehicles Directive (2000/53/EC) |
| Waste classification | Waste Framework Directive (2008/98/EC) and its end-of-waste provisions |
| Cross-border movement | Basel Convention and regional waste-shipment rules |
| Standards and certification | ISO 59000 circular economy family; ISO 14001; ISO 14040/14044 for life cycle assessment; ISO 22095 for chain-of-custody terminology and models; R2 and e-Stewards for electronics recyclers; recycled-content certifications such as the Global Recycled Standard and the Recycled Claim Standard |

#### Chain-of-Custody Models

Claims about recycled content depend on how material is tracked through the chain.

| Model | Description |
| --- | --- |
| Identity preservation | Material is traced separately from source to product |
| Segregation | Certified material is kept apart from other material but may come from mixed sources |
| Controlled blending | Certified and non-certified material are mixed under a specified proportion |
| Mass balance | Quantities of certified input are tracked and allocated to outputs by accounting, not physically |
| Book and claim | Certificates are traded separately from physical material |

Mass-balance allocation is widely used for chemical recycling, where recycled feedstock enters a large integrated process. Rules for allocating the recycled share to specific outputs, and regulatory acceptance of those rules, differ by jurisdiction and are subject to debate.

### Traceability, Data, and Enabling Technology

- **Material and product passports:** Structured records of composition, hazardous substances, and disassembly or recycling instructions. Digital product passports are planned in some regulatory regimes, with timelines varying by product group.
- **Marking and tracers:** Digital watermarks, chemical tracers, or labels intended to improve identification of plastics, packaging, and textiles during sorting [Inference; performance at scale is still under evaluation].
- **Sensor-based and AI sorting:** Improves purity and recovery, especially for residual and complex streams.
- **Weighbridge, scanning, and batch records:** Establish mass balances and support compliance reporting.
- **Digital marketplaces and exchanges:** Match supply and demand of secondary materials and publish grades and prices.
- **Blockchain-based traceability:** Proposed to secure custody records, but benefits depend on data quality at the point of entry [Unverified].

### Design for Recycling

Upstream design determines downstream recovery yield and cost.

| Design Choice | Effect on Recovery |
| --- | --- |
| Mono-material products and packaging | Simplifies sorting and raises purity |
| Compatible polymers, labels, and adhesives | Avoids contamination (for example, PVC labels or sleeves on PET bottles) |
| Detectable colors and additives | Black or carbon-black pigments can prevent NIR detection |
| Avoiding multilayer laminates | Prevents inseparable composites |
| Reversible joining (screws, snap-fits) | Enables non-destructive dismantling |
| Easy-to-remove batteries and components | Lets hazardous or valuable parts be separated early |
| Material labeling and standardized alloys | Improves identification and alloy segregation |
| Reducing hazardous additives | Avoids contamination of secondary material and regulatory restrictions on reuse |
| Design for disassembly of batteries and electronics | Reduces labor and fire risk, raises recovery of critical metals |

### Worked Example

**Example**

A reclaimer processes 1,000 tonnes of collected PET bottles per year. The feed costs $250 per tonne to acquire plus $90 per tonne for collection and transport. Three stages follow, each with a yield (output mass divided by input mass) and a cost per tonne of stage input: sorting (yield 0.85, $60), washing and flaking (yield 0.80, $140), and pelletizing (yield 0.97, $80). Residues cost $40 per tonne to dispose. The pellets sell at $1,300 per tonne in the base case. The program computes the mass balance, margin, break-even price, and sensitivity to sorting yield and pellet price.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Stage:
    name: str
    yield_: float          # output mass / input mass
    cost_per_t_in: float   # $ per tonne of stage input


FEED_T = 1000.0            # tonnes of collected material
ACQ_COST = 250.0           # $ per tonne, purchase price of collected material
COLLECTION_COST = 90.0     # $ per tonne, collection and transport
RESIDUE_COST = 40.0        # $ per tonne of residue disposed


def build_stages(sort_yield=0.85):
    return [
        Stage("Sorting (MRF)", sort_yield, 60.0),
        Stage("Washing and flaking", 0.80, 140.0),
        Stage("Pelletizing", 0.97, 80.0),
    ]


def run_chain(price, sort_yield=0.85):
    mass = FEED_T
    cost = FEED_T * (ACQ_COST + COLLECTION_COST)
    residue = 0.0
    rows = [("Collected feed", mass, 0.0)]
    for s in build_stages(sort_yield):
        out = mass * s.yield_
        loss = mass - out
        residue += loss
        cost += mass * s.cost_per_t_in
        rows.append((s.name, out, loss))
        mass = out
    cost += residue * RESIDUE_COST
    revenue = mass * price
    return rows, mass, residue, cost, revenue


rows, pellets, residue, cost, revenue = run_chain(1300.0)
print(f"{'Stage':<22}{'Output (t)':>12}{'Residue (t)':>14}")
for name, out, loss in rows:
    print(f"{name:<22}{out:>12,.1f}{loss:>14,.1f}")
print()
print(f"Overall mass yield : {pellets / FEED_T:.2%}")
print(f"Total cost         : {cost:,.0f}")
print(f"Revenue            : {revenue:,.0f}")
print(f"Net margin         : {revenue - cost:,.0f}  ({(revenue - cost) / FEED_T:,.2f} per tonne of feed)")
print(f"Break-even price   : {cost / pellets:,.2f} per tonne of pellets")
print()
print(f"{'Sort yield':<12}{'Price 1300':>14}{'Price 1000':>14}{'Price 800':>14}")
for sy in (0.85, 0.75, 0.65):
    vals = []
    for price in (1300.0, 1000.0, 800.0):
        _, _, _, c, r = run_chain(price, sy)
        vals.append(r - c)
    print(f"{sy:<12.2f}" + "".join(f"{v:>14,.0f}" for v in vals))
```

**Output**

```text
Stage                   Output (t)   Residue (t)
Collected feed             1,000.0           0.0
Sorting (MRF)                850.0         150.0
Washing and flaking          680.0         170.0
Pelletizing                  659.6          20.4

Overall mass yield : 65.96%
Total cost         : 587,016
Revenue            : 857,480
Net margin         : 270,464  (270.46 per tonne of feed)
Break-even price   : 889.96 per tonne of pellets

Sort yield        Price 1300    Price 1000     Price 800
0.85                 270,464        72,584       -59,336
0.75                 186,880        12,280      -104,120
0.65                 103,296       -48,024      -148,904
```

The results show two typical features of recovery chains. First, mass yield compounds across stages ($0.85 \times 0.80 \times 0.97 \approx 0.66$), so only about two-thirds of the collected mass becomes saleable product. Second, margin is highly sensitive to both the output price and the sorting yield. At a pellet price of $800 per tonne the chain loses money even at the base yield, which is why index-linked contracts, recycled-content mandates, or fee support often accompany such chains. All figures are illustrative. The model ignores capital cost, by-product revenue (such as caps and labels), price differences between grades, working capital, and inventory.

### Performance Metrics

| Metric | Definition |
| --- | --- |
| Collection rate | Material collected divided by material generated |
| Capture rate | Target material collected divided by target material placed on the market |
| Sorting purity | Target mass in output divided by total output mass |
| Sorting recovery | Target mass in output divided by target mass in input |
| Reprocessing yield | Output mass of secondary material divided by input mass |
| Overall recycling rate | Mass actually recycled divided by mass generated (definition and measurement point must be stated) |
| Residue rate | Residue mass divided by input mass |
| Recycled content | Share of recycled material in a product or material grade |
| Contamination rate | Non-target material share in a bale or stream |
| Throughput and utilization | Tonnes processed per period relative to nameplate capacity |
| Cost per tonne processed | Total operating cost divided by tonnes processed |
| Net margin per tonne | Revenue less cost per tonne of feed |
| Carbon and energy intensity | Emissions or energy per tonne of recovered material |

### Sustainability Assessment

- **Life cycle assessment (LCA):** Compares the impact of secondary material with virgin material across extraction, processing, transport, and use. Results depend on assumptions about what the secondary material displaces.
- **Allocation methods:** The environmental benefit of recycling can be assigned to the producer of the waste, the user of the recycled material, or shared, using approaches such as the cut-off method, end-of-life recycling method, or a circular footprint formula as used in EU product environmental footprint guidance.
- **Quality loss:** Downcycling reduces the displaced virgin material, so benefits are lower than for closed-loop recycling.
- **Transport and process energy:** Long collection routes, washing, and chemical recycling can offset part of the savings [Inference; depends on route and energy mix].
- **Displacement assumption:** Benefits assume that secondary material replaces virgin production rather than adding to total supply.
- **Toxic and legacy substances:** Recycling can concentrate or redistribute restricted substances in older products.

### Risks and Challenges

| Risk | Description | Mitigation |
| --- | --- | --- |
| Price volatility | Secondary-material prices follow virgin commodity markets | Index-linked contracts, price floors, EPR fee support |
| Contamination | Reduces yield, price, and acceptability | Source separation, deposit systems, better sorting, design for recycling |
| Quality gap | Secondary material may not meet specifications for demanding applications | Refining, chemical recycling, tight input specs |
| Weak demand for secondary material | Converters prefer virgin material for price or reliability | Recycled-content mandates, long-term offtake agreements |
| Policy and trade shocks | Import bans or changed rules redirect flows | Domestic capacity, diversified markets |
| Safety hazards | Fires from lithium batteries, hazardous waste exposure | Pre-sorting, safe-handling protocols, specialist processors |
| Regulatory complexity | Waste classification, end-of-waste criteria, permits | Compliance systems, certified partners |
| Data and claim integrity | Overstated recycled-content or recyclability claims | Third-party certification, chain-of-custody systems |
| Capacity gaps | Insufficient reprocessing for particular materials | Investment support, regional planning |
| Leakage and illegal trade | Material diverted into illegal dumping or unsafe processing | Traceability, enforcement, certified downstream audits |

**Key Points**

- A recycling chain converts discarded products and scrap into secondary raw materials through collection, aggregation, sorting, reprocessing, and refining, and reconnects to manufacturers who use that material.
- Recycling is a material-level route that retains less value than product-level recovery and is therefore usually tied to commodity prices.
- Quality at collection, determined by system design (single-stream, source-separated, deposit-return), strongly affects purity, price, and yield downstream.
- Stage yields multiply, so overall mass retention falls quickly across a long chain, and small yield improvements raise margins sharply.
- Closed-loop recycling preserves more value than open-loop or downcycling, and degradation limits how many times material can circulate.
- Economics depend on virgin-material prices, scale, contamination, and fee or policy support.
- Design for recycling, traceability, and robust chain-of-custody models govern both recovery performance and the credibility of recycled-content claims.

**Conclusion**

Recycling and material recovery chains are the last-resort-before-energy layer of circular supply chains. Their performance is governed by a small set of structural factors: the quality and quantity of material captured at collection, the purity and recovery of sorting, the yield and energy intensity of reprocessing, and the demand and price for the resulting secondary material. Networks that align upstream design, collection system, sorting technology, offtake contracts, and traceability across tiers can raise yield, lower cost, and give credibility to recycled-content claims, while those that neglect any link lose value to contamination, residues, and price volatility.

**Related Topics**

- Sorting technology selection and MRF design
- Plastics recycling: mechanical versus chemical routes
- Lithium-ion battery recycling and critical-metals recovery
- Electronic waste processing and urban mining
- Deposit-return systems and extended producer responsibility design
- Chain-of-custody models and recycled-content certification
- Life cycle assessment allocation methods for recycled materials
- Secondary commodity markets, grades, and price indices
- Design for recycling and design for disassembly
- Reverse logistics network design and cross-border waste trade