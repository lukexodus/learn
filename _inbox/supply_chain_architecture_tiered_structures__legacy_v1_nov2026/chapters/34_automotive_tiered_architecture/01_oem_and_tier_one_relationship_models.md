## OEM and Tier One Relationship Models


### Overview and Scope

An automotive supply chain is organized as a tiered pyramid. The **Original Equipment Manufacturer (OEM)** owns the vehicle brand, defines the product, and performs final assembly. **Tier 1 suppliers** contract directly with the OEM to supply systems, modules, or components that are built into the vehicle, such as seat systems, braking systems, electronic control units (ECUs), cockpit modules, or e-axles. **Tier 2 suppliers** supply Tier 1, **Tier 3** supplies Tier 2, and so on down to raw materials (Tier N). A relationship model is the combination of commercial terms, design responsibility, governance, information sharing, and risk allocation that defines how an OEM and a Tier 1 work together over a program's life.

Terms used throughout:

- **SOP / EOP:** Start of Production and End of Production of a vehicle program, typically spanning five to eight years of serial supply.
- **Nomination (award):** the OEM's sourcing decision, which commits a part or system to a supplier for the program's life, usually before the design is finished.
- **Piece price:** the per-unit price the supplier charges, often including amortized tooling and development cost.
- **APQP / PPAP:** Advanced Product Quality Planning and Production Part Approval Process, the standard quality-planning and launch-approval framework.
- **Black box / white box:** design-responsibility models in which the supplier owns the detailed design (black box) or the OEM does (white box).
- **Directed buy:** an arrangement in which the OEM negotiates price or terms with a sub-tier supplier and directs its Tier 1 to purchase from it.

**Key Points**

- The relationship model is a **design decision**, not a default. It follows from who holds technology, how tightly the interface couples to the rest of the vehicle, and how many capable suppliers exist.
- Purchased content makes up a large share of vehicle cost, commonly cited at roughly 60 to 80 percent [Unverified; varies by OEM, powertrain, and degree of vertical integration]. That share is why supplier relationships dominate OEM cost, quality, and launch performance.
- **Commercial mechanics drive supplier health.** Tooling and development amortization, volume risk, annual price-downs, and commodity indexation determine whether a Tier 1 earns an adequate margin.
- The OEM nominates before volumes are real, and **volume risk usually sits with the supplier** unless the contract says otherwise.
- Quality, delivery, and cost requirements cascade down the tiers, but **OEMs often have little contractual or data visibility below Tier 1**. This gap matters during shortages and supplier failures.
- Electrification and software-defined vehicles are **reshaping the boundaries** between OEM and Tier 1: batteries, semiconductors, and vehicle software are being negotiated directly or insourced in ways the traditional pyramid did not anticipate.

### Tier Structure and Flows

The diagram below shows the tier pyramid, the direction of requirements and material flows, and the directed-buy exception.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="800" height="430" font-family="Arial, sans-serif" font-size="12">
<title>OEM Tier Structure and Flows (svg_diagram)</title>
<rect width="800" height="430" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-weight="bold" font-size="15" fill="#111111">OEM Tier Structure and Flows (svg_diagram)</text>
<rect x="300" y="50" width="180" height="50" rx="6" fill="#e8eefb" stroke="#334466" />
<text x="390" y="72" text-anchor="middle" font-weight="bold" fill="#111111">OEM</text>
<text x="390" y="90" text-anchor="middle" font-size="11" fill="#111111">design, assembly, brand</text>
<rect x="260" y="120" width="260" height="50" rx="6" fill="#fdf1dc" stroke="#664422" />
<text x="390" y="142" text-anchor="middle" font-weight="bold" fill="#111111">Tier 1: systems and modules</text>
<text x="390" y="160" text-anchor="middle" font-size="11" fill="#111111">seats, brakes, ECUs, e-axles</text>
<rect x="220" y="190" width="340" height="50" rx="6" fill="#e9f5ec" stroke="#225533" />
<text x="390" y="212" text-anchor="middle" font-weight="bold" fill="#111111">Tier 2: components</text>
<text x="390" y="230" text-anchor="middle" font-size="11" fill="#111111">castings, PCBs, sensors, motors</text>
<rect x="180" y="260" width="420" height="50" rx="6" fill="#f3e9f7" stroke="#553366" />
<text x="390" y="282" text-anchor="middle" font-weight="bold" fill="#111111">Tier 3: sub-components</text>
<text x="390" y="300" text-anchor="middle" font-size="11" fill="#111111">semiconductors, fasteners, stampings, wiring</text>
<rect x="140" y="330" width="500" height="50" rx="6" fill="#eeeeee" stroke="#555555" />
<text x="390" y="352" text-anchor="middle" font-weight="bold" fill="#111111">Tier N: raw materials</text>
<text x="390" y="370" text-anchor="middle" font-size="11" fill="#111111">steel, aluminum, resin, copper, lithium</text>
<line x1="60" y1="60" x2="60" y2="370" stroke="#444444" stroke-width="1.5" marker-end="url(#ah)" />
<text x="40" y="215" text-anchor="middle" font-size="11" fill="#111111" transform="rotate(-90 40 215)">Specs, targets, price-downs flow down</text>
<line x1="750" y1="370" x2="750" y2="60" stroke="#444444" stroke-width="1.5" marker-end="url(#ah)" />
<text x="772" y="215" text-anchor="middle" font-size="11" fill="#111111" transform="rotate(-90 772 215)">Parts, modules, materials flow up</text>
<path d="M480,75 C650,75 650,215 560,215" fill="none" stroke="#aa3311" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#ah)" />
<text x="600" y="136" font-size="11" fill="#aa3311">Directed buy</text>
<text x="600" y="150" font-size="11" fill="#aa3311">(OEM-negotiated)</text>
<text x="400" y="412" text-anchor="middle" font-size="11" fill="#111111">Contracts normally run between adjacent tiers; the OEM contracts directly only with Tier 1 unless a directed buy applies</text>
</svg>

| Tier | Typical scope | Typical interface upward | Typical interface downward |
| --- | --- | --- | --- |
| OEM | Vehicle architecture, brand, final assembly, homologation | Customers, regulators | Specifications and nominations to Tier 1 |
| Tier 1 | System or module design (full or partial), integration, validation, sequenced delivery | Supply agreement with OEM, PPAP to OEM | Purchase orders and specifications to Tier 2 |
| Tier 2 | Components built to Tier 1 specification or catalog | Supply to Tier 1, PPAP to Tier 1 | Orders to Tier 3 |
| Tier 3 | Sub-components, semiconductors, standard parts | Supply to Tier 2 | Material purchases |
| Tier N | Commodities and raw materials | Supply to processors | Market-priced inputs |

The OEM sets requirements for Tier 1, but Tier 1 passes them down, often with less detail and different commercial terms. Each tier has its own margin pressure, and each translates the OEM's cost and schedule demands into its own purchasing.

```mermaid
flowchart LR
    A["Concept and requirements"] --> B["RFI and supplier pre-qualification"]
    B --> C["RFQ and bid"]
    C --> D["Technical and commercial evaluation"]
    D --> E["Nomination and award"]
    E --> F["APQP development and design freeze"]
    F --> G["Tooling and process validation"]
    G --> H["PPAP and launch approval"]
    H --> I["SOP and ramp-up"]
    I --> J["Serial supply with price-downs and value engineering"]
    J --> K["EOP"]
    K --> L["Service and spare-parts supply"]
```

### Historical Evolution of OEM–Supplier Models

| Era | Dominant model | Characteristics |
| --- | --- | --- |
| Early 20th century to 1960s | Vertical integration | The OEM makes most components in-house. Ford's River Rouge complex is the classic example. |
| 1950s to 1980s (Japan) | Keiretsu-style pyramid | Long-term relationships, supplier associations (for example Toyota's kyohokai), partial equity ties, shared continuous improvement, just-in-time supply. |
| 1980s to 1990s (West) | Arm's-length bidding shifting toward partnership | Price-driven competitive bidding was criticized for undermining trust. Some OEMs shifted toward long-term collaboration (Dyer, 1996, on Chrysler's SCORE program). |
| 1990s to 2000s | Outsourcing, modularization, system integration | Larger "system" or "module" suppliers took over design and assembly of cockpits, seats, and chassis modules. Global platforms increased supplier scale. |
| 2010s | Global platform sourcing, electronics growth | Rising electronic and software content, global sourcing, supplier consolidation, sustained cost pressure. |
| 2020s | Electrification, software-defined vehicles, resilience focus | OEM–cell-maker joint ventures, direct OEM engagement with semiconductor makers, software insourcing, regionalization of supply. |

### Relationship Model Typology

#### Governance Types in Global Value Chains

Gereffi, Humphrey, and Sturgeon (2005, *Review of International Political Economy*) classify value-chain governance into five types based on transaction complexity, codifiability, and supplier capability. The automotive mapping below is an interpretation of that framework.

| Governance type | Conditions | Automotive illustration | Power balance |
| --- | --- | --- | --- |
| Market | Simple, easily codified transactions, many suppliers | Catalog parts, fasteners, aftermarket items | Low dependence, price-driven |
| Modular | Complex but codifiable, capable suppliers | Black-box modules (seats, cockpits) with a defined interface specification | Moderate dependence, supplier owns more of the design |
| Relational | Complex, tacit knowledge, high mutual dependence | Co-developed powertrain or chassis systems, keiretsu-style cooperation | Balanced, built on trust and repeated dealing |
| Captive | Codifiable work, low supplier capability | Small build-to-print suppliers dependent on one customer | OEM or Tier 1 dominates |
| Hierarchy | Complexity, scale, or strategic importance warrants control | In-house battery or e-motor production, captive supplier subsidiaries | Vertical integration |

Some automotive groups hold or have held close affiliations with large Tier 1 suppliers, for example Denso (Toyota group) and Hyundai Mobis (Hyundai Motor Group). These sit between the relational and hierarchy types.

#### Practical Relationship Archetypes

| Archetype | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Arm's-length / transactional | Competitive bidding, short-horizon pricing, minimal information sharing | Price competition, flexibility to switch | Low supplier investment, weak knowledge transfer, high transaction cost |
| Strategic partnership | Early supplier involvement, long-term agreements, joint targets, shared roadmaps | Innovation, aligned incentives, stable capacity | Lock-in, bargaining dependence, requires trust and governance |
| Captive / affiliated | Supplier owned by or closely tied to the OEM | Control, aligned strategy | Reduced external competitiveness, internal cross-subsidy risk |
| Joint venture | Shared investment in a facility or technology (common for batteries, e-drive) | Shared capital and risk, secure supply | Governance complexity, exit difficulty |
| Contract manufacturer / "Tier 0.5" | Supplier builds complete vehicles or large vehicle sub-systems for the OEM | Capacity flexibility for low-volume or niche programs | Quality and brand-control risk. The term "Tier 0.5" is informal and used inconsistently. |
| Vertical integration | OEM makes in-house | Maximum control, learning, margin capture | High capital, loss of supplier scale and competition |

Hirschman's "exit and voice" distinction is often used to characterize these models. Arm's-length models rely on **exit** (switch supplier if dissatisfied), while relational models rely on **voice** (joint problem solving). Helper and Sako (1995, *Sloan Management Review*) used this lens to compare Japanese and US supplier relations and observed that practices converge in some respects while differing in others.

### Design Responsibility Spectrum

Clark and Fujimoto (1991, *Product Development Performance*) distinguished three kinds of supplied parts in Japanese automotive supply: **supplier proprietary** parts, **black-box** parts (the OEM specifies functional requirements, the supplier designs the part), and **detail-controlled** parts (the OEM provides detailed drawings). The spectrum below extends this idea to modern practice.

| Model | Design owner | Specification given to supplier | IP and tooling (typical) | Supplier value-add | Typical use |
| --- | --- | --- | --- | --- | --- |
| Build-to-print | OEM or Tier 1 | Complete drawings and tolerances | OEM-owned tooling and IP | Manufacturing only | Stampings, machined parts, simple assemblies |
| Detail-controlled / white box | OEM defines detail; supplier contributes manufacturing engineering | Detailed specifications with approval rights | Often OEM-owned design, shared process know-how | Process optimization | Structural or safety-relevant components the OEM wants to control |
| Gray box | Shared | Architecture and interface fixed by OEM, internals by supplier with OEM review | Mixed | Joint engineering | Complex systems with shared validation |
| Black box | Supplier | Functional and interface requirements, performance targets | Supplier-owned design IP, tooling ownership varies | Full design, validation, and sourcing of sub-tier | Seats, brake systems, HVAC, infotainment |
| Catalog / standard part | Supplier | Selection from a supplier's range | Supplier-owned | Product breadth, scale | Bearings, switches, connectors |

The risk profile shifts with the model. In a black-box award the supplier carries development, validation, and sub-tier management risk, and the OEM relies on the interface specification being complete. If the interface is poorly specified, integration problems surface late and cost allocation disputes follow.

### Model Selection Framework

#### Transaction-Cost and Segmentation Logic

Williamson's transaction cost economics (1985) predicts that as **asset specificity** (investments that lose value outside the relationship), **uncertainty**, and **transaction frequency** rise, governance moves from market toward relational contracting and then toward hierarchy. Kraljic (1983, *Harvard Business Review*) segments purchases by profit impact and supply risk, and the matrix below translates that into relationship choices.

| Kraljic quadrant | Profit impact | Supply risk | Typical automotive items | Typical relationship |
| --- | --- | --- | --- | --- |
| Strategic | High | High | Battery cells, advanced chips, powertrain control, key software | Strategic partnership, joint venture, co-development, long-term agreements |
| Leverage | High | Low | Stampings, standard castings, commodity-like components | Competitive bidding, volume bundling, build-to-print |
| Bottleneck | Low | High | Specialty chips, niche materials, single-source legacy parts | Secure supply, buffer stock, directed buy, last-time buys |
| Non-critical | Low | Low | Standard fasteners, catalog parts | Catalog purchasing, simplified procurement |

```mermaid
flowchart TD
    A["Part or system to source"] --> B{"Core differentiator for the brand?"}
    B -- "Yes" --> C{"OEM has capability and scale?"}
    C -- "Yes" --> D["Make in-house or captive subsidiary"]
    C -- "No" --> E["Strategic partnership or joint venture with white-box control"]
    B -- "No" --> F{"High asset specificity or tight interface?"}
    F -- "Yes" --> G["Relational Tier 1 with early supplier involvement and long-term agreement"]
    F -- "No" --> H{"Standardized with many capable suppliers?"}
    H -- "Yes" --> I["Market model with competitive bidding, build-to-print or catalog part"]
    H -- "No" --> J["Modular black-box supplier with a defined interface specification"]
```

#### Sourcing Strategy Choices

| Choice | Description | Trade-off |
| --- | --- | --- |
| Single source per part per program | One supplier for the program's life, re-bid for the next program | Lowest cost and strongest commitment, but concentration risk |
| Dual or parallel sourcing | Volume split between two suppliers (for example 70/30) | Resilience and benchmarking, but lower scale and duplicate tooling |
| Global versus local-for-local | One global award versus regional awards | Scale and commonality versus tariff, logistics, and local-content advantages |
| Carry-over / commonization | Reuse parts across programs | Lower cost and complexity, reduced differentiation |
| Follow-sourcing | Supplier follows the OEM to new regions | Continuity, but supplier must fund new capacity ahead of volume |

### Sourcing and Program Lifecycle

| Milestone | Typical timing relative to SOP (illustrative) | Notes |
| --- | --- | --- |
| Concept freeze, technical requirement specification | SOP −48 to −36 months | Functional requirements and target cost set |
| RFQ issued | −42 to −33 months | Package includes drawings or functional specification, volumes, targets, terms |
| Nomination | −36 to −24 months | Binding commercial commitment on both sides, with terms often finalized later |
| Design freeze | −24 to −18 months | Engineering changes become costly |
| Tooling release and early samples | −18 to −12 months | Long-lead tooling committed |
| PPAP and run-at-rate | −6 to −2 months | Launch approval and capacity demonstration |
| SOP and ramp-up | 0 to +6 months | Highest launch-risk period |
| EOP | About +5 to +8 years | Program life varies with platform strategy |
| Service-parts supply | EOP to about +10 to +15 years | Obligations vary by OEM and jurisdiction |

Newer entrants and some regional markets run substantially shorter development cycles, so timings vary and should be treated as indicative.

### Commercial Mechanics

#### Piece Price Composition

$$P = M + C_{conv} + A_{tool} + A_{dev} + O + \pi$$

Here $M$ is material cost, $C_{conv}$ is conversion cost (labor, machine, energy), $A_{tool}$ and $A_{dev}$ are amortized tooling and development costs, $O$ is overhead (logistics, SG&A, warranty provision), and $\pi$ is profit. Amortization per unit is:

$$A = \frac{T + E}{V_{plan}}$$

where $T$ is tooling cost, $E$ is engineering and development cost, and $V_{plan}$ is planned lifetime volume. If the OEM's volume forecasts are non-binding and actual volume falls short, the supplier under-recovers:

$$U = (T + E)\left(1 - \frac{V_{act}}{V_{plan}}\right)$$

#### Annual Price-Downs

Long-term agreements often include scheduled annual price reductions at rate $r$, so the price in year $t$ is $P_t = P_1 (1-r)^{t-1}$. To keep margin constant the supplier's cost must also fall at about the same rate, $C_t = C_1(1-r)^{t-1}$. Productivity gains (process improvement, material substitution, scrap reduction) are the usual source.

**Example**

```python
# Part 1: volume under-recovery
planned = 200_000 * 5            # planned lifetime units
actual  = 140_000 * 5            # actual lifetime units
upfront = 5_000_000 + 3_000_000  # tooling + engineering funded by supplier
amort   = upfront / planned
recovered = amort * actual
print(f"amortization/unit={amort:.2f}  recovered={recovered:,.0f}  shortfall={upfront - recovered:,.0f}")

# Part 2: price-downs against a fixed cost base
p1, cost, r = 100.0, 90.0, 0.02
for t in range(1, 6):
    price = p1 * (1 - r) ** (t - 1)
    margin = price - cost
    print(f"year {t}: price={price:6.2f}  margin={margin:5.2f}  margin%={margin / price:5.1%}")
price5 = p1 * (1 - r) ** 4
need = 0.10 * 0 + price5 * 0.90   # cost that restores a 10% margin
print(f"year-5 cost needed for 10% margin: {need:.2f} ({(cost - need) / cost:.1%} below start)")
```

**Output**

Part 1: amortization is 8.00 per unit, recovered cost is 5,600,000, and the shortfall is 2,400,000 (30% of the upfront investment).

Part 2:

| Year | Price | Margin | Margin % |
| --- | --- | --- | --- |
| 1 | 100.00 | 10.00 | 10.0% |
| 2 | 98.00 | 8.00 | 8.2% |
| 3 | 96.04 | 6.04 | 6.3% |
| 4 | 94.12 | 4.12 | 4.4% |
| 5 | 92.24 | 2.24 | 2.4% |

To restore a 10% margin in year 5 the supplier's unit cost must fall to about 83.01, which is 7.8% below the starting cost of 90.00. A supplier that cannot find that productivity is squeezed hard, and the effect compounds if the supplier's own Tier 2 suppliers also face price-downs.

#### Commercial Terms and Typical Risk Allocation

| Term | Typical structure | Risk borne by |
| --- | --- | --- |
| Tooling | OEM-owned (paid up front or via milestones) or supplier-owned (amortized in piece price) | OEM-owned: OEM. Supplier-owned: supplier, until recovered |
| Engineering and development (ED&D) | Paid by OEM, or amortized in the piece price | Supplier if amortized |
| Volumes | Forecast only, rarely binding | Supplier, unless minimum-volume or reimbursement clauses apply |
| Price-downs | Scheduled annual reductions in long-term agreements | Supplier |
| Commodity indexation | Surcharge or credit tied to a published index with a corridor | Shared |
| Currency | Per contract, often fixed at nomination | Often supplier unless a currency clause exists |
| Engineering changes | Change request with cost and timing impact | Contract-dependent, frequent dispute area |
| Payment terms | Commonly 60 to 90 days in many markets [Unverified; varies widely by region and OEM] | Supplier finances the gap |
| Warranty | Supplier for supplier-caused defects, with OEM-defined cost-sharing | Supplier, with caps and root-cause allocation |
| Spare parts | Supply obligation after EOP | Supplier |

#### Commodity Indexation

A common clause compensates material price movement only outside a corridor $b$ around a reference index $I_0$:

$$\Delta P = q\,(I_t - I_0) \quad \text{if } \left|\frac{I_t - I_0}{I_0}\right| > b, \; \text{else } 0$$

Here $q$ is the material quantity per part including scrap. For example, with $q = 0.8$ kg, $I_0 = 0.70$ per kg, $I_t = 0.76$ per kg, and $b = 5\%$, the relative move is 8.6%, which exceeds the corridor, so $\Delta P = 0.8 \times 0.06 = 0.048$ per part. Variants adjust only the portion beyond the corridor, and the exact mechanism is contract-specific.

#### Target Costing and Cost Cascade

OEMs commonly work backward from the market price: the allowable cost of the vehicle is the target selling price minus the required margin, and that allowable cost is allocated to systems by function. The same logic cascades to Tier 1.

**Example**

- OEM target price for a module: 200
- Tier 1 required margin: 8% of price, so 200 × 0.08 = 16
- Tier 1 allowable total cost: 200 − 16 = 184
- Tier 1 own conversion and overhead: 60
- Budget for purchased content from Tier 2 and below: 184 − 60 = 124

**Output**

Tier 1 must buy 124 worth of content or less. If the Tier 2 quotes sum to 135, there is an 11 gap that must be closed through design changes, supplier negotiation, or a margin concession, which is why design-to-cost reviews involve the sub-tier early.

Open-book costing and should-cost (teardown or cost-model) analysis support these negotiations. Value analysis and value engineering (VAVE) programs run jointly between OEM and Tier 1 to find savings that are shared according to agreed rules.

### Governance and Collaboration Practices

- **Early supplier involvement (ESI):** the supplier contributes to design before nomination or immediately after, to reduce cost and risk. It is the core practice of relational models.
- **Resident or guest engineers:** supplier engineers working in OEM development centers (and sometimes the reverse) to speed up decisions and reduce interface ambiguity.
- **Supplier tiering and classification:** suppliers are grouped (strategic, preferred, approved, conditional, restricted) to decide award eligibility and development investment.
- **Supplier development:** OEMs run improvement programs (quality, cost, lean) and, in some models, share improvement gains.
- **Joint steering and escalation:** scheduled business reviews, an escalation ladder from program level to executive, and a documented issue-resolution path.
- **Supplier associations and conferences:** collective forums for communicating strategy, expected technology roadmaps, and performance expectations.

#### Key Standards and Frameworks

| Area | Standard or framework | Purpose |
| --- | --- | --- |
| Quality management | IATF 16949 (builds on ISO 9001), plus OEM customer-specific requirements (CSRs) | Baseline QMS requirement for automotive suppliers |
| Quality planning and launch | AIAG APQP and PPAP | Structured development, validation, and approval of production parts |
| Risk analysis | AIAG-VDA FMEA handbook | Harmonized design and process failure analysis |
| Process audit | VDA 6.3, VDA Volume 2 | Process audits and production process and product approval |
| Functional safety | ISO 26262 | Functional safety of electrical and electronic systems, with a Development Interface Agreement (DIA) defining responsibilities |
| Cybersecurity | ISO/SAE 21434, UNECE R155 and R156 | Cybersecurity engineering and vehicle regulatory requirements (cybersecurity and software-update management), applicability phased by jurisdiction |
| Software process | Automotive SPICE | Software and system development process assessment |
| Information security | TISAX | Information-security assessment for exchanging sensitive data |
| Material compliance | IMDS, GADSL, EU ELV directive, REACH | Material declaration and substance restrictions |
| Data exchange | VDA 4905 (delivery call-off), VDA 4913 (advance ship notice), Odette EDIFACT (DELFOR, DELJIT, DESADV), ANSI X12 830, 862, 856, Odette File Transfer Protocol (OFTP2) | Order, schedule, and shipment messages |
| Product data | STEP AP242, JT, ReqIF | CAD and requirements exchange |
| Ecosystem data sharing | Catena-X | Automotive data-space initiative for cross-company data exchange |

Customer-specific requirements differ among OEMs, so a supplier serving several OEMs carries parallel compliance overhead.

### Operational Interface: Delivery and Logistics

#### Schedule Zones

OEMs send delivery schedules in zones of decreasing commitment.

| Zone | Meaning | Typical supplier obligation |
| --- | --- | --- |
| Frozen / firm | Quantities and dates committed | Ship as scheduled, changes only by exception |
| Flexible / trade-off | Quantities may move within a corridor (for example ±10 to 20% [illustrative]) | Maintain capacity and material to cover the corridor |
| Forecast | Planning information only | Capacity planning, long-lead material decisions |

Frozen-zone discipline is a main defence against schedule-driven order amplification across the tiers. When an OEM changes its plan late, Tier 1 and the sub-tiers absorb it through expediting, premium freight, or excess stock.

#### Delivery Models

| Model | Description | Typical use |
| --- | --- | --- |
| Just-in-time (JIT) | Frequent small deliveries timed to production consumption | High-volume components |
| Just-in-sequence (JIS) | Parts delivered in vehicle build order, often built to order by a nearby Tier 1 plant | Seats, cockpits, bumpers, wheels, other variant-heavy modules |
| Kanban / pull | Consumption signals trigger replenishment | Standard parts |
| Milk run | Consolidated multi-supplier pickup route | Mid-volume parts from regional suppliers |
| Consignment / VMI | Supplier owns stock at the OEM or Tier 1 until consumption | Standard parts, to reduce OEM inventory |
| Supplier park / in-plant | Suppliers located adjacent to or inside the assembly plant | High-variant modules, tight sequencing |

The modular-consortium truck plant in Resende, Brazil (opened in the mid-1990s) is frequently cited as an extreme example of supplier integration into the assembly process.

#### JIS Pipeline Sizing

Takt time is $\tau = \frac{T_{avail}}{D}$. If the supplier receives the sequence a window of time $W$ before the vehicle reaches the assembly point (the sum of build time, transport time, and a buffer), the number of modules in the pipeline is:

$$N = \frac{W}{\tau}$$

**Example**

```python
line_rate_per_hour = 60            # vehicles per hour
tau = 3600 / line_rate_per_hour    # takt time, seconds
build_min, transport_min, buffer_min = 45, 30, 15
W = (build_min + transport_min + buffer_min) * 60   # seconds
N = W / tau
print(f"takt={tau:.0f}s  window={W/60:.0f} min  modules in pipeline={N:.0f}")
```

**Output**

Takt is 60 seconds and the window is 90 minutes, so about 90 modules are in the pipeline at any time. A longer transport time or a smaller buffer changes this directly, and a late sequence change inside the window forces rework or scrap of modules that were already built.

```mermaid
sequenceDiagram
    participant OEM as OEM assembly plant
    participant T1 as Tier 1 JIS plant
    participant T2 as Tier 2 suppliers
    OEM->>T1: Delivery schedule and forecast zones
    OEM->>T1: Vehicle sequence list (build order and options)
    T1->>T2: Kanban or call-off for components
    T2->>T1: Replenishment shipments
    T1->>T1: Build modules in sequence
    T1->>OEM: Deliver modules in sequence to line side
    OEM->>T1: Change request inside window handled by exception
    T1->>OEM: Advance ship notice and quality records
```

### Quality, Warranty, and Liability

- **Launch quality:** PPAP submissions, run-at-rate demonstrations, and OEM launch audits gate SOP. A **launch readiness** reporting process flags risks to the program office.
- **Containment and escalation:** OEMs commonly define escalation states (for example controlled shipping with extra inspection at the supplier or third party) and require formal root-cause analysis (8D or equivalent). The names and thresholds differ by OEM.
- **Warranty and recall cost allocation:** the contract normally assigns cost to the supplier for supplier-caused defects. Allocation formulas, caps, and the treatment of shared-cause failures are negotiated and are a frequent dispute area.
- **Product liability and recalls:** large safety-related recalls can threaten supplier solvency, because costs may exceed the supplier's capacity. Airbag-inflator recalls led to the bankruptcy of Takata in 2017.
- **Software and over-the-air updates:** continuous updates extend the supplier's maintenance obligation beyond SOP, so contracts need explicit clauses for software warranty duration, update responsibility, vulnerability disclosure, and open-source license compliance, supported by a software bill of materials (SBOM).

### Risk Allocation and Resilience

| Risk | Typical default allocation | Mitigation options |
| --- | --- | --- |
| Volume shortfall | Supplier | Minimum-volume clauses, tooling paid up front, reimbursement formulas, flexible capacity |
| Commodity price | Shared where indexed, supplier otherwise | Index clauses with corridors, hedging, material pass-through |
| Currency | Per contract, often supplier | Local-for-local sourcing, currency clauses |
| Quality and warranty | Supplier for supplier-caused defects | PPAP rigor, controlled shipping, root-cause allocation, caps |
| Capacity and continuity | Supplier | Capacity audits at peak volumes, dual sourcing, safety stock |
| Sub-tier disruption | Tier 1 contractually, OEM in practice | Sub-tier mapping, directed buy, buffer stock, alternative sources |
| Supplier financial distress | OEM carries de facto exposure | Financial monitoring, accommodation agreements, step-in rights, tooling ownership and access, escrow |
| IP infringement | Supplier warrants | Indemnity, freedom-to-operate review |
| Trade policy and tariffs | Contract-dependent | Local-for-local supply, rules-of-origin planning, tariff-sharing clauses |
| Cybersecurity | Shared | Cybersecurity interface agreements, vulnerability disclosure processes |

The semiconductor shortage of 2020 to 2022 exposed the limits of the tiered model: OEMs often had no direct visibility into chip suppliers and little standing with them. Many OEMs responded by negotiating directly with semiconductor makers, signing long-term supply or capacity agreements, and mapping sub-tier dependencies, while keeping Tier 1 in the loop for integration [Inference, since the extent and form of these changes vary by company]. Trade rules such as regional-content requirements (for example USMCA automotive rules of origin) and tariff changes alter sourcing economics, and policies change frequently, so current rules should be verified for each market.

#### Supplier-Side View

For a Tier 1, the relationship with each OEM carries its own risks: **customer concentration** (one OEM accounting for a large revenue share), **platform exposure** (reliance on a few high-volume programs), **price-down pressure**, and **capital commitment ahead of volume**. Strategies include diversifying across OEMs and regions, increasing content per vehicle, and moving toward higher-value or less-substitutable offerings such as software and integrated systems.

### Technology Shifts: Electrification and Software-Defined Vehicles

Two shifts change who holds technology and therefore which relationship model fits.

**Electrification.** Battery cells, power electronics, and e-motors are strategic-quadrant items with high capital intensity. Relationship forms include OEM–cell-maker joint ventures, long-term capacity agreements with raw-material and cell suppliers, and partial vertical integration. Chinese OEMs with high vertical integration (BYD is the well-known example) show that a hierarchy model can be effective when scale and capability allow.

**Software-defined vehicles.** Electrical and electronic (E/E) architectures are moving from many distributed ECUs toward fewer high-performance computers organized by domain or zone. This decouples hardware from software and raises the question of who owns the vehicle operating system, middleware, and applications.

| Software responsibility model | Description | OEM control | Tier 1 role |
| --- | --- | --- | --- |
| OEM-owned software, supplier hardware | OEM develops the vehicle OS and applications, Tier 1 delivers hardware with drivers and a hardware abstraction layer | High | Hardware, low-level software, integration support |
| Tier 1 turnkey ECU | Supplier delivers hardware and software against a requirements specification | Low to medium | Full responsibility |
| Co-development (gray box) | Shared architecture, with domains split between OEM and supplier and joint integration | Medium | Partial ownership |
| Platform licensing | Tier 1 or silicon vendor provides a software platform that the OEM configures | Medium | Platform provider |
| Open-standard stack | Common base (for example AUTOSAR Classic or Adaptive, Linux-based stacks) with OEM-specific applications | Varies | Integrator or component supplier |

Contracts for software-defined content must settle several issues that hardware-era agreements did not: **data ownership** (vehicle and usage data), source-code access or escrow, software maintenance duration, over-the-air update responsibility, DIAs for functional safety, cybersecurity interface agreements, and integration test responsibility across suppliers. Some OEMs that attempted large-scale in-house software development have restructured those efforts or reintroduced supplier partnerships, which shows that insourcing carries substantial capability and cost risk [Inference].

### Systems and Data Architecture

| Capability | Typical system | Key data |
| --- | --- | --- |
| Supplier relationship management (SRM) | SRM suite | Supplier master, tiering, scorecards, audits, contracts |
| Sourcing and bidding | e-sourcing platform | RFQs, bids, evaluation scores, awards |
| Product and engineering data | PLM, requirements tools (ReqIF), CAD (STEP AP242, JT) | Specifications, drawings, change requests, BOMs |
| Bill of materials | PLM and ERP | Engineering BOM to manufacturing BOM, supplier part numbers |
| Supply planning and execution | ERP, supply-network collaboration portals | Schedules, call-offs, ASN, inventory |
| Logistics | WMS, TMS, sequencing systems | Sequence lists, labels, shipment tracking |
| Quality | QMS, supplier quality portal | PPAP records, nonconformance, 8D, audit results |
| Compliance and material data | IMDS, compliance tools | Material declarations, substance reports |
| Risk monitoring | Supply-risk platform | Financial indicators, geopolitical and event alerts, sub-tier maps |
| Collaboration | EDI, APIs, data spaces such as Catena-X | Orders, forecasts, carbon and traceability data |

#### SQL: Supplier Scorecard

```sql
WITH deliveries AS (
    SELECT supplier_id,
           DATE_TRUNC('month', promised_date) AS month,
           COUNT(*) AS lines,
           SUM(CASE WHEN received_date <= promised_date
                     AND received_qty  >= ordered_qty THEN 1 ELSE 0 END) AS otif_lines,
           SUM(received_qty) AS received_units
    FROM delivery_line
    WHERE promised_date >= :start AND promised_date < :end
    GROUP BY supplier_id, DATE_TRUNC('month', promised_date)
),
rejects AS (
    SELECT supplier_id,
           DATE_TRUNC('month', detected_date) AS month,
           SUM(rejected_units) AS rejected_units
    FROM quality_notification
    WHERE responsibility = 'SUPPLIER'
      AND detected_date >= :start AND detected_date < :end
    GROUP BY supplier_id, DATE_TRUNC('month', detected_date)
)
SELECT d.supplier_id, d.month,
       100.0 * d.otif_lines / NULLIF(d.lines, 0)                         AS otif_pct,
       1000000.0 * COALESCE(r.rejected_units, 0) / NULLIF(d.received_units, 0) AS ppm
FROM deliveries d
LEFT JOIN rejects r
  ON r.supplier_id = d.supplier_id AND r.month = d.month;
```

Table and column names are illustrative, and `DATE_TRUNC` syntax varies by SQL dialect. Matching defects to the month they were detected, rather than the month the affected parts were delivered, is a simplification. A production scorecard should trace rejects back to delivery lots.

#### Configuration: Supply Agreement Parameters

```yaml
supply_agreement:
  program: EXAMPLE-PLATFORM-A
  part_family: seat_system
  design_responsibility: black_box
  sourcing:
    type: single_source
    duration: program_life
    sop: "YYYY-MM"
    eop_planned: "YYYY-MM"
  commercial:
    base_price: 100.00
    annual_price_down_pct: 2.0
    tooling:
      ownership: oem
      payment: milestone_based
    development_cost: amortized_in_piece_price
    volume:
      planned_lifetime_units: 1000000
      min_volume_protection_pct: 70        # placeholder: reimbursement below this share of plan
    material_index:
      reference: steel_index_placeholder
      corridor_pct: 5
      review_frequency: quarterly
    currency_clause: fixed_until_nomination_plus_12m
  logistics:
    delivery_model: jis
    frozen_window_hours: 24
    flexible_corridor_pct: 10
    capacity_demonstration_pct_of_peak: 110
  quality:
    standards: [IATF_16949, VDA_6_3]
    ppm_target: 20
    escalation: controlled_shipping_levels
  software:
    sw_maintenance_years_after_sop: 10
    sbom_required: true
    cybersecurity_interface_agreement: required
  after_sales:
    service_parts_years_after_eop: 15
```

All values are placeholders for illustration and must be derived from the specific program, OEM terms, and jurisdiction.

### KPIs and Governance

| KPI | Definition | Purpose |
| --- | --- | --- |
| Quality PPM | Defective parts per million delivered | Supplier quality |
| OTIF / delivery performance | Deliveries on time and in full ÷ total deliveries | Logistics reliability |
| Premium freight incidents | Count and cost of expedited shipments | Planning and supply stability |
| Cost-down achievement | Realized savings ÷ committed price-down and VAVE targets | Commercial performance |
| PPAP first-time approval rate | Submissions approved without resubmission ÷ total | Launch process maturity |
| Launch readiness | Milestone status at defined gates | Program risk |
| Escalation status | Count of suppliers in controlled shipping or equivalent | Quality risk concentration |
| Single-source exposure | Spend or parts with only one qualified source | Resilience |
| Sub-tier visibility | Share of spend mapped to Tier 2 and below | Disruption readiness |
| Supplier financial health | Composite score from financial indicators | Distress early warning |
| Capacity utilization vs. demonstrated capacity | Planned peak ÷ demonstrated rate | Supply continuity |
| Innovation contribution | Accepted supplier proposals (savings, features) | Value of relationship |

Governance typically combines a periodic business review per strategic supplier, an annual award and development plan, stage-gate reviews tied to APQP phases, a documented escalation ladder, and a clear owner for each supplier relationship on both sides.

### Worked End-to-End Scenario

An OEM is nominating a structural module with a lifetime volume of 500,000 units. Two bidders submit offers:

| Item | Supplier A (regional) | Supplier B (low-cost region) |
| --- | --- | --- |
| Piece price | 50.00 | 44.00 |
| Tooling | 2,000,000 | 1,600,000 |
| Logistics, duty, and pipeline inventory per unit | 2.50 | 6.00 |
| Risk premium (policy assumption) | 0% of piece-price spend | 2% of piece-price spend |

**Example**

```python
vol = 500_000
A = dict(price=50.0, tooling=2_000_000, logistics=2.50, risk_pct=0.00)
B = dict(price=44.0, tooling=1_600_000, logistics=6.00, risk_pct=0.02)

def tco(s):
    spend = s["price"] * vol
    return spend + s["tooling"] + s["logistics"] * vol + s["risk_pct"] * spend

ta, tb = tco(A), tco(B)
print(f"TCO A={ta:,.0f}  TCO B={tb:,.0f}  B advantage={ta - tb:,.0f} ({(ta - tb) / ta:.1%})")
```

**Output**

- TCO of Supplier A: 25,000,000 + 2,000,000 + 1,250,000 = 28,250,000
- TCO of Supplier B: 22,000,000 + 1,600,000 + 3,000,000 + 440,000 = 27,040,000
- Supplier B is cheaper by 1,210,000, or about 4.3% (5.8% before the risk premium)

The comparison shows why piece-price comparison alone overstates the savings of the lower-price offer. It also shows that the award is not necessarily Supplier A: the low-cost option still wins on cost in this model. The decision then turns on factors outside the TCO calculation, such as Supplier B's quality record, capacity to ramp, exposure to tariffs or trade disruption (which could invalidate the logistics assumption), and the OEM's tolerance for a longer pipeline. The risk premium is a policy assumption, and a sensitivity analysis over logistics cost and disruption probability would show how robust the decision is. Many OEMs combine a TCO view with a weighted scorecard covering technology, quality, delivery, financial health, and strategic fit.

### Common Failure Modes

- **Price-only awards:** ignoring total cost, quality risk, and sub-tier exposure leads to launch problems and costly recovery.
- **Unfunded volume risk:** the supplier invests against optimistic forecasts, and volume shortfalls erode margin and, in extreme cases, solvency.
- **Stacked price-downs without a productivity path:** repeated reductions across tiers squeeze margins and invite quality shortcuts.
- **Ambiguous black-box interfaces:** incomplete interface specifications produce late integration issues and cost disputes.
- **Uncontrolled late changes:** engineering changes after design freeze without agreed cost and timing impact.
- **No sub-tier visibility:** the OEM discovers a Tier 3 or Tier N bottleneck only after production stops.
- **Single-source concentration without contingency:** a plant failure or insolvency halts multiple programs.
- **Software integration without OEM competence:** outsourcing integration without the ability to evaluate or steer it leaves the OEM dependent on the supplier.
- **Misaligned IP and data rights:** unresolved ownership of designs, software, and vehicle data blocks later sourcing or updates.
- **Tooling and access disputes in insolvency:** unclear tool ownership or access delays supply transfer.
- **Frozen-zone violations:** repeated late schedule changes push cost and inventory onto suppliers.
- **Static relationship model:** keeping the same governance as technology and supplier capability change, for example treating a software-intensive module like a build-to-print part.
- **Inconsistent OEM-specific requirements:** divergent customer-specific requirements across OEMs raise supplier overhead without improving outcomes.

**Conclusion**

OEM and Tier 1 relationship models range from arm's-length competitive bidding through relational partnership to captive and vertically integrated structures. The right choice follows from technology ownership, asset specificity, interface complexity, and supplier capability. The contract mechanics that sit on top of the model (design responsibility, tooling and development funding, volume protection, price-downs, indexation, warranty allocation) determine whether a Tier 1 can sustain investment and quality over a program's life. Governance practices such as early supplier involvement, APQP and PPAP discipline, scorecards, and escalation keep the relationship aligned during execution. The model is not fixed: electrification, software-defined vehicles, semiconductor dependence, and trade policy are pushing OEMs toward direct engagement with sub-tier suppliers, joint ventures, and renegotiated software and data responsibilities, so relationship models need periodic review as technology and supply conditions change.

**Related Topics**

- Tier 2 and sub-tier supplier management and directed buy
- APQP, PPAP, and launch readiness management
- Target costing, should-cost modeling, and value engineering
- Just-in-sequence logistics and supplier parks
- Semiconductor supply strategy and long-term capacity agreements
- Battery supply chain structures and joint ventures
- Software-defined vehicle architectures and supplier roles
- Functional safety and cybersecurity interface agreements
- Supplier financial distress monitoring and accommodation agreements
- Commodity indexation and currency risk clauses
- Platform strategy and global versus local-for-local sourcing
- Supply chain due diligence and traceability regulation