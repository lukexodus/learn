## Chemicals and Feedstock Networks


### Scope and Purpose

Chemical supply chains convert a small set of raw materials (hydrocarbons, minerals, air, water, electricity, and increasingly biomass and waste) into tens of thousands of products. They do this through a tightly coupled network of continuous-process plants. The network differs from discrete-manufacturing supply chains in five ways:

- **Material transformation dominates.** Mass is converted at fixed stoichiometric and yield ratios, so one product cannot be made without its co-products.
- **Assets are large and rigid.** A single world-scale unit often represents a large share of regional capacity, runs continuously, and shuts down only for planned turnarounds.
- **Transport is often a pipe.** Many intermediates move by dedicated pipeline, which makes the physical network a fixed graph, not a flexible logistics market.
- **Hazard and regulation shape topology.** Toxic, flammable, and cryogenic materials limit storage, routes, and sourcing flexibility.
- **Prices are volatile and linked.** Feedstock, co-product, and product prices move together, so margin depends on spreads, not absolute prices.

This reference covers how the network is structured in tiers, how feedstocks connect to products, how to model it quantitatively, how it is contracted, moved, and regulated, and how resilience and decarbonization change the architecture.

### Tiered Structure of the Chemicals Chain

Two tier conventions are in use, and architects should state which one they mean:

- **Process-stage tiers** number the chain from raw material toward the customer, as used in this reference.
- **OEM-centric tiers** count backward from the brand owner: Tier 1 supplies the OEM directly, Tier 2 supplies Tier 1, and so on. A resin producer might be Tier 3 or Tier 4 from an automaker's viewpoint, while being Tier 4 in the process-stage numbering below.

| Tier | Stage | Typical Nodes | Typical Products | Commercial Character |
| --- | --- | --- | --- | --- |
| 0 | Resource and feedstock sources | Gas fields, oil fields, mines, brine wells, biomass and waste collection | Natural gas, crude oil, NGLs, salt, sulfur, phosphate rock, recycled plastic, CO2 | Commodity, index-priced |
| 1 | Midstream and refining | Gas processing, NGL fractionation, refineries, reformers, pyrolysis, air separation | Ethane, propane, naphtha, reformate, syngas, hydrogen, nitrogen, oxygen | Commodity, hub-priced |
| 2 | Basic (commodity) chemicals | Steam crackers, aromatics complexes, ammonia and methanol plants, chlor-alkali | Ethylene, propylene, butadiene, benzene, toluene, xylenes, ammonia, methanol, chlorine, caustic soda | Cyclical, scale-driven |
| 3 | Intermediates | Oxidation, chlorination, alkylation, and condensation plants | Ethylene oxide, ethylene glycol, EDC and VCM, styrene, phenol, PTA, caprolactam, urea, MDI and TDI | Contract and merchant mix |
| 4 | Polymers, fibers, and specialty or performance chemicals | Polymerization, compounding, formulation plants | PE, PP, PVC, PET, nylons, polyurethanes, epoxy, coatings resins, surfactants, additives, agrochemical actives | Grade-differentiated |
| 5 | Converters, formulators, and channels | Injection molders, film extruders, paint makers, blenders, distributors | Packaging, pipes, paints, adhesives, crop-protection products | Fragmented, service-intensive |
| 6 | End markets | OEMs, brands, farms, construction | Vehicles, electronics, consumer goods, food, buildings | Demand origin |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1012 440" width="100%" role="img">
<title>Chemicals Value Chain Tiers (svg_diagram)</title>
<rect width="1012" height="440" fill="#FFFFFF" />
<text x="20" y="26" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#1A1A1A">Chemicals Value Chain Tiers (svg_diagram)</text>
<g font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#1A1A1A">
<text x="80" y="62">T0 Feedstock</text>
<text x="222" y="62">T1 Midstream</text>
<text x="364" y="62">T2 Basic Chem</text>
<text x="506" y="62">T3 Intermediates</text>
<text x="648" y="62">T4 Polymers</text>
<text x="790" y="62">T5 Converters</text>
<text x="932" y="62">T6 End Markets</text>
</g>
<g fill="#FDE9D9" stroke="#B35C1E" stroke-width="1.5">
<rect x="20" y="72" width="120" height="52" rx="6" />
<rect x="20" y="142" width="120" height="52" rx="6" />
<rect x="20" y="212" width="120" height="52" rx="6" />
<rect x="20" y="282" width="120" height="52" rx="6" />
<rect x="20" y="352" width="120" height="52" rx="6" />
</g>
<g fill="#FFF2CC" stroke="#9C7A00" stroke-width="1.5">
<rect x="162" y="72" width="120" height="52" rx="6" />
<rect x="162" y="142" width="120" height="52" rx="6" />
<rect x="162" y="212" width="120" height="52" rx="6" />
<rect x="162" y="282" width="120" height="52" rx="6" />
<rect x="162" y="352" width="120" height="52" rx="6" />
</g>
<g fill="#E2F0D9" stroke="#3F7D2A" stroke-width="1.5">
<rect x="304" y="72" width="120" height="52" rx="6" />
<rect x="304" y="142" width="120" height="52" rx="6" />
<rect x="304" y="212" width="120" height="52" rx="6" />
<rect x="304" y="282" width="120" height="52" rx="6" />
<rect x="304" y="352" width="120" height="52" rx="6" />
</g>
<g fill="#DDEBF7" stroke="#2F5F98" stroke-width="1.5">
<rect x="446" y="72" width="120" height="52" rx="6" />
<rect x="446" y="142" width="120" height="52" rx="6" />
<rect x="446" y="212" width="120" height="52" rx="6" />
<rect x="446" y="282" width="120" height="52" rx="6" />
<rect x="446" y="352" width="120" height="52" rx="6" />
</g>
<g fill="#E4DFEC" stroke="#5B4A8A" stroke-width="1.5">
<rect x="588" y="72" width="120" height="52" rx="6" />
<rect x="588" y="142" width="120" height="52" rx="6" />
<rect x="588" y="212" width="120" height="52" rx="6" />
<rect x="588" y="282" width="120" height="52" rx="6" />
<rect x="588" y="352" width="120" height="52" rx="6" />
</g>
<g fill="#F8D7E3" stroke="#A33B65" stroke-width="1.5">
<rect x="730" y="72" width="120" height="52" rx="6" />
<rect x="730" y="212" width="120" height="52" rx="6" />
<rect x="730" y="352" width="120" height="52" rx="6" />
</g>
<g fill="#E7E6E6" stroke="#595959" stroke-width="1.5">
<rect x="872" y="72" width="120" height="52" rx="6" />
<rect x="872" y="212" width="120" height="52" rx="6" />
<rect x="872" y="352" width="120" height="52" rx="6" />
</g>
<g stroke="#444444" stroke-width="1.5" marker-end="url(#arr)">
<line x1="140" y1="98" x2="161" y2="98" /><line x1="140" y1="168" x2="161" y2="168" /><line x1="140" y1="238" x2="161" y2="238" /><line x1="140" y1="378" x2="161" y2="378" />
<line x1="282" y1="98" x2="303" y2="98" /><line x1="282" y1="168" x2="303" y2="168" /><line x1="282" y1="238" x2="303" y2="238" /><line x1="282" y1="378" x2="303" y2="378" />
<line x1="424" y1="98" x2="445" y2="98" /><line x1="424" y1="168" x2="445" y2="168" /><line x1="424" y1="238" x2="445" y2="238" /><line x1="424" y1="378" x2="445" y2="378" />
<line x1="566" y1="98" x2="587" y2="98" /><line x1="566" y1="168" x2="587" y2="168" /><line x1="566" y1="238" x2="587" y2="238" /><line x1="566" y1="378" x2="587" y2="378" />
<line x1="708" y1="98" x2="729" y2="98" /><line x1="708" y1="238" x2="729" y2="238" /><line x1="708" y1="378" x2="729" y2="378" />
<line x1="850" y1="98" x2="871" y2="98" /><line x1="850" y1="238" x2="871" y2="238" /><line x1="850" y1="378" x2="871" y2="378" />
</g>
<g stroke="#444444" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)">
<line x1="140" y1="308" x2="161" y2="308" /><line x1="282" y1="308" x2="303" y2="308" /><line x1="424" y1="308" x2="445" y2="308" /><line x1="566" y1="308" x2="587" y2="308" />
<line x1="282" y1="168" x2="303" y2="103" /><line x1="708" y1="168" x2="729" y2="103" />
</g>
<g font-family="Arial, Helvetica, sans-serif" font-size="11" text-anchor="middle" fill="#1A1A1A">
<text x="80" y="94">Ethane &amp;</text><text x="80" y="110">NGLs</text>
<text x="80" y="164">Naphtha &amp;</text><text x="80" y="180">crude oil</text>
<text x="80" y="234">Natural gas</text><text x="80" y="250">(methane)</text>
<text x="80" y="304">Recycled, bio,</text><text x="80" y="320">CO2 sources</text>
<text x="80" y="374">Salt, power,</text><text x="80" y="390">air, water</text>
<text x="222" y="94">NGL</text><text x="222" y="110">fractionation</text>
<text x="222" y="164">Refining &amp;</text><text x="222" y="180">reforming</text>
<text x="222" y="234">Reforming to</text><text x="222" y="250">syngas &amp; H2</text>
<text x="222" y="304">Pyrolysis &amp;</text><text x="222" y="320">bio-refining</text>
<text x="222" y="374">Brine treatment</text><text x="222" y="390">&amp; air separation</text>
<text x="364" y="94">C2/C3 olefins</text><text x="364" y="110">(steam crackers)</text>
<text x="364" y="164">Aromatics</text><text x="364" y="180">(BTX)</text>
<text x="364" y="234">Ammonia &amp;</text><text x="364" y="250">methanol</text>
<text x="364" y="304">Bio/recycled</text><text x="364" y="320">olefins, MeOH</text>
<text x="364" y="374">Chlor-alkali</text><text x="364" y="390">(Cl2, NaOH)</text>
<text x="506" y="94">EO/EG, VCM,</text><text x="506" y="110">styrene, PO</text>
<text x="506" y="164">PTA, phenol,</text><text x="506" y="180">caprolactam</text>
<text x="506" y="234">Urea, nitric acid,</text><text x="506" y="250">formaldehyde</text>
<text x="506" y="304">Drop-in</text><text x="506" y="320">intermediates</text>
<text x="506" y="374">EDC, MDI/TDI,</text><text x="506" y="390">epichlorohydrin</text>
<text x="648" y="94">PE, PP, PVC,</text><text x="648" y="110">PET resins</text>
<text x="648" y="164">Nylon, PC, PU,</text><text x="648" y="180">epoxy resins</text>
<text x="648" y="234">Fertilizers &amp;</text><text x="648" y="250">crop actives</text>
<text x="648" y="304">Certified</text><text x="648" y="320">circular polymers</text>
<text x="648" y="374">Specialty &amp;</text><text x="648" y="390">performance</text>
<text x="790" y="94">Compounders &amp;</text><text x="790" y="110">converters</text>
<text x="790" y="234">Distributors &amp;</text><text x="790" y="250">retail</text>
<text x="790" y="374">Formulators &amp;</text><text x="790" y="390">blenders</text>
<text x="932" y="94">Packaging &amp;</text><text x="932" y="110">construction</text>
<text x="932" y="234">Agriculture &amp;</text><text x="932" y="250">consumer</text>
<text x="932" y="374">Automotive &amp;</text><text x="932" y="390">electronics</text>
</g>
<text x="20" y="428" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Solid arrows: primary material flow. Dashed arrows: cross-feed, or mass-balance-attributed circular flow.</text>
</svg>

### Feedstock Classes and Conversion Routes

A **feedstock** is a raw material converted into the molecular structure of the product. A **fuel** is burned for energy. The distinction matters for accounting, emissions, and certification, because feedstock carbon ends up in the product.

| Feedstock | Origin | Primary Route | Main Outputs | Network Implication |
| --- | --- | --- | --- | --- |
| Ethane | Natural-gas liquids from gas processing | Steam cracking | Ethylene (high yield), little propylene | Advantaged where shale or associated gas is abundant. Creates a "propylene gap." |
| Propane and butane (LPG) | NGLs and refineries | Steam cracking or propane dehydrogenation (PDH) | Ethylene and propylene, or propylene on purpose | Flexible. PDH decouples propylene from ethylene. |
| Naphtha | Refinery or condensate splitters | Steam cracking, catalytic reforming | Olefins, butadiene, pyrolysis gasoline, aromatics | Heavier feed yields more co-products that need outlets. |
| Gas oil and crude | Refineries | Heavy-feed cracking, crude-oil-to-chemicals (COTC) integration | Broad slate, more co-products | Couples refining and chemicals investment. |
| Natural gas (methane) | Gas fields | Steam methane reforming to syngas | Hydrogen, ammonia, methanol | Gas price dominates cash cost. |
| Coal | Mines | Gasification to syngas | Methanol, olefins, glycols, ammonia | Significant in some regions. Carbon-intensive. |
| Bio-ethanol and bio-naphtha | Crops, residues, fats and oils | Dehydration, hydrotreating, cracking | Bio-based ethylene and olefins | Limited by biomass logistics and certification. |
| Pyrolysis oil | Chemical recycling of plastic waste | Fed to crackers as a partial naphtha substitute | Circular olefins (attributed) | Requires a chain-of-custody system. |
| CO2 plus green hydrogen | Capture and electrolysis | Methanol synthesis, then downstream | E-methanol, e-fuels, chemicals | Power-cost and electrolyzer-capacity bound. |
| Salt, water, electricity | Mines, brine wells, grid | Electrolysis | Chlorine, caustic soda, hydrogen | Electricity is a primary cost driver and locks two co-products together. |
| Sulfur, phosphate rock, air | Refining, mines, separation | Acid, fertilizer, and gas production | Sulfuric acid, phosphates, nitrogen, oxygen | Underpins fertilizer and industrial-gas networks. |

**Key Points**

- Feedstock choice sets the co-product slate. Light feeds give mostly ethylene, and heavy feeds give propylene, butadiene, and aromatics.
- A co-product that cannot be sold or consumed internally becomes a constraint on the main product.
- Feedstock and fuel can be the same molecule (natural gas, for example) but are tracked separately.

### Core Process Nodes

#### Steam Cracker (Olefins Complex)

The cracker heats hydrocarbons with steam in furnace coils at high temperature and short residence time, which breaks them into light olefins. It is followed by quench, compression, and cryogenic separation. The architecture-relevant facts are:

- A world-scale unit is often in the range of roughly 1 to 1.5 million tonnes per year of ethylene, though sizes vary by site and technology.
- Furnaces can be designed for feed flexibility (ethane, LPG, naphtha), at the cost of capital and operating complexity.
- Ethylene is rarely moved long distances. Pipelines or refrigerated carriers serve regional grids, so ethylene is effectively a regional commodity.

#### Aromatics Complex

Naphtha reforming and pyrolysis gasoline processing yield benzene, toluene, and xylenes (BTX). Downstream, benzene feeds styrene, cumene (then phenol and acetone), and cyclohexane (then nylon intermediates), while para-xylene feeds purified terephthalic acid (PTA) for polyester.

#### Syngas, Ammonia, and Methanol

Methane or coal is converted to a CO and H2 mixture, which is shaped into hydrogen, ammonia (Haber-Bosch), or methanol. Ammonia then fans out into urea, nitric acid, ammonium nitrate, and caprolactam. Methanol fans out into formaldehyde, acetic acid, olefins, and fuels.

#### Chlor-Alkali

Brine electrolysis produces chlorine, caustic soda, and hydrogen in fixed proportion. Chlorine is difficult to store and ship, so it is consumed close to where it is made, mainly in PVC chains, isocyanates, and epoxy. The coupling to caustic soda is a classic network constraint, quantified in a later section.

#### Industrial Gases

Air separation units supply nitrogen, oxygen, and argon. Pipeline supply from an on-site or nearby plant is common because the supply is continuous and the margin is infrastructure-based.

### Quantitative Foundations

#### Mass Balance at a Node

For any process node $n$ over a period, the conservation relation is:

$$\sum_{a \in \mathrm{in}(n)} q_a = \sum_{a \in \mathrm{out}(n)} q_a + L_n + \Delta I_n$$

where $q_a$ is the mass flow on arc $a$, $L_n$ is losses (flare, purge, waste), and $\Delta I_n$ is the change in inventory. Every feedstock-to-product model should reconcile to this equation, because errors in co-product accounting propagate through the tiers.

#### Yield Vectors

A feed $f$ produces products $p$ in fractions $y_{f,p}$ (weight fraction of feed). The fractions of a feed's products sum to one:

$$\sum_{p} y_{f,p} = 1$$

Actual yields vary with furnace design, severity, feed quality, and recycle policy, so values below are illustrative.

#### Feed Margin and Slate Optimization

The margin of feed $f$ per tonne of feed is:

$$M_f = \sum_{p} y_{f,p}\,\pi_p - c_f - k_f$$

where $\pi_p$ is the product price, $c_f$ the feed cost, and $k_f$ the conversion cost. The feedstock slate is a linear program:

$$\max_{x_f \ge 0} \; \sum_{f} M_f \, x_f \quad \text{subject to} \quad \sum_f x_f \le K, \quad x_f \le A_f$$

where $x_f$ is the feed rate, $K$ the furnace capacity, and $A_f$ the availability of feed $f$. Real planning models add downstream capacity limits per product, furnace-specific constraints, energy, emissions costs, and inventory dynamics.

#### Stoichiometric Anchors

These theoretical (stoichiometric) ratios are lower bounds on actual consumption, since real plants have selectivity losses and utility demands.

| Reaction | Theoretical Ratio |
| --- | --- |
| $\mathrm{N_2 + 3H_2 \rightarrow 2NH_3}$ | About 0.178 t H2 and 0.823 t N2 per t NH3 |
| $\mathrm{2NH_3 + CO_2 \rightarrow CO(NH_2)_2 + H_2O}$ | About 0.567 t NH3 and 0.733 t CO2 per t urea |
| $\mathrm{CO_2 + 3H_2 \rightarrow CH_3OH + H_2O}$ | About 1.37 t CO2 and 0.19 t H2 per t methanol |
| $\mathrm{C_2H_4 + \tfrac{1}{2}O_2 \rightarrow C_2H_4O}$ | About 0.64 t ethylene per t ethylene oxide |
| $\mathrm{C_2H_4 + \tfrac{1}{2}Cl_2 + \tfrac{1}{2}O_2 \rightarrow C_2H_3Cl + H_2O}$ (balanced VCM route) | About 0.45 t ethylene and 0.57 t Cl2 per t VCM or PVC |

#### Chlor-Alkali Coupling

Electrolysis produces caustic soda and chlorine in a fixed mass ratio:

$$\frac{m_{\mathrm{NaOH}}}{m_{\mathrm{Cl_2}}} = \frac{2 \times 39.997}{70.906} \approx 1.128$$

The pair is often called an electrochemical unit (ECU). A plant making 100 kt of chlorine co-produces about 112.8 kt of caustic soda. If chlorine demand (for example, PVC) falls, the producer must either cut output, which strands caustic soda revenue, or find caustic outlets. The two prices therefore move inversely over cycles, and the ECU netback is the economic signal.

#### Safety Stock for Hazardous Intermediates

Where storage is permitted, the safety stock formula is:

$$SS = z\sqrt{L\,\sigma_d^2 + d^2\,\sigma_L^2}$$

where $z$ is the service-level factor, $L$ is mean lead time, $d$ is mean demand, $\sigma_d$ is demand standard deviation, and $\sigma_L$ is lead-time standard deviation. For hazardous or cryogenic materials the regulatory limit on storage often caps the result, so the formula gives a target and the permit gives the ceiling.

#### Take-or-Pay Settlement

$$\text{Invoice} = P \cdot \max\!\left(Q_{\text{taken}},\ \theta\,Q_{\text{contract}}\right)$$

where $P$ is the contract price, $Q_{\text{taken}}$ the volume actually taken, $Q_{\text{contract}}$ the annual contract quantity, and $\theta$ the minimum take fraction. The buyer bears volume risk, and the seller is protected against stranded capacity.

#### Operating Rate

$$U = \frac{Q_{\text{produced}}}{K_{\text{nameplate}}}$$

Commodity margins are strongly nonlinear in $U$ because capacity additions are lumpy. One new world-scale unit can shift regional utilization by several points, which drives the cyclicality of the sector.

### Worked Example: Cracker Feedstock Slate

**Example**

A cracker with 100 kt per period of feed capacity can take ethane or naphtha. Ethane availability is capped at 60 kt per period (for example, by an import terminal or pipeline allocation). The figures below are illustrative and not market data.

| Item | Ethane | Naphtha |
| --- | --- | --- |
| Ethylene yield | 0.80 | 0.30 |
| Propylene yield | 0.01 | 0.15 |
| Butadiene yield | 0.00 | 0.05 |
| Pyrolysis gasoline yield | 0.00 | 0.20 |
| Fuel gas, hydrogen, and other yield | 0.19 | 0.30 |
| Feed cost ($/t) | 250 | 550 |
| Conversion cost ($/t feed) | 100 | 100 |

Product values ($/t): ethylene 1,000; propylene 900; butadiene 1,100; pyrolysis gasoline 700; fuel gas and other 300.

Ethane revenue is $0.80(1000) + 0.01(900) + 0.19(300) = 866$ $/t, so its margin is $866 - 250 - 100 = 516$ $/t. Naphtha revenue is $300 + 135 + 55 + 140 + 90 = 720$ $/t, so its margin is $720 - 550 - 100 = 70$ $/t. Ethane is preferred, but its cap binds, so naphtha fills the remainder.

```python
from scipy.optimize import linprog

prices = {"ethylene": 1000, "propylene": 900, "butadiene": 1100,
          "pygas": 700, "fuel_gas": 300}                   # $/t product
yields = {
    "ethane":  {"ethylene": 0.80, "propylene": 0.01, "butadiene": 0.00,
                "pygas": 0.00, "fuel_gas": 0.19},
    "naphtha": {"ethylene": 0.30, "propylene": 0.15, "butadiene": 0.05,
                "pygas": 0.20, "fuel_gas": 0.30},
}
feed_cost = {"ethane": 250, "naphtha": 550}                # $/t feed
conversion_cost = 100                                      # $/t feed

feeds = ["ethane", "naphtha"]
margin = {
    f: sum(y * prices[p] for p, y in yields[f].items()) - feed_cost[f] - conversion_cost
    for f in feeds
}

capacity_kt = 100.0     # cracker feed capacity per period
ethane_cap_kt = 60.0    # ethane availability per period

res = linprog(
    c=[-margin[f] for f in feeds],          # linprog minimizes, so negate
    A_ub=[[1, 1]], b_ub=[capacity_kt],      # total feed <= capacity
    bounds=[(0, ethane_cap_kt), (0, None)], # ethane limited, naphtha unlimited
    method="highs",
)

x = dict(zip(feeds, res.x))
for f in feeds:
    print(f"{f:8s} margin = {margin[f]:6.0f} $/t | feed = {x[f]:5.1f} kt")
print(f"Total margin = {-res.fun:,.0f} $k")
for p in prices:
    out = sum(x[f] * yields[f][p] for f in feeds)
    print(f"{p:9s} {out:5.1f} kt")
```

**Output**

```text
ethane   margin =    516 $/t | feed =  60.0 kt
naphtha  margin =     70 $/t | feed =  40.0 kt
Total margin = 33,760 $k
ethylene   60.0 kt
propylene   6.6 kt
butadiene   2.0 kt
pygas        8.0 kt
fuel_gas   23.4 kt
```

(Exact spacing may vary slightly with formatting and library version.)

**Interpretation**

- The optimal slate is 60 kt ethane plus 40 kt naphtha, for a total margin of $33.76 million (kt × $/t = $ thousand).
- The ethane advantage is 446 $/t of feed. For naphtha to match ethane at these yields, naphtha cost would need to fall to about $104/t, or ethane cost would need to rise to about $696/t.
- Shifting 40 kt toward naphtha moves 6.0 kt of propylene, 2.0 kt of butadiene, and 8.0 kt of pyrolysis gasoline into the system. The downstream tiers must have capacity to absorb them, which is why a pure feed-margin model is incomplete.
- The model ignores recycle loops, furnace run-length limits, energy and emissions costs, and co-product outlet constraints. Real behavior varies with plant design and operating conditions.

(Logic flow of the slate decision loop follows.)

```mermaid
flowchart TD
    A["Market inputs: feed, product, and co-product prices"] --> B["Compute feed margins from yield vectors"]
    B --> C["Apply constraints: capacity, availability, downstream outlets"]
    C --> D["Solve slate LP"]
    D --> E["Convert slate to feed nominations and purchase orders"]
    E --> F["Schedule furnaces, tanks, and logistics"]
    F --> G["Run plant and measure actual yields"]
    G --> H["Reconcile mass balance and update yield vectors"]
    H --> A
```

### Network Topology Patterns

#### Pattern 1: Integrated Site (Verbund)

An integrated site co-locates many plants so that the products and co-products of one are the feedstocks, utilities, or energy of another. Benefits include no transport for hazardous intermediates, heat and steam integration, shared utilities, and internal balancing of co-products. The cost is concentration: one site incident or outage can cascade through many tiers.

An integrated nitrogen complex illustrates the pattern.

```mermaid
flowchart LR
    subgraph Feed["Feed and Utilities"]
        NG["Natural gas"]
        AIR["Air separation (N2, O2)"]
    end
    subgraph Core["Integrated Site Core"]
        SMR["Steam methane reformer"]
        NH3["Ammonia synthesis"]
        MEOH["Methanol synthesis"]
        UREA["Urea plant"]
        HNO3["Nitric acid"]
        AN["Ammonium nitrate"]
        FORM["Formaldehyde"]
    end
    subgraph Out["Merchant Outputs"]
        UREAP["Granular urea"]
        ANP["AN and CAN fertilizer"]
        UFR["Urea-formaldehyde resins"]
        MEOHP["Methanol sales"]
    end
    NG --> SMR
    SMR -->|"H2"| NH3
    AIR -->|"N2"| NH3
    SMR -->|"CO2 from process gas"| UREA
    NH3 --> UREA
    NH3 --> HNO3
    HNO3 --> AN
    NH3 --> AN
    SMR -->|"syngas"| MEOH
    MEOH --> FORM
    FORM --> UFR
    UREA --> UFR
    UREA --> UREAP
    AN --> ANP
    MEOH --> MEOHP
```

#### Pattern 2: Regional Cluster with Pipeline Grid

Where many producers and consumers sit within a region, shared pipelines for ethylene, propylene, chlorine, hydrogen, nitrogen, and others link plants owned by different companies. The U.S. Gulf Coast (Texas and Louisiana) and the Antwerp-Rotterdam-Rhine corridor are well-known examples, along with large coastal parks such as Jurong Island in Singapore and the Shanghai Chemical Industry Park. A grid offers liquidity and balancing, but it concentrates regional risk (hurricanes, freezes, low river levels) and creates dependence on the pipeline operator's scheduling and balancing rules.

#### Pattern 3: Feedstock-Advantaged Merchant Chain

A producer sited next to a low-cost feed source (for example, ethane near gas processing, or natural gas near a coastal export terminal) sells commodity product into global markets. The architecture emphasizes export logistics (marine terminals, refrigerated storage, parcel and gas carriers), contract structure with distant customers, and exposure to freight and tariff risk.

#### Pattern 4: Tolling and Processing

A toll processor converts customer-owned feedstock for a fee. The customer carries commodity price risk, and the processor carries operating risk. This decouples asset ownership from feedstock ownership and appears in intermediates, specialty chemicals, and contract manufacturing.

#### Pattern 5: Distribution and Channel Layer

Chemical distributors buy bulk lots, then repackage, blend, store, and deliver small quantities with compliance handling and credit. For Tier 5 customers (small formulators, converters, laboratories), the distributor is often the only practical access to Tier 2 to 4 chemicals, so it functions as a logistics and regulatory service.

#### Pattern 6: Multi-Tenant Site with Utility Hub

A site operator provides steam, cooling water, nitrogen, wastewater treatment, emergency response, and infrastructure to tenants. Tenants gain shared-service economics, and the operator earns a fee. Governance (service-level agreements, outage coordination, emergency plans) becomes a core architectural component.

### Logistics and Midstream Infrastructure

| Mode | Typical Materials | Constraints |
| --- | --- | --- |
| Pipeline | Ethylene, propylene, ethane and other NGLs, hydrogen, nitrogen, anhydrous ammonia in some regions, short-haul chlorine | Fixed topology, nomination and balancing rules, third-party access terms |
| Rail tank car | Chlorine, ammonia, LPG, caustic, acids, solvents | Regulated tank-car specifications, routing restrictions for toxic-by-inhalation cargo, fleet availability |
| Road tanker and ISO tank | Specialty and low-volume liquids and gases | Small lot size, driver and route regulation, higher cost per tonne |
| Chemical parcel tanker | Liquid chemicals in segregated tanks | Governed by the International Bulk Chemical (IBC) Code, with cargo-compatibility rules and terminal constraints |
| Gas carrier | LPG, ethane, ethylene, ammonia | Pressurized or refrigerated, with dedicated terminals and cryogenic storage |
| Inland barge | Bulk liquids on rivers (for example, the Rhine and Mississippi) | Water-level sensitivity, which has disrupted flows in dry periods |

**Storage and handling patterns**

- Ethylene is stored refrigerated or in salt caverns where geology permits. Ammonia is stored refrigerated at about -33 °C or pressurized. LPG and NGLs use caverns and pressurized spheres.
- Hazardous inventory limits, set by permits and safety cases, often cap how much buffer a site can hold.
- Custody transfer at pipeline and terminal boundaries relies on metering and tank gauging, commonly following industry measurement standards such as the API Manual of Petroleum Measurement Standards.
- Pipeline nominations (planned volumes by period) and imbalance rules determine who pays when actual flows deviate. Nomination discipline is a core operational process for integrated grids.

### Commercial Architecture

| Instrument | Typical Use | Risk Allocation |
| --- | --- | --- |
| Long-term supply agreement, formula-priced | Pipeline-delivered ethane, ethylene, chlorine, industrial gases | Volume commitment, price tied to an index or cost formula |
| Cost-plus or cost-pass-through | Captive or affiliated transfers, some utilities | Seller recovers cost plus margin, buyer takes cost risk |
| Tolling agreement | Contract processing of customer-owned feed | Customer holds commodity risk, processor holds operating risk |
| Take-or-pay and ship-or-pay | Capacity reservation (plants, pipelines, storage, terminals) | Buyer bears demand risk, supplier protected against stranded assets |
| Spot and monthly contract | Merchant polymers, aromatics, methanol | Full price exposure to the buyer and seller |
| Financial hedges | Swaps and futures on crude, naphtha, natural gas, NGLs | Transfers price risk to financial markets |

Reference prices commonly come from hubs and assessments, such as Henry Hub for natural gas, Mont Belvieu for U.S. NGLs, and regional naphtha assessments, published by price-reporting agencies. Contract formulas specify the index, averaging window, adders, and any collars or floors.

**Design considerations**

- Match contract tenor to asset life. A 20-year plant financed on one-year contracts carries unhedged cycle risk.
- Pass-through clauses should cover feed and energy, or the margin squeeze falls on the converter.
- Force majeure definitions matter for hazardous chains, because a single upset can legitimately interrupt many contracts at once. Review whether pipeline outages, extreme weather, and regulatory shutdowns are covered.

### Risk and Resilience

#### Documented Disruption Patterns

- **Gulf Coast storm and freeze events.** Hurricane Harvey (August 2017) and Winter Storm Uri (February 2021) forced extended outages at U.S. Gulf Coast plants, producing resin and intermediate shortages that propagated to converters and brands.
- **European gas price shock.** After the 2022 gas supply crisis, high natural gas prices curtailed European ammonia and other energy-intensive production, changing import flows.
- **River logistics.** Low water on the Rhine (for example, 2018 and 2022) restricted barge capacity for bulk chemicals.
- **Planned maintenance collisions.** Turnaround schedules are typically multi-year cycles. When several plants in one cluster or grid shut down in the same window, regional supply tightens predictably.

Specific impacts and magnitudes vary by event and are best verified against dated industry reports.

#### Resilience Patterns

| Pattern | Mechanism | Trade-off |
| --- | --- | --- |
| Feed-flexible assets | Crackers that can process ethane, LPG, or naphtha | Higher capital and complexity |
| Strategic storage | Tanks and caverns sized to cover outages | Permit limits, carrying cost, hazard exposure |
| Grid interconnection | Pipeline links between sites and regions | Shared-infrastructure dependency |
| Dual sourcing at Tier 3 to 5 | Qualify a second supplier or grade | Qualification cost, grade differences |
| Multi-tier visibility | Map suppliers beyond Tier 1 for critical materials | Data-sharing and confidentiality friction |
| Scenario testing | Simulate site, port, pipeline, and feed outages | Requires an accurate network model |
| Mutual aid and emergency response | Shared response agreements within a cluster | Governance overhead |

**Key Points**

- Concentration is the dominant architectural risk. Integration reduces transport and cost, and also couples failure modes.
- Single-site, sole-source intermediates deserve explicit Tier 3 and Tier 4 mapping. Many brands do not know who produces their critical intermediates.
- [Inference] Because clusters depend on shared utilities and pipelines, a common-cause event (storm, freeze, power loss) may affect many plants at once, so redundancy within a single cluster protects less than redundancy across regions.

### Regulatory and Compliance Architecture

| Domain | Example Frameworks | Network Impact |
| --- | --- | --- |
| Substance registration and inventory | EU REACH (Regulation (EC) No 1907/2006), U.S. TSCA | Controls who can place a substance on the market, and drives supplier data requirements |
| Classification and communication | GHS, EU CLP (Regulation (EC) No 1272/2008), safety data sheets | Safety data sheets accompany every shipment, and hazard class drives packaging and routing |
| Transport of dangerous goods | UN numbering, ADR and RID (Europe), IMDG (sea), U.S. hazardous materials regulations | Determines allowable modes, routes, documentation, and quantities |
| Major accident prevention | EU Seveso III Directive (2012/18/EU), U.S. OSHA Process Safety Management (29 CFR 1910.119) and EPA Risk Management Program (40 CFR Part 68) | Sets storage and siting constraints and safety-case obligations |
| Dual-use and precursor controls | Chemical Weapons Convention schedules, national precursor and export controls | Screening, licensing, and end-use verification for sensitive chemicals |
| Climate and carbon border measures | Emissions trading schemes and the EU Carbon Border Adjustment Mechanism (CBAM) | Adds carbon cost to feedstock and product flows. Scope and timing are evolving, so verify the current rules. |

Compliance should be treated as architecture, not an afterthought. Substance registration status, hazard classification, and permitted storage can eliminate sourcing and routing options that look feasible on a cost-only model.

### Decarbonization and Circular Feedstocks

#### Pathways

- **Low-carbon hydrogen** (electrolysis, or reforming with carbon capture) feeding ammonia and methanol.
- **Bio-based feedstocks**, such as bio-naphtha and bio-ethanol, introduced into existing crackers or dehydration units.
- **Chemical recycling**, in which pyrolysis oil from waste plastic substitutes part of the naphtha feed.
- **Carbon capture and utilization**, in which captured CO2 is combined with green hydrogen to make methanol and derivatives.
- **Electrified heat**, for example electric crackers, which changes utility and power-grid dependencies.

#### Chain-of-Custody Models

Bio-based and recycled molecules are chemically identical to fossil ones once they enter a shared cracker or reactor, so physical separation is usually impractical. Chain-of-custody systems therefore track attribution administratively.

| Model | Principle | Use Case |
| --- | --- | --- |
| Identity preservation and segregation | Certified material is kept physically separate | Specialty or small-volume products |
| Mass balance (controlled blending) | Certified input is tracked in a ledger, and an equivalent quantity of output is attributed to it within a defined system boundary and time window | Shared, high-volume process units |
| Book and claim | Certificates are traded separately from the physical product | Used by some schemes, with differing rules [Unverified: acceptance varies by scheme and regulation] |

International standard ISO 22095 provides general terminology and models for chains of custody. Certification schemes such as ISCC PLUS apply mass balance to bio-based and recycled content. Attribution rules (for example, proportional or free allocation between products) differ by scheme and jurisdiction, so confirm them with the relevant certification body and regulator.

#### Mass-Balance Ledger Data Model

```sql
CREATE TABLE mb_input_receipt (
  receipt_id             BIGINT PRIMARY KEY,
  site_id                VARCHAR(20)   NOT NULL,
  material_code          VARCHAR(40)   NOT NULL,
  feedstock_class        VARCHAR(20)   NOT NULL
      CHECK (feedstock_class IN ('FOSSIL','BIO','RECYCLED','CCU')),
  sustainability_cert_id VARCHAR(40),
  quantity_t             NUMERIC(14,3) NOT NULL,
  received_at            TIMESTAMP     NOT NULL,
  window_end             TIMESTAMP     NOT NULL   -- end of the reconciliation window
);

CREATE TABLE mb_attribution (
  attribution_id BIGINT PRIMARY KEY,
  receipt_id     BIGINT        NOT NULL REFERENCES mb_input_receipt(receipt_id),
  output_lot_id  VARCHAR(40)   NOT NULL,
  attributed_t   NUMERIC(14,3) NOT NULL CHECK (attributed_t > 0)
);

-- Invariant to enforce in application or trigger logic:
-- for each receipt, SUM(attributed_t) <= quantity_t * scheme_conversion_factor
-- and attributions must fall inside the receipt's reconciliation window.
```

### Digital and Data Architecture

#### Layered View

| Layer | Function | Examples |
| --- | --- | --- |
| Field and control | Measurement and control of the process | Sensors, distributed control systems, flow computers |
| Operations | Data historian, laboratory systems, tank and terminal management | Time-series historians, LIMS, inventory systems |
| Manufacturing execution | Batch genealogy, scheduling, quality release | MES aligned with ISA-95 layering |
| Planning | Integrated margin and slate optimization, supply and demand planning | Refinery and petrochemical LP planners, advanced planning systems |
| Enterprise | Contracts, orders, finance, compliance | ERP, contract management, regulatory systems |
| Exchange | Partner and customer data exchange | EDI, chemical-industry XML standards, safety-data-sheet exchange |

#### Core Master Data

- **Material master:** CAS and EC numbers, grade and specification, UN number, hazard class, GHS classification, storage and transport constraints.
- **Network master:** sites, units, tanks, pipelines, terminals, and permitted connections.
- **Contract and nomination data:** quantities, price formulas, take-or-pay thresholds, nomination windows.
- **Lot and genealogy data:** certificates of analysis, batch lineage, and (where applicable) mass-balance attribution.
- **Carbon data:** product carbon footprints exchanged between partners. Initiatives such as the WBCSD Partnership for Carbon Transparency (PACT) and the Together for Sustainability (TfS) guideline provide common methods and data exchange formats.

#### Network Graph for Disruption Analysis

A material-flow graph supports impact analysis. The example below finds everything downstream of ethylene and checks whether ethylene can still be reached when ethane is lost.

```python
import networkx as nx

G = nx.DiGraph([
    ("ethane", "ethylene"), ("naphtha", "ethylene"), ("naphtha", "propylene"),
    ("ethylene", "polyethylene"), ("ethylene", "ethylene_oxide"), ("ethylene", "edc"),
    ("edc", "vcm"), ("vcm", "pvc"),
    ("ethylene_oxide", "ethylene_glycol"), ("ethylene_glycol", "pet_resin"),
    ("propylene", "polypropylene"),
    ("polyethylene", "packaging_film"), ("pvc", "pipe_and_profiles"),
    ("pet_resin", "bottles"), ("polypropylene", "automotive_parts"),
])

node = "ethylene"
downstream = sorted(nx.descendants(G, node))
print(f"Downstream of {node} ({len(downstream)}): {downstream}")
print(f"Feed redundancy at {node}: {G.in_degree(node)} sources -> {sorted(G.predecessors(node))}")

H = G.copy()
H.remove_node("ethane")
print("Ethylene reachable from naphtha without ethane:", nx.has_path(H, "naphtha", "ethylene"))
```

**Output**

```text
Downstream of ethylene (10): ['bottles', 'edc', 'ethylene_glycol', 'ethylene_oxide', 'packaging_film', 'pet_resin', 'pipe_and_profiles', 'polyethylene', 'pvc', 'vcm']
Feed redundancy at ethylene: 2 sources -> ['ethane', 'naphtha']
Ethylene reachable from naphtha without ethane: True
```

The graph is simplified: it ignores capacities, flows, and lead times. A production model attaches yields, capacities, inventories, and transport arcs to each edge, and runs scenario analysis (remove a node, derate a capacity, delay an arc) to produce a tiered impact report.

### Design Principles and Anti-Patterns

**Principles**

1. **Model the co-product balance, not just the main product.** Propylene, butadiene, pygas, caustic soda, and hydrogen must each have an outlet.
2. **Treat topology as a first-class asset.** Pipelines, caverns, and berths are slow to build, so map them and their access terms explicitly.
3. **Separate feedstock risk, conversion risk, and market risk** in contracts so each is priced and held by the party best placed to manage it.
4. **Plan turnarounds across the network,** not per plant, to avoid synchronized outages in a cluster.
5. **Carry compliance data with the material.** Hazard class, registration status, and certificates should travel with the lot.
6. **Design chain-of-custody ledgers early** if circular or bio-based claims are planned, since retrofitting attribution is difficult.

**Anti-patterns**

- Modeling ethylene as a freely tradeable global commodity when its physical movement is regional.
- Sizing a plant on main-product demand without a co-product outlet plan.
- Mapping only Tier 1 suppliers and discovering Tier 3 concentration during an outage.
- Signing take-or-pay commitments without scenario testing against a demand downturn.
- Counting storage as resilience without checking permit limits and hazard rules.
- Reconciling mass balance only at period end, which hides ledger gaps until audit.

### Architect's Checklist

- Which tier does each node occupy, and what are its feed, co-product, and utility dependencies?
- Which arcs are fixed (pipelines, ports) and which are flexible (road, rail, ship)?
- Where do co-products land, and what happens if that outlet closes?
- What is the storage ceiling for each hazardous material, and who sets it?
- Which contracts carry volume obligations, and under what conditions can they be suspended?
- Which sourcing or routing options are blocked by registration, classification, or dual-use controls?
- If bio-based or recycled claims are made, where is the ledger, and what is the system boundary and time window?

**Key Points**

- Chemicals networks are graphs of fixed assets linked by stoichiometry. Yields and ratios set what can be made, and logistics and regulation set where.
- Feedstock selection determines co-products, so margin depends on spreads and on co-product outlets, not on the headline product price.
- Integrated sites and pipeline clusters lower cost and raise common-cause risk.
- Contracts allocate volume, price, and operating risk, and should match asset life and cycle exposure.
- Resilience requires tier-N visibility, flexible assets, and tested scenarios. Storage is bounded by safety regulation.
- Circular and bio-based flows rely on administrative attribution (mass balance), which makes the data model and audit trail part of the architecture.

**Conclusion**

Chemicals and feedstock networks combine rigid physical assets with commercial and regulatory layers that can shift faster than the plants they govern. A sound architecture starts from the stoichiometric and yield relationships between feedstocks and products, then layers on topology, logistics, contracts, compliance, and data. Quantitative tools such as slate optimization, mass-balance reconciliation, and graph-based impact analysis turn that structure into decisions, while a disciplined view of co-products, concentration, and chain of custody keeps the design resilient as feedstocks and regulations evolve.

**Related Topics**

- Refinery and petrochemical integration (COTC) architecture
- Ammonia, urea, and fertilizer supply chain design
- Chlor-alkali and PVC value chain balancing
- Polymer supply chains and resin-grade logistics
- Specialty chemicals and contract manufacturing networks
- Chemical distribution and Tier 5 channel architecture
- Hazardous materials transport and terminal design
- Industrial gas and utility hub networks
- Hydrogen and e-fuel feedstock infrastructure
- Chemical recycling and circular feedstock chain of custody
- Product carbon footprint data exchange across tiers
- Integrated planning and scheduling models for process industries
- Turnaround coordination and cluster-level resilience planning
- Supply chain risk mapping for sole-source intermediates