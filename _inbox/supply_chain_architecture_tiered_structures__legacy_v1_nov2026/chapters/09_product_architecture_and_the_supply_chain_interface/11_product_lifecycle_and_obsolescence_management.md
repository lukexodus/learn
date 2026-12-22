## Product Lifecycle and Obsolescence Management


Product lifecycle management (PLM) governs a product from concept through disposal. Obsolescence management is the discipline of keeping a product manufacturable, supportable, and compliant when its parts, materials, software, processes, or suppliers disappear before the product itself is retired. In a tiered supply chain the two are tightly coupled. The original equipment manufacturer (OEM) owns the product lifecycle, but the lifecycles of the components come from Tier 1, Tier 2, Tier 3, and raw-material suppliers who run on different clocks. The product's architecture determines how much of that mismatch becomes cost.

### Introduction and Scope

A product has several lifecycles at once:

- **Market lifecycle:** introduction, growth, maturity, decline.
- **Engineering lifecycle:** concept, design, validation, ramp, production, sustaining engineering, phase-out.
- **Support lifecycle:** spares, repair, software updates, and warranty obligations, which often continue long after production ends.
- **Component lifecycle:** each part, material, and process inside the product has its own introduction-to-discontinuance curve.

Obsolescence is the gap between when a product must be supported and when its inputs remain available. This topic covers how to detect that gap early, size it, choose a resolution, and design products and supplier relationships so the gap is cheap to close.

**Key Points**

- Obsolescence is a supply chain interface problem. The OEM, Tier 1, and Tier 2 suppliers each see only part of the bill of materials (BOM).
- Component lifecycles are usually shorter than the support horizon of long-lived products (industrial, medical, automotive, aerospace, defense, energy, rail).
- Proactive management (monitoring, forecasting, architecture choices, contract terms) is generally cheaper than reactive management (emergency buys, brokers, unplanned redesign).
- Product architecture (modularity, interface stability, abstraction layers) limits the "blast radius" of any single part going end-of-life (EOL).
- Obsolescence extends beyond hardware to software, firmware, tooling, test equipment, processes, regulations, and skills.
- Specific durations, notice periods, and contractual obligations vary by supplier, industry, contract, and jurisdiction. Verify them against current agreements and standards.

### Core Terminology

| Term | Meaning |
| --- | --- |
| **PLM** | Product lifecycle management: the processes and systems that manage product data, configuration, and change from concept to disposal. |
| **DMSMS** | Diminishing Manufacturing Sources and Material Shortages: the term, originating in US defense practice, for loss or impending loss of manufacturers or suppliers of items or raw materials. |
| **EOL** | End of life: the supplier will stop producing or selling the item. |
| **NRND** | Not recommended for new designs: a supplier status signaling that the item is still sold but heading toward discontinuance. |
| **PCN / PDN** | Product change notification / product discontinuance notification issued by a supplier. |
| **LTB / LTD** | Last-time buy (final order window) / last-time delivery (final shipment date). |
| **YTEOL** | Estimated years to end of life for a part. |
| **AML / AVL** | Approved manufacturer list / approved vendor list: the sources a company has qualified for each item. |
| **FFF** | Form, fit, and function: the criteria for a drop-in replacement. |
| **Where-used** | Query that finds every assembly and tier in which a part number appears. |
| **BOM health** | Share or score of BOM lines that are active, multi-sourced, and have adequate remaining life. |
| **Longevity program** | Supplier commitment to supply certain parts for a stated period (often 10 years or more). |
| **Die bank / wafer bank** | Inventory of unpackaged die or wafers stored to allow later packaging and test. |
| **Aftermarket source** | Manufacturer authorized to continue producing or supporting discontinued parts. |
| **Technology refresh** | Planned redesign to replace aging technology on a schedule, independent of any single part failure. |
| **Sustainment** | Activities that keep a fielded product operational and supportable. |
| **E&O** | Excess and obsolete inventory, typically carried as a financial reserve. |
| **Effectivity** | The date, serial number, or lot range from which a change applies. |

### Lifecycle Perspectives

#### Market Lifecycle and the Supply Chain Interface

| Phase | Demand profile | Supply chain interface priorities | Obsolescence posture |
| --- | --- | --- | --- |
| Introduction | Low, uncertain | Select parts with adequate longevity, qualify alternates early, avoid NRND parts | Design-time prevention is cheapest |
| Growth | Rising | Secure capacity, add second sources, lock the AVL | Confirm supplier longevity commitments |
| Maturity | Stable | Cost-down, value engineering, periodic BOM health reviews | Steady monitoring, planned resolutions |
| Decline | Falling | Last-time buys, sell-through, last-order dates | Contain E&O exposure, plan end of support |
| Post-production service | Spares only | Spares provisioning, aftermarket sources, repair/refurbish | Highest exposure for long-support products |

#### Engineering Lifecycle

A typical hardware sequence is:

1. Concept and requirements
2. Architecture and design
3. Prototype validation (often staged as engineering, design, and production validation tests)
4. New product introduction (NPI) and ramp
5. Volume production
6. Sustaining engineering
7. Phase-out
8. End of support
9. Disposal or take-back

Parts-selection decisions in steps 1 to 3 determine most of the obsolescence exposure in steps 5 to 8. The PLM item master should carry a lifecycle state (for example prototype, released, restricted, obsolete) with effectivity dates so that change orders propagate cleanly.

#### Component Lifecycle

A semiconductor, display, connector, or material typically moves through a status sequence like this:

```mermaid
stateDiagram-v2
    [*] --> Introduction
    Introduction --> Active
    Active --> NRND
    NRND --> LastTimeBuy
    LastTimeBuy --> Discontinued
    Active --> Discontinued
    Discontinued --> Aftermarket
    Aftermarket --> [*]
    Discontinued --> [*]
```

Not every part passes through every state. Some parts go from active to discontinued with little warning, especially when a supplier is acquired, a fab closes, or a process is retired.

#### Service and Support Lifecycle

Support obligations (warranty, contractual spares availability, regulatory repair obligations, safety updates) often outlast production. The service bill of materials (service BOM) lists the parts that must remain available for repair. It is frequently a subset of the production BOM and is often neglected in obsolescence analysis.

### Lifecycle Mismatch and Clockspeed

Charles Fine's "clockspeed" concept describes how fast different industries, technologies, and organizations evolve. A product that integrates fast-clockspeed components (processors, memory, wireless modules, displays) into a slow-clockspeed product (industrial equipment, aircraft, medical systems, infrastructure) inherits a structural mismatch.

For part $i$, the coverage gap is:

$$G_i = L^{supp} - L^{avail}_i$$

where $L^{supp}$ is the remaining years the product must be produced or supported, and $L^{avail}_i$ is the estimated remaining years the part will be obtainable. Any part with $G_i > 0$ needs a documented mitigation plan.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 350" width="780" height="350" role="img" aria-labelledby="lcTitle lcDesc" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title id="lcTitle">Product Lifecycle vs Component Availability (svg_diagram)</title>
<desc id="lcDesc">Timeline comparing a product with development, production and sustainment phases against three components with different availability windows, showing coverage gaps where parts end before product support ends.</desc>
<rect x="0" y="0" width="780" height="350" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#1f2937">Product Lifecycle vs Component Availability (svg_diagram)</text>
<g stroke="#e5e7eb" stroke-width="1">
<line x1="140" y1="52" x2="140" y2="262" />
<line x1="240" y1="52" x2="240" y2="262" />
<line x1="340" y1="52" x2="340" y2="262" />
<line x1="440" y1="52" x2="440" y2="262" />
<line x1="540" y1="52" x2="540" y2="262" />
<line x1="640" y1="52" x2="640" y2="262" />
<line x1="740" y1="52" x2="740" y2="262" />
</g>
<line x1="140" y1="262" x2="740" y2="262" stroke="#374151" stroke-width="1.5" />
<g fill="#374151" text-anchor="middle">
<text x="140" y="280">0</text>
<text x="240" y="280">5</text>
<text x="340" y="280">10</text>
<text x="440" y="280">15</text>
<text x="540" y="280">20</text>
<text x="640" y="280">25</text>
<text x="740" y="280">30</text>
<text x="440" y="298">Years from start of development (illustrative)</text>
</g>
<g stroke="#6b7280" stroke-width="1.2" stroke-dasharray="5,4">
<line x1="380" y1="50" x2="380" y2="262" />
<line x1="680" y1="50" x2="680" y2="262" />
</g>
<g fill="#374151" font-size="11" text-anchor="middle">
<text x="380" y="44">End of production (yr 12)</text>
<text x="680" y="44">End of support (yr 27)</text>
</g>
<text x="10" y="77" font-weight="bold" fill="#111827">Product</text>
<rect x="140" y="58" width="40" height="30" fill="#bfdbfe" stroke="#3b82f6" />
<text x="160" y="77" text-anchor="middle" font-size="11">Dev</text>
<rect x="180" y="58" width="200" height="30" fill="#bbf7d0" stroke="#16a34a" />
<text x="280" y="77" text-anchor="middle" font-size="11">Production</text>
<rect x="380" y="58" width="300" height="30" fill="#fde68a" stroke="#d97706" />
<text x="530" y="77" text-anchor="middle" font-size="11">Sustainment and service</text>
<text x="10" y="122" font-weight="bold" fill="#111827">Component A</text>
<text x="10" y="135" font-size="10" fill="#4b5563">(commercial-grade)</text>
<rect x="140" y="108" width="100" height="30" fill="#93c5fd" stroke="#2563eb" />
<text x="190" y="127" text-anchor="middle" font-size="11">Active supply</text>
<rect x="240" y="108" width="20" height="30" fill="#fb923c" stroke="#c2410c" />
<rect x="260" y="108" width="420" height="30" fill="#fecaca" stroke="#ef4444" stroke-dasharray="4,3" />
<text x="470" y="127" text-anchor="middle" font-size="11" fill="#7f1d1d">Coverage gap: 21 years</text>
<text x="10" y="172" font-weight="bold" fill="#111827">Component B</text>
<text x="10" y="185" font-size="10" fill="#4b5563">(longevity program)</text>
<rect x="140" y="158" width="280" height="30" fill="#93c5fd" stroke="#2563eb" />
<text x="280" y="177" text-anchor="middle" font-size="11">Active supply (15-year program)</text>
<rect x="420" y="158" width="20" height="30" fill="#fb923c" stroke="#c2410c" />
<rect x="440" y="158" width="240" height="30" fill="#fecaca" stroke="#ef4444" stroke-dasharray="4,3" />
<text x="560" y="177" text-anchor="middle" font-size="11" fill="#7f1d1d">Coverage gap: 12 years</text>
<text x="10" y="222" font-weight="bold" fill="#111827">Component C</text>
<text x="10" y="235" font-size="10" fill="#4b5563">(multi-sourced)</text>
<rect x="140" y="208" width="600" height="30" fill="#86efac" stroke="#16a34a" />
<text x="440" y="227" text-anchor="middle" font-size="11">Active supply (standard part, multiple qualified sources)</text>
<rect x="140" y="312" width="14" height="14" fill="#93c5fd" stroke="#2563eb" />
<text x="160" y="324" font-size="11" fill="#374151">Active supply</text>
<rect x="270" y="312" width="14" height="14" fill="#fb923c" stroke="#c2410c" />
<text x="290" y="324" font-size="11" fill="#374151">NRND / last-time-buy window</text>
<rect x="500" y="312" width="14" height="14" fill="#fecaca" stroke="#ef4444" stroke-dasharray="3,2" />
<text x="520" y="324" font-size="11" fill="#374151">Coverage gap</text>
</svg>

The diagram uses illustrative durations only.

### Types and Drivers of Obsolescence

| Type | Description | Typical example |
| --- | --- | --- |
| **Component (logistical)** | Part, material, or source no longer available | Microcontroller discontinued after a supplier portfolio rationalization |
| **Technological** | Better technology renders the current one uncompetitive or unsupported | Parallel display interface replaced by serial interfaces |
| **Functional** | Product no longer meets evolving requirements | Device lacks a newly mandated security feature |
| **Regulatory** | Law or standard restricts a substance or practice | Restrictions on lead, certain flame retardants, or certain fluorinated substances forcing part or process changes |
| **Software** | Operating system, library, toolchain, or license reaches end of support | Embedded OS version leaves vendor support |
| **Process and tooling** | Manufacturing or test equipment, fixtures, or processes become unsupported | Reflow profile or test fixture tied to a retired machine |
| **Knowledge** | Skills and design data are lost | Only retiring staff understand a legacy firmware base |
| **Style / planned** | Deliberate or fashion-driven replacement | Annual consumer product refresh cycles |

Common supplier-side drivers include low-volume demand relative to consumer volumes, fab or process-node retirement, mergers and acquisitions, supplier insolvency, regulatory restrictions, raw-material shortages, and trade or export constraints. Not all drivers can be observed from the OEM's position.

### Propagation Through Supply Chain Tiers

A supplier's discontinuance notice travels up the chain, and each tier translates it into its own part numbers. Demand signals and last-time-buy commitments travel back down.

```mermaid
flowchart LR
    subgraph T3["Tier 3: components and materials"]
        S3["Semiconductor or materials supplier"]
    end
    subgraph T2["Tier 2: sub-assemblies"]
        S2["Module or board supplier"]
    end
    subgraph T1["Tier 1: systems"]
        S1["System integrator"]
    end
    subgraph OEM["OEM"]
        O["Product owner"]
    end
    S3 -- "PCN or EOL notice" --> S2
    S2 -- "Notice mapped to module part number" --> S1
    S1 -- "Notice mapped to system part number" --> O
    O -. "Demand forecast and LTB commitments" .-> S1
    S1 -. "Aggregated demand" .-> S2
    S2 -. "Aggregated demand" .-> S3
```

#### Structural Problems at the Interface

- **Hidden obsolescence:** a Tier 1 module may contain a part that is EOL, and the OEM sees only the module part number unless the contract requires sub-tier BOM visibility.
- **Notification latency:** each tier needs time to analyze, re-map, and forward a notice, which consumes part of the supplier's last-time-buy window.
- **Part number translation:** one component notice can map to many assemblies at several tiers, so where-used analysis must span organizational boundaries.
- **Last-time-buy amplification:** if each tier independently adds a safety margin to its LTB, the signal reaching the component maker is inflated. With three tiers each adding 20%, the compounded multiplier is $1.2^3 = 1.728$, or about 73% above true demand (illustrative arithmetic). Coordinating a single LTB owner reduces this effect and the resulting excess inventory.
- **Information asymmetry:** component makers see aggregated demand, not end-product plans, and OEMs rarely see component makers' roadmaps.

#### Design Authority and Responsibility Models

| Model | Design authority | Who owns obsolescence resolution | Risks |
| --- | --- | --- | --- |
| **Build-to-print** | OEM | OEM, with the supplier notifying | OEM must run full obsolescence capability; supplier may not flag issues |
| **Build-to-specification (FFF)** | Tier 1 | Tier 1, within agreed form-fit-function limits | OEM may lose visibility; changes can still affect qualification |
| **Catalog / commercial module** | Module supplier | Supplier decides; OEM reacts | Module may be discontinued entirely; OEM must manage module-level lifecycle |
| **Shared / joint development** | Split by subsystem | Defined per subsystem in the agreement | Gaps at subsystem boundaries if ownership is unclear |

Contracts should state who monitors, who is notified, who funds resolution, who may approve substitutions, and who owns the resulting design data.

### Architecture as Obsolescence Control

Product architecture determines how far a single part change propagates.

#### Integral versus Modular Architecture

- In an **integral** architecture, functions are tightly intertwined. A change to one element tends to force changes elsewhere (board layout, firmware, enclosure, certification).
- In a **modular** architecture with stable, well-specified interfaces, an element can be replaced while the rest of the product remains unchanged.

#### Blast Radius via Dependency Structure Matrix

A dependency structure matrix (DSM) $D$ records $d_{ij}=1$ if element $j$ depends on element $i$. The set of elements affected by a change in $i$ is found with the Boolean reachability matrix:

$$R = \bigvee_{k=0}^{n-1} D^{k}$$

The blast radius of element $i$ is the count of nonzero entries in its row of $R$, excluding itself. Elements with a high blast radius and a high obsolescence probability are priority candidates for interface abstraction or early mitigation.

**Example**

For a display panel with a fast obsolescence clock:

- **Integral design:** the panel connects directly to the main board, the firmware contains panel timing, and the bezel is dimensioned to the panel. A panel change reaches the main board, firmware, and enclosure, so the blast radius is 3 (excluding the panel).
- **Modular design:** the panel sits on a daughterboard that converts to a standard interface, timing parameters are held in configuration data, and the bezel has tolerance for a family of panels. A panel change reaches only the daughterboard, so the blast radius is 1.

#### Architecture Tactics

| Tactic | How it reduces obsolescence cost |
| --- | --- |
| **Hardware abstraction layers** | Isolate processor, peripheral, and driver changes below a stable software interface |
| **Standard form factors and buses** | Use published standards (for example computer-on-module specifications, OpenVPX, or SOSA in defense) so boards can be substituted by multiple vendors |
| **Pin-compatible or footprint-compatible families** | Allow drop-in replacement within a vendor family or across vendors |
| **Dual-footprint layouts** | Place alternate footprints on the board for hard-to-source parts |
| **Configuration over code** | Keep device-specific parameters in data, not hard-coded |
| **Over-provisioned headroom** | Leave processing, memory, and I/O margin so a successor part can emulate the legacy one |
| **Modular partitioning by clockspeed** | Group fast-clockspeed functions (compute, wireless, display) on replaceable modules |
| **Open architectures (MOSA-style)** | Use modular open system approaches so that components and suppliers can be competed and replaced |
| **Interface stability commitments** | Treat interface control documents as long-lived, versioned contracts between tiers |

Modularity has costs: extra connectors, area, assembly steps, and interface reliability. The decision should weigh those against expected obsolescence exposure over the support horizon.

### Management Strategy Hierarchy

Obsolescence management is usually described at three levels:

- **Reactive:** respond after a notice arrives.
- **Proactive:** monitor, forecast, and prepare so notices are anticipated.
- **Strategic:** shape architecture, supplier agreements, and portfolio decisions to reduce exposure.

#### Resolution Options

| Resolution | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Existing stock** | Use inventory across the supply chain | Fast, no change | Finite; stock may be at other tiers |
| **Last-time buy** | Purchase the forecast lifetime quantity before the window closes | No redesign; known cost | Forecast risk, carrying cost, storage and shelf-life risk |
| **Aftermarket source** | Authorized manufacturer continues production or supply | Original FFF, qualified source | May be costly; may only cover some parts |
| **Die or wafer bank** | Store unpackaged die for later packaging | Extends life of silicon | Needs a packaging and test source; upfront cost |
| **Drop-in substitute** | Equivalent FFF part | Minimal change | Subtle differences (timing, tolerances) can need requalification |
| **Emulation** | Replace with a modern device or FPGA reproducing legacy behavior | Preserves interface | Engineering effort; verification burden |
| **Uprating** | Qualify a commercial part for a harsher environment | Wider choice | Reliability data must justify it |
| **Reclamation / cannibalization** | Harvest parts from retired units | Possible when no other option exists | Limited, variable condition, traceability risks |
| **Minor redesign** | Board or firmware change to absorb a new part | Moderate cost | Requalification and documentation |
| **Major redesign / technology refresh** | Rework a subsystem or product | Resets the obsolescence clock | Highest cost; may trigger recertification |

#### Strategy Layers

| Layer | Representative practices |
| --- | --- |
| **Reactive** | Triage notices, perform where-used analysis, select a resolution, update the BOM and documentation |
| **Proactive** | Continuous BOM monitoring, YTEOL tracking, risk scoring, alternates pre-qualified, periodic health reviews |
| **Strategic** | Preferred-parts policies at design gates, longevity-program parts, modular architectures, supplier agreements with notice and LTB rights, planned technology refresh cadence |

### Management Process and Governance

```mermaid
flowchart TD
    A["Trigger: PCN, EOL notice, NRND status, or forecast alert"] --> B["Triage: identify affected part numbers"]
    B --> C["Where-used analysis across BOMs and tiers"]
    C --> D["Impact assessment: demand, stock, lead time, cost, compliance"]
    D --> E{"Resolution selected?"}
    E -->|"Drop-in alternate"| F["Qualify form-fit-function substitute"]
    E -->|"Lifetime buy"| G["Size and place last-time buy"]
    E -->|"Aftermarket source"| H["Authorized aftermarket or die bank"]
    E -->|"Redesign"| I["Engineering change and requalification"]
    F --> J["Update BOM, AVL, and documentation"]
    G --> J
    H --> J
    I --> J
    J --> K["Notify downstream tiers and customers, close the case"]
```

#### Elements of an Obsolescence Management Plan

A plan (in defense practice, a DMSMS management plan) typically defines:

- **Scope:** products, assemblies, software, and tiers covered.
- **Roles and responsibilities:** monitoring, decision authority, funding, and tier-level duties.
- **Data sources and tools:** supplier notifications, commercial parts-data services, government alert exchanges (for example GIDEP in the US), supplier roadmaps.
- **Review cadence:** how often BOMs are scanned and risk is reviewed.
- **Risk thresholds:** the criteria that trigger a resolution project.
- **Resolution selection criteria:** cost, risk, schedule, certification impact.
- **Funding mechanism:** how resolution costs are budgeted and shared with customers or suppliers.
- **Reporting and metrics.**

#### Minimum Data Model for Obsolescence Tracking

| Attribute | Purpose |
| --- | --- |
| Manufacturer part number and manufacturer | Unique identification |
| Lifecycle status and status date | Active, NRND, LTB, discontinued |
| Estimated end-of-life date or YTEOL | Forecast |
| Number of qualified sources | Supply risk |
| Cross-references and alternates | Resolution options |
| Lead time and minimum order quantity | LTB and buy planning |
| Where-used assemblies, tiers, and effectivity | Impact scope |
| Annual usage and forecast | Demand for sizing |
| Risk score and review date | Prioritization |

#### Integration With New Product Introduction

At design gates, obsolescence criteria can be enforced:

- Reject parts in NRND or discontinued status.
- Require remaining estimated life $\geq$ planned production plus support period, or a documented mitigation.
- Prefer multi-source and standard parts.
- Maintain a preferred-parts list with lifecycle-aware ratings.
- Require a BOM health score above a defined threshold before ramp (the threshold is an organizational choice).

Behavior of these processes in practice varies with company size, contract structure, and product regulation. Adapt rather than copy.

### Monitoring, Forecasting, and Risk Scoring

#### Part-Level and BOM-Level Risk

For part $i$, a simple score is:

$$R_i = P_i \times I_i$$

where $P_i$ is the probability of an obsolescence event in the review horizon and $I_i$ is an impact rating (for example on a 1 to 5 scale reflecting sourcing difficulty, qualification burden, and revenue exposure).

Assuming independent events, the expected number of events in the horizon and the probability of at least one event are:

$$E[N] = \sum_{i=1}^{n} p_i \qquad\qquad P_{any} = 1 - \prod_{i=1}^{n} (1 - p_i)$$

Independence is a simplifying assumption. Real events are often correlated (shared fabs, shared parent companies, shared regulations), so these formulas are optimistic when correlation is high.

For a large BOM the numbers become significant. With 500 parts each at a 2% annual event probability, $E[N] = 10$ events per year and $P_{any} = 1 - 0.98^{500} \approx 1$.

#### Life-Curve Forecasting

Forecast methods fall into three groups:

- **Supplier-declared:** status, longevity commitments, roadmaps.
- **Model-based:** survival models fit to historical lifecycle data. A Weibull model gives the probability a part is still available at time $t$:

$$S(t) = \exp\left[-\left(\frac{t}{\eta}\right)^{\beta}\right]$$

where $\eta$ is a scale parameter and $\beta$ is a shape parameter fitted from data.

- **Indicator-based:** signals such as sales trends, introduction of a successor, supplier acquisition, or technology node transition.

**Example**

Illustrative parameters $\eta = 8$ years and $\beta = 2.5$:

- $S(5) = \exp[-(5/8)^{2.5}] \approx 0.734$
- $S(10) = \exp[-(10/8)^{2.5}] \approx 0.174$
- Probability of surviving from year 5 to year 10, given the part is available at year 5: $0.174 / 0.734 \approx 0.237$

These parameters are hypothetical. Real fits depend on data quality, and forecasts for individual parts are uncertain [Inference].

#### BOM Risk Scoring Script

**Example**

```python
import math

bom = [
    # (part, p_annual, impact_1_to_5)
    ("CAP-0402-10uF", 0.01, 1),
    ("MCU-A100",      0.08, 4),
    ("FPGA-X200",     0.12, 5),
    ("CONN-CUSTOM",   0.05, 3),
    ("LCD-7IN",       0.20, 4),
]

risks = {name: p * impact for name, p, impact in bom}
expected_events = sum(p for _, p, _ in bom)
p_any = 1 - math.prod(1 - p for _, p, _ in bom)

for name, r in sorted(risks.items(), key=lambda kv: kv[1], reverse=True):
    print(f"{name:15s} risk={r:.2f}")
print(f"Expected events/yr: {expected_events:.2f}")
print(f"P(at least one event in 12 months): {p_any:.1%}")
```

**Output**

```text
LCD-7IN         risk=0.80
FPGA-X200       risk=0.60
MCU-A100        risk=0.32
CONN-CUSTOM     risk=0.15
CAP-0402-10uF   risk=0.01
Expected events/yr: 0.46
P(at least one event in 12 months): 39.1%
```

The display and the single-source FPGA dominate the risk, so mitigation effort should start there.

### Lifetime Buy Sizing

A lifetime buy trades the cost of excess stock against the cost of running short. The requirement is:

$$Q_{req} = (1+\alpha)\sum_{t=1}^{T} V_t \, u + S$$

where $V_t$ is forecast product volume in period $t$, $u$ is usage per product, $\alpha$ is an allowance for scrap and attrition, and $S$ is service spares. Because demand is uncertain, the buy quantity can be set with the newsvendor model:

$$Q^{*} = F^{-1}\left(\frac{c_u}{c_u + c_o}\right)$$

where $F$ is the cumulative distribution of total demand over the support horizon, $c_u$ is the cost of each unit of shortfall (for example the per-unit share of emergency broker premiums or unplanned redesign), and $c_o$ is the net cost of each excess unit (purchase plus carrying cost minus salvage).

**Example**

- Demand over the horizon is normal with mean 12,000 units and standard deviation 2,000.
- $c_u = \$40$ per unit short.
- $c_o = \$4.20 + \$1.80 = \$6.00$ per excess unit (purchase plus carrying cost, no salvage).
- Critical ratio: $40 / (40 + 6) = 0.870$, which corresponds to $z \approx 1.12$.
- $Q^{*} \approx 12{,}000 + 1.12 \times 2{,}000 \approx 14{,}250$ units.

#### Practical Considerations

- **Shelf life and storage:** moisture sensitivity, solderability degradation, and aging mechanisms depend on part type. Controlled storage and periodic retest may be needed.
- **Funding and accounting:** an LTB commits cash upfront and may create inventory valuation and E&O reserve effects.
- **Single coordinated buyer:** as noted above, uncoordinated buying across tiers inflates demand.
- **Demand realism:** forecasts for long horizons are uncertain, and a buy sized to the forecast may be wrong if volume, yield, or warranty returns differ.
- **Traceability:** keep lot and date-code records for later failure analysis.
- **Verification of conformance:** buy only through authorized channels (see sourcing integrity below).

### Redesign Versus Lifetime Buy Economics

For a finite support horizon, compare total incremental costs. A redesign is preferred when:

$$NRE < Q\,(c_{old} + h) - D\,c_{new}$$

where $NRE$ is the one-time redesign and requalification cost, $Q$ is the LTB quantity, $c_{old}$ is the old part's unit cost, $h$ is per-unit carrying cost, $D$ is the demand the new design must serve, and $c_{new}$ is the new part's unit cost. A full analysis should discount cash flows over time and include risk adjustments.

**Example**

| Item | Scenario A: low-cost microcontroller | Scenario B: high-cost programmable logic |
| --- | --- | --- |
| LTB quantity $Q$ | 14,250 | 10,000 |
| Old unit price plus carrying cost | $4.20 + $1.80 | $180 + $30 |
| LTB total | $85,500 | $2,100,000 |
| Redesign NRE | $174,000 | $420,000 |
| New part cost $c_{new}$ and demand $D$ | $4.60 × 12,000 = $55,200 | $150 × 9,000 = $1,350,000 |
| Redesign total | $229,200 | $1,770,000 |
| Preferred option | LTB (saves $143,700) | Redesign (saves $330,000) |

Scenario A's NRE exceeds $85{,}500 - 55{,}200 = \$30{,}300$, so the LTB wins. In Scenario B the right-hand side is $2{,}100{,}000 - 1{,}350{,}000 = \$750{,}000$, which exceeds the NRE of $420,000, so redesign wins. All figures are hypothetical.

Factors outside the formula often decide the outcome:

- A redesign may also bring cost reduction, new features, or compliance benefits.
- An LTB defers the problem, and a longer-than-expected horizon can exhaust the stock.
- A redesign can trigger recertification, which may add cost and schedule.
- Strategic goals, such as a planned technology refresh, may make a redesign the natural choice.

### Contracts, Standards, and Flow-Down

#### Contract Clauses

| Clause | Purpose |
| --- | --- |
| **Notification period and content** | Require advance notice of discontinuance, with affected part numbers and last-order dates |
| **Last-time-buy rights** | Guarantee the right to place a final order during a defined window |
| **Last-time-delivery timing** | Allow deliveries to continue for a defined period after the final order |
| **Flow-down to sub-tiers** | Require suppliers to impose equivalent notice obligations on their own suppliers |
| **BOM visibility** | Give the OEM visibility into sub-tier parts, possibly through an escrowed or restricted BOM |
| **Longevity commitments** | Specify minimum supply duration for strategic parts |
| **Design data and escrow rights** | Allow the OEM to continue production if the supplier exits |
| **Change control** | Define which changes need customer approval |
| **Cost-sharing** | Allocate obsolescence resolution costs |
| **Substitution approval** | Specify FFF criteria and approval process |

#### Standards and Reference Frameworks

- **JEDEC JESD46 and JESD48:** published practices for customer notification of product and process changes and for product discontinuance by solid-state suppliers. They define notification content and process rather than a guarantee of identical terms across suppliers, so check the current text and the supplier's policy.
- **IEC 62402:** application guide for obsolescence management.
- **US DoD DMSMS Guidebook (SD-22) and the GEIA-STD-0016 family:** guidance and standards for DMSMS programs and management plans.
- **AS5553, AS6081, AS6171 (SAE):** counterfeit electronic parts avoidance, distributor mitigation, and test methods.

Applicability depends on industry and customer. Confirm the current revision of each document before relying on it.

### Sourcing Integrity and Counterfeit Risk

Scarce and discontinued parts are widely reported as common targets for counterfeiting. Defensive practices include:

- Buy from the manufacturer, authorized distributors, or authorized aftermarket sources first.
- If independent distributors are unavoidable, require traceability documentation and perform incoming inspection and test appropriate to the risk.
- Assess supplier quality systems against counterfeit avoidance standards.
- Monitor alert exchanges for known counterfeit reports.
- Segregate and report suspect parts, and keep records of disposition.
- Train purchasing staff, because urgent shortages create pressure to accept unverified sources.

### Software and Firmware Obsolescence

Software obsolescence follows its own clocks:

- Operating systems, runtimes, and compilers leave vendor support.
- Open-source libraries are deprecated or have unresolved vulnerabilities.
- Cloud APIs and licensing services are retired.
- Cryptographic certificates and algorithms expire or are deprecated.
- Development tools and build environments become unavailable.
- Hardware dongles and activation servers disappear.

| Mitigation | Description |
| --- | --- |
| **Software bill of materials (SBOM)** | Inventory all components, versions, and licenses so exposure can be assessed |
| **Long-term-support baselines** | Prefer releases with long vendor support windows |
| **Abstraction layers and portable interfaces** | Reduce coupling to specific operating systems and drivers |
| **Containerization or virtualization** | Preserve legacy runtime environments |
| **Source and toolchain archiving** | Keep reproducible build environments and escrow where needed |
| **Update and security policy** | Define how and how long patches are delivered |
| **Cryptographic agility** | Design so algorithms and certificates can be changed in the field |

Hardware and software obsolescence interact. A processor change can force an operating system change, and an operating system end-of-support can force a hardware refresh.

### Regulatory and Sustainability Drivers

- **Substance restrictions** (for example RoHS and REACH in the EU and similar regimes elsewhere) can make parts, finishes, or processes non-compliant. The transition to lead-free soldering is a well-known example of regulation-driven change that also introduced reliability considerations such as tin whiskers.
- **Conflict minerals and due-diligence rules** can affect sourcing for certain materials.
- **Electronic waste and take-back rules** (for example WEEE in the EU) impose end-of-life responsibilities.
- **Right-to-repair and spare-parts obligations** extend support horizons in some sectors and regions.
- **Safety and cybersecurity regulations** can force functional upgrades.

Requirements differ by jurisdiction and change over time. Maintain a regulatory watch process and map each rule to affected materials, parts, and products.

### Product End-of-Life Planning

Retiring the product is the final lifecycle decision and has supply chain consequences:

- **End-of-life announcement and last-order dates** give customers time to adjust and give suppliers a final demand signal.
- **Sell-through planning** aligns remaining production and inventory with demand to limit E&O.
- **Successor coordination:** announcing a successor too early can depress sales of the current product (the Osborne effect, named after a historical computer maker), so transitions need staged messaging.
- **Spares strategy:** decide how many service parts to hold, whether to rely on aftermarket sources, and for how long support will continue.
- **Repair and refurbishment** can extend support at lower cost than new parts.
- **E&O provisioning:** inventory that will not be used should be reserved or written down according to accounting policy.
- **Take-back and disposal** must meet regulatory requirements, including data sanitization where applicable.
- **Knowledge retention:** archive design data, test procedures, and supplier records for the retained support period.

A lifecycle cost view makes obsolescence visible:

$$LCC = C_{acq} + C_{ops} + C_{sust} + C_{obs} + C_{disp}$$

where the terms are acquisition (development and production), operations, sustainment excluding obsolescence, obsolescence resolution, and disposal.

### Industry Lifecycle Profiles

| Sector | Typical production life | Typical support horizon | Obsolescence characteristics |
| --- | --- | --- | --- |
| Consumer electronics | 1 to 3 years | 2 to 5 years | Fast turnover; components available for similar spans |
| Automotive | Several years per model cycle | Often 10 to 15 years after production | Strict quality and change control; long spares obligations |
| Industrial automation | 10 to 20 years | 15 to 25+ years | Long support commitments; many commercial components |
| Medical devices | 5 to 15 years | 10 to 20+ years | Regulatory change control raises substitution cost |
| Telecom infrastructure | 5 to 10 years | 10 to 15 years | Fast-moving silicon with long network lifetimes |
| Aerospace and defense | Years to decades | 20 to 50+ years | Severe mismatch; formal DMSMS programs |
| Rail and energy | Decades | 30 to 40+ years | Very long horizons; technology refresh built into plans |

These are approximate ranges for orientation. Actual values vary by program, contract, and jurisdiction.

### End-to-End Scenario

**Example**

An OEM builds an industrial controller with a planned production life of 12 years and a service obligation extending to year 22. A Tier 1 builds the control board to the OEM's print. A Tier 2 supplies the display module. Tier 3 suppliers provide the display panel and semiconductors.

1. **Trigger (year 4):** the Tier 2 module supplier receives an EOL notice from the panel manufacturer and forwards it to the Tier 1, which forwards it to the OEM, each re-mapped to its own part number.
2. **Where-used:** the OEM finds the display module in three product variants and in the service BOM.
3. **Impact:** forecast demand over the remaining 18 years is large relative to the final-order quantity, and panel backlights are known to age in storage, so a lifetime buy alone is judged risky.
4. **Resolution options:** a lifetime buy covering part of the horizon, qualification of an alternate panel, or a board redesign.
5. **Architecture effect:** the original design placed the panel on a display daughterboard with a standard serial interface, panel timing held in configuration data, and a bezel tolerant of a panel size family. The alternate panel needs only a daughterboard revision and a configuration update. The main board and enclosure are unchanged, so the blast radius is one module.
6. **Decision:** a bridging lifetime buy covers the qualification period, and the alternate panel is qualified and added to the AML. The OEM consolidates demand into one coordinated LTB through the Tier 1 to avoid compounding safety margins across tiers.
7. **Closure:** the BOM, AVL, service BOM, and documentation are updated, and the case record is closed with the cost and schedule actuals.

In an integral design, the same event could have required a main board respin, firmware changes, and a new enclosure, with correspondingly larger cost and recertification exposure.

### Metrics and KPIs

| Metric | Definition | Use |
| --- | --- | --- |
| **BOM health** | Share of BOM lines (or spend) that are active, multi-sourced, and have adequate remaining life | Overall exposure |
| **Years-to-EOL distribution** | Distribution of YTEOL across parts | Plan the resolution pipeline |
| **Single-source share** | Percent of lines or spend with one qualified source | Supply risk |
| **Open obsolescence cases and age** | Count and aging of unresolved cases | Process throughput |
| **Mean time to resolve** | Average time from notice to closure | Responsiveness |
| **Reactive-to-proactive ratio** | Share of cases resolved after versus before a notice | Maturity |
| **Cost avoidance** | Estimated reactive cost minus actual proactive cost | Value of the program |
| **LTB write-off rate** | Percent of LTB inventory ultimately unused | Forecast quality |
| **Preferred-parts compliance at design gates** | Share of new designs meeting parts policy | Prevention |
| **Obsolescence cost share** | Obsolescence spend as a share of sustainment cost | Budgeting |

### Pitfalls and Best Practices

**Pitfalls**

- Monitoring only the top-level BOM and ignoring sub-assemblies, software, tooling, and materials.
- Treating NRND as acceptable at the design stage.
- Letting each tier run its own uncoordinated last-time buy.
- Sizing lifetime buys from a single-point forecast with no uncertainty or storage plan.
- Using unverified brokers under schedule pressure.
- Assuming a drop-in part is equivalent without confirming timing, tolerances, and qualification requirements.
- Ignoring the service BOM and post-production support period.
- Failing to write obsolescence ownership and notification duties into supplier contracts.

**Best Practices**

- Make obsolescence criteria part of design gate reviews and parts selection.
- Keep a single, current where-used capability that spans tiers.
- Contractually require sub-tier visibility, notification, and last-time-buy rights.
- Pre-qualify alternates for high-risk, high-impact parts before notices arrive.
- Partition architectures by clockspeed and keep interfaces stable.
- Plan periodic technology refreshes for long-lived products instead of waiting for forced redesigns.
- Maintain a regulatory watch and a software dependency inventory.
- Review metrics regularly and feed lessons learned back into parts policy and architecture standards.

**Conclusion**

Product lifecycle and obsolescence management links a product's long-term commitments to the shorter, independently set lifecycles of everything it contains. In a tiered supply chain, notices, risk, and cost flow across organizational boundaries, so visibility, contracts, and design authority matter as much as engineering. Architecture determines the cost of each event. Modular, interface-stable designs limit blast radius, while integral designs tend to turn single part losses into system redesigns. Proactive monitoring, quantitative risk scoring, disciplined last-time-buy sizing, and honest redesign-versus-buy economics let an organization manage obsolescence as a planned cost instead of an emergency.

**Related Topics**

- Design for Supply Chain and Parts Selection Policy
- Modular and Platform Product Architecture
- Dependency Structure Matrix Analysis for Change Propagation
- Supplier Tiering, Visibility, and Sub-Tier BOM Transparency
- Engineering Change Management and Configuration Control
- Counterfeit Parts Avoidance and Detection
- Software Bill of Materials and Dependency Lifecycle Management
- Excess and Obsolete Inventory Management
- Spare Parts and Aftermarket Service Supply Chains
- Circular Economy, Take-Back, and Right-to-Repair