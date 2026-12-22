## Farm to Fork Tier Structure


### Overview

A farm to fork tier structure organizes every participant in the food chain by its relationship distance from a **focal firm**. The focal firm is the organization whose perspective defines the map, such as a retailer, a brand owner, a foodservice operator, or a large processor. The chain runs from input suppliers, through farms, aggregators and manufacturers, to distribution, retail and the consumer.

Food differs from most industrial supply chains in four ways that shape its tier architecture:

- **Perishability:** product value decays continuously with time and temperature, so tier hand-offs are also time and temperature hand-offs.
- **Biological variability:** yield, size, ripeness and quality vary by season, weather and geography, so upstream tiers are many, small and variable.
- **Safety criticality:** a contamination event at one upstream node can reach many downstream products, so traceability and tier visibility are regulatory and commercial requirements.
- **Commingling:** aggregation tiers routinely blend product from many farms, which destroys lot-level identity unless the architecture preserves it deliberately.

**Terminology note:** The *EU Farm to Fork Strategy* (2020) is a European Green Deal policy framework with targets for pesticides, fertilizer losses, antimicrobials and organic farmland. It is distinct from the supply chain architecture concept, but it shapes requirements placed on the upstream tiers. Its stated targets are aspirational, and the status of follow-on legislation changes over time, so verify current status.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Focal firm | The organization from whose viewpoint tiers are numbered (Tier 0). |
| Tier N supplier | A supplier that is N material or contractual hops upstream of the focal firm. |
| Upstream / downstream | Toward raw materials and producers / toward consumers. |
| Tier vs. echelon | A tier is a position relative to a focal firm. An echelon is a stage of the generic chain (for example "processing") regardless of any focal firm. |
| Lot (batch) | A quantity of product produced or handled under uniform conditions and identified by a code. |
| Transformation | An event that consumes input lots and creates new output lots (cutting, cooking, blending). |
| Aggregation / commingling | Combining product from multiple sources into one lot, which reduces traceability granularity. |
| GTIN | Global Trade Item Number, which identifies a product type. |
| GLN | Global Location Number, which identifies a legal entity or physical site. |
| SSCC | Serial Shipping Container Code, which identifies a logistics unit such as a pallet. |
| EPCIS | Electronic Product Code Information Services, a GS1 standard for exchanging supply chain event data. |
| Cold chain | The temperature-controlled sequence of storage, transport and handling that preserves perishable product. |

### Canonical Tier Model

The diagram below maps a generic perishable food chain with a retailer or foodservice operator as the focal firm.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1016 410" width="100%" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Farm to Fork Tier Structure (svg_diagram)</title>
<text x="508" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Farm to Fork Tier Structure (svg_diagram)</text>
<text x="508" y="44" text-anchor="middle" font-size="11" fill="currentColor">Material flow (downstream)</text>
<line x1="20" y1="52" x2="996" y2="52" stroke="currentColor" stroke-width="1.5" marker-end="url(#ftf-arrow)" />
<rect x="20" y="68" width="124" height="150" rx="8" fill="#e8f5e9" stroke="#555" />
<text x="82" y="90" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">TIER 4</text>
<text x="82" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Inputs</text>
<text x="82" y="136" text-anchor="middle" font-size="11" fill="#1a1a1a">Seed, feed,</text>
<text x="82" y="152" text-anchor="middle" font-size="11" fill="#1a1a1a">fertilizer,</text>
<text x="82" y="168" text-anchor="middle" font-size="11" fill="#1a1a1a">agrochemicals,</text>
<text x="82" y="184" text-anchor="middle" font-size="11" fill="#1a1a1a">genetics</text>
<rect x="162" y="68" width="124" height="150" rx="8" fill="#c8e6c9" stroke="#555" />
<text x="224" y="90" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">TIER 3</text>
<text x="224" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Producers</text>
<text x="224" y="136" text-anchor="middle" font-size="11" fill="#1a1a1a">Farms, orchards,</text>
<text x="224" y="152" text-anchor="middle" font-size="11" fill="#1a1a1a">ranches,</text>
<text x="224" y="168" text-anchor="middle" font-size="11" fill="#1a1a1a">aquaculture,</text>
<text x="224" y="184" text-anchor="middle" font-size="11" fill="#1a1a1a">fisheries</text>
<rect x="304" y="68" width="124" height="150" rx="8" fill="#fff3e0" stroke="#555" />
<text x="366" y="90" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">TIER 2</text>
<text x="366" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Aggregation</text>
<text x="366" y="136" text-anchor="middle" font-size="11" fill="#1a1a1a">Packhouses, coops,</text>
<text x="366" y="152" text-anchor="middle" font-size="11" fill="#1a1a1a">elevators, mills,</text>
<text x="366" y="168" text-anchor="middle" font-size="11" fill="#1a1a1a">slaughterhouses,</text>
<text x="366" y="184" text-anchor="middle" font-size="11" fill="#1a1a1a">dairies</text>
<rect x="446" y="68" width="124" height="150" rx="8" fill="#ffe0b2" stroke="#555" />
<text x="508" y="90" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">TIER 1</text>
<text x="508" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Manufacturing</text>
<text x="508" y="136" text-anchor="middle" font-size="11" fill="#1a1a1a">Further processing,</text>
<text x="508" y="152" text-anchor="middle" font-size="11" fill="#1a1a1a">co-packers,</text>
<text x="508" y="168" text-anchor="middle" font-size="11" fill="#1a1a1a">brand plants,</text>
<text x="508" y="184" text-anchor="middle" font-size="11" fill="#1a1a1a">packaging</text>
<rect x="588" y="68" width="124" height="150" rx="8" fill="#e1f5fe" stroke="#555" />
<text x="650" y="90" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">LOGISTICS</text>
<text x="650" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Distribution</text>
<text x="650" y="136" text-anchor="middle" font-size="11" fill="#1a1a1a">DCs, cross-docks,</text>
<text x="650" y="152" text-anchor="middle" font-size="11" fill="#1a1a1a">3PL, reefers,</text>
<text x="650" y="168" text-anchor="middle" font-size="11" fill="#1a1a1a">cold stores</text>
<rect x="730" y="68" width="124" height="150" rx="8" fill="#fce4ec" stroke="#555" />
<text x="792" y="90" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">FOCAL FIRM</text>
<text x="792" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Retail and</text>
<text x="792" y="126" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Foodservice</text>
<text x="792" y="150" text-anchor="middle" font-size="11" fill="#1a1a1a">Stores, e-commerce,</text>
<text x="792" y="166" text-anchor="middle" font-size="11" fill="#1a1a1a">sets specs, audits</text>
<rect x="872" y="68" width="124" height="150" rx="8" fill="#f1f8e9" stroke="#555" />
<text x="934" y="90" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a1a1a">END POINT</text>
<text x="934" y="110" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">Consumer</text>
<text x="934" y="136" text-anchor="middle" font-size="11" fill="#1a1a1a">Households</text>
<text x="934" y="152" text-anchor="middle" font-size="11" fill="#1a1a1a">and institutions</text>
<line x1="145" y1="143" x2="161" y2="143" stroke="currentColor" stroke-width="1.5" marker-end="url(#ftf-arrow)" />
<line x1="287" y1="143" x2="303" y2="143" stroke="currentColor" stroke-width="1.5" marker-end="url(#ftf-arrow)" />
<line x1="429" y1="143" x2="445" y2="143" stroke="currentColor" stroke-width="1.5" marker-end="url(#ftf-arrow)" />
<line x1="571" y1="143" x2="587" y2="143" stroke="currentColor" stroke-width="1.5" marker-end="url(#ftf-arrow)" />
<line x1="713" y1="143" x2="729" y2="143" stroke="currentColor" stroke-width="1.5" marker-end="url(#ftf-arrow)" />
<line x1="855" y1="143" x2="871" y2="143" stroke="currentColor" stroke-width="1.5" marker-end="url(#ftf-arrow)" />
<rect x="162" y="236" width="834" height="26" rx="6" fill="#b3e5fc" stroke="#555" />
<text x="579" y="253" text-anchor="middle" font-size="11" fill="#1a1a1a">Cold chain overlay: pre-cooling, chilled or frozen storage, reefer transport, display</text>
<text x="508" y="282" text-anchor="middle" font-size="11" fill="currentColor">Orders, forecasts, specifications, payments (upstream)</text>
<line x1="996" y1="290" x2="20" y2="290" stroke="currentColor" stroke-width="1.5" marker-end="url(#ftf-arrow)" />
<rect x="20" y="304" width="976" height="28" rx="6" fill="#f3e5f5" stroke="#555" />
<text x="508" y="322" text-anchor="middle" font-size="11" fill="#1a1a1a">Traceability data layer: lot codes, GTIN, GLN, SSCC, EPCIS events (one step back, one step forward)</text>
<text x="508" y="352" text-anchor="middle" font-size="11" fill="currentColor">Reverse flow: returns, recalls, by-products, food waste</text>
<line x1="996" y1="360" x2="20" y2="360" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#ftf-arrow)" />
<text x="508" y="392" text-anchor="middle" font-size="11" font-style="italic" fill="currentColor">Typical shape: many producers, few aggregators and processors, few retailers, many consumers (hourglass)</text>
</svg>

A relationship-level view of the same structure, showing typical branching:

```mermaid
flowchart LR
    subgraph T4["Tier 4 - Inputs"]
        I1["Seed and genetics"]
        I2["Fertilizer and crop protection"]
        I3["Feed and veterinary products"]
    end
    subgraph T3["Tier 3 - Primary Production"]
        P1["Crop farms and orchards"]
        P2["Livestock and dairy farms"]
        P3["Fisheries and aquaculture"]
    end
    subgraph T2["Tier 2 - Aggregation and Primary Processing"]
        A1["Packhouses and cooperatives"]
        A2["Grain elevators and mills"]
        A3["Slaughterhouses, dairies, fish processors"]
    end
    subgraph T1["Tier 1 - Manufacturing"]
        M1["Fresh-cut and further processing"]
        M2["Co-packers and brand plants"]
    end
    subgraph DL["Distribution"]
        D1["DCs and cross-docks"]
        D2["Reefer carriers and cold stores"]
    end
    subgraph FF["Focal Firm"]
        R1["Retail stores and e-commerce"]
        R2["Foodservice operators"]
    end
    C["Consumers"]
    W["Waste valorization and recall handling"]
    I1 --> P1
    I2 --> P1
    I3 --> P2
    I3 --> P3
    P1 --> A1
    P1 --> A2
    P2 --> A3
    P3 --> A3
    A1 --> M1
    A2 --> M2
    A3 --> M2
    M1 --> D1
    M2 --> D1
    D1 --> D2
    D2 --> R1
    D2 --> R2
    R1 --> C
    R2 --> C
    C -.-> W
```

### Tier-by-Tier Breakdown

#### Tier 4: Input Suppliers

- **Actors:** seed and plant-breeding companies, fertilizer and crop protection manufacturers, animal feed mills and ingredient suppliers, animal genetics and hatcheries, veterinary pharmaceutical firms, irrigation and equipment vendors, primary packaging such as crates and bins.
- **Function:** provide the biological and chemical inputs that determine yield, residue profile and animal health.
- **Controls and standards:** pesticide registration and maximum residue limits (MRLs), seed certification, feed safety schemes, antimicrobial use records, veterinary withdrawal periods.
- **Data to capture:** input product batch, application dates and rates, pre-harvest intervals, feed formulation and batch.
- **Typical risks:** counterfeit or non-registered agrochemicals, contaminated feed batches, input price volatility, supplier concentration in seed and crop protection.

#### Tier 3: Primary Production

- **Actors:** crop farms, orchards, greenhouses, livestock and poultry farms, dairy farms, fisheries (wild catch), aquaculture operations.
- **Function:** grow, rear or catch the raw agricultural commodity. Harvest handling, field packing and, in some cases, on-farm pre-cooling also occur here.
- **Controls and standards:** Good Agricultural Practices, farm-level certifications such as GLOBALG.A.P., irrigation water testing, worker hygiene, animal welfare standards, veterinary drug withdrawal compliance.
- **Data to capture:** farm and field or block identifiers, geolocation of the production plot, harvest date and crew, inputs applied, water test results.
- **Typical risks:** weather and climate shocks, pathogens from water or soil, pests and disease outbreaks (for example avian influenza), fragmentation across many smallholders, limited digital capability.

#### Tier 2: Aggregation and Primary Processing

- **Actors:** packhouses, cooperatives, auction markets, grain elevators, collection centers, slaughterhouses, milk collection and dairies, mills, crushers, fish landing and processing sites, raw material cold stores, ripening facilities.
- **Function:** collect from many producers, then grade, sort, wash, cool, pack or perform first-stage transformation. These nodes consolidate volume and standardize quality.
- **Why this tier is architecturally critical:** it is usually the **bottleneck** of the hourglass. Few facilities handle product from many farms. This is where commingling destroys farm-level lot identity unless lot genealogy is deliberately recorded, and also where one control point can cover many upstream farms.
- **Controls and standards:** HACCP, GFSI-benchmarked schemes (BRCGS, SQF, FSSC 22000, IFS), cold chain set-points, sanitation, allergen and foreign-matter control.
- **Data to capture:** receiving records linking incoming farm lots to outgoing packed or processed lots, grade-out quantities, cooling start and end times.

#### Tier 1: Manufacturing and Secondary Processing

- **Actors:** fresh-cut processors, food manufacturers, co-packers, private-label producers, bakeries, brand owners' plants, and the packaging converters that feed them.
- **Function:** transform multiple ingredient lots into finished, labeled, packaged products to the focal firm's specification.
- **Controls and standards:** validated process controls (where a lethality step exists), allergen management, label compliance, metal detection, environmental monitoring, recall readiness.
- **Data to capture:** bill of ingredients and recipe, ingredient lot-to-finished-lot genealogy, critical control point logs, finished-goods lot, pack date, best-before or use-by date.
- **Typical risks:** ready-to-eat items with no validated kill step (so upstream tiers carry more of the safety burden), cross-contact allergens, labeling errors, single-source ingredient dependencies.

#### Distribution (Logistics Layer)

Logistics providers move product between every pair of adjacent tiers, so they are usually modeled as a **service overlay** or as edge attributes rather than a numbered tier. Some organizations nonetheless assign them a tier number for supplier-management purposes, so each architecture should state its convention explicitly.

- **Actors:** distribution centers, cross-docks, third-party logistics providers (3PL), reefer carriers, cold stores, ports and air cargo handlers.
- **Controls:** dock temperature control, load-temperature verification, first-expired-first-out (FEFO) picking, pallet identification, transport hygiene.
- **Data:** SSCC, advance ship notices, temperature logs, dwell times.

#### Focal Firm: Retail and Foodservice

- **Actors:** supermarkets, convenience stores, e-commerce fulfillment, restaurants, caterers, institutional kitchens.
- **Function:** set specifications, audit suppliers, hold stock, display and sell. The focal firm decides how many tiers it actively governs.
- **Controls:** receiving temperature checks, cold hold, date coding, markdown and donation policies, complaint handling.

#### Consumer and Reverse Flow

Household storage and preparation are the last, least controlled hand-off. Reverse flows (returns, recalls, surplus, by-products, waste) feed secondary markets such as animal feed, anaerobic digestion or composting, and form a partial loop back toward agriculture.

### Structural Shape: Fan-Out, Hourglass and Bottlenecks

**Fan-out.** The number of nodes at tier $k$ grows with the average number of suppliers per node, called the branching factor $b_k$:

$$N_k = N_{k-1} \cdot b_k$$

This is an upper bound, because suppliers shared by multiple buyers reduce the count of unique nodes.

**Example (illustrative numbers).** For a retailer's private-label fresh-cut line:

| Tier | Branching factor $b_k$ | Upper-bound nodes $N_k$ |
| --- | --- | --- |
| 0 (focal firm) | 1 | 1 |
| 1 (manufacturers) | 60 | 60 |
| 2 (packhouses, aggregators) | 15 | 900 |
| 3 (farms) | 40 | 36,000 |
| 4 (input suppliers) | 5 | 180,000 |

Even with heavy overlap, the unique farm and input counts dwarf Tier 1. This is why full manual mapping beyond Tier 2 is rarely practical and why data standards and bottleneck-based control matter.

**Hourglass shape.** The chain is typically wide at farms, narrow at aggregators and processors, narrow again at retail concentration, and wide at consumers. The narrow waists are the most efficient places to apply quality control, sampling, traceability capture and certification, because one control point covers many upstream or downstream nodes.

**Tier visibility ratio.** For tier $k$, with $M_k$ nodes mapped and $N_k$ estimated total nodes:

$$V_k = \frac{M_k}{N_k}$$

**Cumulative yield.** Physical product shrinks through losses at each stage. With stage yields $y_i$:

$$Y_{chain} = \prod_{i=1}^{n} y_i$$

**Example (illustrative):** harvest-to-pack 0.90, packhouse grade-out 0.88, distribution handling 0.98, retail shrink 0.93:

$$Y_{chain} = 0.90 \times 0.88 \times 0.98 \times 0.93 \approx 0.722$$

Only about 72% of the field harvest ends up sold in this scenario, which is why upstream volume planning must include a loss allowance at every tier.

### Product-Specific Tier Variants

The canonical model flexes by commodity. Tier counts, aggregation points and control emphasis differ.

| Category | Typical upstream path | Main aggregation point | Typical temperature regime | Distinctive features |
| --- | --- | --- | --- | --- |
| Fresh produce | Inputs, farm, packhouse or cooler, (fresh-cut plant), DC, store | Packhouse, grower-shipper | Chilled (commodity-specific; chill-sensitive tropical items need warmer set-points) | Rapid pre-cooling, short shelf life, seasonal sourcing across geographies |
| Meat and poultry | Genetics and feed, farm or feedlot, slaughter, further processing, DC | Slaughterhouse and boning plant | Chilled near 0 to 4 degrees C or frozen | Integrator-contract farming, species-level disease controls, carcass-to-cut traceability |
| Dairy | Feed and genetics, dairy farm, milk collection, dairy plant, DC | Milk collection and tanker pooling | Chilled, with raw milk cooled promptly after milking | Daily collection, tanker commingling, pasteurization as a validated step |
| Seafood | Hatchery and feed (aquaculture) or vessel (wild), landing, processor, distributor | Landing site, auction, primary processor | Ice or chilled near 0 degrees C, or frozen at sea | Species and catch-area identity, high fraud exposure, import-heavy |
| Grains and oilseeds | Seed and inputs, farm, elevator, trader, mill or crusher, manufacturer | Country elevator, export terminal | Ambient with moisture and pest control | Commodity commingling, identity-preserved vs. bulk channels, long storage |
| Eggs | Breeder and feed, laying farm, grading and packing station, DC | Grading station | Chilled or controlled ambient (varies by jurisdiction) | Farm-of-origin code printed on eggs in some regimes |
| Packaged ambient goods | Many ingredient chains converge on a manufacturer | Ingredient merchants, manufacturer | Ambient | Deep multi-branch bills of materials, many sub-tiers |
| Frozen foods | Any of the above plus freezing stage | Freezing and cold store | At or below minus 18 degrees C | Long shelf life, IQF or blast freezing, strong inventory buffering |

Temperature regimes are indicative. Exact requirements vary by commodity, jurisdiction and regulation.

### Cold Chain Overlay

The cold chain is not a tier. It is a **control layer** that spans tiers and is most vulnerable at **hand-off points**, such as farm gate to packhouse, packhouse dock to truck, truck to DC dock, DC to store, and store to consumer.

**Indicative temperature zones**

| Zone | Indicative range | Typical products | Notes |
| --- | --- | --- | --- |
| Ambient | about 15 to 25 degrees C | Dry goods, canned goods, some root crops | Humidity and pest control matter more than temperature |
| Cool or chill-sensitive produce | about 7 to 14 degrees C | Bananas, tomatoes, cucumbers, some tropical fruit | Colder storage can cause chilling injury |
| Chilled | about 0 to 5 degrees C | Leafy greens, dairy, meat, fresh-cut, prepared foods | Legal limits differ by country and product |
| Frozen | at or below minus 18 degrees C | Frozen vegetables, meat, seafood, ready meals | Widely used general frozen-storage benchmark |
| Deep frozen | about minus 25 to minus 60 degrees C | Ice cream, premium fish, some specialty products | Product-specific |

These ranges are indicative and vary with commodity, destination market and regulation.

**Cold chain mechanisms by tier**

- **Tier 3 and Tier 2:** pre-cooling to remove field heat (forced-air cooling, hydrocooling, vacuum cooling, ice), then cold storage, with controlled-atmosphere or modified-atmosphere storage for some fruit and vegetables.
- **Tier 1:** chilled processing rooms, blast freezing and individual quick freezing (IQF), chilled finished-goods holding.
- **Logistics:** refrigerated trailers and containers ("reefers"), multi-temperature compartments, temperature-controlled DCs and cross-docks. Reefer units are generally designed to *maintain* product temperature, not to pull down warm product, so loading product that is already out of range is a common failure mode.
- **Retail:** refrigerated display, cold-hold monitoring, FEFO rotation.
- **Monitoring:** data loggers, IoT telemetry, time-temperature indicators, probe checks at receiving (product core temperature, not only air temperature).

**Quantifying temperature abuse.** A common model for temperature-driven quality decay uses the $Q_{10}$ coefficient, the factor by which a reaction rate changes for a 10 degree C increase:

$$Q_{10} = \left(\frac{R_2}{R_1}\right)^{\frac{10}{T_2 - T_1}}$$

A shelf-life estimate at temperature $T$, relative to reference shelf life $SL_{ref}$ at $T_{ref}$, is:

$$SL(T) = SL_{ref} \cdot Q_{10}^{\frac{T_{ref} - T}{10}}$$

**Example (illustrative):** with $Q_{10} = 2.5$, a reference of 4 degrees C, and storage at 10 degrees C:

$$\frac{SL(10)}{SL_{ref}} = 2.5^{-0.6} \approx 0.58$$

Storage 6 degrees C too warm cuts remaining shelf life to roughly 58% of the reference. $Q_{10}$ differs by commodity and temperature range, and real products rarely follow a single constant value. Treat this as a planning approximation, not a guarantee.

**Remaining shelf life (RSL)** at a receiving point is commonly used to set contractual freshness requirements:

$$RSL = \frac{D_{expiry} - D_{receipt}}{D_{expiry} - D_{production}}$$

Minimum RSL thresholds are set by retailers and vary by customer, product and channel.

### Governance Models

Tier structure describes *who* is connected. Governance describes *how* they are coordinated.

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Spot market | Transactional buying at prevailing prices | Flexibility, price discovery | Low traceability, little quality commitment |
| Forward or supply contracts | Agreed volume, price formula, quality spec | Predictability for both sides | Enforcement and side-selling risk |
| Contract farming (integrator model) | Integrator supplies inputs and buys output under contract (common in poultry) | Quality consistency, tight control | Grower dependence, power asymmetry |
| Vertical integration | Focal firm owns upstream stages | Maximum control and visibility | Capital intensity, loss of flexibility |
| Cooperatives and producer organizations | Farmers pool volume and share infrastructure | Scale for smallholders, collective bargaining | Governance complexity, uneven quality |
| Relational partnerships | Long-term supplier development programs | Shared investment, data sharing | Time-consuming, requires trust |
| Certification-based | Market access conditional on third-party schemes | Scalable assurance across many tiers | Audit fatigue, cost on small producers |

A related academic frame is Gereffi's global value chain governance typology (market, modular, relational, captive, hierarchy), which classifies how much control the lead firm exerts over upstream tiers.

**Power and fairness.** Retailers and large processors often hold buyer power over small primary producers. In the EU, Directive (EU) 2019/633 on unfair trading practices in the agricultural and food supply chain restricts practices such as late payment for perishable goods and short-notice order cancellation. Check the current text for specific thresholds.

### Information Flows and Traceability

**Three flows move through every tier:**

1. **Material flow:** downstream from input to consumer.
2. **Information flow:** forecasts, orders and specifications upstream. Lot data, certificates and temperature records downstream and across.
3. **Financial flow:** payments upstream, often with long terms toward the smallest producers.

**Traceability principle.** Most regimes require *one step back, one step forward* traceability: each operator can identify its immediate supplier and immediate customer for each lot. Full chain traceability emerges only when every tier does this consistently and records are linkable. EU General Food Law Regulation (EC) 178/2002, Article 18, is a well-known example.

**Chain-of-custody models** (common for certified commodities such as sustainable palm oil, cocoa and soy) define how strictly identity is preserved through aggregation:

| Model | Meaning |
| --- | --- |
| Identity preserved | Product from a single, specified source is kept separate throughout |
| Segregated | Certified product from multiple certified sources is kept separate from non-certified product |
| Mass balance | Certified and non-certified product may be mixed, with input and output volumes reconciled on paper |
| Book and claim | No physical link; certificates represent sustainable production volume |

**Standards commonly used:**

- GS1 identifiers: GTIN, GLN, SSCC. GS1 EPCIS for events and the Core Business Vocabulary (CBV) for standard terms.
- EDI messages such as purchase orders, advance ship notices and invoices (ANSI X12 850, 856, 810, or EDIFACT ORDERS, DESADV, INVOIC).
- Industry initiatives such as the Produce Traceability Initiative (PTI) in North America, which standardizes case labeling with GTIN and lot code.
- Codex Alimentarius traceability principles (CAC/GL 60-2006).

**Example: EPCIS 2.0 transformation event at a packhouse**

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-06-10T12:00:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "TransformationEvent",
        "eventTime": "2026-06-10T09:30:00.000+02:00",
        "eventTimeZoneOffset": "+02:00",
        "inputQuantityList": [
          {
            "epcClass": "urn:epc:class:lgtin:4012345.012345.HARV-0610-A",
            "quantity": 1200,
            "uom": "KGM"
          }
        ],
        "outputQuantityList": [
          {
            "epcClass": "urn:epc:class:lgtin:4012345.098765.PACK-0610-01",
            "quantity": 1150,
            "uom": "KGM"
          }
        ],
        "bizStep": "urn:epcglobal:cbv:bizstep:commissioning",
        "disposition": "urn:epcglobal:cbv:disp:active",
        "readPoint": { "id": "urn:epc:id:sgln:4012345.00001.0" },
        "bizLocation": { "id": "urn:epc:id:sgln:4012345.00001.0" },
        "sensorElementList": [
          {
            "sensorMetadata": {
              "startTime": "2026-06-10T07:00:00.000+02:00",
              "endTime": "2026-06-10T09:30:00.000+02:00"
            },
            "sensorReport": [
              { "type": "gs1:Temperature", "minValue": 1.8, "maxValue": 4.2, "uom": "CEL" }
            ]
          }
        ]
      }
    ]
  }
}
```

This example is simplified. Validate real payloads against the published EPCIS schema and the trading partners' agreed profile.

**Mass-balance reconciliation** checks whether outputs are plausible given inputs and an expected yield $y$:

$$\tau_{obs} = \frac{\left|\sum Q_{out} - y\sum Q_{in}\right|}{y\sum Q_{in}}$$

With 1,200 kg in, expected yield 0.95, and 1,150 kg out: expected output is 1,140 kg, so $\tau_{obs} = 10/1140 \approx 0.88\%$. A record is flagged when $\tau_{obs}$ exceeds the facility's tolerance $\tau$, which signals possible data error, loss or unrecorded commingling.

**Trace-back sequence**

```mermaid
sequenceDiagram
    participant R as Retailer (focal firm)
    participant D as Distribution Center
    participant M as Fresh-cut Manufacturer (Tier 1)
    participant P as Packhouse (Tier 2)
    participant F as Farm (Tier 3)
    R->>D: Query store lot and pallet SSCCs
    D-->>R: Source plant lots and ship dates
    R->>M: Request ingredient lots for finished lots
    M-->>R: Input lots and packhouse suppliers
    M->>P: Request harvest lots behind packed lots
    P-->>M: Farm, block and harvest date
    P->>F: Confirm field and input records
    F-->>P: Growing and harvest records
    M-->>R: Consolidated trace-back and scope of affected product
```

### Regulatory and Standards Landscape

| Jurisdiction or body | Instrument | Relevance to tier structure |
| --- | --- | --- |
| United States (FDA) | FSMA Food Traceability Rule (Section 204) | For foods on the Food Traceability List (for example leafy greens, fresh-cut produce, soft cheeses, shell eggs, some seafood), requires records of Critical Tracking Events (harvesting, cooling, initial packing, first land-based receiving, shipping, receiving, transformation) and Key Data Elements, with a Traceability Lot Code and an electronic sortable record provided within 24 hours of an FDA request. The compliance date has been extended, so confirm the current date. |
| United States (FDA) | Produce Safety Rule, Preventive Controls for Human Food, Foreign Supplier Verification Program, Sanitary Transportation | Safety obligations at Tier 3, Tier 1, importers and carriers |
| United States (USDA) | FSIS oversight of meat, poultry and egg products; PACA for produce trade | Regulator boundaries by product type; trade protections for produce sellers |
| European Union | Regulation (EC) 178/2002; Regulations (EC) 852/2004 and 853/2004 | Traceability and hygiene across all tiers |
| European Union | Regulation (EU) 2023/1115 (deforestation-free products) | Requires geolocation of production plots for cattle, cocoa, coffee, oil palm, rubber, soya and wood. Pushes visibility to Tier 3 and below. Application dates have been postponed more than once, so verify. |
| European Union | Directive (EU) 2019/633 | Unfair trading practices between buyers and suppliers |
| Global | Codex Alimentarius General Principles of Food Hygiene and HACCP | Common basis for national rules |
| Private | GFSI-benchmarked schemes (BRCGS, SQF, FSSC 22000, IFS, GLOBALG.A.P.) | De facto market access requirements for Tiers 1 to 3 |

Regulatory text, thresholds and effective dates change. Treat the table as an orientation map and verify against current official sources before relying on it for compliance.

### Practical Modeling and Data Representation

**Master data attributes per node** (typical supplier master record):

- Legal entity ID and GLN, parent organization, site GLN
- Role (grower, packer, processor, co-packer, 3PL, and so on)
- Tier number relative to the focal firm (and the focal firm's identifier)
- Commodities and product categories supplied
- Geolocation (point or polygon for farms)
- Certifications with validity dates
- Capacity, seasonality, and cold chain capability
- Risk rating and last audit date

**Example: deriving tiers from a relationship list.** Tiers are the shortest supplier-path distance from the focal firm. A node can legitimately appear at several depths, so the example also reports every depth.

```python
from collections import defaultdict, deque

# (supplier, buyer): material flows supplier -> buyer
edges = [
    ("SeedCo", "FarmA"),
    ("FertCo", "FarmA"),
    ("FarmA", "Packhouse1"),
    ("FarmB", "Packhouse1"),
    ("Packhouse1", "FreshCutPlant"),
    ("Packhouse1", "RetailerX"),
    ("ResinCo", "PackagingCo"),
    ("PackagingCo", "FreshCutPlant"),
    ("FreshCutPlant", "RetailerX"),
]

suppliers_of = defaultdict(list)
for supplier, buyer in edges:
    suppliers_of[buyer].append(supplier)

def assign_tiers(focal):
    """Shortest-path tier for each upstream node (breadth-first search)."""
    tier = {focal: 0}
    queue = deque([focal])
    while queue:
        node = queue.popleft()
        for s in suppliers_of[node]:
            if s not in tier:
                tier[s] = tier[node] + 1
                queue.append(s)
    return tier

def all_tiers(focal):
    """Every tier depth at which each node appears (walks all paths)."""
    depths = defaultdict(set)
    def walk(node, depth, seen):
        for s in suppliers_of[node]:
            if s in seen:      # guard against cycles
                continue
            depths[s].add(depth + 1)
            walk(s, depth + 1, seen | {s})
    walk(focal, 0, {focal})
    return depths

tier = assign_tiers("RetailerX")
by_tier = defaultdict(list)
for node, t in tier.items():
    if t > 0:
        by_tier[t].append(node)
for t in sorted(by_tier):
    print(f"Tier {t}: {sorted(by_tier[t])}")

print("Packhouse1 appears at tiers:", sorted(all_tiers("RetailerX")["Packhouse1"]))
```

**Output**



```
Tier 1: ['FreshCutPlant', 'Packhouse1']
Tier 2: ['FarmA', 'FarmB', 'PackagingCo']
Tier 3: ['FertCo', 'ResinCo', 'SeedCo']
Packhouse1 appears at tiers: [1, 2]
```

`Packhouse1` ships both directly to the retailer (Tier 1) and via the fresh-cut plant (Tier 2). A tier-based governance policy must state which depth wins, and shortest-path is the most common convention.

**Example: lot genealogy as a graph (Cypher)**

```cypher
// Trace back from a retail lot to all upstream lots (up to 6 hops)
MATCH path = (retailLot:Lot {id: 'R-LOT-8841'})<-[:INPUT_TO*1..6]-(upstream:Lot)
RETURN upstream.id AS lot, upstream.facility AS facility, length(path) AS hops
ORDER BY hops;

// Trace forward from a farm lot to all downstream lots
MATCH path = (farmLot:Lot {id: 'HARV-0610-A'})-[:INPUT_TO*1..6]->(downstream:Lot)
RETURN downstream.id AS lot, downstream.facility AS facility, length(path) AS hops
ORDER BY hops;
```

Query syntax and performance behavior depend on the graph database and its version. Model lot nodes, facility nodes and `INPUT_TO` (transformation) and `SHIPPED_TO` (movement) relationships consistently.

### Performance Metrics

| Metric | Definition or formula | Why it matters |
| --- | --- | --- |
| Tier visibility ratio | $V_k = M_k / N_k$ | Coverage of mapped nodes at each tier |
| Time to trace | Elapsed time from trigger to a complete list of affected lots and locations | Recall speed. Mock recalls commonly target hours. |
| Trace accuracy | Share of mock-recall lots reconciled within tolerance $\tau$ | Data quality, not just data availability |
| Temperature compliance | Share of shipments or readings within specification | Cold chain integrity |
| Remaining shelf life at receipt | $RSL$ as defined above | Freshness delivered to the focal firm |
| Shrink or waste rate | Lost units divided by received units, by tier | Loss hotspots |
| On-time-in-full (OTIF) | Share of orders delivered on time and complete | Service reliability |
| Certification coverage | Share of volume sourced from certified nodes | Assurance depth |
| Harvest-to-shelf time | Elapsed days from harvest to store availability | Freshness driver |

### Risk and Resilience by Tier

| Tier | Key risks | Typical mitigations |
| --- | --- | --- |
| Tier 4 | Contaminated feed, counterfeit agrochemicals, input concentration | Supplier approval, batch testing, multi-sourcing |
| Tier 3 | Weather and climate shocks, pathogens, animal disease, smallholder fragmentation | Geographic diversification, GAP certification, water testing, farmer training and digital onboarding |
| Tier 2 | Commingling, cross-contamination at shared facilities, single-facility dependency | Lot genealogy recording, sanitation validation, dual-source packhouses |
| Tier 1 | Pathogen survival without a kill step, allergen cross-contact, labeling errors | Validated controls, environmental monitoring, label verification, recall drills |
| Logistics | Temperature excursions, delays, dock exposure | Pre-loading checks, telemetry, dwell-time limits, contingency carriers |
| Focal firm | Cold-hold failures, date-code errors, demand forecast error in perishables | Receiving probes, FEFO, perishable inventory policies |
| Cross-tier | Food fraud (adulteration, mislabeling of origin or species), regulatory change, labor shortages | Vulnerability assessments, supplier audits, DNA or isotope testing where appropriate, scenario planning |

### Sustainability and Scope 3 Considerations

For many food companies, a large share of greenhouse gas emissions and land and water impacts arises in the **upstream tiers** (agricultural production and inputs), which fall under Scope 3 purchased goods and services in the GHG Protocol [Inference: the exact share varies widely by product mix]. This makes Tier 3 and Tier 4 data central to climate and nature commitments, yet these tiers are the hardest to see. Practical responses include farm-level data programs through cooperatives and aggregators, supplier engagement, regenerative practice incentives, and geospatial verification for land-use claims. Guidance for the land sector (such as SBTi's Forest, Land and Agriculture guidance) addresses target setting for agricultural emissions.

### Design Methodology

1. **Define scope:** select the focal firm and the product families or SKUs to map.
2. **Decompose products:** use the bill of ingredients and packaging to list every commodity and material, including minor ingredients.
3. **Identify nodes and roles:** list suppliers, sites and service providers, with GLNs where available.
4. **Assign tiers:** compute shortest-path tiers and record multi-tier appearances explicitly.
5. **Mark bottlenecks:** flag aggregation and processing nodes where many flows converge, since they offer the best control and data capture leverage.
6. **Score criticality:** combine volume or spend, safety and regulatory exposure, substitutability and geographic risk.
7. **Set data requirements per tier:** define which Key Data Elements and event types each tier must supply, and in what format.
8. **Choose governance per tier:** match contracting and assurance models to criticality and power balance.
9. **Specify cold chain hand-offs:** define set-points, measurement points (core vs. air temperature), maximum dwell times and evidence required at each transfer.
10. **Test and iterate:** run mock recalls and mass-balance reconciliations, then extend visibility where tests fail.

### Worked Example: Fresh-Cut Salad Kit

**Example**

A grocery retailer sells a private-label salad kit containing lettuce mix, tomatoes, shredded cheese, croutons and dressing.

| Tier | Nodes | Role in the product |
| --- | --- | --- |
| Focal firm | Retailer | Sets specification, performs audits, sells in stores |
| Distribution | Retailer DC, refrigerated carrier | Chilled storage at DC, store delivery |
| Tier 1 | Fresh-cut processor | Washes, cuts, blends and packs the kit |
| Tier 1 | Dressing and crouton manufacturers; packaging converter | Supply sub-components |
| Tier 2 | Lettuce packhouse and cooler; tomato packer; cheese plant; flour mill | Grade, cool, pack and perform primary processing |
| Tier 3 | Lettuce and tomato farms; dairy farms; wheat farms | Grow and harvest raw materials |
| Tier 4 | Seed, fertilizer, crop protection, feed and genetics suppliers | Biological and chemical inputs |

**Cold chain path (illustrative):** field harvest, vacuum cooling within hours, chilled holding at the packhouse, refrigerated transport to the fresh-cut plant, processing in a chilled room, chilled DC, refrigerated delivery to store, chilled display.

**Safety implication:** a washed leafy-green product typically has no validated lethality step before consumption, so the safety burden falls heavily on Tier 3 and Tier 2 controls (water, sanitation, cooling) and on the traceability needed to act quickly if a problem occurs.

**Shelf-life calculation (illustrative):** the kit is packed on day 1 with an expiry on day 10. The DC receives it on day 2 and the store on day 3:

$$RSL_{DC} = \frac{10 - 2}{10 - 1} \approx 0.889 \qquad RSL_{store} = \frac{10 - 3}{10 - 1} \approx 0.778$$

The store receives 77.8% of the code life, which a retailer could compare to its minimum RSL requirement.

**Trace-back scenario:** a store reports a quality complaint on kit lot SK-260610-17. The retailer queries DC receipts to find source plant lots, requests ingredient lots from the fresh-cut plant, and obtains the packhouse lot and farm block records for each ingredient. If the packhouse commingled harvest from several blocks into one lot, trace-back resolves to the *set* of contributing blocks rather than one. Recording the lot genealogy at that packhouse determines how narrow the recall scope can be.

### Common Pitfalls

- **Treating tier numbers as absolute:** tiers are relative to the focal firm and the product. The same farm may be Tier 3 for one retailer and Tier 2 for another.
- **Ignoring multi-tier nodes:** a node can supply at several depths, and policy must state which one governs.
- **Placing logistics inconsistently:** decide whether carriers and cold stores are numbered tiers, service overlays or edge attributes, and apply the convention uniformly.
- **Losing identity at aggregation:** commingling without genealogy records limits trace-back to a broad set of farms.
- **Relying on declarations alone:** self-reported sub-tier lists go stale. Combine with event data, audits and mock recalls.
- **Measuring air temperature only:** product core temperature can differ materially from set-point or return air temperature.
- **Over-engineering visibility depth:** full mapping of every Tier 4 supplier is rarely cost-effective. Focus on bottlenecks and high-risk commodities.
- **Excluding smallholders by design:** data and certification requirements that assume digital capability can exclude small producers. Cooperatives and aggregators can act as data intermediaries.
- **Assuming standards are uniform:** regulatory definitions, temperature limits and record requirements differ by jurisdiction, and system behavior in real deployments may vary.

**Key Points**

- A farm to fork tier structure ranks supply chain participants by distance from a focal firm, typically running from input suppliers (Tier 4) through producers (Tier 3), aggregators and primary processors (Tier 2), and manufacturers (Tier 1).
- The structure is usually an hourglass: many farms, few aggregators and processors, then many consumers. The narrow waist is the best place for control and traceability.
- Perishability turns every tier hand-off into a time-and-temperature hand-off, so the cold chain is modeled as an overlay across tiers rather than a tier of its own.
- Commingling at aggregation points is the main threat to traceability, and lot genealogy recording is the main defense.
- Governance (contracts, integration, cooperatives, certification) must be matched to tier criticality, not applied uniformly.
- Visibility, trace speed, temperature compliance and RSL give measurable targets, and mock recalls reveal gaps that declarations hide.
- Regulations and standards (FSMA 204, EU 178/2002, deforestation rules, GFSI schemes) are pushing required visibility deeper into upstream tiers, and their dates and details change.

**Conclusion**

Farm to fork tier architecture combines supply network mapping with perishability, safety and sustainability constraints. Effective designs identify bottleneck nodes, standardize lot and event data across tiers, treat the cold chain as a controlled hand-off system, and calibrate governance to risk. Organizations that test the architecture with mock recalls and mass-balance checks learn where their visibility is real and where it is assumed.

**Related Topics**

- Supplier Tier Mapping and Sub-Tier Visibility Methods
- GS1 EPCIS and Core Business Vocabulary for Food Traceability
- FSMA 204 Critical Tracking Events and Key Data Elements
- HACCP and GFSI Food Safety Schemes
- Cold Chain Network Design and Reefer Logistics
- Cold Chain Monitoring, IoT Telemetry and Time-Temperature Indicators
- Perishable Inventory Management and FEFO Policies
- Contract Farming and Cooperative Governance
- Chain-of-Custody Models (Identity Preserved, Segregated, Mass Balance, Book and Claim)
- Food Fraud Vulnerability Assessment
- Food Loss and Waste Measurement Across Tiers
- Scope 3 Emissions in Agri-Food Supply Chains
- Smallholder Inclusion and Digital Farm Data
- Recall Management and Mock Recall Design