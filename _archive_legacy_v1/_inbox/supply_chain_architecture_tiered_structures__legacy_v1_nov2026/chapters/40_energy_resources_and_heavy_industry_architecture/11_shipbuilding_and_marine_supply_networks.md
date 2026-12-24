## Shipbuilding and Marine Supply Networks


### Prerequisites

Each concept below is used throughout the note, so it is defined first.

| Concept | Working definition |
| --- | --- |
| **Tier** | A position in the supply chain. The integrator assembles the final product. Tier 1 suppliers sell directly to the integrator, Tier 2 suppliers sell to Tier 1, and so on down to raw materials. |
| **Engineer-to-order (ETO)** | A product is designed and built to one customer's specification after the order is placed, as opposed to being built for stock. |
| **Bill of Materials (BOM)** | A hierarchical list of every part, material, and assembly needed to build a product. |
| **Lead time** | Elapsed time between placing an order and receiving the item. |
| **Classification society** | An independent organization that publishes technical rules for ship design and construction and surveys ships against them. Examples include DNV, Lloyd's Register, ABS, Bureau Veritas, ClassNK, and Korean Register. A ship that is not "in class" generally cannot be insured or flagged normally. |
| **Flag state** | The country in which a ship is registered and whose laws it follows. |
| **IMO** | International Maritime Organization, the UN agency that sets global shipping safety and environmental conventions (for example SOLAS and MARPOL). |
| **Newbuilding vs. aftermarket** | Newbuilding is the construction of a new ship. The aftermarket is everything that supplies and maintains a ship once it is in service. |

We need these first because "tiers" only make sense once we know who the integrator is. In shipbuilding that role is unusual: the shipyard is the integrator, but it buys a large share of the ship's value from others, and independent bodies (class, flag, IMO) gate what it may buy.

### Concrete Walk-Through: One Ship, Many Suppliers

Start with a single hypothetical vessel before generalizing: a mid-size bulk carrier ordered by a shipowner from a shipyard.

1. The owner states requirements (cargo capacity, speed, fuel type, trading routes).
2. The yard (or a design house working for it) produces a basic design. The classification society reviews it.
3. The yard issues purchase orders for steel plate, a main engine, a propeller, generators, pumps, cables, paint, cranes, and many other items.
4. Those suppliers in turn buy from their own suppliers. An engine maker, for example, buys castings, forgings, bearings, and turbochargers.
5. The yard cuts steel, builds the hull in blocks, installs equipment, launches the hull, finishes outfitting at the quayside, runs sea trials, and delivers.

Typical content of the vessel by subsystem:

| Subsystem | Typical content | Typical source | Lead-time character |
| --- | --- | --- | --- |
| Hull steel | Plates, profiles, castings | Steel mills, often through steel service centers or trading houses | Weeks to months, price-volatile |
| Main engine | Slow-speed two-stroke or medium-speed four-stroke engine | Engine designer's licensees or the designer's own works | Long-lead, often the longest on the ship |
| Propulsion | Propeller, shafting, rudder, thrusters | Specialist makers | Long-lead for large castings |
| Auxiliary machinery | Generators, boilers, pumps, compressors | Machinery OEMs | Medium |
| Electrical and automation | Switchboards, cables, alarm and control systems | Electrical OEMs and integrators | Medium |
| Navigation and communications | Radar, ECDIS, radios | Specialist makers, type-approved | Short to medium |
| Deck equipment | Cranes, winches, windlass, hatch covers | Specialist makers | Medium to long |
| Piping and valves | Pipe spools, valves, fittings | Many suppliers, often regional | Short to medium |
| Coatings | Anti-corrosion and anti-fouling paint | Coating companies, often with a technical-support contract | Short, but quality-critical |
| Accommodation | Cabins, galley, HVAC, furnishings | Interior contractors, increasingly in prefabricated modules | Medium |
| Safety systems | Lifeboats, fire-fighting, life-saving appliances | Type-approved specialists | Medium |
| Cargo systems (type-dependent) | Tanks, cargo pumps, LNG containment | Often licensed technologies | Long-lead for specialized types |

[Unverified] The lead-time labels above are qualitative. Actual durations vary with the order-book cycle, supplier capacity, and ship type.

### Why Shipbuilding Supply Chains Are Structurally Different

**Key Points**

- **Engineer-to-order, low volume.** Most commercial ships are built in small series or as one-offs, so there is little repetition to amortize supplier setup costs.
- **High unit value, long build cycle.** A single order can be tens to hundreds of millions of dollars, and commercial newbuildings commonly take on the order of one to three years from contract to delivery. [Unverified] Naval and cruise ships often take longer.
- **Bought-in content dominates.** For many commercial vessels, materials and equipment make up a majority of cost, with yard labor and overhead making up the remainder. [Unverified] The exact split varies by ship type, yard, and country.
- **The yard is a systems integrator with heavy fixed assets.** Docks, large cranes, and panel lines are capital-intensive, so berth time (the "slot") is a scarce resource that suppliers must be scheduled against.
- **Regulatory gating.** Class, flag, and IMO requirements decide which equipment and materials may be used, so approvals are a supply chain constraint, not only a quality matter.
- **Cyclicality.** Ordering surges and slumps strain supplier capacity and swing prices.
- **Two distinct networks.** The newbuilding network builds the ship. The marine supply network (fuel, spares, stores, repair, services) keeps it running for roughly its 20-to-30-year life. [Unverified] Service-life figures vary by ship type.

### Tiered Structure

**Definitions for this domain**

- **Integrator (OEM) tier:** the shipyard.
- **Tier 0 (demand side and gatekeepers):** shipowner, financiers, classification society, flag state, and regulators. They do not supply parts, but they set requirements, approve designs, and release money.
- **Tier 1:** direct suppliers to the yard, covering major equipment and systems, design and engineering houses, and labor or work-package subcontractors.
- **Tier 2:** suppliers to Tier 1, such as component makers, sub-assemblies, castings, and forgings.
- **Tier 3 and below:** materials and raw inputs (steel slabs, non-ferrous metals, chemicals, ore, scrap).

| Tier | Typical roles | Examples of content |
| --- | --- | --- |
| Tier 0 | Owner, financier, class, flag | Specification, design approval, surveys, payment milestones |
| Integrator | Shipyard | Hull construction, system integration, testing, delivery |
| Tier 1 | Equipment OEMs, design houses, outfitting and painting subcontractors | Engines, propulsors, cranes, automation, detailed design |
| Tier 2 | Component and sub-assembly makers | Turbochargers, bearings, large castings and forgings, valves, motors |
| Tier 3 | Material processors | Steel plate, pipe, cable, castings in raw form |
| Tier 4 | Raw material producers | Iron ore, coking coal, scrap, copper, nickel |

**A note on licensing, a distinctive structural feature.** In several shipbuilding sub-networks, one company owns the intellectual property (IP) and others manufacture under license. Examples:

- Large marine engine designs are typically owned by a small number of designers and built by licensees in several countries, with the licensor receiving royalties.
- Membrane-type LNG cargo containment systems are generally licensed technologies, with yards or contractors building under license.

This separates an **IP tier** (the licensor) from a **manufacturing tier** (the licensee). A disruption in either one propagates to the yard, and a tier map based only on purchase orders will miss the licensor entirely.

(svg_diagram) Shipbuilding supply tiers:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-label="Shipbuilding Supply Tiers (svg_diagram)">
<title>Shipbuilding Supply Tiers (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">Shipbuilding Supply Tiers (svg_diagram)</text>
<rect x="80" y="45" width="600" height="58" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="380" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Tier 0: Demand side and gatekeepers</text>
<text x="380" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Shipowner, financier, classification society, flag state, IMO rules</text>
<rect x="80" y="125" width="600" height="58" rx="8" fill="#bfdbfe" stroke="#1d4ed8" />
<text x="380" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Integrator: Shipyard</text>
<text x="380" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Hull construction, system integration, testing, delivery</text>
<rect x="80" y="205" width="600" height="58" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="380" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Tier 1: Equipment, systems, design, work-package subcontractors</text>
<text x="380" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Engines, propulsors, cranes, automation, outfitting, painting</text>
<rect x="80" y="285" width="600" height="58" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="380" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Tier 2: Components and sub-assemblies</text>
<text x="380" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Turbochargers, bearings, castings, forgings, valves, motors</text>
<rect x="80" y="365" width="600" height="58" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="380" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">Tier 3 and 4: Materials and raw inputs</text>
<text x="380" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Steel plate, pipe, cable, ore, coking coal, scrap, non-ferrous metals</text>
<line x1="40" y1="75" x2="40" y2="395" stroke="#374151" stroke-width="2" marker-end="url(#arrDown)" />
<text x="30" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151" transform="rotate(-90 30 232)">Orders, specifications, payments</text>
<line x1="720" y1="395" x2="720" y2="75" stroke="#374151" stroke-width="2" marker-end="url(#arrDown)" />
<text x="735" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151" transform="rotate(90 735 232)">Goods, certificates, documentation</text>
</svg>

Tier relationships in graph form:

```mermaid
flowchart TD
    OWN["Shipowner and financier"] --> YARD["Shipyard (integrator)"]
    CLASS["Classification society"] -. approves design and surveys .-> YARD
    FLAG["Flag state and IMO rules"] -. regulates .-> CLASS
    YARD --> T1A["Tier 1: Main engine builder (licensee)"]
    YARD --> T1B["Tier 1: Propulsion and deck equipment"]
    YARD --> T1C["Tier 1: Electrical and automation"]
    YARD --> T1D["Tier 1: Outfitting and painting subcontractors"]
    YARD --> MILL["Steel mills and service centers"]
    LIC["IP licensor (engine design)"] -. royalties and design data .-> T1A
    T1A --> T2A["Tier 2: Castings, forgings, bearings, turbochargers"]
    T1B --> T2B["Tier 2: Motors, gears, seals"]
    T1C --> T2C["Tier 2: Electronic components"]
    MILL --> T3["Tier 3 and 4: Slab, ore, coking coal, scrap"]
    T2A --> T3
    T2B --> T3
```

### Shipyard Production Architecture

The shipyard organizes work around **blocks** (large pre-built sections of the hull) so that many tasks happen in parallel instead of in sequence on the dock. This is why supplier delivery timing matters: a late item can force work to be done in a worse, slower location.

Common stages (names and sequence vary by yard):

1. **Steel cutting:** plates are cut to shape, and this event is often used as a contract milestone.
2. **Panel and sub-assembly:** flat plates and stiffeners are welded into panels and small assemblies.
3. **Block assembly and pre-outfitting:** panels are joined into 3D blocks, and pipes, cables, and equipment are installed while the block is still easy to access.
4. **Grand block or pre-erection:** blocks are joined into larger units.
5. **Dock or slipway erection:** units are placed in the dock. **Keel laying** denotes the first block placement and is another common milestone.
6. **Launching or floating out:** the hull enters the water.
7. **Quay outfitting:** remaining installation and commissioning is done alongside a pier.
8. **Sea trials and delivery:** performance is demonstrated, class and flag certificates are issued, and the owner takes the ship.

```mermaid
flowchart LR
    A["Contract and design approval"] --> B["Steel cutting"]
    B --> C["Panel and sub-assembly"]
    C --> D["Block assembly and pre-outfitting"]
    D --> E["Grand block / pre-erection"]
    E --> F["Dock erection and keel laying"]
    F --> G["Launching"]
    G --> H["Quay outfitting"]
    H --> I["Sea trials"]
    I --> J["Delivery"]
    S1["Steel plate and profiles"] --> B
    S2["Pipes, cables, paint"] --> D
    S3["Main engine, shafting, propeller"] --> F
    S4["Electrical, automation, accommodation"] --> H
```

**Pre-outfitting** is the practice of installing equipment in blocks before erection. It reduces confined-space and working-at-height labor, but it pulls equipment need dates earlier in the schedule, which tightens the supplier lead-time requirement.

**Product-oriented work breakdown structure (PWBS)** organizes work by physical interim products (blocks, units, zones) instead of by trade. Purchased items are then tied to the block or zone where they are installed, which is what links procurement to production.

### Procurement and Contract Architecture

**Key Points**

- **Builder's scope vs. owner-furnished equipment (OFE).** Under builder's scope, the yard buys and takes responsibility for the equipment. Under OFE, the owner buys specific items (often the main engine or particular systems) and delivers them to the yard, which shifts schedule and interface risk.
- **Maker lists.** The contract typically names acceptable manufacturers for major items. Suppliers not on the list need owner approval, so maker lists strongly shape the Tier 1 supplier base.
- **Type approval and certification.** Many items must carry class approval or type approval. Steel must come in class-approved grades with traceable mill certificates, and the structural steel grades follow class designations (for example normal-strength A, B, D, E and higher-strength AH, DH, EH series).
- **Milestone payments.** Shipbuilding contracts typically pay in installments tied to events such as contract signing, steel cutting, keel laying, launching, and delivery. [Unverified] The percentage split varies by contract, but payments are commonly weighted toward delivery.
- **Currency exposure.** Commercial newbuilding contracts are commonly denominated in US dollars while yard costs are largely in local currency, which creates foreign-exchange risk for the yard. [Unverified] This is common practice but not universal.
- **Slot and capacity reservation.** Yards and key equipment makers both have limited production slots. During booming markets, owners and yards reserve slots well ahead, and slot scarcity itself becomes a supply chain constraint.
- **Work-package subcontracting.** Painting, scaffolding, insulation, electrical installation, and block fabrication are frequently subcontracted. [Unverified] The share of subcontracted labor differs considerably between yards and countries.

### Planning Math: Backward Scheduling from Delivery

Backward scheduling starts at a fixed date (delivery or the block's installation date) and works backward to find the latest order date that still meets it.

Define:

- $T_{need}$: the date the item must be physically at the yard
- $L_{mfg}$: manufacturing lead time at the supplier
- $L_{tr}$: transport and customs time
- $B$: schedule buffer for inspection, rework, and testing

$$T_{order} = T_{need} - L_{mfg} - L_{tr} - B$$

**Example (hypothetical)**

A ship is contracted for delivery at month 24, counted from contract signing. The main engine is needed at the dock at month 15. The engine's manufacturing lead time is 12 months, transport is 1 month, and a 1-month buffer covers factory acceptance testing.

$$T_{order} = 15 - 12 - 1 - 1 = 1$$

The engine must therefore be ordered by month 1. In practice the engine slot must be reserved before or at contract signing. This is why long-lead items drive the earliest commitments in the whole project and why the yard often cannot wait for the owner's design to be fully finalized before placing them.

**Checkpoint**

1. If the engine's manufacturing lead time rises from 12 to 16 months, with every other value unchanged, what is the new latest order date?
2. Which choice gives the yard more control over this date: builder's scope or OFE?

*Answers:* (1) $15 - 16 - 1 - 1 = -3$, meaning the order would have needed to be placed 3 months before contract signing. The yard must either secure a slot early, accept a later need date, or find an alternate source. (2) Builder's scope.

### Concentration Risk: A Worked Herfindahl-Hirschman Index Example

The **Herfindahl-Hirschman Index (HHI)** measures how concentrated a market is. If supplier $i$ has market share $s_i$ expressed as a percentage, then:

$$HHI = \sum_{i=1}^{n} s_i^2$$

The index ranges from near 0 (many small suppliers) to 10,000 (a single supplier).

**Example (hypothetical shares, not market data)**

Suppose a particular engine design category has three licensors, A, B, and C, with shares of 55%, 30%, and 15%:

$$HHI = 55^2 + 30^2 + 15^2 = 3025 + 900 + 225 = 4150$$

An HHI above about 2,500 is commonly treated as highly concentrated in competition analysis, although thresholds differ by regulator and over time. For a shipbuilder, a high HHI means few alternatives if one licensor or its licensees face capacity limits, sanctions, or quality problems. HHI measures market structure only. It does not capture switching costs, such as owner preference, class approval, and crew familiarity, which can make real dependency even stronger.

### Cost Cascade Across Tiers (Illustrative Worked Example)

The following numbers are assumptions for teaching, not industry data. Take a vessel with a contract price of $80 million:

| Cost element | Share | Amount |
| --- | --- | --- |
| Yard labor and overhead | 25% | $20.0M |
| Steel | 12% | $9.6M |
| Main engine and propulsion | 12% | $9.6M |
| Other machinery and electrical | 20% | $16.0M |
| Outfitting, paint, accommodation | 15% | $12.0M |
| Design, class, insurance, financing, other | 6% | $4.8M |
| Margin | 10% | $8.0M |

Bought-in content at Tier 1 level is the sum of steel, engine and propulsion, other machinery and electrical, and outfitting:

$$0.12 + 0.12 + 0.20 + 0.15 = 0.59$$



$$0.59 \times 80 = 47.2$$

So $47.2 million flows from the yard to Tier 1. Now assume the engine and propulsion suppliers themselves buy about half of their price from Tier 2 (castings, forgings, bearings, turbochargers):

$$0.50 \times 9.6 = 4.8$$

A further $4.8 million flows to Tier 2 from that one equipment category alone. **Key takeaway:** the yard's real exposure extends two or three tiers below its own purchase orders, which is why tier mapping must go deeper than direct suppliers.

### Marine Supply Networks: Serving Ships in Service

**Definition.** A *marine supply network* is the set of organizations and flows that supply and maintain a ship during operation: fuel, lubricants, spare parts, provisions and stores, repair and drydocking, technical and crew services, and regulatory compliance equipment.

The structural difference from newbuilding is that **the demand point moves**. The ship arrives at a port for a short window, so suppliers must deliver to a specific berth or anchorage at a specific time, often with an arrival date that shifts. [Unverified] Typical port-call windows are a day or a few days, depending on ship type and port.

| Component | What it is | Notes |
| --- | --- | --- |
| **Bunkering** | Supply of marine fuel to ships | Fuel quality commonly follows the ISO 8217 specification. Delivery can be by bunker barge, shore truck, or pipeline. Major hubs include Singapore, Rotterdam, and Fujairah. |
| **Alternative fuels** | LNG, methanol, biofuels, and others | Needs dedicated storage, bunkering vessels, and training, so the network is still developing. |
| **Ship chandlers and provisions** | Suppliers of deck and engine stores, safety items, food, and consumables | Items are commonly identified using IMPA codes, a catalogue standard from the International Marine Purchasing Association. |
| **Spare parts** | Engine, machinery, and system parts | Sourced from OEMs, authorized distributors, and aftermarket makers. Ships also carry critical spares onboard. |
| **Ship repair and drydocking** | Hull cleaning, painting, survey-driven repairs, retrofits | Class surveys follow a recurring cycle, with a major renewal survey about every five years. [Unverified] Drydocking intervals vary by class, age, and flag. |
| **Technical and crew management** | Third-party ship managers, crewing agencies, port agents | Often outsourced by owners. They act as the buyer on the owner's behalf. |
| **Compliance equipment and services** | Ballast water treatment, exhaust scrubbers, emissions monitoring | Demand follows IMO and regional regulation. |

**Network topology.** The aftermarket typically looks like a **hub-and-spoke** network: large hubs with deep inventories and many suppliers, connected to regional and local agents who perform last-mile delivery to the vessel. Parts for urgent repairs often move by air to the next port of call, handled by a local agent who clears customs and arranges delivery to the ship.

**Aftermarket tier view**

```mermaid
flowchart TD
    OWN["Shipowner / ship manager (demand)"] --> PROC["Procurement and e-procurement platforms"]
    PROC --> AGT["Port agents, chandlers, distributors"]
    PROC --> OEMS["OEM service networks"]
    AGT --> SUP["Suppliers of stores, fuel, lubricants, parts"]
    OEMS --> SUB["Sub-suppliers and component makers"]
    AGT --> SHIP["Vessel at berth or anchorage"]
    OEMS --> SHIP
    REP["Repair and drydock yards"] --> SHIP
```

**Key Points**

- OEM service networks matter because equipment warranties, class requirements, and proprietary designs often make the original maker the preferred or only source for critical parts.
- The newbuilding yard and the repair yard are often different organizations, and in some regions they are clustered separately. [Inference] This is based on commonly observed industry patterns and is not universal.
- Demand is created by two drivers: the **calendar** (survey cycles, planned maintenance) and **events** (breakdowns, port changes, regulation). The first can be planned and the second requires buffers.

### Ship-Type and Sector Variants

- **Naval shipbuilding.** The customer is a government. Procurement is typically sole-source or tightly controlled, programs run multiple years, supply bases can be narrow, and export controls and security rules restrict which suppliers and countries may participate. National rules differ, so the details vary by country.
- **Cruise ships.** Outfitting content is high (cabins, interiors, entertainment, HVAC), so the supplier tier at interior and hotel-systems level is large, and prefabricated cabin modules are common. [Inference] European yards are prominent in this segment, and the pattern is widely observed.
- **Offshore and specialized vessels.** Drillships, floating production units, and wind-farm installation vessels involve heavy topside and subsea equipment, with project-specific design and certification, so the Tier 1 base overlaps with the offshore energy supply chain.
- **LNG and gas carriers.** Cargo containment technology and specialized steel are licensed or capacity-limited, which can make a few suppliers decisive for delivery timing.

### Regulatory and Data Flow Through the Tiers

Compliance information must travel *up* the tiers with the goods. The main items:

- **Material traceability.** Class-approved steel and critical components are accompanied by mill or manufacturer certificates, with class surveyor involvement for certain items (commonly corresponding to EN 10204 type 3.2 certification for independently witnessed inspection).
- **Type approval and product certificates.** Equipment such as navigation and life-saving appliances needs approvals that the supplier must hold before the yard can install it.
- **Hazardous materials inventory.** The Hong Kong Convention on safe ship recycling, which entered into force in June 2025, and the EU Ship Recycling Regulation require an **Inventory of Hazardous Materials (IHM)**. Suppliers provide material declarations and supplier declarations of conformity for installed products, and the yard compiles them. This is a data supply chain requirement that reaches deep into the tiers.
- **Emissions and fuel regulations.** The global sulphur limit for marine fuel (0.50% since 2020), and the energy efficiency requirements (EEXI and CII, in force since 2023), influence which engines, fuels, and retrofits are specified. [Unverified] Further IMO decarbonization measures are under negotiation, so verify the current status before relying on them.

### Energy Transition Effects on the Supply Network

- **Dual-fuel and alternative-fuel engines** (LNG, methanol, and others) add new components: fuel gas supply systems, fuel tanks, and safety systems. They also draw new Tier 1 and Tier 2 entrants.
- **Retrofit demand** (scrubbers, ballast water treatment, energy-saving devices, wind-assisted propulsion) widens the repair-yard and aftermarket network.
- **Bunkering infrastructure** must be built in parallel, so the ship's fuel choice depends on port availability as well as on yard supply.
- [Speculation] Capacity bottlenecks for new fuel-system components may arise during demand surges. This is a plausible pattern given limited supplier capacity, but it is not established for specific products.

### Digital Architecture

A typical information flow in a shipyard:

1. **CAD and 3D product model:** structure, piping, and equipment arrangement are modeled.
2. **BOM extraction:** the model generates parts lists and material takeoffs.
3. **ERP and MRP:** requirements are converted into purchase requisitions and orders, scheduled against block need dates.
4. **Supplier collaboration:** supplier portals and EDI exchange drawings, certificates, delivery status, and change requests.
5. **Logistics and site:** goods are received, inspected, kitted by block or zone, and delivered to the work location.
6. **As-built data and handover:** the final documentation is delivered to the owner and used for operations and maintenance.

On the marine aftermarket side, planned maintenance systems on board generate part demand. E-procurement platforms and catalogues (often IMPA-coded) route requisitions to suppliers. Condition monitoring can trigger spares and service requests. [Inference] Adoption of digital twins and predictive maintenance is uneven across owners and yards, based on common industry reporting rather than a measured survey.

### Failure Modes and Resilience Strategies

| Risk | Mechanism | Typical mitigation |
| --- | --- | --- |
| Single-source or concentrated equipment | A licensor or maker has capacity issues, sanctions exposure, or quality problems | Qualify alternates on the maker list, reserve slots early, track sub-tier dependencies |
| Steel price and availability | Raw material swings and mill allocations | Framework agreements, indexed pricing clauses, early plate ordering |
| Supplier capacity crunch | Order booms exceed slot availability | Long-term capacity agreements, supplier development |
| Late equipment delivery | A missing item blocks block assembly or erection, pushing work to costlier stages | Expediting, buffer in the schedule, early inspection at the supplier |
| Quality non-conformance | Class rejects material or equipment | Supplier audits, witness inspection, certification checks before shipment |
| Geopolitical and trade | Sanctions, export controls, route closures, port disruptions | Multi-region sourcing, contractual force-majeure terms, alternative routings |
| Labor shortage | Skilled welders, fitters, and subcontracted crews are scarce | Workforce planning, automation, modular construction |
| Currency mismatch | Revenue in USD, costs in local currency | Hedging and cost-matched sourcing |
| Aftermarket delays | Ship misses a port call or a part is held in customs | Critical spares onboard, bonded stores, strong local agents, stock at hubs |

### Geography and Clustering

- [Unverified] Commercial shipbuilding output is concentrated in East Asia, with China, South Korea, and Japan together building the large majority of global tonnage. Check current statistics from an industry data source before quoting figures.
- Yards cluster with steel mills, engine works, and equipment suppliers, so a regional supply base can support several yards. Examples of well-known clusters include the Korean southeast coast, the Yangtze River Delta and Bohai Rim in China, and the Seto Inland Sea area in Japan.
- [Inference] Much high-end marine equipment IP historically sits in Europe, while manufacturing under license is spread across Asia. The picture is shifting as Asian firms localize more equipment.
- Some national markets are protected by cabotage rules (for example the US Jones Act), which restrict domestic trade to nationally built and crewed ships. This affects domestic yard demand and supplier bases.

### Common Misconceptions

- "The shipyard builds the ship." In reality the yard builds the hull and integrates; most equipment is bought in.
- "Tier 1 means the biggest supplier." Tier position is about *contractual proximity to the integrator*, not size.
- "Supply risk equals purchase-order supplier risk." IP licensors and Tier 2 and Tier 3 dependencies often carry the real risk.
- "Marine supply is just shipping." Marine supply is a distinct network delivering goods *to ships*, with moving demand points and short windows.

### Conclusion

Shipbuilding and marine supply networks combine an engineer-to-order, milestone-driven, regulation-gated construction network (shipyard as integrator, with licensing relationships and deep tiers) and a global, port-centered aftermarket network serving mobile customers for decades. Effective architecture requires mapping tiers beyond the first, identifying IP-tier dependencies, scheduling backward from slot and delivery dates, and carrying compliance data up through the tiers. The same ship therefore touches two networks with different timing, topology, and risk profiles.

**Final Checkpoint**

1. Why is an engine licensor not visible in a purchase-order-based tier map, and why does it matter?
2. In the worked cost cascade, what is the Tier 1 bought-in share, and why does it understate the yard's real exposure?
3. Name two ways the marine aftermarket differs from the newbuilding network.

*Answers:* (1) The licensor is paid royalties and supplies designs and data, not the physical engine, so it does not appear as a seller on the yard's purchase orders, yet a disruption at the licensor can halt licensee production. (2) 59%, because Tier 1 suppliers in turn buy from Tier 2 and below, so the yard's dependency extends deeper than its direct orders. (3) The demand point moves (ships arrive at ports for short windows), and demand is driven by calendar-based surveys plus unpredictable events, over a service life of decades.

**Related Topics**

- Engine licensing and manufacturing networks
- Steel supply chains for heavy fabrication
- Block construction planning and PWBS
- Classification society approval workflows
- Marine bunkering networks and alternative fuel logistics
- Ship repair, drydocking, and retrofit supply chains
- Naval and defense shipbuilding industrial base
- Offshore energy equipment supply chains
- Supplier risk mapping and multi-tier visibility
- Shipbuilding cycle economics and capacity planning
- Digital twins and PLM in shipbuilding
- Ship recycling and end-of-life material flows