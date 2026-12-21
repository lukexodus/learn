## Design for Sustainability


### Overview

**Design for Sustainability (DfS)** in Additive Manufacturing (AM, a family of processes that build parts layer by layer from 3D model data) is the practice of making design decisions so that a part delivers its required function with the lowest practical environmental burden, acceptable cost, and acceptable health and safety impact across its whole life. That life runs from raw material extraction through printing, post-processing, use, and end of life.

AM is not automatically "green". It can remove material, consolidate assemblies, and enable on-demand production. It can also use energy-intensive feedstock, run inefficient machines at low utilization, and require heavy post-processing. Sustainability must therefore be designed in and measured, not assumed.

**Key Points**

- Sustainability is assessed **per functional unit** (impact per unit of delivered function), not per kilogram of printed material.
- The largest benefits usually come from **design-level decisions**: mass reduction, part consolidation, durability, and avoiding scrap, rather than from the printer itself.
- **Use-phase savings** (for example, fuel saved by a lighter part) can outweigh manufacturing impacts. This depends strongly on the application.
- **Packing density, failure rate, and post-processing** often dominate manufacturing-phase impact.
- Numeric values in this reference (energy intensities, emission factors, refresh rates) are **illustrative, machine-, material-, and region-dependent**, and must be replaced with measured or database values for a real assessment.

### Where AM Helps and Where It Hurts

| Tends to improve sustainability | Tends to worsen sustainability |
| --- | --- |
| High buy-to-fly parts where subtractive machining removes most of a billet | Simple geometries that are cheap to cast, forge, extrude, or stamp |
| Topology-optimized or lattice parts in weight-sensitive applications (aerospace, mobility) | Parts printed at low build-plate utilization (single parts on a large machine) |
| Part consolidation that removes fasteners, joints, and assembly steps | High failure and rework rates during process development |
| On-demand spare parts that avoid obsolete inventory and long transport | Energy-intensive powder atomization and extensive post-processing (HIP, heavy machining) |
| Repair and remanufacturing of high-value components | Resins, solvents, and consumables that are hard to recycle or hazardous to dispose |
| Localized production that shortens supply chains | Rebound effects: cheap, easy production leading to more parts or more over-design |

[Inference] For high-value, weight-critical metal parts, use-phase benefits usually dominate the net result. For low-value, low-complexity parts, manufacturing-phase impacts usually dominate and conventional routes often win.

### Sustainability Framework

#### Three Dimensions

| Dimension | Typical AM concerns |
| --- | --- |
| Environmental | Energy, greenhouse gas emissions, raw materials, water, waste, emissions to air |
| Economic | Material and machine cost, lifecycle cost, inventory reduction, resilience of supply |
| Social | Operator exposure to powders, resins, fumes, and UV; noise; local job creation; product safety |

The environmental dimension is the focus of most quantitative DfS work. The other two act as constraints and trade-off criteria.

#### Life Cycle Assessment Refresher

**Life Cycle Assessment (LCA)** is a standardized method (ISO 14040 and ISO 14044) for quantifying the environmental impacts of a product across its life. It has four phases:

1. **Goal and scope:** define the question, the **functional unit** (e.g., "support a 50 N load for 10 years"), and the **system boundary** (cradle-to-gate or cradle-to-grave).
2. **Inventory (LCI):** collect inputs and outputs (materials, energy, emissions, waste) for every process.
3. **Impact assessment (LCIA):** convert inventory into indicators such as Global Warming Potential (GWP, kg CO2-equivalent), cumulative energy demand (MJ), water use, and acidification.
4. **Interpretation:** check completeness, sensitivity, and uncertainty, then draw conclusions.

A **carbon footprint** is the GWP-only subset of an LCA, commonly reported by scope under the Greenhouse Gas Protocol: Scope 1 (direct emissions), Scope 2 (purchased electricity), and Scope 3 (upstream and downstream value chain, which includes powder production and use-phase effects).

### Life Cycle Stages and Design Levers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-label="Life cycle stages and design levers (svg_diagram)">
<title>Life Cycle Stages and Design Levers (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" fill="currentColor">Life Cycle Stages and Design Levers (svg_diagram)</text>
<rect x="10" y="45" width="130" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="75" y="75" text-anchor="middle" font-size="13" fill="currentColor">Feedstock</text>
<rect x="160" y="45" width="130" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="225" y="75" text-anchor="middle" font-size="13" fill="currentColor">Printing</text>
<rect x="310" y="45" width="130" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="375" y="75" text-anchor="middle" font-size="13" fill="currentColor">Post-processing</text>
<rect x="460" y="45" width="130" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="525" y="75" text-anchor="middle" font-size="13" fill="currentColor">Use</text>
<rect x="610" y="45" width="130" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="675" y="75" text-anchor="middle" font-size="13" fill="currentColor">End of life</text>
<line x1="140" y1="70" x2="158" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="290" y1="70" x2="308" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="70" x2="458" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="590" y1="70" x2="608" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<line x1="75" y1="95" x2="75" y2="125" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="225" y1="95" x2="225" y2="125" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="375" y1="95" x2="375" y2="125" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="525" y1="95" x2="525" y2="125" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="675" y1="95" x2="675" y2="125" stroke="currentColor" stroke-dasharray="4 3" />

<text x="75" y="145" text-anchor="middle" font-size="11" fill="currentColor">Recycled powder</text>

<text x="75" y="163" text-anchor="middle" font-size="11" fill="currentColor">Material selection</text>

<text x="75" y="181" text-anchor="middle" font-size="11" fill="currentColor">Minimize mass</text>

<text x="225" y="145" text-anchor="middle" font-size="11" fill="currentColor">Packing density</text>

<text x="225" y="163" text-anchor="middle" font-size="11" fill="currentColor">First-time-right builds</text>

<text x="225" y="181" text-anchor="middle" font-size="11" fill="currentColor">Fewer supports</text>

<text x="375" y="145" text-anchor="middle" font-size="11" fill="currentColor">Lean stock allowance</text>

<text x="375" y="163" text-anchor="middle" font-size="11" fill="currentColor">Efficient heat treat</text>

<text x="375" y="181" text-anchor="middle" font-size="11" fill="currentColor">Powder recovery</text>

<text x="525" y="145" text-anchor="middle" font-size="11" fill="currentColor">Lightweighting</text>

<text x="525" y="163" text-anchor="middle" font-size="11" fill="currentColor">Durability</text>

<text x="525" y="181" text-anchor="middle" font-size="11" fill="currentColor">Part consolidation</text>

<text x="675" y="145" text-anchor="middle" font-size="11" fill="currentColor">Mono-material</text>

<text x="675" y="163" text-anchor="middle" font-size="11" fill="currentColor">Repairability</text>

<text x="675" y="181" text-anchor="middle" font-size="11" fill="currentColor">Recyclability</text>

<rect x="10" y="215" width="730" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="375" y="240" text-anchor="middle" font-size="12" fill="currentColor">Metrics: energy (MJ), GWP (kg CO2e), material use, water, waste, hazardous substances</text>
<text x="375" y="260" text-anchor="middle" font-size="12" fill="currentColor">Always normalized to a functional unit</text>
</svg>

### Environmental Hotspots by Process Family

| Process family | Typical hotspots | Typical design levers |
| --- | --- | --- |
| Laser or electron-beam powder bed fusion (metal) | Powder atomization, argon or vacuum, auxiliary machine loads, support and plate removal, HIP and machining | Pack builds densely, minimize supports and stock, avoid unnecessary HIP, reuse powder within specification |
| Powder bed fusion (polymer, e.g., PA12 sintering) | Powder aging and refresh rate, heated build chamber energy | Nest in 3D to fill the chamber, design for depowdering, use recycled or bio-based grades where qualified |
| Directed energy deposition and wire-based processes | Wire or powder feedstock, heavy machining of near-net shapes | Use for repair and large near-net-shape parts; minimize machining allowance |
| Binder jetting | Binder consumption, sintering furnace energy, shrinkage-related scrap | Design for uniform shrinkage, dense furnace loading |
| Material extrusion (filament or pellet) | Support material, failed prints, purge waste | Orient to reduce supports, use recycled or bio-based feedstock, design for print reliability |
| Vat photopolymerization | Resin waste, solvent washing, post-cure energy, non-recyclable thermosets | Hollow and drain-hole design, minimal supports, solvent reduction, resin recovery |
| Material jetting | Support material, cartridge waste, multi-material mixtures | Avoid multi-material composites that cannot be separated |

These are general tendencies and vary with machine design and operating practice.

### Quantitative Foundations

#### Energy and Specific Energy Consumption

The **specific energy consumption (SEC)** is the total energy used per unit mass of built material:

$$SEC = \frac{E_{total}}{m_{built}} = \frac{\int P(t)\,dt}{m_{built}}$$

where $P(t)$ is the machine's instantaneous electrical power and $m_{built}$ is the mass of all parts, supports, and test coupons in the build. Units are commonly MJ/kg or kWh/kg, with the conversion:

$$1\ \text{kWh} = 3.6\ \text{MJ}$$

Build energy is usefully split into a fixed part per build (warm-up, inert gas purge, heating, cooling, idle and auxiliary loads) and a variable part per part:

$$E_{part} = \frac{E_{fixed}}{N} + E_{var}$$

where $N$ is the number of parts per build. Studies commonly report that auxiliary loads (chillers, gas handling, heaters, computing) can account for a large share of metal powder bed fusion energy, with the laser itself being a minority. This varies by machine, so measure it for the specific system.

#### Build Time and Volumetric Rate

For laser powder bed fusion, the theoretical volumetric melting rate is:

$$\dot{V} = t_l \, h \, v_s$$

where $t_l$ is layer thickness, $h$ is hatch spacing, and $v_s$ is scan speed. For $t_l = 0.03$ mm, $h = 0.1$ mm, and $v_s = 1000$ mm/s:

$$\dot{V} = 0.03 \times 0.1 \times 1000 = 3\ \text{mm}^3/\text{s} \approx 10.8\ \text{cm}^3/\text{h}$$

The real build time also includes recoating and overhead per layer:

$$T_{build} \approx \frac{V_{total}}{\dot{V}} + N_{layers}\, t_{recoat}$$

Build height therefore drives the recoat term, while volume (parts plus supports) drives the melt term. Orientation choices shift weight between the two.

#### Carbon Footprint

$$GWP_{total} = \sum_j m_j\, EF_{m,j} + \sum_k E_k\, EF_{e,k} + \sum_l d_l\, m_l\, EF_{t,l}$$

where $m_j$ is the mass of material $j$, $EF_{m,j}$ its emission factor, $E_k$ is electricity or fuel use with emission factor $EF_{e,k}$ (grid-dependent), and the last term covers transport of mass $m_l$ over distance $d_l$ with transport emission factor $EF_{t,l}$.

#### Material Efficiency

The **buy-to-fly ratio** compares purchased raw material to final part mass:

$$BTF = \frac{m_{raw}}{m_{final}}$$

and **material utilization** is its inverse view for a given route:

$$\eta_m = \frac{m_{final}}{m_{consumed}}$$

Conventional machining of aerospace titanium or nickel parts often has a high BTF (values of 10:1 or more are cited in the literature for some parts). AM can approach 1:1 to 2:1 including supports and losses, although powder not recovered, spatter, and supports reduce this.

#### Packing Density and Failure Rate

$$\eta_{pack} = \frac{\sum_i V_i}{V_{envelope}}$$

where $V_i$ is the volume of part $i$ and $V_{envelope}$ is the usable build volume. Higher packing density spreads fixed energy over more parts. A failed build wastes its entire energy and material burden, so the effective energy per accepted part rises as:

$$E_{eff} = \frac{E_{part}}{1 - p_{fail}}$$

where $p_{fail}$ is the probability that a part or build is scrapped.

#### Use-Phase Effects and Break-Even

For parts in moving systems, the saving from mass reduction can be approximated as:

$$\Delta E_{use} = \kappa\, \Delta m\, t$$

where $\Delta m$ is the mass saved, $t$ is the service time, and $\kappa$ is an application-specific coefficient (energy saved per kg of mass saved per unit time). If the AM route has higher embodied energy than the conventional route, the **break-even time** is:

$$t_{be} = \frac{E_{AM} - E_{conv}}{\kappa\, \Delta m}$$

If $E_{AM} \le E_{conv}$, the AM route is better from the start for this indicator.

#### Transport

$$GWP_{transport} = m\, d\, EF_t$$

with mass in tonnes, distance in km, and $EF_t$ in kg CO2e per tonne-km. On-demand local printing can reduce this term. [Inference] For most parts it is a small share compared with material and use-phase effects, so it rarely justifies AM by itself.

### Design Strategies

#### 1. Lightweight through Topology Optimization and Lattices

Topology optimization redistributes material to carry load with less mass. Lattices and thin-wall structures reduce mass further.

- Reduces raw material use and, in moving systems, use-phase energy.
- **Trade-offs:** complex geometry can increase support needs, build height, depowdering difficulty, and inspection effort. Over-optimized thin features can lower robustness and raise scrap risk.
- Always check the net result with an LCA or a simplified model, because mass saved in the final part is not the only variable.

#### 2. Part Consolidation

Combining multiple components into one removes fasteners, seals, joints, and assembly labor, and often reduces mass and leak paths.

- **Trade-off:** a consolidated part is more costly to scrap and harder to repair if one feature fails. Consider modularity at wear or damage points.

#### 3. Orientation and Support Minimization

Supports consume material, energy, build time, and post-processing labor, and they mostly become waste.

- Use self-supporting angles, teardrop or diamond channel profiles, and chamfers instead of horizontal roofs.
- Compare orientations on **support volume, build height, number of layers, and surface-critical features**, not on one metric alone.

#### 4. Reduce Post-Processing

Machining, HIP, and heat treatment can dominate impact for metal parts.

- Add machining stock only on surfaces that need it.
- Keep non-critical surfaces as-built when the requirement allows.
- Design features that can be heat treated together in dense furnace loads.
- Avoid HIP unless required by fatigue or porosity specifications. [Inference] HIP adds substantial energy and cost, so apply it where it is justified by property requirements, not by default.

#### 5. Maximize Build Utilization

- Design parts so they nest efficiently, including 3D nesting for processes without supports.
- Consider building multiple variants or part families in the same job.
- Match part size to machine envelope and avoid designs that waste plate area.

#### 6. Design for First-Time-Right

A failed build is the largest avoidable waste.

- Use the process's qualified design rules (minimum wall, overhang, clearance).
- Use distortion simulation and compensation as a screening tool, validated against experimental builds.
- Hold design reviews at gates before committing machine time.
- Include witness coupons, but keep their count proportionate so they do not become a significant fraction of the material.

#### 7. Material Selection

- Prefer materials with lower embodied burden that still meet requirements. Compare alloys on **property per unit impact**, not on property alone.
- Consider recycled powder, powder atomized from scrap, and bio-based or recycled polymers where qualification allows.
- Avoid unnecessary multi-material or composite solutions when recycling matters, because blended materials are difficult to separate.
- Consider the hazard profile of materials (reactive metal powders, photopolymer resins) as part of the environment, health, and safety assessment.

#### 8. Powder and Feedstock Management

- Use sieving, moisture control, and inert storage to maintain powder quality for reuse.
- Define reuse limits by chemistry and flowability, not by arbitrary count. Interstitial pickup (oxygen, nitrogen, hydrogen) in reactive alloys can limit reuse.
- For polymer powders, the proportion of fresh powder needed to hold part quality (refresh rate) varies with material, supplier, and process. [Unverified] Values of tens of percent are commonly cited, so confirm with the supplier and your own data.
- Design for **depowdering and powder recovery**: provide drain holes and straight or smooth channels so unfused powder can be returned to the stream instead of being trapped and lost.

#### 9. Durability, Repair, and Remanufacturing

Extending service life reduces impact per functional unit:

$$I_{FU} = \frac{I_{total}}{L}$$

where $I_{total}$ is the total life cycle impact and $L$ is the service life in functional units (hours, cycles, or years). Doubling life at the same total impact halves the impact per unit.

- Design wear surfaces as replaceable or repairable features.
- Add material stock on worn surfaces to allow directed energy deposition repair or re-machining.
- Keep geometry and datum references to support re-inspection and requalification after repair.

#### 10. Design for Disassembly and Recycling

- Use a single material family where function allows.
- Avoid permanent mixed-material joints that block separation.
- Mark material grade on the part so it can be sorted at end of life.
- For polymer parts, consider whether the material is thermoplastic (recyclable) or thermoset (generally not).

#### 11. Distributed and On-Demand Production

- Digital part inventories can reduce stock, obsolescence, and shipping.
- Apply the same checks (qualification, quality system) at every site, since remote production must still deliver equivalent properties.
- [Inference] Distributed production helps most for low-volume, high-variety, or hard-to-source parts. It helps little for high-volume items already produced efficiently.

#### 12. Environment, Health, and Safety by Design

- Choose materials and processes that limit operator exposure to fine powders, volatile organic compounds, and uncured resin.
- Design parts to ease depowdering and cleaning, so fewer hazardous solvents are needed.
- Plan for safe handling of reactive metal powders (ignition and explosion risk), and for waste streams such as spent filters and contaminated wipes.

### Design Trade-Offs

| Tactic | Sustainability benefit | Possible penalty | How to resolve |
| --- | --- | --- | --- |
| Topology optimization | Less mass, less use-phase energy | More supports, harder depowdering and inspection | Constrain overhang angle and minimum feature size in the optimizer |
| Lattice infill | Less material | Trapped powder, hard to inspect, lower fatigue margin | Provide drain paths; use CT sampling; verify with coupons |
| Thin-wall design | Less material, faster builds | Distortion, scrap risk | Validate with simulation and test builds |
| Orientation for low supports | Less support waste | Greater build height, poor surface on critical faces | Compare total energy, time, and finishing effort |
| Heavy part consolidation | Fewer assembly steps | Scrapping a complex part wastes more | Add process monitoring and early-gate reviews |
| Recycled powder | Lower feedstock burden | Property variability | Qualify with property data and sampling |
| Skipping HIP | Energy saved | Residual porosity may reduce fatigue life | Only where requirements allow, backed by test data |

### Circular Economy Strategies

| Strategy | Meaning | AM design action |
| --- | --- | --- |
| Refuse | Avoid the part altogether | Consolidate or eliminate components |
| Reduce | Use fewer resources per function | Lightweighting, lean stock, fewer supports |
| Reuse | Use the part again | Standardize interfaces so parts can move between products |
| Repair | Fix a damaged part | Repair stock, accessible damaged zones |
| Remanufacture | Restore to as-new condition | Design for re-machining and requalification |
| Recycle | Recover material | Mono-material, labeled grades, powder recovery |
| Recover | Recover energy | Last resort for polymers with no recycling route |

### Sustainability Decision Workflow

```mermaid
flowchart TD
    A["Define functional unit and system boundary"] --> B["Establish baseline conventional route"]
    B --> C{"AM likely to reduce impact?"}
    C -- "No" --> X["Keep conventional or hybrid route"]
    C -- "Yes" --> D["Concept design: lightweighting and consolidation"]
    D --> E["Estimate impact: material, energy, post-processing, use phase"]
    E --> F{"Net impact lower than baseline?"}
    F -- "No" --> G["Revise orientation, packing, features, material"]
    G --> E
    F -- "Yes" --> H["Verify durability, EHS, and qualification"]
    H --> I["Define powder recovery and end-of-life plan"]
    I --> J["Release and monitor sustainability KPIs"]
    J --> K["Feed results back into design rules"]
```

### Worked Examples

**Example 1: Buy-to-Fly Dominated Titanium Bracket**

All inputs below are **assumed illustrative values**, not measured data.

| Input | Conventional (machined from billet) | AM (topology optimized, PBF-LB) |
| --- | --- | --- |
| Final part mass | 1.2 kg | 0.7 kg |
| Raw material consumed | 12 kg billet (BTF = 10) | 0.8 kg built (part plus supports) plus 0.04 kg unrecovered loss = 0.84 kg |
| Embodied energy of feedstock | 400 MJ/kg | 500 MJ/kg (powder atomization adds burden) |
| Process energy | 150 MJ machining | 120 MJ printing (SEC of 150 MJ/kg × 0.8 kg) |
| Post-processing | none beyond machining | 80 MJ (stress relief, support removal, finish machining) |

Conventional total:

$$E_{conv} = 12 \times 400 + 150 = 4950\ \text{MJ}$$

AM total:

$$E_{AM} = 0.84 \times 500 + 120 + 80 = 620\ \text{MJ}$$

The AM route uses about 87.5% less energy in this case. A fair comparison should also credit recycled machining chips. If a credit of 250 MJ/kg is applied to the 10.8 kg of recoverable chips:

$$E_{conv,net} = 4950 - 10.8 \times 250 = 2250\ \text{MJ}$$

The AM saving then becomes $(2250 - 620)/2250 \approx 72\%$. The conclusion survives, but its size depends strongly on how recycling credit is allocated, which is why sensitivity analysis is a required part of the interpretation.

**Example 2: Use-Phase Break-Even**

Assume a simple part where AM has higher embodied energy than the conventional route.

- $E_{AM} = 1300$ MJ and $E_{conv} = 900$ MJ
- Mass saved $\Delta m = 0.3$ kg
- Application coefficient $\kappa = 1500$ MJ per kg of mass saved per year (assumed)

$$t_{be} = \frac{1300 - 900}{1500 \times 0.3} = \frac{400}{450} \approx 0.89\ \text{years}$$

The extra manufacturing energy is repaid in about 11 months of service. If the part sits in a low-mobility product where $\kappa$ is a few percent of this value, break-even would take decades and the conventional route would be preferable on energy grounds.

**Example 3: Specific Energy to Carbon Footprint**

For SEC = 150 MJ/kg:

$$\frac{150\ \text{MJ/kg}}{3.6\ \text{MJ/kWh}} \approx 41.7\ \text{kWh/kg}$$

With a grid emission factor of 0.4 kg CO2e/kWh:

$$41.7 \times 0.4 \approx 16.7\ \text{kg CO2e per kg printed}$$

With a low-carbon electricity supply of 0.05 kg CO2e/kWh:

$$41.7 \times 0.05 \approx 2.1\ \text{kg CO2e per kg printed}$$

The printing-stage footprint changes by roughly eightfold depending on electricity source, so site location and energy contracts belong in the assessment.

**Example 4: Effect of Packing Density and Failure Rate**

Assume a fixed energy per build $E_{fixed} = 400$ MJ and a variable energy per part $E_{var} = 60$ MJ.

- One part per build: $E_{part} = 400/1 + 60 = 460$ MJ
- Ten parts per build: $E_{part} = 400/10 + 60 = 100$ MJ

Packing alone reduces per-part energy by about 78%. Now include a 10% scrap rate on the ten-part build:

$$E_{eff} = \frac{100}{1 - 0.10} \approx 111\ \text{MJ}$$

This confirms that raising utilization and lowering scrap are among the most effective manufacturing-phase actions.

### Sustainability Key Performance Indicators

| KPI | Definition | Purpose |
| --- | --- | --- |
| Specific energy consumption | Energy per kg built (MJ/kg) | Compare machines and operating practice |
| Energy per accepted part | Total energy / accepted parts | Capture packing and scrap effects |
| Material utilization | Final part mass / material consumed | Track waste |
| Packing density | Part volume / build envelope | Track machine utilization |
| Build success rate | Successful builds / total builds | Link design quality to waste |
| Powder reuse and recovery rate | Recovered powder mass / powder loaded | Track feedstock circularity |
| Recycled content | Recycled mass / total feedstock mass | Support circular claims |
| Carbon footprint per functional unit | kg CO2e / FU | Compare design alternatives |
| Hazardous waste generated | kg per build or per part | Track EHS performance |

### Sustainability Design Review Checklist

- [ ] Is a functional unit defined, and is the comparison baseline (conventional route) documented?
- [ ] Is the system boundary clear (cradle-to-gate or cradle-to-grave), and is the use phase included where relevant?
- [ ] Has the mass of the part been minimized without compromising durability or qualification?
- [ ] Has part consolidation been evaluated against repairability and scrap risk?
- [ ] Are orientation and support strategy chosen on total energy, time, and finishing effort?
- [ ] Is machining stock limited to surfaces that require it?
- [ ] Is HIP or other energy-intensive post-processing justified by requirements?
- [ ] Does the build layout reach a target packing density, with a defined minimum?
- [ ] Is the failure and rework rate estimated, and is first-time-right evidence available?
- [ ] Are feedstock choice, recycled content, and powder reuse limits defined?
- [ ] Are drain paths and depowdering routes provided to enable powder recovery?
- [ ] Is the part marked with its material for end-of-life sorting?
- [ ] Is repair or remanufacture possible, and is repair stock provided?
- [ ] Are operator exposure and waste-stream hazards addressed?
- [ ] Has a sensitivity analysis been run on key assumptions (grid factor, SEC, recycling credit, use-phase coefficient)?

### Common Pitfalls

- **Comparing per kilogram instead of per function:** a lighter AM part that lasts half as long can be worse on a functional-unit basis.
- **Ignoring use phase for weight-critical parts, or overstating it for static parts:** the use-phase coefficient must match the real application.
- **Using best-case machine data:** a full-plate, high-uptime benchmark does not represent a single-part build with long idle times.
- **Omitting powder production:** atomization and powder handling are significant upstream burdens.
- **Double counting recycling credits:** allocate credits consistently and state the method used.
- **Ignoring failed builds and qualification builds:** scrap during development can dominate early-stage impact.
- **Overlooking rebound effects:** easier production can increase part count or over-design, offsetting savings.
- **Unsupported sustainability claims:** avoid general "green" claims without a documented, standards-aligned analysis.
- **Optimizing one indicator while shifting burdens:** reducing energy at the cost of toxic waste or water use is not a net improvement.

### Relevant Standards and Frameworks

Verify scope and current editions before relying on any of these:

- ISO 14040 and ISO 14044: life cycle assessment principles and requirements
- ISO 14067: carbon footprint of products
- ISO 14025: environmental product declarations
- ISO 14021: self-declared environmental claims
- GHG Protocol: corporate and product greenhouse gas accounting
- ISO/ASTM 52900: AM terminology
- ISO/ASTM 52910: requirements and guidelines for design for additive manufacturing
- ISO/ASTM 52931 and 52932: environment, health, and safety guidance for AM (metal powders and desktop printer emissions)
- Commonly used LCA tools and databases include openLCA, SimaPro, ecoinvent, and Sphera LCA for Experts. Selection depends on organizational licensing and data needs.

**Conclusion**

Design for Sustainability in AM turns environmental performance into a design requirement with measurable outcomes. The largest levers are decisions made early: whether AM is appropriate, how much mass the part needs, how many parts can be consolidated, how the build is oriented and packed, and how much post-processing the requirements truly demand. These must be evaluated against a defined functional unit and a conventional baseline, with sensitivity analysis on the assumptions that dominate the result. When feedstock management, durability, repair, and end-of-life planning are included, AM can deliver real reductions in impact. When they are neglected, the same technology can easily be worse than the process it replaces.

**Next Steps**

- Define a functional unit and baseline route for one current part, and compute its cradle-to-gate energy and GWP.
- Measure the actual SEC and the fixed and variable energy shares of the target machine.
- Set minimum packing-density and build-success targets, and track them as KPIs.
- Add the sustainability checklist to the existing DfAM design review gates.

**Related Topics**

- Life cycle assessment methodology and data sources
- Powder reuse, aging, and recovery
- Topology optimization with manufacturing constraints
- Part consolidation and assembly reduction
- Build orientation and nesting optimization
- Energy monitoring of AM machines
- Remanufacturing and repair with directed energy deposition
- Recycled and bio-based feedstocks for AM
- Environment, health, and safety in AM operations
- Life cycle costing and techno-economic analysis for AM