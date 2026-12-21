## Circular Economy Principles and the Butterfly Diagram


### Overview

A **circular economy (CE)** is an economic model that decouples economic activity from the consumption of finite resources by designing out waste and pollution, keeping products and materials in use at their highest value, and regenerating natural systems. It contrasts with the **linear economy** ("take-make-dispose"), in which resources are extracted, converted into products, used, and discarded.

The **butterfly diagram**, popularized by the Ellen MacArthur Foundation (EMF), is the canonical visual model of a circular economy. Its two "wings" represent two fundamentally different material cycles:

- The **technical cycle** (right wing): finite materials (metals, polymers, minerals, electronics) circulated through sharing, maintenance, reuse, refurbishment, remanufacturing, and recycling.
- The **biological cycle** (left wing): biodegradable materials (food, fibers, wood) returned to the biosphere through cascading, anaerobic digestion, composting, and regeneration.

Within a Digital Maturity and Sustainability context, circularity applies to hardware (devices, servers, network equipment), to data infrastructure lifecycles, and to the digital tools (material passports, digital product passports, tracking platforms) that make circular flows measurable.

**Key Points**

- Circularity is a **systems design approach**, not only a recycling program; recycling is among the lowest-value loops.
- The **inner loops** (maintain, reuse, refurbish) retain more embedded value, energy, and labor than the outer loops (recycle).
- Circular strategies reduce raw material demand and waste, and often reduce GHG emissions, but benefits must be verified through life cycle assessment because trade-offs exist.
- The technical and biological cycles must be kept separate: mixing materials (for example, bio-based fibers bonded with plastic) can prevent both from circulating.

---

### Foundational Concepts

| Concept | Definition |
| --- | --- |
| **Linear economy** | Take-make-dispose model with one-way material flow |
| **Circular economy** | System that designs out waste, keeps materials in use, and regenerates natural systems |
| **Technical nutrients** | Non-biodegradable materials designed to circulate at high quality without entering the biosphere |
| **Biological nutrients** | Biodegradable materials designed to safely return to the biosphere |
| **Cradle-to-cradle (C2C)** | Design philosophy treating materials as nutrients circulating in biological or technical metabolisms |
| **Value retention** | Preserving the functional and economic value of products and materials as long as possible |
| **Loop** | A pathway that returns a product or material to use (reuse, remanufacture, recycle, etc.) |
| **Cascading** | Sequential use of a material for successively lower-value applications before final return to the biosphere |
| **Downcycling** | Recycling into a lower-quality or lower-value application |
| **Upcycling** | Conversion of waste into products of higher value or quality |
| **Closed-loop vs. open-loop recycling** | Closed: material returns to the same product type. Open: material is used in a different product system |
| **Product-as-a-service (PaaS)** | Business model where the provider retains ownership and sells function or performance rather than the product |
| **Material circularity** | Extent to which material inflows are recycled/renewable and outflows are recovered |
| **Extended producer responsibility (EPR)** | Policy making producers responsible for post-consumer management of their products |
| **Rebound effect** | Efficiency or cost reductions that increase consumption and offset environmental gains |
| **Digital product passport (DPP)** | Structured, digitally accessible record of a product's composition, origin, and end-of-life information |

---

### The Three Core Principles

The EMF framework organizes circular economy around three principles, each addressing a root cause of the linear model's problems.

| Principle | Goal | Typical Actions |
| --- | --- | --- |
| **1. Eliminate waste and pollution** | Treat waste and pollution as design flaws | Material selection, toxic-substance elimination, design for durability, packaging redesign, resource-efficient processes |
| **2. Circulate products and materials (at their highest value)** | Keep materials in use through multiple lifecycles | Maintenance, reuse, refurbishment, remanufacturing, recycling, composting, anaerobic digestion |
| **3. Regenerate nature** | Move from extractive to restorative systems | Regenerative agriculture, return of biological nutrients to soils, renewable energy, ecosystem restoration |

These principles are supported by three enabling conditions commonly cited alongside them: **design** (decisions at design stage determine most downstream impacts), **renewable energy** (circular systems should be powered by renewable sources), and **systemic collaboration** (value chains, policy, finance, and data sharing).

```mermaid
flowchart TD
    A[Circular Economy] --> B[Design out waste and pollution]
    A --> C[Keep products and materials in use]
    A --> D[Regenerate natural systems]
    B --> B1[Eliminate toxic materials]
    B --> B2[Design for durability and disassembly]
    B --> B3[Resource-efficient production]
    C --> C1[Inner loops: maintain, reuse, refurbish]
    C --> C2[Outer loops: remanufacture, recycle]
    C --> C3[Business models: sharing, leasing, PaaS]
    D --> D1[Return biological nutrients to soil]
    D --> D2[Renewable energy and inputs]
    D --> D3[Restore ecosystems]
```

---

### The Butterfly Diagram

#### Structure

The butterfly diagram has a central **body** (the economy's sources and activities) with two wings:

- **Left wing: biological cycle**, shown as a regeneration loop with sequential value-retention stages, from the consumer/user outward: *cascades, biochemical feedstock, anaerobic digestion/composting, extraction of biochemical feedstock*, returning to *regeneration* of nature and then to farming and collection.
- **Right wing: technical cycle**, shown as nested loops from innermost (highest value retention) to outermost: *share, maintain/prolong, reuse/redistribute, refurbish/remanufacture, recycle*.
- **Leakage** (arrows exiting at the bottom) represents residual flows to landfill, incineration, or energy recovery, which a circular system seeks to minimize.
- **Renewable energy** underpins the whole system.

#### Diagram (Plain Text Representation)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="sans-serif">
<title>Butterfly Diagram of the Circular Economy (svg_diagram)</title>
<rect x="0" y="0" width="760" height="460" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Circular Economy Butterfly Diagram (svg_diagram)</text>

<ellipse cx="190" cy="215" rx="150" ry="120" fill="#eaf6e4" stroke="#4e9a2f" stroke-width="2" />
<text x="190" y="105" text-anchor="middle" font-size="13" font-weight="bold" fill="#2e6b1a">Biological Cycle</text>
<text x="190" y="150" text-anchor="middle" font-size="12" fill="#2e6b1a">Cascades</text>
<text x="190" y="175" text-anchor="middle" font-size="12" fill="#2e6b1a">Biochemical feedstock</text>
<text x="190" y="200" text-anchor="middle" font-size="12" fill="#2e6b1a">Anaerobic digestion / Composting</text>
<text x="190" y="225" text-anchor="middle" font-size="12" fill="#2e6b1a">Extraction of biochemicals</text>
<text x="190" y="260" text-anchor="middle" font-size="12" font-weight="bold" fill="#2e6b1a">Regeneration of nature</text>
<text x="190" y="285" text-anchor="middle" font-size="11" fill="#2e6b1a">Farming / Collection</text>

<ellipse cx="570" cy="215" rx="150" ry="120" fill="#e6eefa" stroke="#2c6fb7" stroke-width="2" />
<ellipse cx="570" cy="215" rx="115" ry="90" fill="#d7e5f7" stroke="#2c6fb7" />
<ellipse cx="570" cy="215" rx="80" ry="62" fill="#c6dbf3" stroke="#2c6fb7" />
<ellipse cx="570" cy="215" rx="45" ry="34" fill="#b3cff0" stroke="#2c6fb7" />
<text x="570" y="105" text-anchor="middle" font-size="13" font-weight="bold" fill="#1d4f87">Technical Cycle</text>
<text x="570" y="205" text-anchor="middle" font-size="11" fill="#1d4f87">Share</text>
<text x="570" y="222" text-anchor="middle" font-size="11" fill="#1d4f87">Maintain</text>
<text x="570" y="160" text-anchor="middle" font-size="11" fill="#1d4f87">Reuse / Redistribute</text>
<text x="570" y="136" text-anchor="middle" font-size="11" fill="#1d4f87">Refurbish / Remanufacture</text>
<text x="570" y="318" text-anchor="middle" font-size="11" fill="#1d4f87">Recycle (outermost loop)</text>

<rect x="340" y="120" width="80" height="190" rx="12" fill="#f5f5f5" stroke="#555" stroke-width="2" />
<text x="380" y="170" text-anchor="middle" font-size="11" fill="#333">Parts</text>
<text x="380" y="190" text-anchor="middle" font-size="11" fill="#333">Products</text>
<text x="380" y="210" text-anchor="middle" font-size="11" fill="#333">Services</text>
<text x="380" y="240" text-anchor="middle" font-size="11" fill="#333">Users /</text>
<text x="380" y="256" text-anchor="middle" font-size="11" fill="#333">Consumers</text>

<line x1="380" y1="310" x2="380" y2="360" stroke="#b03a2e" stroke-width="2" />
<polygon points="372,360 388,360 380,374" fill="#b03a2e" />
<text x="380" y="392" text-anchor="middle" font-size="12" fill="#b03a2e">Leakage: landfill, incineration, pollution (minimize)</text>

<rect x="140" y="418" width="480" height="26" rx="6" fill="#fff6d6" stroke="#c9a300" />
<text x="380" y="436" text-anchor="middle" font-size="12" fill="#6b5600">Renewable energy powers the system</text>
</svg>

#### Reading the Diagram

| Region | Meaning |
| --- | --- |
| **Left wing (biological)** | Biodegradable materials circulate through cascading and return to soils |
| **Right wing (technical)** | Finite materials circulate through nested loops, with inner loops preferred |
| **Centre** | Parts, products, and services delivered to users |
| **Bottom arrow (leakage)** | Residual flows that exit the circular system |
| **Base (renewable energy)** | Energy source assumed to be renewable |

**Key Points**

- **Inner loops are preferred** because they retain more embedded value (materials, energy, labor, and manufacturing effort) and typically require less additional processing.
- A loop is "tight" when it requires little reprocessing and "wide" when it requires substantial transformation.
- The biological cycle emphasizes **regeneration**, not merely harmless disposal.

---

### The Technical Cycle in Detail

| Loop (inner to outer) | Description | Value Retention | Example |
| --- | --- | --- | --- |
| **Share** | Multiple users access the same asset | Highest utilization per unit of material | Shared vehicles, coworking space, shared servers |
| **Maintain / prolong** | Regular upkeep and repair extend product life | Very high | Equipment servicing, software updates extending device support |
| **Reuse / redistribute** | Product passes to another user with minimal processing | High | Second-hand device resale |
| **Refurbish** | Restore a product to good working order, with component replacement | High | Refurbished laptops |
| **Remanufacture** | Rebuild to as-new specification using standardized processes and warranty | Moderate to high | Remanufactured engines, printer cartridges, networking gear |
| **Recycle** | Break down materials to recover raw material | Lowest of the loops, but retains material | Metal recovery from e-waste |

#### The Waste Hierarchy and "R" Frameworks

The circular economy aligns with and extends the **waste hierarchy** (prevention, preparation for reuse, recycling, other recovery, disposal). Widely used "R-strategy" ladders (for example, 9R) order strategies by circularity:

| Priority | Strategy | Meaning |
| --- | --- | --- |
| **Smarter use and manufacture** | Refuse, Rethink, Reduce | Avoid the product, intensify its use, or use fewer resources |
| **Extend lifespan** | Reuse, Repair, Refurbish, Remanufacture, Repurpose | Keep products and parts in use |
| **Useful application of materials** | Recycle, Recover | Recover materials or energy |

Higher-priority strategies generally avoid more resource use, although the actual environmental outcome depends on context, so life cycle assessment is advised to validate [Inference].

#### Example: Value Retained by Loop Choice

A device has a material value (raw materials) of 20 and an embedded manufacturing value (energy, labor, assembly) of 80, giving a total embedded value of 100.

| Loop | Approx. value retained [Inference: illustrative, not empirical] |
| --- | --- |
| Reuse | About 90 (small cleaning and logistics loss) |
| Refurbish | About 75 (parts replaced, labor added) |
| Remanufacture | About 65 |
| Recycle | About 15 to 20 (primarily material value; manufacturing value lost) |

The illustration shows why recycling, which recovers only material value, ranks below the inner loops.

---

### The Biological Cycle in Detail

| Stage | Description | Example |
| --- | --- | --- |
| **Regenerative production** | Producing biological inputs while restoring soil and ecosystems | Regenerative agriculture, agroforestry |
| **Cascading** | Using biological material in sequential, descending-value applications | Cotton garment, then insulation, then compost |
| **Biochemical extraction** | Extracting higher-value compounds from biomass before final return | Extracting pigments or fibers from agricultural residue |
| **Anaerobic digestion** | Microbial breakdown without oxygen yielding biogas and digestate | Food waste to biogas and fertilizer |
| **Composting** | Aerobic decomposition into soil amendment | Organic waste to compost |
| **Return to biosphere** | Nutrients re-enter soils and ecosystems | Digestate application on fields |

**Key Points**

- Biological materials must be **free of contaminants** (such as toxic additives or microplastics) to return safely.
- "Biodegradable" claims should specify the conditions and timeframe (industrial composting vs. home composting vs. natural environment), since performance differs.

#### Anaerobic Digestion Yield Estimate

The biogas energy from a substrate can be estimated as:

$$E_{biogas} = m_{VS} \times Y_{CH_4} \times LHV_{CH_4}$$

where $m_{VS}$ is the mass of volatile solids digested, $Y_{CH_4}$ is the methane yield per unit of volatile solids, and $LHV_{CH_4}$ is the lower heating value of methane (about 9.97 kWh per standard m³).

**Example**

A facility digests 100 t of food waste per month with 25% total solids content and 90% of solids volatile, giving $m_{VS} = 100 \times 0.25 \times 0.90 = 22.5$ t. Assuming a methane yield of 400 m³ per tonne of volatile solids:

$$V_{CH_4} = 22.5 \times 400 = 9{,}000 \text{ m}^3$$



$$E_{biogas} = 9{,}000 \times 9.97 \approx 89{,}730 \text{ kWh per month}$$

(Illustrative. Real yields depend on feedstock composition, process conditions, and digester design; the 400 m³/t figure is an assumed value.)

---

### Circular Business Models

| Model | Description | Circular Mechanism |
| --- | --- | --- |
| **Circular supplies** | Renewable, recyclable, or biodegradable inputs replace virgin materials | Eliminates virgin extraction |
| **Resource recovery** | Waste streams are captured as inputs | Industrial symbiosis, take-back |
| **Product life extension** | Repair, upgrade, resale, and remanufacture | Inner-loop value retention |
| **Sharing platforms** | Increase utilization of assets | Fewer units needed per user |
| **Product-as-a-service (PaaS)** | Provider retains ownership and sells outcomes (for example, per unit of light, per page printed, per compute hour) | Aligns provider incentives with durability and recovery |

#### Product-as-a-Service Economics

Under PaaS, the provider's lifetime economics improve with longer product life and recovery:

$$\pi = \sum_{t=1}^{n} \frac{R_t - C_{O\&M,t}}{(1+r)^t} - C_{cap} + \frac{V_{residual}}{(1+r)^n}$$

where $R_t$ is service revenue in year $t$, $C_{O\&M,t}$ is operating and maintenance cost, $C_{cap}$ is the capital cost of the asset, and $V_{residual}$ is residual value from reuse, remanufacture, or material recovery at end of the contract.

**Example**

A provider supplies 100 network devices under a service contract. Each device costs 1,000 to build. Service revenue is 300 per device per year, O&M is 60 per year, the contract runs 5 years, and the discount rate is 8%. Residual value after take-back and remanufacturing is 250 per device (versus 40 as scrap).

Annuity factor for 5 years at 8%: $\dfrac{1 - 1.08^{-5}}{0.08} \approx 3.9927$.

- PV of net service cash flow per device: $(300 - 60) \times 3.9927 \approx 958.2$
- PV of residual (remanufacture): $250 / 1.08^5 = 250 / 1.4693 \approx 170.2$
- PV of residual (scrap): $40 / 1.4693 \approx 27.2$

$$\pi_{remanufacture} = 958.2 - 1{,}000 + 170.2 = 128.4 \text{ per device}$$



$$\pi_{scrap} = 958.2 - 1{,}000 + 27.2 = -14.6 \text{ per device}$$

**Output**

| Residual route | Profit per device (PV) | Total for 100 devices |
| --- | --- | --- |
| Remanufacture | +128.4 | +12,840 |
| Scrap | -14.6 | -1,460 |

Recovering value at end of life turns an unprofitable contract into a profitable one in this illustration, which shows why ownership retention encourages design for recovery. (Illustrative figures.)

---

### Design Principles for Circularity

| Principle | Description |
| --- | --- |
| **Design for durability** | Robust components, upgradeability, long support periods |
| **Design for repair and maintenance** | Modular parts, accessible fasteners, available spare parts, repair documentation |
| **Design for disassembly** | Reversible joints, standardized fasteners, labeled materials |
| **Design for remanufacture** | Standard interfaces, wear-part replaceability |
| **Design for recycling** | Mono-materials, minimal composites, compatible material combinations, no contaminating additives |
| **Material selection** | Renewable, recycled, non-toxic, and abundant materials |
| **Design for modularity and upgradeability** | Replace failing or outdated modules without discarding the whole |
| **Dematerialization** | Reduce material use per unit of function |
| **Design for data and traceability** | Material passports, serialization, standardized data |

**Key Points**

- A large share of a product's lifecycle environmental impact is commonly said to be determined at the design stage [Unverified for the exact proportion, which varies by product].
- Design for longevity must be weighed against efficiency improvements: replacing a very inefficient device with a more efficient one may be better overall than keeping it, and this depends on energy use, grid carbon intensity, and embodied emissions.

#### Replace-or-Keep Break-Even

Replacing a device is justified from a carbon perspective when the operational saving over the remaining life exceeds the embodied emissions of the new device:

$$\left( P_{old} - P_{new} \right) \times h \times EF \times T_{rem} > E_{embodied,new}$$

where $P$ is power draw, $h$ is annual operating hours, $EF$ is the electricity emission factor, $T_{rem}$ is remaining useful years, and $E_{embodied,new}$ is the embodied emissions of the new device.

**Example**

An old server draws 400 W and a new one draws 250 W, both run 8,760 h/yr, the grid factor is 0.55 kg/kWh, and the new server's embodied emissions are 1,200 kg $\text{CO}_2\text{e}$.

$$\Delta P = 0.150 \text{ kW}, \quad \text{Annual saving} = 0.150 \times 8{,}760 \times 0.55 \approx 722.7 \text{ kg/yr}$$



$$\text{Break-even} = \frac{1{,}200}{722.7} \approx 1.66 \text{ years}$$

If the new server will operate for 5 years, net savings are $5 \times 722.7 - 1{,}200 \approx 2{,}414$ kg $\text{CO}_2\text{e}$, so replacement is favorable on carbon terms in this case. On a cleaner grid (for example, 0.10 kg/kWh) the annual saving falls to about 131 kg and break-even extends to about 9.1 years, at which point keeping the old server (or reusing it elsewhere) can be the better choice. (Illustrative; ignores utilization differences, performance changes, cooling overhead, and reuse value of the old unit.)

---

### Measuring Circularity

#### Material Flow Indicators

| Indicator | Definition |
| --- | --- |
| **Circular material use rate (CMU)** | Share of material used in the economy that comes from recycled waste |
| **Recycled content** | Share of recycled input in a product |
| **Recovery / collection rate** | Share of end-of-life products collected for treatment |
| **Recycling rate** | Share of waste actually recycled (definitions vary between input-based and output-based) |
| **Resource productivity** | Economic output per unit of material consumed |
| **Waste generation intensity** | Waste per unit output |

#### Material Circularity Indicator (MCI)

The MCI (developed by the Ellen MacArthur Foundation with Granta Design) measures how restorative the material flows of a product are. The core logic is:

- **Linear Flow Index (LFI)**: proportion of material flowing in a linear (virgin in, waste out) fashion.

$$LFI = \frac{V + W}{2M + \dfrac{W_F - W_C}{2}}$$

where $V$ is virgin feedstock mass, $W$ is unrecoverable waste mass, $M$ is product mass, $W_F$ is waste from recycling-process inefficiency at the feedstock stage, and $W_C$ is waste from the end-of-life recycling process.

- The product-level MCI is then:

$$MCI = \max\left( 0,\; 1 - LFI \times F(X) \right)$$

where $F(X) = \dfrac{0.9}{X}$ is a utility factor depending on the product's utility $X$ (its lifetime and intensity of use relative to an industry average). $MCI$ ranges from 0 (fully linear) to 1 (fully circular).

[Inference: the above is a simplified summary; the exact definition, including the handling of $W_F$, $W_C$, and the utility factor, should be taken from the original MCI methodology.]

**Example (simplified, ignoring recycling-process waste)**

A product with mass 10 kg uses 8 kg virgin feedstock and sends 7 kg to unrecoverable waste. With $W_F = W_C = 0$:

$$LFI = \frac{8 + 7}{2 \times 10} = 0.75$$

For average utility $X = 1$, $F(X) = 0.9$:

$$MCI = 1 - 0.75 \times 0.9 = 0.325$$

If the design is improved so that virgin feedstock is 3 kg and unrecoverable waste is 2 kg:

$$LFI = \frac{3 + 2}{20} = 0.25, \qquad MCI = 1 - 0.25 \times 0.9 = 0.775$$

If, in addition, durability doubles (utility $X = 2$, so $F(X) = 0.45$), then:

$$MCI = 1 - 0.25 \times 0.45 = 0.8875$$

#### Digital Circularity Indicators for IT

| Indicator | Definition |
| --- | --- |
| **Average device lifetime (years)** | Mean in-service life of hardware |
| **Reuse / refurbishment rate** | Share of retired devices redeployed or resold |
| **E-waste diverted from landfill** | Mass of devices reused or recycled via certified channels |
| **Repairability score** | Rating of ease of repair (regional schemes exist) |
| **Share of modular/upgradeable assets** | Proportion of fleet that can be upgraded rather than replaced |

---

### Circular Economy in Digital Operations

Digital organizations interact with circularity across hardware, facilities, and data.

| Area | Circular Practice | Considerations |
| --- | --- | --- |
| **End-user devices** | Extend life through repair and upgrades; resell or donate retired devices after certified data erasure | Data security, software support windows |
| **Servers and network gear** | Redeploy to lower-intensity workloads, refurbish, remanufacture, return to vendor take-back | Energy efficiency of old hardware vs. embodied emissions |
| **Procurement** | Specify repairability, take-back, recycled content, and long support periods | Total cost of ownership and supplier capability |
| **Data centers** | Heat reuse, water reuse, modular design, component-level repair | Local demand for recovered heat |
| **Software** | Efficient, backward-compatible software that runs on older hardware | Engineering effort and security |
| **Device-as-a-service** | Lease model with provider-managed refresh and recovery | Contract lock-in and exit terms |
| **E-waste management** | Use certified recyclers with documented material recovery | Chain-of-custody and downstream verification |
| **Digital product passports and asset registers** | Track component origin, composition, and repair history | Data standards and adoption |

**Example: Fleet Lifetime Extension**

An organization purchases 500 laptops every 3 years. Each has embodied emissions of 300 kg $\text{CO}_2\text{e}$. Extending the refresh cycle to 5 years (with repair and battery replacement) changes annualized embodied emissions:

$$\text{Annualized (3-year)} = \frac{500 \times 300}{3} = 50{,}000 \text{ kg/yr}$$



$$\text{Annualized (5-year)} = \frac{500 \times 300}{5} = 30{,}000 \text{ kg/yr}$$

The saving is 20,000 kg (20 t) $\text{CO}_2\text{e}$ per year, before accounting for repair parts and any efficiency differences in the older devices. If 40% of the retired laptops are then refurbished and reused externally, they displace new purchases elsewhere, although the displacement effect depends on market behavior [Inference]. (Illustrative.)

---

### Policy and Standards Landscape

Frameworks, standards, and regulations relevant to circularity are evolving, and current texts and status should be verified [Unverified for current status of each].

| Instrument | Focus |
| --- | --- |
| **ISO 59000 family (circular economy)** | Terminology, principles, measurement and assessment guidance for circular economy |
| **EU Circular Economy Action Plan** | Policy framework, including sustainable product policy |
| **EU Ecodesign for Sustainable Products Regulation (ESPR)** | Product design requirements including durability, repairability, and digital product passports |
| **EU Waste Electrical and Electronic Equipment (WEEE) Directive** | E-waste collection and recovery targets |
| **Extended producer responsibility schemes** | Producer financing of collection and recycling in many jurisdictions |
| **Right-to-repair legislation** | Access to spare parts, tools, and repair information |
| **Basel Convention** | Controls on transboundary movements of hazardous wastes, relevant to e-waste exports |
| **Extended supplier and material reporting rules** | Chemical, recycled-content, and traceability disclosures |
| **National waste and resource strategies** | Targets for waste reduction and recycling; varies by country |

In the Philippines context, solid waste management and EPR obligations are governed by national law and implementing rules, whose specific provisions and thresholds should be verified with the relevant agency [Unverified].

---

### Implementation Roadmap

```mermaid
flowchart TD
    A[Baseline: map material flows, assets, and waste] --> B[Identify hotspots by mass, cost, and impact]
    B --> C[Set circularity objectives and metrics]
    C --> D[Prioritize strategies: refuse, reduce, reuse, repair, recycle]
    D --> E[Redesign procurement and product specifications]
    E --> F[Pilot loops: take-back, refurbishment, PaaS, sharing]
    F --> G[Track data: asset registers, material passports]
    G --> H[Measure outcomes: LCA, MCI, waste, cost, emissions]
    H --> I{Meeting objectives?}
    I -->|Yes| J[Scale and embed in policy and contracts]
    I -->|No| K[Adjust design, partners, or business model]
    K --> D
    J --> L[Report and engage stakeholders]
```

**Steps in practice**

1. **Map material and asset flows**: Inventory what is purchased, how long it is used, and where it goes at end of life.
2. **Find hotspots**: Rank by mass, cost, scarcity, toxicity, and GHG impact.
3. **Apply the strategy ladder**: Prefer avoiding, intensifying use, extending life, and reusing before recycling.
4. **Change procurement**: Include repairability, durability, take-back, recycled content, and spare-part availability in specifications and evaluation criteria.
5. **Build reverse logistics**: Collection, sorting, grading, data erasure, refurbishment, and certified recycling.
6. **Engage partners**: Suppliers, repairers, recyclers, and customers.
7. **Measure and verify**: Use consistent indicators, and validate environmental claims with life cycle assessment.
8. **Embed**: Update policies, contracts, budgets, and incentives.

---

### Implementation: Circularity Calculations in Code

**Example**

```python
from dataclasses import dataclass

def linear_flow_index(virgin: float, waste: float, mass: float,
                      wf: float = 0.0, wc: float = 0.0) -> float:
    # simplified Linear Flow Index (EMF MCI style)
    return (virgin + waste) / (2 * mass + (wf - wc) / 2)

def mci(lfi: float, utility: float = 1.0) -> float:
    f = 0.9 / utility
    return max(0.0, 1 - lfi * f)

def replace_breakeven_years(p_old_kw: float, p_new_kw: float, hours: float,
                            ef_kg_per_kwh: float, embodied_new_kg: float) -> float:
    annual_saving = (p_old_kw - p_new_kw) * hours * ef_kg_per_kwh
    return embodied_new_kg / annual_saving

def annualized_embodied(units: int, embodied_kg: float, years: float) -> float:
    return units * embodied_kg / years

def paas_profit_pv(revenue: float, om: float, capex: float,
                   residual: float, years: int, r: float) -> float:
    annuity = (1 - (1 + r) ** -years) / r
    return (revenue - om) * annuity - capex + residual / (1 + r) ** years

# Material Circularity Indicator examples
lfi_before = linear_flow_index(virgin=8, waste=7, mass=10)
lfi_after = linear_flow_index(virgin=3, waste=2, mass=10)
print(f"MCI before:           {mci(lfi_before):.3f}")
print(f"MCI after redesign:   {mci(lfi_after):.3f}")
print(f"MCI after, 2x life:   {mci(lfi_after, utility=2.0):.4f}")

# Replace-or-keep break-even
print(f"Break-even (0.55 kg/kWh): "
      f"{replace_breakeven_years(0.400, 0.250, 8760, 0.55, 1200):.2f} years")
print(f"Break-even (0.10 kg/kWh): "
      f"{replace_breakeven_years(0.400, 0.250, 8760, 0.10, 1200):.2f} years")

# Fleet refresh
print(f"Annualized embodied (3 y): {annualized_embodied(500, 300, 3):,.0f} kg")
print(f"Annualized embodied (5 y): {annualized_embodied(500, 300, 5):,.0f} kg")

# Product-as-a-service
print(f"PaaS profit, remanufacture: {paas_profit_pv(300, 60, 1000, 250, 5, 0.08):.1f}")
print(f"PaaS profit, scrap:         {paas_profit_pv(300, 60, 1000, 40, 5, 0.08):.1f}")
```

**Output**

```text
MCI before:           0.325
MCI after redesign:   0.775
MCI after, 2x life:   0.8875
Break-even (0.55 kg/kWh): 1.66 years
Break-even (0.10 kg/kWh): 9.13 years
Annualized embodied (3 y): 50,000 kg
Annualized embodied (5 y): 30,000 kg
PaaS profit, remanufacture: 128.4
PaaS profit, scrap:         -14.6
```

Verification of key values: $LFI_{before} = 15/20 = 0.75 \Rightarrow MCI = 1 - 0.675 = 0.325$; $LFI_{after} = 5/20 = 0.25 \Rightarrow MCI = 0.775$; with $X = 2$, $F = 0.45 \Rightarrow MCI = 0.8875$. The break-even at 0.10 kg/kWh is $1{,}200 / (0.150 \times 8{,}760 \times 0.10) = 1{,}200 / 131.4 \approx 9.13$ years. (Rounding behavior may vary slightly by environment. The MCI function is a simplified implementation and omits recycling-efficiency terms that the full methodology includes.)

---

### Rebound Effects and Trade-offs

Circular strategies can fail to deliver expected benefits when:

- **Rebound effects** occur: cheaper refurbished goods increase total consumption instead of displacing new products.
- **Burden shifting** occurs: a loop reduces one impact but increases another (for example, long-distance reverse logistics, energy-intensive remanufacture, or retaining inefficient equipment).
- **Quality loss** occurs: repeated recycling degrades certain materials (such as some polymers and paper fibers).
- **Displacement is imperfect**: a second-hand product sold into a market may not displace a new purchase one-for-one.

**Displacement-Adjusted Benefit**

$$B_{net} = d \times E_{avoided,new} - E_{loop}$$

where $d$ is the displacement ratio (share of reused units that actually avoid a new unit's production, $0 \le d \le 1$), $E_{avoided,new}$ is the embodied emissions of the avoided new unit, and $E_{loop}$ is the emissions of the reuse loop (collection, refurbishment, transport).

**Example**

Refurbishing a device avoids a new unit with 300 kg embodied emissions. The loop itself emits 40 kg. If displacement is 60%:

$$B_{net} = 0.60 \times 300 - 40 = 140 \text{ kg } \text{CO}_2\text{e}$$

At 100% displacement the benefit is 260 kg; at 20% displacement it is $0.20 \times 300 - 40 = 20$ kg. The benefit is therefore highly sensitive to whether reuse actually replaces new production. (Illustrative.)

---

### Risks, Limitations, and Criticisms

- **Thermodynamic and practical limits**: Perfect circularity is unattainable; recycling consumes energy, and some material quality is lost (**entropy and downcycling**).
- **Definition ambiguity**: "Circular" is used inconsistently, and some claims rely on recycling alone.
- **Measurement difficulty**: Material flow data, recycled-content verification, and end-of-life tracking are often incomplete.
- **Economic barriers**: Virgin material can be cheaper than recovered material, and externalities are often not priced.
- **Contamination and complexity**: Composites, additives, and mixed materials hinder recovery.
- **Hazardous legacy materials**: Recirculating materials that contain restricted substances can perpetuate pollution.
- **Informal-sector and cross-border impacts**: E-waste exports can cause health and environmental harm if not properly managed.
- **Greenwashing risk**: Selective circularity claims without full-lifecycle evidence.
- **Scale and infrastructure**: Collection, sorting, and remanufacturing capacity may be lacking.
- **Energy dependence**: Circular loops need renewable energy to deliver maximum climate benefit.
- **Social dimension**: Circular transitions can affect employment and require just-transition considerations.

---

### Best Practices

- Start from a **material and asset flow baseline** so priorities are evidence-based.
- Apply the **inner-loops-first** principle, and verify with life cycle assessment where trade-offs are likely.
- Write circularity criteria (repairability, take-back, recycled content, support duration, spare-part availability) into **procurement specifications and contracts**.
- Keep **technical and biological materials separable** by design.
- Eliminate **hazardous substances** at the design stage so materials can circulate safely.
- Use **product-as-a-service or take-back models** where they align incentives with durability and recovery.
- Establish **reverse logistics** with certified partners and documented chain-of-custody, including secure data erasure for IT assets.
- Track **absolute outcomes** (waste, virgin material use, emissions) alongside ratio-style indicators.
- Account for **rebound and displacement** when claiming benefits from reuse.
- Pair circular strategies with **renewable energy** and with decarbonization targets.
- Use clear, **substantiated claims** that describe what is circular and by what measure.
- Adopt digital tools (asset registers, digital product passports) to provide traceability.

---

### Common Mistakes

- Equating circular economy with recycling alone.
- Reporting recycling rates without distinguishing collection from actual material recovery.
- Ignoring the embodied-versus-operational emissions trade-off when extending device life.
- Assuming reused products fully displace new production.
- Mixing biological and technical materials in ways that prevent both from circulating.
- Claiming "biodegradable" or "compostable" without specifying conditions and certification.
- Using offshore e-waste disposal without verified downstream treatment.
- Skipping secure data erasure before reuse or resale of IT hardware.
- Setting circularity targets without a measurement baseline.
- Treating circularity metrics as proof of lower environmental impact without life cycle assessment.

---

### Conclusion

The circular economy reframes waste as a design flaw and organizes material use around three principles: eliminate waste and pollution, circulate products and materials at their highest value, and regenerate nature. The butterfly diagram operationalizes this by separating a biological cycle, where nutrients return to the biosphere through cascading, digestion, and composting, from a technical cycle, where finite materials circulate through nested loops of sharing, maintenance, reuse, refurbishment, remanufacturing, and recycling, with inner loops retaining the most value. Delivering real benefits depends on design for durability and recovery, business models that align incentives with longevity, reliable data and reverse logistics, renewable energy, and honest measurement that accounts for rebound, displacement, and burden shifting. For digital organizations, circularity is concretely expressed in device and server lifetime management, procurement criteria, certified end-of-life handling, and the traceability tools that make material flows visible.

**Related Topics**

- Cradle-to-cradle design and the ISO 59000 circular economy standards
- Life cycle assessment (ISO 14040/14044) and embodied carbon accounting
- Material Circularity Indicator and circularity measurement frameworks
- Extended producer responsibility and e-waste regulation (WEEE, Basel Convention)
- Digital product passports and material traceability
- Product-as-a-service and device-as-a-service business models
- Right-to-repair and design for repairability
- Industrial symbiosis and resource recovery
- Data center heat and water reuse
- Regenerative agriculture and biological nutrient cycles
- Rebound effects and burden shifting in sustainability assessment