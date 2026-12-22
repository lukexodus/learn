## Fabless and Integrated Device Manufacturer Models


### Overview

An **integrated device manufacturer (IDM)** designs integrated circuits (ICs), fabricates them in its own wafer fabs, usually assembles and tests them (internally or with partners), and sells them under its own brand. A **fabless** company designs and sells ICs but outsources wafer fabrication to a **foundry**, and typically outsources assembly and test to an **outsourced semiconductor assembly and test (OSAT)** provider. Between the two sit hybrid forms such as **fab-lite** companies, which keep a few strategic fabs and buy the rest of their wafers externally.

These are business-model archetypes, not strict categories. Real firms mix them across product lines, process nodes, and time. For supply chain architecture, the choice determines who owns capacity, who bears fixed-cost and utilization risk, how many contractual tiers sit between the product owner and the physical transformation steps, and what visibility and control the product owner has over lead time, yield, and quality.

**Key Points**

- The IDM model internalizes manufacturing tiers, which gives process control and supply assurance at the cost of heavy capital and utilization risk.
- The fabless model externalizes manufacturing tiers, which gives capital efficiency and design focus at the cost of dependence on foundry allocation, pricing, and process roadmaps.
- Fixed-cost absorption (utilization) is the central economic driver of the IDM model. NRE amortization and wafer-price exposure are the central drivers of the fabless model.
- Hybrid models (fab-lite, foundry-augmented IDMs, systems companies with custom silicon) are increasingly common.
- Moving between models changes the supplier tier map and usually triggers requalification, contract renegotiation, and new data interfaces.

### Terminology Refresher

| Term | Concise Definition |
| --- | --- |
| Foundry | A manufacturer that fabricates wafers to customer-supplied designs and does not sell chips under its own product brand (a pure-play foundry). |
| OSAT | A provider of assembly, packaging, and test services for chips fabricated elsewhere. |
| PDK (process design kit) | The foundry-supplied package of design rules, device models, and libraries that a designer uses to create a design the foundry can manufacture. |
| Tapeout | Formal release of the final layout database (GDSII or OASIS) to the manufacturer. |
| NRE (non-recurring engineering) | One-time development cost, such as masks, IP licenses, tools, and prototype runs, that is not repeated per unit. |
| Wafer start | A wafer released into the fab line. Fab capacity is commonly quoted in wafer starts per month. |
| Utilization | The share of installed capacity actually used, $u = \text{wafer starts} / \text{installed capacity}$. |
| Capex intensity | Capital expenditure divided by revenue. |
| Fab-lite | A model in which a company keeps limited manufacturing capacity (often specialty or strategic) and outsources the remainder. |
| EDA and licensable IP | Electronic design automation software and reusable design blocks bought by designers from third parties. |

### Value Chain Ownership by Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 460" width="100%" role="img" aria-labelledby="svgTitleOwn">
<title id="svgTitleOwn">Value Chain Ownership by Business Model (svg_diagram)</title>
<rect width="960" height="460" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">Value Chain Ownership by Business Model (svg_diagram)</text>
<rect x="20" y="62" width="166" height="34" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="103" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Business Model</text>
<rect x="194" y="62" width="142" height="34" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="265" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Chip Design</text>
<rect x="344" y="62" width="142" height="34" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="415" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mask and Wafer Fab</text>
<rect x="494" y="62" width="142" height="34" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="565" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Assembly, Packaging</text>
<rect x="644" y="62" width="142" height="34" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="715" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Test</text>
<rect x="794" y="62" width="142" height="34" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="865" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Owns Chip Sales</text>
<rect x="20" y="104" width="166" height="52" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="103" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">IDM</text>
<rect x="194" y="104" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="265" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Owned</text>
<text x="265" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">In-house teams</text>
<rect x="344" y="104" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="415" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Owned</text>
<text x="415" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Captive fabs</text>
<rect x="494" y="104" width="142" height="52" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="565" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mixed</text>
<text x="565" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Own plus OSAT</text>
<rect x="644" y="104" width="142" height="52" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="715" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mixed</text>
<text x="715" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Own plus test houses</text>
<rect x="794" y="104" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="865" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Yes</text>
<text x="865" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Own brand</text>
<rect x="20" y="164" width="166" height="52" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="103" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Fabless</text>
<rect x="194" y="164" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="265" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Owned</text>
<text x="265" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Core competency</text>
<rect x="344" y="164" width="142" height="52" rx="6" fill="#e5e7eb" stroke="#4b5563" />
<text x="415" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Outsourced</text>
<text x="415" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Foundry contract</text>
<rect x="494" y="164" width="142" height="52" rx="6" fill="#e5e7eb" stroke="#4b5563" />
<text x="565" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Outsourced</text>
<text x="565" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">OSAT contract</text>
<rect x="644" y="164" width="142" height="52" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="715" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mixed</text>
<text x="715" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Program owned, OSAT runs</text>
<rect x="794" y="164" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="865" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Yes</text>
<text x="865" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Own brand</text>
<rect x="20" y="224" width="166" height="52" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="103" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Fab-lite / Hybrid</text>
<rect x="194" y="224" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="265" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Owned</text>
<text x="265" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">In-house teams</text>
<rect x="344" y="224" width="142" height="52" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="415" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mixed</text>
<text x="415" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Core fabs plus foundry</text>
<rect x="494" y="224" width="142" height="52" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="565" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mixed</text>
<text x="565" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Mostly OSAT</text>
<rect x="644" y="224" width="142" height="52" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="715" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mixed</text>
<text x="715" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Own plus OSAT</text>
<rect x="794" y="224" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="865" y="246" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Yes</text>
<text x="865" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Own brand</text>
<rect x="20" y="284" width="166" height="52" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="103" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Pure-play Foundry</text>
<rect x="194" y="284" width="142" height="52" rx="6" fill="#e5e7eb" stroke="#4b5563" />
<text x="265" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Not performed</text>
<text x="265" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Customer-owned</text>
<rect x="344" y="284" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="415" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Owned</text>
<text x="415" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Process and capacity</text>
<rect x="494" y="284" width="142" height="52" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="565" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mixed</text>
<text x="565" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Some advanced packaging</text>
<rect x="644" y="284" width="142" height="52" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="715" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mixed</text>
<text x="715" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Some wafer probe</text>
<rect x="794" y="284" width="142" height="52" rx="6" fill="#e5e7eb" stroke="#4b5563" />
<text x="865" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">No</text>
<text x="865" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Sells wafers</text>
<rect x="20" y="344" width="166" height="52" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="103" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">OSAT</text>
<rect x="194" y="344" width="142" height="52" rx="6" fill="#e5e7eb" stroke="#4b5563" />
<text x="265" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Not performed</text>
<text x="265" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Customer-owned</text>
<rect x="344" y="344" width="142" height="52" rx="6" fill="#e5e7eb" stroke="#4b5563" />
<text x="415" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Not performed</text>
<text x="415" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Receives wafers</text>
<rect x="494" y="344" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="565" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Owned</text>
<text x="565" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Core service</text>
<rect x="644" y="344" width="142" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="715" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Owned</text>
<text x="715" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Core service</text>
<rect x="794" y="344" width="142" height="52" rx="6" fill="#e5e7eb" stroke="#4b5563" />
<text x="865" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">No</text>
<text x="865" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">Sells services</text>
<rect x="20" y="416" width="16" height="16" fill="#dcfce7" stroke="#166534" />
<text x="44" y="429" font-family="Arial, sans-serif" font-size="12" fill="#111827">Owned or performed in-house</text>
<rect x="300" y="416" width="16" height="16" fill="#fef9c3" stroke="#854d0e" />
<text x="324" y="429" font-family="Arial, sans-serif" font-size="12" fill="#111827">Mixed or partial</text>
<rect x="520" y="416" width="16" height="16" fill="#e5e7eb" stroke="#4b5563" />
<text x="544" y="429" font-family="Arial, sans-serif" font-size="12" fill="#111827">Outsourced or not performed</text>
<text x="20" y="450" font-family="Arial, sans-serif" font-size="11" fill="#374151">Ownership patterns are typical, not universal. Individual firms vary by product line and node.</text>
</svg>

### Historical Evolution

- **Vertically integrated origins.** Early semiconductor firms were IDMs by necessity. Process technology and product design were developed together, and no merchant foundry or OSAT industry existed.
- **Rising fab cost.** The cost of a leading-edge fab has grown steeply over time. An empirical heuristic known as Rock's Law observes that fab cost roughly doubles every few years. It is a trend observation, not a physical law.
- **Dedicated foundry model.** The late-1980s emergence of pure-play foundries, with TSMC as the best-known example, separated manufacturing from product ownership and let design-only companies form.
- **Fabless growth.** Companies such as Xilinx, Qualcomm, NVIDIA, and Broadcom built businesses on the fabless model, concentrating investment on architecture, software ecosystems, and design productivity.
- **Divestiture of manufacturing.** In 2009, AMD separated its manufacturing operations into what became GlobalFoundries, a widely cited example of an IDM transitioning to fabless.
- **Fab-lite shifts.** Many IDMs reduced capex by outsourcing leading-edge or non-differentiating production while retaining specialty fabs for analog, power, and embedded memory processes.
- **2020s resilience focus.** Supply shortages in the early 2020s, together with national industrial programs (for example the US CHIPS and Science Act and the EU Chips Act), shifted attention toward regional capacity and supply assurance. Some IDMs, including Intel under its "IDM 2.0" strategy, expanded foundry services alongside internal manufacturing. [Inference] Hybrid models will likely continue to grow, but strategies, programs, and firm classifications change, so verify the current status of any named company or program before relying on it.

### Architecture of the Two Models

```mermaid
flowchart LR
    EDA["EDA and IP vendors"]
    EQ["Equipment and materials suppliers"]
    subgraph IDMM["IDM"]
        direction LR
        D1["Design"] --> F1["Captive fab"] --> A1["Assembly and test: internal plus OSAT"] --> S1["Sales"]
    end
    subgraph FLM["Fabless"]
        direction LR
        D2["Design"] -->|"GDSII, wafer orders"| F2["Foundry"] -->|"Wafers"| A2["OSAT"] -->|"Tested units"| S2["Sales"]
    end
    EDA --> D1
    EDA --> D2
    EQ --> F1
    EQ --> A1
    EQ --> F2
    EQ --> A2
```

### Tiered Structure Under Each Model

Tier numbers depend on the focal firm. Here the focal firm is the company that owns the chip product.

| Tier | IDM as Focal Firm | Fabless as Focal Firm |
| --- | --- | --- |
| Focal firm | Design, fab operations, much of assembly and test, sales | Design, product engineering, operations management, sales |
| Tier 1 | Equipment makers, materials suppliers, EDA and IP vendors, OSAT or test partners (for the share outsourced), mask shops (if not internal) | Foundry, OSAT, mask shop (often via foundry), EDA and IP vendors, substrate makers |
| Tier 2 | Subsystem and component suppliers to equipment makers, wafer makers' suppliers, chemical and gas formulators | Wafer makers, equipment makers, photoresist and chemical suppliers, substrate material suppliers |
| Tier 3 | Raw materials: polysilicon, quartz, specialty gases, metals | Raw materials, plus foundry and OSAT subsuppliers |

The key structural difference is that in a fabless supply chain the **foundry becomes a Tier 1 supplier that sits between the focal firm and most of the material and equipment ecosystem**. The focal firm may have little direct visibility into the foundry's own Tier 2 and Tier 3 suppliers. In an IDM, those upstream relationships are the focal firm's direct responsibility, which gives more control but also more procurement and risk-management workload.

### The IDM Model

#### Structure

An IDM operates design groups, one or more wafer fabs, usually assembly and test facilities, and a global sales organization. Manufacturing is typically managed as an internal operations function with its own capacity planning, tool-fleet management, yield engineering, and quality systems.

#### IDM Subtypes

| Subtype | Typical Products | Why the Fab Is Strategic |
| --- | --- | --- |
| Memory IDM | DRAM, NAND flash | Process leadership and cost per bit are the product. Design and process are tightly co-developed. |
| Analog, power, and mixed-signal IDM | Power management, amplifiers, data converters, drivers | Specialty processes (for example bipolar-CMOS-DMOS, high-voltage, and trimmed analog) are differentiating and may not be offered by foundries on equivalent terms. |
| Microcontroller and embedded IDM | Automotive and industrial MCUs with embedded non-volatile memory | Embedded memory process integration and long product lifetimes with qualification burdens. |
| Discrete and wide-bandgap IDM | MOSFETs, IGBTs, silicon carbide (SiC), gallium nitride (GaN) devices | Device physics and process are inseparable, and substrate supply is often vertically integrated. |
| Leading-edge logic IDM | CPUs and high-performance SoCs | Process and product roadmap co-optimization, with internal volume to fill fabs. Some also sell foundry services. |

Classifications evolve as firms restructure, so treat any company-to-subtype mapping as time-dependent.

#### Advantages

- **Process-product co-optimization.** Designers can request process modifications, and the fab can tune the process for the product. This matters most for analog, power, and memory.
- **Supply assurance and priority control.** Capacity allocation, hot-lot prioritization, and schedule trade-offs are internal decisions, not negotiated with a third party.
- **Intellectual property containment.** Process recipes and design data remain inside one organization, which reduces leakage exposure.
- **Quality and traceability.** End-to-end control simplifies lot genealogy, excursion containment, and change management, which is valuable for automotive, aerospace, and medical grades.
- **Long product lifecycles.** For parts supported for 10 to 20 years, owning the process helps maintain supply of mature products.

#### Risks

- **Capital intensity.** Building and re-equipping fabs requires large, lumpy investment with long payback periods.
- **Utilization risk.** Fixed costs (depreciation, facility, and fixed labor) must be spread across wafers. When demand falls, the cost per wafer rises sharply.
- **Technology-node treadmill.** For leading-edge logic, keeping pace with process roadmaps requires continuous multi-billion-dollar investment. A lag in process capability directly harms product competitiveness.
- **Concentration of operational risk.** A fab outage, contamination event, or regional hazard can interrupt a product family if no qualified second site exists.
- **Cyclicality.** Capacity additions are slow to build while demand cycles are fast, which tends to produce alternating shortage and oversupply periods.

#### Internal Capacity Planning

IDMs run sales and operations planning (S&OP) that converts demand forecasts into wafer start plans, tool purchase decisions, and cleanroom expansion schedules. Because tools have long lead times and re-entrant process flows create long cycle times, planning horizons span quarters to years. Common levers include **internal transfer pricing** (so product lines see a fab cost signal), **foundry-augmentation** (buying external wafers at peak demand), and **die banks** to decouple front-end and back-end.

### The Fabless Model

#### Structure and Capabilities

A fabless company concentrates investment in:

- Architecture, RTL design, verification, and physical design
- Design for test (DFT) and test program development
- Software, firmware, and ecosystem support, which often account for much of the competitive moat
- **Operations and foundry management**, a function that is easy to underestimate. It covers wafer start planning, yield monitoring, quality, product change notifications (PCNs), NPI (new product introduction), and supplier business management.

#### Interfaces with the Manufacturing Network

| Interface | Counterparty | Key Artifacts | Typical Contract Mechanisms | Main Risks |
| --- | --- | --- | --- | --- |
| Process access | Foundry | PDK, design rules, reference flows | Design enablement agreements, NDAs | PDK version changes, node end-of-life |
| Prototyping | Foundry | Multi-project wafer (MPW) shuttle slots | Per-shuttle fees | Shuttle schedule limitations |
| Production release | Foundry, mask shop | GDSII or OASIS, tapeout checklist, mask data | NRE payments for masks | Respins, mask defects |
| Wafer supply | Foundry | Wafer start schedule, lot travelers, wafer maps | Long-term agreements, capacity reservations, prepayments, take-or-pay | Allocation cuts, price increases, non-cancellable commitments |
| Back-end | OSAT | Test programs, assembly bill of materials, package qualification data | Per-unit pricing, capacity commitments | Substrate shortages, test capacity constraints |
| IP and tools | EDA and IP vendors | Licenses, royalties | Subscription and royalty terms | License continuity, royalty burden |
| Channel | Distributors, EMS, OEMs | Forecasts, shipments, traceability records | Supply agreements, VMI | Demand signal distortion |

#### Advantages

- **Capital efficiency.** Avoids building and maintaining fabs, which allows investment to concentrate on design and software.
- **Access to leading-edge process.** A fabless company can use the most advanced process available from foundries without funding the process development itself.
- **Flexibility.** The company can switch nodes or foundries between products and scale R&D headcount without fab dependencies.
- **Focus.** Management attention goes to architecture, ecosystem, and customer relationships.

#### Risks

- **Allocation dependence.** In tight markets, the foundry decides who gets capacity. Smaller customers can be deprioritized.
- **Price exposure.** Wafer prices are set through negotiation and can rise at advanced nodes.
- **Process parity.** Competitors on the same foundry process have access to similar transistors, so differentiation must come from architecture, design quality, and software.
- **Non-cancellable commitments.** Prepayments and take-or-pay terms convert fixed risk back onto the balance sheet, which partly offsets the capital-light advantage.
- **Porting cost.** A design is implemented against a specific foundry's PDK. Moving to a second foundry generally requires substantial re-implementation and requalification, so true dual-sourcing at advanced nodes is difficult. Effort varies by node and design.
- **Limited upstream visibility.** The foundry's own material and equipment dependencies are mostly invisible to the fabless customer unless the contract requires disclosure.
- **Geographic concentration.** Many advanced-node fabs and packaging sites are concentrated in a few regions. [Inference] This concentration raises exposure to natural hazards, utilities constraints, and geopolitical events, though probabilities are uncertain.

#### Working Capital and Balance Sheet Effects

A fabless company typically carries inventory (wafers, die bank, finished goods), supplier prepayments, and purchase commitments. When demand falls, excess inventory can be written down. Because lead times from wafer start to shipped unit can span months, forecasting error converts directly into either shortage or obsolescence.

### Hybrid and Emerging Variants

| Variant | Description | Supply Chain Implication |
| --- | --- | --- |
| Fab-lite or asset-light | Keeps selected fabs (often specialty or mature nodes) and buys other wafers externally. | Dual supply base, more complex planning, partial exposure to both models' risks. |
| IDM with a foundry arm | Sells manufacturing capacity to third parties in addition to making its own products. | Needs internal firewalls to protect customer IP, plus transparent allocation rules between internal and external demand. |
| Virtual IDM | A fabless company that co-develops process, packaging, and capacity with long-term partners, with tight data sharing. | Contractual depth resembles an IDM without owning assets. |
| Systems company with custom silicon | An end-product or cloud company designs its own chips and buys manufacturing from foundries and OSATs. | Fabless supply structure, but demand is largely captive, which simplifies forecasting and changes the negotiating position. |
| Design services and ASIC houses | Provide design implementation, IP integration, and sometimes turnkey manufacturing management. | Adds a service tier between the product owner and the foundry. |
| Chiplet-based integration | A product composed of multiple dies, possibly from different process nodes or sources, integrated in an advanced package. | Multiple foundry and packaging relationships per product, and known-good-die flows become critical. |
| Regionally partnered IDM or JV fabs | Joint ventures or government-supported fabs formed to localize capacity. | Adds ownership, governance, and subsidy-compliance complexity. |

Examples commonly cited for each archetype include Texas Instruments, Infineon, STMicroelectronics, Micron, and SK hynix (IDM-type), Qualcomm, NVIDIA, AMD, Broadcom, and MediaTek (fabless), and TSMC, GlobalFoundries, and UMC (pure-play foundries). These classifications are illustrative and change over time.

### Comparative Analysis

| Dimension | IDM | Fabless |
| --- | --- | --- |
| Capital intensity | Very high (fabs, tool replacement, cleanrooms) | Low to moderate (design tools, NRE, prepayments) |
| Cost structure | High fixed cost in manufacturing | Mostly variable (wafer and service prices) plus NRE |
| Utilization risk | Borne by the IDM | Borne by the foundry, partially passed back via commitments |
| Process control | Direct, with ability to tune process to product | Indirect, limited to foundry-offered options |
| Time to market | Can be fast for in-house process, slower if the fab roadmap lags | Depends on foundry schedule, shuttle slots, and PDK maturity |
| Node and supplier flexibility | Low in the short term (fab is committed) | Higher, though porting a design is costly |
| Supply assurance | Direct priority control over own fabs | Depends on allocation and contract strength |
| IP exposure | Contained internally | Shared with foundry and OSAT under NDAs and process controls |
| Scalability | Limited by fab build cycles | Limited by foundry allocation |
| Quality and traceability | End-to-end internal control | Contract-based, with data transferred between parties |
| Cyclical exposure | Fixed-cost deleveraging in downturns | Inventory and commitment risk in downturns |
| Organizational complexity | High (manufacturing operations, environmental and safety compliance, facilities) | Moderate (supplier management and quality assurance) |
| Typical focus | Process-differentiated products and long-lifecycle markets | Architecture-differentiated products and fast-moving markets |

### Economics

#### IDM Cost per Wafer and Break-Even Utilization

For a fab with installed capacity $N$ (wafers per year), annual fixed cost $F$, and variable cost per wafer $v$, the cost per wafer at utilization $u$ is:

$$C_{IDM}(u) = \frac{F}{uN} + v$$

A fabless alternative buys wafers at foundry price $P$. Setting $C_{IDM}(u^*) = P$ gives the break-even utilization:

$$u^* = \frac{F}{N\,(P - v)}$$

Below $u^*$, buying from a foundry is cheaper on a per-wafer basis. Above it, internal manufacturing is cheaper. This ignores strategic factors such as process differentiation, supply assurance, and IP protection, and it assumes $P$ is stable, which may not hold in tight markets.

**Example**

Illustrative values: a fab with $N = 600{,}000$ wafers per year, fixed cost $900 million per year, variable cost $1,000 per wafer, and a comparable foundry wafer price of $3,000.

```python
F = 900e6        # annual fixed cost (USD)
N = 600_000      # installed capacity (wafers per year)
v = 1000         # variable cost per wafer (USD)
P = 3000         # comparable foundry wafer price (USD)

def idm_cost(u):
    return F / (u * N) + v

for u in (1.0, 0.9, 0.8, 0.75, 0.6, 0.5):
    c = idm_cost(u)
    print(f"{u:>5.0%} | IDM ${c:,.2f} | foundry ${P:,.2f} | delta ${P - c:,.2f}")

u_star = F / (N * (P - v))
print(f"Break-even utilization: {u_star:.2%}")
```

**Output**

```plaintext
 100% | IDM $2,500.00 | foundry $3,000.00 | delta $500.00
  90% | IDM $2,666.67 | foundry $3,000.00 | delta $333.33
  80% | IDM $2,875.00 | foundry $3,000.00 | delta $125.00
  75% | IDM $3,000.00 | foundry $3,000.00 | delta $0.00
  60% | IDM $3,500.00 | foundry $3,000.00 | delta $-500.00
  50% | IDM $4,000.00 | foundry $3,000.00 | delta $-1,000.00
Break-even utilization: 75.00%
```

At 100% utilization the IDM saves $500 per wafer. At 50\% utilization it pays $1,000 per wafer more than the foundry price. This asymmetry explains why IDMs often use foundry capacity for peak demand and fill their fabs with products that benefit most from internal process control.

#### Blended Sourcing for Fab-Lite Firms

If a fraction $\alpha$ of wafers come from internal fabs at cost $C_{int}$ and the rest from foundries at price $P$, the blended cost is:

$$C_{blend} = \alpha\,C_{int} + (1-\alpha)\,P$$

Raising $\alpha$ lowers cost only if internal fabs run above their break-even utilization.

#### Fabless NRE Amortization

Per-unit cost for a fabless product includes amortized one-time costs. With non-recurring engineering cost $NRE$ and lifetime volume $V$:

$$C_{total} = C_{unit} + \frac{NRE}{V}$$

Here $C_{unit}$ is the recurring unit cost (wafer, assembly, test, yield loss). At advanced nodes, mask-set and design NRE rise sharply, so fabless economics favor products with high volume or high price per unit. Low-volume products may be better served by mature nodes, MPW prototyping, or specialty processes.

#### Capital Intensity

$$CI = \frac{\text{Capex}}{\text{Revenue}}$$

Fabless firms typically show low capex intensity. IDMs, especially in memory and leading-edge logic, can show far higher capex intensity that swings with the investment cycle. These are indicative patterns, so check current financial filings for actual figures.

### Supply Chain Architecture Implications

#### Contracting and Planning Mechanisms

| Mechanism | Purpose | Notes |
| --- | --- | --- |
| Long-term agreement (LTA) | Secures capacity and pricing over multiple years | Often includes minimum volumes |
| Capacity reservation and prepayment | Funds foundry or OSAT expansion in exchange for priority | Moves capital risk to the buyer |
| Take-or-pay | Buyer pays for committed volume whether or not consumed | Increases downside risk in downturns |
| Frozen forecast window | Wafer starts inside the window cannot be changed | Lead time of fab cycle often sets the window length |
| Die bank or wafer bank | Buffer between front-end and back-end | Trades inventory cost for responsiveness |
| Consignment and vendor-managed inventory | Positions stock near the consumer | Shifts ownership timing and visibility |
| Product change notification (PCN) clauses | Governs supplier-initiated process or material changes | Critical for automotive and industrial grades |
| Quality agreements | Defines defect-rate targets and failure-analysis response times | Usually includes traceability requirements |
| IP and data protection terms | Protect design and process data | Essential where a foundry also serves competitors |

#### Information Flows

- **IDM:** Demand forecasts, wafer start plans, and yield data move within internal manufacturing execution and planning systems, so engineering feedback loops between fab and design are short.
- **Fabless:** Information crosses company boundaries. Forecasts go to the foundry and OSAT. Wafer maps, parametric data, and test results flow back. Data standardization, timeliness, and confidentiality controls determine how quickly an excursion can be detected and contained.

#### Resilience Practices

- **IDM:** Qualify second fab sites using replicate-exactly process transfer methods, maintain strategic inventory of long-lead products, and diversify equipment and material suppliers.
- **Fabless:** Maintain multi-year capacity agreements, qualify alternate OSATs and substrates early, hold buffer inventory at the stage with the longest lead time and lowest product proliferation, and where feasible choose processes and packages offered by more than one supplier.
- **Both:** Map sub-tier suppliers, monitor lead times and yield trends, and run scenario planning for regional disruptions. Behavior of real supply networks varies, so plans should be stress-tested against specific supplier footprints.

#### Compliance and Trust Considerations

Export controls, customs regimes, and government trusted-supplier programs may restrict where certain products can be manufactured or sold. IDMs must manage these constraints across their own sites, while fabless firms must flow requirements down to foundries and OSATs through contracts. Regulations change frequently, so confirm current requirements for the specific products and jurisdictions involved.

### Choosing and Transitioning Between Models

```mermaid
flowchart TD
    Q1{"Does product performance depend on a proprietary or specialty process?"}
    Q1 -->|Yes| Q2{"Is there enough internal volume to keep fabs above break-even utilization?"}
    Q1 -->|No| FAB["Fabless or fabless-like model"]
    Q2 -->|Yes| IDMN["IDM or fab-lite model"]
    Q2 -->|No| Q3{"Does a foundry offer a suitable specialty process?"}
    Q3 -->|Yes| FAB2["Fabless on a specialty foundry process"]
    Q3 -->|No| HYB["Hybrid: partner fabs, co-investment, or shared capacity"]
```

**Decision Criteria**

| Criterion | Favors IDM | Favors Fabless |
| --- | --- | --- |
| Process differentiation | Product needs custom or specialty process | Standard foundry process suffices |
| Volume and utilization | Stable, high internal volume | Variable or uncertain volume |
| Capital availability | Strong funding or public support | Limited capital |
| Product lifetime | Very long, qualification-heavy lifecycles | Shorter cycles with fast node migration |
| IP sensitivity | High need to contain process and design data | Acceptable with contractual protection |
| Need for leading-edge node | Only if the firm can fund process leadership | Access via foundries |
| Supply assurance | Direct control is a priority | Contracts and diversification are sufficient |

A weighted scoring model can formalize this. For criteria weights $w_i$ and scores $s_i$ for an option:

$$S = \sum_i w_i\,s_i$$

Scores should be treated as structured judgment, not precise measurement.

#### Transition Scenario: IDM Moving to Fab-Lite

1. **Segment the portfolio.** Identify products on nodes or processes that a foundry can serve equivalently, and products that depend on the specialty process.
2. **Select partners and port.** Choose foundries, then port or redesign products against the foundry PDK. Porting effort differs widely by product type, and analog and mixed-signal parts are often harder than digital ones.
3. **Qualify.** Run reliability qualification, update datasheets if parameters shift, and issue PCNs. Automotive and industrial customers often require formal requalification.
4. **Manage the transition inventory.** Build last-time stock or die bank to bridge the cut-over window.
5. **Rationalize fabs.** Divest, convert, or consolidate fabs, and retain those with strategic processes.
6. **Rebuild the organization.** Add supplier management, foundry quality engineering, and contract governance capabilities.

#### Transition Scenario: Fabless Adding Captive or Partnered Capacity

A fabless company facing recurring allocation shortfalls may pursue prepaid capacity, joint investments with a foundry or OSAT, or acquire back-end capacity. This reduces supply risk but moves it toward the IDM cost structure, with fixed commitments and utilization risk. The company should size the commitment against its demand forecast uncertainty before committing.

### Key Performance Indicators

| KPI | Relevance | Model Most Affected |
| --- | --- | --- |
| Fab utilization | Fixed-cost absorption | IDM |
| Cost per wafer | Manufacturing competitiveness | IDM, and foundry price tracking for fabless |
| Capex intensity | Capital burden | IDM |
| Share of wafers from the largest foundry | Concentration risk | Fabless |
| Purchase commitments and prepayments (as share of revenue) | Contractual exposure | Fabless |
| Inventory days (wafers, die bank, finished goods) | Working capital and obsolescence risk | Both |
| Probe, assembly, and final-test yield | Cost and quality | Both |
| Wafer cycle time | Lead time responsiveness | Both |
| Time from tapeout to production release | Time to market | Both |
| DPPM and field returns | Quality outcomes | Both |
| On-time, in-full delivery | Customer service level | Both |
| Time to qualify a second source | Resilience | Both |

### Common Pitfalls

- Treating the choice as binary and ignoring hybrid sourcing strategies.
- Evaluating make-versus-buy only at peak utilization and ignoring downturn exposure.
- Assuming a fabless design can be easily dual-sourced across foundries without porting and requalification effort.
- Underestimating the operations and supplier management capability needed to run a fabless supply chain.
- Ignoring sub-tier visibility. Foundry and OSAT disruptions often originate with their own material or equipment suppliers.
- Signing take-or-pay commitments without scenario analysis of demand downside.
- Allowing foundry-arm or shared-capacity arrangements without clear allocation rules and IP firewalls.

**Key Points**

- The IDM and fabless models differ mainly in who owns manufacturing assets and who bears fixed-cost and utilization risk.
- Break-even utilization $u^* = F / (N(P - v))$ gives a first-order quantitative test for make versus buy, but strategic factors can outweigh it.
- Fabless firms trade capital intensity for contractual, allocation, and concentration risk, and the foundry becomes a critical Tier 1 supplier with limited upstream visibility.
- Hybrid models are common, and each adds planning and governance complexity.
- Model transitions trigger porting, requalification, PCN, and contract changes that need long lead times.

**Conclusion**

Fabless and IDM models are two ends of a spectrum of vertical integration in semiconductor supply chains. The IDM approach internalizes manufacturing to gain process control, supply priority, and IP containment, at the cost of heavy capital and utilization risk. The fabless approach externalizes manufacturing to gain capital efficiency and access to leading-edge capacity, at the cost of dependence on foundry and OSAT allocation, pricing, and roadmaps. Effective supply chain architecture matches the model to the product's process dependence, volume stability, lifecycle, and risk tolerance, and uses contracts, buffers, qualification of alternates, and multi-tier visibility to manage the exposures that each model leaves behind.

**Related Topics**

- Foundry business models, process roadmaps, and node economics
- OSAT business models and advanced packaging ecosystems
- Fab capacity planning, utilization management, and S&OP
- Long-term agreements, capacity reservations, and take-or-pay contract design
- Chiplet architectures and known-good-die supply flows
- Yield engineering and its effect on make-versus-buy economics
- Multi-tier supply chain mapping and sub-tier visibility
- Government industrial policy, subsidies, and regional fab localization
- Export controls and trusted-supplier requirements
- Automotive and industrial qualification, PCN governance, and long-lifecycle supply